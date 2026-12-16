/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3256648b54dbcce4.gsc
**********************************************/

#using script_120071a48c5721b9;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using script_61b40095fd0502f0;
#using script_636b34758a0fb434;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_759295c47621f000;
#using script_7b1e082b2533e255;
#using scripts\common\ai\aitypes\aries_boss\aries_boss;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_828503b7950aaa5d;

function player_setup(params) {
  ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm_reduced_mag_fov");
}

function function_d77f848569c2ad76(params) {
  ob_story_mission_utils::function_2383fc8bfc3074d2();
  ob_story_mission_utils::function_288fdad79fa2a11();
  ob_gametype_story_mission::function_bdbb24f577154fa7("sat_wingsuit_ob_sm_reduced_mag_fov");
}

function function_b358eb22ab4a751() {}

function function_97223bf7668b6f43() {
  activity_instance = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(level.players[0].team, level.players[0].sessionsquadid);
  activity_instance thread function_db2cc34407899e7(var_64bb57aa2d6e8b35);
  activity_instance thread function_aef4822eb8341ab1(var_64bb57aa2d6e8b35);
  activity_instance thread function_8b4b3f114e609cc2(var_64bb57aa2d6e8b35);
}

function function_db2cc34407899e7(var_64bb57aa2d6e8b35) {
  level endon(#"aries_boss_phasetwo_complete");
  level utility::flag_wait("flag_mars_hint_growths");

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_aries_nightmare_growth", &"sat_ob/hint_aries_nightmare_growth", 10);
  }
}

function function_aef4822eb8341ab1(var_64bb57aa2d6e8b35) {
  level endon(#"aries_boss_phasethree_complete");
  level utility::flag_wait("flag_mars_hint_boss");
  wait 10;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_aries_nightmare_growth", &"sat_ob/hint_aries_nightmare_growth", 10);
  }
}

