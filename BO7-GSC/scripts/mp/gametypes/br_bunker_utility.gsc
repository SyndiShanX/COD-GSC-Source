/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_bunker_utility.gsc
******************************************************/

#using script_16ea1b94f0f381b3;
#using script_3ceee332bf1eaf4b;
#using scripts\common\anim;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br_keypad_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\game_utility;

#namespace br_bunker_utility;

function init() {
  initbunkeranims();
  initbunkervfx();
  function_7e2e5e59c6f214cc();
  scriptable::scriptable_addusedcallbackbypart("maphint_keypad_bunker_interior", &keypadscriptableused);
  level.bunker_doors = [];
}

#using_animtree("animated_props");

function initbunkeranims() {
  level.scr_animtree["bunker_door"] = #animtree;
  level.scr_anim["bunker_door"]["door_open"] = % mp_verdansk_bunkerdoor_open;
  level.scr_anim["bunker_door"]["door_open_puzzle"] = % mp_verdansk_bunkerdoor_open_puzzle;
}

function initbunkervfx() {
  level._effect["vfx_br_bunker_open"] = loadfxasset("vfx_iw8_br_gameplay_bunker_open");
  level._effect["vfx_br_bunker_open_2"] = loadfxasset("vfx_iw8_br_gameplay_bunker_open_2");
  level._effect["vfx_br_bunker_open_puzzle"] = loadfxasset("vfx_iw8_br_gameplay_bunker_open_puzzle");
  level._effect["vfx_br_bulb_lensflare_green"] = loadfxasset("vfx_iw8_br_gen_amb_bulb_lf_green");
  level._effect["vfx_br_bulb_lensflare_red"] = loadfxasset("vfx_iw8_br_gen_amb_bulb_lf_red");
  level._effect["vfx_br_bunker_screen_crashed"] = loadfxasset("vfx_iw8_br_gameplay_bunker_screen_crashed");
  level._effect["vfx_br_bunker_screen_rebooting"] = loadfxasset("vfx_iw8_br_gameplay_bunker_screen_rebooting");
  level._effect["vfx_br_bunker_screen_ready"] = loadfxasset("vfx_t10_gameplay_bunker_screen_ready_02");
  level._effect["vfx_br_bunker_screen_crashed2"] = loadfxasset("vfx_iw8_br_gameplay_bunker_screen_crashed2");
  level._effect["vfx_br_bunker_screen_rebooting2"] = loadfxasset("vfx_iw8_br_gameplay_bunker_screen_rebooting2");
  level._effect["vfx_br_bunker_screen_countdown"] = loadfxasset("vfx_iw8_br_gameplay_bunker_screen_countdown");
}

function function_7e2e5e59c6f214cc() {
  if(!isDefined(level.bunkervolumes)) {
    level.bunkervolumes = arraycombine(getEntArray("DenyBunkerSpawnZone", "script_noteworthy"), getnoentvolumearray("DenyBunkerSpawnZone", "script_noteworthy"));
  }
}

function function_5f3fda39a064e862(origin) {
  if(!isDefined(level.bunkervolumes)) {
    return false;
  }

  foreach(volume in level.bunkervolumes) {
    if(isDefined(volume) && ispointinvolume(origin, volume)) {
      return true;
    }
  }

  return false;
}

