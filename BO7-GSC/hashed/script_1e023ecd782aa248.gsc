/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e023ecd782aa248.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using script_1f01ba433c716f7f;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_499d04fa6ff12c91;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4fa22bc28608e9bd;
#using script_7fb36ba07573578a;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\objective_marker_bundle_helper;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\ai_behavior;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\radiation;

#namespace aether_storm;

function private autoexec __init__system__() {
  system::register(#"aether_storm", #"radiation", undefined, &function_2d60b4d1db2d5e1a);
}

function private function_2d60b4d1db2d5e1a() {
  function_b42a215c1050abbe(4);
  utility::flag_set("aether_storm_post_main");
  thread init();
}

function init(var_973d23a618da60a5 = 0, var_1d322c03deede25b = 0, var_fc796b17f78925c5 = 0) {
  if(getdvarint(@ "aether_storm_enabled", 1) == 0) {
    return;
  }

  utility::flag_wait("aether_storm_post_main");
  level.aether_storm = spawnStruct();
  var_6c67af4d600eac39 = ob::function_8e85a31e9afefe86();

  if(!var_6c67af4d600eac39.stormenabled) {
    return;
  }

  level.aether_storm.var_274f3d593d1a5bb1 = var_6c67af4d600eac39.stormdifficulty.var_80317088c8931dc1;
  level.aether_storm.var_2ea7ab642429c86 = var_6c67af4d600eac39.stormdifficulty.var_85d9f96011992e96;
  level.aether_storm.difficulty = level.region_difficulty_manager.difficulties[var_6c67af4d600eac39.stormdifficulty.var_2b82be949fd1dd22];

  if(var_6c67af4d600eac39.stormdifficulty.var_2b82be949fd1dd22 <= 1) {
    var_9db07c5c3b73db10 = region_difficulty_manager::function_47a7775777a42d1b(level.aether_storm.starting_origin);
    var_7f2d198890bbe51 = minint(var_9db07c5c3b73db10 + 1, 3);
    level.aether_storm.difficulty = level.region_difficulty_manager.difficulties[var_7f2d198890bbe51];
  }

  assert(isDefined(level.aether_storm.difficulty));
  assert(level.region_difficulty_manager.var_532918cb2247b170[level.aether_storm.difficulty] > 1, "<dev string:x24>");
  level.aether_storm.var_3c34af6bdb5bdfa5 = var_6c67af4d600eac39.stormdifficulty.var_c9f3335f492c16c1;
  level.aether_storm.var_c61f7b342a182d27 = var_6c67af4d600eac39.stormdifficulty.var_be52f36a5b4606e1;
  level.aether_storm.var_86371fde5552d1ae = var_6c67af4d600eac39.stormdifficulty.var_880498bd83468624;
  level.aether_storm.var_c5f71252faa1db0b = var_6c67af4d600eac39.stormdifficulty.var_321f87a49aa2f9f7;
  level.aether_storm.var_3603e273cd00a54b = var_6c67af4d600eac39.stormdifficulty.var_d7fb11e9d99273dc;
  level.aether_storm.var_69e0a784e0cbf010 = var_6c67af4d600eac39.stormdifficulty.initialdamage;
  level.aether_storm.var_9193db57e6dd1ba9 = var_6c67af4d600eac39.stormdifficulty.var_1460600dc99b040a;
  level.aether_storm.var_4174d31098d8b9f8 = var_6c67af4d600eac39.stormdifficulty.damagerate;

  if(level.aether_storm.var_3c34af6bdb5bdfa5 == 0) {
    assertmsg("<dev string:xb7>");
    level.aether_storm.var_3c34af6bdb5bdfa5 = 2;
  }

  if(isdvardefined(@ "aether_storm_starting_origin")) {
    level.aether_storm.starting_origin = getdvarvector(@ "aether_storm_starting_origin");
  } else {
    start_points = utility::getStructArray("aether_storm_spawnpoint", "targetname");

    if(start_points.size > 0) {
      level.aether_storm.starting_origin = start_points[randomint(start_points.size)].origin;
    } else {
      assertmsg("<dev string:xfc>");
      level.aether_storm.starting_origin = (0, 0, 0);
    }
  }

  assert(isDefined(level.aether_storm.starting_origin));
  level.aether_storm.var_d2dea1eb5c269d79 = var_6c67af4d600eac39.var_a2005fee22d1bf85;
  level.aether_storm.var_ddadcc992aaf985 = var_6c67af4d600eac39.var_6cfa65bebba1b4c3;
  level.aether_storm.QUEST_CIRCLE = var_6c67af4d600eac39.var_d15fa07a6778c68d;
  level.aether_storm.var_2b144efe1cc8dee2 = var_6c67af4d600eac39.var_54880b13fbf00696;
  level.aether_storm.var_8d952068cc269c3e = var_6c67af4d600eac39.var_be20ba2077403710;

  if(level.aether_storm.var_8d952068cc269c3e == 0) {
    assertmsg("<dev string:x157>");
    level.aether_storm.var_8d952068cc269c3e = 900;
  }

  if(getdvarint(@ "hash_6b6051fa50d48de6", 0) > 0 && var_6c67af4d600eac39.var_68f47f41496ec473) {
    level.aether_storm.var_ea5a8dfab8f1969f = 1;
  } else if(getdvarint(@ "hash_6b6051fa50d48de6", 0) == 0 && !var_6c67af4d600eac39.var_68f47f41496ec473) {
    level.aether_storm.var_ea5a8dfab8f1969f = 0;
  } else {
    assertmsg("<dev string:x1c0>");
    return;
  }

  level.aether_storm.var_23121cf2e235e55e = var_973d23a618da60a5;
  level.aether_storm.var_825bd66440c3f74a = var_6c67af4d600eac39.var_63842b82961ccc33;
  level.aether_storm.var_68a69a28eefd78de = var_6c67af4d600eac39.stormlightning.enabled;
  level.aether_storm.var_1daade908d378f41 = var_6c67af4d600eac39.stormlightning.var_d16ac2e699da9d6e;
  level.aether_storm.var_500a3fef3609d40f = var_6c67af4d600eac39.stormlightning.var_55c323b304ed09c3;
  level.aether_storm.var_698f1f09d025887d = var_6c67af4d600eac39.stormlightning.var_e40ccf24eb650c26;
  level.aether_storm.var_980578ab8a358206 = var_6c67af4d600eac39.stormlightning.var_db57fe850bb00931;
  level.aether_storm.var_3d410ad13be94d00 = var_6c67af4d600eac39.stormlightning.damage;
  level.aether_storm.var_c3fb0a13b55f60b = var_6c67af4d600eac39.stormlightning.damageradius;
  level.aether_storm.var_73752918e5cc626 = var_6c67af4d600eac39.stormlightning.stunduration;
  level.aether_storm.var_f177d74dbe25bf6a = var_6c67af4d600eac39.stormlightning.var_dcf298843819b127;
  level.aether_storm.var_54faf6e6698ab79d = var_6c67af4d600eac39.stormlightning.var_40d6daebb7460eca;
  level.aether_storm.var_a3a6e163b64f9ce8 = var_6c67af4d600eac39.stormcaller.enabled;
  level.aether_storm.var_5a02d7948055f06 = var_6c67af4d600eac39.stormcaller.participationdamage;
  level.aether_storm.var_2e818e945cf21651 = getdvarfloat(@ "hash_2f9db323da7ff325", 0);
  level.aether_storm.var_a6e1017ba445cef8 = var_1d322c03deede25b;
  level.ontimelimit = &function_78155a01746f1444;
  utility::registersharedfunc(#"exfil", #"hash_4b0ec51fa4b05300", &function_f368c65468c4bed1);
  utility::registersharedfunc(#"exfil", #"hash_5e7a1f9e07bb1d56", &function_7f1455b8762d3f2e);
  utility::registersharedfunc(#"hash_ff1b49febccdd6b5", #"hash_1642b63b4618debb", &function_9cf60bdcb4abea71);
  utility::registersharedfunc(#"hash_ff1b49febccdd6b5", #"hash_5fa67b2df42b2b18", &function_78155a01746f1444);
  utility::registersharedfunc(#"hash_ff1b49febccdd6b5", #"hash_a1d2902514cb93e", &function_7949f90115588fab);
  utility::registersharedfunc(#"hash_ff1b49febccdd6b5", #"hash_b8c6224f358331f5", &function_cec01c2c2cdc82f5);
  callback::add("aether_storm_expansion_started", &function_ae040278e8960fdb);

  if(!var_973d23a618da60a5) {
    callback::add(#"hash_5848300c673f351a", &function_5d7a55b875c456a2);
  }

  thread function_be68af46b0f9ed4(var_fc796b17f78925c5);

  thread function_c350f092e17b0a09();

  utility::flag_set("aether_storm_initialized");
}

function private function_be68af46b0f9ed4(var_fc796b17f78925c5) {
  wait level.aether_storm.var_d2dea1eb5c269d79;
  function_6f89010de5250210(var_fc796b17f78925c5);
}

function private function_6f89010de5250210(var_fc796b17f78925c5) {
  if(isDefined(level.aether_storm.radiation)) {
    return;
  }

  level.aether_storm.radiation = radiation::create(level.aether_storm.starting_origin, level.aether_storm.var_ddadcc992aaf985, level.aether_storm.var_4174d31098d8b9f8, level.aether_storm.QUEST_CIRCLE, 1);
  level.aether_storm.radiation radiation::function_1de5a68ddcf339aa(level.aether_storm.var_69e0a784e0cbf010);
  level.aether_storm.radiation callback::add("player_entered_radiation", &function_da40df0ce78449ea);
  level.aether_storm.radiation callback::add("player_exited_radiation", &function_ccb60ce7587dcc44);
  level callback::add(#"player_death", &function_5041cd3db2f54fe6);

  if(!var_fc796b17f78925c5) {
    thread function_7198f123fd90b637();
    thread function_21934a97f2d8d034();
  }

  thread function_bd19c7666bbb8b2d();
  thread function_7949f90115588fab();
  thread function_cec01c2c2cdc82f5();
}

function private function_5d7a55b875c456a2(params) {
  if(level.var_917d61e410605e76.size == 0) {
    assertmsg("<dev string:x24e>");
    return;
  }

  level.aether_storm.var_dedc7dcd0dafaf3d = sortbydistance(level.var_917d61e410605e76, level.aether_storm.starting_origin)[level.var_917d61e410605e76.size - 1];
  level.var_917d61e410605e76 = arrayremove(level.var_917d61e410605e76, level.aether_storm.var_dedc7dcd0dafaf3d);
  var_8c37809cace552c1 = distance2d(level.aether_storm.var_dedc7dcd0dafaf3d.origin, level.aether_storm.starting_origin) - level.aether_storm.var_ddadcc992aaf985;
  level.aether_storm.var_daf65605507e6f78 = level.aether_storm.var_2b144efe1cc8dee2 / var_8c37809cace552c1 / level.aether_storm.var_8d952068cc269c3e;
}

function function_9cf60bdcb4abea71() {
  return isDefined(level.aether_storm.radiation) && level.aether_storm.var_9cf60bdcb4abea71;
}

function function_78155a01746f1444() {
  if(level.aether_storm.var_9cf60bdcb4abea71 || !isDefined(level.aether_storm.radiation) || getdvarint(@ "hash_d255f69a6c34b1ac", 0)) {
    return;
  }

  if(!isDefined(level.aether_storm.var_daf65605507e6f78)) {
    if(!level.aether_storm.var_23121cf2e235e55e) {
      assertmsg("<dev string:x2a5>");
    }

    level.aether_storm.var_daf65605507e6f78 = level.aether_storm.var_8d952068cc269c3e;
  }

  level.aether_storm.var_9cf60bdcb4abea71 = 1;
  level.aether_storm.radiation callback::add("radiation_transform_update", &function_46317bed7f18df71);
  level.aether_storm.radiation callback::add("radiation_transform_completed", &function_269a7ae8f88813b);
  level.aether_storm.radiation radiation::transform(level.aether_storm.starting_origin, level.aether_storm.var_2b144efe1cc8dee2, level.aether_storm.var_daf65605507e6f78);
  level.aether_storm.radiation radiation::function_1de5a68ddcf339aa(level.aether_storm.var_9193db57e6dd1ba9);
  level callback::callback("aether_storm_expansion_started");
  utility::flag_set("aether_storm_expansion_started");
  var_159004829bb97897 = exfil::function_235569e211d4bc0e();

  foreach(exfil in var_159004829bb97897) {
    exfil.var_7d45d2a1e824842 = "aether_storm_exfil_called_acknowledged";
  }

  setomnvar("ui_dmz_radiation_spreading", 1);
  function_49ffb200cebb23c(level.aether_storm.var_8d952068cc269c3e);
  function_b42a215c1050abbe(9);
  function_ad0c003b56f8726f();
}

function function_46317bed7f18df71(params) {
  if(isDefined(level.aether_storm.var_60d77999dc6a0de3)) {
    return;
  }

  level.aether_storm.var_60d77999dc6a0de3 = 1;
  wait 0.5;
  level.aether_storm.var_60d77999dc6a0de3 = undefined;

  if(isDefined(level.var_e607236b193eb0c1) && isDefined(level.var_e607236b193eb0c1.var_9433e6119f67c877)) {
    i = 0;

    while(i < level.var_e607236b193eb0c1.var_9433e6119f67c877.size) {
      activity_starter = level.var_e607236b193eb0c1.var_9433e6119f67c877[i];

      if(isDefined(activity_starter) && radiation::function_d02c57280840d25(activity_starter.origin)) {
        activity_starter.var_4d30a4ab99bcbf83 = undefined;
        activity_starter namespace_ecbc94f6db35570d::function_d82db78d30947db6();
      }

      i += 1;
    }
  }

  if(!level.aether_storm.var_351c57a8c6bbe977 && !level.aether_storm.var_23121cf2e235e55e) {
    if(level.aether_storm.var_ea5a8dfab8f1969f) {
      var_676d82ee60430bba = 0;
      var_8ba99aaa4c08b3b2 = arraycopy(level.exfildoors.var_ae6c2f1d694981e5);

      foreach(door in var_8ba99aaa4c08b3b2) {
        if(!radiation::function_d02c57280840d25(door.origin) || door.location == level.aether_storm.var_dedc7dcd0dafaf3d) {
          continue;
        }

        if(door.nearbyplayers.size == 0) {
          door.state = "closed";
          door notify(#"exfil_captured");
          door notify(#"closed");
          door thread namespace_ed94c354d65a3f09::function_ae42eb835f799e63();
          continue;
        }

        var_676d82ee60430bba++;
      }

      var_cc7f53fc4a9fa11e = [];

      foreach(point in level.var_917d61e410605e76) {
        if(!radiation::function_d02c57280840d25(point.origin)) {
          var_cc7f53fc4a9fa11e[var_cc7f53fc4a9fa11e.size] = point;
        }
      }

      level.var_917d61e410605e76 = var_cc7f53fc4a9fa11e;
      return;
    }

    var_159004829bb97897 = exfil::function_235569e211d4bc0e();
    var_6ce933c4b8597924 = 0;

    foreach(exfil in var_159004829bb97897) {
      if(exfil == level.aether_storm.var_dedc7dcd0dafaf3d) {
        continue;
      }

      if(radiation::function_d02c57280840d25(exfil.origin)) {
        exfil.var_5a3f452b4dcd9add = 1;

        if(!exfil.var_df00f5fbf4a6d195) {
          exfil::function_153d1cd81d33d63d(exfil);
        }

        continue;
      }

      if(!exfil.var_df00f5fbf4a6d195) {
        var_6ce933c4b8597924 += 1;
      }
    }

    if(var_6ce933c4b8597924 == 0) {
      thread function_ad0c003b56f8726f();
    }
  }
}

function function_269a7ae8f88813b(params) {
  if(level.aether_storm.var_23121cf2e235e55e) {
    wait 5;
  }

  if(!level.aether_storm.var_351c57a8c6bbe977) {
    wait 60;

    if(level.aether_storm.var_351c57a8c6bbe977) {
      return;
    }

    assertmsg("<dev string:x2f5>");
  } else {
    level.aether_storm.var_dedc7dcd0dafaf3d endon(#"exfil_complete_timeout");
    wait 180;
    assertmsg("<dev string:x374>");
  }

  function_e68407d737cb6701();
}

function private function_f368c65468c4bed1(heli) {
  if(function_9cf60bdcb4abea71()) {
    var_3a8ae6b203a03334 = getscriptbundle(%"hash_d03ed75a2d0089");

    if(!isDefined(var_3a8ae6b203a03334)) {
      assertmsg("<dev string:x3f6>" + getxhashsourcename(%"hash_d03ed75a2d0089") + "<dev string:x43f>");
      return;
    }

    var_7a152023a27184c3 = heli.angles + (0, 90, 0);
    var_b9d649f53f364699 = [(33, 40, -198), (-15, 40, -198), (-58, 40, -198), (-105, 40, -198)];

    foreach(offset in var_b9d649f53f364699) {
      var_2011a9ed4641186d = heli.origin + rotatevector(offset, heli.angles);
      gasmask = common_item::function_a87dc047f584d2c7(var_3a8ae6b203a03334, var_2011a9ed4641186d, var_7a152023a27184c3, 1, 1);
      thread function_187553fed3a656d0(heli, gasmask);
    }
  }
}

function private function_187553fed3a656d0(heli, gasmask) {
  gasmask endon(#"death");
  heli waittill(#"exfil_vehicle_gone");
  common_item::function_869d7676e359a627(gasmask);
}

function function_7f1455b8762d3f2e() {
  if(level.var_e584ab91aed38e8c.size == 0) {
    assertmsg("<dev string:x24e>");
    return;
  }

  level.aether_storm.var_dedc7dcd0dafaf3d = sortbydistance(level.var_e584ab91aed38e8c, level.aether_storm.starting_origin)[level.var_e584ab91aed38e8c.size - 1];

  if(!isDefined(level.aether_storm.var_dedc7dcd0dafaf3d)) {
    assertmsg("<dev string:x459>");
    level.aether_storm.var_dedc7dcd0dafaf3d = {
      #origin: (50000, 50000, 0)
    };
  }

  namespace_9085ae059032a84f::function_74af1ab4059e3c06("exfil_final_activity_ob_definition", "FINAL_EXFIL_OB");
  level.aether_storm.var_dedc7dcd0dafaf3d.var_b0a60f3dd6dac61a = "FINAL_EXFIL_OB";
  var_8c37809cace552c1 = distance2d(level.aether_storm.var_dedc7dcd0dafaf3d.origin, level.aether_storm.starting_origin) - level.aether_storm.var_ddadcc992aaf985;
  level.aether_storm.var_daf65605507e6f78 = level.aether_storm.var_2b144efe1cc8dee2 / var_8c37809cace552c1 / level.aether_storm.var_8d952068cc269c3e;
  return level.aether_storm.var_dedc7dcd0dafaf3d;
}

function function_c96abd706dfb8ce() {
  hud_util::showsplashtoall(#"ob_door_final_escape");
  wait 5;
  var_f39159ba1f19d9e8 = level.exfildoors.var_ae6c2f1d694981e5.size;
  thread namespace_ed94c354d65a3f09::function_548d846a92c6c16f(level.aether_storm.var_dedc7dcd0dafaf3d, 1);

  while(level.exfildoors.var_ae6c2f1d694981e5.size == var_f39159ba1f19d9e8) {
    waitframe();
  }

  var_81af37b4e7c2935a = level.exfildoors.var_ae6c2f1d694981e5[level.exfildoors.var_ae6c2f1d694981e5.size - 1];
  var_81af37b4e7c2935a waittill(#"closed");
}

function function_707078bea073404b() {
  level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82 = spawnscriptable("cp_mp_exfil_site_entityless", level.aether_storm.var_dedc7dcd0dafaf3d.origin, level.aether_storm.var_dedc7dcd0dafaf3d.angles);
  level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82 setscriptablepartstate("cp_mp_exfil_site", "standby");
  level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466 = objidpoolmanager::requestobjectiveid(1);
  objidpoolmanager::objective_add_objective(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466, "invisible", level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.origin, "ui_icon_hud_exfil_chopper", "icon_regular");
  objective_state(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466, "current");
  objective_setlabel(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466, &"jup_ob/final_exfil");
  objective_setplayintro(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466, 1);

  foreach(player in level.players) {
    if(isDefined(player) && !player exfil::function_fc901adb1952a733()) {
      objective_addclienttomask(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466, player);
    }
  }

  objective_showtoplayersinmask(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466);
  thread overlord::playevent("aether_storm_final_exfil_revealed", level.players, 0, 1);
  var_6b5c22f101cf2955 = (level.aether_storm.var_f00000c8ad4647f9 - gettime()) / 1000;
  var_6b5c22f101cf2955 -= level.aether_storm.var_825bd66440c3f74a;
  var_6b5c22f101cf2955 -= getdvarint(@ "hash_eb873c5e99093d11", 50);
  var_6b5c22f101cf2955 -= getdvarint(@ "hash_346baccb7a031727", 7);

  if(var_6b5c22f101cf2955 > 0) {
    level.aether_storm.var_5ba0271cb5405b06 = 1;

    level utility::waittill_notify_or_timeout("aether_storm_force_start_final_exfil", var_6b5c22f101cf2955);

    level.aether_storm.var_5ba0271cb5405b06 = 0;
  }

  level.aether_storm.var_dedc7dcd0dafaf3d.var_df00f5fbf4a6d195 = undefined;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_dd15ab1f1e29e875 = 1;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_a3762004625747f8 = level.aether_storm.var_825bd66440c3f74a;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_ad0db8ace639b9b6 = min(80, level.aether_storm.var_825bd66440c3f74a);
  level.aether_storm.var_dedc7dcd0dafaf3d.var_98b77b5122d0fb93 = 1;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_b571585ab43de0b1 = 1;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_55fa9c1357e6134b = 1;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_9ed2304bd5fb8457 = 1;
  level.aether_storm.var_dedc7dcd0dafaf3d.var_1469030464b194a6 = "dmzwhite";
  level.aether_storm.var_dedc7dcd0dafaf3d.var_7d45d2a1e824842 = "aether_storm_exfil_called_acknowledged";
  level.aether_storm.var_dedc7dcd0dafaf3d.var_8760cc6fcd476652 = "aether_storm_final_exfil_leaving";
  level.aether_storm.var_dedc7dcd0dafaf3d.var_5cb3a4fb6e8938c3 = &function_cbe4a896ad5ca7ad;
  exfil::function_6f2931d07a5bbd24(level.aether_storm.var_dedc7dcd0dafaf3d, level.aether_storm.var_825bd66440c3f74a);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_e4bdf8a427fa9852, "REV_OB_EXFIL");
  activity_common::function_2dd4f07fa5c3e911("ActivityEnd", &function_e4bdf8a427fa9852, "REV_OB_EXFIL");

  foreach(player in level.players) {
    player thread hud_message::showsplash("aether_storm_final_exfil_inbound", undefined, undefined, undefined, 1, "splash_list_jup_ob");
  }

  while(true) {
    level waittill(#"hash_5a809c9aa58073b2", time_remaining, exfil);

    if(exfil != level.aether_storm.var_dedc7dcd0dafaf3d) {
      continue;
    }

    if(time_remaining <= 60) {
      thread overlord::playevent("aether_storm_final_exfil_warning", level.players, 0, 1);
      break;
    }
  }

  if(!level.aether_storm.var_dedc7dcd0dafaf3d utility::ent_flag("exfil_complete_timeout")) {
    level.aether_storm.var_dedc7dcd0dafaf3d utility::waittill_any("exfil_complete_timeout", "exfil_players_dead");
  }

  objidpoolmanager::returnobjectiveid(level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466);
  level.aether_storm.var_dedc7dcd0dafaf3d.var_4e22658e2bd48b82.var_c6883f07ae9a466 = undefined;
  level.aether_storm.var_dedc7dcd0dafaf3d utility::waittill_notify_or_timeout("exfil_vehicle_gone", getdvarfloat(@ "hash_98a99c8faf0974fd", 20));
  var_15cdd4b1fc49890c = 1;

  foreach(player in level.players) {
    if(!isDefined(player) || player.sessionstate != "playing") {
      continue;
    }

    if(!player.var_5cd415442d3a3551 && !player.var_22bd8935826c4bc5) {
      var_15cdd4b1fc49890c = 0;
      break;
    }
  }

  thread overlord::playconversation(var_15cdd4b1fc49890c ? "aether_storm_final_exfil_success" : "aether_storm_final_exfil_missing", level.players);
}

function function_ad0c003b56f8726f() {
  if(level.aether_storm.var_23121cf2e235e55e) {
    return;
  }

  if(!isDefined(level.aether_storm.var_dedc7dcd0dafaf3d)) {
    assertmsg("<dev string:x4c2>");
    delay = (level.aether_storm.var_f00000c8ad4647f9 - gettime()) / 1000;

    if(delay > 0) {
      wait delay;
    }

    function_e68407d737cb6701();
    return;
  }

  if(level.aether_storm.var_351c57a8c6bbe977) {
    return;
  }

  level.aether_storm.var_351c57a8c6bbe977 = 1;

  if(level.aether_storm.var_ea5a8dfab8f1969f) {
    function_c96abd706dfb8ce();
  } else {
    function_707078bea073404b();
  }

  wait 5;
  thread function_e68407d737cb6701();
}

function function_cbe4a896ad5ca7ad(s_exfil) {
  var_ea9b97d85807d46f = max(0, (level.aether_storm.var_f00000c8ad4647f9 - gettime()) / 1000);
  level.aether_storm.var_dedc7dcd0dafaf3d.var_ad0db8ace639b9b6 = min(80, var_ea9b97d85807d46f);
  return var_ea9b97d85807d46f;
}

function function_e4bdf8a427fa9852(info_struct) {
  waitframe();

  foreach(player in info_struct.playerlist) {
    if(isalive(player) && player.sessionstate == "playing" && !player.var_5cd415442d3a3551) {
      player exfil::function_e20be95da96bff4f(level.aether_storm.var_dedc7dcd0dafaf3d);
    }
  }
}

function function_e68407d737cb6701(params) {
  foreach(player in level.players) {
    if(isDefined(player) && !player.var_5cd415442d3a3551) {
      player thread ob::function_daeaf0f2a453b0fb();

      if(isalive(player) && player.sessionstate == "playing") {
        player kill();
      }
    }
  }

  if(!level.gameended) {
    wait 25;
    level notify(#"hash_22205a1008b99266");
    level thread gamelogic_mp::endgame("none", game["end_reason"]["time_limit_reached"], game["end_reason"]["time_limit_reached"]);
  }
}

function function_b42a215c1050abbe(state) {
  setomnvar("ui_br_circle_state", state);
}

function function_49ffb200cebb23c(seconds) {
  level.aether_storm.var_f00000c8ad4647f9 = gettime() + int(seconds * 1000);
  setomnvar("ui_ob_match_timer", level.aether_storm.var_f00000c8ad4647f9);
}

function private function_bd19c7666bbb8b2d() {
  if(level.aether_storm.var_a6e1017ba445cef8) {
    return;
  }

  while(!flags::gameflagexists("prematch_done")) {
    waitframe();
  }

  flags::gameflagwait("prematch_done");
  level.aether_storm.var_2ef586362412b253 = gettime();

  childthread function_f156c6c3802d187();

  if(level.aether_storm.var_2e818e945cf21651 > 0) {
    wait level.aether_storm.var_2e818e945cf21651;
  }

  if(!function_9cf60bdcb4abea71()) {
    function_b42a215c1050abbe(5);
  }
}

function private function_f156c6c3802d187() {
  level endon(#"hash_22205a1008b99266");

  while(true) {
    level waittill(#"update_timelimit");

    if(function_9cf60bdcb4abea71()) {
      break;
    }

    if(gettime() >= level.aether_storm.var_2ef586362412b253 + level.aether_storm.var_2e818e945cf21651) {
      function_b42a215c1050abbe(9);
      break;
    }
  }
}

function function_7198f123fd90b637() {
  if(!level.aether_storm.var_c61f7b342a182d27) {
    return;
  }

  utility::flag_wait("ai_spawn_director_initialized");
  requestid = ai_spawn_director::spawn_request(%"hash_9e0bbb938665af4", level.aether_storm.starting_origin, level.aether_storm.var_ddadcc992aaf985, 1, 1, 1);
  function_1a9d724a960fa19d(requestid, level.aether_storm.difficulty, 1);
  ai_spawn_director::function_53289c032f506bb1(requestid, &function_6443e07f30843559);
}

function private function_6443e07f30843559(requestid, instance, agent, ai_data) {
  return function_9cf60bdcb4abea71();
}

function function_21934a97f2d8d034() {
  if(!level.aether_storm.var_a3a6e163b64f9ce8) {
    return;
  }

  utility::flag_wait("ai_spawn_director_initialized");
  spawnpoint = getclosestpointonnavmesh(level.aether_storm.starting_origin);
  var_5fb499fde19fe768 = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc("zombie_disciple_hvt_stormcaller");

  while(!isDefined(level.aether_storm.stormcaller)) {
    wait 1;
    level.aether_storm.stormcaller = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_5fb499fde19fe768[0], spawnpoint, (0, 0, 0), "team_two_hundred");
  }

  level.aether_storm.var_9277808b04dc3593 = [];
  level.aether_storm.stormcaller._blackboard.var_b213ded5043dfa2b = spawnpoint;
  difficulty = getDvar(@ "hash_a80863b2558da960", level.aether_storm.difficulty);
  level.aether_storm.stormcaller region_difficulty_manager::function_410b4f83b0a5b98(difficulty);
  level.aether_storm.stormcaller callback::add("on_zombie_ai_damaged", &function_d211080e31c898a3);
  level.aether_storm.stormcaller callback::add("on_zombie_ai_killed", &function_13111534742c8d45);
  thread function_a847b6207c63a0a2();
  level utility::flag_set("aether_storm_stormcaller_spawned");
  level.aether_storm.var_716c9efecc90431e = ai_spawn_director::spawn_request(%"hash_142f7ced2439e733", level.aether_storm.starting_origin, level.aether_storm.var_ddadcc992aaf985, 1, 1);
  function_1a9d724a960fa19d(level.aether_storm.var_716c9efecc90431e, level.aether_storm.difficulty, 1);
  ai_spawn_director::function_71b3c575c1426546(level.aether_storm.var_716c9efecc90431e, &function_1cf2c07b0b13dd0d);
}

function private function_1cf2c07b0b13dd0d(requestid, instance, agent, ai_data) {
  waitframe();
  level utility::flag_wait("aether_storm_stormcaller_spawned");
  agent region_difficulty_manager::function_410b4f83b0a5b98(level.aether_storm.difficulty);

  if(!agent utility::ent_flag("disciple_bound")) {
    level.aether_storm.stormcaller namespace_d4e7a14ee55bd048::function_bed09be6d0f32085(agent);
  }
}

function private function_d211080e31c898a3(params) {
  if(isPlayer(params.eattacker) && isDefined(params.idamage) && params.idamage >= level.aether_storm.var_5a02d7948055f06) {
    level.aether_storm.var_9277808b04dc3593[params.eattacker getentitynumber()] = params.eattacker;
  }
}

function private function_13111534742c8d45(params) {
  if(!isDefined(params.smeansofdeath) || params.smeansofdeath == "MOD_SUICIDE") {
    spawnpoint = getclosestpointonnavmesh(level.aether_storm.starting_origin);
    var_5fb499fde19fe768 = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc("zombie_disciple_hvt_stormcaller");
    level.aether_storm.stormcaller = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_5fb499fde19fe768[0], spawnpoint, (0, 0, 0), "team_two_hundred");
    level.aether_storm.stormcaller._blackboard.var_b213ded5043dfa2b = spawnpoint;
    level.aether_storm.stormcaller region_difficulty_manager::function_410b4f83b0a5b98(getDvar(@ "hash_a80863b2558da960", level.aether_storm.difficulty));
    level.aether_storm.stormcaller callback::add("on_zombie_ai_damaged", &function_d211080e31c898a3);
    level.aether_storm.stormcaller callback::add("on_zombie_ai_killed", &function_13111534742c8d45);
    return;
  }

  ai_spawn_director::function_c0dbeea93ba5e2fe(level.aether_storm.var_716c9efecc90431e);

  foreach(player in level.aether_storm.var_9277808b04dc3593) {
    player thread hud_message::showsplash("aether_storm_stormcaller_eliminated", undefined, undefined, undefined, 1, "splash_list_jup_ob");
  }

  level.aether_storm.var_716c9efecc90431e = undefined;
  level.aether_storm.var_9277808b04dc3593 = undefined;
  level.aether_storm.stormcaller = undefined;
}

function private function_a847b6207c63a0a2() {
  level endon(#"aether_storm_expansion_started");

  while(isDefined(level.aether_storm.stormcaller)) {
    if(distance2dsquared(level.aether_storm.stormcaller.origin, level.aether_storm.radiation.origin) > level.aether_storm.radiation.radiussq * 1.5) {
      wait 10;

      if(isDefined(level.aether_storm.stormcaller) && distance2dsquared(level.aether_storm.stormcaller.origin, level.aether_storm.radiation.origin) > level.aether_storm.radiation.radiussq * 1.5) {
        var_aa0284db7b8997a7 = level.aether_storm.stormcaller.health;
        level.aether_storm.stormcaller kill(level.aether_storm.stormcaller.origin, level.aether_storm.stormcaller, level.aether_storm.stormcaller, "MOD_SUICIDE");
        waitframe();
        level.aether_storm.stormcaller.health = var_aa0284db7b8997a7;
      }
    }

    wait 5;
  }
}

function private function_ae040278e8960fdb(params) {
  while(true) {
    if(!isDefined(level.aether_storm.stormcaller)) {
      return;
    }

    var_405a81853210e865 = level.aether_storm.stormcaller.origin;
    var_1ffdcde50b15c824 = (level.aether_storm.radiation.origin[0], level.aether_storm.radiation.origin[1], 0) - (var_405a81853210e865[0], var_405a81853210e865[1], 0);
    var_c0559559ca524a4e = length(var_1ffdcde50b15c824);
    var_6e36a1d6cbc59f3b = var_c0559559ca524a4e + level.aether_storm.var_ddadcc992aaf985 - level.aether_storm.radiation.radius;

    if(var_6e36a1d6cbc59f3b > 0) {
      var_23e47383147e0df4 = var_1ffdcde50b15c824 / var_c0559559ca524a4e;
      var_405a81853210e865 = getclosestpointonnavmesh(var_405a81853210e865 + var_6e36a1d6cbc59f3b * var_23e47383147e0df4);
    }

    level.aether_storm.stormcaller._blackboard.var_b213ded5043dfa2b = var_405a81853210e865;
    wait 5;
  }
}

function function_7949f90115588fab() {
  level endon(#"game_ended");
  level.aether_storm.radiation endon(#"radiation_destroyed");
  var_dd77a4915a40fde6 = 0;
  var_279caeaf4bfadb0c = [];
  var_f375106bdae9572b = undefined;
  var_2a669c0765836c0e = undefined;
  var_b5220ce1d7cce472 = undefined;

  while(level.aether_storm.radiation.active) {
    var_279caeaf4bfadb0c = getaiarrayinradius(level.aether_storm.radiation.origin, level.aether_storm.radiation.radius * 1.25, "all");

    foreach(agent in var_279caeaf4bfadb0c) {
      if(!isalive(agent) || agent.var_1e2afba6dedb6c52) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      var_b5220ce1d7cce472 = level.aether_storm.radiation radiation::function_d02c57280840d25(agent.origin);

      if(agent.type == "zombie") {
        if(agent == level.aether_storm.stormcaller || !isDefined(agent.var_d6894f01a36b4ff3)) {
          var_dd77a4915a40fde6 += 0.1;
          continue;
        } else if(var_b5220ce1d7cce472) {
          if(!agent.var_169f013f86401cf6) {
            agent.var_169f013f86401cf6 = 1;
            var_9db07c5c3b73db10 = region_difficulty_manager::function_47a7775777a42d1b(agent.origin);

            if(level.aether_storm.var_274f3d593d1a5bb1 == "SET") {
              var_23da23c1b4f0ef72 = level.aether_storm.var_2ea7ab642429c86;
            } else {
              var_23da23c1b4f0ef72 = var_9db07c5c3b73db10 + level.aether_storm.var_2ea7ab642429c86;
            }

            var_23da23c1b4f0ef72 = minint(var_23da23c1b4f0ef72, 4);
            new_difficulty = level.region_difficulty_manager.difficulties[var_23da23c1b4f0ef72];

            if(agent.difficulty == level.region_difficulty_manager.difficulties[var_9db07c5c3b73db10]) {
              agent region_difficulty_manager::function_410b4f83b0a5b98(new_difficulty);
            }

            agent ai::function_38dbe69f03da5207(int(agent.maxhealth * level.aether_storm.var_3c34af6bdb5bdfa5));
            agent.health = agent.maxhealth;

            if(issubstr(agent.subclass, "zombie_base") && !agent utility::ent_flag("disciple_bound")) {
              agent utility::function_32b24db3127bff40("bound", "bound_on");
            }
          }
        } else if(agent.var_169f013f86401cf6) {
          agent.var_169f013f86401cf6 = 0;
          var_fb2f98f9e8f799fa = agent.health;
          agent region_difficulty_manager::function_410b4f83b0a5b98(region_difficulty_manager::function_e95a73996d4d3229(agent.origin));

          if(var_fb2f98f9e8f799fa < agent.max_health) {
            agent.health = var_fb2f98f9e8f799fa;
          }

          if(issubstr(agent.subclass, "zombie_base") && !agent utility::ent_flag("disciple_bound")) {
            agent utility::function_32b24db3127bff40("bound", "bound_off");
          }
        }
      } else {
        if(level.aether_storm.var_c5f71252faa1db0b > 0 && var_b5220ce1d7cce472) {
          if(!isDefined(agent.var_cc41f0cd121f9736) || gettime() - agent.var_cc41f0cd121f9736 >= level.aether_storm.var_3603e273cd00a54b) {
            damage = (agent.maxhealth ?? 100) * level.aether_storm.var_c5f71252faa1db0b;
            agent dodamage(damage, agent.origin, undefined, undefined, "MOD_TRIGGER_HURT", level.radiation.damageweapon, "torso_upper");
            agent.var_cc41f0cd121f9736 = gettime();
          }
        }

        if(level.aether_storm.var_86371fde5552d1ae && isalive(agent) && !agent.var_9bc2950232e77f84) {
          var_f375106bdae9572b = agent.origin + 2000 * vectorNormalize(agent.origin - level.aether_storm.radiation.origin);
          var_2a669c0765836c0e = getclosestpointonnavmesh(var_f375106bdae9572b);

          if(lengthsquared(var_f375106bdae9572b - var_2a669c0765836c0e) < 1000000) {
            thread ai_behavior::behavior_combatRushOrigin(agent, var_f375106bdae9572b);
          }
        }
      }

      var_dd77a4915a40fde6 += 1;

      if(var_dd77a4915a40fde6 > 5) {
        var_dd77a4915a40fde6 = 0;
        waitframe();
      }
    }

    var_dd77a4915a40fde6 = 0;
    wait 1;
  }
}

function function_cec01c2c2cdc82f5() {
  level endon(#"game_ended");
  level.aether_storm.radiation endon(#"radiation_destroyed");

  level endon(#"hash_d23d31cc7ae693b0");

  if(!level.aether_storm.var_68a69a28eefd78de) {
    return;
  }

  level.aether_storm.var_3caad580252e1e6e = spawnscriptable(%"aether_storm_lightning_strike", level.aether_storm.starting_origin);
  scriptable::scriptable_addnotifycallback("aether_storm_lightning_strike_damage", &function_98bf3b7895098526);
  scriptable::scriptable_addnotifycallback("aether_storm_lightning_strike_finished", &function_16853d19338bb241);
  level.aether_storm.var_2e0d414830add7f2 = objective_marker_bundle_helper::function_d98e9d627f2d8c28("aether_storm_lightning_strike");
  objidpoolmanager::function_de3fb937d4f45f38(level.aether_storm.var_2e0d414830add7f2, level.aether_storm.var_f177d74dbe25bf6a, level.aether_storm.var_54faf6e6698ab79d);
  objective_disableping(level.aether_storm.var_2e0d414830add7f2, 1);
  objective_setpings(level.aether_storm.var_2e0d414830add7f2, 0);
  function_461834c350793158(level.aether_storm.var_2e0d414830add7f2, 0);
  function_24edb8a97f6832f0(level.aether_storm.var_2e0d414830add7f2, 1);
  var_f0a8efe67b691889 = [];
  var_31ebc537d891bb1f = (0, 0, 0);

  while(true) {
    if(randomintrange(0, 100) < level.aether_storm.var_500a3fef3609d40f) {
      var_f0a8efe67b691889 = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(level.aether_storm.radiation.origin, level.aether_storm.radiation.radius);

      if(var_f0a8efe67b691889.size) {
        var_95b86e61b2c6a7 = var_f0a8efe67b691889[randomintrange(0, var_f0a8efe67b691889.size)];
        var_31ebc537d891bb1f = var_95b86e61b2c6a7.origin;
        var_2c95effb1970f58 = vectornormalize2(var_31ebc537d891bb1f - level.aether_storm.radiation.origin);
        var_a85eb585985127cb = level.aether_storm.radiation.origin + var_2c95effb1970f58 * level.aether_storm.radiation.radius;
        var_603ed4b36115822 = distance2d(var_31ebc537d891bb1f, var_a85eb585985127cb);

        if(var_603ed4b36115822 < level.aether_storm.var_980578ab8a358206) {
          var_31ebc537d891bb1f = var_a85eb585985127cb + var_2c95effb1970f58 * -1 * (level.aether_storm.var_980578ab8a358206 - var_603ed4b36115822);
        }
      } else {
        var_53f6eec03dcf8a53 = randomfloat(360);
        var_8bb216d7303e2f0 = randomfloat(level.aether_storm.radiation.radius);
        var_31ebc537d891bb1f = (level.aether_storm.radiation.origin[0] + cos(var_53f6eec03dcf8a53) * var_8bb216d7303e2f0, level.aether_storm.radiation.origin[1] + sin(var_53f6eec03dcf8a53) * var_8bb216d7303e2f0, level.aether_storm.radiation.origin[2]);
      }

      function_fd5dfc3c569e05e0(var_31ebc537d891bb1f);
      wait level.aether_storm.var_698f1f09d025887d;
      continue;
    }

    wait 1;
  }
}

function function_fd5dfc3c569e05e0(var_31ebc537d891bb1f) {
  var_6067c2c568d21edf = undefined;
  var_644069a40f2d8d54 = undefined;
  var_eef1979f1f2fe873 = undefined;

  level.aether_storm.var_e50ee40fd3a289c5 = var_31ebc537d891bb1f;

  var_10ca33f189648678 = 0;

  while(var_10ca33f189648678 < level.aether_storm.var_1daade908d378f41) {
    var_6067c2c568d21edf = randomfloat(360);
    var_644069a40f2d8d54 = randomfloat(level.aether_storm.var_980578ab8a358206);
    var_eef1979f1f2fe873 = (var_31ebc537d891bb1f[0] + cos(var_6067c2c568d21edf) * var_644069a40f2d8d54, var_31ebc537d891bb1f[1] + sin(var_6067c2c568d21edf) * var_644069a40f2d8d54, var_31ebc537d891bb1f[2]);
    var_eef1979f1f2fe873 = getgroundposition(var_eef1979f1f2fe873, 1, 2048, 1024);
    objidpoolmanager::update_objective_position(level.aether_storm.var_2e0d414830add7f2, var_eef1979f1f2fe873);
    objidpoolmanager::update_objective_state(level.aether_storm.var_2e0d414830add7f2, "current");
    objidpoolmanager::objective_playermask_showtoall(level.aether_storm.var_2e0d414830add7f2);
    level.aether_storm.var_3caad580252e1e6e.origin = var_eef1979f1f2fe873;
    level.aether_storm.var_3caad580252e1e6e setscriptablepartstate(#"strike", #"on");
    level.aether_storm.var_3caad580252e1e6e waittill(#"aether_storm_lightning_strike_finished");
    objidpoolmanager::objective_playermask_hidefromall(level.aether_storm.var_2e0d414830add7f2);
    objidpoolmanager::update_objective_state(level.aether_storm.var_2e0d414830add7f2, "empty");
    var_10ca33f189648678 += 1;
  }

  level.aether_storm.var_e50ee40fd3a289c5 = undefined;
}

function private function_98bf3b7895098526(instance, note, param, var_64ffacba090c91be) {
  radiusdamage(instance.origin, level.aether_storm.var_c3fb0a13b55f60b, level.aether_storm.var_3d410ad13be94d00, level.aether_storm.var_3d410ad13be94d00, undefined, undefined, undefined, 1, 1);
  players = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(instance.origin, level.aether_storm.var_c3fb0a13b55f60b);

  foreach(player in players) {
    thread function_5def29db18a37067(player, level.aether_storm.var_73752918e5cc626, level.aether_storm.var_3d410ad13be94d00);
  }

  zombies = getaiarrayinradius(instance.origin, level.aether_storm.var_c3fb0a13b55f60b, "team_two_hundred");

  foreach(zombie in zombies) {
    thread function_7d456c43692283e4(zombie, level.aether_storm.var_73752918e5cc626, level.aether_storm.var_3d410ad13be94d00);
  }

  soldiers = getaiarrayinradius(instance.origin, level.aether_storm.var_c3fb0a13b55f60b, "team_hundred_ninety");

  foreach(soldier in soldiers) {
    thread function_3e388fde8403d9e0(soldier, level.aether_storm.var_73752918e5cc626, level.aether_storm.var_3d410ad13be94d00);
  }
}

function private function_16853d19338bb241(instance, note, param, var_64ffacba090c91be) {
  instance notify(#"aether_storm_lightning_strike_finished");
}

function function_5def29db18a37067(victim, shock_duration, damage) {
  victim shock_stick::function_904e61c3aefb61c2(1);

  if(victim.revivingteammate) {
    victim.var_45ab03788f1a0a4d = 1;
  }

  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);

  if(isPlayer(victim)) {
    gestureref = "vm_ges_shockstick_react";
    curweapon = victim getcurrentweapon();

    if(weapon::isfistweapon(curweapon)) {
      gestureref = "vm_ges_shockstick_react_fists";
    }

    while(!victim isgestureplaying(gestureref)) {
      victim forceplaygestureviewmodel(gestureref);
      waitframe();
    }
  }

  victim startforcedfire();
  victim shock_stick::function_ef03efbecb279b8a(1);
  victim setmovespeedscale(0.8);
  victim setempjammed(1);
  wait shock_duration;
  victim shock_stick::function_904e61c3aefb61c2(0);
  victim stopgestureviewmodel(gestureref);
  victim stopforcedfire();
  victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  victim shock_stick::function_ef03efbecb279b8a(0);
  victim setmovespeedscale(1);
  victim setempjammed(0);
}

function function_7d456c43692283e4(victim, shock_duration, damage) {
  victim zombie_stun::stun_ai(shock_duration);
  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
  wait shock_duration;

  if(isalive(victim)) {
    victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  }
}

function function_3e388fde8403d9e0(victim, shock_duration, damage) {
  firstshock = gettime() > victim._blackboard.var_ba9517cfc0287af8 + 1;
  victim._blackboard.var_ba9517cfc0287af8 = gettime();

  if(victim asmhaspainstate(victim.asmname) && firstshock) {
    victim asmevalpaintransition(victim.asmname);
  }

  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
  wait shock_duration;

  if(isalive(victim)) {
    victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  }
}

function function_da40df0ce78449ea(params) {
  player = params.player;

  if(isDefined(player)) {
    player utility::function_32b24db3127bff40("aether_storm_sfx", "activate");
  }
}

function function_ccb60ce7587dcc44(params) {
  player = params.player;

  if(isDefined(player)) {
    player utility::function_32b24db3127bff40("aether_storm_sfx", "off");
  }
}

function function_5041cd3db2f54fe6(sparams) {
  if(isDefined(self)) {
    utility::function_32b24db3127bff40("aether_storm_sfx", "off");
  }
}

function private function_c350f092e17b0a09() {
  level endon(#"game_ended");
  devgui::function_9082edeb5db93280("<dev string:x543>");
  devgui::function_eaac4ba4b3caf621("<dev string:x554>", @ "hash_c970fe9ef25b9a04");
  devgui::function_cd4e263c1f3018ae("<dev string:x564>", "<dev string:x572>", &function_ef97f013cc15d562);
  devgui::function_cd4e263c1f3018ae("<dev string:x59e>", "<dev string:x5ac>", &function_ef97f013cc15d562);
  devgui::function_cd4e263c1f3018ae("<dev string:x5d8>", "<dev string:x5e6>", &function_ef97f013cc15d562);
  devgui::function_cd4e263c1f3018ae("<dev string:x612>", "<dev string:x620>", &function_ef97f013cc15d562);
  devgui::function_cd4e263c1f3018ae("<dev string:x64c>", "<dev string:x65a>", &function_ef97f013cc15d562);
  devgui::function_cd4e263c1f3018ae("<dev string:x686>", "<dev string:x695>", &function_ef97f013cc15d562);
  devgui::function_eaac4ba4b3caf621("<dev string:x6c2>", @ "hash_e2d799f3be57182c");
  devgui::function_eaac4ba4b3caf621("<dev string:x6da>", @ "hash_15f2625555966cc5");
  devgui::function_eaac4ba4b3caf621("<dev string:x6f2>", @ "hash_427ed1f525368516");
  devgui::function_eaac4ba4b3caf621("<dev string:x70a>", @ "hash_bd3120ea0bb6d372");
  devgui::function_eaac4ba4b3caf621("<dev string:x724>", @ "hash_d6c6f72d0fa198e1");
  devgui::function_eaac4ba4b3caf621("<dev string:x73c>", @ "hash_1ba1d0074052d695");
  devgui::function_eaac4ba4b3caf621("<dev string:x753>", @ "hash_e240cfe5c52e96b9");
  devgui::function_eaac4ba4b3caf621("<dev string:x76b>", @ "hash_e045509608ce5be3");
  devgui::function_77df7fe7dd273e10();
  thread function_45b55307b9ddfb93();
  setDvar(@ "hash_bd3120ea0bb6d372", level.aether_storm.var_68a69a28eefd78de);

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_c970fe9ef25b9a04", 0)) {
      setDvar(@ "hash_c970fe9ef25b9a04", 0);
      println("<dev string:x782>");
      function_6f89010de5250210();
      function_78155a01746f1444();
    }

    if(getdvarint(@ "hash_578143de415fb426", 0)) {
      percent = getdvarfloat(@ "hash_578143de415fb426", 0);
      setDvar(@ "hash_578143de415fb426", 0);
      println("<dev string:x7c1>" + percent + "<dev string:x818>");

      if(isDefined(level.aether_storm.radiation)) {
        function_ef97f013cc15d562([percent]);
      }
    }

    if(getdvarint(@ "hash_15f2625555966cc5", 0)) {
      setDvar(@ "hash_15f2625555966cc5", 0);

      if(!isDefined(level.aether_storm.var_dedc7dcd0dafaf3d)) {
        println("<dev string:x81b>");
        continue;
      }

      println("<dev string:x84c>" + level.aether_storm.var_dedc7dcd0dafaf3d.origin);

      foreach(player in level.players) {
        x = level.aether_storm.var_dedc7dcd0dafaf3d.origin[0];
        y = level.aether_storm.var_dedc7dcd0dafaf3d.origin[1];
        z = level.aether_storm.var_dedc7dcd0dafaf3d.origin[2] + 128;
        player setOrigin((x, y, z));
      }
    }

    if(getdvarint(@ "hash_427ed1f525368516", 0)) {
      setDvar(@ "hash_427ed1f525368516", 0);
      println("<dev string:x893>");

      if(!level.aether_storm.var_dedc7dcd0dafaf3d.var_7a3cef3763159f8d && !level.aether_storm.var_5ba0271cb5405b06) {
        thread function_ad0c003b56f8726f();
      }

      level notify(#"aether_storm_force_start_final_exfil");
    }

    if(getdvarint(@ "hash_bd3120ea0bb6d372", 1) != level.aether_storm.var_68a69a28eefd78de) {
      level.aether_storm.var_68a69a28eefd78de = getdvarint(@ "hash_bd3120ea0bb6d372", 1);

      if(level.aether_storm.var_68a69a28eefd78de) {
        println("<dev string:x8c5>");
        thread function_cec01c2c2cdc82f5();
      } else {
        println("<dev string:x8fb>");
        level notify(#"hash_d23d31cc7ae693b0");
      }
    }

    if(getdvarint(@ "hash_e240cfe5c52e96b9", 0)) {
      setDvar(@ "hash_e240cfe5c52e96b9", 0);
      player = level.players[0];
      forward = anglesToForward(player getplayerangles());
      trace = trace::ray_trace(player getEye(), player getEye() + forward * 150000);

      if(isDefined(trace["<dev string:x932>"]) && trace["<dev string:x93b>"] < 1) {
        function_fd5dfc3c569e05e0(trace["<dev string:x932>"]);
      }
    }

    if(getdvarint(@ "hash_e045509608ce5be3", 0)) {
      setDvar(@ "hash_e045509608ce5be3", 0);
      player = level.players[0];
      forward = anglesToForward(player getplayerangles());
      trace = trace::ray_trace(player getEye(), player getEye() + forward * 150000);

      if(isDefined(trace["<dev string:x932>"]) && trace["<dev string:x93b>"] < 1) {
        objidpoolmanager::update_objective_position(level.aether_storm.var_2e0d414830add7f2, trace["<dev string:x932>"]);
        objidpoolmanager::objective_playermask_showtoall(level.aether_storm.var_2e0d414830add7f2);
        level.aether_storm.var_3caad580252e1e6e.origin = trace["<dev string:x932>"];
        level.aether_storm.var_3caad580252e1e6e setscriptablepartstate(#"strike", #"on");
        level.aether_storm.var_3caad580252e1e6e waittill(#"aether_storm_lightning_strike_finished");
        objidpoolmanager::objective_playermask_hidefromall(level.aether_storm.var_2e0d414830add7f2);
      }
    }
  }
}

function private function_45b55307b9ddfb93() {
  level endon(#"game_ended");

  for(timer = 0; true; timer = 0) {
    if(getdvarint(@ "hash_e2d799f3be57182c", 0) && timer == 0) {
      print3d(level.aether_storm.var_dedc7dcd0dafaf3d.origin + (0, 0, 300), "<dev string:x944>", (1, 1, 1), 1, 25, 5, 1);
      sphere(level.aether_storm.var_dedc7dcd0dafaf3d.origin, 360, (1, 1, 1), 0, 5);
    }

    if(getdvarint(@ "hash_d6c6f72d0fa198e1", 0) && isDefined(level.aether_storm.var_e50ee40fd3a289c5)) {
      cylinder(level.aether_storm.var_e50ee40fd3a289c5, level.aether_storm.var_e50ee40fd3a289c5 + (0, 0, 1), level.aether_storm.var_980578ab8a358206, (1, 0, 1), 0, 1);
    }

    if(getdvarint(@ "hash_1ba1d0074052d695", 0) && isDefined(level.aether_storm.var_3caad580252e1e6e)) {
      cylinder(level.aether_storm.var_3caad580252e1e6e.origin, level.aether_storm.var_3caad580252e1e6e.origin + (0, 0, 1), level.aether_storm.var_c3fb0a13b55f60b, (0.5, 0, 1), 0, 1);
      line(level.aether_storm.var_3caad580252e1e6e.origin, level.aether_storm.var_3caad580252e1e6e.origin + (0, 0, 1024), (0.5, 0, 1), 1, 0, 1);
    }

    waitframe();
    timer++;

    if(timer >= 5) {}
  }
}

function function_ef97f013cc15d562(params) {
  percent = float(params[0]) / 100;

  if(!level.aether_storm.radiation.var_8583b749664e656a) {
    function_6f89010de5250210();
    function_78155a01746f1444();
    waitframe();
  }

  level.aether_storm.radiation.var_529f706a694afa7e = percent * level.aether_storm.var_8d952068cc269c3e;
  function_49ffb200cebb23c(level.aether_storm.var_8d952068cc269c3e - level.aether_storm.radiation.var_529f706a694afa7e);
  progress = level.aether_storm.radiation.var_529f706a694afa7e / level.aether_storm.radiation.var_9990052340fe6496;
  level.aether_storm.radiation.origin = vectorlerp(level.aether_storm.radiation.var_3cc42b91d0c21ef, level.aether_storm.radiation.var_16724ff093cee252, progress);
  level.aether_storm.radiation.radius = math::lerp(level.aether_storm.radiation.var_d2c71adb0574e513, level.aether_storm.radiation.var_735f96414bfa5936, progress);
  var_6b5c22f101cf2955 = (level.aether_storm.var_f00000c8ad4647f9 - gettime()) / 1000;
  var_6b5c22f101cf2955 -= level.aether_storm.var_825bd66440c3f74a;
  var_6b5c22f101cf2955 -= getdvarint(@ "hash_eb873c5e99093d11", 50);
  var_6b5c22f101cf2955 -= getdvarint(@ "hash_346baccb7a031727", 7);

  if(var_6b5c22f101cf2955 > 0) {
    thread function_d8fc8b264c210610("<dev string:x95d>", var_6b5c22f101cf2955);
  } else {
    if(!level.aether_storm.var_dedc7dcd0dafaf3d.var_7a3cef3763159f8d && !level.aether_storm.var_5ba0271cb5405b06) {
      thread function_ad0c003b56f8726f();
    }

    level notify(#"aether_storm_force_start_final_exfil");
  }

  if(isDefined(level.aether_storm.radiation.brcircle)) {
    level.aether_storm.radiation.brcircle delete();
    level.aether_storm.radiation.brcircle = spawnbrcircle(level.aether_storm.radiation.origin[0], level.aether_storm.radiation.origin[1], level.aether_storm.radiation.radius);

    if(level.aether_storm.radiation.var_529f706a694afa7e < level.aether_storm.radiation.var_9990052340fe6496) {
      level.aether_storm.radiation.brcircle brcirclemoveTo(level.aether_storm.radiation.var_16724ff093cee252[0], level.aether_storm.radiation.var_16724ff093cee252[1], level.aether_storm.radiation.var_735f96414bfa5936, level.aether_storm.radiation.var_9990052340fe6496 - level.aether_storm.radiation.var_529f706a694afa7e);
    }
  }
}

function function_d8fc8b264c210610(notification, delay) {
  level endon(notification);
  wait delay;
  level notify(notification);
}

# /