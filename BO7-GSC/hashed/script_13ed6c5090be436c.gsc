/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13ed6c5090be436c.gsc
**********************************************/

#using script_13ed6c5090be436c;
#using script_49e4a4c208f44b76;
#using script_734dce84c468439b;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item_ammo;

#namespace namespace_918d6135f39a8e07;

function function_1c6ae705f220dfb5() {
  return level.autotests.assets ?? [];
}

function function_e86f9992269514eb(var_77c9f87eda935ce, assetlist) {
  foreach(asset in assetlist) {
    if(var_77c9f87eda935ce == getxhashasset(asset)) {
      return true;
    }
  }

  return false;
}

function function_e11d086c284153d1(weapons, var_9c82d4b5508ebfb9 = 1, assetlist = undefined) {
  var_cd2d2e66081987d7 = [];

  if(!weapons.size) {
    println("<dev string:x24>");
    return var_cd2d2e66081987d7;
  }

  var_b8517747d73fc1f4 = assetlist.size > 0;

  foreach(weapon in weapons) {
    rootname = weapon::getweaponrootname(weapon);

    if(!rootname) {
      println("<dev string:x68>" + weapon + "<dev string:x96>");
      continue;
    }

    blueprints = getweaponblueprintnames(weapon);
    var_cd2d2e66081987d7[var_cd2d2e66081987d7.size] = rootname;

    if(!var_9c82d4b5508ebfb9) {
      continue;
    }

    var_dac4de1a054e611c = 0;

    foreach(var_249383f624f5ada3, variantid in blueprints) {
      if(var_b8517747d73fc1f4 && !function_e86f9992269514eb(var_249383f624f5ada3, assetlist)) {
        continue;
      }

      hashstring = string(var_249383f624f5ada3);

      if(issubstr(hashstring, "#a")) {
        hashstring = function_dd224316964dad28(hashstring);
      }

      var_cd2d2e66081987d7[var_cd2d2e66081987d7.size] = hashstring;
      var_dac4de1a054e611c++;
    }

    println("<dev string:xa3>" + var_dac4de1a054e611c + "<dev string:xaa>" + rootname + "<dev string:xc5>");
  }

  println("<dev string:xc7>" + var_cd2d2e66081987d7.size);
  return var_cd2d2e66081987d7;
}

function function_5b69f10049eb1449(weapon) {
  ammotype = item_ammo::function_b162feeed34a4640(weapon);
  return isDefined(ammotype);
}

function private function_ba62824e82d0beae(weapons, var_682b9bfeaa50e087, weapongroupmap) {
  filteredweapons = [];
  var_914a1f892065dd75 = arrayremoveduplicates(weapongroupmap);
  println("<dev string:xe4>" + var_914a1f892065dd75);
  var_9c64a68c64bc383b = 0;

  foreach(group in var_914a1f892065dd75) {
    if(issubstr(group, var_682b9bfeaa50e087)) {
      var_9c64a68c64bc383b = 1;
      break;
    }
  }

  if(!var_9c64a68c64bc383b) {
    println("<dev string:xfb>" + var_682b9bfeaa50e087 + "<dev string:x112>");
    println("<dev string:x154>" + var_914a1f892065dd75);
    return filteredweapons;
  }

  foreach(weapon in weapons) {
    if(weapongroupmap[weapon] && issubstr(weapongroupmap[weapon], var_682b9bfeaa50e087)) {
      filteredweapons[weapon] = weapon;
    }
  }

  return filteredweapons;
}

function private function_45f84e904c1a7cdf() {
  var_c90c9afe6d0dcc94 = [];

  if(!isDefined(level.weaponmapdata)) {
    return var_c90c9afe6d0dcc94;
  }

  foreach(weaponref in level.weaponmapdata) {
    weaponname = weaponref.assetname;
    var_c90c9afe6d0dcc94[weaponname] = weapon::getweapongroup(weaponname);
  }

  return var_c90c9afe6d0dcc94;
}

function function_df8366343ba303ce(weaponname) {
  if(weaponexists(weaponname) || weapon::iskillstreakweapon(weaponname)) {
    return weaponname;
  }

  weaponroot = weapon::getweaponrootname(weaponname);
  return level.weaponmapdata[weaponroot].assetname;
}

function function_6dda5420f89b8cef(rootname, variantid, hasnvg) {
  return weapon::buildweapon(rootname, undefined, undefined, undefined, variantid, undefined, undefined, undefined, hasnvg);
}