function initbunkerdoor(door, openable, var_704c8e44b4b18847) {
  if(!door isscriptableinstance()) {
    if(isDefined(door.target)) {
      parts = getEntArray(door.target, #targetname);

      foreach(part in parts) {
        if(part.script_noteworthy == "right_door_clip") {
          door.clipleft = part;
          door.clipleft setnonstick(1);
          continue;
        }

        if(part.script_noteworthy == "left_door_clip") {
          door.clipright = part;
          door.clipright setnonstick(1);
        }
      }
    }

    door.animname = "bunker_door";
    door animation::setanimtree();

    if(!var_704c8e44b4b18847) {
      level thread initbunkerdooreffects(door, openable);
    }
  }

  forward = anglesToForward(door.angles);
  patchposition = door.origin + (0, 0, -110) + forward * -128;
  patch = spawnscriptable("clip256x256x256", patchposition, door.angles);
  door.addedcollision = patch;
  level.bunker_doors[level.bunker_doors.size] = door;
}

function initbunkerdooreffects(door, openable) {
  wait 10;
  forward = anglesToForward(door.angles);
  effectposition = door.origin + (0, 0, 109) + forward * 12.5;
  door.lightscriptable = spawnscriptable("bunker_active_indicator_light", effectposition);

  if(openable) {
    door.lightscriptable setscriptablepartstate("bunker_active_indicator_light", "active");
  }
}

function openbunkerdoor(door, var_c71bb443dc77debf, var_6aff7d489731ae35, overrideanim) {
  if(door isscriptableinstance()) {
    door setscriptablepartstate("body", "open");

    if(isDefined(door.addedcollision)) {
      door.addedcollision freescriptable();
    }

    return;
  }

  dooranim = overrideanim ?? "door_open";
  door thread animation::anim_single_solo(door, dooranim);

  if(soundexists("br_bunker_door_open_01")) {
    door playSound("br_bunker_door_open_01");
  }

  if(var_c71bb443dc77debf && isDefined(var_6aff7d489731ae35)) {
    spawnbunkerloot(door.origin, var_6aff7d489731ae35);
  }

  animlength = getanimlength(level.scr_anim["bunker_door"][dooranim]);
  var_e4f49461e25ed002 = animlength - 8.1;
  var_741601a247f64cbf = spawnscriptable("x1_bunker_door_01_anim_open", door.origin, door.angles);
  waitframe();

  if(isDefined(door.clipleft) && isDefined(door.clipright)) {
    if(isDefined(door.addedcollision)) {
      door.addedcollision freescriptable();
    }

    wait 8;
    forward = anglesToForward(door.angles);
    door.clipleft.origin += forward * -3;
    door.clipright.origin += forward * -3;
    door.clipleft rotateTo(door.clipleft.angles - (0, 90, 0), 5, 0.2, 0.8);
    door.clipright rotateTo(door.clipright.angles + (0, 90, 0), 5, 0.2, 0.8);

    if(soundexists("br_bunker_door_open_02")) {
      door playSound("br_bunker_door_open_02");
    }

    wait var_e4f49461e25ed002;
    var_741601a247f64cbf setscriptablepartstate("body", "enabled");
    wait 0.1;
    door hide();
    door.clipleft delete();
    door.clipright delete();
    return;
  }

  wait 8;

  if(soundexists("br_bunker_door_open_02")) {
    door playSound("br_bunker_door_open_02");
  }

  wait var_e4f49461e25ed002;

  if(isDefined(door.addedcollision)) {
    door.addedcollision freescriptable();
  }

  var_741601a247f64cbf setscriptablepartstate("body", "enabled");
  wait 0.1;
  door hide();
}

function function_570a0e83663d22a4(var_2f547c6af0feaed8) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_c6faccf83c5057b0 = utility::getStructArray(var_2f547c6af0feaed8, "targetname");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  foreach(rewardstruct in var_c6faccf83c5057b0) {
    spawnoptions = common_item::function_bc5ff2958b71a708(rewardstruct.origin, rewardstruct.angles);
    spawnoptions.critical = 1;
    scriptable = common_item::items_spawnitemfromscriptable(rewardstruct.script_noteworthy, undefined, spawnoptions);
  }
}

