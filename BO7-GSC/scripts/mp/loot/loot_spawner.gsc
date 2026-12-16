/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\loot_spawner.gsc
********************************************/

#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace loot_spawner;

function init() {
  if(isDefined(level.loot_spawner)) {
    return;
  }

  initdvars();
  level._effect["vfx_golden_loot_explosion_flare"] = loadfxasset("vfx_iw8_br_gameplay_golden_loot_explo_flare");
  level._effect["vfx_br_legendary_loot_glow"] = loadfxasset("missing");
}

function initdvars() {
  if(!isDefined(level.loot_spawner)) {
    level.loot_spawner = spawnStruct();
    level.loot_spawner.ammo_types = [];
    level.loot_spawner.ammo_types["rifle"] = "brloot_ammo_762";
    level.loot_spawner.ammo_types["mg"] = "brloot_ammo_762";
    level.loot_spawner.ammo_types["pistol"] = "brloot_ammo_919";
    level.loot_spawner.ammo_types["smg"] = "brloot_ammo_919";
    level.loot_spawner.ammo_types["sniper"] = "brloot_ammo_50cal";
    level.loot_spawner.ammo_types["rocketlauncher"] = "brloot_ammo_rocket";
    level.loot_spawner.ammo_types["spread"] = "brloot_ammo_12g";
  }

  level.loot_spawner.original_tables = [];
  level.loot_spawner.loot_tables = [];
}

function function_1fba34361fc70488(key, loottable) {
  if(!isDefined(level.loot_spawner)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(level.loot_spawner.loot_tables[key])) {
    level.loot_spawner.loot_tables[key] = function_943aeb9e803dfd81(key, loottable);
    return;
  }

  assertmsg("<dev string:x49>" + key + "<dev string:x6c>");
}

function function_5a0bfef63c36a0f4(var_2ff8bbef64c7623c, var_65190659fbf3007a) {
  if(function_9cf6c013dce1b511(var_2ff8bbef64c7623c)) {
    return;
  }

  if(isDefined(level.loot_spawner.loot_tables[var_2ff8bbef64c7623c])) {
    level.loot_spawner.loot_tables[var_2ff8bbef64c7623c] = var_65190659fbf3007a;
  }
}

function function_61097f383bcc8ca0(key, itemid, spawnratio) {
  if(function_9cf6c013dce1b511(key)) {
    return;
  }

  loot_table = level.loot_spawner.loot_tables[key];

  if(!isDefined(loot_table[itemid])) {
    level.loot_spawner.original_tables[key][itemid] = spawnratio;
    level.loot_spawner.loot_tables[key] = function_943aeb9e803dfd81(key, level.loot_spawner.original_tables[key]);
    return;
  }

  assertmsg(itemid + "<dev string:x8d>" + key);
}

function function_517bb8cee555a903(key, itemid) {
  if(function_9cf6c013dce1b511(key)) {
    return;
  }

  loot_table = level.loot_spawner.loot_tables[key];

  if(isDefined(loot_table[itemid])) {
    level.loot_spawner.original_tables[key][itemid] = undefined;
    level.loot_spawner.loot_tables[key] = function_943aeb9e803dfd81(key, level.loot_spawner.original_tables[key]);
    return;
  }

  assertmsg(itemid + "<dev string:xac>" + key);
}

function function_47a3724edb6e958(key) {
  if(function_9cf6c013dce1b511(key)) {
    return;
  }

  return level.loot_spawner.loot_tables[key];
}

function function_388071020425b737(key) {
  return isDefined(level.loot_spawner.loot_tables[key]);
}

function function_13712906c9c40ca5(var_ce15b958527969cb, position, spawncount, spawnvfx, args) {
  if(function_9cf6c013dce1b511(var_ce15b958527969cb)) {
    return;
  }

  loot_table = function_47a3724edb6e958(var_ce15b958527969cb);
  lootinfo = spawnStruct();
  lootinfo.dropcount = randomintrange(1, 10);
  lootinfo.heightoffset = 0;
  lootinfo.origin = position;

  if(isstring(spawnvfx)) {} else if(spawnvfx) {
    playFX(utility::getfx("vfx_golden_loot_explosion_flare"), position);
  }

  for(i = 0; i < spawncount; i++) {
    random_value = randomfloat(1);

    foreach(key, entry in loot_table) {
      var_6c3f473af6bcc79d = entry[2];
      var_59a93ab82986c1e8 = entry[3];

      if(random_value >= var_6c3f473af6bcc79d && random_value <= var_59a93ab82986c1e8) {
        switch (key) {
          case #"hash_637736d2cc79a66a":
            continue;
          case #"hash_414a0057bc9c9914":
            if(!isDefined(args)) {
              assert(isDefined(args["<dev string:xcc>"]), "<dev string:xd6>");
              continue;
            }

            if(!isDefined(args["eAttacker"])) {
              assert(isDefined(args["<dev string:xcc>"]), "<dev string:x123>");
              continue;
            }

            attacker = args["eAttacker"];
            var_c4bb048856a0bcf1 = undefined;

            if(isPlayer(attacker) || isbot(attacker) || isagent(attacker)) {
              var_c4bb048856a0bcf1 = weaponclass(args["eAttacker"] getcurrentweapon());
            }

            if(!isDefined(var_c4bb048856a0bcf1)) {
              continue;
            }

            lootinfo.item = level.loot_spawner.ammo_types[var_c4bb048856a0bcf1];

            if(!isDefined(lootinfo.item)) {
              continue;
            }

            break;
          default:
            lootinfo.item = key;
            break;
        }

        lootinfo.dropcount += 2;
        thread spawnloot(lootinfo);
        waitframe();
      }
    }
  }
}

function function_9cf6c013dce1b511(key) {
  if(!isDefined(level.loot_spawner.loot_tables[key])) {
    assertmsg("<dev string:x17b>" + key);
    return true;
  }

  return false;
}

function spawnloot(lootinfo) {
  itemname = lootinfo.item;
  spawnposition = lootinfo.origin + (0, 0, lootinfo.heightoffset);
  angles = (0, 0, 0);
  spawnoptions = common_item::function_65c7b093a7001815(spawnposition, angles);
  common_item::items_spawnitemfromscriptable(itemname, 1, spawnoptions);
  lootinfo.heightoffset += 3;
}

function function_943aeb9e803dfd81(var_b26dfe92661bb9c3, loot_table) {
  loot_table_entry = [];
  total_value = 0;

  foreach(value in loot_table) {
    total_value += value;
  }

  index = 0;
  loot_table_key = getarraykeys(loot_table);
  previous_key = undefined;

  iprintln("<dev string:x197>");
  iprintln("<dev string:x1c7>" + var_b26dfe92661bb9c3);

  foreach(key, value in loot_table) {
    loot_table_entry[key] = [];
    normalized_value = value / total_value;

    if(index == 0) {
      floor_value = 0;
      ceil_value = normalized_value;
    } else {
      floor_value = previous_key[3];
      ceil_value = floor_value + normalized_value;
    }

    loot_table_entry[key] = [value, normalized_value, floor_value, ceil_value];
    previous_key = loot_table_entry[key];

    iprintln(key + "<dev string:x1d4>" + loot_table_entry[key][1]);

    index++;
  }

  iprintln("<dev string:x197>");

  level.loot_spawner.original_tables[var_b26dfe92661bb9c3] = loot_table;
  return loot_table_entry;
}