function private function_d96f02da8ab756b7(var_5e31942f35f202f4) {
  if(!var_5e31942f35f202f4) {
    return;
  }

  curr_time = self getanimtime(var_5e31942f35f202f4);
  prev_time = curr_time;
  var_445e2df3fd650d45 = 0;

  while(prev_time <= 0.99) {
    waitframe();
    curr_time = self getanimtime(var_5e31942f35f202f4);

    if(curr_time == prev_time) {
      break;
    }

    if(!var_445e2df3fd650d45) {
      autotests::function_9b1a7c6c9511053d("Animation {" + var_5e31942f35f202f4 + "} is progressing, waiting for it to finish...");
      var_445e2df3fd650d45 = 1;
    }

    prev_time = curr_time;
  }

  if(var_445e2df3fd650d45) {
    autotests::function_9b1a7c6c9511053d("Animation {" + var_5e31942f35f202f4 + "} has finished.");
  }
}

function function_ab05963c9d40f68c(weapon, var_424bc25c72551818 = 0, delay = 0, var_f76294d59bd8b3f4 = 0) {
  var_1ccbe98ef43bb866 = [];

  if(var_424bc25c72551818 && var_f76294d59bd8b3f4) {
    foreach(var_b2f04593d18c5ff8 in self getactiveanimations()) {
      if(var_b2f04593d18c5ff8["animation"]) {
        var_1ccbe98ef43bb866[var_1ccbe98ef43bb866.size] = var_b2f04593d18c5ff8["animation"];
      }
    }
  }

  self takeallweapons();
  self giveweapon(weapon);

  if(var_424bc25c72551818) {
    if(delay > 0) {
      wait delay;
    }

    if(var_f76294d59bd8b3f4) {
      waitframe();
      waitframe();
      waitframe();

      foreach(var_b2f04593d18c5ff8 in self getactiveanimations()) {
        var_475f080948b947d4 = var_b2f04593d18c5ff8["animation"];

        if(!var_475f080948b947d4 || arraycontains(var_1ccbe98ef43bb866, var_475f080948b947d4)) {
          continue;
        }

        function_d96f02da8ab756b7(var_475f080948b947d4);
      }

      autotests::function_9b1a7c6c9511053d("Waiting for standing idle animation to finish...");
      function_d96f02da8ab756b7(self getactiveanimations()[0]["animation"]);
    }

    autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "weapon");
    waitframe();
    autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "weapon");
  }
}

function function_621215cb1817ee55(weaponname, variantid) {
  if(variantid == 0) {
    return {
      #var_249383f624f5ada3: 0, #variantid: 0
    };
  }

  variants = getweaponblueprintnames(function_df8366343ba303ce(weaponname));

  foreach(var_249383f624f5ada3, var_212a81f87f25c351 in variants) {
    if(var_212a81f87f25c351 == variantid) {
      return {
        #var_249383f624f5ada3: var_249383f624f5ada3, #variantid: variantid
      };
    }
  }
}

function function_3d7814ac5020182(blueprintname) {
  weaponname = weapon::getweaponrootname(blueprintname);

  if(weaponname == blueprintname) {
    return function_621215cb1817ee55(weaponname, 0);
  }

  variants = getweaponblueprintnames(function_df8366343ba303ce(blueprintname));
  var_453762dcdd048ca2 = getxhashasset(blueprintname);

  foreach(var_249383f624f5ada3, variantid in variants) {
    if(var_453762dcdd048ca2 == var_249383f624f5ada3) {
      return {
        #var_249383f624f5ada3: var_249383f624f5ada3, #variantid: variantid
      };
    }
  }
}

function private function_dd224316964dad28(hashstring) {
  return getsubstr(hashstring, 3, hashstring.size - 1);
}

function private function_f5a0d68ba44f714e() {
  weaponlist = function_b1e78006d75ee4f3();
  var_dd01159ca20dc08d = [];

  foreach(weapon in weaponlist) {
    rootname = weapon::getweaponrootname(weapon);
    assetname = function_df8366343ba303ce(rootname);

    foreach(var_249383f624f5ada3, variantid in getweaponblueprintnames(weapon)) {
      var_dd01159ca20dc08d[var_249383f624f5ada3] = {
        #var_249383f624f5ada3: var_249383f624f5ada3, #variantid: variantid, #assetname: assetname, #weaponname: rootname
      };
    }
  }

  self.var_dd01159ca20dc08d = var_dd01159ca20dc08d;
  return var_dd01159ca20dc08d;
}