function spawnbunkerloot(var_64ac9b28db7682c1, var_8cfffa654045dbb7) {
  if(!isDefined(level.br_pickups)) {
    return;
  }

  masterlootnode = getclosestmatchingmasterlootnode(var_64ac9b28db7682c1, var_8cfffa654045dbb7);
  allloot = utility::getStructArray(masterlootnode.target, "targetname");
  cache_lege = [];
  cache_basic = [];
  var_4717f8260cd3f891 = [];
  remainingloot = [];
  var_5aad8cd96cc5effd = getdvarint(@ "hash_35a1a079b733daae", 3);
  var_e8e9180d9cd05733 = getdvarint(@ "hash_357e9279b70d742c", 5);
  var_f39710f30b56434c = getdvarint(@ "hash_76cd14e5d929a7a7", 3);
  var_55d2ef2053578e5e = getdvarint(@ "hash_76f002e5d94fc7c9", 5);

  foreach(item in allloot) {
    if(item.script_noteworthy == "br_loot_cache_lege") {
      cache_lege[cache_lege.size] = item;
      continue;
    }

    if(item.script_noteworthy == "br_loot_cache") {
      cache_basic[cache_basic.size] = item;
      continue;
    }

    if(issubstr(item.script_noteworthy, "uniqueLootItem")) {
      var_4717f8260cd3f891[var_4717f8260cd3f891.size] = item;
      continue;
    }

    remainingloot[remainingloot.size] = item;
  }

  numtospawn = randomintrange(var_5aad8cd96cc5effd, var_e8e9180d9cd05733);
  cache_lege = utility::array_randomize(cache_lege);
  cache_basic = utility::array_randomize(cache_basic);

  for(i = 0; i < numtospawn; i++) {
    if(isDefined(cache_lege[i])) {
      scriptable = spawnscriptable(cache_lege[i].script_noteworthy, cache_lege[i].origin, cache_lege[i].angles);
      pickups::registerscriptableinstance(scriptable);
    }
  }

  numtospawn = randomintrange(var_f39710f30b56434c, var_55d2ef2053578e5e);

  for(i = 0; i < numtospawn; i++) {
    if(isDefined(cache_basic[i])) {
      scriptable = spawnscriptable(cache_basic[i].script_noteworthy, cache_basic[i].origin, cache_basic[i].angles);
      pickups::registerscriptableinstance(scriptable);
    }
  }

  foreach(index, item in var_4717f8260cd3f891) {
    if(isDefined(item.script_noteworthy)) {
      var_ff8a64bbdcb0a928 = uniquelootitemlookup(item.script_noteworthy);
      count = getitemcount(var_ff8a64bbdcb0a928);
      adjustedorigin = item.origin;
      adjustedangles = item.angles;

      if(item.script_noteworthy == "uniqueLootItem_1") {
        if(level.mapname == "mp_bm_bunker01") {
          switch (index) {
            case 0:
              continue;
            case 1:
              adjustedorigin = (1969, 639, 68);
              adjustedangles = (0, 106.6, 75);
              break;
            case 2:
              adjustedorigin = (1962, 665, 68);
              adjustedangles = (0, 106.6, 75);
              break;
          }
        } else if(game_utility::isdonetskmap()) {
          switch (index) {
            case 0:
              continue;
            case 1:
              adjustedorigin = (-3858, 62596, 573);
              adjustedangles = (0, 106.6, 75);
              break;
            case 2:
              adjustedorigin = (-3850, 62571, 573);
              adjustedangles = (0, 106.6, 75);
              break;
          }
        }
      }

      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(adjustedorigin, adjustedangles);
      scriptable = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(var_ff8a64bbdcb0a928, count, spawnoptions);

      if(isDefined(scriptable)) {
        scriptable.uniquelootitemid = item.script_noteworthy;
      }
    }
  }

  foreach(item in remainingloot) {
    if(isDefined(item.script_noteworthy)) {
      var_a2df0c82c76f136f = item.script_noteworthy;

      if(item.script_noteworthy == "jugg_minigun") {
        if(getdvarint(@ "hash_7b80600d0cf3b471", 1) == 0) {
          continue;
        }

        var_a2df0c82c76f136f = "brloot_weapon_lm_dblmg_lege";
      } else if(item.script_noteworthy == "jugg_minigun_chance") {
        roll = randomintrange(1, 100);

        if(roll > getdvarint(@ "hash_aab4799a77e73a1d", 25)) {
          continue;
        } else {
          var_a2df0c82c76f136f = "brloot_weapon_lm_dblmg_lege";
        }
      }

      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(item.origin, item.angles);
      count = getitemcount(var_a2df0c82c76f136f);
      namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(var_a2df0c82c76f136f, count, spawnoptions);
    }
  }
}

function getitemcount(var_a2df0c82c76f136f) {
  if(isDefined(level.br_lootiteminfo[var_a2df0c82c76f136f])) {
    return level.br_lootiteminfo[var_a2df0c82c76f136f].fullweaponobj.clipsize;
  }

  if(isDefined(level.var_9a6a4b42eba220f6[var_a2df0c82c76f136f])) {
    return level.var_9a6a4b42eba220f6[var_a2df0c82c76f136f];
  }

  return 1;
}