function function_8b4b3f114e609cc2(var_64bb57aa2d6e8b35) {
  level endon(#"aries_boss_phasethree_complete");
  level utility::flag_wait("flag_mars_hint_head");
  wait 5;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player utility::callsharedfunc(#"hint", #"add_simple", "hint_aries_nightmare_head", &"sat_ob/hint_aries_nightmare_head", 10);
  }
}

function function_9e79afaa2768d1b() {}

function function_5fe7855a7d331cc2(activity_instance) {
  level.playercount = activity_instance_common::function_be0fb090edaf64f(activity_instance);
}

function function_619b5a0410cf1a0a(var_6592ba412365c635, var_10d0ec8539ca87f8) {
  a_ents = getEntArray(var_6592ba412365c635, #targetname);

  foreach(ent in a_ents) {
    if(isDefined(ent)) {
      switch (var_10d0ec8539ca87f8) {
        case #"hash_7ebb454a971d80d":
          ent hide();
          break;
        case #"hash_ca51c18a00a0a89c":
          ent show();
          break;
        case #"hash_897c0184865c23aa":
          ent delete();
          break;
      }
    }
  }

  return a_ents;
}

function function_1fba812dff471090() {
  iprintln("<dev string:x24>");
}

function function_862a02480e506c14() {
  var_cde502bde9a8dc3e = self getcurrentweapon();

  if(var_cde502bde9a8dc3e.basename != "sat_wpn_prop_grappling_gun") {
    var_a8124a64ed911c19 = self getweaponslistprimaries();

    foreach(var_720e9870872d0a2b in var_a8124a64ed911c19) {
      if(var_720e9870872d0a2b.basename == "sat_wpn_prop_grappling_gun") {
        var_cde502bde9a8dc3e = var_720e9870872d0a2b;
        return var_cde502bde9a8dc3e;
      }
    }

    return;
  }

  return var_cde502bde9a8dc3e;
}

function function_c4ccc89026111873() {}

function function_fc9b9daf8e49ecb4(var_5a2d888ab5e604d8, var_db7a3c6a5dcdec18, var_1a17b2d52eb06333) {
  if(isDefined(var_db7a3c6a5dcdec18)) {
    var_78ff46db6d2c6b5f = getEnt(var_db7a3c6a5dcdec18, #targetname);

    if(isDefined(var_78ff46db6d2c6b5f)) {
      var_78ff46db6d2c6b5f delete();
    }
  }

  var_9ea34d047f459f1d = [];
  var_263285fff9e45a22 = utility::getStructArray(var_5a2d888ab5e604d8);

  if(!isDefined(var_1a17b2d52eb06333)) {
    var_1a17b2d52eb06333 = "attack";
  }

  foreach(struct in var_263285fff9e45a22) {
    dawg = mp_agent::spawnnewagentaitype("sat_dawg_sm", struct.origin, struct.angles, "team_hundred_ninety");
    dawg.var_24954f14e27b448d = 1;
    owner = utility::spawn_tag_origin(dawg.origin, dawg.angles);
    owner.team = dawg.team;
    dawg.var_c940c352da6770aa = owner;
    dawg.mode = var_1a17b2d52eb06333;
    dawg dawg::function_870a7c5b157cdffb(owner);

    if(isDefined(dawg)) {
      var_9ea34d047f459f1d = arraycombineunique(var_9ea34d047f459f1d, [dawg]);
    }
  }

  return var_9ea34d047f459f1d;
}

function function_7cd81705b5b3efb7() {}

function function_e6895f5efd1feb56(player, var_8255c570fc13ae61, z_offset, var_a88efda3ed4a07b, var_ac2c0371b649d62e, flag_endon, timeout, distance_threshold = 1000, var_8d9feb37b0cd4b83 = 0) {
  activity_instance = self;
  player endon(#"death_or_disconnect");

  if(!isDefined(var_8255c570fc13ae61)) {
    iprintln("<dev string:x33>");

    return;
  }

  if(!isDefined(var_ac2c0371b649d62e)) {
    var_ac2c0371b649d62e = player;
  }

  var_ac2c0371b649d62e endon(flag_endon);

  if(isvector(var_8255c570fc13ae61)) {
    activity_instance thread function_ce0f8dcc997e45f2(player, var_8255c570fc13ae61, z_offset, var_ac2c0371b649d62e, flag_endon, timeout, var_8d9feb37b0cd4b83);
  } else {
    activity_instance thread function_ec449855c495dd2e(player, var_8255c570fc13ae61, z_offset, var_ac2c0371b649d62e, flag_endon, timeout);
    var_8255c570fc13ae61 = var_8255c570fc13ae61.origin;
  }

  var_5988382a72613f3c = 0;

  if(distance_threshold >= 0) {
    while(true) {
      if(!var_5988382a72613f3c && distance2dsquared(player.origin, var_8255c570fc13ae61) < squared(distance_threshold)) {
        player notify(#"show_objective_waypoint");
        var_5988382a72613f3c = 1;
      } else if(var_5988382a72613f3c && distance2dsquared(player.origin, var_8255c570fc13ae61) >= squared(distance_threshold)) {
        player notify(#"hide_objective_waypoint");
        var_5988382a72613f3c = 0;
      }

      waitframe();
    }

    return;
  }

  player notify(#"show_objective_waypoint");
}

function function_ce0f8dcc997e45f2(player, obj_origin, z_offset, var_ac2c0371b649d62e, flag_endon, timeout, var_8d9feb37b0cd4b83) {
  if(isDefined(timeout)) {
    player endon(#"disconnect");
  }

  activity_instance = self;
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(obj_origin, z_offset, [player], undefined, var_8d9feb37b0cd4b83);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  objective_state(obj_id, "active");

  while(true) {
    if(!isent(player) || !isent(var_ac2c0371b649d62e)) {
      break;
    }

    msg = utility::waittill_any_ents_return(player, "show_objective_waypoint", var_ac2c0371b649d62e, flag_endon);

    if(!arraycontains(activity_instance.var_b8a81212f5cac515, obj_id)) {
      break;
    }

    if(msg == flag_endon) {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }

    objective_state(obj_id, "current");

    if(isDefined(timeout)) {
      result = utility::function_22939e0bc589604e(timeout, player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    } else {
      result = utility::waittill_any_ents_return_params(player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    }

    objective_state(obj_id, "active");

    if(result["message"] == flag_endon || result["message"] == "timeout") {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }

    wait 0.1;
  }
}

function function_ec449855c495dd2e(player, var_23282659da705907, z_offset, var_ac2c0371b649d62e, flag_endon, timeout) {
  activity_instance = self;
  obj_id = player ob_story_mission_utils::function_804834359f20ef5a(var_23282659da705907, z_offset, [player]);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  objective_state(obj_id, "active");

  while(true) {
    msg = utility::waittill_any_ents_return(player, "show_objective_waypoint", var_ac2c0371b649d62e, flag_endon);

    if(msg == flag_endon) {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }

    objective_state(obj_id, "current");

    if(isDefined(timeout)) {
      result = utility::function_22939e0bc589604e(timeout, player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    } else {
      result = utility::waittill_any_ents_return_params(player, "death", player, "hide_objective_waypoint", var_ac2c0371b649d62e, flag_endon);
    }

    objective_state(obj_id, "active");

    if(result["message"] == flag_endon || result["message"] == "timeout") {
      ob_story_mission_utils::function_356faab252b1720a(obj_id, [player]);
      break;
    }
  }
}

function function_b9cb179f9577f32a(obj_origin, z_offset = 48, a_players) {
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(obj_origin, z_offset, a_players);
  return obj_id;
}

function function_804834359f20ef5a(var_23282659da705907, z_offset = 80, a_players) {
  obj_id = ob_story_mission_utils::function_804834359f20ef5a(var_23282659da705907, z_offset, a_players);
  return obj_id;
}

function function_b4f8ffb53f1b8f04(obj_id, a_players) {
  ob_story_mission_utils::function_b4f8ffb53f1b8f04(obj_id, a_players);
}

function function_f8ad706c61de1955(obj_id, a_players) {
  ob_story_mission_utils::function_f8ad706c61de1955(obj_id, a_players);
}

function function_356faab252b1720a(obj_id) {
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_ab06e28322870f4(obj_origin, var_a0ba6d83e3c5a462, a_players) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  var_8acf37bb8e644fd0 = spawnquestcircle("Quest_Ob", obj_origin[0], obj_origin[1], var_a0ba6d83e3c5a462, undefined);
  self.var_e2ea023d354f6c8c[self.var_e2ea023d354f6c8c.size] = var_8acf37bb8e644fd0;
  function_ea26b2af32d9cfda(var_8acf37bb8e644fd0, a_players);
  return var_8acf37bb8e644fd0;
}

function function_ea26b2af32d9cfda(var_8acf37bb8e644fd0, a_players) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  assert(arraycontains(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0), "<dev string:x80>");

  if(isDefined(a_players)) {
    foreach(player in a_players) {
      var_8acf37bb8e644fd0 showtoplayer(player);
    }

    return;
  }

  var_8acf37bb8e644fd0 show();
}

function function_2006c93a321c0277(var_8acf37bb8e644fd0, a_players) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  assert(arraycontains(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0), "<dev string:x80>");

  if(isDefined(a_players)) {
    foreach(player in a_players) {
      var_8acf37bb8e644fd0 hidefromplayer(player);
    }

    return;
  }

  var_8acf37bb8e644fd0 hide();
}

function function_352aa3aab98a0618(var_8acf37bb8e644fd0) {
  if(!isDefined(self.var_e2ea023d354f6c8c)) {
    self.var_e2ea023d354f6c8c = [];
  }

  assert(arraycontains(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0), "<dev string:x80>");
  self.var_e2ea023d354f6c8c = arrayremove(self.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0);
  var_8acf37bb8e644fd0 delete();
}

function function_aa6d50c92afae467() {}

function function_ff8302797d7d1756() {
  if(!level callback::exists(#"player_spawned", &function_403e4a9e87a348e)) {
    level callback::add(#"player_spawned", &function_403e4a9e87a348e);
  }
}

function function_449d53209415d945() {
  if(level callback::exists(#"player_spawned", &function_403e4a9e87a348e)) {
    level callback::remove(#"player_spawned", &function_403e4a9e87a348e);
  }
}

function function_403e4a9e87a348e(params) {
  player = self;

  if(isarray(level.var_5fe1c01595a2e32b)) {
    foreach(ent_flag in level.var_5fe1c01595a2e32b) {
      player utility::ent_flag_set(ent_flag);
    }
  }
}

function function_ded0bf811d52af16() {}

function function_41bc1c00b63773ec() {
  var_bb11e66f1db4b247 = utility::array_random(level.players);

  if(!isDefined(var_bb11e66f1db4b247) || !isDefined(var_bb11e66f1db4b247.origin)) {
    return;
  }

  var_e1bcef3f163144fb = getaiarrayinradius(var_bb11e66f1db4b247.origin, 1500, "team_hundred_ninety");
  [var_71a08cbc167f535d] = function_628bac9faa9d1e86(var_e1bcef3f163144fb, var_bb11e66f1db4b247.origin);
  return var_71a08cbc167f535d;
}

function function_5fd65e6377516de() {}

function function_b5f50d95927b5363() {
  utility::add_fx("memory_gun_trail", "vfx_sat_mp_ob_ari_cradle_memory_gun_trail_1");
}

function function_cba1beed79eedbcd() {
  utility::add_fx("annihilate_upside_zombie", "vfx_sat_wc_ai_cradle_soldier_death_01");
}

function function_3f8753d47ffa5842(var_c5c3e3916a3a20ca, var_cc00ea39d90f7fc0, f_delay) {
  var_a382e2d2eac9a511 = self;

  if(!isDefined(f_delay)) {
    f_delay = 0.1;
  }

  wait f_delay;

  if(!isDefined(var_c5c3e3916a3a20ca)) {
    iprintln("<dev string:xac>");

    return;
  }

  if(!isDefined(var_cc00ea39d90f7fc0)) {
    var_cc00ea39d90f7fc0 = 10;
  }

  if(!isDefined(var_a382e2d2eac9a511.angles)) {
    var_a382e2d2eac9a511.angles = (0, 0, 0);
  }

  var_d19ab1ad7603f12a = utility::spawn_tag_origin();
  var_d19ab1ad7603f12a.origin = var_a382e2d2eac9a511.origin;
  var_d19ab1ad7603f12a.angles = var_a382e2d2eac9a511.angles;
  var_d19ab1ad7603f12a show();
  waitframe();
  playFXOnTag(level._effect["memory_gun_trail"], var_d19ab1ad7603f12a, "tag_origin");

  if(var_c5c3e3916a3a20ca.size > 1) {
    var_c825b792756a2787 = var_cc00ea39d90f7fc0 / var_c5c3e3916a3a20ca.size;
  } else {
    var_c825b792756a2787 = var_cc00ea39d90f7fc0;
  }

  foreach(waypoint in var_c5c3e3916a3a20ca) {
    if(isstring(waypoint)) {
      var_aa23cefad18cb0ef = utility::getStruct(waypoint, "targetname");
    } else {
      var_aa23cefad18cb0ef = waypoint;
    }

    if(var_aa23cefad18cb0ef) {
      var_d19ab1ad7603f12a moveTo(var_aa23cefad18cb0ef.origin, var_c825b792756a2787, var_c825b792756a2787 / 4, var_c825b792756a2787 / 4);
      wait var_c825b792756a2787;
    }
  }

  stopFXOnTag(level._effect["memory_gun_trail"], var_d19ab1ad7603f12a, "tag_origin");
  waitframe();

  if(isDefined(var_d19ab1ad7603f12a)) {
    var_d19ab1ad7603f12a delete();
  }
}

function function_3b2e68a5f6e6693d() {}

function function_5c470cf8fafe39f5(flag_endon = "aries_river_base_complete", var_e37b688741c97a21 = 8, z_offset = 64, var_4aa6e8871ea33d53 = 5, var_a6842cb15c782315 = 9) {
  self endon(#"death");
  level endon(flag_endon);
  struct = utility::spawn_tag_origin();
  struct.owner = self;
  struct.origin += (0, 0, z_offset);
  struct linkTo(self);
  var_b962623b1da5914 = var_e37b688741c97a21;

  if(var_4aa6e8871ea33d53 >= var_a6842cb15c782315) {
    var_4aa6e8871ea33d53 = var_a6842cb15c782315 - 1;

    if(var_4aa6e8871ea33d53 <= 0) {
      var_4aa6e8871ea33d53 = 0;
    }
  }

  while(var_b962623b1da5914 > 0) {
    wait randomfloatrange(var_4aa6e8871ea33d53, var_a6842cb15c782315);
    struct thread function_5efc6f07a943c8bb(undefined, var_b962623b1da5914);
    var_b962623b1da5914--;
  }

  if(isDefined(struct)) {
    struct unlink();
    struct delete();
  }
}

function function_f9e55be640b4eb6() {
  utility::add_fx("vfx_sat_wc_libra_mech_mortar_impact", "vfx_t10_levels_sp_storm_stm_explo_mortar_1_runner");
  utility::add_fx("vfx_sat_wc_libra_mech_mortar_muz", "vfx_t10_levels_sp_storm_stm_explo_mortar_1_muzzle");
  utility::add_fx("vfx_sat_wc_libra_mech_mortar_projectile", "vfx_t10_levels_sp_storm_stm_explo_mortar_1_trail");
}

function function_5efc6f07a943c8bb(var_170bbb55b5ba440b = 48000, var_fd26a7234878ce7c = undefined, var_869e1df442ca2c53 = 0) {
  self notify(#"hash_7564c068502ba3da");
  thread function_a5a571ec2b7b0761();
  contents = trace::create_world_contents();
  down = (0, 0, -1);
  player_target = utility::array_random(ob_story_mission_utils::function_5d03384bb6625b2e());

  if(!isDefined(player_target)) {
    return;
  }

  distancefromplayer = 500;

  if(isDefined(var_fd26a7234878ce7c)) {
    if(var_fd26a7234878ce7c <= 1) {
      distancefromplayer = 100;
    } else if(var_fd26a7234878ce7c < 3) {
      distancefromplayer = 300;
    }
  }

  var_6cb5dc4fa6843dfe = self.origin - player_target.origin;
  var_ef9fd8e0b85b020a = length2d(var_6cb5dc4fa6843dfe);

  if(var_ef9fd8e0b85b020a < 1200) {
    var_4bc2b6e1810f74fd = utility::flatten_vector(utility::randomvector(1));
  } else {
    if(var_ef9fd8e0b85b020a < 3000) {
      distancefromplayer = mapfloat(0, 2166.67, 0, var_ef9fd8e0b85b020a - 500, distancefromplayer);
    }

    offset = randomfloatrange(4, 10);

    if(utility::cointoss()) {
      offset *= -1;
    }

    yaw = vectortoangles(vectorNormalize(var_6cb5dc4fa6843dfe))[1] + offset;
    var_4bc2b6e1810f74fd = anglesToForward((0, yaw, 0));
  }

  var_b5797ee51cfc0469 = player_target.origin + var_4bc2b6e1810f74fd * distancefromplayer;
  var_b5797ee51cfc0469 += utility::randomvector(100);
  var_b5797ee51cfc0469 += (0, 0, 512);
  var_24f56bee90b9aed8 = var_b5797ee51cfc0469 + down * 1024;
  var_24f56bee90b9aed8 = getclosestpointonnavmesh(var_24f56bee90b9aed8);
  start = self.origin;
  end = trace::ray_trace(var_b5797ee51cfc0469, var_24f56bee90b9aed8, undefined, contents)["position"];

  if(var_869e1df442ca2c53) {
    line(start, end, (1, 0, 0), 1, 0, 100);
    sphere(end, 5, (1, 1, 0), 0, 100);
  }

  self notify(#"hash_c802026fa5a3cff6", end);

  if(soundexists("weap_mortar_fire_dist_aries")) {
    level thread utility::play_sound_in_space("weap_mortar_fire_dist_aries", start);
  }

  physicsexplosionsphere(start, 350, 350, 200);
  projectilemodel = spawn("script_model", start);
  projectilemodel setModel("equipment_mortar_shell_improvised_01_mp");
  playFX(level._effect["vfx_sat_wc_libra_mech_mortar_muz"], start, anglesToForward(self.angles));
  playFXOnTag(level._effect["vfx_sat_wc_libra_mech_mortar_projectile"], projectilemodel, "tag_origin");
  soundlength = lookupsoundlength("weap_mortar_incoming_aries") * 0.001 * 0.8;
  sounddelay = max(level.framedurationseconds, 5.5 - soundlength - 0.5);

  if(soundexists("weap_mortar_incoming_aries")) {
    projectilemodel utility::delaythread(sounddelay, &utility::playsoundontag, "weap_mortar_incoming_aries", "tag_origin");
  }

  if(soundexists("weap_mortar_fly_lp_aries")) {
    projectilemodel thread utility::play_loop_sound_on_entity("weap_mortar_fly_lp_aries");
  }

  slice = 1 / 5.5 / level.framedurationseconds;
  fraction = 0;

  while(fraction < 1) {
    previousorigin = projectilemodel.origin;
    projectilemodel.origin = math::get_point_on_parabola(start, end, 3000, fraction);
    projectilemodel.angles = vectortoangles(projectilemodel.origin - previousorigin);
    fraction += slice;
    waitframe();
  }

  if(soundexists("weap_mortar_fly_lp_aries")) {
    projectilemodel thread utility::stop_loop_sound_on_entity("weap_mortar_fly_lp_aries");
  }

  var_8b60170e401cfdcc = 0;

  if(isDefined(player_target)) {
    var_bf76559fb950b174 = distance2dsquared(player_target.origin, end);

    if(var_bf76559fb950b174 < var_170bbb55b5ba440b) {
      var_8b60170e401cfdcc = 1;
    }
  }

  function_7c3a17655d6ec8e8(projectilemodel, var_8b60170e401cfdcc, player_target);
}

function function_a5a571ec2b7b0761() {
  level endon(#"hash_7564c068502ba3da");
  utility::flag_set("mortars_mortarInAir");
  self waittill(#"hash_fd685e66ea4e7b8c");
  utility::flag_clear("mortars_mortarInAir");
}

function function_7c3a17655d6ec8e8(projectilemodel, var_f1ad2ec3de96509e, player_target, var_e67811ad879eb46d) {
  end = projectilemodel.origin;
  projectilemodel delete();

  if(var_f1ad2ec3de96509e) {
    if(player_target playerads()) {
      earthquakeintensity = 0.09;
    } else {
      earthquakeintensity = 0.4;
    }

    physicsexplosionsphere(end, 512, 256, 150);
    earthquake(earthquakeintensity, 1.25, end, 50000);
    playrumbleonposition("damage_heavy", end);
    function_3d6170afd76d9f98(player_target, end, var_e67811ad879eb46d);
  }

  level thread function_51705c0c81c28eb6(end);
  playFX(level._effect["vfx_sat_wc_libra_mech_mortar_impact"], end);
  self notify(#"hash_fd685e66ea4e7b8c", end);
  level notify(#"hash_fd685e66ea4e7b8c", end);
}

function function_51705c0c81c28eb6(origin) {
  scriptorigin = spawn("script_origin", origin + (0, 0, 15));

  if(soundexists("eqp_sat_frag_grenade_expl_trans_aries")) {
    playsoundatpos(scriptorigin.origin, "eqp_sat_frag_grenade_expl_trans_aries");
  }

  wait 8;
  scriptorigin delete();
}

function function_869e236a42981d22() {
  if(trace::ray_trace_passed(self.origin + (0, 0, 384), self.origin, [self], trace::create_world_contents())) {
    return false;
  }

  return true;
}

function function_3d6170afd76d9f98(player, impactorigin, var_e67811ad879eb46d = 512) {
  if(player function_869e236a42981d22()) {
    return;
  }

  if(isDefined(impactorigin) && isDefined(self) && isDefined(self.owner)) {
    damage = 100;
    self.owner radiusdamage(impactorigin, var_e67811ad879eb46d, damage, damage / 2, self.owner, "MOD_EXPLOSIVE");
  }

  player utility::delaycall(0.2, &shellshock, "default_nosound", 2);
}

function function_65fb8c1619fe51b() {}

function function_b3ab20bd2445b581(activity_instance, var_8bb36c1a11c81188 = 0) {
  if(!isDefined(level.var_2985432051e64d71)) {
    function_48e7ae5855bc8be3();
  }

  level.var_1ca811e79d967712 = spawnStruct();
  level.var_1ca811e79d967712.var_8bb36c1a11c81188 = var_8bb36c1a11c81188;
  level.var_1ca811e79d967712.stalk = getEnt("mars_body", #targetname);
  level.var_1ca811e79d967712.stalk.animname = "mars_stalk";
  level.var_1ca811e79d967712.stalk setCanDamage(1);
  level.var_1ca811e79d967712.stalk function_dc61b81ec6b63cc4(1);
  level.var_1ca811e79d967712.stalk.maxhealth = 99999;
  level.var_1ca811e79d967712.stalk.health = level.var_1ca811e79d967712.stalk.maxhealth;
  level.var_1ca811e79d967712.var_1e0c729a105495d0 = 0;
  level.var_1ca811e79d967712.var_39226c238ed4b176 = getEnt("mars_healthbar", #targetname);
  level.var_1ca811e79d967712.activity_instance = activity_instance;
  level.var_1ca811e79d967712.var_e03a976980256ff1 = [];
  level.var_1ca811e79d967712.var_17ea8813001dfbb2 = 3;
  level.var_1ca811e79d967712.var_ab17dbc9f24203b5 = 1;
  level.var_1ca811e79d967712.stalk enablelinkTo();
  var_54f4d2f0442e3be0 = ["j_crown_end1", "j_crown_end2", "j_crown_end3"];

  for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b < var_54f4d2f0442e3be0.size; var_e8b483d049d7276b++) {
    var_e5df75fc94cb4a97 = level.var_1ca811e79d967712.stalk gettagorigin(var_54f4d2f0442e3be0[var_e8b483d049d7276b]);
    var_57ee2d27f21e80f7 = level.var_1ca811e79d967712.stalk gettagangles(var_54f4d2f0442e3be0[var_e8b483d049d7276b]);
    head = mp_agent::spawnnewagentaitype("sat_aries_boss", var_e5df75fc94cb4a97, var_57ee2d27f21e80f7, "team_two_hundred");
    head function_dc61b81ec6b63cc4(1);
    head linktomoveoffset(level.var_1ca811e79d967712.stalk, var_54f4d2f0442e3be0[var_e8b483d049d7276b], (0, 0, 0), (0, 0, 0));

    if(var_e8b483d049d7276b != 0) {
      head.var_a758339b4e0a1e70 = 1;
    }

    var_f068db93f9f2e283 = ["J_inner_pedalAA", "J_inner_pedalBA", "J_inner_pedalCA", "J_inner_pedalDA"];
    var_268c34d93739f0d0 = ["J_inner_pedalAB", "J_inner_pedalBB", "J_inner_pedalCB", "J_inner_pedalDB"];
    var_79ee8d8ff9f662b5 = ["J_inner_pedalAC", "J_inner_pedalBC", "J_inner_pedalCC", "J_inner_pedalDC"];
    var_a15739b2ddf26463 = ["J_stem_base", "J_stem1", "J_stem2", "J_stem3", "J_stem4"];
    var_be12c1700c6c3b51 = ["J_stem_end"];
    var_818c1ee101078d31 = ["J_MainRoot"];
    function_a9fc5347b20c20fb(head, var_f068db93f9f2e283, "c_sat_aries_mars_flower_inner_pedal_a_hvk");
    function_a9fc5347b20c20fb(head, var_268c34d93739f0d0, "c_sat_aries_mars_flower_inner_pedal_b_hvk");
    function_a9fc5347b20c20fb(head, var_79ee8d8ff9f662b5, "c_sat_aries_mars_flower_inner_pedal_c_hvk");
    function_a9fc5347b20c20fb(head, var_a15739b2ddf26463, "c_sat_aries_mars_flower_stalk_hvk");
    function_a9fc5347b20c20fb(head, var_be12c1700c6c3b51, "c_sat_aries_mars_flower_stalk_end_hvk");
    function_a9fc5347b20c20fb(head, var_818c1ee101078d31, "c_sat_aries_mars_flower_mainroot_hvk");
    head notify(#"hash_6e39b4eb4ff01042");
    level.var_1ca811e79d967712.var_e03a976980256ff1[level.var_1ca811e79d967712.var_e03a976980256ff1.size] = head;
  }

  level.var_1ca811e79d967712 mars::function_9a91c078364e2ed9();
  level.var_1ca811e79d967712 thread aries_boss::function_b9a054cc6f3e702f();
  level.var_1ca811e79d967712 mars::function_9bc266c82649deef();
  level callback::callback(#"hash_c9631465f8d684cd", {
    #players: level.players
  });
}

function function_a9fc5347b20c20fb(ent, var_154a60c760cfde4b, var_230be2be354961b5) {
  for(var_9513d59f37e3dc11 = 0; var_9513d59f37e3dc11 < var_154a60c760cfde4b.size; var_9513d59f37e3dc11++) {
    pos = ent gettagorigin(var_154a60c760cfde4b[var_9513d59f37e3dc11]);
    var_962312285405f88b = spawn("script_model", pos);
    var_962312285405f88b setModel(var_230be2be354961b5);
    var_962312285405f88b function_dc61b81ec6b63cc4(1);
    var_962312285405f88b linktomoveoffset(ent, var_154a60c760cfde4b[var_9513d59f37e3dc11], (0, 0, -10), (0, 0, 0));
  }
}

function function_cd7b41536fa8d538() {}

function function_33c5d646b9cd4113(var_e0990bde390f1dcf, var_cdb665c03b873a33, var_6012528acbd3c217) {
  level endon(#"game_ended");

  if(isDefined(var_6012528acbd3c217)) {
    level endon(var_6012528acbd3c217);
  }

  var_6459f2190896044a = getaicount();

  while(var_6459f2190896044a >= var_e0990bde390f1dcf) {
    var_6459f2190896044a = getaicount();
    wait 0.5;
  }

  if(isDefined(var_cdb665c03b873a33)) {
    utility::flag_set(var_cdb665c03b873a33);
  }
}

function function_fe0a54195e81bbc6() {
  if(utility::cointoss()) {
    zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "ADZ", 999);
  }
}

function function_1a66c4b5af1894d4() {}

function function_38727ebeb1f631eb(var_b4d25cf0b85c5ea0, var_9a2a52f4e60d51b6, var_df2491fc0a67600d, var_91c09d8bea1c164d) {
  var_e46e31af7098095 = utility::getStructArray(var_b4d25cf0b85c5ea0, "targetname");
  waitframe();

  if(isDefined(var_df2491fc0a67600d) && level.is_squad_size_small) {
    var_47e6a615fa3aefaa = var_e46e31af7098095.size / 2;
    var_e46e31af7098095 = utility::array_slice_random(var_e46e31af7098095, var_47e6a615fa3aefaa);
  }

  if(var_e46e31af7098095.size > 0) {
    foreach(var_d0850111f8b3ac94 in var_e46e31af7098095) {
      var_d0850111f8b3ac94 thread scene::add_spawn_function(&function_c1e4b08f8776eb99, "_object_all_");
      var_d0850111f8b3ac94 thread scene::play(undefined, "looping_idle");
    }

    utility::flag_wait_any("flag_aries_nightmare_maze_ambient_zmb_shot", var_9a2a52f4e60d51b6, var_91c09d8bea1c164d);

    foreach(var_d0850111f8b3ac94 in var_e46e31af7098095) {
      wait randomfloatrange(0, 0.5);
      var_d0850111f8b3ac94 thread scene::play(undefined, "action_forward");
      var_d0850111f8b3ac94 notify(#"hash_90d36a4d2887df06");
      utility::flag_wait("flag_aries_nightmare_tower_catchup_complete");

      foreach(var_d0850111f8b3ac94 in var_e46e31af7098095) {
        var_d0850111f8b3ac94 scene::cleanup();
      }
    }

    return;
  }

  return;
}

function function_c1e4b08f8776eb99() {
  level endon(#"game_ended");
  self endon(#"death");
  self.team = "team_hundred_ninety";
  self._blackboard.var_30ab8ffc06e38f0a = 1;
  self._blackboard.var_a7ac06c0829177ee = 1;
  namespace_659599414270bd0a::function_341313cbbc642e59(1);
  namespace_659599414270bd0a::function_a746a1dd617df204(100);
  namespace_659599414270bd0a::function_be219a31cf6b00e1(1, undefined, 1);
  thread function_6309af2de30c587f();
  utility::flag_wait("flag_aries_nightmare_tower_catchup_complete");
  wait 5;
  self dodamage(99999, self.origin, self, self);
}

function function_6309af2de30c587f(var_a9ae0790f7228399) {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"damage", amount, attacker);
  utility::flag_set("flag_aries_nightmare_maze_ambient_zmb_shot");

  if(amount < self.health) {
    utility::flag_set("flag_aries_nightmare_maze_ambient_zmb_shot");
    self function_fa32376aaa88a7a2(self.origin, 5000);
    return;
  }

  if(amount >= self.health) {
    scene_struct = self.sceneobjectdata.sceneroot;
    self notify(#"hash_ab95eb120740cb86");
  }
}

function function_bff5127100ef382e() {
  level endon(#"game_ended");
  self endon(#"hash_56b980352b4ca4b9");
  scene_struct = self.sceneobjectdata.sceneroot;
  self waittill(#"hash_ab95eb120740cb86");
  scene::play(undefined, "death");
}

function function_2aa782e2f16bd276(var_b4d25cf0b85c5ea0) {
  var_e46e31af7098095 = utility::getStructArray(var_b4d25cf0b85c5ea0, "targetname");
  waitframe();

  if(var_e46e31af7098095.size > 0) {
    foreach(var_d0850111f8b3ac94 in var_e46e31af7098095) {
      switch (var_d0850111f8b3ac94.script_scenescriptbundle) {
        case #"hash_9be012271d4f3801":
          var_d0850111f8b3ac94 thread scene::add_spawn_function(&function_efd9490f7ef64b8c, "_object_all_");
          var_d0850111f8b3ac94 thread scene::play(undefined, ["idle_01_b", "default"]);
          break;
        case #"hash_e9eb1560d4266e29":
          var_d0850111f8b3ac94 thread scene::add_spawn_function(&function_74f2823989f7be15, "_object_all_");
          var_d0850111f8b3ac94 thread scene::play(undefined, "idle");
          wait 0.75;
          break;
      }
    }

    utility::flag_wait("flag_aries_nightmare_tower_catchup_complete");

    foreach(var_d0850111f8b3ac94 in var_e46e31af7098095) {
      var_d0850111f8b3ac94 scene::cleanup();
    }

    return;
  }

  return;
}

function function_efd9490f7ef64b8c() {
  thread function_e7812c88257eace3();
  thread function_246a0d905cb82dd5();
  thread function_f11e8f365c0b1034();
  thread function_d4e0f416fdd0fc2c();
}

function function_74f2823989f7be15() {
  level endon(#"game_ended");
  self endon(#"death");
  thread function_e7812c88257eace3();
  thread function_2048e711d56b4b47();
  thread function_edb6eaa8fbd3a4ed();
  thread function_d4e0f416fdd0fc2c();
}

function function_2048e711d56b4b47() {
  level endon(#"flag_aries_nightmare_maze_complete");
  var_c16e8946d253c0ce = utility::spawn_tag_origin(self.origin + (0, 0, 32));
  var_c16e8946d253c0ce.origin += (0, 0, 64);
  var_c16e8946d253c0ce show();
  waitframe();
  self waittill(#"death");
  self hide();
  utility::ent_flag_set("flg_trapped_zmb_dead");
  playFXOnTag(level._effect["annihilate_upside_zombie"], var_c16e8946d253c0ce, "tag_origin");
}

function function_e7812c88257eace3() {
  zombie = self;
  zombie.team = "team_hundred_ninety";
  zombie.dontdroploot = 1;
  zombie.var_a13bed1ac47e1b2c = 1;
  zombie.noragdoll = 1;
}

function function_d4e0f416fdd0fc2c() {
  zombie = self;
  level endon(#"game_ended");
  self endon(#"death");
  utility::flag_wait("flag_aries_nightmare_tower_catchup_complete");
  wait 5;
  zombie dodamage(99999, zombie.origin, zombie, zombie);
}

function function_246a0d905cb82dd5() {
  level endon(#"game_ended");

  while(self.health > 0) {
    wait 0.5;
  }

  iprintln("<dev string:xec>");

  utility::ent_flag_set("flg_trapped_zmb_dead");
}

function function_f11e8f365c0b1034() {
  level endon(#"game_ended");
  self endon(#"flg_trapped_zmb_dead");

  while(!utility::ent_flag("flg_trapped_zmb_dead")) {
    wait 0.5;
    var_502b8333023ee170 = getplayersinradius(self.origin, 56, 512);

    foreach(var_e3a3dc6950ba2f56 in var_502b8333023ee170) {
      var_e3a3dc6950ba2f56 function_6b846ab5602de222();
    }
  }
}

function function_edb6eaa8fbd3a4ed() {
  level endon(#"game_ended");
  self endon(#"flg_trapped_zmb_dead");
  self endon(#"death");

  while(!utility::ent_flag("flg_trapped_zmb_dead")) {
    wait 0.5;
    var_502b8333023ee170 = getplayersinradius(self.origin + (0, 0, -115), 56, 512);

    foreach(var_e3a3dc6950ba2f56 in var_502b8333023ee170) {
      var_e3a3dc6950ba2f56 function_6b846ab5602de222();
    }
  }
}

function function_6b846ab5602de222() {
  self dodamage(5, self.origin, self, self);
}

function function_d286c108cb82dc61(str_targetname, var_d57bef93aa6960bc, anim_rate, var_61197274dc5c3527, var_c98374cfd188bb2c, var_b60496d5b429ae0f) {
  level endon(#"game_ended");
  var_2c291d8781b16f5b = utility::getStructArray(str_targetname, "targetname");
  var_2c291d8781b16f5b = arrayrandomize(var_2c291d8781b16f5b);

  if(var_d57bef93aa6960bc > var_2c291d8781b16f5b.size) {
    i = minint(var_d57bef93aa6960bc, var_2c291d8781b16f5b.size);
  } else {
    i = var_2c291d8781b16f5b.size;
  }

  if(i > 0) {
    while(i < var_d57bef93aa6960bc) {
      if(isDefined(anim_rate)) {
        var_2c291d8781b16f5b[i] thread scene::function_a44b4d616d61172d(anim_rate);
      }

      if(isDefined(var_61197274dc5c3527)) {
        var_2c291d8781b16f5b[i] thread scene::play(var_61197274dc5c3527);
      } else {
        var_2c291d8781b16f5b[i] thread scene::play();
      }

      if(isDefined(var_c98374cfd188bb2c)) {
        wait var_c98374cfd188bb2c;
        var_2c291d8781b16f5b[i] thread scene::cleanup();
      } else {
        utility::flag_wait(var_b60496d5b429ae0f);
        var_2c291d8781b16f5b[i] thread scene::cleanup();
      }

      i++;
      wait 0.1;
    }

    return;
  }

  iprintln("<dev string:x102>");

  return;
}

function function_a43239266977bfec() {}

function function_555eb42caeaae66(ent, a_structs) {
  movetime = 5;
  ent markkeyframedmover();
  ent forcenetfieldhighlod(1);
  ent setmoveroptimized(1);
  ent setmoverantilagged(1);
  var_553116115e9ea98d = utility::getStructArray(a_structs, "script_noteworthy");
  var_553116115e9ea98d = sortbydistance(var_553116115e9ea98d, ent.origin);
  i = 0;
  var_b251666b3f7ad974 = var_553116115e9ea98d.size;

  while(i < var_b251666b3f7ad974) {
    ent moveTo(var_553116115e9ea98d[i].origin, movetime, 0, 0);

    if(i < var_b251666b3f7ad974) {
      i++;
    } else {
      iprintln("<dev string:x11a>");
    }

    wait movetime;
  }
}

function function_2ad4d6454b67c8a8(a_ents, movetime) {
  foreach(ent in a_ents) {
    ent markkeyframedmover();
    ent forcenetfieldhighlod(1);
    ent setmoveroptimized(1);
    ent setmoverantilagged(1);
  }

  i = 0;
  var_b251666b3f7ad974 = a_ents.size;

  if(!isDefined(movetime)) {
    movetime = 0.25;
  }

  while(i < var_b251666b3f7ad974) {
    var_4c9e817bf99c1777 = utility::getStruct(a_ents[i].target, "targetname");
    a_ents[i] moveTo(var_4c9e817bf99c1777.origin, movetime, 0.1, 0.1);
    i++;
    wait movetime;
  }
}

function function_50e36c4cb125951e(ent, var_bb12dc67bf5606ea, var_b185b326b2b05700, endonflag) {
  ent markkeyframedmover();
  ent forcenetfieldhighlod(1);
  ent setmoveroptimized(1);
  ent setmoverantilagged(1);

  while(!utility::flag(endonflag)) {
    if(isDefined(var_bb12dc67bf5606ea) && isDefined(var_b185b326b2b05700)) {
      var_888096c9807495cf = randomfloatrange(var_bb12dc67bf5606ea, var_b185b326b2b05700);
    } else {
      var_888096c9807495cf = randomfloatrange(-25, 25);
    }

    var_d8ff11f31b222b3d = randomfloatrange(3, 6);
    ent rotateTo((var_888096c9807495cf, var_888096c9807495cf, var_888096c9807495cf), var_d8ff11f31b222b3d, 1, 1);
    wait var_d8ff11f31b222b3d;
  }
}

function function_6cb163c484b62fbc(var_63f27d5b517ab16d, var_591c6672979a0249, endonflag) {
  movetime = 5;
  ent = getEnt(var_63f27d5b517ab16d, #targetname);
  ent markkeyframedmover();
  ent forcenetfieldhighlod(1);
  ent setmoveroptimized(1);
  ent setmoverantilagged(1);
  var_4c9e817bf99c1777 = utility::getStruct(var_591c6672979a0249, "targetname");
  ent markkeyframedmover();
  ent forcenetfieldhighlod(1);
  ent setmoveroptimized(1);
  ent setmoverantilagged(1);

  while(!utility::flag(endonflag)) {
    var_888096c9807495cf = randomfloatrange(-25, 25);
    var_4c9e817bf99c1777 = utility::getStruct(var_4c9e817bf99c1777.target, "targetname");
    ent moveTo(var_4c9e817bf99c1777.origin, movetime, 0, 0);
    ent rotateTo((var_888096c9807495cf, var_888096c9807495cf, var_888096c9807495cf), movetime, 1, 1);
    wait movetime - 1;
  }
}

function function_c25d7f218a7d648() {}

function function_a53b5b62cdb1a2c6(e_trigger, flag_endon, var_db2dd693ffe67898 = 1, var_b6a3b055ccd5f1e1 = 1) {
  if(isDefined(flag_endon) && level utility::flag(flag_endon)) {
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  thread function_11b08751350445fe(e_trigger, var_db2dd693ffe67898, flag_endon);

  if(var_b6a3b055ccd5f1e1) {
    player_utility::function_99d180c3f0ca93b8(self, "iw9_swimming", 2);
  }
}

function function_11b08751350445fe(e_trigger, var_ac410f1d8148059f = 1, flag_endon) {
  self notify(#"hash_7e6f47b45b49978e");
  self endon(#"hash_7e6f47b45b49978e");

  if(!isDefined(self)) {
    return;
  }

  self endon(#"disconnect");

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self.var_c7b6c9bfdbf8d9fc delete();
    wait 0.2;
    self.var_c7b6c9bfdbf8d9fc = undefined;
    function_c33861cb3209d46b();
    wait 0.2;
  }

  function_e81a960fc2c1cfe0(var_ac410f1d8148059f);
  duration = min(3, self.var_c7b6c9bfdbf8d9fc.base_duration);
  self.var_c7b6c9bfdbf8d9fc.angles = function_2bba09510ee8823d();

  if(isDefined(e_trigger)) {
    thread function_481fec2166eb251d(e_trigger, flag_endon);
  } else {
    thread function_91b9d12c388523f9(e_trigger, flag_endon, duration);
  }

  level utility::flag_wait(flag_endon);

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self.var_c7b6c9bfdbf8d9fc rotateTo((0, 0, 0), duration, duration * 0.2, duration * 0.4);
  }

  wait duration;
  wait 0.2;
  self playersetgroundreferenceent(undefined);
  self.var_550963bbb003c756 = (0, 0, 0);
  wait 0.2;

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    self.var_c7b6c9bfdbf8d9fc delete();
    wait 0.2;
    self.var_c7b6c9bfdbf8d9fc = undefined;
  }

  thread function_c33861cb3209d46b();
}

function function_9ba5ed9b115739b() {
  utility::ent_flag_set("player_camera_sway");
  self.var_c7b6c9bfdbf8d9fc = spawn("script_model", self.origin);
  self.var_c7b6c9bfdbf8d9fc.angles = self getplayerangles();
  self playersetgroundreferenceent(self.var_c7b6c9bfdbf8d9fc);
}

function function_e81a960fc2c1cfe0(var_ac410f1d8148059f = 1, base_duration = 6, var_3d5b2211e88edf48 = 1, var_5246448d7b38f733 = 1.5, var_383c77ff371414de = 1.5, var_abf3b8fd5c580283 = 3, var_553c3d5ee85ffb72 = 0.5, var_37564fdc125b1dac = 1) {
  if(!isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    function_9ba5ed9b115739b();
  }

  if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
    base_duration *= 4;
    var_ac410f1d8148059f *= 0.25;
  }

  if(var_ac410f1d8148059f >= 1) {
    self.var_c7b6c9bfdbf8d9fc.base_duration = base_duration;
    self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48 = var_3d5b2211e88edf48;
  } else {
    self.var_c7b6c9bfdbf8d9fc.base_duration = base_duration * 1 / var_ac410f1d8148059f;
    self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48 = var_3d5b2211e88edf48 * 1 / var_ac410f1d8148059f;
  }

  self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 = var_5246448d7b38f733 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de = var_383c77ff371414de * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 = var_abf3b8fd5c580283 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72 = var_553c3d5ee85ffb72 * var_ac410f1d8148059f;
  self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac = var_37564fdc125b1dac * var_ac410f1d8148059f;
}

function function_91b9d12c388523f9(e_trigger, flag_endon, duration) {
  self notify(#"hash_8eb6dbe7c059e641");
  self endon(#"hash_8eb6dbe7c059e641");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(utility::ent_flag("player_camera_sway") && !level utility::flag(flag_endon)) {
    duration = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.base_duration - self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48, self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
    yaw = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 * -1 - self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72, self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733);
    pitch = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de * -1 - self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72, self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de);
    roll = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 * -1 - self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac, self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283);
    self.var_c7b6c9bfdbf8d9fc rotateTo((yaw, pitch, roll) + function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration + randomfloat(self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);

    if(!utility::ent_flag("player_camera_sway") || level utility::flag(flag_endon)) {
      break;
    }

    duration = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.base_duration - self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48, self.var_c7b6c9bfdbf8d9fc.base_duration + self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
    yaw = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 * -1, self.var_c7b6c9bfdbf8d9fc.var_5246448d7b38f733 + self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72);
    pitch = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de * -1, self.var_c7b6c9bfdbf8d9fc.var_383c77ff371414de + self.var_c7b6c9bfdbf8d9fc.var_553c3d5ee85ffb72);
    roll = randomfloatrange(self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 * -1, self.var_c7b6c9bfdbf8d9fc.var_abf3b8fd5c580283 + self.var_c7b6c9bfdbf8d9fc.var_37564fdc125b1dac);
    self.var_c7b6c9bfdbf8d9fc rotateTo((yaw, pitch, roll) + function_2bba09510ee8823d(), duration, duration * 0.2, duration * 0.4);
    wait duration + randomfloat(self.var_c7b6c9bfdbf8d9fc.var_3d5b2211e88edf48);
  }
}

function function_2bba09510ee8823d() {
  if(isDefined(self.var_550963bbb003c756)) {
    return self.var_550963bbb003c756;
  }

  return (0, 0, 0);
}

function function_c33861cb3209d46b() {
  if(!isDefined(self)) {
    return;
  }

  self notify(#"hash_a062b65ac757a73a");
  player_utility::function_c14762bb6e0b4edb(self);
  utility::ent_flag_clear("player_camera_sway");
}

function function_481fec2166eb251d(e_trigger, flag_endon) {
  self notify(#"hash_3f4d189bae83b5c7");
  self endon(#"hash_3f4d189bae83b5c7");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!level utility::flag(flag_endon)) {
    if(self istouching(e_trigger)) {
      if(!utility::ent_flag("player_camera_sway")) {
        utility::ent_flag_set("player_camera_sway");
        thread function_91b9d12c388523f9(e_trigger, flag_endon);
      }
    } else {
      utility::ent_flag_clear("player_camera_sway");
      thread function_c33861cb3209d46b();
    }

    wait 1.5;
  }
}

function function_e667b65275fe86b7() {}

function function_46ea5163d8f3c881(var_2c9997925f5b83e7 = "nmr_corridor_containers_rumble_01", radius = 2048) {
  nearbyplayers = utility::playersincylinder(self.origin, radius);

  switch (var_2c9997925f5b83e7) {
    case #"hash_af7ed295e438c21c":
      foreach(player in nearbyplayers) {
        player thread nmr_corridor_containers_rumble_01();
      }

      break;
    case #"hash_af7ed595e438c6d5":
      foreach(player in nearbyplayers) {
        player thread nmr_corridor_containers_rumble_02();
      }

      break;
    default:
      foreach(player in nearbyplayers) {
        player thread nmr_corridor_containers_rumble_01();
      }

      break;
  }
}

function function_9ed10383b23b052f(var_252f351b804092e2 = "viewmodel_medium", delay = 0.5, var_252f341b804090af = "damage_med") {
  self endon(#"death_or_disconnect");
  self playrumbleonpositionforclient(var_252f351b804092e2, self.origin);
  wait delay;
  self playrumbleonpositionforclient(var_252f341b804090af, self.origin);
}

function nmr_corridor_containers_rumble_01() {
  self endon(#"death_or_disconnect");
  thread function_9ed10383b23b052f("viewmodel_small");
  wait 0.1;
  thread function_9ed10383b23b052f("viewmodel_small");
  wait 0.2;
  thread function_9ed10383b23b052f("viewmodel_large");
  wait 0.5;
  thread function_9ed10383b23b052f("viewmodel_large");
  wait 0.3;
  thread function_9ed10383b23b052f();
}

function nmr_corridor_containers_rumble_02() {
  self endon(#"death_or_disconnect");
  thread function_9ed10383b23b052f("viewmodel_large");
  wait 0.3;
  thread function_9ed10383b23b052f("viewmodel_large");
  wait 0.6;
  thread function_9ed10383b23b052f();
  wait 0.5;
  thread function_9ed10383b23b052f("viewmodel_small");
}

function function_4399de2974797b56() {}

function function_3d7162d72da84e14() {
  var_9f8436ce5218f373 = utility::getStruct("sat_cin_ari_nightmare_vines_02", "targetname");
  var_9f843cce521900a5 = utility::getStruct("sat_cin_ari_nightmare_vines_04", "targetname");
  waitframe();
  var_9f8436ce5218f373 thread scene::play(undefined, "nightmare_intro_idle");
  var_9f843cce521900a5 thread scene::play(undefined, "nightmare_intro_idle");
  utility::flag_wait("flag_aries_nightmare_intro_complete");
  wait 1;
  var_9f8436ce5218f373 thread scene::play(undefined, "nightmare_intro");
  wait 1.5;
  var_9f843cce521900a5 thread scene::play(undefined, "nightmare_intro");
  var_aac9f20fcdf57812 = utility::getStruct("sat_cin_ari_nightmare_vines_02_b", "targetname");
  var_aac9f20fcdf57812 thread scene::play(undefined, "nightmare_intro_idle");
  utility::flag_wait("flag_trg_intro_maze_vines_b");
  wait 1.5;
  var_aac9f20fcdf57812 thread scene::play(undefined, "nightmare_intro");
  wait 10;
  var_9f8436ce5218f373 scene::cleanup();
  var_aac9f20fcdf57812 scene::cleanup();
  var_9f843cce521900a5 scene::cleanup();
}

function function_26d151c44e04f67c() {
  animnode = utility::getStruct("sat_cin_ari_nightmare_vines_03", "targetname");
  waitframe();
  animnode scene::play(undefined, "nightmare_maze_idle");
  utility::flag_wait("flag_nm_maze_woods_memory_01_narration_complete");
  wait 2.5;
  animnode scene::play(undefined, "nightmare_maze");
}

function function_aa46fed9c0298214() {
  var_cd180e8f278ceb34 = utility::getStruct("weak_point_flower_vine_01", "targetname");
  var_cd18118f278cf1cd = utility::getStruct("weak_point_flower_vine_02", "targetname");
  waitframe();
  var_cd180e8f278ceb34 scene::play(undefined, "nightmare_flower_vine_idle");
  var_cd18118f278cf1cd scene::play(undefined, "nightmare_flower_vine_idle");
}

function function_4f28f01bdd215b23() {
  weak_point_tower_vine_long_a = utility::getStruct("weak_point_tower_vine_long_a", "targetname");
  weak_point_tower_vine_long_b = utility::getStruct("weak_point_tower_vine_long_b", "targetname");
  weak_point_tower_vine_short_a = utility::getStruct("weak_point_tower_vine_short_a", "targetname");
  weak_point_tower_vine_short_b = utility::getStruct("weak_point_tower_vine_short_b", "targetname");
  waitframe();
  weak_point_tower_vine_long_a scene::play(undefined, "nightmare_flower_vine_idle");
  weak_point_tower_vine_long_b scene::play(undefined, "nightmare_flower_vine_idle");
  weak_point_tower_vine_short_a scene::play(undefined, "nightmare_flower_vine_idle");
  weak_point_tower_vine_short_b scene::play(undefined, "nightmare_flower_vine_idle");
}

function function_49b0c125a9c14292(var_be92225f17da3994, var_46f1327fcd04fb1e, shot_name, wait_time) {
  if(isDefined(var_46f1327fcd04fb1e)) {
    utility::flag_wait(var_46f1327fcd04fb1e);
    wait wait_time;
    var_be92225f17da3994 scene::play(undefined, shot_name);
    wait 10;
    var_be92225f17da3994 scene::cleanup();
  }
}

function function_3a08bbab6e924fee() {}

function function_d092342c9ead418d(var_f7adeb6c0a42f393, var_ba80779c37ca924, var_c1dd69ef88f048c7, var_c3cef404e0211011, var_e278f7754fa72b08, var_24286670d3d027f9, var_f5ce28eacfa24069, var_e73d2b8ea8ff9536 = 1) {
  utility::flag_wait("scriptables_ready");
  var_16bd4f3aa259444a = utility::getStruct(var_c1dd69ef88f048c7, "targetname");
  var_80341643bd1a1600 = namespace_43842f1ced49a5cb::function_de2c4d2ad5187aa6(var_f7adeb6c0a42f393, "closed");

  if(isDefined(var_ba80779c37ca924)) {
    utility::flag_wait(var_ba80779c37ca924);
  }

  var_80341643bd1a1600 namespace_43842f1ced49a5cb::function_478504906294daf9("opening");
  var_80341643bd1a1600 waittill(#"weak_point_destroyed");
  wait 1;
  utility::flag_set(var_24286670d3d027f9);
  thread function_d466f5d0ede72810(var_80341643bd1a1600.origin, var_e73d2b8ea8ff9536);

  if(isDefined(var_c1dd69ef88f048c7)) {
    var_16bd4f3aa259444a scene::play(undefined, "nightmare_flower_vine");
  }

  if(isDefined(var_f5ce28eacfa24069)) {
    level utility::flag_set(var_f5ce28eacfa24069);
  }

  if(isDefined(var_c3cef404e0211011)) {
    var_9f227dbd660ea51f = getscriptablearray(var_c3cef404e0211011, #script_noteworthy);

    foreach(door in var_9f227dbd660ea51f) {
      door setscriptablepartstate("base", "dead");
    }

    thread function_f3e519abae986ab3(var_9f227dbd660ea51f[0].origin);
  }

  wait 10;
  var_16bd4f3aa259444a scene::cleanup();
}

function function_adfe0f04f6331e73(var_a779182732c8fcb1, var_3204f01199ac697f) {
  utility::flag_wait(var_3204f01199ac697f);
  var_1f65c97a73de5883 = [];
  var_d141fa4e271590f6 = getEnt(var_a779182732c8fcb1, #targetname);
  var_1f65c97a73de5883 = arraycombineunique(var_1f65c97a73de5883, [var_d141fa4e271590f6]);

  while(true) {
    if(isDefined(var_d141fa4e271590f6.target)) {
      var_d141fa4e271590f6 = getEnt(var_d141fa4e271590f6.target, #targetname);
      var_1f65c97a73de5883 = arraycombineunique(var_1f65c97a73de5883, [var_d141fa4e271590f6]);
    } else {
      break;
    }

    waitframe();
  }

  foreach(var_16130d7f9fdbedc2 in var_1f65c97a73de5883) {
    var_16130d7f9fdbedc2 delete();
    wait 0.75;
  }
}

function function_d466f5d0ede72810(var_5677176200caf891, var_e73d2b8ea8ff9536 = 1, scale = 0.3, duration = 3.5, rumble = "artillery_rumble_light", radius = 1024) {
  activity_instance = self;

  if(isDefined(var_5677176200caf891)) {
    nearbyplayers = utility::playersincylinder(var_5677176200caf891, radius);
  } else {
    nearbyplayers = level.players;
  }

  foreach(player in nearbyplayers) {
    if(var_e73d2b8ea8ff9536) {
      player earthquakeforplayer(scale, duration, player.origin, radius);
    }

    player playrumbleonpositionforclient(rumble, player.origin);
  }
}

function function_3cbf328d51b124cc(var_1b637f5a618f1fed, distance_threshold = 10000) {
  foreach(player in level.players) {
    foreach(weakpoint in var_1b637f5a618f1fed) {
      dist = distance2dsquared(player.origin, weakpoint.origin);

      if(dist < distance_threshold) {
        return true;
      }
    }
  }

  return false;
}

function function_f3e519abae986ab3(var_db43ed0858f87225, radius = 2048) {
  activity_instance = self;

  if(isDefined(var_db43ed0858f87225)) {
    nearbyplayers = utility::playersincylinder(var_db43ed0858f87225, radius);
  } else {
    nearbyplayers = level.players;
  }

  foreach(player in nearbyplayers) {
    player earthquakeforplayer(0.3, 0.5, player.origin, 256);
    player playrumbleonpositionforclient("artillery_rumble_light", player.origin);
  }
}

function function_8aaa6995bd26fc43() {
  activity_instance = self;
  var_992d4e41399d10ef = utility::getStruct("s_ability_case_boss", "targetname");

  if(isDefined(var_992d4e41399d10ef)) {
    if(!isDefined(var_992d4e41399d10ef.angles)) {
      var_992d4e41399d10ef.angles = (0, 0, 0);
    }

    activity_instance thread ob_story_mission_utils::function_516cfe2bb1eed11f(var_992d4e41399d10ef.origin, "super_survival_life_drain", "super_war_machine", "default", var_992d4e41399d10ef.angles);
  }
}

function function_103f3b5d1501b02c() {}

function function_ef6698d52dee64dd(var_350081e54157f2d8, var_8aa4e2649f733ea) {
  level endon(#"aries_river_base_complete");
  activity_instance = self;
  countdown = var_350081e54157f2d8.size;

  if(getdvarint(@ "hash_4bc188e324733a72", 0)) {
    index = randomintrange(1, var_350081e54157f2d8.size + 1);
    var_39b390c7edd9c431 = var_350081e54157f2d8[index];
    countdown = 1;

    if(isDefined(var_39b390c7edd9c431[0]) && isDefined(var_39b390c7edd9c431[1])) {
      activity_instance thread function_ac25755336ef7ba8(index, var_39b390c7edd9c431[0], var_39b390c7edd9c431[1], undefined, var_8aa4e2649f733ea);
    }

    activity_instance thread function_919aa7fa81425c5d(index, var_350081e54157f2d8, var_8aa4e2649f733ea);
  } else {
    foreach(index, var_939fda3d3c9d3f14 in var_350081e54157f2d8) {
      if(isDefined(var_939fda3d3c9d3f14[0]) && isDefined(var_939fda3d3c9d3f14[1])) {
        activity_instance thread function_ac25755336ef7ba8(index, var_939fda3d3c9d3f14[0], var_939fda3d3c9d3f14[1], undefined, var_8aa4e2649f733ea);
      }

      wait 1;
    }
  }

  while(countdown > 0) {
    level waittill(#"hash_6dbd3ff8ce575581", value);
    var_350081e54157f2d8[value][2] = 1;

    foreach(index, var_939fda3d3c9d3f14 in var_350081e54157f2d8) {
      if(!var_939fda3d3c9d3f14[2]) {
        level notify("clear_waypoint_timed_reminder_" + index);

        if(getdvarint(@ "hash_4bc188e324733a72", 0)) {
          var_ab46179f350a7c69 = 0;
          var_b2f61d303f6c27b2 = utility::getStruct(var_939fda3d3c9d3f14[0], "targetname");

          foreach(circle in activity_instance.var_e2ea023d354f6c8c) {
            if(circle.origin[0] == var_b2f61d303f6c27b2.origin[0] && circle.origin[1] == var_b2f61d303f6c27b2.origin[1]) {
              var_ab46179f350a7c69 = 1;
              break;
            }
          }

          if(!var_ab46179f350a7c69) {
            activity_instance thread function_ac25755336ef7ba8(index, var_939fda3d3c9d3f14[0], var_939fda3d3c9d3f14[1]);
          }
        } else {
          activity_instance thread function_ac25755336ef7ba8(index, var_939fda3d3c9d3f14[0], var_939fda3d3c9d3f14[1]);
        }
      }

      wait 1;
    }

    countdown--;
    wait 0.1;
  }
}

function function_ac25755336ef7ba8(index, var_74549326f54e2114, var_411540b3ef5f673, timeout = 60, var_44febbeb0102da2c) {
  level endon("clear_waypoint_timed_reminder_" + index);
  activity_instance = self;
  msg = utility::waittill_notify_or_timeout_return(var_411540b3ef5f673, timeout);

  if(msg != "timeout") {
    return 1;
  }

  level notify(#"hash_6dbd3ff8ce575581", index);
  var_b2f61d303f6c27b2 = utility::getStruct(var_74549326f54e2114, "targetname");

  if(!isDefined(var_44febbeb0102da2c)) {
    var_44febbeb0102da2c = 1024;
  }

  if(isDefined(var_b2f61d303f6c27b2) && isDefined(var_b2f61d303f6c27b2.origin)) {
    if(getdvarint(@ "hash_4bc188e324733a72", 0)) {
      var_ab46179f350a7c69 = 0;

      foreach(circle in activity_instance.var_e2ea023d354f6c8c) {
        if(circle.origin[0] == var_b2f61d303f6c27b2.origin[0] && circle.origin[1] == var_b2f61d303f6c27b2.origin[1]) {
          var_ab46179f350a7c69 = 1;
          break;
        }
      }

      if(!var_ab46179f350a7c69) {
        obj_id = activity_instance ob_story_mission_utils::function_ab06e28322870f4(var_b2f61d303f6c27b2.origin, var_44febbeb0102da2c);
      }
    } else {
      obj_id = activity_instance ob_story_mission_utils::function_b9cb179f9577f32a(var_b2f61d303f6c27b2.origin);
    }

    var_cfaf904706cf725a = [obj_id, var_b2f61d303f6c27b2.origin];

    if(isDefined(level.var_25731c1d2290b64d)) {
      level.var_25731c1d2290b64d[level.var_25731c1d2290b64d.size] = var_cfaf904706cf725a;
    }

    if(isDefined(var_411540b3ef5f673)) {
      level utility::flag_wait(var_411540b3ef5f673);
    }

    if(getdvarint(@ "hash_4bc188e324733a72", 0)) {
      if(arraycontains(activity_instance.var_e2ea023d354f6c8c, obj_id)) {
        activity_instance ob_story_mission_utils::function_352aa3aab98a0618(obj_id);
      }

      return;
    }

    if(arraycontains(activity_instance.var_b8a81212f5cac515, obj_id)) {
      activity_instance ob_story_mission_utils::function_356faab252b1720a(obj_id);
    }
  }
}

function function_919aa7fa81425c5d(var_47590d421dca3ce9, var_350081e54157f2d8, var_44febbeb0102da2c) {
  activity_instance = self;
  activity_instance utility::flag_wait("flag_aries_river_barge_first_flower_destroyed");
  msg = level utility::flag_wait_any_return("flg_jungle_root_1_dest", "flg_jungle_root_2_dest", "flg_jungle_root_3_dest");
  var_4cbc838dc15b8f1e = 1;

  switch (msg) {
    case #"hash_f484e1e1f6f1a32d":
      var_4cbc838dc15b8f1e = 2;
      break;
    case #"hash_6f55625cc5cb15e0":
      var_4cbc838dc15b8f1e = 3;
      break;
  }

  foreach(index, var_939fda3d3c9d3f14 in var_350081e54157f2d8) {
    if(index == var_4cbc838dc15b8f1e) {
      continue;
    }

    if(index != var_47590d421dca3ce9) {
      var_b2f61d303f6c27b2 = utility::getStruct(var_939fda3d3c9d3f14[0], "targetname");
      obj_id = activity_instance ob_story_mission_utils::function_ab06e28322870f4(var_b2f61d303f6c27b2.origin, var_44febbeb0102da2c);
      activity_instance thread function_f1c6a24611d4e903(var_b2f61d303f6c27b2, obj_id, var_939fda3d3c9d3f14[1]);
    }
  }
}

function function_f1c6a24611d4e903(var_b2f61d303f6c27b2, obj_id, var_411540b3ef5f673) {
  activity_instance = self;
  var_cfaf904706cf725a = [obj_id, var_b2f61d303f6c27b2.origin];

  if(isDefined(level.var_25731c1d2290b64d)) {
    level.var_25731c1d2290b64d[level.var_25731c1d2290b64d.size] = var_cfaf904706cf725a;
  }

  if(isDefined(var_411540b3ef5f673)) {
    level utility::flag_wait(var_411540b3ef5f673);
  }

  if(arraycontains(activity_instance.var_e2ea023d354f6c8c, obj_id)) {
    activity_instance ob_story_mission_utils::function_352aa3aab98a0618(obj_id);
  }
}

function function_f4739c897a182338() {}

function function_f8c9d6d233d0859b(var_ba00f865f65dd902, endonflag) {
  self endon(endonflag);
  var_f0f5992896ac4854 = getnoentvolumearray(var_ba00f865f65dd902, #targetname);

  foreach(var_449261406131f38e in var_f0f5992896ac4854) {
    var_449261406131f38e childthread function_5ca4b75ff2a9155();
  }

  if(!isDefined(level.var_2985432051e64d71)) {
    function_48e7ae5855bc8be3();
  }
}

function function_48e7ae5855bc8be3() {
  utility::add_fx("blood_waterfall_drops", "vfx_sat_mp_ob_aries_container_stream_cam_01");
  level.var_2985432051e64d71 = 1;
}

function function_5ca4b75ff2a9155() {
  self notify(#"hash_3b7bd0a845243484");
  self endon(#"hash_3b7bd0a845243484");
  self.affected_players = [];

  while(true) {
    self waittill(#"trigger", triggerer);

    if(!arraycontains(self.affected_players, triggerer)) {
      triggerer thread function_ff928707a246ee64(self);
      self.affected_players[self.affected_players.size] = triggerer;
    }
  }
}

function function_ff928707a246ee64(e_trigger) {
  self endon(#"death_or_disconnect");
  playfxontagforclients(utility::getfx("blood_waterfall_drops"), self, "j_head", self);

  while(self istouching(e_trigger)) {
    if(isPlayer(self)) {
      if(player::isinlaststand(self)) {
        self dodamage(1, self.origin, self, self);
      } else {
        self dodamage(1, self.origin, self, self);
      }

      wait 1;
    }
  }

  if(isDefined(self)) {
    stopfxontagforclients(utility::getfx("blood_waterfall_drops"), self, "j_head", self);
    e_trigger.affected_players = arrayremove(e_trigger.affected_players, self);
  }
}

function function_bbd9c28acb804ec6() {
  if(!utility::flag("flag_bloodpool_revive_respawn")) {
    callback::add(#"player_spawned", &function_a12440d9d4452ecf);
    callback::add(#"player_connect", &function_a12440d9d4452ecf);
    callback::add(#"hash_cc06eb1d45f33a0c", &function_a12440d9d4452ecf);
    utility::flag_set("flag_bloodpool_revive_respawn");
  }

  foreach(player in level.players) {
    player thread function_a12440d9d4452ecf();
  }
}

function function_a12440d9d4452ecf(params) {
  self notify(#"hash_4b0b5ac2a00a8275");
  self endon(#"hash_4b0b5ac2a00a8275");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");

  while(!utility::flag("aries_boss_phasethree_complete") && isalive(self)) {
    if(player::isinlaststand(self)) {
      if(isalive(self) && self isswimming()) {
        self dodamage(1, self.origin, self, self);
        var_35cdf9ef4b631fa3 = ob_gametype_story_mission::function_bdac21d30de781da();

        if(var_35cdf9ef4b631fa3) {
          self kill();
          break;
        }
      }

      wait 1;
    }

    if(isalive(self) && self isswimming()) {
      self dodamage(1, self.origin, self, self);
      wait 1;
      continue;
    }

    if(isalive(self) && utility::ispointinwater(self.origin)) {
      self dodamage(2, self.origin, self, self);
      wait 1;
      continue;
    }

    waitframe();
  }
}

function function_1b7a841bdb83fe4f(var_5218005126d0fc93, var_d04a46347a2f2698, var_171ccbf6191b59be, var_6844ef293eb57b9d, var_17e53713cad723bb, var_363b900e5a82c1f0) {
  utility::flag_wait("scriptables_ready");

  if(isDefined(var_171ccbf6191b59be)) {
    utility::flag_wait(var_171ccbf6191b59be);
  }

  if(isDefined(var_17e53713cad723bb)) {
    wait var_17e53713cad723bb;
  }

  var_c795db181976af48 = getentitylessscriptablearray(var_5218005126d0fc93, "script_noteworthy")[0];
  waitframe();
  var_c795db181976af48 setscriptablepartstate("VFX", "visible");

  if(isDefined(var_363b900e5a82c1f0)) {
    utility::flag_set(var_363b900e5a82c1f0);
  }

  if(isDefined(var_d04a46347a2f2698)) {
    thread function_f8c9d6d233d0859b(var_d04a46347a2f2698, "flag_aries_nightmare_tower_water_level_90");
  }

  if(isDefined(var_6844ef293eb57b9d)) {
    utility::flag_wait(var_6844ef293eb57b9d);
    var_c795db181976af48 setscriptablepartstate("VFX", "hidden");
  }
}

function function_e28a5c3e044c9723(var_d7effdc33bc90314, cleanup_flag, var_171ccbf6191b59be, var_17e53713cad723bb) {
  utility::flag_wait("scriptables_ready");

  if(isDefined(var_171ccbf6191b59be)) {
    utility::flag_wait(var_171ccbf6191b59be);
  }

  if(isDefined(var_17e53713cad723bb)) {
    wait var_17e53713cad723bb;
  }

  var_c795db181976af48 = getentitylessscriptablearray(var_d7effdc33bc90314, "script_noteworthy")[0];
  waitframe();
  var_c795db181976af48 setscriptablepartstate("VFX", "visible");
  utility::flag_wait(cleanup_flag);
  var_c795db181976af48 delete();
}

function function_6511bc8f9e1a50bd() {}

function function_175d857137d0e7f6(scale) {
  switch (scale) {
    case #"hash_2daf318af0c70342":
      earthquake(0.8, 1.25, self.origin, 256);
      playrumbleonposition("artillery_rumble_light", self.origin);
      break;
    case #"hash_a140edb8b517af03":
      earthquake(0.75, 0.8, self.origin, 256);
      playrumbleonposition("artillery_rumble_light", self.origin);
      break;
    case #"hash_c71b112fe04823d6":
      earthquake(0.4, 0.6, self.origin, 256);
      playrumbleonposition("artillery_rumble_light", self.origin);
      break;
    case #"hash_29ed96c0ae9b5ce":
      earthquake(0.3, 0.5, self.origin, 256);
      playrumbleonposition("artillery_rumble_light", self.origin);
      break;
    case #"hash_4ee5dd8d108f25e6":
      earthquake(0.4, 1.75, self.origin, 256);
      playrumbleonposition("artillery_rumble_light", self.origin);
      break;
  }
}

function private function_8bdb68aaf251cce0(duration) {
  vision_utility::function_89d3efe42060754c("ac130_flir_glitch", 0.25);
  wait duration;
  vision_utility::function_6cb9d8e0202ee81("ac130_flir_glitch", 0.5);
}