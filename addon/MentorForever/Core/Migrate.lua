-- Mentor Forever: migrations of saved data (rule S2). Each saved table carries a number `schema`; every step
-- below runs once, in order, so renamed or restructured keys never lose a player's data.
local _, ns = ...
local Migrate = {}
ns.Migrate = Migrate

-- Steps for MentorForeverDB (account). Index = the schema number the step leads to.
Migrate.ACCOUNT = {
  -- Up to 0.1.0 the window opened on level-up by default (setting openOnLevel). Since the playtest of
  -- 2026-12-01 it is off; openOnLevelUp turns it on, the old setting is dropped.
  function(db) db.openOnLevel = nil end,
  -- 1.1.0: the taming settings belong to the hunter module and move into its storage area
  -- (MentorForeverDB.modules.hunter, module interface).
  function(db)
    local moved = {}
    for _, key in ipairs({ "mapTaming", "tamingTab", "tameView" }) do
      if db[key] ~= nil then moved[key], db[key] = db[key], nil end
    end
    if next(moved) == nil then return end
    if type(db.modules) ~= "table" then db.modules = {} end
    if type(db.modules.hunter) ~= "table" then db.modules.hunter = {} end
    for key, value in pairs(moved) do
      if db.modules.hunter[key] == nil then db.modules.hunter[key] = value end
    end
  end,
}

-- Steps for MentorForeverCharDB (character); `db` is the account table, already migrated.
Migrate.CHAR = {
  -- 1.0.2: built-in guide IDs follow <class>-<spec>-standard (rule N4). The hunter guide was hunter-bm-doccr0c.
  -- An imported guide with the old ID belongs to the player and stays chosen.
  function(char, db)
    local old, new = "hunter-bm-doccr0c", "hunter-bm-standard"
    if char.guide == old and not (type(db.guides) == "table" and db.guides[old]) then char.guide = new end
  end,
}

local function run(steps, t, ...)
  local from = tonumber(t.schema) or 0
  for i = from + 1, #steps do steps[i](t, ...) end
  if from < #steps then t.schema = #steps end
end

-- Called once on ADDON_LOADED, after the defaults are filled in.
function Migrate.Run(db, char)
  run(Migrate.ACCOUNT, db)
  run(Migrate.CHAR, char, db)
end
