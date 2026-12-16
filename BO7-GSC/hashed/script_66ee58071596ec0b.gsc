/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66ee58071596ec0b.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_script_traps_cs.gsc;
#using scripts\mp\zm\traps\trap_core.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;

#namespace titan_trap;

function private autoexec __init__system__() {
  system::register(#"hash_3d9a67cd4c36f13e", #"hash_9aef2bc1f7bb632a", &pre_main, &post_main);
}

function pre_main() {
  zm_sat_scarab_script_traps_cs::main();
}

function post_main() {
  utility::add_fx("titan_fist_smash_impact", "vfx_sat_scarab_fist_impact_dust");
  level thread function_4de884834caa7a4c();
}

function private function_4de884834caa7a4c() {
  level utility::flag_wait("scriptables_ready");
  namespace_10a2622e5cab3909::function_63a557f0f22161af("stone_titan_trap", &function_3654e7873d4bc5e, &function_49d7d6a406401b73);
  level utility::flag_wait("stone_titan_trap_trap_init_finished");

  init_debug();

  visibility_mode::function_ceeb7b4ab2524022("c_sat_zmb_scarab_trap");
  visibility_mode::function_ceeb7b4ab2524022("c_sat_zmb_scarab_trap_2");
  level.var_59b1ed9225af06d = [];
  var_7176d49c383f24ed = utility::getStructArray("stone_titan_trap");

  foreach(var_6469c1e4d3ac4060 in var_7176d49c383f24ed) {
    str_id = var_6469c1e4d3ac4060.script_label ?? "";
    var_6469c1e4d3ac4060.scene_node = utility::getStruct("titan_trap_scene" + str_id);
    var_6469c1e4d3ac4060.scene_node thread scene::init(undefined, "shot_010");
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 = var_6469c1e4d3ac4060.scene_node scene::get_entity("Prop 1");
    var_6469c1e4d3ac4060 thread function_5844c66f8e9687f6();
    var_6469c1e4d3ac4060.scene_node thread function_a897d2beaaead87d();
    var_6469c1e4d3ac4060.var_f46935668ec5a40 = throttle::throttle_initialize("titan_trap_damage_throttle" + str_id, 2);
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("head_vfx", "ready");
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("ambient_breathing_audio", "active");
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72.var_6469c1e4d3ac4060 = var_6469c1e4d3ac4060;

    if(var_6469c1e4d3ac4060.var_243a1acc47edb76[0]) {
      var_27d1e1a53111a46e = utility::getStructArray(var_6469c1e4d3ac4060.var_243a1acc47edb76[0].target);
      var_d928d2f7d2ab477b = getEntArray(var_6469c1e4d3ac4060.var_243a1acc47edb76[0].target, #targetname);

      foreach(impact_point in var_27d1e1a53111a46e) {
        if(isstruct(impact_point)) {
          if(!isDefined(var_6469c1e4d3ac4060.var_243a1acc47edb76[0].var_27d1e1a53111a46e)) {
            var_6469c1e4d3ac4060.var_243a1acc47edb76[0].var_27d1e1a53111a46e = [];
          }

          var_6469c1e4d3ac4060.var_243a1acc47edb76[0].var_27d1e1a53111a46e[impact_point.script_noteworthy] = impact_point;

          if(!isDefined(var_6469c1e4d3ac4060.var_a59ed3bfa687be42)) {
            var_6469c1e4d3ac4060.var_a59ed3bfa687be42 = [];
          }

          var_6469c1e4d3ac4060.var_a59ed3bfa687be42[var_6469c1e4d3ac4060.var_a59ed3bfa687be42.size] = impact_point;
        }
      }

      foreach(trigger in var_d928d2f7d2ab477b) {
        if(!isDefined(var_6469c1e4d3ac4060.var_d928d2f7d2ab477b)) {
          var_6469c1e4d3ac4060.var_d928d2f7d2ab477b = [];
        }

        var_6469c1e4d3ac4060.var_d928d2f7d2ab477b[trigger.script_noteworthy] = trigger;
      }
    }

    function_8c3a1ab09853a618(var_6469c1e4d3ac4060);
    var_ad654e3ceb91260b = getEnt("titan_hazard" + var_6469c1e4d3ac4060.script_label, #targetname);

    if(var_ad654e3ceb91260b) {
      var_6469c1e4d3ac4060.var_ad654e3ceb91260b = var_ad654e3ceb91260b;
      var_ad654e3ceb91260b thread function_502b56fa66867b58(var_6469c1e4d3ac4060);
    }

    var_3ff85ca9f0fdd157 = getnoentvolumearray("check_zombie_in_radius" + str_id, #script_noteworthy)[0];

    if(isDefined(var_3ff85ca9f0fdd157)) {
      var_6469c1e4d3ac4060.var_3ff85ca9f0fdd157 = var_3ff85ca9f0fdd157;
    }

    level thread function_d8feaae9d69b6016(var_6469c1e4d3ac4060);
  }

  level.var_c9baedcff921facc = var_7176d49c383f24ed;
  level callback::add("on_trap_ready", &function_ee3ca67e30cde32c);
}

function private function_8c3a1ab09853a618(var_6469c1e4d3ac4060) {
  var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2 = [];
  var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2["left"] = [];
  var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2["right"] = [];
  var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0 = [];
  var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0["left"] = [];
  var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0["right"] = [];
  function_ab0cf9357a45bf07(var_6469c1e4d3ac4060);
}

function private function_ab0cf9357a45bf07(var_6469c1e4d3ac4060) {
  var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2["left"] = [];
  var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2["right"] = [];
  var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0["left"] = [];
  var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0["right"] = [];
  function_d90793039bfb4d92(var_6469c1e4d3ac4060, "left", var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2["left"], 250);
  function_d90793039bfb4d92(var_6469c1e4d3ac4060, "right", var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2["right"], 250);
  function_d90793039bfb4d92(var_6469c1e4d3ac4060, "left", var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0["left"], 200);
  function_d90793039bfb4d92(var_6469c1e4d3ac4060, "right", var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0["right"], 200);
}

function private function_9b5a24b16f199179() {
  level endon(#"game_ended");

  while(utility::ent_flag("stone_titan_active")) {
    function_ab0cf9357a45bf07(self);
    waitframe();
  }
}

function function_a897d2beaaead87d() {
  var_8b17ee2294ae2a72 = scene::get_entity("Prop 1");

  if(!isDefined(var_8b17ee2294ae2a72)) {
    return;
  }

  if(!var_8b17ee2294ae2a72.var_e2fa2c257d8ab983) {
    var_8b17ee2294ae2a72.var_e2fa2c257d8ab983 = 1;
  }

  var_5cada2e9ac1fb66b = var_8b17ee2294ae2a72.model == "c_sat_zmb_scarab_trap" ? "a" : "b";
  var_8b17ee2294ae2a72 function_62f89113e6316c26(var_5cada2e9ac1fb66b);
}

function function_62f89113e6316c26(var_5cada2e9ac1fb66b) {
  var_a16811a742ca0143 = ["j_head", "j_SpineUpper", "j_elbow_le", "j_elbow_ri", "j_shoulder_le", "j_shoulder_ri"];
  clips = getEntArray("titan_clip_" + var_5cada2e9ac1fb66b, #targetname);
  self.clips = clips;

  foreach(clip in clips) {
    level.var_59b1ed9225af06d[level.var_59b1ed9225af06d.size] = clip;
    function_5f3cc3c607b1d8df(clip, clip.script_noteworthy);
  }
}

function function_5f3cc3c607b1d8df(clip, part_name) {
  tag_origin = self gettagorigin(part_name);
  tag_angles = self gettagangles(part_name);
  var_31ce0e5f4372e7b8 = coordtransformtranspose(clip.origin, tag_origin, tag_angles);
  var_53f9b12fa8ce1fd2 = combineanglesinverted(tag_angles, clip.angles);
  clip utility::ent_flag_set("no_grapple");
  clip function_dc61b81ec6b63cc4(1);

  if(part_name == "j_elbow_le" || part_name == "j_elbow_ri" || part_name == "j_shoulder_le" || part_name == "j_shoulder_ri") {
    clip.var_5c23259cfc0c81c6 = part_name;
    clip.moverdoesnotkill = 1;
    clip.unresolved_collision_notify_min = 1;
    clip.unresolved_collision_func = &function_3a77d822c915a0d0;
  }

  clip linkTo(self, part_name, var_31ce0e5f4372e7b8, var_53f9b12fa8ce1fd2);
}

function function_3a77d822c915a0d0(hitent, penetration) {
  hitent endon(#"death_or_disconnect");

  if(!isPlayer(hitent) || !isalive(hitent)) {
    return;
  }

  var_46b767ace215f1f9 = undefined;
  var_ae53b95e9027ad7c = utility::flatten_vector(penetration);

  if(lengthsquared(var_ae53b95e9027ad7c) > 0.001) {
    var_46b767ace215f1f9 = vectorNormalize(var_ae53b95e9027ad7c);
  }

  if(!isDefined(var_46b767ace215f1f9)) {
    v_right = utility::flatten_vector(anglestoright(self.angles));
    v_right = vectorNormalize(v_right);

    if(!isDefined(v_right)) {
      return;
    }

    var_c2914619b3afef50 = utility::flatten_vector(hitent.origin - self.origin);
    side = vectordot(var_c2914619b3afef50, v_right);
    var_46b767ace215f1f9 = side < 0 ? v_right * -1 : v_right;
  }

  if(!isDefined(var_46b767ace215f1f9)) {
    return;
  }

  loc = getclosestpointonnavmesh(hitent.origin + var_46b767ace215f1f9 * 20 + (0, 0, 8));
  hitent setOrigin(loc);
  var_8b17ee2294ae2a72 = self getlinkedparent();
  var_6469c1e4d3ac4060 = var_8b17ee2294ae2a72.var_6469c1e4d3ac4060;
  var_dc7c67a808e9fbe8 = function_6c9827f027982b63(self.var_5c23259cfc0c81c6);
  loc = function_e3f9b112e68231cd(hitent.origin, var_8b17ee2294ae2a72.var_6469c1e4d3ac4060.var_bd2b6fba4aaeab0[var_dc7c67a808e9fbe8]);

  if(!isDefined(loc)) {
    return;
  }

  hitent setOrigin(loc);
  hitent thread function_180f8c87b8d0821b();
}

function private function_6c9827f027982b63(part_name) {
  if(part_name == "j_elbow_le" || part_name == "j_shoulder_le" || part_name == "left") {
    return "left";
  }

  if(part_name == "j_elbow_ri" || part_name == "j_shoulder_ri" || part_name == "right") {
    return "right";
  }
}

function private function_e3f9b112e68231cd(player_origin, var_c8d762babaeb6ece) {
  if(!isDefined(var_c8d762babaeb6ece) || var_c8d762babaeb6ece.size <= 0) {
    return;
  }

  var_3562ca516ee40579 = var_c8d762babaeb6ece[0];
  var_f8703a0a2b0bbafc = distancesquared(player_origin, var_3562ca516ee40579);

  foreach(point in var_c8d762babaeb6ece) {
    dist_sqr = distancesquared(player_origin, point);

    if(dist_sqr < var_f8703a0a2b0bbafc) {
      var_3562ca516ee40579 = point;
      var_f8703a0a2b0bbafc = dist_sqr;
    }
  }

  return var_3562ca516ee40579;
}

function private function_de649edec2562a9e(var_6469c1e4d3ac4060, var_dc7c67a808e9fbe8) {
  if(!isDefined(var_6469c1e4d3ac4060) || !isDefined(var_dc7c67a808e9fbe8) || !isDefined(var_6469c1e4d3ac4060.var_243a1acc47edb76) || !isDefined(var_6469c1e4d3ac4060.var_243a1acc47edb76[0])) {
    return;
  }

  impact_point = var_6469c1e4d3ac4060.var_243a1acc47edb76[0].var_27d1e1a53111a46e[var_dc7c67a808e9fbe8];

  if(!isstruct(impact_point)) {
    return;
  }

  return impact_point.origin;
}

function private function_d90793039bfb4d92(var_6469c1e4d3ac4060, var_dc7c67a808e9fbe8, var_c8d762babaeb6ece, var_c947eee549d60073) {
  var_1b09367d2088bed7 = function_de649edec2562a9e(var_6469c1e4d3ac4060, var_dc7c67a808e9fbe8);

  if(!isDefined(var_1b09367d2088bed7) || !isDefined(var_6469c1e4d3ac4060) || !isDefined(var_6469c1e4d3ac4060.var_8b17ee2294ae2a72)) {
    return;
  }

  if(var_dc7c67a808e9fbe8 == "left") {
    var_38a9e5f1058aa485 = "j_elbow_le";
  } else if(var_dc7c67a808e9fbe8 == "right") {
    var_38a9e5f1058aa485 = "j_elbow_ri";
  } else {
    return;
  }

  var_e23963afe1c3bc81 = var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 gettagorigin(var_38a9e5f1058aa485);
  var_dbc41ebf2610eb76 = utility::flatten_vector(var_e23963afe1c3bc81 - var_1b09367d2088bed7);
  var_dbc41ebf2610eb76 = vectorNormalize(var_dbc41ebf2610eb76);

  if(!isDefined(var_dbc41ebf2610eb76)) {
    return;
  }

  v_forward = utility::flatten_vector(var_1b09367d2088bed7 - var_e23963afe1c3bc81);
  v_forward = vectorNormalize(v_forward);

  if(v_forward == (0, 0, 0)) {
    return;
  }

  var_399b4f313aa40e72 = utility::flatten_vector(anglestoright(vectortoangles(v_forward)));
  var_399b4f313aa40e72 = vectorNormalize(var_399b4f313aa40e72);

  if(var_399b4f313aa40e72 == (0, 0, 0)) {
    return;
  }

  var_f3973ed7eb303996 = [70, 140, 210, 280];
  var_e12a37126ac797a8 = [-1, 1];

  foreach(distance in var_f3973ed7eb303996) {
    var_7582f57dc9ca8634 = var_1b09367d2088bed7 + var_dbc41ebf2610eb76 * distance;

    foreach(var_301365e47ce6bea4 in var_e12a37126ac797a8) {
      target = var_7582f57dc9ca8634 + var_399b4f313aa40e72 * var_c947eee549d60073 * var_301365e47ce6bea4 + (0, 0, 8);
      var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(target);

      if(isDefined(var_4d7d4fdebb3384d2) && ispointonnavmesh(var_4d7d4fdebb3384d2)) {
        var_c8d762babaeb6ece[var_c8d762babaeb6ece.size] = var_4d7d4fdebb3384d2;
      }
    }
  }
}

function private function_acdb44aa1bc5d992() {
  self notify(#"hash_34b2d3083b277cbb");
  self endon(#"hash_34b2d3083b277cbb");
  level endon(#"game_ended");

  while(true) {
    foreach(part_name in ["<dev string:x24>", "<dev string:x29>"]) {
      var_1b09367d2088bed7 = function_de649edec2562a9e(self, part_name);

      if(part_name == "<dev string:x24>") {
        var_e23963afe1c3bc81 = self.var_8b17ee2294ae2a72 gettagorigin("<dev string:x2f>");
        line_color = (0, 0, 1);
      } else {
        var_e23963afe1c3bc81 = self.var_8b17ee2294ae2a72 gettagorigin("<dev string:x3a>");
        line_color = (1, 1, 0);
      }

      if(isDefined(var_1b09367d2088bed7) && isDefined(var_e23963afe1c3bc81)) {
        line(var_1b09367d2088bed7, var_e23963afe1c3bc81, line_color, 1, 0, 1);
      }

      foreach(origin in self.var_2f09d8aa2025c4a2[part_name]) {
        color = (0, 0, 1);
        sphere(origin, 20, color, 0, 0);
      }

      foreach(origin in self.var_bd2b6fba4aaeab0[part_name]) {
        color = (1, 0, 0);
        sphere(origin, 20, color, 0, 0);
      }
    }

    waitframe();
  }
}

function function_180f8c87b8d0821b() {
  self endon(#"death_or_disconnect");

  if(self.var_62a124d283a0929c) {
    return;
  }

  self.var_62a124d283a0929c = 1;
  var_467c345fcf636212 = 0;

  while(level.var_fe20019159b6eba0 && var_467c345fcf636212 < 2) {
    var_467c345fcf636212++;

    if(!isDefined(self) || !isalive(self)) {
      return;
    }

    wait 1;

    foreach(var_5a285b6cfaff7b87 in level.var_59b1ed9225af06d) {
      if(self istouching(var_5a285b6cfaff7b87)) {
        var_7176d49c383f24ed = utility::getStructArray("stone_titan_trap");
        var_8cb293bbcf96b67 = [];

        foreach(var_6469c1e4d3ac4060 in var_7176d49c383f24ed) {
          var_8cb293bbcf96b67 = arraycombineunique(var_8cb293bbcf96b67, var_6469c1e4d3ac4060.var_8cb293bbcf96b67);
        }

        var_faab0b746d34753e = sortbydistance(var_8cb293bbcf96b67, self.origin)[0];

        if(isDefined(var_faab0b746d34753e)) {
          utility::fadetoblackforplayer(self, 1, 0.5);
          teleport_pos = getclosestpointonnavmesh(var_faab0b746d34753e.origin + anglesToForward(var_faab0b746d34753e.angles) * 50);
          self setOrigin(teleport_pos);
          utility::fadetoblackforplayer(self, 0, 0.5);
        }
      }
    }
  }

  self.var_62a124d283a0929c = undefined;
}

function function_822a5f648dece918(tag) {
  if(!isDefined(tag)) {
    tag = undefined;
  }

  self notify(#"hash_72e1309c240281b5");
  self endon(#"hash_72e1309c240281b5");
  level endon(#"game_ended");

  while(true) {
    if(isDefined(tag)) {
      origin = self gettagorigin(tag);
      color = (1, 0, 0);
    } else {
      origin = self.origin;
      color = (0, 1, 0);
    }

    sphere(origin, 30, color, 0, 1);

    waitframe();
  }
}

function function_bf79e1fbf337734e() {
  var_a16811a742ca0143 = ["head", "clavicle_le", "clavicle_ri", "elbow_le", "elbow_ri", "hip_le", "hip_ri", "mainroot", "shoulder_le", "shoulder_ri", "spine4", "wrist_le", "wrist_ri"];
  utility::ent_flag_set("no_grapple");
}

function private function_ee3ca67e30cde32c(params) {
  if(params.trap.var_8b17ee2294ae2a72) {
    params.trap.var_8b17ee2294ae2a72 thread utility::playsoundontag(#"hash_bede03aa95a0070d", "j_neck");
  }
}

function private function_119136a31fa79d5d(str_id) {
  var_d130375e6f97372b = getEnt("titan_linkto_right" + str_id, #script_noteworthy);
  var_26533d14a37bbed6 = getEnt("titan_linkto_left" + str_id, #script_noteworthy);
  var_d130375e6f97372b.origin = self gettagorigin("tag_rune_fx_ri");
  var_d130375e6f97372b.angles = self gettagangles("tag_rune_fx_ri");
  var_26533d14a37bbed6.origin = self gettagorigin("tag_rune_fx_le");
  var_26533d14a37bbed6.angles = self gettagangles("tag_rune_fx_le");
  var_d130375e6f97372b linkTo(self, "tag_rune_fx_ri", (0, 0, 0), (180, 180, 0));
  var_26533d14a37bbed6 linkTo(self, "tag_rune_fx_le", (0, 0, 0), (0, 180, -90));
}

function private function_53f31b7d4c0865a(str_id) {
  if(str_id == "_a" && (!level utility::flag("sst_brch_check1") || !level utility::flag("sst_brch_check2"))) {
    return true;
  }

  if(str_id == "_b" && (!level utility::flag("sst_brch_check3") || !level utility::flag("sst_brch_check4"))) {
    return true;
  }

  return false;
}

function private function_d8feaae9d69b6016(var_6469c1e4d3ac4060) {
  str_id = var_6469c1e4d3ac4060.script_label;

  if(str_id == "_a") {
    level utility::flag_wait("sst_brch_check1");
    level utility::flag_wait("sst_brch_check2");
  } else if(str_id == "_b") {
    level utility::flag_wait("sst_brch_check3");
    level utility::flag_wait("sst_brch_check4");
  } else {
    return;
  }

  var_6469c1e4d3ac4060.script_cost = 1500;

  foreach(var_2b90838a040513bb in var_6469c1e4d3ac4060.var_8cb293bbcf96b67) {
    var_2b90838a040513bb.script_cost = 1500;
  }

  if(isDefined(var_6469c1e4d3ac4060.var_ad654e3ceb91260b)) {
    var_6469c1e4d3ac4060.var_ad654e3ceb91260b delete();
    var_6469c1e4d3ac4060.var_ad654e3ceb91260b = undefined;
  }
}

function private function_502b56fa66867b58(var_6469c1e4d3ac4060) {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", ent);

    if(!function_53f31b7d4c0865a(var_6469c1e4d3ac4060.script_label)) {
      self delete();
      return;
    }

    if(var_6469c1e4d3ac4060.var_8cb293bbcf96b67[0].interact.state != "buyable") {
      wait 1;
      var_6469c1e4d3ac4060 utility::function_adae3a467e19ce3("stone_titan_active");
      continue;
    }

    if(isalive(ent) && (isai(ent) || isPlayer(ent))) {
      b_reset = 1;

      if(!isDefined(n_start_time)) {
        n_start_time = gettime();
      }

      while(true) {
        if(!isDefined(ent) || !ent istouching(self)) {
          break;
        }

        wait 1;

        if(var_6469c1e4d3ac4060.var_8cb293bbcf96b67[0].interact.state != "buyable") {
          n_start_time = undefined;
          break;
        }

        if(n_start_time + utility::function_4b74c15943231980(20) < gettime()) {
          level thread function_902e7a9d7f866dc3(var_6469c1e4d3ac4060);
          var_6469c1e4d3ac4060 waittill(#"hash_b133c7b2063b58dd");
          wait 120;
          n_start_time = undefined;
          break;
        }
      }

      if(n_start_time) {
        foreach(ai in getaiarrayinradius(self.origin, 1000)) {
          if(ai istouching(self)) {
            b_reset = 0;
            break;
          }
        }

        if(b_reset) {
          foreach(player in level.players) {
            if(player istouching(self)) {
              b_reset = 0;
              break;
            }
          }
        }

        if(b_reset) {
          n_start_time = undefined;
        }
      }
    }
  }
}

function private function_902e7a9d7f866dc3(var_6469c1e4d3ac4060) {
  level endon(#"game_ended");
  s_switch = var_6469c1e4d3ac4060.var_8cb293bbcf96b67[0];
  s_switch.interact.state = "activate";
  s_switch.interact.var_3604ebf28ebcdb39 = 0;
  s_switch namespace_10a2622e5cab3909::function_ef7f83b5c18ca699("base", s_switch.interact.state);
  var_6469c1e4d3ac4060.var_c68f3955b651029d = 1;
  var_6469c1e4d3ac4060.var_243a1acc47edb76[0] function_3654e7873d4bc5e(undefined, 0);
  s_switch.interact utility::waittill_any_timeout(var_6469c1e4d3ac4060.script_duration, "run_out_of_duration");
  var_6469c1e4d3ac4060.var_243a1acc47edb76[0] function_49d7d6a406401b73(undefined, 0);
  var_6469c1e4d3ac4060 utility::ent_flag_wait("finish_ending_animation");
  var_6469c1e4d3ac4060.var_c68f3955b651029d = undefined;
  wait 3;
  s_switch.interact.state = "buyable";
  s_switch namespace_10a2622e5cab3909::function_ef7f83b5c18ca699("base", s_switch.interact.state);
  s_switch.interact.var_3604ebf28ebcdb39 = 1;
  var_6469c1e4d3ac4060 notify(#"hash_b133c7b2063b58dd");
}

function private function_49d7d6a406401b73(activator, var_7d83f520111c08a5 = 1) {
  var_6469c1e4d3ac4060 = self.var_32f1e7774266024b;
  var_6469c1e4d3ac4060 utility::ent_flag_clear("stone_titan_active");
  level.var_fe20019159b6eba0 = undefined;
  var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(var_6469c1e4d3ac4060.script_timeout, &utility::function_7c10ea82c1e305b8, "head_vfx", "ready");
  var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(var_6469c1e4d3ac4060.script_timeout, &utility::function_7c10ea82c1e305b8, "ambient_breathing_audio", "active");

  if(var_7d83f520111c08a5) {
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("ambient_throat_singing", "off");

    if(isDefined(var_6469c1e4d3ac4060.var_1d33ad0241879a2c)) {
      foreach(var_2abc55202deef98c in var_6469c1e4d3ac4060.var_1d33ad0241879a2c) {
        var_2abc55202deef98c function_bf5f1501ffe99c02();
      }

      var_6469c1e4d3ac4060.var_1d33ad0241879a2c = undefined;
    }
  }
}

function private function_3654e7873d4bc5e(activator, var_7d83f520111c08a5 = 1) {
  var_6469c1e4d3ac4060 = self.var_32f1e7774266024b;
  var_6469c1e4d3ac4060.attack_entity = self.attack_entity;
  var_6469c1e4d3ac4060.attack_entity.var_e7c57daaf2fdcd74 = var_6469c1e4d3ac4060.script_label;
  var_6469c1e4d3ac4060 utility::ent_flag_clear("finish_ending_animation");

  if(!function_53f31b7d4c0865a(var_6469c1e4d3ac4060.script_label)) {
    var_6469c1e4d3ac4060.script_cost = 1500;

    foreach(var_2b90838a040513bb in var_6469c1e4d3ac4060.var_8cb293bbcf96b67) {
      var_2b90838a040513bb.script_cost = 1500;
    }
  }

  if(var_6469c1e4d3ac4060 utility::ent_flag("stone_titan_active")) {
    return;
  }

  function_ab0cf9357a45bf07(var_6469c1e4d3ac4060);
  var_6469c1e4d3ac4060 utility::ent_flag_set("stone_titan_active");
  level.var_fe20019159b6eba0 = 1;
  var_6469c1e4d3ac4060 thread function_9b5a24b16f199179();

  foreach(player in level.players) {
    player thread function_180f8c87b8d0821b();
  }

  level thread function_2efd7306b09ec060(var_6469c1e4d3ac4060);
  thread function_9cd63058c374fb9a(activator, var_6469c1e4d3ac4060, var_6469c1e4d3ac4060.attack_entity);
  wait 1;

  if(var_7d83f520111c08a5) {
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::function_7c10ea82c1e305b8("ambient_throat_singing", "on");
    var_1fb8e5f567fc21f4 = [];

    foreach(var_da382d45800e3be in var_6469c1e4d3ac4060.var_a59ed3bfa687be42) {
      var_2abc55202deef98c = var_da382d45800e3be;
      var_2abc55202deef98c.var_ff879b2ba2ca991c = var_6469c1e4d3ac4060;
      var_2abc55202deef98c function_8b6dbebde4057b63(var_da382d45800e3be.script_noteworthy + var_6469c1e4d3ac4060.script_label);

      if(!isDefined(var_2abc55202deef98c.var_34498c5f5c5cd5ec)) {
        var_2abc55202deef98c.var_34498c5f5c5cd5ec = var_da382d45800e3be.script_noteworthy + var_6469c1e4d3ac4060.script_label;
      }

      var_1fb8e5f567fc21f4[var_1fb8e5f567fc21f4.size] = var_2abc55202deef98c;
    }

    if(var_1fb8e5f567fc21f4.size == 2) {
      var_1fb8e5f567fc21f4[0].var_fb9c03c454996603 = var_1fb8e5f567fc21f4[1].origin;
      var_1fb8e5f567fc21f4[1].var_fb9c03c454996603 = var_1fb8e5f567fc21f4[0].origin;
    }

    var_6469c1e4d3ac4060.var_1d33ad0241879a2c = var_1fb8e5f567fc21f4;
  }

  if(isPlayer(activator)) {
    level thread function_35715644b96f73b2(activator);
  }
}

function function_2efd7306b09ec060(var_6469c1e4d3ac4060) {
  level endon(#"game_ended");
  var_6469c1e4d3ac4060 notify(#"hash_2a99d011225ca49");
  var_6469c1e4d3ac4060.scene_node scene::stop();
  var_6469c1e4d3ac4060.scene_node thread scene::play(var_6469c1e4d3ac4060.var_8b17ee2294ae2a72, "shot_010");

  if(!var_6469c1e4d3ac4060.var_c68f3955b651029d) {
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(0.2, &utility::function_32b24db3127bff40, "head_vfx", "active");
    var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(0.2, &utility::function_32b24db3127bff40, "helmet_emissive", "on");
  }

  var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(0.2, &utility::function_32b24db3127bff40, "shackle_symbol", "pulse_start");
  var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(0.2, &utility::function_32b24db3127bff40, "ambient_breathing_audio", "off");
  var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 thread function_3253378224523fa2();
  var_e7abc8c8b3220948 = var_6469c1e4d3ac4060.scene_node scene::function_b3c7b792a7a154fa("shot_010");
  wait var_e7abc8c8b3220948;

  while(true) {
    var_6469c1e4d3ac4060.scene_node scene::play(var_6469c1e4d3ac4060.var_8b17ee2294ae2a72, "shot_020");

    if(!var_6469c1e4d3ac4060 utility::ent_flag("stone_titan_active")) {
      var_6469c1e4d3ac4060.scene_node scene::play(var_6469c1e4d3ac4060.var_8b17ee2294ae2a72, "shot_030");
      var_6469c1e4d3ac4060 utility::ent_flag_set("finish_ending_animation");
      var_6469c1e4d3ac4060 notify(#"hash_dbca6ae73373278a");

      if(!var_6469c1e4d3ac4060.var_c68f3955b651029d) {
        var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::function_32b24db3127bff40("head_vfx", "cooldown");
        var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(0.2, &utility::function_32b24db3127bff40, "helmet_emissive", "off");
      }

      var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::delaythread(0.2, &utility::function_32b24db3127bff40, "shackle_symbol", "off");
      var_6469c1e4d3ac4060.var_8b17ee2294ae2a72 utility::function_32b24db3127bff40("ambient_breathing_audio", "active");
      var_6469c1e4d3ac4060 thread function_5844c66f8e9687f6();
      break;
    }

    waitframe();
  }
}

function function_5844c66f8e9687f6() {
  level endon(#"game_ended");
  self endon(#"hash_2a99d011225ca49");

  while(true) {
    self.scene_node scene::play(self.var_8b17ee2294ae2a72, "shot_040");
    waitframe();
  }
}

function function_3253378224523fa2() {
  if(!self.clips) {
    return;
  }

  foreach(clip in self.clips) {
    if(clip.script_noteworthy == "j_elbow_le" || clip.script_noteworthy == "j_elbow_ri" || clip.script_noteworthy == "j_shoulder_le" || clip.script_noteworthy == "j_shoulder_ri") {
      clip notsolid();
      clip utility::delaycall(1.5, &solid);
    }
  }
}

function function_9cd63058c374fb9a(activator, var_6469c1e4d3ac4060, attack_entity) {
  level endon(#"game_ended");
  var_6469c1e4d3ac4060 endon(#"hash_dbca6ae73373278a");

  while(true) {
    level waittill("pre_titan_hit" + var_6469c1e4d3ac4060.script_label, var_dc7c67a808e9fbe8);

    if(!isDefined(var_dc7c67a808e9fbe8)) {
      continue;
    }

    var_8af79722d8499df7 = self.var_27d1e1a53111a46e[var_dc7c67a808e9fbe8];

    if(!isDefined(self.var_afc062c2b3addb78)) {
      self.var_afc062c2b3addb78 = [];
    }

    if(!isDefined(self.var_afc062c2b3addb78[var_dc7c67a808e9fbe8])) {
      self.var_afc062c2b3addb78[var_dc7c67a808e9fbe8] = spawnscriptable("sat_zm_stone_titan_trap", var_8af79722d8499df7.origin);
    }

    var_f946e1465b181103 = var_6469c1e4d3ac4060 function_5c754b7596915b7a(var_dc7c67a808e9fbe8);
    var_84308cbc0eb646f2 = var_6469c1e4d3ac4060 function_da782b98784fc25(var_dc7c67a808e9fbe8);
    var_2aeed9b8d97949e6 = var_6469c1e4d3ac4060 function_71234631a7e99bf9(var_dc7c67a808e9fbe8);
    level waittill("titan_hit" + var_6469c1e4d3ac4060.script_label, var_dc7c67a808e9fbe8);
    self.var_afc062c2b3addb78[var_dc7c67a808e9fbe8] utility::function_32b24db3127bff40("fx", "on_smash");
    thread function_b1d33f581a9a6bef(activator, var_6469c1e4d3ac4060, var_8af79722d8499df7, self.attack_entity, var_dc7c67a808e9fbe8, var_f946e1465b181103, var_84308cbc0eb646f2, var_2aeed9b8d97949e6);
    earthquakeadvanced(0.8, 0.15, 0.02, 1.1, var_8af79722d8499df7.origin, 150, 300, 1500);
    playrumbleonposition("artillery_rumble_heavy", var_8af79722d8499df7.origin);
  }
}

function function_2c424c0f92d99f09(var_dc7c67a808e9fbe8) {
  foreach(player in level.players) {
    if(var_dc7c67a808e9fbe8 == "left") {
      origin = self.var_32f1e7774266024b.var_8b17ee2294ae2a72 gettagorigin("j_elbow_le");
      self.var_32f1e7774266024b.var_8b17ee2294ae2a72 thread function_4a6a2af9254b5f4(origin, player, var_dc7c67a808e9fbe8);
      continue;
    }

    origin = self.var_32f1e7774266024b.var_8b17ee2294ae2a72 gettagorigin("j_elbow_ri");
    self.var_32f1e7774266024b.var_8b17ee2294ae2a72 thread function_4a6a2af9254b5f4(origin, player, var_dc7c67a808e9fbe8);
  }
}

function function_4a6a2af9254b5f4(origin, player, var_dc7c67a808e9fbe8) {
  player endon(#"death_or_disconnect");

  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  dist = distancesquared(player.origin, origin);

  if(dist > 2250000) {
    return;
  }

  var_6469c1e4d3ac4060 = self.var_32f1e7774266024b;
  loc = function_e3f9b112e68231cd(player.origin, self.var_32f1e7774266024b.var_2f09d8aa2025c4a2[var_dc7c67a808e9fbe8]);

  if(!isDefined(loc)) {
    return;
  }

  player setOrigin(loc);
  player function_180f8c87b8d0821b();
}

function function_5c754b7596915b7a(var_dc7c67a808e9fbe8) {
  var_a1349df14765399b = self.var_d928d2f7d2ab477b[var_dc7c67a808e9fbe8];
  var_92c084d589447cb8 = getaiarrayinradius(var_a1349df14765399b.origin, 800);
  var_f946e1465b181103 = [];

  foreach(zombie in var_92c084d589447cb8) {
    if(zombie istouching(var_a1349df14765399b)) {
      var_f946e1465b181103[var_f946e1465b181103.size] = zombie;
    }
  }

  return var_f946e1465b181103;
}

function function_da782b98784fc25(var_dc7c67a808e9fbe8) {
  var_a1349df14765399b = self.var_d928d2f7d2ab477b[var_dc7c67a808e9fbe8];
  near_players = getplayersinradius(var_a1349df14765399b.origin, 1500);
  var_84308cbc0eb646f2 = [];

  foreach(player in near_players) {
    if(player istouching(var_a1349df14765399b)) {
      var_84308cbc0eb646f2[var_84308cbc0eb646f2.size] = player;
    }
  }

  return var_84308cbc0eb646f2;
}

function function_71234631a7e99bf9(var_dc7c67a808e9fbe8) {
  var_a1349df14765399b = self.var_d928d2f7d2ab477b[var_dc7c67a808e9fbe8];
  var_6e86a2971a7bd257 = getentarrayinradius(undefined, undefined, var_a1349df14765399b.origin, 1500);
  var_2aeed9b8d97949e6 = [];

  foreach(ent in var_6e86a2971a7bd257) {
    if(ent.rcxdtype && ent istouching(var_a1349df14765399b)) {
      if(!isDefined(var_2aeed9b8d97949e6)) {
        var_2aeed9b8d97949e6 = [];
      }

      var_2aeed9b8d97949e6[var_2aeed9b8d97949e6.size] = ent;
    }
  }

  return var_2aeed9b8d97949e6;
}

function private function_b1d33f581a9a6bef(activator, var_6469c1e4d3ac4060, impact_point, attack_entity, var_dc7c67a808e9fbe8, var_f946e1465b181103, var_84308cbc0eb646f2, var_2aeed9b8d97949e6) {
  self endon(#"hash_dbca6ae73373278a");

  if(getdvarint(@ "hash_8947d65f71a14ec7", 0)) {
    circle(impact_point.origin, 260, undefined, (1, 0, 0));
  }

  var_a2de5269e463ad7f = var_dc7c67a808e9fbe8 + var_6469c1e4d3ac4060.script_label;

  foreach(ai in var_f946e1465b181103) {
    if(ai istouching(var_6469c1e4d3ac4060.var_d928d2f7d2ab477b[var_dc7c67a808e9fbe8])) {
      ai thread function_532b77474516b0ea(activator, impact_point, attack_entity, var_6469c1e4d3ac4060.var_c68f3955b651029d, var_a2de5269e463ad7f);
    }

    throttle::throttle_wait_in_queue(var_6469c1e4d3ac4060.var_f46935668ec5a40, var_6469c1e4d3ac4060);
  }

  foreach(player in var_84308cbc0eb646f2) {
    player thread function_532b77474516b0ea(activator, impact_point, attack_entity, var_6469c1e4d3ac4060.var_c68f3955b651029d, var_a2de5269e463ad7f);
    loc = function_e3f9b112e68231cd(player.origin, var_6469c1e4d3ac4060.var_2f09d8aa2025c4a2[var_dc7c67a808e9fbe8]);

    if(isDefined(loc)) {
      player setOrigin(loc);
      player thread function_180f8c87b8d0821b();
    }
  }

  foreach(extra in var_2aeed9b8d97949e6) {
    if(extra.rcxdtype && extra istouching(var_6469c1e4d3ac4060.var_d928d2f7d2ab477b[var_dc7c67a808e9fbe8])) {
      extra thread function_f906ee6cb6e6be30();
    }
  }

  waitframe();
  var_6469c1e4d3ac4060 thread function_f35b977778b9de1d(impact_point.origin, var_dc7c67a808e9fbe8);
}

function private function_f906ee6cb6e6be30() {
  if(self.var_749b7e341dfdf7a9 || !utility::issharedfuncdefined(#"killstreak_rcxd", #"explode")) {
    return;
  }

  if(self.owner) {
    self.owner notify(#"killstreak_cancel");
  }

  childthread utility::callsharedfunc(#"killstreak_rcxd", #"explode");
}

function function_532b77474516b0ea(activator, impact_point, attack_entity, var_c68f3955b651029d, var_f2908b522bd86e97) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isalive(self)) {
    return;
  }

  if(isPlayer(self)) {
    utility::function_32b24db3127bff40("saw_blade_trap_hit", "on");
    n_damage = self.maxhealth * 0.2;

    if(var_c68f3955b651029d) {
      n_damage *= 1.15;
    }

    self dodamage(int(n_damage), self.origin, attack_entity, attack_entity, undefined);
    self shellshock(%"hash_666c1a9dcfb71c98", 2);
    thread effect_slow::slow("stone_titan_smash", 0.75, 2, attack_entity);
    return;
  }

  if(isai(self)) {
    if(function_3c330761fc151f42()) {
      return;
    }

    self.var_9387a792d7b6e180 = var_f2908b522bd86e97;
    var_b429b98b1e9d21 = isstartstr(self.subclass, "zombie_base");

    if(var_b429b98b1e9d21) {
      if(var_c68f3955b651029d && utility::issharedfuncdefined(#"zombie", #"hash_6c2d9080e508d382")) {
        utility::callsharedfunc(#"zombie", #"hash_6c2d9080e508d382");
      }

      self.nocorpse = 1;
      self.no_powerups = 1;
      self.var_a13bed1ac47e1b2c = 1;
      self.var_66504c8a8a5ed6dd = 1;
      self.var_afddff341d1f2fc7 = 1;
      namespace_b76ff2659823e89d::annihilate(1);
      self kill(undefined, attack_entity, attack_entity);
      return;
    }

    if(self.aicategory == "normal") {
      if(var_c68f3955b651029d && utility::issharedfuncdefined(#"zombie", #"hash_6c2d9080e508d382")) {
        utility::callsharedfunc(#"zombie", #"hash_6c2d9080e508d382");
      }

      self.nocorpse = 1;
      self.no_powerups = 1;
      self.var_a13bed1ac47e1b2c = 1;
      self.var_66504c8a8a5ed6dd = 1;
      self.var_afddff341d1f2fc7 = 1;
      namespace_b76ff2659823e89d::annihilate(1);
      self kill(undefined, attack_entity, attack_entity);
      return;
    }

    if(issubstr(self.subclass, "hvt") || self.aicategory == "hvt") {
      damage_ratio = 0.08;
    } else if(self.aicategory == "special") {
      damage_ratio = 0.33;
    } else if(self.aicategory == "elite") {
      damage_ratio = 0.12;
    }

    if(damage_ratio) {
      self dodamage(self.maxhealth * damage_ratio, self.origin, undefined, attack_entity, undefined);
    }
  }
}

function private function_f35b977778b9de1d(var_175e0109a63f0a9b, var_dc7c67a808e9fbe8) {
  if(getdvarint(@ "hash_8947d65f71a14ec7", 0)) {
    circle(var_175e0109a63f0a9b, 360, undefined, undefined, undefined, 9);
  }

  a_ai = getaiarrayinradius(var_175e0109a63f0a9b, 360);
  a_ai = utility::get_array_of_closest(var_175e0109a63f0a9b, a_ai);

  foreach(ai in a_ai) {
    if(!isalive(ai) || ai utility::ent_flag("has_been_knocked_by_titan")) {
      continue;
    }

    ai utility::ent_flag_set("has_been_knocked_by_titan");

    if(ai.aicategory == "normal") {
      var_43e82044249fbc82 = function_d132f28896625ccc(ai, var_175e0109a63f0a9b);
      ai thread zombie_knockdown::function_6fc167d4a3590991(var_43e82044249fbc82, 150, 10);

      if(!ai.var_26c0e7ecbfd56e77) {
        ai dodamage(int(ai.maxhealth * 0.25), ai.origin, undefined, self.attack_entity, undefined);
      }
    } else {
      loc = function_e3f9b112e68231cd(ai.origin, self.var_2f09d8aa2025c4a2[var_dc7c67a808e9fbe8]);

      if(isDefined(loc)) {
        ai setOrigin(loc);
        var_43e82044249fbc82 = function_d132f28896625ccc(ai, var_175e0109a63f0a9b);
        ai thread zombie_knockdown::function_6fc167d4a3590991(var_43e82044249fbc82, 150, 10);
      } else {
        var_43e82044249fbc82 = function_d132f28896625ccc(ai, var_175e0109a63f0a9b);
        var_da8fa03ac359fb4e = ai thread zombie_knockdown::function_6fc167d4a3590991(var_43e82044249fbc82, 150, 10);

        if(!var_da8fa03ac359fb4e) {
          v_dir = vectorNormalize(ai.origin - var_175e0109a63f0a9b);
          var_bcd8bb6e69015479 = 360 - distance2d(ai.origin, var_175e0109a63f0a9b);
          ai forceteleport(ai.origin + v_dir * (var_bcd8bb6e69015479 + 10), ai.angles);
        }
      }
    }

    ai utility::delaythread(3, &utility::ent_flag_clear, "has_been_knocked_by_titan");
  }
}

function private function_d132f28896625ccc(ai, var_175e0109a63f0a9b) {
  var_dea31404d72e5bad = (var_175e0109a63f0a9b[0], var_175e0109a63f0a9b[1], ai.origin[2]);
  var_b777a21fa7a249c0 = vectornormalize2(ai.origin - var_dea31404d72e5bad);

  if(var_b777a21fa7a249c0 != (0, 0, 0)) {
    return var_dea31404d72e5bad;
  }

  var_552ce7097f1f660f = vectornormalize2(anglesToForward(ai.angles));

  if(var_552ce7097f1f660f == (0, 0, 0)) {
    var_552ce7097f1f660f = (1, 0, 0);
  }

  return var_dea31404d72e5bad - var_552ce7097f1f660f * 1;
}

function private function_dfdaed5d5e399e79(activator, var_a78e2282652c57c5, var_5d237f82da64f410, attack_entity) {
  self endon(#"hash_dbca6ae73373278a");

  while(true) {
    if(getdvarint(@ "hash_8947d65f71a14ec7", 0)) {
      circle(var_a78e2282652c57c5.origin, 260, undefined, (1, 0, 0));
    }

    a_ai = getaiarrayinradius(var_a78e2282652c57c5.origin, 260);
    a_ai = utility::get_array_of_closest(var_a78e2282652c57c5.origin, a_ai);

    foreach(ai in a_ai) {
      if(ai.var_b3c5d5e6bd860996 != var_a78e2282652c57c5 && ai istouching(var_5d237f82da64f410)) {
        ai.var_b3c5d5e6bd860996 = var_a78e2282652c57c5;
        ai thread function_aea74c857101b1c8(activator, var_a78e2282652c57c5, attack_entity, self.var_c68f3955b651029d, var_5d237f82da64f410.targetname);
      }
    }

    foreach(player in level.players) {
      if(player.var_b3c5d5e6bd860996 != var_a78e2282652c57c5 && player istouching(var_5d237f82da64f410)) {
        player.var_b3c5d5e6bd860996 = var_a78e2282652c57c5;
        player thread function_aea74c857101b1c8(activator, var_a78e2282652c57c5, attack_entity, self.var_c68f3955b651029d);
      }
    }

    waitframe();
  }
}

function function_aea74c857101b1c8(activator, var_a78e2282652c57c5, attack_entity, var_c68f3955b651029d, var_f2908b522bd86e97) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isalive(self)) {
    return;
  }

  if(!self.var_b3c5d5e6bd860996) {
    return;
  }

  if(isPlayer(self)) {
    utility::function_32b24db3127bff40("saw_blade_trap_hit", "on");
    n_damage = self.maxhealth * 0.2;

    if(var_c68f3955b651029d) {
      n_damage *= 1.15;
    }

    self dodamage(int(n_damage), self.origin, undefined, attack_entity, undefined);
    var_799e410adc0b11e3 = (self.origin[0], self.origin[1], 0) - (var_a78e2282652c57c5.origin[0], var_a78e2282652c57c5.origin[1], 0);
    self knockback(var_799e410adc0b11e3, 300);
    self shellshock(%"hash_666c1a9dcfb71c98", 2);
    thread effect_slow::slow("stone_titan_smash", 0.75, 2, attack_entity);
  } else if(isai(self)) {
    if(function_3c330761fc151f42()) {
      return;
    }

    self.var_9387a792d7b6e180 = var_f2908b522bd86e97;
    var_b429b98b1e9d21 = isstartstr(self.subclass, "zombie_base");

    if(var_b429b98b1e9d21) {
      function_2d86b75c5dc72867();
      self kill(undefined, undefined, attack_entity);
    } else if(self.aicategory == "normal") {
      self kill(undefined, undefined, attack_entity);
    } else {
      if(issubstr(self.subclass, "hvt") || self.aicategory == "hvt") {
        damage_ratio = 0.08;
      } else if(self.aicategory == "special") {
        damage_ratio = 0.33;
      } else if(self.aicategory == "elite") {
        damage_ratio = 0.12;
      }

      if(damage_ratio) {
        self dodamage(self.maxhealth * damage_ratio, self.origin, undefined, attack_entity, undefined);
      }
    }
  }

  wait 2;

  if(self.var_b3c5d5e6bd860996 == var_a78e2282652c57c5) {
    self.var_b3c5d5e6bd860996 = undefined;
  }
}

function private function_3c330761fc151f42() {
  if(self.magic_bullet_shield || self.damageshield || val::get("damageshield") || !val::get("death") || !val::get("damage")) {
    return true;
  }

  return false;
}

function function_2d86b75c5dc72867() {
  level endon(#"game_ended");
  self endon(#"death");

  if(randomint(100) > 50) {
    namespace_b76ff2659823e89d::annihilate();
    return;
  }

  self.ragdollhitloc = "head";
  self.do_immediate_ragdoll = 1;

  if(namespace_61dff66555a7651d::function_4c732b58646bcdb8()) {
    namespace_61dff66555a7651d::function_317b7e2ce1f441ed(1, 15);
  }
}

function add_attractor() {
  attractor = zombie_attractor_manager::add_attractor(self, 1, 900, 1, undefined, &function_cc6605aa869c9c71);
  zombie_attractor_manager::function_1497469a46932be2(attractor, self.origin, self.angles, 30, 5);
  zombie_attractor_manager::function_4c34b0f066a9d9fe(attractor, 360);
}

function remove_attractor() {
  zombie_attractor_manager::remove_attractor(self);
}

function function_8b6dbebde4057b63(var_34498c5f5c5cd5ec) {
  attractor = zombie_attractor_manager::add_attractor(self, 2, 1800, 0, undefined, &function_5aafe1f9e26869cc);

  if(!isDefined(attractor.var_34498c5f5c5cd5ec)) {
    attractor.var_34498c5f5c5cd5ec = var_34498c5f5c5cd5ec;
  }

  zombie_attractor_manager::function_1497469a46932be2(attractor, self.origin, self.angles, 30, 20);
}

function function_bf5f1501ffe99c02() {
  zombie_attractor_manager::remove_attractor(self);
}

function function_cc6605aa869c9c71(attractor, zombie) {
  if(zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special" || issubstr(zombie.subclass, "hvt")) {
    return false;
  }

  if(isDefined(zombie.var_26c0e7ecbfd56e77)) {
    return false;
  }

  var_6469c1e4d3ac4060 = attractor.source.var_ff879b2ba2ca991c;

  if(isDefined(var_6469c1e4d3ac4060) && isDefined(var_6469c1e4d3ac4060.var_3ff85ca9f0fdd157) && !zombie istouching(var_6469c1e4d3ac4060.var_3ff85ca9f0fdd157)) {
    return false;
  }

  return true;
}

function private function_5aafe1f9e26869cc(attractor, zombie) {
  if(zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special" || issubstr(zombie.subclass, "hvt")) {
    return 0;
  }

  var_6469c1e4d3ac4060 = attractor.source.var_ff879b2ba2ca991c;

  if(isDefined(var_6469c1e4d3ac4060) && isDefined(var_6469c1e4d3ac4060.var_3ff85ca9f0fdd157) && !zombie istouching(var_6469c1e4d3ac4060.var_3ff85ca9f0fdd157)) {
    return 0;
  }

  if(isDefined(zombie.var_26c0e7ecbfd56e77)) {
    var_e02b6a52be7e96ca = 0;

    foreach(var_f76d2fa4aedcbb3b in var_6469c1e4d3ac4060.var_1d33ad0241879a2c) {
      if(level utility::callsharedfunc(#"quest", #"hash_4c11e178cb3a3c7f", var_f76d2fa4aedcbb3b.var_34498c5f5c5cd5ec, zombie.var_26c0e7ecbfd56e77)) {
        var_e02b6a52be7e96ca = 1;
        break;
      }
    }

    if(var_e02b6a52be7e96ca) {
      return level utility::callsharedfunc(#"quest", #"hash_4c11e178cb3a3c7f", attractor.var_34498c5f5c5cd5ec, zombie.var_26c0e7ecbfd56e77);
    }
  }

  return 1;
}

function private function_7438374394674c17(v_origin, var_6469c1e4d3ac4060) {
  if(!isDefined(level.var_c9baedcff921facc)) {
    return true;
  }

  var_41bc5a05f0137682 = distance(v_origin, var_6469c1e4d3ac4060.var_8b17ee2294ae2a72.origin);

  foreach(var_b8665949129c193 in level.var_c9baedcff921facc) {
    if(var_b8665949129c193 == var_6469c1e4d3ac4060) {
      continue;
    }

    if(!var_b8665949129c193 utility::ent_flag("stone_titan_active")) {
      continue;
    }

    if(distance(v_origin, var_b8665949129c193.var_8b17ee2294ae2a72.origin) < var_41bc5a05f0137682) {
      return false;
    }
  }

  return true;
}

function private function_9d4cadcf189cfc6c() {
  level endon(#"game_ended");
  self endon(#"death");

  while(getdvarint(@ "hash_8947d65f71a14ec7", 0)) {
    sphere(self.origin, 100, (1, 0, 0), 0, 1);

    waitframe();
  }
}

function private function_35715644b96f73b2(player) {
  self notify(#"hash_e9ba902d71c3d94");
  self endon(#"hash_e9ba902d71c3d94");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  if(player utility::ent_flag("titan_trap_activated_first_time_vo")) {
    return;
  }

  player utility::ent_flag_set("titan_trap_activated_first_time_vo");
}

function init_debug() {
  level.var_f5034eb09b895ca0 = 0;
  level.var_2fac0da144cc977b = 0;
  devgui::function_9082edeb5db93280("<dev string:x45>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61>", "<dev string:x77>", &function_5d2e38211b1c6403);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e>", "<dev string:xa2>", &function_fb6a90fad47373a3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb7>", "<dev string:xca>", &function_926fcdd21d7acd2e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd8>", "<dev string:xeb>", &function_926fccd21d7acafb);
  devgui::function_cd4e263c1f3018ae("<dev string:xf9>", "<dev string:x10f>", &function_b42937f4a2d91fb0);
  devgui::function_cd4e263c1f3018ae("<dev string:x125>", "<dev string:x13c>", &function_b42937f4a2d91fb0);
  devgui::function_cd4e263c1f3018ae("<dev string:x153>", "<dev string:x169>", &function_b42937f4a2d91fb0);
  devgui::function_cd4e263c1f3018ae("<dev string:x17f>", "<dev string:x196>", &function_b42937f4a2d91fb0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1ad>", "<dev string:x1c3>", &function_b42937f4a2d91fb0);
  devgui::function_cd4e263c1f3018ae("<dev string:x1d9>", "<dev string:x1f0>", &function_b42937f4a2d91fb0);
  devgui::function_cd4e263c1f3018ae("<dev string:x207>", "<dev string:x21f>", &function_f0ca84de7ba4e0fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x237>", "<dev string:x250>", &function_f0ca84de7ba4e0fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x269>", "<dev string:x281>", &function_f0ca84de7ba4e0fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x299>", "<dev string:x2b2>", &function_f0ca84de7ba4e0fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x2cb>", "<dev string:x2e3>", &function_f0ca84de7ba4e0fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x2fb>", "<dev string:x314>", &function_f0ca84de7ba4e0fd);
  devgui::function_77df7fe7dd273e10();
}

function function_f0ca84de7ba4e0fd(params) {
  var_d130375e6f97372b = getEnt("<dev string:x32d>", #script_noteworthy);
  parent = var_d130375e6f97372b getlinkedparent();
  var_d130375e6f97372b unlink();

  if(!isDefined(level.var_5333df9d8a637a19)) {
    level.var_5333df9d8a637a19 = (0, 0, 0);
  }

  switch (params[0]) {
    case #"hash_311058bc01bdab67":
      level.var_5333df9d8a637a19 += (1, 0, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0) + level.var_5333df9d8a637a19, (180, 180, 0));
      break;
    case #"hash_f95bc0f6bcc29fa0":
      level.var_5333df9d8a637a19 += (-1, 0, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0) + level.var_5333df9d8a637a19, (180, 180, 0));
      break;
    case #"hash_311057bc01bda9d4":
      level.var_5333df9d8a637a19 += (0, 1, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0) + level.var_5333df9d8a637a19, (180, 180, 0));
      break;
    case #"hash_f95bc1f6bcc2a133":
      level.var_5333df9d8a637a19 += (0, -1, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0) + level.var_5333df9d8a637a19, (180, 180, 0));
      break;
    case #"hash_31105abc01bdae8d":
      level.var_5333df9d8a637a19 += (0, 0, 1);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0) + level.var_5333df9d8a637a19, (180, 180, 0));
      break;
    case #"hash_f95bc2f6bcc2a2c6":
      level.var_5333df9d8a637a19 += (0, 0, -1);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0) + level.var_5333df9d8a637a19, (180, 180, 0));
      break;
    default:
      break;
  }
}

function function_b42937f4a2d91fb0(params) {
  var_d130375e6f97372b = getEnt("<dev string:x32d>", #script_noteworthy);
  parent = var_d130375e6f97372b getlinkedparent();
  var_d130375e6f97372b unlink();

  if(!isDefined(level.var_3e9fd252c3ee88ec)) {
    level.var_3e9fd252c3ee88ec = (0, 0, 0);
  }

  switch (params[0]) {
    case #"hash_311058bc01bdab67":
      level.var_3e9fd252c3ee88ec += (1, 0, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0), (180, 180, 0) + level.var_3e9fd252c3ee88ec);
      break;
    case #"hash_f95bc0f6bcc29fa0":
      level.var_3e9fd252c3ee88ec += (-1, 0, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0), (180, 180, 0) + level.var_3e9fd252c3ee88ec);
      break;
    case #"hash_311057bc01bda9d4":
      level.var_3e9fd252c3ee88ec += (0, 1, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0), (180, 180, 0) + level.var_3e9fd252c3ee88ec);
      break;
    case #"hash_f95bc1f6bcc2a133":
      level.var_3e9fd252c3ee88ec += (0, -1, 0);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0), (180, 180, 0) + level.var_3e9fd252c3ee88ec);
      break;
    case #"hash_31105abc01bdae8d":
      level.var_3e9fd252c3ee88ec += (0, 0, 1);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0), (180, 180, 0) + level.var_3e9fd252c3ee88ec);
      break;
    case #"hash_f95bc2f6bcc2a2c6":
      level.var_3e9fd252c3ee88ec += (0, 0, -1);
      var_d130375e6f97372b linkTo(parent, "<dev string:x343>", (0, 0, 0), (180, 180, 0) + level.var_3e9fd252c3ee88ec);
      break;
    default:
      break;
  }
}

function private function_5d2e38211b1c6403() {
  level endon(#"game_ended");
  var_fdfff5a9d07bea0b = utility::getStructArray("<dev string:x35f>");
  var_fdfff6a9d07bec3e = utility::getStructArray("<dev string:x378>");

  foreach(loc_a in var_fdfff5a9d07bea0b) {
    loc_a thread drawsphere((0, 1, 1));
  }

  foreach(loc_b in var_fdfff6a9d07bec3e) {
    loc_b thread drawsphere((0, 1, 1));
  }
}

function function_fb6a90fad47373a3() {
  var_fdfff5a9d07bea0b = utility::getStructArray("<dev string:x35f>");
  var_fdfff6a9d07bec3e = utility::getStructArray("<dev string:x378>");

  foreach(loc_a in var_fdfff5a9d07bea0b) {
    loc_a.var_d426c358965b3f22 = loc_a;
    loc_a.var_d426c358965b3f22 add_attractor();
  }

  foreach(loc_b in var_fdfff6a9d07bec3e) {
    loc_b.var_d426c358965b3f22 = loc_b;
    loc_b.var_d426c358965b3f22 add_attractor();
  }
}

function private function_926fcdd21d7acd2e() {
  level utility::flag_set("<dev string:x391>");
  level utility::flag_set("<dev string:x3a1>");
}

function private function_926fccd21d7acafb() {
  level utility::flag_set("<dev string:x3b1>");
  level utility::flag_set("<dev string:x3c1>");
}

function drawsphere(color) {
  self notify(#"hash_5319197b8414266f");
  self endon(#"hash_5319197b8414266f");
  level endon(#"game_ended");
  self endon(#"hash_c71cda35fbb1a41e");
  self endon(#"hash_6f9a1617bc016272");
  var_8ffb5fae1c3df313 = color ?? (0, 1, 0);

  while(true) {
    sphere(self.origin, 5, var_8ffb5fae1c3df313, 0);
    waitframe();
  }
}

# /