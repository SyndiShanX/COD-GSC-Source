/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1488e126087867fe.gsc
**********************************************/

#using script_1f01ba433c716f7f;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_353e34c229ca1589;
#using script_7fb36ba07573578a;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\radiation;

#namespace namespace_96002a70c283f1c9;

function private autoexec __init__system__() {
  system::register(#"hash_e2b8b1a3d2229d1c", #"region_difficulty_manager", &function_552428f5ac9f6827, &function_2d60b4d1db2d5e1a);
}

function private function_552428f5ac9f6827() {
  if(!getdvarint(@ "hash_ef154724b87ba703", 0)) {
    return;
  }

  if(!level.var_bb86f77304f193c4.regiondifficultyenabled && level.var_bb86f77304f193c4.var_96de51e7c7623219) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level._effect["vfx_skycrack_falling_embers"] = loadfxasset("vfx_sat_wc_cradle_skycrack_debris_falling_a");
  callback::add(#"player_connect", &function_2211db4a758fb20b);

  if(!function_784a0500412ffc56()) {
    callback::add(#"hash_5848300c673f351a", &function_5d7a55b875c456a2);
  }

  if(!level.var_96002a70c283f1c9) {
    level.var_96002a70c283f1c9 = {};
  }

  utility::flag_set("ob_escalation_initialized");
}

function private function_2d60b4d1db2d5e1a() {
  if(!utility::flag("ob_escalation_initialized")) {
    return;
  }

  if(game_utility_mp::function_82e3606d184524fe() != 0) {
    level thread function_3d77cef64cb7dc1d();
  }
}

function private function_2211db4a758fb20b(params) {
  if(!level.var_bb86f77304f193c4.pvpsettings.var_898a321c5d608958) {
    self.var_b89b76da9a9ce444 = 1;
    self.var_5eaebe6e973bbb7b = 1;
  }
}

function private function_5d7a55b875c456a2(params) {
  level.var_96002a70c283f1c9.var_abdeb53ee927dfb4 = getdvarvector(@ "hash_6a0100451b136e00", (-33348, 36870, 0));

  if(level.var_e584ab91aed38e8c.size == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  level.var_96002a70c283f1c9.var_dedc7dcd0dafaf3d = sortbydistance(level.var_917d61e410605e76, level.var_96002a70c283f1c9.var_abdeb53ee927dfb4)[level.var_917d61e410605e76.size - 1];
  level.var_917d61e410605e76 = arrayremove(level.var_917d61e410605e76, level.var_96002a70c283f1c9.var_dedc7dcd0dafaf3d);
}

function function_16820bdfebb5ea06() {
  if(!level.var_96002a70c283f1c9) {
    level.var_96002a70c283f1c9 = {
      #var_14266a83b5808d8d: 1
    };
  }
}

function function_784a0500412ffc56() {
  return level.var_96002a70c283f1c9.var_14266a83b5808d8d;
}

function function_b298bdc27f28aad3(time) {
  if(time <= 0) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"cancel_ob_escalation");
  setomnvar("ui_hardpoint_timer", int(gettime() + 1000 * time));
  obj_id = objidpoolmanager::requestobjectiveid(1);
  objidpoolmanager::objective_add_objective(obj_id, "empty", (0, 0, 0), level.exfildoors.closedicon, "icon_regular");
  objidpoolmanager::function_cb0a84ff942b7af4(obj_id, 1);
  setomnvar("ui_ob_exfil_portal_objective_id", obj_id);
  utility::waittill_notify_or_timeout("cancel_ob_escalation", time);
  objidpoolmanager::function_cb0a84ff942b7af4(obj_id, 0);
  setomnvar("ui_ob_exfil_portal_objective_id", -1);
  objidpoolmanager::returnobjectiveid(obj_id);
}

function function_3d77cef64cb7dc1d(delay, duration) {
  self notify(#"hash_bf6da6521164d193");
  self endon(#"hash_bf6da6521164d193");

  if(!getdvarint(@ "hash_fd6c204f09c17b83", 1)) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"cancel_ob_escalation");

  while(!flags::gameflagexists("prematch_done")) {
    waitframe();
  }

  flags::gameflagwait("prematch_done");

  if(isDefined(level.var_96002a70c283f1c9.radiation)) {
    level.var_96002a70c283f1c9.radiation radiation::destroy();
    level callback::remove(#"player_death", &function_5041cd3db2f54fe6);
  }

  if(delay < 0) {
    factor = float(duration) / getdvarfloat(@ "hash_aa57cd34912b0bfa", 1140);
    var_e255f85a19e0c0a9 = math::lerp(1, 150000, 1 - factor);
  }

  if(!isDefined(delay)) {
    delay = getdvarfloat(@ "hash_21997fc91690c9b9", 2100);
  }

  if(delay > 0) {
    wait delay;
  }

  level callback::callback("aether_storm_expansion_started");
  utility::flag_set("aether_storm_expansion_started");
  setomnvar("ui_br_circle_state", 9);
  setomnvar("ui_br_circle_state", 12);
  radiusdamage(level.var_96002a70c283f1c9.var_abdeb53ee927dfb4, 2000, 50, 20);
  playsoundatpos(level.var_96002a70c283f1c9.var_abdeb53ee927dfb4, "exp_bombsite_lr");
  earthquake(0.7, 3, level.var_96002a70c283f1c9.var_abdeb53ee927dfb4, 20000);
  hud_util::showsplashtoall(#"hash_3965098d41ed17e8");

  if(!isDefined(duration)) {
    duration = getdvarfloat(@ "hash_aa57cd34912b0bfa", 1140);
  }

  level.var_96002a70c283f1c9.radiation = radiation::create(level.var_96002a70c283f1c9.var_abdeb53ee927dfb4, var_e255f85a19e0c0a9 ?? 1, 1, "Radiation_Ob", 1);
  level.var_96002a70c283f1c9.radiation callback::add("player_entered_radiation", &function_da40df0ce78449ea);
  level.var_96002a70c283f1c9.radiation callback::add("player_exited_radiation", &function_ccb60ce7587dcc44);
  level callback::add(#"player_death", &function_5041cd3db2f54fe6);
  level.var_96002a70c283f1c9.radiation callback::add("radiation_transform_update", &function_46317bed7f18df71);
  level.var_96002a70c283f1c9.radiation radiation::transform(level.var_96002a70c283f1c9.var_abdeb53ee927dfb4, 150000, duration);
  level childthread function_8ed2b4a6cdc4add0();
}

function function_da40df0ce78449ea(params) {
  if(isDefined(params.player)) {
    params.player utility::function_32b24db3127bff40("aether_storm_sfx", "activate");
    playfxontagforclients(utility::getfx("vfx_skycrack_falling_embers"), params.player, "tag_eye", params.player);
  }
}

function function_ccb60ce7587dcc44(params) {
  if(isDefined(params.player)) {
    params.player utility::function_32b24db3127bff40("aether_storm_sfx", "off");
    stopfxontagforclients(utility::getfx("vfx_skycrack_falling_embers"), params.player, "tag_eye", params.player);
  }
}

function function_5041cd3db2f54fe6(params) {
  if(isDefined(self)) {
    utility::function_32b24db3127bff40("aether_storm_sfx", "off");
    stopfxontagforclients(utility::getfx("vfx_skycrack_falling_embers"), self, "tag_eye", self);
  }
}

function function_46317bed7f18df71(params) {
  if(level.var_96002a70c283f1c9.var_472fb93ba2a95723) {
    return;
  }

  level.var_96002a70c283f1c9.var_472fb93ba2a95723 = 1;
  wait 0.5;
  level.var_96002a70c283f1c9.var_472fb93ba2a95723 = undefined;

  if(isDefined(level.var_e607236b193eb0c1) && isDefined(level.var_e607236b193eb0c1.var_9433e6119f67c877)) {
    i = 0;

    while(i < level.var_e607236b193eb0c1.var_9433e6119f67c877.size) {
      var_8e1fa7044d21cf43 = level.var_e607236b193eb0c1.var_9433e6119f67c877[i];

      if(isDefined(var_8e1fa7044d21cf43) && radiation::function_d02c57280840d25(var_8e1fa7044d21cf43.origin)) {
        var_8e1fa7044d21cf43.var_4d30a4ab99bcbf83 = undefined;
        var_8e1fa7044d21cf43 namespace_ecbc94f6db35570d::function_d82db78d30947db6();
      }

      i += 1;
    }

    level.var_e607236b193eb0c1.var_9433e6119f67c877 = function_5713d46873b29625(level.var_e607236b193eb0c1.var_9433e6119f67c877);
  }

  var_676d82ee60430bba = 0;
  var_8ba99aaa4c08b3b2 = arraycopy(level.exfildoors.var_ae6c2f1d694981e5);

  foreach(door in var_8ba99aaa4c08b3b2) {
    if(!radiation::function_d02c57280840d25(door.origin) || door.location == level.var_96002a70c283f1c9.var_dedc7dcd0dafaf3d) {
      continue;
    }

    if(door.nearbyplayers.size == 0) {
      door.state = "closed";
      door notify(#"hash_ca1c6e24a6804e62");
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

  if(level.var_917d61e410605e76.size == 0 && level.exfildoors.var_ae6c2f1d694981e5.size <= var_676d82ee60430bba && !level.var_96002a70c283f1c9.var_351c57a8c6bbe977) {
    function_ad0c003b56f8726f();
  }
}

function function_ad0c003b56f8726f() {
  if(function_784a0500412ffc56()) {
    return;
  }

  if(!isDefined(level.var_96002a70c283f1c9.var_dedc7dcd0dafaf3d)) {
    assertmsg("<dev string:x79>");
    return;
  }

  if(level.var_96002a70c283f1c9.var_351c57a8c6bbe977) {
    return;
  }

  level.var_96002a70c283f1c9.var_351c57a8c6bbe977 = 1;
  hud_util::showsplashtoall(#"hash_6b4d5145d68ab888");
  wait 5;
  thread namespace_ed94c354d65a3f09::function_548d846a92c6c16f(level.var_96002a70c283f1c9.var_dedc7dcd0dafaf3d, 1);
}

function function_8ed2b4a6cdc4add0() {
  self notify(#"hash_bd2d9d2c9df4947c");
  self endon(#"hash_bd2d9d2c9df4947c");
  level endon(#"game_ended");
  level.var_96002a70c283f1c9.radiation endon(#"hash_22dcd8759490419c");
  var_dd77a4915a40fde6 = 0;
  var_279caeaf4bfadb0c = [];

  while(level.var_96002a70c283f1c9.radiation.active) {
    var_279caeaf4bfadb0c = getaiarrayinradius(level.var_96002a70c283f1c9.radiation.origin, level.var_96002a70c283f1c9.radiation.radius * 1.25, "all");

    foreach(agent in var_279caeaf4bfadb0c) {
      if(!isalive(agent)) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      if(agent.type == "zombie") {
        if(!isDefined(agent.var_d6894f01a36b4ff3)) {
          var_dd77a4915a40fde6 += 0.1;
          continue;
        } else if(level.var_96002a70c283f1c9.radiation radiation::function_d02c57280840d25(agent.origin)) {
          if(!agent.var_169f013f86401cf6) {
            agent.var_169f013f86401cf6 = 1;
            agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");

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

function function_44b901a0314f78df(difficulty = 0) {
  tags = [];

  switch (difficulty) {
    case 0:
    case 1:
      tags = [#"hash_fb3235e95a701eca": 0, #"hash_2fa17649062d9ed6": getdvarint(@ "hash_2c043a3b27dc9129", 1), #"hash_727b2b7df7f21c47": 0, #"hash_36f587014744935e": 0, #"hash_36f58a0147449877": 0, #"hash_36f58901474496c4": 0, #"hash_36f58c0147449bdd": 1, #"difficulty_darkaether": 0, #"difficulty_hard": 0, #"difficulty_normal": 0, #"difficulty_easy": 1];
      break;
    case 2:
      tags = [#"hash_fb3235e95a701eca": 0, #"hash_727b2b7df7f21c47": 0, #"hash_36f587014744935e": 0, #"hash_36f58a0147449877": 0, #"hash_36f58901474496c4": 1, #"hash_36f58c0147449bdd": 0, #"difficulty_darkaether": 0, #"difficulty_hard": 0, #"difficulty_normal": 1, #"difficulty_easy": 0];
      break;
    case 3:
      tags = [#"hash_fb3235e95a701eca": 1, #"hash_727b2b7df7f21c47": 0, #"hash_36f587014744935e": 0, #"hash_36f58a0147449877": 1, #"hash_36f58901474496c4": 0, #"hash_36f58c0147449bdd": 0, #"difficulty_darkaether": 0, #"difficulty_hard": 1, #"difficulty_normal": 0, #"difficulty_easy": 0];
      break;
    case 4:
      tags = [#"hash_fb3235e95a701eca": 1, #"hash_727b2b7df7f21c47": 0, #"hash_36f587014744935e": 1, #"hash_36f58a0147449877": 0, #"hash_36f58901474496c4": 0, #"hash_36f58c0147449bdd": 0, #"difficulty_darkaether": 1, #"difficulty_hard": 0, #"difficulty_normal": 0, #"difficulty_easy": 0];
      break;
    case 5:
      tags = [#"hash_fb3235e95a701eca": 1, #"hash_727b2b7df7f21c47": 1, #"hash_36f587014744935e": 0, #"hash_36f58a0147449877": 0, #"hash_36f58901474496c4": 0, #"hash_36f58c0147449bdd": 0, #"difficulty_darkaether": 1, #"difficulty_hard": 0, #"difficulty_normal": 0, #"difficulty_easy": 0];
      break;
  }

  return tags;
}

function private function_cbcb4cf669191d2d(instance) {
  return common_item::function_e36125b8d87d8baf(instance.difficultylist.list, instance.difficultylist.quantity);
}