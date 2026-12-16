/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d949d4330c2d1fe.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_78a6bf16b6490408;

function private autoexec __init__system__() {
  system::register(#"hash_a5a56fa4d578d8ec", #"zm_quest", undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  level thread namespace_128f3789a284c822::function_1c6c02f0af873754();

  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  level thread namespace_128f3789a284c822::function_5b9514e060bb4725();
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("super_ee_save_check");
  level utility::flag_wait("scriptables_ready");

  if(level.var_e8b776e9698cb857) {
    level utility::flag_set("rh_to_pic");
    return;
  }

  level._effect["ufo_laser_spawn"] = loadfxasset("vfx_sat_levels_zm_ruby_super_ee_ufo_thruster");
  level._effect["ufo_beam"] = loadfxasset("vfx_sat_levels_zm_ruby_super_ee_ufo_abduction_beam");
  level._effect["ufo_signal"] = loadfxasset("vfx_sat_levels_zm_ruby_super_ee_ufo_blinking_light_flash");
  level._effect["ufo_reward_code"] = loadfxasset("vfx_sat_levels_zm_ruby_super_ee_ufo_glowing_orb");
  level._effect["disc_light"] = loadfxasset("vfx_sat_levels_zm_ruby_super_ee_disc_light_flash");
  level._effect["ufo_reward_blast"] = loadfxasset("vfx_sat_levels_zm_ruby_super_ee_ufo_abduction_beam_explo");
  utility::add_fx("spawn_smoke", "vfx_sat_mp_ob_gem_cradle_tornado_rot_1");
  level thread function_dd80481d95caa9a3();
  level thread function_22b340f91a23a8cb();
  level thread function_f6c4f8d59c457440();
  level thread function_3fddce0b3fb15830();
  level thread function_41c78553b3ccc8e6();
  level callback::add("zm_exfil_success", &function_2ad62ff5a4a3948c);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_480055af7518663b", &function_a0acf366c827d693);

  level thread function_e95539fecc6fc3bc();
}

function private function_3b3939c23f957c26() {}

function private on_player_connect(params) {
  if(zm_save::function_1dda3554974a999e()) {
    if(self.var_e8b776e9698cb857) {
      level.var_e8b776e9698cb857 = 1;
    }
  }

  level utility::flag_set("super_ee_save_check");
}

function function_dd80481d95caa9a3() {
  level.var_8f5b9b39683ccf7a = namespace_128f3789a284c822::function_d902352298809623("deadbeat_p1");

  if(isDefined(level.var_8f5b9b39683ccf7a)) {
    level.var_8f5b9b39683ccf7a thread function_ba5fc1fa4c9ee130();
    a_targets = [["deadbeat_s1", "deadbeat_s2", "deadbeat_s3", "deadbeat_p2"], ["deadbeat_s4", "deadbeat_s5", "deadbeat_p3"]];
    var_bc700251006d54ae = ["t1", "t2"];
    i = 0;

    while(true) {
      trigger = getEnt(var_bc700251006d54ae[i], #targetname);

      if(isDefined(trigger)) {
        trigger waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

        if(isPlayer(eattacker) && zombie_damage::is_explosive_damage(smeansofdeath)) {
          if(i == 0) {
            level thread overlord::playconversation(hashcat(#"hash_204c89e744fa1961", randomintrange(1, 4)));
          }

          level.var_8f5b9b39683ccf7a function_5ff625129cb1e1fe(a_targets[i]);
          i++;

          if(i == 2) {
            level callback::add("blackhole_bomb_start", &function_5f372efebe7ce27a);
            break;
          }
        }
      }

      waitframe();
    }
  }
}

function private function_ba5fc1fa4c9ee130() {
  self endon(#"death");
  self endon(#"final");

  while(true) {
    if(isDefined(self)) {
      var_6d5ca5cf71f52c47 = (randomfloatrange(10, 35), randomfloatrange(20, 70), randomfloatrange(10, 35));
      rotate_time = randomfloatrange(1, 2);
      self rotateTo(self.angles + var_6d5ca5cf71f52c47, rotate_time, 0, 0);
      self waittill(#"rotatedone");
    }

    waitframe();
  }
}

function private function_5ff625129cb1e1fe(a_targets) {
  self endon(#"death");

  foreach(target_name in a_targets) {
    var_ed92d3edd3eded9 = utility::getStruct(target_name, "targetname");

    if(isDefined(var_ed92d3edd3eded9) && isDefined(self)) {
      self moveTo(var_ed92d3edd3eded9.origin, float(var_ed92d3edd3eded9.script_noteworthy), 1, 0.75);
      self waittill(#"movedone");
      waitframe();
    }
  }
}

function private function_5f372efebe7ce27a(params) {
  trigger = getEnt("cas", "targetname");

  if(params.grenade istouching(trigger)) {
    level callback::remove("blackhole_bomb_start", &function_5f372efebe7ce27a);
    var_285775ff772d4019 = utility::getStruct("deadbeat_s6", "targetname");
    var_72a0c50c5cf8130e = utility::getStruct("deadbeat_final", "targetname");
    level.var_8f5b9b39683ccf7a moveTo(var_285775ff772d4019.origin, 0.8, 0.3);
    level.var_8f5b9b39683ccf7a waittill(#"movedone");
    level.var_8f5b9b39683ccf7a thread function_e9843aafdef64ea9(var_72a0c50c5cf8130e);
    level.var_8f5b9b39683ccf7a moveTo(var_72a0c50c5cf8130e.origin, 1.4, 0.5);
    level.var_8f5b9b39683ccf7a waittill(#"movedone");
    level.var_8f5b9b39683ccf7a utility::function_7c10ea82c1e305b8("ruby_fx_dust", "on");
    a_players = getplayersinradius(var_72a0c50c5cf8130e.origin, 100);

    foreach(player in a_players) {
      var_a160ade2cb0107d4 = vectorNormalize(player.origin - var_72a0c50c5cf8130e.origin);
      player knockback(var_a160ade2cb0107d4, 200, 1);
    }

    level thread namespace_128f3789a284c822::function_b422525417f4cda2();

    if(!level callback::exists(#"on_ai_killed", &function_7f85de86774a6c03)) {
      level callback::add(#"on_ai_killed", &function_7f85de86774a6c03);
    }

    wait 0.8;
    level.var_8f5b9b39683ccf7a utility::function_7c10ea82c1e305b8("ruby_fx", "on");
  }
}

function function_e9843aafdef64ea9(struct) {
  self endon(#"death");

  if(isDefined(self)) {
    self notify(#"final");
    self rotateTo(struct.angles, 1);
    self waittill(#"rotatedone");
  }
}

function function_7f85de86774a6c03(params) {
  level endon(#"game_ended");

  if(params.victim.subclass == "zombie_galileo" && params.sweapon.basename == "sat_pluto_zm_ee_ruby_turret") {
    wait 2;
    offset = (0, 0, 15);
    mover = utility::spawn_model("tag_origin", params.victim.origin + offset, params.victim.angles);
    var_251c8521dea3bc6c = spawnscriptable(%"hash_21b096f21adff11a", params.victim.origin + offset, params.victim.angles);
    var_251c8521dea3bc6c utility::function_7c10ea82c1e305b8("vfx", "on");
    var_251c8521dea3bc6c scriptablesetparententity(mover);
    distance = distance2dsquared(params.victim.origin, level.var_8f5b9b39683ccf7a.origin);
    speed = 125;
    travel_time = sqrt(distance) / speed;
    mover moveTo(level.var_8f5b9b39683ccf7a.origin + (0, 0, 5), travel_time);
    mover waittill(#"movedone");
    var_251c8521dea3bc6c utility::function_7c10ea82c1e305b8("vfx", "off");
    waitframe();
    mover delete();
    playworldsound(level.var_8f5b9b39683ccf7a.origin + (0, 0, 20), #"hash_f690b967d7c16a2b");
    level.var_8f5b9b39683ccf7a utility::function_7c10ea82c1e305b8("ruby_fx", "off");
    level utility::flag_set("rh_sauce_arambam");
    level.var_4a75d6f667fe29b1 = 1;
    level.var_d10ffa3495170564 = 0;

    if(level callback::exists(#"on_ai_killed", &function_7f85de86774a6c03)) {
      level callback::remove(#"on_ai_killed", &function_7f85de86774a6c03);
    }

    wait 2;
    level.var_8f5b9b39683ccf7a namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
  }
}

function function_22b340f91a23a8cb() {
  level.var_bf32046fb0aedcb8 = [];
  var_e9cfb17640f39d0e = utility::getStructArray("m_vfx", "targetname");

  if(!isDefined(var_e9cfb17640f39d0e) || var_e9cfb17640f39d0e.size <= 0) {
    return;
  }

  activateworldevent("we_vfx_statue_glow_l");
  activateworldevent("we_vfx_statue_glow_s");
  activateworldevent("we_vfx_statue_glow_t");
  activateworldevent("we_vfx_statue_glow_f");

  foreach(var_a42adfe697032f71 in var_e9cfb17640f39d0e) {
    if(!isDefined(var_a42adfe697032f71) || !isDefined(var_a42adfe697032f71.script_noteworthy)) {
      continue;
    }

    if(var_a42adfe697032f71.script_noteworthy == "t" || var_a42adfe697032f71.script_noteworthy == "f" || var_a42adfe697032f71.script_noteworthy == "s" || var_a42adfe697032f71.script_noteworthy == "l") {
      var_b2dccc82295551c6 = spawnscriptable(%"hash_5fb3167c6b233adf", var_a42adfe697032f71.origin, var_a42adfe697032f71.angles);
      var_b2dccc82295551c6.name = var_a42adfe697032f71.script_noteworthy;

      if(isDefined(var_b2dccc82295551c6)) {
        var_b2dccc82295551c6 utility::function_7c10ea82c1e305b8("vfx", "off");
        level.var_bf32046fb0aedcb8[level.var_bf32046fb0aedcb8.size] = var_b2dccc82295551c6;
      }
    }
  }
}

function private function_7e189091e8d09a48() {}

function function_f6c4f8d59c457440() {
  level endon(#"game_ended");
  level endon(#"hash_ba0c4f7a3da27356");
  level utility::flag_wait("rh_sauce_arambam");
  level thread function_74ae017309647149();
  var_bd5c3009de5e40bd = utility::getStruct("rh_kite_1", "targetname");
  var_bd5c2d09de5e3a24 = utility::getStruct("rh_kite_2", "targetname");

  while(true) {
    if(isDefined(var_bd5c3009de5e40bd) && isDefined(var_bd5c2d09de5e3a24) && level.var_4a75d6f667fe29b1 == 1) {
      level.var_294c40f760d512b5 = utility::spawn_model("tag_origin", var_bd5c3009de5e40bd.origin, var_bd5c3009de5e40bd.angles);
      var_abea7dfd01593311 = spawnscriptable(%"hash_5a8fe789944df5e", var_bd5c3009de5e40bd.origin, var_bd5c3009de5e40bd.angles);
      var_abea7dfd01593311 utility::function_7c10ea82c1e305b8("vfx", "on");
      var_abea7dfd01593311 scriptablesetparententity(level.var_294c40f760d512b5);
      level.var_294c40f760d512b5 moveTo(var_bd5c2d09de5e3a24.origin, 6);
      level.var_294c40f760d512b5 waittill(#"movedone");
      var_abea7dfd01593311 freescriptable();
      level.var_294c40f760d512b5 delete();
    }

    wait 7;
  }
}

function function_74ae017309647149() {
  level endon(#"game_ended");
  level endon(#"hash_fad5f9cae006630c");

  while(true) {
    var_b39211a02e6399a9 = function_50f40ccac88f47f8(level.var_294c40f760d512b5);

    if(isDefined(level.var_316f2923d9c0cf05.user) && isDefined(level.var_294c40f760d512b5) && level.var_4a75d6f667fe29b1 == 1 && var_b39211a02e6399a9 == 1) {
      if(!level utility::flag("rh_vo_sight")) {
        level utility::flag_set("rh_vo_sight");
        wait 1.5;
        level overlord::playconversation(#"hash_b5053083b76c51e8");
        return;
      }
    }

    waitframe();
  }
}

function function_e5640ed5e4eb6f06() {
  level endon(#"game_ended");
  level endon(#"hash_fad5f9cae006630c");

  while(true) {
    var_b39211a02e6399a9 = function_50f40ccac88f47f8(level.var_7c354b5a3d713918);

    if(isDefined(level.var_316f2923d9c0cf05.user) && isDefined(level.var_7c354b5a3d713918) && var_b39211a02e6399a9 == 1) {
      if(!level utility::flag("rh_vo_sight")) {
        level utility::flag_set("rh_vo_sight");
        wait 1.75;
        level overlord::playconversation(#"hash_b5053083b76c51e8");
        return;
      }
    }

    waitframe();
  }
}

function function_50f40ccac88f47f8(target) {
  level endon(#"game_ended");
  level endon(#"hash_fad5f9cae006630c");

  if(isDefined(level.var_316f2923d9c0cf05.user) && isDefined(target) && isDefined(level.var_316f2923d9c0cf05.var_5c2bcd7427b332a7)) {
    if(utility::within_fov(level.var_316f2923d9c0cf05.var_5c2bcd7427b332a7.origin, level.var_316f2923d9c0cf05.user getplayerangles(), target.origin, cos(6))) {
      return true;
    }
  }

  return false;
}

function function_3fddce0b3fb15830() {
  level endon(#"game_ended");
  level endon(#"hash_e796c15fd2e1ad6");
  level utility::flag_wait("rh_sauce_arambam");
  level thread function_e5640ed5e4eb6f06();

  while(true) {
    var_bd5c3009de5e40bd = utility::getStruct("rh_kite_1", "targetname");
    var_bd5c2d09de5e3a24 = utility::getStruct("rh_kite_2", "targetname");

    if(isDefined(var_bd5c3009de5e40bd) && isDefined(var_bd5c2d09de5e3a24) && level.var_d10ffa3495170564 == 1) {
      level notify(#"hash_ba0c4f7a3da27356");
      var_b994d835a69a8de = spawn("script_model", var_bd5c3009de5e40bd.origin);
      var_b994d835a69a8de.angles = var_bd5c3009de5e40bd.angles;
      var_b994d835a69a8de setscale(0.1);
      var_b994d835a69a8de setModel("c_sat_zmb_galileo_drone_mq_prototype");
      level.var_7c354b5a3d713918 = var_b994d835a69a8de;
      namespace_d5b50a63442b1dde::function_b095db21aed570fe(var_b994d835a69a8de, 0, var_bd5c3009de5e40bd.origin);
      level callback::add("telescope_target_acquired", &function_5894d81266439939, {
        #var_b994d835a69a8de: var_b994d835a69a8de
      });
      var_b994d835a69a8de thread function_9e444d9147620492();
      var_b994d835a69a8de moveTo(var_bd5c2d09de5e3a24.origin, 16, 1, 0);
      var_b994d835a69a8de waittill(#"movedone");
      waitframe();

      if(isDefined(var_b994d835a69a8de)) {
        namespace_d5b50a63442b1dde::function_b28785f5286548e3(var_b994d835a69a8de);
        waitframe();
        var_b994d835a69a8de delete();
        level.var_7c354b5a3d713918 = undefined;
        var_b994d835a69a8de = undefined;
      }
    }

    wait 2;
  }
}

function private function_9e444d9147620492() {
  self endon(#"death");

  while(isDefined(self)) {
    self rotateTo(self.angles + (-1, 0, 0), 0.1, 0, 0);
    self waittill(#"rotatedone");
    waitframe();
  }
}

function private function_5894d81266439939(params, info) {
  if(params.ent != info.var_b994d835a69a8de) {
    return;
  }

  if(level utility::flag("look_at_sauce")) {
    return;
  }

  level utility::flag_set("look_at_sauce");
  level notify(#"hash_e796c15fd2e1ad6");
  info.var_b994d835a69a8de moveTo(info.var_b994d835a69a8de.origin + (0, 0, 0), 0.1);
  function_279031f3ca0ba373(info.var_b994d835a69a8de, 0, 0);
  wait 0.8;
  player = level.var_316f2923d9c0cf05.user;

  if(isDefined(player) && isalive(player)) {
    player thread function_c473ef2ca3032767(0.5, 1);
  }

  level notify(#"hash_fad5f9cae006630c");

  if(isalive(player) && level.var_316f2923d9c0cf05.var_5c2bcd7427b332a7) {
    player notifyonplayercommandremove("telescope_exit", "+stance");
    player notifyonplayercommandremove("telescope_exit", "+prone");
    player notifyonplayercommandremove("telescope_exit", "+movedown");
    level.var_316f2923d9c0cf05.telescope_interact thread namespace_d5b50a63442b1dde::function_72b79a760dd653d6(player);
  }

  if(info.var_b994d835a69a8de) {
    namespace_d5b50a63442b1dde::function_b28785f5286548e3(info.var_b994d835a69a8de);
  }

  level thread function_649298d98daf553a();
  level thread overlord::playconversation(#"hash_a4e91518616c45ac");
  wait 0.9;

  if(info.var_b994d835a69a8de) {
    info.var_b994d835a69a8de delete();
    level.var_7c354b5a3d713918 = undefined;
  }
}

function private function_c473ef2ca3032767(fade_out_time, fade_in_time, var_280fc6a5f41ac78 = "white") {
  self playsoundtoplayer("evt_mq_white_out", self);
  hud_util::fade_out(fade_out_time, var_280fc6a5f41ac78);
  hud_util::fade_in(fade_in_time, var_280fc6a5f41ac78);
}

function function_279031f3ca0ba373(ufo, var_911c975943879adb, var_66c46b586799c823) {
  level endon(#"game_ended");
  self endon(#"hash_fd5c21e94218cc58");

  while(true) {
    if(var_66c46b586799c823 == 1) {
      fx = utility::getfx("disc_light");
    } else {
      fx = utility::getfx("ufo_signal");
    }

    for(i = 0; i < 3; i++) {
      playFXOnTag(fx, ufo, "tag_origin");
      wait 0.75;
      killfxontag(fx, ufo, "tag_origin");

      if(i < 2) {
        wait 0.75;
      }
    }

    if(var_911c975943879adb == 0) {
      return;
    }

    wait 2;
  }
}

function function_649298d98daf553a() {
  var_8fb44f170bdd1d75 = utility::getStruct("metro_fx_1", "targetname");
  var_8fb44c170bdd16dc = utility::getStruct("metro_fx_2", "targetname");
  level.var_a05fcd225aa6717f = utility::spawn_model("tag_origin", var_8fb44f170bdd1d75.origin, var_8fb44f170bdd1d75.angles);
  level.var_a05fce225aa673b2 = utility::spawn_model("tag_origin", var_8fb44c170bdd16dc.origin, var_8fb44c170bdd16dc.angles);
  trigger_1 = getEnt("eel_1", "targetname");
  trigger_2 = getEnt("eel_2", "targetname");
  trigger_1 thread function_279031f3ca0ba373(level.var_a05fcd225aa6717f, 1, 1);
  trigger_2 thread function_279031f3ca0ba373(level.var_a05fce225aa673b2, 1, 1);
  level.var_2e6672537f950f0b = 0;
  level callback::add(#"hash_12e46fcd7fde23b", &function_d1c8ecf5a70b0015, {
    #trigger_2: trigger_2, #trigger_1: trigger_1
  });
}

function function_d1c8ecf5a70b0015(params, info) {
  if(level utility::flag("ruby_mq_all_5_melody_pillars_on")) {
    trigger_1 = info.trigger_1;
    trigger_2 = info.trigger_2;

    if(params.Stick istouching(trigger_1) && !level utility::flag("rh_stick_hit_detected_t1")) {
      level utility::flag_set("rh_stick_hit_detected_t1");
      trigger_1 notify(#"hash_fd5c21e94218cc58");
      fx = utility::getfx("ufo_signal");
      killfxontag(fx, level.var_a05fcd225aa6717f, "tag_origin");
      level thread function_64d9a6aea15afc6b();
      level.var_2e6672537f950f0b++;
    } else if(params.Stick istouching(trigger_2) && !level utility::flag("rh_stick_hit_detected_t2")) {
      level utility::flag_set("rh_stick_hit_detected_t2");
      trigger_2 notify(#"hash_fd5c21e94218cc58");
      fx = utility::getfx("ufo_signal");
      killfxontag(fx, level.var_a05fce225aa673b2, "tag_origin");
      level thread function_64d9a6aea15afc6b();
      level.var_2e6672537f950f0b++;
    }

    if(level.var_2e6672537f950f0b == 2) {
      level callback::remove(#"hash_12e46fcd7fde23b", &function_d1c8ecf5a70b0015);
      level thread function_1403dddb0ef63453();
      level utility::flag_set("rh_sauce_kandip");
    }
  }
}

function function_1403dddb0ef63453() {
  level endon(#"game_ended");
  wait 3;
  level thread overlord::playconversation(#"hash_2650bc717b30b0c9");
}

function function_64d9a6aea15afc6b() {
  var_dc0ffb582ecb84cf = ["step4_pillar_1", "step4_pillar_2", "step4_pillar_3", "step4_pillar_4", "step4_pillar_5"];
  var_e791177c642a71bb = [];

  for(i = 0; i < var_dc0ffb582ecb84cf.size; i++) {
    var_fe3d40e2aa954ccc = utility::getStruct(var_dc0ffb582ecb84cf[i], "targetname");
    var_e791177c642a71bb[i] = spawnscriptable(%"sat_zm_ruby_mars_pillar_fx", var_fe3d40e2aa954ccc.origin);
  }

  if(isDefined(var_e791177c642a71bb)) {
    var_e791177c642a71bb[0] utility::function_7c10ea82c1e305b8("trigger_1", "on");
    wait 0.1;
    var_e791177c642a71bb[1] utility::function_7c10ea82c1e305b8("trigger_2", "on");
    wait 0.1;
    var_e791177c642a71bb[2] utility::function_7c10ea82c1e305b8("trigger_3", "on");
    wait 0.1;
    var_e791177c642a71bb[3] utility::function_7c10ea82c1e305b8("trigger_4", "on");
    wait 0.1;
    var_e791177c642a71bb[4] utility::function_7c10ea82c1e305b8("trigger_5", "on");
  }

  wait 3;

  if(isDefined(var_e791177c642a71bb)) {
    foreach(trigger in var_e791177c642a71bb) {
      if(isDefined(trigger)) {
        trigger utility::function_7c10ea82c1e305b8("trigger_1", "off");
        trigger utility::function_7c10ea82c1e305b8("trigger_2", "off");
        trigger utility::function_7c10ea82c1e305b8("trigger_3", "off");
        trigger utility::function_7c10ea82c1e305b8("trigger_4", "off");
        trigger utility::function_7c10ea82c1e305b8("trigger_5", "off");
      }
    }
  }

  foreach(trigger in var_e791177c642a71bb) {
    if(isDefined(trigger)) {
      trigger freescriptable();
    }
  }
}

function private function_2b2f7b4a77e2736c() {}

function function_41c78553b3ccc8e6() {
  level endon(#"game_ended");
  level endon(#"hash_83d54c1b3ae49531");
  level utility::flag_wait("rh_sauce_kandip");
  level.var_89ccb7533940f0aa = {
    #var_f369507b2a7f755c: 0, #var_69d604f812836e58: 0, #var_593ef34f0cb47d6a: 0, #var_dd476c5027cb7734: 0, #count: 0
  };
  level.var_b6fb1789eda91bc9 = [];
  level.var_680bbc76d58fbc18 = [];
  level.var_3efed015736ad2f6 = 0;

  if(!level callback::exists(#"hash_b61059e638cec9a3", &function_ac52ce17773e685a)) {
    level callback::add(#"hash_b61059e638cec9a3", &function_ac52ce17773e685a);
  }

  level thread function_842128ea425f960f();
  var_b6f870b1487bb0ec = utility::getStruct("angel_spawn", "targetname");

  if(isDefined(var_b6f870b1487bb0ec)) {
    var_97b28ab23fae8af4 = spawn("script_model", var_b6f870b1487bb0ec.origin);
    var_97b28ab23fae8af4.angles = var_b6f870b1487bb0ec.angles;
    var_97b28ab23fae8af4 setModel("mgl_ufo_large_zm");
    var_97b28ab23fae8af4 thread function_4bf3f7f4626e0d59();
    var_8591591d876774f7 = utility::getStruct("angel_takeoff_1", "targetname");

    if(isDefined(var_8591591d876774f7)) {
      var_97b28ab23fae8af4 moveTo(var_8591591d876774f7.origin, 1);
      var_97b28ab23fae8af4 waittill(#"movedone");
    }

    var_97b28ab23fae8af4 playsoundonmovingent(#"hash_4d0857aba6363967");
    var_97b28ab23fae8af4 playLoopSound(#"hash_51ef13f4014fc424");
    var_c9eef348ba2cbfa8 = utility::getStruct("angel_1", "targetname");

    if(isDefined(var_c9eef348ba2cbfa8)) {
      var_97b28ab23fae8af4 moveTo(var_c9eef348ba2cbfa8.origin, 7.5, 0.75, 0.75);
      var_97b28ab23fae8af4 waittill(#"movedone");
    }

    level.var_96dd96e5b7d318ef = var_97b28ab23fae8af4;
    level thread function_1ea777f8e175b5df();
    level thread function_49265605386984e2();
    level thread function_289f50c4898d1b2a();
  }
}

function function_49265605386984e2() {
  fx = utility::getfx("ufo_reward_code");
  level.var_826d0f960e00f593 = utility::spawn_model("tag_origin", level.var_96dd96e5b7d318ef.origin + (0, 0, -55), level.var_96dd96e5b7d318ef.angles);
  level.var_21c1dfcd21dc0acc = function_3f7a5a3ca7219458(["S", "L", "F", "T"]);
  level.var_39e3204ce1ee2dc8 = [];
  level thread function_9b5bb08338acd3e7(fx, level.var_21c1dfcd21dc0acc);
}

function private function_3f7a5a3ca7219458(var_e5a2f1b3222012cf) {
  var_6321503061b8cc89 = [];

  while(var_e5a2f1b3222012cf.size > 0) {
    idx = randomintrange(0, var_e5a2f1b3222012cf.size - 1);
    letter = var_e5a2f1b3222012cf[idx];
    var_6321503061b8cc89[var_6321503061b8cc89.size] = letter;
    var_e5a2f1b3222012cf = arrayremove(var_e5a2f1b3222012cf, letter);
  }

  return var_6321503061b8cc89;
}

function private function_b77ebfd147137382(letter) {
  if(letter == "S") {
    return "...";
  } else if(letter == "L") {
    return ".-..";
  } else if(letter == "F") {
    return "..-.";
  } else if(letter == "T") {
    return "-";
  }

  return "";
}

function private function_9b5bb08338acd3e7(fx, var_81356de851c8f173) {
  level endon(#"game_ended");
  level endon(#"hash_9b87f20237f8f218");
  level endon(#"hash_83d54c1b3ae49531");

  if(!(isDefined(fx) && isDefined(var_81356de851c8f173) && isDefined(level.var_826d0f960e00f593))) {
    return;
  }

  while(true) {
    for(i = 0; i < var_81356de851c8f173.size; i++) {
      letter = var_81356de851c8f173[i];
      pattern = function_b77ebfd147137382(letter);
      function_b84b7ef990e0099e(fx, pattern);

      if(i < var_81356de851c8f173.size - 1) {
        wait 4.25;
      }
    }

    stopFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
    wait 10;
    stopFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
  }
}

function private function_b84b7ef990e0099e(fx, pattern) {
  if(!(isDefined(fx) && isDefined(pattern) && isDefined(level.var_826d0f960e00f593))) {
    return;
  }

  for(i = 0; i < pattern.size; i++) {
    SYMBOL = pattern[i];

    if(SYMBOL == ".") {
      playFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
      wait 0.65;
      stopFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
    } else if(SYMBOL == "-") {
      playFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
      wait 3;
      stopFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
    }

    if(i < pattern.size - 1) {
      stopFXOnTag(fx, level.var_826d0f960e00f593, "tag_origin");
      wait 1.5;
    }
  }
}

function private function_4bf3f7f4626e0d59() {
  self endon(#"death");

  while(isDefined(self)) {
    self rotateTo(self.angles + (0, 5, 0), 0.1, 0, 0);
    waitframe();
  }
}

function function_88038adedb83a28c() {
  level endon(#"game_ended");
  self endon(#"death");
  var_c9eef648ba2cc641 = utility::getStruct("angel_2", "targetname");

  if(isDefined(var_c9eef648ba2cc641)) {
    self moveTo(var_c9eef648ba2cc641.origin, 3.5, 0.5, 0.5);
    self waittill(#"movedone");
  }
}

function function_88038bdedb83a4bf() {
  level endon(#"game_ended");
  self endon(#"death");
  var_c9eef548ba2cc40e = utility::getStruct("angel_8", "targetname");

  if(isDefined(var_c9eef548ba2cc40e)) {
    self moveTo(var_c9eef548ba2cc40e.origin, 2, 0.5, 0.5);
    self waittill(#"movedone");
  }
}

function function_6af3e77142143766() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_2e68bbae0763d129");
  level endon(#"hash_83d54c1b3ae49531");
  var_9b651b3216dfd016 = utility::getStruct("angel_center", "targetname");
  var_f14918325569465d = var_9b651b3216dfd016.origin + (-6600, 500, 0);

  if(isDefined(var_f14918325569465d)) {
    self moveTo(var_f14918325569465d, 3, 0.25, 0.25);
    self waittill(#"movedone");
  }

  self.var_4d9eee75dfab990e = 0;
  self.v_up = anglestoup(var_9b651b3216dfd016.angles);
  self.var_a155468e55c61326 = 0;

  while(true) {
    self.var_a155468e55c61326 += 0.7;
    newoffset = rotatepointaroundvector(self.v_up, (-6600, 500, 0), self.var_a155468e55c61326);
    newposition = var_9b651b3216dfd016.origin + newoffset;
    self moveTo(newposition, 0.1);
    waitframe();
  }
}

function function_86736d4be11abbae() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_83d54c1b3ae49531");
  self notify(#"hash_2e68bbae0763d129");
  var_c9eef548ba2cc40e = utility::getStruct("angel_3", "targetname");

  if(isDefined(var_c9eef548ba2cc40e)) {
    self moveTo(var_c9eef548ba2cc40e.origin, 5, 1, 1);
    self waittill(#"movedone");
  }

  wait 1.8;
  var_73ba4a5d351f5560 = utility::getfx("ufo_laser_spawn");
  var_8572982e37f6c36 = utility::getfx("ufo_beam");
  waitframe();
  playworldsound(self.origin - (0, 0, 100), #"hash_5828baa197619874");

  if(!self.var_e06a5125d6e50f0f) {
    self.var_e06a5125d6e50f0f = utility::play_loopsound_in_space(#"hash_88d214fffdb904d4", self.origin - (0, 0, 100));
  }

  playFXOnTag(var_73ba4a5d351f5560, self, "tag_origin");
  waitframe();
  playFXOnTag(var_8572982e37f6c36, self, "tag_origin");
  wait 0.85;

  if(isDefined(level.var_b6fb1789eda91bc9)) {
    foreach(mover in level.var_b6fb1789eda91bc9) {
      mover function_ccb1904a437b9ebf(var_c9eef548ba2cc40e.origin, self);
    }
  }

  wait 0.5;

  if(isDefined(self)) {
    fx = utility::getfx("ufo_reward_blast");
    playFXOnTag(fx, self, "tag_origin");
  }

  foreach(scriptable in level.var_680bbc76d58fbc18) {
    level.var_680bbc76d58fbc18 = arrayremove(level.var_680bbc76d58fbc18, scriptable);
    scriptable freescriptable();
  }

  level function_dff8e580b6c0286c();

  if(self.var_e06a5125d6e50f0f) {
    self.var_e06a5125d6e50f0f delete();
  }

  playworldsound(self.origin - (0, 0, 100), #"hash_8210e5fc4bf08b2d");
  stopFXOnTag(var_73ba4a5d351f5560, self, "tag_origin");
  stopFXOnTag(var_8572982e37f6c36, self, "tag_origin");
  wait 1.3;
}

function function_880388dedb839e26() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_83d54c1b3ae49531");
  self notify(#"hash_2e68bbae0763d129");
  var_c9eef548ba2cc40e = utility::getStruct("angel_3", "targetname");

  if(isDefined(var_c9eef548ba2cc40e)) {
    self moveTo(var_c9eef548ba2cc40e.origin, 5, 1, 1);
    self waittill(#"movedone");
  }

  wait 2;
  playworldsound(self.origin - (0, 0, 100), #"hash_5828baa197619874");

  if(!self.var_e06a5125d6e50f0f) {
    self.var_e06a5125d6e50f0f = utility::play_loopsound_in_space(#"hash_88d214fffdb904d4", self.origin - (0, 0, 100));
  }

  var_73ba4a5d351f5560 = utility::getfx("ufo_laser_spawn");
  var_8572982e37f6c36 = utility::getfx("ufo_beam");
  waitframe();
  playFXOnTag(var_73ba4a5d351f5560, self, "tag_origin");
  waitframe();
  playFXOnTag(var_8572982e37f6c36, self, "tag_origin");
  wait 0.85;

  if(isDefined(level.var_b6fb1789eda91bc9)) {
    foreach(mover in level.var_b6fb1789eda91bc9) {
      mover function_ccb1904a437b9ebf(var_c9eef548ba2cc40e.origin);
    }
  }

  wait 1;

  if(isDefined(self)) {
    fx = utility::getfx("ufo_reward_blast");
    playFXOnTag(fx, self, "tag_origin");
  }

  foreach(scriptable in level.var_680bbc76d58fbc18) {
    scriptable freescriptable();
  }

  var_d8498848cb63dfdd = spawn("script_model", var_c9eef548ba2cc40e.origin);
  var_d8498848cb63dfdd setscale(5);
  var_d8498848cb63dfdd setModel("sat_zm_alien_body_ruby");
  var_bb062e45bde8f8ae = utility::getStruct("ali", "targetname");
  var_d8498848cb63dfdd moveTo(var_bb062e45bde8f8ae.origin, 5);
  var_d8498848cb63dfdd rotateTo(var_bb062e45bde8f8ae.angles, 5);
  var_d8498848cb63dfdd waittill(#"movedone");
  playworldsound(var_d8498848cb63dfdd.origin + (0, 0, 15), #"hash_f3dc5e89d9d29de6");
  var_d8498848cb63dfdd.interact = interaction::register_interact(var_d8498848cb63dfdd.origin + (0, 0, 25), 80, &function_97d4ca5bdf1a4985, &function_6f54b3e0c81c720b);
  var_d8498848cb63dfdd.interact.var_d8498848cb63dfdd = var_d8498848cb63dfdd;

  if(self.var_e06a5125d6e50f0f) {
    self.var_e06a5125d6e50f0f delete();
  }

  playworldsound(self.origin - (0, 0, 100), #"hash_8210e5fc4bf08b2d");
  stopFXOnTag(var_73ba4a5d351f5560, self, "tag_origin");
  stopFXOnTag(var_8572982e37f6c36, self, "tag_origin");
  wait 1.3;
  level thread overlord::playconversation(#"hash_ce4ea7b75e2ca545");
  thread function_5e4e9cceb4aee54f();
}

function function_ccb1904a437b9ebf(origin, ufo) {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_83d54c1b3ae49531");

  if(level.var_89ccb7533940f0aa.count == 1) {
    level thread overlord::playconversation(hashcat(#"hash_af70c25335cac675", randomintrange(1, 4)));
  }

  self moveTo(origin + (0, 0, -200), 3);
  self rotateTo(self.angles + (0, 720, 0), 3);
  self waittill(#"movedone");

  foreach(var_b3053b25c717315a in level.var_680bbc76d58fbc18) {
    var_b3053b25c717315a utility::function_7c10ea82c1e305b8("dissolve", "dissolve");
  }

  wait 1;
  level notify(#"hash_e212f2ca269cdadc");
  self delete();
}

function function_dff8e580b6c0286c() {
  if(!(isDefined(level.var_21c1dfcd21dc0acc) && isDefined(level.var_39e3204ce1ee2dc8) && isDefined(level.var_96dd96e5b7d318ef))) {
    return;
  }

  idx = level.var_39e3204ce1ee2dc8.size - 1;

  if(idx < 0 || idx >= level.var_21c1dfcd21dc0acc.size) {
    return;
  }

  var_8d0a9a7366274401 = 1;

  for(i = 0; i <= idx; i++) {
    if(!isDefined(level.var_39e3204ce1ee2dc8[i]) || !isDefined(level.var_21c1dfcd21dc0acc[i])) {
      var_8d0a9a7366274401 = 0;
      break;
    }

    if(level.var_39e3204ce1ee2dc8[i] != level.var_21c1dfcd21dc0acc[i]) {
      var_8d0a9a7366274401 = 0;
      break;
    }
  }

  var_974e7326e0afeb4e = function_3ed4d422591d18ea(var_8d0a9a7366274401);

  if(!isDefined(var_974e7326e0afeb4e)) {
    return;
  }

  count = function_2765712cd1dbd45e(var_974e7326e0afeb4e);
  function_2f43168b814290d2(var_974e7326e0afeb4e, count);
}

function private function_2765712cd1dbd45e(var_974e7326e0afeb4e) {
  switch (var_974e7326e0afeb4e) {
    case % "itemspawnentry:zm_t10_item_aether_tool_4":
      return 1;
    case % "itemspawnentry:zm_sat_item_weapon_pi_raygun":
      return 1;
    case % "itemspawnentry:zm_t10_item_aether_crystal_3":
      return 1;
    case % "itemspawnentry:zm_t10_item_essence_large":
      return 600;
    case % "itemspawnentry:zm_t10_item_trials_salvage_green_500":
      return 500;
    case % "itemspawnentry:zm_t10_item_essence_large_700":
      return 700;
    default:
      return 1;
  }
}

function private function_3ed4d422591d18ea(var_8d0a9a7366274401) {
  if(var_8d0a9a7366274401) {
    if(level.var_89ccb7533940f0aa.count == 1) {
      return % "itemspawnentry:zm_t10_item_aether_tool_4";
    } else if(level.var_89ccb7533940f0aa.count == 2) {
      return % "itemspawnentry:zm_sat_item_weapon_pi_raygun";
    } else if(level.var_89ccb7533940f0aa.count == 3) {
      return % "itemspawnentry:zm_t10_item_aether_crystal_3";
    }
  } else if(level.var_89ccb7533940f0aa.count == 1) {
    return % "itemspawnentry:zm_t10_item_essence_large";
  } else if(level.var_89ccb7533940f0aa.count == 2) {
    return % "itemspawnentry:zm_t10_item_trials_salvage_green_500";
  } else if(level.var_89ccb7533940f0aa.count == 3) {
    return % "itemspawnentry:zm_t10_item_essence_large_700";
  }

  return % "itemspawnentry:zm_t10_item_essence_large";
}

function private function_2f43168b814290d2(item_bundle, count) {
  if(!(isDefined(item_bundle) && isDefined(count) && isDefined(level.var_96dd96e5b7d318ef))) {
    return;
  }

  spawn_options = common_item::function_bc5ff2958b71a708(level.var_96dd96e5b7d318ef.origin, level.var_96dd96e5b7d318ef.angles);
  spawn_options.critical = 1;
  spawn_options.var_fd47e835523b473f = 1;
  var_c11a9fdca5ec018d = common_item::function_61c2c0251e742ffd(item_bundle, count, spawn_options);

  if(isDefined(var_c11a9fdca5ec018d)) {
    var_c11a9fdca5ec018d.mover = utility::spawn_model("tag_origin", var_c11a9fdca5ec018d.origin, var_c11a9fdca5ec018d.angles);
    var_c11a9fdca5ec018d utility::scriptable_setparententity(var_c11a9fdca5ec018d.mover);

    if(!isDefined(level.var_321a2a60b94e8813) || level.var_321a2a60b94e8813.size == 0) {
      level.var_321a2a60b94e8813 = utility::getStructArray("rev", "targetname");
    }

    if(!isDefined(level.var_321a2a60b94e8813) || level.var_321a2a60b94e8813.size <= 0) {
      var_4cdfafebe4a5fdf6 = utility::getStruct("rev", "targetname");
    } else {
      idx = randomintrange(0, level.var_321a2a60b94e8813.size - 1);
      var_4cdfafebe4a5fdf6 = level.var_321a2a60b94e8813[idx];
      level.var_321a2a60b94e8813 = arrayremove(level.var_321a2a60b94e8813, var_4cdfafebe4a5fdf6);
    }

    offset = function_6732463d04a25fb8(item_bundle);

    if(isDefined(var_4cdfafebe4a5fdf6)) {
      var_c11a9fdca5ec018d.mover moveTo(var_4cdfafebe4a5fdf6.origin + (0, 0, offset), 5);
      var_c11a9fdca5ec018d.mover waittill(#"movedone");
    }
  }
}

function private function_6732463d04a25fb8(var_974e7326e0afeb4e) {
  switch (var_974e7326e0afeb4e) {
    case % "itemspawnentry:zm_t10_item_aether_tool_4":
      return 0;
    case % "itemspawnentry:zm_sat_item_weapon_pi_raygun":
      return 0;
    case % "itemspawnentry:zm_t10_item_aether_crystal_3":
      return 0;
    case % "itemspawnentry:zm_t10_item_essence_large":
      return -6;
    case % "itemspawnentry:zm_t10_item_trials_salvage_green_500":
      return -6;
    case % "itemspawnentry:zm_t10_item_essence_large_700":
      return -6;
    default:
      return 0;
  }
}

function function_5e4e9cceb4aee54f() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_83d54c1b3ae49531");

  if(self.var_e06a5125d6e50f0f) {
    self.var_e06a5125d6e50f0f delete();
  }

  var_c70762b488857e22 = utility::getStruct("angel_4", "targetname");
  var_c70761b488857bef = utility::getStruct("angel_5", "targetname");
  var_c70760b4888579bc = utility::getStruct("angel_6", "targetname");
  var_c7075fb488857789 = utility::getStruct("angel_7", "targetname");
  self moveTo(var_c70762b488857e22.origin, 3, 0.5, 1);
  self waittill(#"movedone");
  self moveTo(var_c70761b488857bef.origin, 1.8, 0.5, 0.5);
  self waittill(#"movedone");
  self moveTo(var_c70760b4888579bc.origin, 1.8, 0.5, 0.5);
  self waittill(#"movedone");
  self moveTo(var_c7075fb488857789.origin, 15, 7);
  self waittill(#"movedone");
  self delete();
}

function function_ac52ce17773e685a(params) {
  level.var_3143bafa8162c924 = params.ent;
}

function function_842128ea425f960f() {
  a_triggers = getEntArray("t", "targetname");

  foreach(trigger in a_triggers) {
    if(isDefined(trigger)) {
      trigger thread function_8fe48b4429e09986();
    }
  }
}

function function_8fe48b4429e09986() {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(level.var_3143bafa8162c924) && level.var_3143bafa8162c924 istouching(self) && !level utility::flag("rh_block_exibit")) {
      if(self.script_noteworthy == "f_go") {
        if(utility::flag("rh_f_go")) {
          return;
        }

        var_3322310b7ce77d9c = getEnt("rh_go", "targetname");
        var_3322310b7ce77d9c hide();

        if(isDefined(level.var_bf32046fb0aedcb8)) {
          foreach(Exhibit in level.var_bf32046fb0aedcb8) {
            if(Exhibit.name == "f") {
              Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
            }
          }
        }

        level utility::flag_set("rh_f_go");
        var_7db80bd0af60eb99 = utility::getStruct("go_sp", "targetname");
        var_b32b98bad6006ab8 = utility::getStruct("go_md", "targetname");
        var_298add0dbd41c8c7 = utility::getStruct("go_ld", "targetname");
        var_c0bc564b572c3cae = spawnscriptable(%"hash_3a65bd50463f9c7", var_7db80bd0af60eb99.origin, var_7db80bd0af60eb99.angles);
        waitframe();
        mover = utility::spawn_model("tag_origin", var_c0bc564b572c3cae.origin, var_c0bc564b572c3cae.angles);
        var_c0bc564b572c3cae scriptablesetparententity(mover);
        waitframe();
        level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
        level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_c0bc564b572c3cae;
        mover thread utility::function_8001268940441423(var_7db80bd0af60eb99.origin, var_298add0dbd41c8c7.origin, var_b32b98bad6006ab8.origin, 0.6, 1, 1);
        mover rotateTo(var_298add0dbd41c8c7.angles, 0.55);
        wait 0.75;
        code = "F";
        level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
        level.var_89ccb7533940f0aa.count++;
      } else if(self.script_noteworthy == "to_t") {
        if(utility::flag("rh_to_t")) {
          return;
        }

        var_32e0310b7c9ee403 = getEnt("rh_to", "targetname");
        var_32e0310b7c9ee403 hide();
        level utility::flag_set("rh_to_t");

        if(isDefined(level.var_bf32046fb0aedcb8)) {
          foreach(Exhibit in level.var_bf32046fb0aedcb8) {
            if(Exhibit.name == "t") {
              Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
            }
          }
        }

        var_a6e9ca053ee148a5 = utility::getStruct("to_sp", "targetname");
        var_b60b80bb319425e4 = utility::getStruct("to_md", "targetname");
        var_293051d67ac810bb = utility::getStruct("to_ld", "targetname");
        var_f8676d687a1990e = spawnscriptable(%"hash_2a4c494b5f57a57", var_a6e9ca053ee148a5.origin, var_a6e9ca053ee148a5.angles);
        waitframe();
        mover = utility::spawn_model("tag_origin", var_f8676d687a1990e.origin, var_f8676d687a1990e.angles);
        var_f8676d687a1990e scriptablesetparententity(mover);
        waitframe();
        level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
        level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_f8676d687a1990e;
        mover thread utility::function_8001268940441423(var_a6e9ca053ee148a5.origin, var_293051d67ac810bb.origin, var_b60b80bb319425e4.origin, 0.6, 1, 1);
        mover rotateTo(var_293051d67ac810bb.angles, 0.55);
        wait 0.75;
        code = "T";
        level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
        level.var_89ccb7533940f0aa.count++;
      } else if(self.script_noteworthy == "as_to") {
        if(utility::flag("rh_as_to")) {
          return;
        }

        var_333c2d0b7d039dda = getEnt("rh_sp", "targetname");
        var_333c2d0b7d039dda hide();

        if(isDefined(level.var_bf32046fb0aedcb8)) {
          foreach(Exhibit in level.var_bf32046fb0aedcb8) {
            if(Exhibit.name == "s") {
              Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
            }
          }
        }

        level utility::flag_set("rh_as_to");
        var_b95783c013165695 = utility::getStruct("sp_sp", "targetname");
        var_a05a46badfe2ea74 = utility::getStruct("sp_md", "targetname");
        var_9381532426610bab = utility::getStruct("sp_ld", "targetname");
        var_64ada7c2e7ee5b4a = spawnscriptable(%"hash_4957c386c8f7ff77", var_b95783c013165695.origin, var_b95783c013165695.angles);
        waitframe();
        mover = utility::spawn_model("tag_origin", var_64ada7c2e7ee5b4a.origin, var_64ada7c2e7ee5b4a.angles);
        var_64ada7c2e7ee5b4a scriptablesetparententity(mover);
        waitframe();
        level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
        level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_64ada7c2e7ee5b4a;
        mover thread utility::function_8001268940441423(var_b95783c013165695.origin, var_9381532426610bab.origin, var_a05a46badfe2ea74.origin, 0.6, 1, 1);
        mover rotateTo(var_9381532426610bab.angles, 0.55);
        wait 0.75;
        code = "S";
        level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
        level.var_89ccb7533940f0aa.count++;
      } else if(self.script_noteworthy == "lv_lp") {
        if(utility::flag("rh_lv_lp")) {
          return;
        }

        var_3303180b7cc4f4c0 = getEnt("rh_lv", "targetname");
        var_3303180b7cc4f4c0 hide();

        if(isDefined(level.var_bf32046fb0aedcb8)) {
          foreach(Exhibit in level.var_bf32046fb0aedcb8) {
            if(Exhibit.name == "l") {
              Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
            }
          }
        }

        level utility::flag_set("rh_lv_lp");
        var_448f3c4aca6d837a = utility::getStruct("lv_sp", "targetname");
        var_c9fe560f1197588b = utility::getStruct("lv_md", "targetname");
        var_e05ee3f9404aa8e6 = utility::getStruct("lv_ld", "targetname");
        var_ac2907d9c9215c6d = spawnscriptable(%"hash_2de62758bd5e6853", var_448f3c4aca6d837a.origin, var_448f3c4aca6d837a.angles);
        waitframe();
        mover = utility::spawn_model("tag_origin", var_ac2907d9c9215c6d.origin, var_ac2907d9c9215c6d.angles);
        var_ac2907d9c9215c6d scriptablesetparententity(mover);
        waitframe();
        level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
        level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_ac2907d9c9215c6d;
        mover thread utility::function_8001268940441423(var_448f3c4aca6d837a.origin, var_e05ee3f9404aa8e6.origin, var_c9fe560f1197588b.origin, 0.6, 1, 1);
        mover rotateTo(var_e05ee3f9404aa8e6.angles, 0.55);
        wait 0.75;
        code = "L";
        level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
        level.var_89ccb7533940f0aa.count++;
      }
    }

    waitframe();
  }
}

function function_1ea777f8e175b5df() {
  level endon(#"game_ended");

  while(true) {
    if(level.var_89ccb7533940f0aa.count == 1 && level.var_89ccb7533940f0aa.var_dd476c5027cb7734 == 0 && isDefined(level.var_96dd96e5b7d318ef)) {
      level notify(#"hash_9b87f20237f8f218");
      fx = utility::getfx("ufo_reward_code");
      killfxontag(fx, level.var_826d0f960e00f593, "tag_origin");
      level.var_89ccb7533940f0aa.var_dd476c5027cb7734 = 1;
      level utility::flag_set("rh_block_exibit");
      level function_de78939d840cc483();
      level.var_96dd96e5b7d318ef function_86736d4be11abbae();
      level.var_96dd96e5b7d318ef thread function_88038adedb83a28c();
      wait 2;
      level utility::flag_clear("rh_block_exibit");
      level function_ea6f65d35ae7272c();
    } else if(level.var_89ccb7533940f0aa.count == 2 && level.var_89ccb7533940f0aa.var_593ef34f0cb47d6a == 0 && isDefined(level.var_96dd96e5b7d318ef)) {
      level.var_89ccb7533940f0aa.var_593ef34f0cb47d6a = 1;
      level utility::flag_set("rh_block_exibit");
      level function_de78939d840cc483();
      level.var_96dd96e5b7d318ef function_86736d4be11abbae();
      level.var_96dd96e5b7d318ef thread function_88038bdedb83a4bf();
      level utility::flag_clear("rh_block_exibit");
      wait 2;
      level function_ea6f65d35ae7272c();
    } else if(level.var_89ccb7533940f0aa.count == 3 && level.var_89ccb7533940f0aa.var_69d604f812836e58 == 0 && isDefined(level.var_96dd96e5b7d318ef)) {
      level.var_89ccb7533940f0aa.var_69d604f812836e58 = 1;
      level utility::flag_set("rh_block_exibit");
      level function_de78939d840cc483();
      level.var_96dd96e5b7d318ef function_86736d4be11abbae();
      level.var_96dd96e5b7d318ef thread function_6af3e77142143766();
      level utility::flag_clear("rh_block_exibit");
      level function_ea6f65d35ae7272c();
    } else if(level.var_89ccb7533940f0aa.count == 4 && level.var_89ccb7533940f0aa.var_f369507b2a7f755c == 0 && isDefined(level.var_96dd96e5b7d318ef)) {
      level.var_89ccb7533940f0aa.var_f369507b2a7f755c = 1;
      level utility::flag_set("rh_block_exibit");
      level function_de78939d840cc483();
      level.var_96dd96e5b7d318ef thread function_880388dedb839e26();
      level utility::flag_clear("rh_block_exibit");
      level function_ea6f65d35ae7272c();
      break;
    }

    waitframe();
  }
}

function function_de78939d840cc483() {
  if(isDefined(level.var_bf32046fb0aedcb8)) {
    deactivateworldevent("we_vfx_statue_glow_s");
    deactivateworldevent("we_vfx_statue_glow_f");
    deactivateworldevent("we_vfx_statue_glow_t");
    deactivateworldevent("we_vfx_statue_glow_l");

    foreach(Exhibit in level.var_bf32046fb0aedcb8) {
      Exhibit utility::function_7c10ea82c1e305b8("vfx", "red");
    }
  }
}

function function_ea6f65d35ae7272c() {
  if(utility::flag("rh_f_go")) {
    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "f") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
        }
      }
    }
  } else {
    activateworldevent("we_vfx_statue_glow_f");

    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "f") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "off");
        }
      }
    }
  }

  if(utility::flag("rh_to_t")) {
    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "t") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
        }
      }
    }
  } else {
    activateworldevent("we_vfx_statue_glow_t");

    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "t") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "off");
        }
      }
    }
  }

  if(utility::flag("rh_as_to")) {
    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "s") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
        }
      }
    }
  } else {
    activateworldevent("we_vfx_statue_glow_s");

    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "s") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "off");
        }
      }
    }
  }

  if(utility::flag("rh_lv_lp")) {
    if(isDefined(level.var_bf32046fb0aedcb8)) {
      foreach(Exhibit in level.var_bf32046fb0aedcb8) {
        if(Exhibit.name == "l") {
          Exhibit utility::function_7c10ea82c1e305b8("vfx", "purple");
        }
      }
    }

    return;
  }

  activateworldevent("we_vfx_statue_glow_l");

  if(isDefined(level.var_bf32046fb0aedcb8)) {
    foreach(Exhibit in level.var_bf32046fb0aedcb8) {
      if(Exhibit.name == "l") {
        Exhibit utility::function_7c10ea82c1e305b8("vfx", "off");
      }
    }
  }
}

function function_289f50c4898d1b2a() {
  level endon(#"game_ended");
  level endon(#"death");
  utility::flag_wait("ruby_boss_triggered");

  foreach(Exhibit in level.var_bf32046fb0aedcb8) {
    Exhibit utility::function_7c10ea82c1e305b8("vfx", "off");
  }

  activateworldevent("we_vfx_statue_glow_s");
  activateworldevent("we_vfx_statue_glow_f");
  activateworldevent("we_vfx_statue_glow_t");
  activateworldevent("we_vfx_statue_glow_l");

  if(isDefined(level.var_96dd96e5b7d318ef)) {
    level.var_96dd96e5b7d318ef function_5e4e9cceb4aee54f();
    level notify(#"hash_83d54c1b3ae49531");
  }
}

function function_97d4ca5bdf1a4985(player) {
  playworldsound(self.origin + (0, 0, 15), #"hash_d8047720d352b10f");
  level utility::flag_set("rh_it_don");
  level thread function_ac5ddfc157a0c3fa();
  self.var_d8498848cb63dfdd delete();
  self delete();
}

function function_6f54b3e0c81c720b(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_ac5ddfc157a0c3fa() {
  pos = utility::getStruct("deadbeat_final");
  var_331033bba66c316e = interaction::register_interact(pos.origin + (0, 0, 25), 60, &function_f684f7339938aee9, &function_14c6ecc66e319a72);
  var_331033bba66c316e.pos = pos;
}

function function_f684f7339938aee9(player) {
  if(level utility::flag("rh_it_don")) {
    self delete();
    level.var_8f5b9b39683ccf7a namespace_128f3789a284c822::function_54d74ec10af36679("sat_zm_alien_body_ruby", (0, -35, 0));
    wait 0.5;
    level thread overlord::playconversation(#"hash_ecde13e287044093");
  }
}

function function_14c6ecc66e319a72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_2ad62ff5a4a3948c(params) {
  if(level utility::flag("rh_to_pic")) {
    level.var_e8b776e9698cb857 = 1;
    event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();

    foreach(player in params.var_957e9d25e3f9e03) {
      if(player.var_e8b776e9698cb857) {
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);

        if(player.var_11f0a190160021dd && player.var_4ad88eeba60b1ac && player.var_5388587ed7a9f314 && player.var_7fe31db612cd941a && player.var_27501a6cf23a6c06) {
          level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_8f4de46115e0d713", [player]);
        }
      }
    }
  }
}

function function_e95539fecc6fc3bc() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x3c>", &function_e4bccd750016735d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x46>", "<dev string:x46>", &function_eabe43d4e5a75a41);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a>", "<dev string:x5a>", &function_44f599737e353f32);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x69>", &function_e41ef24cbba212f8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x78>", "<dev string:x78>", &function_67f84a28401ff60);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x83>", "<dev string:x83>", &function_93474b108f79333);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e>", "<dev string:x8e>", &function_12d905af3b5b0a6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9b>", "<dev string:x9b>", &function_6bdfb1e9e86322bf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xaa>", "<dev string:xaa>", &function_e1dc40ab50f65ca8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xba>", "<dev string:xba>", &function_5f232392127b9e91);
  devgui::function_77df7fe7dd273e10();
}

function function_e4bccd750016735d() {
  level utility::flag_set("<dev string:xc6>");
  level.var_4a75d6f667fe29b1 = 1;
  level.var_d10ffa3495170564 = 0;
}

function function_eabe43d4e5a75a41() {
  level utility::flag_set("<dev string:xc6>");
  level.var_4a75d6f667fe29b1 = 0;
  level.var_d10ffa3495170564 = 1;
}

function function_44f599737e353f32() {
  level utility::flag_set("<dev string:xd7>");
}

function function_12d905af3b5b0a6f() {
  level utility::flag_set("<dev string:xe7>");
  var_32e0310b7c9ee403 = getEnt("<dev string:xef>", "<dev string:xf5>");
  var_32e0310b7c9ee403 hide();
  var_a6e9ca053ee148a5 = utility::getStruct("<dev string:x100>", "<dev string:xf5>");
  var_b60b80bb319425e4 = utility::getStruct("<dev string:x106>", "<dev string:xf5>");
  var_293051d67ac810bb = utility::getStruct("<dev string:x10c>", "<dev string:xf5>");
  var_f8676d687a1990e = spawnscriptable(%"hash_2a4c494b5f57a57", var_a6e9ca053ee148a5.origin, var_a6e9ca053ee148a5.angles);
  waitframe();
  mover = utility::spawn_model("<dev string:x112>", var_f8676d687a1990e.origin, var_f8676d687a1990e.angles);
  var_f8676d687a1990e scriptablesetparententity(mover);
  level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
  level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_f8676d687a1990e;
  mover thread utility::function_8001268940441423(var_a6e9ca053ee148a5.origin, var_293051d67ac810bb.origin, var_b60b80bb319425e4.origin, 0.6, 1, 1);
  mover rotateTo(var_293051d67ac810bb.angles, 0.55);
  wait 0.75;
  code = "<dev string:x11d>";
  level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
  level.var_89ccb7533940f0aa.count++;
}

function function_93474b108f79333() {
  level utility::flag_set("<dev string:x11f>");
  var_333c2d0b7d039dda = getEnt("<dev string:x128>", "<dev string:xf5>");
  var_333c2d0b7d039dda hide();
  var_b95783c013165695 = utility::getStruct("<dev string:x12e>", "<dev string:xf5>");
  var_a05a46badfe2ea74 = utility::getStruct("<dev string:x134>", "<dev string:xf5>");
  var_9381532426610bab = utility::getStruct("<dev string:x13a>", "<dev string:xf5>");
  var_64ada7c2e7ee5b4a = spawnscriptable(%"hash_4957c386c8f7ff77", var_b95783c013165695.origin, var_b95783c013165695.angles);
  waitframe();
  mover = utility::spawn_model("<dev string:x112>", var_64ada7c2e7ee5b4a.origin, var_64ada7c2e7ee5b4a.angles);
  var_64ada7c2e7ee5b4a scriptablesetparententity(mover);
  waitframe();
  level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
  level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_64ada7c2e7ee5b4a;
  mover thread utility::function_8001268940441423(var_b95783c013165695.origin, var_9381532426610bab.origin, var_a05a46badfe2ea74.origin, 0.6, 1, 1);
  mover rotateTo(var_9381532426610bab.angles, 0.55);
  wait 0.75;
  code = "<dev string:x140>";
  level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
  level.var_89ccb7533940f0aa.count++;
}

function function_67f84a28401ff60() {
  level utility::flag_set("<dev string:x142>");
  var_3303180b7cc4f4c0 = getEnt("<dev string:x14b>", "<dev string:xf5>");
  var_3303180b7cc4f4c0 hide();
  var_448f3c4aca6d837a = utility::getStruct("<dev string:x151>", "<dev string:xf5>");
  var_c9fe560f1197588b = utility::getStruct("<dev string:x157>", "<dev string:xf5>");
  var_e05ee3f9404aa8e6 = utility::getStruct("<dev string:x15d>", "<dev string:xf5>");
  var_ac2907d9c9215c6d = spawnscriptable(%"hash_2de62758bd5e6853", var_448f3c4aca6d837a.origin, var_448f3c4aca6d837a.angles);
  waitframe();
  mover = utility::spawn_model("<dev string:x112>", var_ac2907d9c9215c6d.origin, var_ac2907d9c9215c6d.angles);
  var_ac2907d9c9215c6d scriptablesetparententity(mover);
  waitframe();
  level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
  level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_ac2907d9c9215c6d;
  mover thread utility::function_8001268940441423(var_448f3c4aca6d837a.origin, var_e05ee3f9404aa8e6.origin, var_c9fe560f1197588b.origin, 0.6, 1, 1);
  mover rotateTo(var_e05ee3f9404aa8e6.angles, 0.55);
  wait 0.75;
  code = "<dev string:x163>";
  level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
  level.var_89ccb7533940f0aa.count++;
}

function function_6bdfb1e9e86322bf() {
  level utility::flag_set("<dev string:x165>");
  var_3322310b7ce77d9c = getEnt("<dev string:x16d>", "<dev string:xf5>");
  var_3322310b7ce77d9c hide();
  level utility::flag_set("<dev string:x165>");
  var_7db80bd0af60eb99 = utility::getStruct("<dev string:x173>", "<dev string:xf5>");
  var_b32b98bad6006ab8 = utility::getStruct("<dev string:x179>", "<dev string:xf5>");
  var_298add0dbd41c8c7 = utility::getStruct("<dev string:x17f>", "<dev string:xf5>");
  var_c0bc564b572c3cae = spawnscriptable(%"hash_3a65bd50463f9c7", var_7db80bd0af60eb99.origin, var_7db80bd0af60eb99.angles);
  waitframe();
  mover = utility::spawn_model("<dev string:x112>", var_c0bc564b572c3cae.origin, var_c0bc564b572c3cae.angles);
  var_c0bc564b572c3cae scriptablesetparententity(mover);
  level.var_b6fb1789eda91bc9[level.var_b6fb1789eda91bc9.size] = mover;
  level.var_680bbc76d58fbc18[level.var_680bbc76d58fbc18.size] = var_c0bc564b572c3cae;
  mover thread utility::function_8001268940441423(var_7db80bd0af60eb99.origin, var_298add0dbd41c8c7.origin, var_b32b98bad6006ab8.origin, 0.6, 1, 1);
  mover rotateTo(var_298add0dbd41c8c7.angles, 0.55);
  wait 0.75;
  code = "<dev string:x185>";
  level.var_39e3204ce1ee2dc8[level.var_39e3204ce1ee2dc8.size] = code;
  level.var_89ccb7533940f0aa.count++;
}

function private function_e41ef24cbba212f8() {
  level utility::flag_set("<dev string:x187>");
}

function private function_e1dc40ab50f65ca8() {
  level utility::flag_set("<dev string:x191>");
  level thread namespace_128f3789a284c822::function_b422525417f4cda2();
  level.var_8f5b9b39683ccf7a = namespace_128f3789a284c822::function_d902352298809623("<dev string:x19b>");
  level thread function_ac5ddfc157a0c3fa();
  wait 4;
  level.var_8f5b9b39683ccf7a namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
}

function function_5f232392127b9e91() {
  function_5e4e9cceb4aee54f();
}

function function_a0acf366c827d693(params) {
  level utility::flag_set("ruby_mq_all_5_melody_pillars_on");
  level utility::flag_set("wwq_step_1_complete");
}