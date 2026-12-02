-- Mentor Forever: interface between the core and its modules (class modules, later other add-ons of the family).
-- A module calls MentorForever.RegisterModule{ ... } once while it loads; docs/mentor/schnittstellen.md
-- describes every field. Modules only talk to the core through this interface and the public namespace.
local _, ns = ...
local L, Util = ns.L, ns.Util

local Modules = { list = {}, byName = {}, tabs = {}, settings = {}, providers = {}, trainerHooks = {},
  commands = {}, tools = {} }
ns.Modules = Modules

-- Version of this interface. Raise it when a field changes in a way old modules cannot handle; a module
-- that needs a newer interface is refused with a hint instead of a Lua error.
Modules.API = 1

-- Each module has its own storage area: MentorForeverDB.modules[name] (account) and
-- MentorForeverCharDB.modules[name] (character). Created on first use.
local function area(db, name)
  if type(db) ~= "table" or type(name) ~= "string" then return nil end
  if type(db.modules) ~= "table" then db.modules = {} end
  if type(db.modules[name]) ~= "table" then db.modules[name] = {} end
  return db.modules[name]
end

function Modules.Storage(name) return area(MentorForeverDB, name) end
function Modules.CharStorage(name) return area(MentorForeverCharDB, name) end

local function append(list, items)
  if type(items) ~= "table" then return end
  for _, item in ipairs(items) do
    if type(item) == "table" then list[#list + 1] = item end
  end
end

-- Map data providers are attached as soon as the world map exists (Blizzard_WorldMap can load later).
function Modules.AttachProviders()
  if not (WorldMapFrame and WorldMapFrame.AddDataProvider and MapCanvasDataProviderMixin) then return false end
  for _, p in ipairs(Modules.providers) do
    if not p.attached then
      for k, v in pairs(MapCanvasDataProviderMixin) do
        if p[k] == nil then p[k] = v end
      end
      p.attached = true
      WorldMapFrame:AddDataProvider(p)
    end
  end
  return true
end

-- def = {
--   name = "hunter",            -- unique, lower case; also the key of the storage area
--   api = 1,                    -- interface version the module needs
--   version = "1.1.0",          -- the module's own version
--   tabs = { { key, text, visible = function() end, build = function(out) end } },
--   settings = { { key, text, get = function() end, set = function(on) end, visible = function() end } },
--   mapProviders = { provider },  -- WorldMapFrame data providers (MapCanvasDataProviderMixin is added)
--   trainerWindow = function() end,  -- called whenever Mentor redraws its marks in the trainer window
--   commands = { { words = { "tame", "taming" }, run = function() end } },  -- extra /mentor commands
--   tools = { tool macro, same fields as in Core/ToolMacros.lua },
-- }
-- Returns true, or false and a reason: "invalid" (no name or api) or "api" (needs a newer core).
function ns.RegisterModule(def)
  if type(def) ~= "table" or type(def.name) ~= "string" or def.name == "" or type(def.api) ~= "number" then
    return false, "invalid"
  end
  if def.api > Modules.API then
    Modules.outdated = Modules.outdated or {}
    Modules.outdated[#Modules.outdated + 1] = def.name
    Util.Print(L.MODULE_NEEDS_UPDATE, def.name)
    return false, "api"
  end
  if Modules.byName[def.name] then return true end -- loaded twice: keep the first registration
  Modules.byName[def.name] = def
  Modules.list[#Modules.list + 1] = def
  append(Modules.tabs, def.tabs)
  append(Modules.settings, def.settings)
  append(Modules.providers, def.mapProviders)
  append(Modules.commands, def.commands)
  append(Modules.tools, def.tools)
  if type(def.trainerWindow) == "function" then Modules.trainerHooks[#Modules.trainerHooks + 1] = def.trainerWindow end
  Modules.AttachProviders()
  if ns.Window and ns.Window.Refresh then ns.Window.Refresh(true) end
  return true
end

function Modules.Get(name) return Modules.byName[name] end

-- The registered tab with this key, or nil.
function Modules.Tab(key)
  for _, t in ipairs(Modules.tabs) do
    if t.key == key then return t end
  end
  return nil
end

-- Runs a module command. Returns true if a module knows the word.
function Modules.RunCommand(word)
  for _, c in ipairs(Modules.commands) do
    for _, w in ipairs(c.words or {}) do
      if w == word then c.run(); return true end
    end
  end
  return false
end

-- A failing module must not break the trainer window, so each hook runs protected.
function Modules.TrainerWindow()
  for _, f in ipairs(Modules.trainerHooks) do pcall(f) end
end

-- For /mentor debug: "hunter 1.1.0" etc.
function Modules.Summary()
  local parts = {}
  for _, m in ipairs(Modules.list) do parts[#parts + 1] = m.name .. " " .. tostring(m.version or "?") end
  return #parts > 0 and table.concat(parts, ", ") or "-"
end
