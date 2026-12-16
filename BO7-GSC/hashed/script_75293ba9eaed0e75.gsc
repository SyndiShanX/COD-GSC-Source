/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75293ba9eaed0e75.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;

#namespace HARPER;

function function_90295521c4ed961b(var_2412645f35acaf72 = 0, var_9641700bdec6d936 = 0, var_2a51c9940c2a79c4 = 0) {
  level._effect["harper_impact"] = loadfxasset("vfx_sat_wc_vgo_crr_boss_dmg_impact_01");
  level._effect["harper_slam"] = loadfxasset("vfx_sat_wc_vgo_boss_hand_aoe_ring_01");
  var_a493e8d41475eab5 = utility::getStruct("scene_harper_boss", "targetname");
  var_a493e8d41475eab5 thread function_339920011e5ad369(var_9641700bdec6d936, var_2a51c9940c2a79c4);
  var_a493e8d41475eab5 function_778465ebc6028c3e(var_2412645f35acaf72);
}

function private function_778465ebc6028c3e(var_b2b00cec8b23fbd8) {
  level endon(#"game_ended");
  level utility::registersharedfunc("hellstorm_missile", #"directionoverride", &function_6b8c078a7b861b4, 1);
  level.HARPER = scene::get_entity("harper_boss");
  scene::function_26e9262444e640fb(level, "slam_right", "Types_Prop", 1);
  scene::function_26e9262444e640fb(level, "slam_left", "Types_Prop", 1);

  if(var_b2b00cec8b23fbd8) {
    thread function_7ec3d3be60a69589();
    level thread function_87743f84cd4c28e1();
    level utility::flag_set("flag_allow_harper_damage");
    level.HARPER thread function_f67145df31ac3be6();
  }
}

function private function_339920011e5ad369(var_c84bb7f4a169204c, var_2a51c9940c2a79c4) {
  level endon(#"game_ended");
  var_d1e229c5b9da26b8["enter"] = "enter_normal";
  var_d1e229c5b9da26b8["intro"] = "intro_roar";
  var_d1e229c5b9da26b8["idle"] = "idle_normal";
  var_d1e229c5b9da26b8["yell"] = "attack_yell";
  var_d1e229c5b9da26b8["cradle"] = "attack_cradle";
  var_d1e229c5b9da26b8["slam_left"] = "palm_slam_left";
  var_d1e229c5b9da26b8["slam_right"] = "palm_slam_right";
  var_d1e229c5b9da26b8["death"] = "death";
  var_e219993b705aa7d2 = spawnStruct();
  var_e219993b705aa7d2.s_scene = self;
  var_e219993b705aa7d2.var_77b1209bc9aad79e = utility::queue_create();
  var_e219993b705aa7d2.var_e78fce7f7cb410e3 = utility::getStruct("struct_boss_palm_strike_left", "targetname");
  var_e219993b705aa7d2.var_4792c6795a02f8ec = utility::getStruct("struct_boss_palm_strike_right", "targetname");

  if(!var_2a51c9940c2a79c4) {
    var_9249fbc19dfbfa94 = ["idle", "slam_left", "idle", "slam_right", "idle", "cradle"];
  } else {
    var_9249fbc19dfbfa94 = function_958fbae7245d445c(["slam_left", "slam_right", "yell"], "death");
  }

  var_e219993b705aa7d2.var_77b1209bc9aad79e = utility::queue_create(10);
  utility::queue_enqueue(var_e219993b705aa7d2.var_77b1209bc9aad79e, "enter");

  while(true) {
    if(utility::queue_isempty(var_e219993b705aa7d2.var_77b1209bc9aad79e)) {
      foreach(var_10d0ec8539ca87f8 in var_9249fbc19dfbfa94) {
        utility::queue_enqueue(var_e219993b705aa7d2.var_77b1209bc9aad79e, var_10d0ec8539ca87f8);
      }
    }

    var_10d0ec8539ca87f8 = utility::queue_peek(var_e219993b705aa7d2.var_77b1209bc9aad79e);
    utility::function_6aa5e41ca11dd304(var_e219993b705aa7d2.var_77b1209bc9aad79e);

    switch (var_10d0ec8539ca87f8) {
      case #"hash_84a9418d3814303c":
        level thread function_40821730ae13d0be(undefined, var_e219993b705aa7d2.var_e78fce7f7cb410e3, var_c84bb7f4a169204c);
        break;
      case #"hash_671d42da5e151609":
        level thread function_40821730ae13d0be(undefined, var_e219993b705aa7d2.var_4792c6795a02f8ec, var_c84bb7f4a169204c);
        break;
      default:
        break;
    }

    scene::play(self, var_d1e229c5b9da26b8[var_10d0ec8539ca87f8]);

    if(var_10d0ec8539ca87f8 == "death") {
      return;
    }
  }
}

function private function_958fbae7245d445c(var_715fac389954daf5, var_d1130a118cfdcf56) {
  var_9249fbc19dfbfa94 = [];
  var_715fac389954daf5 = arrayrandomize(var_715fac389954daf5);

  for(i = 0; i < var_715fac389954daf5.size; i++) {
    if(randomint(100) > 25) {
      var_9249fbc19dfbfa94[var_9249fbc19dfbfa94.size] = "idle";
    }

    var_9249fbc19dfbfa94[var_9249fbc19dfbfa94.size] = var_715fac389954daf5[i];
  }

  var_9249fbc19dfbfa94[var_9249fbc19dfbfa94.size] = "idle";
  var_9249fbc19dfbfa94[var_9249fbc19dfbfa94.size] = var_d1130a118cfdcf56;
  return var_9249fbc19dfbfa94;
}

function private function_f67145df31ac3be6() {
  var_69a5cce2be675ef0 = self;
  level.var_501ade91cd412744 = getdvarint(@ "hash_38ecac846c8aebd1", 250);
  var_49ac41bdafeaac67 = 1.01;
  var_b32ad186eb48ace4 = 0.7;
  var_d4bfd468262c22fd = 0.6;
  var_366933b00f28f41a = 0.4;
  var_339e84fb61ca0b06 = getEnt("harper_clip_chest", #targetname);
  var_339e84fb61ca0b06 linkTo(var_69a5cce2be675ef0, "j_spine4", (0, 0, 0), (0, 0, 0));
  var_339e84fb61ca0b06 thread function_62b28be10ddce775(var_b32ad186eb48ace4);
  var_37ec73ef8656fe93 = getEnt("harper_clip_head", #targetname);
  var_37ec73ef8656fe93 linkTo(var_69a5cce2be675ef0, "j_head", (300, 0, 0), (0, 0, 0));
  var_37ec73ef8656fe93 thread function_62b28be10ddce775(var_49ac41bdafeaac67);
  var_6ad6cf853ab66193 = getEnt("harper_clip_bicep_l", #targetname);
  var_6ad6cf853ab66193 linkTo(var_69a5cce2be675ef0, "j_shoulder_le", (500, 0, 0), (0, 0, 0));
  var_6ad6cf853ab66193 thread function_62b28be10ddce775(var_d4bfd468262c22fd);
  var_6ad6ed853ab6a38d = getEnt("harper_clip_bicep_r", #targetname);
  var_6ad6ed853ab6a38d linkTo(var_69a5cce2be675ef0, "j_shoulder_ri", (500, 0, 0), (0, 0, 0));
  var_6ad6ed853ab6a38d thread function_62b28be10ddce775(var_d4bfd468262c22fd);
  var_704b375b8718e414 = getEnt("harper_clip_forearm_l", #targetname);
  var_704b375b8718e414 linkTo(var_69a5cce2be675ef0, "j_elbow_le", (500, 0, 0), (0, 0, 0));
  var_704b375b8718e414 thread function_62b28be10ddce775(var_d4bfd468262c22fd);
  var_704b1d5b8718aae6 = getEnt("harper_clip_forearm_r", #targetname);
  var_704b1d5b8718aae6 linkTo(var_69a5cce2be675ef0, "j_elbow_ri", (500, 0, 0), (0, 0, 0));
  var_704b1d5b8718aae6 thread function_62b28be10ddce775(var_d4bfd468262c22fd);
  var_60025f542d15b443 = getEnt("harper_clip_hand_l", #targetname);
  var_60025f542d15b443 linkTo(var_69a5cce2be675ef0, "j_wrist_le", (300, 0, 0), (0, 0, 0));
  var_60025f542d15b443 thread function_62b28be10ddce775(var_366933b00f28f41a);
  var_60025d542d15afdd = getEnt("harper_clip_hand_r", #targetname);
  var_60025d542d15afdd linkTo(var_69a5cce2be675ef0, "j_wrist_ri", (300, 0, 0), (0, 0, 0));
  var_60025d542d15afdd thread function_62b28be10ddce775(var_366933b00f28f41a);
  var_7a13343fa16f29ee = getEnt("harper_clip_hips", #targetname);

  if(isDefined(var_7a13343fa16f29ee)) {
    var_7a13343fa16f29ee linkTo(var_69a5cce2be675ef0, "j_mainroot", (0, 0, 0), (0, 0, 0));
    var_7a13343fa16f29ee thread function_62b28be10ddce775(var_b32ad186eb48ace4);
  }

  level.var_2f2a3451282d43b0 = utility::spawn_tag_origin(var_69a5cce2be675ef0 gettagorigin("j_head"), (0, 0, 0));
  level.var_2f2a3451282d43b0 linkTo(var_69a5cce2be675ef0, "j_head", (0, 0, 0), (0, 0, 0));
}

function private function_7ec3d3be60a69589() {
  var_331beb3536987737 = 120000;
  level.var_b6c64076577d8641 = {};
  level.var_b6c64076577d8641.health = var_331beb3536987737;
  level.var_b6c64076577d8641.maxhealth = var_331beb3536987737;
  level.var_b6c64076577d8641 namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  level.var_b6c64076577d8641 namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  wait 10;

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("ob_boss_harper", level.var_b6c64076577d8641);
  }
}

function private function_62b28be10ddce775(multiplier = 1) {
  level endon(#"game_ended");
  self setCanDamage(1);

  while(true) {
    self waittill(#"damage", n_damage, e_attacker, direction, point, type, model, tag, part, idflags, objweapon);

    if(isPlayer(e_attacker)) {
      if(level utility::flag("flag_allow_harper_damage")) {
        n_damage *= 8;
        n_damage = multiplier * n_damage;
        n_damage = clamp(n_damage, 100, 1200);
        level notify(#"hash_a951280c14b49de7", n_damage);

        if(isDefined(point)) {
          playFX(level._effect["harper_impact"], point);
        }

        if(multiplier > 1) {
          e_attacker damagefeedback::updatehitmarker(1, 0, 1, 0, undefined, undefined, undefined, undefined, 1);
        } else {
          e_attacker damagefeedback::updatehitmarker(1, 0, 0, 0, undefined, undefined, undefined, undefined, 1);
        }

        e_attacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", 0, self);
        continue;
      }

      e_attacker damagefeedback::updatedamagefeedback("hitimmune", 0, 0);
      n_current_time = gettime();
    }
  }
}

function private function_87743f84cd4c28e1() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_a951280c14b49de7", var_4e00ee8d01ee7fa3);

    if(level utility::flag("flag_stun_harper")) {
      var_591b84b15b2e586b = 1.05;
    } else {
      var_591b84b15b2e586b = 1;
    }

    if(level utility::flag("flag_allow_harper_damage")) {
      var_2b5cab6ff30eee0d = var_4e00ee8d01ee7fa3 * var_591b84b15b2e586b;
      level.var_b6c64076577d8641.health -= var_2b5cab6ff30eee0d;
      level callback::callback("on_boss_progress_updated", level.var_b6c64076577d8641);
    }
  }
}

function function_c01b83b96e2eb6df() {}

function private function_40821730ae13d0be(stop_flag, struct, var_c84bb7f4a169204c) {
  level endon(#"game_ended");
  level utility::waittill_any("slam_right", "slam_left");
  level thread function_8b245ea1d15ed843(struct.origin, var_c84bb7f4a169204c);
}

function private function_8b245ea1d15ed843(var_d5d5f4b63ba0b950, var_c84bb7f4a169204c) {
  level endon(#"game_ended");
  var_3e73dad477933741 = 0;
  earthquake(0.7, 0.3, var_d5d5f4b63ba0b950, 4000);
  level thread function_619612726bb47e08(var_d5d5f4b63ba0b950, 4000, 1800);

  if(!var_c84bb7f4a169204c) {
    return;
  }

  playFX(level._effect["harper_slam"], var_d5d5f4b63ba0b950);

  while(true) {
    var_cb7812dd8e9d88dc = 4000;

    var_cb7812dd8e9d88dc = getdvarfloat(@ "hash_eb0728328b9612a0", 4000);

    var_1eba738e7de95611 = 1800;

    var_1eba738e7de95611 = getdvarfloat(@ "hash_9ae12f01fd46d8a0", 1800);

    var_26270ba2437f5697 = var_3e73dad477933741;
    var_3e73dad477933741 += var_1eba738e7de95611 * level.framedurationseconds;

    if(getdvarint(@ "hash_82adc06924887d53", 0)) {
      cylinder(var_d5d5f4b63ba0b950, var_d5d5f4b63ba0b950 + (0, 0, 10), var_3e73dad477933741, (1, 1, 0), 1, 1);
    }

    var_d4fa9139ecab1c77 = 16;

    var_d4fa9139ecab1c77 = getdvarfloat(@ "hash_bb65ec1ec6eb3ceb", 16);

    foreach(e_player in level.players) {
      if(player::isreallyalive(e_player) && e_player.sessionstate == "playing") {
        if(!e_player function_dd48b56c28acb2e3(var_d4fa9139ecab1c77, var_d5d5f4b63ba0b950, var_26270ba2437f5697, var_3e73dad477933741)) {
          continue;
        }

        if(e_player.isstunned) {
          continue;
        }

        if(e_player isonground()) {
          if(getdvarint(@ "hash_82adc06924887d53", 0)) {
            cylinder(e_player.origin, e_player.origin + (0, 0, 2), var_d4fa9139ecab1c77, (1, 0, 0), 0, 400);
            var_ac26e3818b7168a8 = vectornormalize2(e_player.origin - var_d5d5f4b63ba0b950);
            var_d791d1e26b912fad = (var_d5d5f4b63ba0b950[0], var_d5d5f4b63ba0b950[1], e_player.origin[2]);
            var_4d5d4e179e2ae0ad = var_d791d1e26b912fad + var_ac26e3818b7168a8 * var_26270ba2437f5697;
            var_3055b5bbc6767dbe = var_d791d1e26b912fad + var_ac26e3818b7168a8 * var_3e73dad477933741;
            line(var_4d5d4e179e2ae0ad, var_3055b5bbc6767dbe, (1, 0, 0), 1, 0, 400);
          }

          var_27e3bb332e5e12dc = 2;
          e_player utility::setplayerstunned();

          iprintlnbold("<dev string:x24>");

          e_player dodamage(30, var_d5d5f4b63ba0b950, e_player);
          e_player thread weapon_utility::cleanupconcussionstun(var_27e3bb332e5e12dc);
          e_player thread shellshock_utility_cpmp::_shellshock(%"sat_ob_virgo_harper_slam", #"stun", var_27e3bb332e5e12dc, 1, 1500);
          e_player playRumbleOnEntity("damage_heavy");
        }
      }
    }

    if(var_3e73dad477933741 > var_cb7812dd8e9d88dc) {
      break;
    }

    waitframe();
  }
}

function function_619612726bb47e08(originpoint, max_radius, max_speed) {
  max_radius = getdvarfloat(@ "hash_eb0728328b9612a0", max_radius);

  var_ccf9a72ba0ac0132 = max_speed;

  var_ccf9a72ba0ac0132 = getdvarfloat(@ "hash_9ae12f01fd46d8a0", max_speed);

  foreach(e_player in level.players) {
    if(player::isreallyalive(e_player) && e_player.sessionstate == "playing") {
      var_955a679f57c867b3 = distance(originpoint, e_player.origin);
      var_2b8731859cc7b0dc = vectorNormalize(e_player.origin - originpoint);
      sound_ent = spawn("script_model", originpoint);
      sound_ent setModel("tag_origin");
      e_player playsoundtoplayer("evt_harper_giant_hand_deck_smash_shockwave_wall", e_player, sound_ent);
      var_5c8ceb01cdff2ebb = originpoint + var_2b8731859cc7b0dc * max_radius;
      n_travel_time = max_radius / var_ccf9a72ba0ac0132;
      sound_ent moveTo(var_5c8ceb01cdff2ebb, n_travel_time);
      sound_ent thread function_8304881221dcdec4(n_travel_time + 0.5);
    }
  }
}

function function_8304881221dcdec4(var_cb10fe494efc5642) {
  level endon(#"game_ended");
  self endon(#"death");
  wait var_cb10fe494efc5642;
  self delete();
}

function private function_dd48b56c28acb2e3(var_aab082f582e79636, var_f643e5e392270751, var_71054ba8718cc78b, var_687e4f51197b1bdb) {
  e_ent = self;
  var_b3f50ca949e18afc = distance2d(e_ent.origin, var_f643e5e392270751);
  var_4078e7c6d3244210 = var_b3f50ca949e18afc - var_aab082f582e79636;
  var_4055ddc6d2fde45a = var_b3f50ca949e18afc + var_aab082f582e79636;
  return !(var_687e4f51197b1bdb < var_4078e7c6d3244210 || var_71054ba8718cc78b > var_4055ddc6d2fde45a);
}

function function_23bb3f772b92ac73() {}

function private function_6b8c078a7b861b4() {
  var_21d23ebfa96c9791 = utility::getStruct("struct_boss_palm_strike_right", "targetname");
  var_21d23bbfa96c90f8 = utility::getStruct("carrier_airdrop_2", "targetname");
  return vectorNormalize(var_21d23ebfa96c9791.origin - var_21d23bbfa96c90f8.origin);
}