function private function_9e822deed44d52d6(var_249383f624f5ada3) {
  var_dd01159ca20dc08d = self.var_dd01159ca20dc08d;

  if(!isDefined(var_dd01159ca20dc08d)) {
    var_dd01159ca20dc08d = function_f5a0d68ba44f714e();
  }

  return var_dd01159ca20dc08d[var_249383f624f5ada3];
}

function get_weapon_info(var_23986f5ff3f49f24) {
  if(isxhashasset(var_23986f5ff3f49f24)) {
    return function_9e822deed44d52d6(var_23986f5ff3f49f24);
  } else if(issubstr(var_23986f5ff3f49f24, "#a")) {
    substring = function_dd224316964dad28(var_23986f5ff3f49f24);
    xhash = getxhashasset(substring);
    return function_9e822deed44d52d6(xhash);
  } else if(issubstr(var_23986f5ff3f49f24, "#x")) {
    xhash = getxhashasset(var_23986f5ff3f49f24);
    return function_9e822deed44d52d6(xhash);
  }

  variant = function_3d7814ac5020182(var_23986f5ff3f49f24);
  return {
    #var_249383f624f5ada3: variant.var_249383f624f5ada3, #variantid: variant.variantid, #assetname: function_df8366343ba303ce(var_23986f5ff3f49f24), #weaponname: weapon::getweaponrootname(var_23986f5ff3f49f24)
  };
}

function function_a4a0ea350bfad522(weaponinfo) {
  assetname = weaponinfo.assetname;

  if(weaponinfo.variantid) {
    assetname = function_dd224316964dad28(string(weaponinfo.var_249383f624f5ada3));

    assetname = getxhashsourcename(weaponinfo.var_249383f624f5ada3);
  }

  return assetname;
}