function uniquelootitemlookup(index) {
  switch (index) {
    case #"hash_649fa7031bfd7683":
      return "brloot_weapon_bp_reward_sm_mpapa7_lege";
    case #"hash_649fa8031bfd7816":
      return "brloot_weapon_bp_reward_sm_mpapa7_lege";
    default:
      return "brloot_weapon_bp_reward_sm_mpapa7_lege";
  }
}

function getclosestmatchingmasterlootnode(var_64ac9b28db7682c1, var_8cfffa654045dbb7) {
  var_fff7db898f3b9bdf = utility::getStructArray(var_8cfffa654045dbb7, "targetname");

  if(isDefined(var_fff7db898f3b9bdf)) {
    if(var_fff7db898f3b9bdf.size == 1) {
      return var_fff7db898f3b9bdf[0];
    }

    closestnode = undefined;
    closestdist = undefined;

    for(i = 0; i < var_fff7db898f3b9bdf.size; i++) {
      dist = distance2dsquared(var_64ac9b28db7682c1, var_fff7db898f3b9bdf[i].origin);

      if(!isDefined(closestdist) || dist < closestdist) {
        closestdist = dist;
        closestnode = var_fff7db898f3b9bdf[i];
      }
    }

    return closestnode;
  }
}

function adjustuniqueitemposition(item) {
  if(iscloseto(item.angles[1], 106, 1)) {
    forward = anglesToForward(item.angles);
    return [item.origin + forward * 30, (item.angles[0], 106, 90)];
  } else if(iscloseto(item.angles[1], 90, 1)) {
    forward = anglesToForward(item.angles);
    return [item.origin - forward * 10, item.angles];
  } else if(iscloseto(item.angles[1], 70, 1)) {
    return [item.origin, (item.angles[0], item.angles[1], 0)];
  }

  return [item.origin, item.angles];
}

function iscloseto(value1, value2, tolerance) {
  return abs(value1 - value2) <= tolerance;
}

function disablelootbunkercachelocations() {
  diablecachesaroundorigin((-17923, -42192, -252));
  diablecachesaroundorigin((-15045, 45467, -186));
  diablecachesaroundorigin((1992, 38955, 1378));
  diablecachesaroundorigin((49764, 34322, 206));
  diablecachesaroundorigin((52510, -32696, -119));
  diablecachesaroundorigin((47158, -10562, 131));
  diablecachesaroundorigin((-39282, -2005, -78));
  diablecachesaroundorigin((41919, -41349, -580));
  diablecachesaroundorigin((-38426, -19360, 403));
  diablecachesaroundorigin((21085, 16700, 246));
  diablecachesaroundorigin((17893, -34039, -561));
}

function disablebunker11cachelocations() {
  diablecachesaroundorigin((-4337, 62466, 580));
}

function diablecachesaroundorigin(origin) {
  caches = getunusedlootcachepoints(origin, 2000, 0, 0);

  foreach(cacheloc in caches) {
    if(iscloseto(origin[2], cacheloc.origin[2], 100)) {
      disablelootspawnpoint(cacheloc.index);
    }
  }
}

function keypadscriptableused(instance, part, state, player, bautouse, usestring) {
  level thread _keypadscriptableused(instance, part, state, player, bautouse);
}

function _keypadscriptableused(instance, part, state, player, bautouse) {
  assert(part == "<dev string:x24>" || part == "<dev string:x43>" || part == "<dev string:x5a>");
  instance setscriptablepartstate(part, "off");
  player keypad_playerinteractwithkeypadloop(instance);

  if(isDefined(player)) {
    player br_keypad_util::playersetkeypadstateindex(0);
  }

  wait 1;
  instance setscriptablepartstate(part, "on");
}

function keypad_playerinteractwithkeypadloop(instance) {
  level endon(#"game_ended");
  self endon(#"hash_106f948c86580e1a");
  thread function_a189599b7bd1b7f0();
  thread keypad_damagedeathdisconnectwatch(instance);
  thread function_6a6dbaffde604974();
  thread keypad_playeridlewatch();
  thread function_1a9db30014f44d43();
  br_keypad_util::playersetkeypadstateindex(1);
  codelength = 8;

  if(isDefined(instance.script_codelength)) {
    codelength = instance.script_codelength;
  }

  br_keypad_util::playersetkeypadcodelengthindex(codelength);

  while(isDefined(self) && br_keypad_util::getkeypadstatefromomnvar() != 0) {
    self waittill(#"luinotifyserver", message, value);

    if(isDefined(message)) {
      if(message == "submit_br_keypad") {
        if(getdvarint(@ "scr_br_bunker_keypad_refresh_idle_timer_on_try", 1)) {
          thread keypad_playeridlewatch();
        }

        if(isDefined(instance.code) && iscodecorrect(instance, value, codelength)) {
          br_keypad_util::playersetkeypadstateindex(2);
          self notify(#"hash_ae0075deb97de65d");
          instance.codestatus = 2;

          if(!instance.var_f026366dba547f4c) {
            utility::waittill_any_timeout(2, "luinotifyserver", "damage", "damage_armor");
          }

          if(isDefined(instance.successfunction)) {
            self[[instance.successfunction]](instance);
          }

          break;
        } else {
          if(soundexists("br_keypad_deny")) {
            playsoundatpos(self.origin, "br_keypad_deny");
          }

          instance.codestatus = 3;

          if(isDefined(instance.failfunction)) {
            self[[instance.failfunction]](instance);
          }

          br_keypad_util::playersetkeypadstateindex(3);
          msg = utility::waittill_any_timeout(2, "luinotifyserver");

          if(isDefined(self)) {
            if(msg == "timeout") {
              br_keypad_util::playersetkeypadstateindex(1);
            } else {
              br_keypad_util::playersetkeypadstateindex(0);
            }
          }
        }

        continue;
      }

      if(message == "exit_br_keypad") {
        instance.codestatus = 3;
        break;
      }
    }
  }

  self notify(#"hash_f9f3bfb2358365f1");
  self notify(#"hash_106f948c86580e1a");
}

function keypad_damagedeathdisconnectwatch(instance) {
  self endon(#"hash_106f948c86580e1a");
  self endon(#"hash_ae0075deb97de65d");
  level endon(#"game_ended");

  if(isDefined(instance.var_1715bfe721084ac4)) {
    if(!isarray(instance.var_1715bfe721084ac4)) {
      instance.var_1715bfe721084ac4 = [instance.var_1715bfe721084ac4];
    }

    utility::waittill_any_in_array(instance.var_1715bfe721084ac4);
  } else {
    utility::waittill_any("death", "disconnect", "damage", "damage_armor");
  }

  self notify(#"hash_106f948c86580e1a");
}

function function_6a6dbaffde604974() {
  self endon(#"hash_106f948c86580e1a");
  self endon(#"hash_ae0075deb97de65d");
  level endon(#"game_ended");
  self waittill(#"last_stand_enter");
  self notify(#"hash_106f948c86580e1a");
}

function keypad_playeridlewatch() {
  self endon(#"hash_106f948c86580e1a");
  self endon(#"hash_ae0075deb97de65d");
  self notify(#"keypad_playeridlewatch");
  self endon(#"keypad_playeridlewatch");
  wait getdvarint(@ "hash_778fef1bd71d5583", 30);
  self notify(#"hash_106f948c86580e1a");
}

function function_a189599b7bd1b7f0() {
  self endon(#"hash_106f948c86580e1a");
  self endon(#"hash_ae0075deb97de65d");
  level endon(#"game_ended");
  maxdistancesquared = getdvarint(@ "hash_3da3490eb0d776c5", 2000);
  origin = self.origin;

  while(distance2dsquared(origin, self.origin) < maxdistancesquared) {
    wait 1;
  }

  self notify(#"hash_106f948c86580e1a");
}

function function_1a9db30014f44d43() {
  self endon(#"hash_106f948c86580e1a");
  self endon(#"hash_ae0075deb97de65d");
  level endon(#"game_ended");
  utility::waittill_any("meatshield_victim_grabbed", "execution_begin_victim", "enter_live_ragdoll");
  self notify(#"hash_106f948c86580e1a");
}

function iscodecorrect(instance, value, codelength) {
  if(!isDefined(instance.code["string"])) {
    return;
  }

  if(isxhash(instance.code["string"])) {
    for(value = string(value); value.size < codelength; value = "0" + value) {}

    value = getxhash(value);
    var_da30b1e7f250b19f = instance.code["string"];
  } else {
    var_da30b1e7f250b19f = int(instance.code["string"]);
  }

  if(value == var_da30b1e7f250b19f) {
    return 1;
  }

  return 0;
}

function generatenumbercode_array(codelength, codestruct) {
  numbers = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];

  for(i = 0; i < codelength; i++) {
    numbers = utility::array_randomize(numbers);
    codestruct.code[i] = numbers[0];
    numbers = arrayremove(numbers, numbers[0]);
  }
}

function generatenumbercode(codelength, codestruct, var_71fe650fb28de5ec, var_17dc964f53444e27) {
  numbers = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
  codestruct.code = [];

  if(!isDefined(var_71fe650fb28de5ec)) {
    var_71fe650fb28de5ec = 0;
  } else {
    codestruct.code["doubles"] = [];
  }

  if(!isDefined(var_17dc964f53444e27)) {
    var_17dc964f53444e27 = 0;
  } else {
    codestruct.code["triples"] = [];
  }

  var_a66513ea28c35b25 = codelength - var_71fe650fb28de5ec - var_17dc964f53444e27 * 2;
  assert(var_a66513ea28c35b25 > var_71fe650fb28de5ec + var_17dc964f53444e27, "<dev string:x70>");
  numbers = utility::array_randomize(numbers);

  for(i = 0; i < var_a66513ea28c35b25; i++) {
    codestruct.code["array"][i] = numbers[i];
  }

  var_84c63112a61e13d2 = codestruct.code["array"];

  for(i = 0; i < var_71fe650fb28de5ec; i++) {
    var_b300a60c26eec3c6 = var_84c63112a61e13d2[i];
    codestruct.code["array"][codestruct.code["array"].size] = var_b300a60c26eec3c6;
    codestruct.code["doubles"][codestruct.code["doubles"].size] = var_b300a60c26eec3c6;
    var_84c63112a61e13d2 = arrayremove(var_84c63112a61e13d2, var_84c63112a61e13d2[i]);
  }

  for(i = 0; i < var_17dc964f53444e27; i++) {
    var_324963e21bb7d307 = var_84c63112a61e13d2[i];

    for(x = 0; x < 2; x++) {
      codestruct.code["array"][codestruct.code["array"].size] = var_324963e21bb7d307;
    }

    codestruct.code["triples"][codestruct.code["triples"].size] = var_324963e21bb7d307;
    var_84c63112a61e13d2 = arrayremove(var_84c63112a61e13d2, var_84c63112a61e13d2[i]);
  }

  codestruct.code["array"] = utility::array_randomize(codestruct.code["array"]);
  codestruct.code["string"] = "";

  foreach(num in codestruct.code["array"]) {
    newstring = string(num);
    codestruct.code["string"] = codestruct.code["string"] + newstring;
  }
}

function generatecodestoshow(code, var_5cf50a880c101f22, var_152ee830d62ac9e7, var_8b50a08f3b900b72) {
  assert(var_152ee830d62ac9e7 + var_8b50a08f3b900b72 <= 4, "<dev string:xb0>");

  if(var_152ee830d62ac9e7 > code["doubles"].size) {
    var_152ee830d62ac9e7 = 0;
  }

  if(var_8b50a08f3b900b72 > code["triples"].size) {
    var_8b50a08f3b900b72 = 0;
  }

  var_67d80654dedf2374 = 0;
  var_37a31041cdd01c13 = 0;
  remainingnumbers = utility::array_randomize(arrayremoveduplicates(code["array"]));
  var_a7882e80db7923c1 = [];

  for(i = 0; i < var_5cf50a880c101f22; i++) {
    if(var_67d80654dedf2374 < var_152ee830d62ac9e7) {
      var_7b20c3c2aea2d3c9 = code["doubles"][var_67d80654dedf2374];
      var_67d80654dedf2374++;
    } else if(var_37a31041cdd01c13 < var_8b50a08f3b900b72) {
      var_7b20c3c2aea2d3c9 = code["triples"][var_37a31041cdd01c13];
      var_37a31041cdd01c13++;
    } else {
      var_7b20c3c2aea2d3c9 = remainingnumbers[0];
    }

    var_a7882e80db7923c1[var_7b20c3c2aea2d3c9] = i + 1;
    remainingnumbers = arrayremove(remainingnumbers, var_7b20c3c2aea2d3c9);
  }

  var_1361e7143657396d = [];
  var_691e18e2f63e0a60 = getarraykeys(var_a7882e80db7923c1);

  foreach(index, num in var_691e18e2f63e0a60) {
    var_1361e7143657396d[index] = arraycopy(code["array"]);
    var_2b4bc9426108065c = 0;

    foreach(var_b771989ba1168801, codenum in var_1361e7143657396d[index]) {
      if(codenum === num && var_2b4bc9426108065c) {
        var_1361e7143657396d[index][var_b771989ba1168801] = "symbol" + var_a7882e80db7923c1[num];
        continue;
      }

      if(codenum === num && !var_2b4bc9426108065c) {
        var_2b4bc9426108065c = 1;
        continue;
      }

      if(arraycontains(var_691e18e2f63e0a60, codenum)) {
        var_1361e7143657396d[index][var_b771989ba1168801] = "symbol" + var_a7882e80db7923c1[codenum];
      }
    }
  }

  return var_1361e7143657396d;
}

function assigncodecomputersdisplaycodes(computerarray, displaycodes) {
  if(!computerarray || !displaycodes) {
    return;
  }

  computerarray = utility::array_randomize(computerarray);

  foreach(i, computer in computerarray) {
    if(i > displaycodes.size) {
      i = 0;
    }

    computer.scriptable.displaycodeindex = i;
  }
}

function getcodecomputerdisplaycode(codestruct, displaycodeindex) {
  return codestruct.displaycodes[displaycodeindex];
}

function lockscriptabledoors(scriptable) {
  if(isDefined(scriptable.doors)) {
    foreach(door in scriptable.doors) {
      door scriptabledoorfreeze(1);
    }
  }
}

function unlockscriptabledoors(scriptable) {
  if(isDefined(scriptable.doors)) {
    foreach(door in scriptable.doors) {
      door scriptabledoorfreeze(0);
    }
  }
}

function openscriptabledoors(scriptable, var_3216f5870364461) {
  foreach(door in scriptable.doors) {
    door scriptabledooropen("away", scriptable.origin);
  }

  if(var_3216f5870364461) {
    wait 1;
    lockscriptabledoors(scriptable);
  }
}

function closescriptabledoors(scriptable, var_3216f5870364461, var_86de6ca743297f50 = "") {
  thread function_54c1fe92d7a84e5d(scriptable, var_3216f5870364461, var_86de6ca743297f50);

  foreach(door in scriptable.doors) {
    door thread function_6a130b49958eef7d(door, var_3216f5870364461, var_86de6ca743297f50);
  }
}

function function_54c1fe92d7a84e5d(scriptable, var_3216f5870364461, var_86de6ca743297f50 = "") {
  level endon(#"game_ended");
  level endon("closing_door_canceled" + var_86de6ca743297f50);
  wait 1;
  level notify("closing_door_timeout" + var_86de6ca743297f50);

  if(var_3216f5870364461) {
    foreach(door in scriptable.doors) {
      if(!door scriptabledoorisclosed()) {
        closescriptabledoors(scriptable, var_3216f5870364461, var_86de6ca743297f50);
        break;
      }
    }
  }
}

function function_6a130b49958eef7d(door, var_3216f5870364461, var_86de6ca743297f50 = "") {
  level endon(#"game_ended");
  level endon("closing_door_timeout" + var_86de6ca743297f50);
  level endon("closing_door_canceled" + var_86de6ca743297f50);
  door scriptabledoorclose(1);

  if(var_3216f5870364461) {
    while(!door scriptabledoorisclosed()) {
      waitframe();
    }

    door scriptabledoorfreeze(1);
  }
}