function function_b1e78006d75ee4f3(validationfunction, var_682b9bfeaa50e087) {
  weapons = [];

  if(!isDefined(level.weaponmapdata)) {
    return weapons;
  }

  gametype = toupper(game_utility::getgametype());
  var_f1c5fac94abfd027 = getdvarint(@ "hash_a29d35a0c7f7307b", 1);
  projectname = "";

  if(var_f1c5fac94abfd027) {
    projectname = autotests_utility::function_2da7d4694fda2fdd();
  }

  var_b5ac66ae22fbb45d = var_682b9bfeaa50e087 == "primary";
  var_79935c6ce681d93d = var_682b9bfeaa50e087 == "secondary";
  var_35494eb1b8fb41f5 = var_682b9bfeaa50e087 && var_682b9bfeaa50e087 != "all" && !var_b5ac66ae22fbb45d && !var_79935c6ce681d93d;

  foreach(weaponref in level.weaponmapdata) {
    weaponname = weaponref.assetname;

    if(projectname && !isstartstr(weaponname, projectname)) {
      continue;
    }

    if(!weaponexists(weaponname)) {
      continue;
    }

    rootname = weapon::getweaponrootname(weaponname);

    if(!level.weaponmapdata[rootname].assetname) {
      continue;
    }

    weaponobj = weapon::buildweapon(rootname);

    if(!isDefined(weaponobj)) {
      continue;
    }

    if(validationfunction && ![[validationfunction]](weaponobj)) {
      continue;
    }

    if(var_b5ac66ae22fbb45d && !weapon::iscacprimaryweapon(weaponobj)) {
      continue;
    }

    if(var_79935c6ce681d93d && !weapon::iscacsecondaryweapon(weaponobj)) {
      continue;
    }

    gamemodes = weapon::function_c37ac3c4f987e506(weaponname, #"availablegamemodes");

    if(gamemodes) {
      gamemodelist = strtok(gamemodes, ",");

      if(!function_f02c63b99c9614c9(gamemodelist, gametype)) {
        continue;
      }
    }

    if(weapon::function_c37ac3c4f987e506(weaponname, #"inventorytype") == "item") {
      continue;
    }

    weapons[weaponname] = weaponname;
  }

  if(var_35494eb1b8fb41f5) {
    weapongroupmap = function_45f84e904c1a7cdf();
    weapons = function_ba62824e82d0beae(weapons, var_682b9bfeaa50e087, weapongroupmap);
  }

  return weapons;
}

function function_dc598beaf588c3d0(var_51f2fb6bd8a20fdc, validationfunction = undefined, var_edcd564c889c9c58 = undefined) {
  if(!isDefined(level.weaponmapdata)) {
    println("<dev string:x16e>");
    return [];
  }

  weaponfilter = var_51f2fb6bd8a20fdc.var_875fc462a0bca171.named["weapon_filter"] ? var_51f2fb6bd8a20fdc.var_875fc462a0bca171.named["weapon_filter"] : "all";
  var_4194d7da13833440 = function_b1e78006d75ee4f3(validationfunction, weaponfilter);

  if(var_edcd564c889c9c58) {
    filteredweapons = [];

    foreach(weaponname in var_4194d7da13833440) {
      rootname = weapon::getweaponrootname(weaponname);
      var_2a0da2feecf09fd8 = weapon::function_c37ac3c4f987e506(rootname, #"hash_3b8e37d3b3f71efb", "All");

      if(!autotests_utility::function_16e4b52e47772eb5({
          #var_edcd564c889c9c58: var_2a0da2feecf09fd8
        }, var_edcd564c889c9c58)) {
        continue;
      }

      filteredweapons[weaponname] = weaponname;
    }

    var_4194d7da13833440 = filteredweapons;
  }

  if(!var_4194d7da13833440.size) {
    println("<dev string:x1ce>" + weaponfilter + "<dev string:x214>");
    return [];
  }

  var_2f9d52277cc393a9 = var_51f2fb6bd8a20fdc.var_875fc462a0bca171.named["all_blueprints"];
  all_blueprints = !(var_2f9d52277cc393a9 == "false" || var_2f9d52277cc393a9 == "0");
  println("<dev string:x217>" + var_4194d7da13833440.size + "<dev string:x23a>" + all_blueprints);
  return function_e11d086c284153d1(var_4194d7da13833440, all_blueprints, function_1c6ae705f220dfb5());
}

function function_81bac1a13de224eb(weaponname) {
  var_6ded2c88d12cb997 = level.attachmentslotarray;
  attachments = [];

  foreach(slot in var_6ded2c88d12cb997) {
    var_cc933eed59af74c = function_9fc69cab0bc56f78(weaponname, slot);
    var_99637a8a8fe66665 = [];

    foreach(attachment in var_cc933eed59af74c) {
      if(weapon::attachmentisselectable(weaponname, attachment)) {
        var_99637a8a8fe66665[var_99637a8a8fe66665.size] = attachment;
      }
    }

    if(var_99637a8a8fe66665.size != 0) {
      attachments[slot] = var_99637a8a8fe66665;
    }
  }

  return attachments;
}

function function_9fc69cab0bc56f78(weaponname, slot, includeall = 1) {
  return function_2e5ecdd8ac47f308(weaponname, slot, includeall);
}

function private function_dda8da2f2622316f(weaponasset, blocker, target) {
  var_4f1c71ddb91a0cb8 = getattachmentbasetypesblocked(weaponasset, blocker);

  if(var_4f1c71ddb91a0cb8.size > 0 && arraycontains(var_4f1c71ddb91a0cb8, getattachmentbasetype(weaponasset, target))) {
    return true;
  }

  targetslot = getattachmentslot(weaponasset, target);
  blockedslots = getattachmentslotsblocked(weaponasset, blocker);

  if(blockedslots.size > 0 && arraycontains(blockedslots, targetslot)) {
    return true;
  }

  blockedattachments = getattachmentsblocked(weaponasset, blocker);

  if(blockedattachments.size > 0 && arraycontains(blockedattachments, target)) {
    return true;
  }

  return false;
}

function private function_60b244c4a1bd814b(weaponasset, var_a901c8c5df3a7de0, var_a901cbc5df3a8479) {
  return function_dda8da2f2622316f(weaponasset, var_a901c8c5df3a7de0, var_a901cbc5df3a8479) || function_dda8da2f2622316f(weaponasset, var_a901cbc5df3a8479, var_a901c8c5df3a7de0);
}

function private function_2beb64c09618727d(weaponasset, candidate, var_2dee7dd5d8a924a5) {
  foreach(var_97f438d53c5d45e in var_2dee7dd5d8a924a5) {
    if(function_60b244c4a1bd814b(weaponasset, candidate, var_97f438d53c5d45e)) {
      return true;
    }
  }

  return false;
}

function function_9ee3a17ef9d3b76b(weaponasset, var_e3444274e2b233fd) {
  var_b8604eef8a85715f = [];

  foreach(slot, var_2c74d92a16e02a86 in var_e3444274e2b233fd) {
    var_b8604eef8a85715f[slot] = arraycopy(var_2c74d92a16e02a86);
  }

  var_d96acf5f17b5ccb5 = [];

  foreach(var_1f8c780d5cb61f97, var_c36eb9d5b06e2483 in var_e3444274e2b233fd) {
    foreach(var_11ffa02f63c3d786 in var_c36eb9d5b06e2483) {
      if(!arraycontains(var_b8604eef8a85715f[var_1f8c780d5cb61f97], var_11ffa02f63c3d786)) {
        continue;
      }

      var_2dee7dd5d8a924a5 = [var_11ffa02f63c3d786];
      var_b8604eef8a85715f[var_1f8c780d5cb61f97] = arrayremove(var_b8604eef8a85715f[var_1f8c780d5cb61f97], var_11ffa02f63c3d786);

      foreach(var_b7cae4f0e28a4293, var_de219c9822c5c0f7 in var_e3444274e2b233fd) {
        if(var_b7cae4f0e28a4293 == var_1f8c780d5cb61f97) {
          continue;
        }

        foreach(candidate in var_b8604eef8a85715f[var_b7cae4f0e28a4293]) {
          if(function_2beb64c09618727d(weaponasset, candidate, var_2dee7dd5d8a924a5)) {
            continue;
          }

          var_2dee7dd5d8a924a5[var_2dee7dd5d8a924a5.size] = candidate;
          var_b8604eef8a85715f[var_b7cae4f0e28a4293] = arrayremove(var_b8604eef8a85715f[var_b7cae4f0e28a4293], candidate);
          break;
        }
      }

      var_d96acf5f17b5ccb5[var_d96acf5f17b5ccb5.size] = var_2dee7dd5d8a924a5;
    }
  }

  var_3cd0c5eccac281ad = 1;

  foreach(var_fe0fb4248caffea7, remaining in var_b8604eef8a85715f) {
    foreach(var_947230f6d626715d in remaining) {
      println("<dev string:x25c>" + var_947230f6d626715d + "<dev string:x28d>" + var_fe0fb4248caffea7 + "<dev string:x297>");
      var_3cd0c5eccac281ad = 0;
    }
  }

  if(var_3cd0c5eccac281ad) {
    println("<dev string:x2b4>" + weaponasset + "<dev string:x2c4>" + var_d96acf5f17b5ccb5.size + "<dev string:x2c8>");
  }

  return var_d96acf5f17b5ccb5;
}

function function_dc93bcf214d1e2ab(blueprints, var_1a6ceb624e9fcbf1) {
  var_69231c3b36769e5c = [];
  var_c57fafbd1f711bf1 = undefined;

  switch (var_1a6ceb624e9fcbf1) {
    case #"hash_7f2623a6643aae70":
      var_c57fafbd1f711bf1 = &function_9ee3a17ef9d3b76b;
      break;
    case #"hash_582a3b8c6dc57f85":
      println("<dev string:x2ea>");
      return;
    default:
      println("<dev string:x359>" + var_1a6ceb624e9fcbf1 + "<dev string:x3a1>");
      return;
  }

  if(!isDefined(level.var_ac6454f7b690a35b)) {
    level.var_ac6454f7b690a35b = [];
  }

  foreach(blueprint in blueprints) {
    weaponinfo = get_weapon_info(blueprint);

    if(!weaponinfo || !weaponinfo.assetname) {
      println("<dev string:x3d7>" + blueprint + "<dev string:x40a>");
      continue;
    }

    if(!isDefined(level.var_ac6454f7b690a35b[weaponinfo.assetname])) {
      var_d192fcef1961dbc1 = function_81bac1a13de224eb(weaponinfo.assetname);
      level.var_ac6454f7b690a35b[weaponinfo.assetname] = [[var_c57fafbd1f711bf1]](weaponinfo.assetname, var_d192fcef1961dbc1);
      println("<dev string:x42a>" + level.var_ac6454f7b690a35b[weaponinfo.assetname].size + "<dev string:x44a>" + weaponinfo.assetname + "<dev string:x214>");
    }

    configs = level.var_ac6454f7b690a35b[weaponinfo.assetname];

    if(!configs.size) {
      continue;
    }

    foreach(index, _ in configs) {
      var_69231c3b36769e5c[var_69231c3b36769e5c.size] = blueprint + "$" + string(index);
    }
  }

  return var_69231c3b36769e5c;
}