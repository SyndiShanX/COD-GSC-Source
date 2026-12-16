/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b7c8e0cff0fc00b.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_17ecb46df92fab1;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1b56c93663a131b8;
#using script_208a12cbcccbfa63;
#using script_2304453c69e996e2;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2ac9beb1e2a3768f;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_33603468db56cdce;
#using script_37e87851cbfac2fa;
#using script_3edd59d0d3fc3262;
#using script_48f5e14d6e16ff6;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\mp\ob\ob_dialogue_util.gsc;
#using script_5fc1b76d5342bc8c;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6e05fdc2c6f5fa06;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using script_72c560c01b74f3db;
#using script_7e49e414c2648d6f;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\anim\dialogue;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\coop;
#using scripts\mp\damage;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\ob;
#using scripts\mp\supers;

#namespace namespace_540023a270ef62cb;

function private autoexec __init__system__() {
  system::register(#"hash_7463417eb256869c", undefined, &function_4ef3958572506f62, undefined);
}

function function_663a9214e7a9c323() {}

function function_4ef3958572506f62() {
  if(getdvarint(@ "hash_9ad1a78e20721590", 0)) {
    return;
  }

  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    level thread function_41218573819f074();
    return;
  }

  level thread function_c9864c0b3c564bd();
  level._effect["vfx_elec_water"] = loadfxasset("vfx_iw9_cp_raid_elec_water");
  level._effect["vfx_elec_water_2"] = loadfxasset("vfx_iw9_cp_raid_elec_water_3");
  level._effect["vfx_elec_water_sparks"] = loadfxasset("vfx_iw9_cp_raid_elec_trail_ch2");
  level._effect["pisces_vtol_explode_main"] = loadfxasset("vfx_sat_sco_avalon_vtol_exp_main");
  level._effect["pisces_vtol_fire_trail"] = loadfxasset("vfx_sat_sco_avalon_vtol_fire_trail_1");
  level._effect["pisces_vtol_explode_air"] = loadfxasset("vfx_sat_sco_avalon_vtol_exp_air_1");
  level.var_e8b5678fe382b3ac = [];
  level.var_baf3b665e28bce57 = 1;
  scriptable::scriptable_addnotifycallback("ability_case_state_change", &function_ee0579948a338b1a);
}

function function_c9864c0b3c564bd() {
  level.var_42dab0e41aeeb067 = [];
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_bb0c82391491555d);
  level callback::add(#"hash_cef9136f9b434dc1", &function_7d5290dfb2582f13);
  level callback::add(#"player_spawned", &function_8a74cafc16e0c542);
  utility::flag_wait("scriptables_ready");
  function_2e86da631ead8ee1();
  function_b18632f820a11b25();
  function_87d62526f51fb63f();
  function_49622030a917b349();
  function_2737af6d9a94052();
  function_bdc9f4f16f3987e9();
  function_adb1ed0b6b408118();
  function_6123ce4de86c67d5();
  function_ce1fa3e69da93516();
  function_75e3baac617340d2();
  function_f897056e682d7315();
  function_538a561de3ad7815();
  level thread function_c44869e2149fa994();
  level thread function_89902426bec207e1();
  level thread pisces_clifftown_VTOL_flyover();
  level thread function_f49b36c86fb00e12();
  level thread function_fdf8f2e1991a6ff5();
  level thread function_dd871c48c6386112();
  level utility::flag_set("flag_pisces_setup_complete");
}

function function_bb0c82391491555d(params) {
  player = self;
  var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[player.sessionsquadid];

  if(!isDefined(var_1c4d0a52b5056c8e) || var_1c4d0a52b5056c8e.var_5ebd07c7dc9fa2ed) {
    var_1c4d0a52b5056c8e = {};
    var_1c4d0a52b5056c8e.team = player.team;
    var_1c4d0a52b5056c8e.sessionsquadid = player.sessionsquadid;
    level.var_42dab0e41aeeb067[player.sessionsquadid] = var_1c4d0a52b5056c8e;
    level thread function_3c8d2d507ecb5b3c(var_1c4d0a52b5056c8e);
  } else if(var_1c4d0a52b5056c8e.is_active) {
    index = 0;

    if(var_1c4d0a52b5056c8e.step_index >= 4) {
      index = 1;
    }

    function_1d8ad54c0bea3c4e(player, index);
    function_b0c7903dfc15bb55(var_1c4d0a52b5056c8e, player);
  }

  if(level.pisces_karma_grotto_interact) {
    level.pisces_karma_grotto_interact disablescriptableplayeruse(player);
  }

  player endon(#"disconnect");

  while(getbuildversion() != "SHIP") {
    player waittill(#"hash_1b6b9613636daa6a");
    var_1c4d0a52b5056c8e notify(#"reset");
    waitframe();
    logstring("[Pisces] Restarting for squad ", player.sessionsquadid, " since progress was reset for ", player.name);

    if(player == (squad_utility::getsquadleader(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid) ?? player)) {
      level thread function_3c8d2d507ecb5b3c(var_1c4d0a52b5056c8e);
    }
  }
}

function function_7d5290dfb2582f13(params) {
  player = self;
  player skydive_setbasejumpingstatus(1);
  player skydive_setdeploymentstatus(1);
  var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[player.sessionsquadid];

  if(!isDefined(var_1c4d0a52b5056c8e) || var_1c4d0a52b5056c8e.var_5ebd07c7dc9fa2ed) {
    return;
  }

  squadid = player.sessionsquadid;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(player.team, player.sessionsquadid);
  var_8bce69548a26d3ea = !isDefined(var_64bb57aa2d6e8b35);

  if(var_8bce69548a26d3ea) {
    logstring("[Pisces] Resetting for squad ", player.sessionsquadid, " since all players left the match.");

    if(level.var_e8b5678fe382b3ac.size == getdvarint(@ "hash_6847c8b8e2d37034", 1)) {
      level.var_baf3b665e28bce57 = 1;
    }

    if(level.var_de6a242a96a279bc && getdvarint(@ "hash_9cb2755bbb6da0b2", 0) && getdvarint(@ "hash_6149ef707a7b137", 1)) {
      var_8c1044faff0259f3 = teams::getsquaddata(level.var_7818cf10fa7a4869, level.var_273627368f60a1ff);

      if(var_8c1044faff0259f3.players.size > 0) {
        var_8c1044faff0259f3.players[0] function_679f8fb01354adca();
        logstring("[Pisces] Wiping the matchmaking objective for squad " + level.var_273627368f60a1ff + " due to a squad leaving");
      }

      level.var_de6a242a96a279bc = undefined;
    }

    level.var_e8b5678fe382b3ac[squadid] = undefined;
    var_1c4d0a52b5056c8e notify(#"reset");
    function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
    var_1c4d0a52b5056c8e.var_5ebd07c7dc9fa2ed = 1;
    waitframe();

    if(var_1c4d0a52b5056c8e.var_5ebd07c7dc9fa2ed) {
      level.var_42dab0e41aeeb067[squadid] = undefined;
    }
  }
}

function function_8a74cafc16e0c542(params) {
  var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[self.sessionsquadid];

  if(!isDefined(var_1c4d0a52b5056c8e) || var_1c4d0a52b5056c8e.var_5ebd07c7dc9fa2ed) {
    return;
  }

  if(isDefined(var_1c4d0a52b5056c8e.step_index)) {
    if(var_1c4d0a52b5056c8e.step_index < 4) {
      self skydive_setbasejumpingstatus(0);
      self skydive_setdeploymentstatus(0);
    }
  }
}

function private function_b18632f820a11b25() {
  if(!isDefined(var_ee9333ff26fb81ef)) {
    var_ee9333ff26fb81ef = [];
  }

  var_ee9333ff26fb81ef = namespace_b5d6686c7416637::function_a315cc5d1dee425a("e_cover_pisces");
  waitframe();
  function_159e8a05250bbaad();
}

function private function_159e8a05250bbaad() {
  namespace_20068dc888f24d36::function_32cfd42b1e17145d("e_covernode_pisces");
}

function private function_87d62526f51fb63f() {
  pisces_clifftown_grotto_no_sight = getEnt("pisces_clifftown_grotto_no_sight", #targetname);

  if(pisces_clifftown_grotto_no_sight) {
    pisces_clifftown_grotto_no_sight show();
  }
}

function private function_49622030a917b349() {
  var_2dacb2f84d565515 = utility::getStructArray("s_pisces_turret", "targetname");
  level thread namespace_b5d6686c7416637::function_fc6e58e10547459b(var_2dacb2f84d565515);
}

function private function_2737af6d9a94052() {
  var_91e77627e4a7d6b4 = utility::getStructArray("s_pisces_mines", "targetname");

  if(var_91e77627e4a7d6b4) {
    var_b564d06c6abe9c09 = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();

    foreach(var_14a76cb6a80e2177 in var_91e77627e4a7d6b4) {
      namespace_b5d6686c7416637::function_9e645c16d9c070a7(var_14a76cb6a80e2177.origin, undefined, var_b564d06c6abe9c09, undefined, var_14a76cb6a80e2177.angles, 1);
    }
  }
}

function private function_bdc9f4f16f3987e9() {
  if(!level.var_c63da770f8512d0e) {
    level.var_c63da770f8512d0e = spawnStruct();
    var_26ad585bf3f8d930 = getscriptbundle(%"hash_7bda32f7fddc378b");
    var_d5dea03251ea138b = utility::getStructArray("pisces_intro_drone");

    foreach(var_d9f255374a7007c0 in var_d5dea03251ea138b) {
      var_bfe4c4a479c00465 = region_difficulty_manager::function_e95a73996d4d3229(var_d9f255374a7007c0.origin);
      spawn_options = {
        #var_56650dc2c7bb34db: 1, #var_ab7bc43443a29388: 1, #var_1b31c832a6f16282: 1, #respawn_on_death: 1, #spawn_angles: var_d9f255374a7007c0.angles, #difficulty_region: var_bfe4c4a479c00465, #var_2858c1d9ffae3f84: var_26ad585bf3f8d930.var_2858c1d9ffae3f84, #goal: #"surveying", #var_2e324f70088600b3: 0, #canmove: 1, #spawnpos: var_d9f255374a7007c0.origin, #enableaimassist: 1, #candamage: 1
      };
      level.var_c63da770f8512d0e spawn_drone(self, 0, 1, spawn_options);
    }
  }
}

function private function_f897056e682d7315() {
  namespace_299913de46d0a77::function_e6799e9a19df2365("s_pisces_caches");
  namespace_299913de46d0a77::function_e6799e9a19df2365("pisces_aquaduct_weapon_cache");
}

function private function_adb1ed0b6b408118() {
  var_6785510e32c1719b = getnoentvolumearray("pisces_step_02_electric_pool_trigger", #targetname)[0];
  electric_switch = getentitylessscriptablearray("sat_ob_pisces_elec_water_switch", #targetname)[0];

  if(!var_6785510e32c1719b) {
    return;
  }

  var_531da998eb836b5e = {};
  var_531da998eb836b5e.trigger_radius = 500;
  var_531da998eb836b5e.var_940c9c31c2951824 = 11.5;
  var_531da998eb836b5e.var_b3c4f79b8c302cda = 10;
  var_531da998eb836b5e.var_97e2aacbf618e289 = 14;
  var_531da998eb836b5e.trigger = var_6785510e32c1719b;
  var_531da998eb836b5e.var_dfbe1f8eaf30d30a = 35;
  var_531da998eb836b5e.var_c50975df917250a5 = utility::function_b7f3d374aa10aa51("sat_ob_pisces_elec_water_particles", "targetname", var_531da998eb836b5e.trigger.origin, var_531da998eb836b5e.trigger_radius);

  if(electric_switch) {
    electric_switch utility::function_7c10ea82c1e305b8("electrical_box", "on");
    electric_switch utility::function_7c10ea82c1e305b8("electrical_sparks", "on");
    electric_switch.interact = interaction::function_2558ae94964fd952(electric_switch, &function_99c1974c4ccbbe06);
    electric_switch.var_531da998eb836b5e = var_531da998eb836b5e;
    var_531da998eb836b5e.electric_switch = electric_switch;
  }

  var_531da998eb836b5e thread function_ee55d35a02139f0e();
}

function private function_ce1fa3e69da93516() {
  structs = utility::getStructArray("pisces_objective_location", "targetname");

  foreach(struct in structs) {
    radius = struct.radius ?? 1000;
    function_1c4c7ef874191be2("pisces_objective_location", struct.origin, radius, 1);
  }
}

function private function_6123ce4de86c67d5() {
  var_da0cdf525631a913 = utility::getStruct("pisces_step_02_supply_drop", "targetname");

  if(var_da0cdf525631a913) {
    level.var_73a4e0b3bc183e6c = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_da0cdf525631a913.origin, "super_mega_jump", undefined, #"tactical", var_da0cdf525631a913.angles);
    namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(level.var_73a4e0b3bc183e6c);
    function_1c4c7ef874191be2("pisces_supply_crate", var_da0cdf525631a913.origin, 1500, 1);
  }

  var_da0cdf525631a913 = utility::getStruct("pisces_step_03_vtol_ability_crate", "targetname");

  if(var_da0cdf525631a913) {
    level.var_ddc663badcb8aef = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_da0cdf525631a913.origin, "super_war_machine", undefined, #"default", var_da0cdf525631a913.angles);
    namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(level.var_ddc663badcb8aef);
  }
}

function function_2e86da631ead8ee1() {
  scriptables = getentitylessscriptablearray("sat_ob_activity_pisces_interact", #targetname);

  foreach(scriptable in scriptables) {
    scriptable setscriptablepartstate("model", "visible");
    scriptable setscriptablepartstate("interact", "usable");
    interaction::function_2558ae94964fd952(scriptable, &function_a792da7e2418f4a4);
    scriptable function_7653c765b6c7b815();
  }

  var_5746360f9a4a512a = utility::getStructArray("pisces_step_02_center_struct", "targetname");

  foreach(struct in var_5746360f9a4a512a) {
    if(!isDefined(struct.ents)) {
      struct.ents = [];
    }

    linked_structs = struct utility::get_linked_structs();

    foreach(var_fc61cf2c5f42a5b1 in linked_structs) {
      ent = spawn("script_model", var_fc61cf2c5f42a5b1.origin);
      ent.angles = var_fc61cf2c5f42a5b1.angles;
      ent.script_noteworthy = var_fc61cf2c5f42a5b1.script_noteworthy;
      ent.target = var_fc61cf2c5f42a5b1.target;
      ent setModel(var_fc61cf2c5f42a5b1.targetname);
      ent setscriptablepartstate("interact", "usable");
      instance = ent getlinkedscriptableinstance();
      interaction::function_2558ae94964fd952(instance, &function_a792da7e2418f4a4);
      ent function_7653c765b6c7b815();
      ent.var_5ac2b33a07d16f6a = [];

      if(var_fc61cf2c5f42a5b1.script_noteworthy != "sat_ob_activity_pisces_step_02_c_interact") {
        struct.ents[struct.ents.size] = ent;
        continue;
      }

      struct.var_66b824837ea099fb = ent;
    }
  }

  Karma = getentitylessscriptablearray("sat_ob_activity_pisces_step_01_interact", #script_noteworthy)[0];

  if(Karma) {
    Karma setscriptablepartstate("model", "hidden");
  }

  interact_struct = utility::getStruct("pisces_karma_grotto_interact", "targetname");

  if(interact_struct) {
    level.pisces_karma_grotto_interact = spawnscriptable("sat_ob_pisces_karma_grotto_interact", interact_struct.origin, interact_struct.angles);
    level.pisces_karma_grotto_interact setscriptablepartstate("main", "usable");
    interaction::function_2558ae94964fd952(level.pisces_karma_grotto_interact, &function_16dc6a5c6987fdf5);
    level.pisces_karma_grotto_interact disableplayeruseforallplayers();
  }
}

function function_a792da7e2418f4a4(player) {
  scriptable = self;

  if(!isPlayer(player)) {
    return;
  }

  if(player.inlaststand || !isalive(player)) {
    return;
  }

  if(player isgestureplaying() && player isswimming()) {
    var_5a1e1f6b26508bfe = 1;
  }

  if(!var_5a1e1f6b26508bfe && (player isreloading() || player isgestureplaying())) {
    return;
  }

  logstring("Pisces interact: " + scriptable.script_noteworthy + " used by player: " + player.name);
  scriptable disablescriptableplayeruse(player);
  var_fab006cdb4f6e516 = 1;
  var_8f62e542ba7dba29 = 3;

  if(scriptable.type == "nexus_activity_joiner_pisces_intro") {
    script_noteworthy = "pisces_karma_grotto_interact";
  } else {
    script_noteworthy = scriptable.script_noteworthy;

    if(!script_noteworthy) {
      script_noteworthy = scriptable.entity.script_noteworthy;
    }

    var_934d312b6b220a2f = 0;

    switch (script_noteworthy) {
      case #"hash_8165cb3f2f48c51d":
        break;
      case #"hash_7e3a76ee1fcd5db4":
      case #"hash_e7e907978962c85a":
      case #"hash_fc276f8305c0a2a1":
        scriptable enablescriptableplayeruse(player);
        thread function_634b729cb42f9dec(player, var_8f62e542ba7dba29);
        var_c587846fa29c1cde = !var_5a1e1f6b26508bfe;
        var_aa3b45fbb7a96b1f = !var_5a1e1f6b26508bfe;
        var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, var_8f62e542ba7dba29, undefined, var_c587846fa29c1cde, 1, var_aa3b45fbb7a96b1f, -1, "ClinkInteractions", 0);
        self notify(var_fab006cdb4f6e516 ? "pisces_step_02_interact_success" : "pisces_step_02_interact_failure");

        if(var_fab006cdb4f6e516) {
          scriptable disablescriptableplayeruse(player);
        }

        break;
      case #"hash_bc185e1cf05f46b3":
        break;
      case #"hash_5d797e3eaed21834":
        break;
      case #"hash_db6676d394c55d21":
        break;
      case #"hash_c7280ee8186782da":
        break;
    }
  }

  if(var_fab006cdb4f6e516) {
    scriptable function_76f427bbe3484a74(player, script_noteworthy);
    return;
  }

  scriptable enablescriptableplayeruse(player);
}

function function_75e3baac617340d2() {
  utility::flag_wait("flag_bridge_setup_complete");

  if(level.var_76cc75e86aa86cd9.var_ee7ffc4da903f21d) {
    foreach(var_a7964317c85f0a1c in level.var_76cc75e86aa86cd9.var_ee7ffc4da903f21d) {
      var_a7964317c85f0a1c notify(#"activate");
    }
  }
}

function function_fdf8f2e1991a6ff5() {
  scene_struct = utility::getStruct("tag_align_pisces_karma_intro", "targetname");

  if(!scene_struct) {
    scene_struct = {
      #angles: (0, 0, 0), #origin: (40457, 9068, 24)
    };
  }

  scene_struct scene::set_scriptbundle("scene_sat_cin_pisces_grotto_intro");
  level.var_ae500c3812a9a20d = scene_struct;
  level.var_38eddc0810f2edd1 = getEnt("e_pisces_grotto_grunt", "targetname");

  if(isDefined(level.var_38eddc0810f2edd1)) {
    level.var_38eddc0810f2edd1 hide();
  }

  level.var_ae500c3812a9a20d thread scene::play(undefined, "intro_idle");

  while(true) {
    level thread function_a16931d951559244();
    level utility::flag_wait("flag_pisces_karma_scene_idle");

    while(function_3c221702385e1058(level.var_ae500c3812a9a20d)) {
      wait 2;
    }

    level utility::flag_clear("flag_pisces_karma_scene_play");
    level utility::flag_clear("flag_pisces_karma_scene_idle");
    level utility::flag_clear("FLAG_PISCES_KARMA_SCENE_GREET");
    level utility::flag_clear("pisces_karma_scene_starts");
    level utility::flag_clear("pisces_grotto_nag_done");
    level utility::flag_set("pisces_karma_scene_done");
  }
}

function function_3c221702385e1058(scene_struct) {
  players = getplayersinradius(scene_struct.origin, 7500);

  if(players.size > 0) {
    return true;
  }

  return false;
}

function function_a16931d951559244() {
  level endon(#"game_ended");
  triggers = getnoentvolumearray("trig_clifftown_grotto_pisces_karma_scene", #targetname);
  var_8bd0540868191f69 = getnoentvolumearray("trig_clifftown_grotto_pisces_karma_greet", #targetname);

  foreach(trigger in triggers) {
    level childthread function_77d6a476079a3f11(trigger);
  }

  foreach(trigger in var_8bd0540868191f69) {
    level childthread function_656270c844112e4e(trigger);
  }

  childthread function_c043d18fe48a75a1();
  level utility::flag_wait("flag_pisces_karma_scene_play");

  if(utility::flag("pisces_karma_scene_done")) {
    level utility::flag_set("pisces_karma_scene_starts");
    level utility::flag_set("flag_pisces_karma_scene_idle");
    return;
  }

  var_5a42889ed017d469 = level.var_ae500c3812a9a20d scene::function_b3c7b792a7a154fa("intro");
  level.var_ae500c3812a9a20d thread scene::play(undefined, ["intro"]);
  level utility::flag_set("pisces_karma_scene_starts");
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_remove_weapon", "enemy01");
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_kill_enemy", "enemy01");
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_karma_intro_done", "enemy01");
  waitframe();
  enemy_weapon = level.var_ae500c3812a9a20d scene::get_entity("enemy_weap");
  enemy_weapon show();
  var_bb050f54ac7287bc = level.var_ae500c3812a9a20d scene::get_entity("karma");
  var_bb050f54ac7287bc.team = level.players[0].team;
  var_21990f3a01528af0 = level.var_ae500c3812a9a20d scene::get_entity("enemy01");
  var_21990f3a01528af0.team = "team_hundred_ninety";
  level notify(#"hash_323ddea58a826636", undefined, [var_bb050f54ac7287bc]);
  level waittill(#"note_remove_weapon");
  enemy_weapon hide();
  level waittill(#"note_kill_enemy");
  level.var_38eddc0810f2edd1 show();
  var_21990f3a01528af0.var_2fc3a5fb762afb6e = 1;
  level notify(#"hash_323ddea58a826636", var_21990f3a01528af0.team, [var_21990f3a01528af0]);
  level waittill(#"note_karma_intro_done");
  level.var_ae500c3812a9a20d thread function_9ef3db92942fc15a();
}

function function_98b8377f563622d7(var_1c4d0a52b5056c8e) {
  level utility::flag_wait("FLAG_PISCES_KARMA_SCENE_GREET");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_good_to_see", "karma");
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_end_of_greet", "karma");
  level waittill(#"note_good_to_see");
  overlord::playevent("pisces_grotto_karma_good_to_see_you_again_section", var_64bb57aa2d6e8b35.players);
  level waittill(#"note_end_of_greet");
}

function function_e2050c685b9c32a(var_1c4d0a52b5056c8e) {
  level utility::flag_wait("flag_pisces_karma_scene_play");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_gah", "karma");
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_aarg", "karma");
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_too_close", "karma");
  level waittill(#"note_gah");
  overlord::playevent("pisces_grotto_karma_gahhhh", var_64bb57aa2d6e8b35.players);
  level waittill(#"note_aarg");
  overlord::playevent("pisces_grotto_karma_aaargh", var_64bb57aa2d6e8b35.players);
  level waittill(#"note_too_close");
  overlord::playevent("pisces_grotto_karma_too_close_for_comfort", var_64bb57aa2d6e8b35.players);
}

function function_2fb8b2e83aba6939(var_1c4d0a52b5056c8e) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  wait 0.5;
  overlord::playevent("pisces_grotto_5050_so_whats_next", var_64bb57aa2d6e8b35.players);
  wait 2;
  overlord::playevent("pisces_grotto_karma_we_need_to_extract_enough_biometric", var_64bb57aa2d6e8b35.players);
  wait 3;
  overlord::playevent("pisces_grotto_karma_then_we_search_for_our_insider", var_64bb57aa2d6e8b35.players);
  wait 3;
  overlord::playevent("pisces_grotto_harper_bunch_of_dead_assholes", var_64bb57aa2d6e8b35.players);
  wait 3;
  overlord::playevent("pisces_grotto_karma_not_those_bodies", var_64bb57aa2d6e8b35.players);
  wait 2;
  overlord::playevent("pisces_grotto_karma_identify_bodies_with_active_chips", var_64bb57aa2d6e8b35.players);
  wait 3;
  overlord::playevent("pisces_grotto_karma_I_marked_a_supply_cache", var_64bb57aa2d6e8b35.players);
  wait 3;
  overlord::playevent("pisces_grotto_karma_mission_tech_support", var_64bb57aa2d6e8b35.players);
  wait 2;
}

function function_d98f8f400a06ed36(var_1c4d0a52b5056c8e) {
  level utility::flag_wait("flag_pisces_karma_scene_idle");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  level.var_ae500c3812a9a20d scene::function_26e9262444e640fb(level, "note_let_me_know", "karma");
  level waittill(#"note_let_me_know");
  overlord::playevent("pisces_grotto_karma_let_me_know_when_you_want_to_go_over", var_64bb57aa2d6e8b35.players);
}

function function_9ef3db92942fc15a() {
  if(utility::flag("FLAG_PISCES_KARMA_SCENE_GREET")) {
    scene::play(undefined, ["greet"]);
    level utility::flag_set("flag_pisces_karma_scene_idle");
    scene::play(undefined, ["nag"]);
    thread scene::play(undefined, ["idle"]);
    return;
  }

  thread scene::play(undefined, ["idle"]);
  level utility::flag_wait("FLAG_PISCES_KARMA_SCENE_GREET");
  scene::play(undefined, ["greet"]);
  level utility::flag_set("flag_pisces_karma_scene_idle");
  scene::play(undefined, ["nag"]);
  thread scene::play(undefined, ["idle"]);
}

function function_c043d18fe48a75a1() {
  level endon(#"flag_pisces_karma_scene_play");
  var_fd77a099ca55759e = 6500;
  var_66c2994f1a023f86 = utility::getStruct("pisces_karma_location_los_check", "targetname");
  pisces_clifftown_grotto_no_sight = getEnt("pisces_clifftown_grotto_no_sight", #targetname);

  if(!var_66c2994f1a023f86) {
    return;
  }

  while(true) {
    nearbyplayers = getplayersinradius(var_66c2994f1a023f86.origin, var_fd77a099ca55759e);

    foreach(player in nearbyplayers) {
      playereye = player getEye();

      if(sighttracepassed(playereye, var_66c2994f1a023f86.origin, 0, player, pisces_clifftown_grotto_no_sight)) {
        level utility::flag_set("flag_pisces_karma_scene_play");
        return;
      }
    }

    wait 0.2;
  }
}

function function_656270c844112e4e(trigger) {
  level endon(#"FLAG_PISCES_KARMA_SCENE_GREET");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      break;
    }
  }

  level utility::flag_set("FLAG_PISCES_KARMA_SCENE_GREET");
}

function function_77d6a476079a3f11(trigger) {
  level endon(#"flag_pisces_karma_scene_play");

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      break;
    }
  }

  level utility::flag_set("flag_pisces_karma_scene_play");
}

function function_16dc6a5c6987fdf5(player) {
  interact = self;
  var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[player.sessionsquadid];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    interact disablescriptableplayeruse(player);
  }

  level.var_ae500c3812a9a20d thread scene::play(undefined, "idle02");
  var_1c4d0a52b5056c8e notify(#"pisces_intro_complete");
  level utility::flag_set("pisces_grotto_nag_done");
}

function function_53916b62ed131d79() {
  nearby_players = getplayersinradius(level.var_ae500c3812a9a20d.origin, 2000);

  foreach(player in nearby_players) {
    var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[player.sessionsquadid];
    var_1c4d0a52b5056c8e notify(#"hash_cbb4da60df685069");
  }
}

function function_2335067e0ab14d1c(interact, player) {
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

  if(var_950c5eed6692bff6.var_95187d00e551cc6 == "pisces_intro" && utility::flag("flag_pisces_karma_scene_idle")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"sat_ob_activities/pisces_talk", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_4f87d94daa17c4c0(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e waittill(#"hash_795becd5478c6c6b", index);

  if(var_1c4d0a52b5056c8e.is_active) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
    var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");

    foreach(player in var_64bb57aa2d6e8b35.players) {
      function_1d8ad54c0bea3c4e(player, index);
    }
  }
}

function function_1d8ad54c0bea3c4e(player, index = 0) {
  player ob_story_mission_utils::function_3b9c5aa009cba304("classtable_sat_ob_pisces", index, 1);
}

function private function_c478da8c43bbf419(var_af5389431d8e0581) {
  scriptables = getentitylessscriptablearray(var_af5389431d8e0581, #script_noteworthy);
  scriptables = arrayrandomize(scriptables);
  scriptable = scriptables[0];
  return scriptable.origin;
}

function function_8d8ed554cd1270d3() {
  var_683ab305177fad0c = getscriptablearray("sat_ob_activity_pisces_explosives_vtol", #targetname);

  foreach(explosive in var_683ab305177fad0c) {
    explosive setscriptablepartstate("base", "healthy");
  }
}

function function_41218573819f074() {
  utility::flag_set("mp_sat_avalon_q4_ob_activity_pisces_water_treatment_cs");
  level thread function_cde9bb0c8e31aab2();
  utility::flag_wait("scriptables_ready");
  var_683ab305177fad0c = getentitylessscriptablearray("sat_ob_activity_pisces_explosives_vtol", #targetname);
  var_34ae181729ff13f2 = getentitylessscriptablearray("sat_ob_activity_pisces_explosives_wtp", #targetname);

  foreach(explosive in var_683ab305177fad0c) {
    explosive setscriptablepartstate("base", "hide");
  }

  foreach(explosive in var_34ae181729ff13f2) {
    explosive setscriptablepartstate("base", "hide");
  }

  pisces_clifftown_grotto_no_sight = getEnt("pisces_clifftown_grotto_no_sight", #targetname);

  if(pisces_clifftown_grotto_no_sight) {
    pisces_clifftown_grotto_no_sight delete();
  }
}

function private function_dfd1eb35a9c5c983(squad) {
  if(snd::issquad(squad)) {
    range = squad.snd.var_58c2c8ddfe3e4712 ?? 2362.2;
    var_ce294a7649afea08 = [];
    var_71fb0c81864f5043 = [];

    foreach(player in squad.players) {
      var_4d5ae7fc5f30fc6b = getaiarrayinradius(player.origin, range);
      var_ce294a7649afea08 = arraycombineunique(var_ce294a7649afea08, var_4d5ae7fc5f30fc6b);
    }

    foreach(ent in var_ce294a7649afea08) {
      if(isent(ent.enemy) && arraycontains(squad.players, ent.enemy)) {
        var_71fb0c81864f5043[var_71fb0c81864f5043.size] = ent;
      }
    }

    if(var_71fb0c81864f5043.size > 0) {
      return true;
    }
  }

  return false;
}

function private function_9670440381c97760(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_a_lp", 1, 90, 10, 14, 14);
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_a_lp", 1, 95, 2, 15, 15);
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function private function_8397f8fc5f0428d(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_e_lp", 1, 138, 0, 8, 16);
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_f_lp", 1, 120, 4, 16, 16);
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function private function_1fcae79b9b18b523(mission) {
  level endon(#"game_ended");
  self notify(#"hash_4af71167c6580aaa");
  self endon(#"hash_4af71167c6580aaa");
  mission endon(#"reset");
  squad = self;
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["pisces_intro", "pisces_step_01", "pisces_step_02", "pisces_step_02_supply_drop", "pisces_step_03", "pisces_step_06", "ob_pisces_step_juggerbot"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  mission waittill(#"hash_795becd5478c6c6b");
  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));
  snd::init_obj(squad);

  switch (var_950c5eed6692bff6.var_95187d00e551cc6) {
    case #"hash_a64028d5a86dcd5d":
    default:
      utility::flag_wait("ob_infil_completed");
      mission waittill(#"hash_21e54bde83f2bc82");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "underscore_oneshots_a");
      trigger_radius = spawn("trigger_radius", (43198, 8000, -280), 0, 6400, 1800);
      trigger_radius snd::function_6586ce2a43bdd77e(squad);
      trigger_radius delete();
      trigger_radius = undefined;
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_8397f8fc5f0428d, 2, 3);
      mission waittill(#"pisces_step_01_karma_regroup");
      level waittill(#"note_remove_weapon");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      mission waittill(#"pisces_intro_complete");
    case #"hash_3f1080d5a9f3e0ff":
      squad.snd.var_58c2c8ddfe3e4712 = 3149.61;
      squad.snd.var_35c267332123d366 = &function_dfd1eb35a9c5c983;
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_9670440381c97760, 2, 3);
      mission waittill(#"pisces_step_01_weapon_cache");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
    case #"hash_3f1081d5a9f3e292":
      trigger_radius = spawn("trigger_radius", (44154, -11967, -320), 0, 5600, 1800);
      trigger_radius snd::function_6586ce2a43bdd77e(squad);
      trigger_radius delete();
      trigger_radius = undefined;
      squad.snd.var_58c2c8ddfe3e4712 = 3149.61;
      squad.snd.var_35c267332123d366 = &function_dfd1eb35a9c5c983;
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_restricted_area_e_lp");
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_8397f8fc5f0428d, 2, 3);
      mission waittill(#"hash_2b6c460c1d79aff4");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      squad.snd.var_35c267332123d366 = undefined;
    case #"hash_61455ecfd1430970":
      while(!isDefined(level.var_73a4e0b3bc183e6c)) {
        waitframe();
      }

      level.var_73a4e0b3bc183e6c waittill(#"hash_1654571e780f94b6");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_contract_accept_e");
    case #"hash_3f1082d5a9f3e425":
      while(!isDefined(level.var_c8edf8be9ed4eda1)) {
        waitframe();
      }

      var_1d57e6a36b8a76c = level.var_c8edf8be9ed4eda1;
      var_1d57e6a36b8a76c waittill(#"hash_6ee03989669684f4");
      wait 2;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_d_lp", 5, 115, 1, 16, 32);
      var_78c027bc6805170 = snd::play("veh_sat_mil_vtol_ob_pisces_submix_lp", var_1d57e6a36b8a76c);
      var_1d57e6a36b8a76c waittill(#"hash_f1308f80dfa669c0");
      var_1d57e6a36b8a76c waittill(#"hash_657597264d6c57cc");
      var_1d57e6a36b8a76c waittill(#"hash_c5756aeaf0f38f2");
      wait 1.04348;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      snd::stop(var_78c027bc6805170);
      var_78c027bc6805170 = undefined;
    case #"hash_3f107dd5a9f3dc46":
    case #"hash_521e03b1b1210099":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"ob_pisces_step_juggerbot");
      trigger_radius = spawn("trigger_radius", (26000, -56789, -1000), 0, 12000, 4800);
      trigger_radius snd::function_6586ce2a43bdd77e(squad);
      trigger_radius delete();
      trigger_radius = undefined;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_b_lp", 1, 72, 60, 24, 32);
      level waittill(#"NOTIFY_PISCES_SQUAD_NEAR_JUGGERBOT");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      wait 3;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_miniboss_lp", 3, 118, 0, 36, 32);
      mission waittill(#"hash_6f7cf38b8b8849e0");
      wait 3;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      break;
  }
}

function function_e8befe34c31ac8fc() {}

function function_3c8d2d507ecb5b3c(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  level utility::flag_wait("flag_pisces_setup_complete");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  var_64bb57aa2d6e8b35 childthread function_1fcae79b9b18b523(var_1c4d0a52b5056c8e);
  childthread function_f552b1b3f3b36bf1(var_1c4d0a52b5056c8e);
  childthread function_4f87d94daa17c4c0(var_1c4d0a52b5056c8e);
  childthread pisces_intro(var_1c4d0a52b5056c8e);
  childthread pisces_step_01(var_1c4d0a52b5056c8e);
  childthread pisces_step_02(var_1c4d0a52b5056c8e);
  childthread pisces_step_02_supply_drop(var_1c4d0a52b5056c8e);
  childthread pisces_step_03(var_1c4d0a52b5056c8e);
  childthread pisces_step_06(var_1c4d0a52b5056c8e);
  childthread function_542d8d3c26c3f4a8(var_1c4d0a52b5056c8e);
}

function pisces_intro(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"pisces_intro");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  level.var_7818cf10fa7a4869 = var_1c4d0a52b5056c8e.team;
  level.var_273627368f60a1ff = var_1c4d0a52b5056c8e.sessionsquadid;
  level thread function_cddb50034003950e(var_1c4d0a52b5056c8e);
  level thread function_33e0a340dcbca083();
  var_1c4d0a52b5056c8e thread function_47500c7f7436da6e();
  logstring("Pisces started for squad: " + var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 0);
  var_1c4d0a52b5056c8e.step_index = 0;
  level.var_e8b5678fe382b3ac[var_1c4d0a52b5056c8e.sessionsquadid] = 1;

  if(level.var_73a4e0b3bc183e6c) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(level.var_73a4e0b3bc183e6c, var_64bb57aa2d6e8b35.players);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      level.var_73a4e0b3bc183e6c disablescriptableplayeruse(player);
    }
  }

  if(level.var_ddc663badcb8aef) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(level.var_ddc663badcb8aef, var_64bb57aa2d6e8b35.players);
  }

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player skydive_setbasejumpingstatus(0);
    player skydive_setdeploymentstatus(0);
  }

  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_pisces_intro", {
    #countdown: 0, #var_f30dcea9829795ca: 1, #timeout: 22, #players: var_64bb57aa2d6e8b35.players
  });
  var_1c4d0a52b5056c8e notify(#"hash_21e54bde83f2bc82");
  var_1c4d0a52b5056c8e function_b21acf40cb955554(var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e thread function_21db59568afa30ed(var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e thread function_83860e6691c40f74(var_64bb57aa2d6e8b35.players);
  var_64bb57aa2d6e8b35.players[0] thread chyron::function_a6d314bf326b0e52("pisces_intro");
  var_1c4d0a52b5056c8e thread function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_vision_pulse", &"sat_ob/hint_vision_pulse_gamepad", &"sat_ob/hint_vision_pulse_kbm", 8);
  level utility::flag_set("pisces_clifftown_VTOL_flyover");
  namespace_b451b5202140ccde::function_bb923ce693c606f9(%"hash_58bfe9f40e17fda7", var_64bb57aa2d6e8b35.players, {
    #difficulty: 1, #state: 1
  });
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 1, #name: % "hash_58bfe9f40e17fda7"};
  function_e96ae41dd58c1d13();
  function_290294ed34117ceb(var_1c4d0a52b5056c8e, var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e waittill(#"pisces_intro_breadcrumbs_complete");
  function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_search_areas", &"sat_ob/hint_search_areas");
  var_43d5ab157834a085 = utility::getStruct("pisces_step_01_intro_center", "targetname");

  if(var_43d5ab157834a085) {
    childthread function_3f5b567a763bf0ae(var_1c4d0a52b5056c8e);
    childthread function_3da45cad6a7e086f(var_1c4d0a52b5056c8e, "pisces_step_01_karma_regroup", var_43d5ab157834a085);
    var_1c4d0a52b5056c8e waittill(#"pisces_step_01_karma_regroup");
  }

  level thread function_3344ba080cb7cdd8(var_1c4d0a52b5056c8e);
  childthread function_e2050c685b9c32a(var_1c4d0a52b5056c8e);
  childthread function_98b8377f563622d7(var_1c4d0a52b5056c8e);
  childthread function_d98f8f400a06ed36(var_1c4d0a52b5056c8e);
  var_1c4d0a52b5056c8e waittill(#"pisces_intro_complete");
  var_2a967179b9d0ed94 = utility::getStructArray("pisces_intro_teleport", "targetname");
  var_1c4d0a52b5056c8e namespace_a44ea015d13493::function_59555024123d61b1();
  var_cc349b458e65d865 = {};
  var_cc349b458e65d865.origin = level.pisces_karma_grotto_interact.origin;
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_pisces_load", {
    #timeout: 44, #triggerradius: 500, #Initiator: var_cc349b458e65d865, #structs: var_2a967179b9d0ed94, #players: var_64bb57aa2d6e8b35.players
  });
  wait 1;
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"pisces_intro");
  function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_vehicles", &"sat_ob/hint_vehicles");
  ob_story_mission_utils::function_eee81c6c2c7fdb3(var_64bb57aa2d6e8b35);
  level thread overlord::playevent("tacb_wchealthupgrade", var_64bb57aa2d6e8b35.players, 0.25);
  wait 2;
  childthread function_2fb8b2e83aba6939(var_1c4d0a52b5056c8e);
  childthread function_f552b1b3f3b36bf1(var_1c4d0a52b5056c8e);
}

function pisces_step_01(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"pisces_step_01");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_4018dd9b053f390f = utility::getStructArray("pisces_aquaduct_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.1);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 0);
  var_1c4d0a52b5056c8e.step_index = 1;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2fe9a650fb3f335", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_2fe9a650fb3f335"};
  var_1c4d0a52b5056c8e thread function_a89ff6baf2b40baf();
  level thread function_3c72b7c172d9daf7(var_1c4d0a52b5056c8e, "pisces_step_01_weapon_cache");
  var_1c4d0a52b5056c8e waittill(#"pisces_step_01_weapon_cache");
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"pisces_step_01");
}

function pisces_step_02(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"pisces_step_02");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_4018dd9b053f390f = utility::getStructArray("pisces_water_treatment_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.15);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 0);
  var_1c4d0a52b5056c8e.step_index = 2;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2fe97650fb3ee1c", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_2fe97650fb3ee1c"};
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 2, var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e thread function_d1da25f78ec72beb(var_64bb57aa2d6e8b35.players);
  var_43d5ab157834a085 = function_83619dc8b2d451f2();
  function_d16454167591693b(var_1c4d0a52b5056c8e, var_43d5ab157834a085, 2900);
  level thread overlord::playconversation("pisces_cache_aquired", var_64bb57aa2d6e8b35.players);
  thread function_988fffa1571389b0(var_1c4d0a52b5056c8e);
  var_1c4d0a52b5056c8e utility::waittill_all_in_array(["sat_ob_activity_pisces_step_02_a_interact", "sat_ob_activity_pisces_step_02_b_interact"]);

  if(level.var_e8b5678fe382b3ac.size < getdvarint(@ "hash_6847c8b8e2d37034", 1) && level.var_baf3b665e28bce57) {
    if(getdvarint(@ "hash_9cb2755bbb6da0b2", 0)) {
      var_64bb57aa2d6e8b35.players[0] function_679f8fb01354adca();
      logstring("[Pisces] Wiping the matchmaking objective for squad " + var_1c4d0a52b5056c8e.sessionsquadid + " at the step2 checkpoint");
    }

    level.var_baf3b665e28bce57 = undefined;
  }

  thread function_90be8b11528d669b(var_1c4d0a52b5056c8e);
  wait 2;
  var_1c4d0a52b5056c8e notify(#"hash_541c49d050ba6bc3");
  pisces_step_02_final_body(var_1c4d0a52b5056c8e, var_43d5ab157834a085);
  var_1c4d0a52b5056c8e waittill(#"sat_ob_activity_pisces_step_02_c_interact");
  level thread overlord::playconversation("pisces_biometric_baseline_matched_3", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e notify(#"hash_2b6c460c1d79aff4");
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"pisces_step_02");
  var_1c4d0a52b5056c8e namespace_a44ea015d13493::function_a75a6225c05ffc2a();
}

function pisces_step_02_supply_drop(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"pisces_step_02_supply_drop");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_4018dd9b053f390f = utility::getStructArray("pisces_pre_supply_drop_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.4);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 0);
  var_1c4d0a52b5056c8e.step_index = 3;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_3426dd9c5cb2d25e", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_3426dd9c5cb2d25e"};

  if(level.var_73a4e0b3bc183e6c) {
    level thread overlord::playconversation("pisces_guild_tacoom_ability_crate", var_64bb57aa2d6e8b35.players);
    function_c5252f9caa43458e(var_1c4d0a52b5056c8e, level.var_73a4e0b3bc183e6c);
    pisces_wingsuit_prop = getEnt("pisces_wingsuit_prop", #targetname);

    if(isDefined(pisces_wingsuit_prop)) {
      foreach(player in var_64bb57aa2d6e8b35.players) {
        pisces_wingsuit_prop hidefromplayer(player);
      }
    }
  }

  var_4018dd9b053f390f = utility::getStructArray("pisces_post_supply_drop_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.4);
  level thread overlord::playconversation("pisces_towers_mobility_implant_5050", var_64bb57aa2d6e8b35.players);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player skydive_setbasejumpingstatus(1);
    player skydive_setdeploymentstatus(1);
  }

  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"pisces_step_02_supply_drop");
}

function pisces_step_03(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"pisces_step_03");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 1);
  var_1c4d0a52b5056c8e.step_index = 4;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2fe98650fb3efcf", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_2fe98650fb3efcf"};

  if(level.var_ddc663badcb8aef) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(level.var_ddc663badcb8aef, var_64bb57aa2d6e8b35.players);
  }

  foreach(player in var_64bb57aa2d6e8b35.players) {
    childthread function_e8983f5325d65d6b(var_1c4d0a52b5056c8e, level.var_ddc663badcb8aef);
  }

  wait 5;
  level utility::flag_set("flag_pisces_vtol_surfing_start");
  level thread function_60b0f34142a92fb8(var_1c4d0a52b5056c8e);
  var_1c4d0a52b5056c8e waittill(#"hash_fef3930053e0aa33");
  level thread overlord::playconversation("pisces_vtol_landed", var_64bb57aa2d6e8b35.players);
  wait 28;
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"pisces_step_03");

  if(level.var_e8b5678fe382b3ac.size < getdvarint(@ "hash_6847c8b8e2d37034", 1)) {
    if(level.var_baf3b665e28bce57) {
      if(getdvarint(@ "hash_9cb2755bbb6da0b2", 0)) {
        var_8c1044faff0259f3 = teams::getsquaddata(level.var_7818cf10fa7a4869, level.var_273627368f60a1ff);

        if(var_8c1044faff0259f3.players.size > 0) {
          var_8c1044faff0259f3.players[0] function_679f8fb01354adca();
          logstring("[Pisces] Wiping the matchmaking objective for squad " + var_1c4d0a52b5056c8e.sessionsquadid + " at the step3 checkpoint");
        }
      }
    } else {
      level.var_baf3b665e28bce57 = 1;
    }

    return;
  }

  if(!level.var_baf3b665e28bce57) {
    level.var_baf3b665e28bce57 = 1;
    level.var_de6a242a96a279bc = 1;
  }
}

function pisces_step_06(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"pisces_step_06");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_4018dd9b053f390f = utility::getStructArray("pisces_end_vtol_surfing_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 1);
  var_1c4d0a52b5056c8e.step_index = 5;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2fe93650fb3e750", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_2fe93650fb3e750"};
  var_43d5ab157834a085 = utility::getStruct("pisces_step_06_center", "targetname");

  if(var_43d5ab157834a085) {
    thread function_28781482e28935df(var_1c4d0a52b5056c8e, var_43d5ab157834a085, 1000, "pisces_overlook_regroup");
    var_1c4d0a52b5056c8e utility::waittill_any("pisces_overlook_regroup", "pisces_vtol_dropoff");
  }

  var_2a967179b9d0ed94 = utility::getStructArray("pisces_outro_teleport", "targetname");
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_pisces_shipyard", {
    #timeout: 40, #triggerradius: 1000, #Initiator: var_43d5ab157834a085, #structs: var_2a967179b9d0ed94, #players: var_64bb57aa2d6e8b35.players
  });
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"pisces_step_06");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(var_64bb57aa2d6e8b35.players, "sat_wc_mission2and3", [#"pisces_step_06", #"aries_complete"]);
}

function function_542d8d3c26c3f4a8(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"ob_pisces_step_juggerbot");
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);
  var_4018dd9b053f390f = utility::getStructArray("pisces_outro_teleport", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.75);
  overlord::playconversation("pisces_shipyard_intro_karma_david", var_64bb57aa2d6e8b35.players);
  childthread function_376d8a21fb5b1559(var_1c4d0a52b5056c8e);
  var_1c4d0a52b5056c8e.is_active = 1;
  var_1c4d0a52b5056c8e notify(#"hash_795becd5478c6c6b", 1);
  var_1c4d0a52b5056c8e.step_index = 6;
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_47c10f683d0146e7", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_47c10f683d0146e7"};
  level thread function_ae2d9b714a2b7853(var_1c4d0a52b5056c8e);
  var_1c4d0a52b5056c8e waittill(#"hash_6f7cf38b8b8849e0");
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"ob_pisces_step_juggerbot");
  namespace_b451b5202140ccde::setdifficulty(1, var_64bb57aa2d6e8b35.players);
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_47c10f683d0146e7", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 1, #name: % "hash_66f5aa7f4781f7ab"};
  var_1c4d0a52b5056c8e.step_index = 7;
  [container] = getentitylessscriptablearray("sat_ob_activity_pisces_step_06_interact", #script_noteworthy);
  thread function_b0ee055be5ce8b94(var_1c4d0a52b5056c8e, container.origin, 900);
  function_479eef81f29df10d("sat_ob_activity_pisces_step_06_interact", var_1c4d0a52b5056c8e, undefined, undefined, 25, "sat_ob_objectivemarker_storymissionmain");
  var_1c4d0a52b5056c8e waittill(#"sat_ob_activity_pisces_step_06_interact");
  var_1c4d0a52b5056c8e namespace_a44ea015d13493::function_350aab4e9e891554();
  function_295c3a8c84b5f276(var_1c4d0a52b5056c8e);

  if(!level.onlinegame) {
    var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("aries_level_intro", {
      #var_f30dcea9829795ca: 1, #countdown: 0
    });

    hudelem = newhudelem();
    hudelem.alignx = "<dev string:x24>";
    hudelem.aligny = "<dev string:x2b>";
    hudelem.x = 320;
    hudelem.y = 320;
    hudelem.foreground = 1;
    hudelem.color = (1, 0.33, 0.33);
    hudelem.fontscale = 2;
    hudelem setdevtext("<dev string:x32>");

    return;
  }

  var_29c7001cc55ded5a = var_64bb57aa2d6e8b35.players[0];

  foreach(player in var_64bb57aa2d6e8b35.players) {
    if(player isfireteamleader()) {
      var_29c7001cc55ded5a = player;
      break;
    }
  }

  playlistid = var_29c7001cc55ded5a function_ba1793aee415985f() ? getdvarint(@ "hash_bae971b8ae8376c0", 261) : getdvarint(@ "hash_c815a174e956c156", 263);
  level namespace_b3838f71602cbab1::function_a67658b80a231508(var_29c7001cc55ded5a, playlistid, "aries_level_intro");
}

function function_3b6c0c2ee3b4f05d() {}

function function_b0ee055be5ce8b94(var_1c4d0a52b5056c8e, origin, radius) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_5ed7d4383b903b70 = 0;
  distance = radius * radius;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(!var_5ed7d4383b903b70) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, origin) <= distance) {
        var_5ed7d4383b903b70 = 1;
        break;
      }
    }

    waitframe();
  }

  var_e1bcef3f163144fb = getaiarrayinradius(origin, 2000, "team_hundred_ninety");

  if(var_e1bcef3f163144fb.size > 0) {
    wait 2;
    overlord::playconversation("pisces_shipyard_container_open_enemies_present", var_64bb57aa2d6e8b35.players);
    return;
  }

  wait 2;
  overlord::playconversation("pisces_shipyard_container_open_area_secure", var_64bb57aa2d6e8b35.players);
}

function function_76f427bbe3484a74(player, var_1502f4a039e46cbb) {
  var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[player.sessionsquadid];
  var_1c4d0a52b5056c8e notify(var_1502f4a039e46cbb);
}

function function_479eef81f29df10d(var_af5389431d8e0581, var_1c4d0a52b5056c8e, var_9c93d24c4edc2c16, circle_radius = 3000, var_e21a4e4ab2fa08c1 = 50, var_ceb5041bbd60f9ab = "sat_ob_objectivemarker_location", var_5a78c95ce8eb8a8b) {
  scriptables = getentitylessscriptablearray(var_af5389431d8e0581, #script_noteworthy);
  scriptables = arrayrandomize(scriptables);
  scriptable = scriptables[0];

  if(var_9c93d24c4edc2c16) {
    var_8acf37bb8e644fd0 = function_74a8bcee7c974875(scriptable.origin, circle_radius);
  }

  var_69385dcfd71caa3f = scriptable.origin;

  if(var_5a78c95ce8eb8a8b) {
    v_right = anglestoright(scriptable.angles);
    var_69385dcfd71caa3f = scriptable.origin + v_right * var_5a78c95ce8eb8a8b;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  markerid = function_958b5aaa19d0bdd3(var_69385dcfd71caa3f, var_64bb57aa2d6e8b35.players, var_e21a4e4ab2fa08c1, var_ceb5041bbd60f9ab);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, scriptable, markerid, var_8acf37bb8e644fd0);

  if(var_8acf37bb8e644fd0) {
    thread function_55cdcbcc9fd26abb(var_1c4d0a52b5056c8e, var_8acf37bb8e644fd0, scriptable, var_af5389431d8e0581, circle_radius);
    thread function_3f185ce4ee902f70(var_1c4d0a52b5056c8e, markerid, scriptable, var_8acf37bb8e644fd0, var_af5389431d8e0581, circle_radius, var_e21a4e4ab2fa08c1);
  }

  thread function_35d5d28d7dc77223(var_1c4d0a52b5056c8e, markerid, scriptable, var_8acf37bb8e644fd0, var_af5389431d8e0581);
}

function function_290294ed34117ceb(var_1c4d0a52b5056c8e, var_538c0694c880e740) {
  var_9ab3d28687c918f0 = utility::getStruct("pisces_intro_a_breadcrumb_start");
  var_9ab3d58687c91f89 = utility::getStruct("pisces_intro_b_breadcrumb_start");
  var_9ab3d48687c91d56 = utility::getStruct("pisces_intro_c_breadcrumb_start");
  var_4a1d9581626cb3f6 = "pisces_intro_a";
  start_position = namespace_d09a185ed4e90d62::function_923eca4cafbaf80(var_538c0694c880e740[0]);

  if(start_position) {
    var_8c061b5da9005d7c = var_9ab3d28687c918f0 ? distancesquared(start_position, var_9ab3d28687c918f0.origin) : 2147483647;
    var_bc9440c800aebb83 = var_9ab3d58687c91f89 ? distancesquared(start_position, var_9ab3d58687c91f89.origin) : 2147483647;
    var_f8b338bf4f6988be = var_9ab3d48687c91d56 ? distancesquared(start_position, var_9ab3d48687c91d56.origin) : 2147483647;

    if(var_bc9440c800aebb83 <= var_8c061b5da9005d7c && var_bc9440c800aebb83 <= var_f8b338bf4f6988be) {
      var_4a1d9581626cb3f6 = "pisces_intro_b";
    } else if(var_f8b338bf4f6988be <= var_8c061b5da9005d7c && var_f8b338bf4f6988be <= var_bc9440c800aebb83) {
      var_4a1d9581626cb3f6 = "pisces_intro_c";
    }
  }

  childthread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_4a1d9581626cb3f6, "sat_ob_objectivemarker_location", "pisces_notify_ignore", "pisces_intro_breadcrumbs_complete", {
    #squad: var_1c4d0a52b5056c8e.sessionsquadid, #team: var_1c4d0a52b5056c8e.team
  }, 0, 0, 96, 1, undefined, undefined, undefined, (0, 0, 16));
  var_1c4d0a52b5056c8e thread function_5592a95e9dbe83fd(var_4a1d9581626cb3f6, var_538c0694c880e740);

  foreach(var_8a958389218cbbb3 in var_538c0694c880e740) {
    var_8a958389218cbbb3 thread function_4a6e5c2da9c47015(var_1c4d0a52b5056c8e);
  }
}

function function_4a6e5c2da9c47015(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"pisces_intro_breadcrumbs_complete");
  self endon(#"pisces_step_01_karma_regroup");
  self endon(#"pisces_intro_complete");
  self waittill(#"pisces_intro_breadcrumbs_complete");
  var_1c4d0a52b5056c8e notify(#"pisces_intro_breadcrumbs_complete");
}

function function_5592a95e9dbe83fd(var_2b923e0eeb9d8395, var_538c0694c880e740) {
  utility::flag_wait_any("reset", "pisces_step_01_karma_regroup", "pisces_intro_complete");
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(var_2b923e0eeb9d8395, var_538c0694c880e740);
}

function function_3344ba080cb7cdd8(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_3f2a6f26270550f8 = utility::getStruct("pisces_karma_location", "targetname");
  var_c155581fae0dee2b = utility::getStruct("pisces_grotto_ascender", "targetname");
  var_6d7b630a75bfb7b8 = function_958b5aaa19d0bdd3(var_c155581fae0dee2b.origin, var_64bb57aa2d6e8b35.players, 0, "sat_ob_objectivemarker_location");
  markerid = function_958b5aaa19d0bdd3(var_3f2a6f26270550f8.origin, var_64bb57aa2d6e8b35.players, 100, "sat_ob_objectivemarker_storymissionmain");
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, var_6d7b630a75bfb7b8, undefined);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, markerid, undefined);

  while(!utility::flag("flag_pisces_karma_scene_idle")) {
    waitframe();
  }

  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, var_6d7b630a75bfb7b8);
  wait 0.2;
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, markerid);
  var_31fca1348e82e1a2 = utility::getStruct("pisces_karma_grotto_interact", "targetname");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  markerid = function_958b5aaa19d0bdd3(var_31fca1348e82e1a2.origin, var_64bb57aa2d6e8b35.players, 50, "sat_ob_objectivemarker_storymissionmain");
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, markerid, undefined);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    level.pisces_karma_grotto_interact enablescriptableplayeruse(player);
  }

  var_1c4d0a52b5056c8e waittill(#"pisces_intro_complete");
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, markerid);
}

function function_634b729cb42f9dec(player, var_8094e96fb3468a75) {
  self endon(#"pisces_step_02_interact_failure");
  player endon(#"cancel");
  thread function_8cc3d45cb66db3e6(player);
  thread function_2100b1741d037caa(player);
  player setclientomnvar("ui_bioscanprogress", 0);
  self.entity hudoutlineenableforclient(player, "bioscan");
  duration = var_8094e96fb3468a75 * 1000;
  start_time = gettime();
  current_time = start_time;
  end_time = start_time + duration;

  while(current_time < end_time) {
    current_time = gettime();
    elapsed_time = current_time - start_time;
    progress = elapsed_time / duration;
    player setclientomnvar("ui_bioscanprogress", int(63 * progress));
    wait 0.05;
  }
}

function function_8cc3d45cb66db3e6(player) {
  self endon(#"pisces_step_02_interact_failure");
  self waittill(#"pisces_step_02_interact_success");
  self.entity hudoutlinedisableforclient(player);
  function_f612fe22da68eab8(player);
}

function function_2100b1741d037caa(player) {
  self endon(#"pisces_step_02_interact_success");
  utility::waittill_any_ents(self, "pisces_step_02_interact_failure", player, "cancel");
  player setclientomnvar("ui_bioscanprogress", 0);
  self.entity hudoutlinedisableforclient(player);
}

function function_f612fe22da68eab8(player) {
  var_3518d40a936cb26e = getEnt(self.entity.target, #targetname);

  if(var_3518d40a936cb26e) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(player.team, player.sessionsquadid);
    var_538c0694c880e740 = var_64bb57aa2d6e8b35.players;
    var_3518d40a936cb26e hudoutlineenableforclients(var_538c0694c880e740, "bioscan_ping");
    wait 3;
    var_64bb57aa2d6e8b35 = teams::getsquaddata(player.team, player.sessionsquadid);
    var_538c0694c880e740 = var_64bb57aa2d6e8b35.players;
    var_3518d40a936cb26e hudoutlinedisableforclients(var_538c0694c880e740);
  }
}

function function_ae2d9b714a2b7853(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  struct = utility::getStruct("pisces_shipyard_juggerbot_encounter", "targetname");
  var_8acf37bb8e644fd0 = function_74a8bcee7c974875(struct.origin, 1500, 1);
  var_dc21504e32f2eda6 = function_958b5aaa19d0bdd3(struct.origin, var_64bb57aa2d6e8b35.players, 1500);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, var_dc21504e32f2eda6, var_8acf37bb8e644fd0);
  var_d3076c6e48cbc2c9 = utility::getStruct("pisces_shipyard_juggerbot_encounter", "targetname");
  level thread function_7618aa395ace1204(var_1c4d0a52b5056c8e, var_d3076c6e48cbc2c9.origin, 1500, "NOTIFY_PISCES_SQUAD_NEAR_JUGGERBOT");
  var_1c4d0a52b5056c8e waittill(#"NOTIFY_PISCES_SQUAD_NEAR_JUGGERBOT");
  var_4018dd9b053f390f = utility::getStructArray("pisces_juggerbot_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.9);
  level utility::flag_set("flag_pisces_spawn_juggerbot");
  level waittill(#"NOTIFY_PISCES_SQUAD_NEAR_JUGGERBOT");
  assert(isent(level.var_811426aa26f03c79));
  level thread overlord::playconversation("pisces_shipyard_juggerbot_start", var_64bb57aa2d6e8b35.players);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, var_dc21504e32f2eda6, var_8acf37bb8e644fd0);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  objective_struct = {};
  objective_struct.var_b8a81212f5cac515 = [];
  objective_struct.var_9be376218db54aba = "sat_ob_objectivemarker_storymissionmain";
  objectivemarkerid = objective_struct ob_story_mission_utils::function_b0fb462142682571(level.var_811426aa26f03c79, var_64bb57aa2d6e8b35.players, 125);
  objective_removeallfrommask(objectivemarkerid);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, objectivemarkerid);
  level.var_811426aa26f03c79 waittill(#"death");
  var_1c4d0a52b5056c8e notify(#"hash_6f7cf38b8b8849e0");
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, objectivemarkerid);
}

function pisces_step_02_final_body(var_1c4d0a52b5056c8e, var_43d5ab157834a085) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  function_e432d8fb586c6810(var_1c4d0a52b5056c8e, var_43d5ab157834a085);
  function_b478ccb36213eb3a(var_1c4d0a52b5056c8e, var_43d5ab157834a085);
  var_1c4d0a52b5056c8e notify(#"hash_3882cfa9a0adb7b2");
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2d9d81633870efb8", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_2d9d81633870efb8"};
  var_1c4d0a52b5056c8e utility::waittill_notify_or_timeout("NOTIFY_PISCES_WATERTREATMENT_VTOL_REINFORCE_COMPLETE", 45);
  level thread overlord::playconversation("pisces_biometric_search_final_body", var_64bb57aa2d6e8b35.players);
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_26572b670a170e98", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_26572b670a170e98"};
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, var_64bb57aa2d6e8b35.players);
  function_70f56db01bd9ddb1(var_1c4d0a52b5056c8e, var_43d5ab157834a085);
}

function function_55cdcbcc9fd26abb(var_1c4d0a52b5056c8e, var_d1ed4e61f424bba2, scriptable, var_4ada07a78193b9ff, circle_radius) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(var_4ada07a78193b9ff);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  radius = circle_radius;
  var_c4ee686de4669900 = 3;
  var_c27509d6a4c00fd = 0;

  while(var_c27509d6a4c00fd < var_c4ee686de4669900) {
    search_radius = radius * radius / 3;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(scriptable.origin, player.origin) <= search_radius) {
        radius /= 2;
        var_3c64682afac31b6b = scriptable.origin + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius / 2;
        var_d1ed4e61f424bba2.origin = (var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius);
        var_c27509d6a4c00fd++;
      }
    }

    waitframe();
  }
}

function function_a834290448d67c2c(var_1c4d0a52b5056c8e, var_d1ed4e61f424bba2, scriptable, script_notify, circle_radius) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  radius = circle_radius;
  var_c4ee686de4669900 = 3;
  var_c27509d6a4c00fd = 0;

  while(var_c27509d6a4c00fd < var_c4ee686de4669900) {
    search_radius = radius * radius / 3;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distance2dsquared(scriptable.origin, player.origin) <= search_radius) {
        radius /= 2;
        var_3c64682afac31b6b = scriptable.origin + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius / 3;
        var_3c64682afac31b6b = scriptable.origin;
        var_d1ed4e61f424bba2.origin = (var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius);
        var_c27509d6a4c00fd++;
      }
    }

    waitframe();
  }

  var_1c4d0a52b5056c8e notify(script_notify);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, undefined, var_d1ed4e61f424bba2);
}

function function_3f185ce4ee902f70(var_1c4d0a52b5056c8e, var_ff1a269e47c0ccf8, scriptable, var_d1ed4e61f424bba2, var_4ada07a78193b9ff, circle_radius, var_e21a4e4ab2fa08c1) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(var_4ada07a78193b9ff);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_62af024559a49523 = circle_radius * circle_radius;
  found_dist = 160000;
  var_5ed7d4383b903b70 = 0;

  while(!var_5ed7d4383b903b70) {
    var_d2333c193f6671d = (var_d1ed4e61f424bba2.origin[0], var_d1ed4e61f424bba2.origin[1], scriptable.origin[2]);
    objective_position(var_ff1a269e47c0ccf8, var_d2333c193f6671d + (0, 0, 1000));

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(scriptable.origin, player.origin) <= found_dist) {
        var_5ed7d4383b903b70 = 1;
        break;
      }

      if(distancesquared(var_d2333c193f6671d, player.origin) <= var_62af024559a49523) {
        level ob_story_mission_utils::function_bf67716fb8dfd3d4(var_ff1a269e47c0ccf8, [player]);
        continue;
      }

      level thread ob_story_mission_utils::function_d5c26a8718a339cd(var_ff1a269e47c0ccf8, [player]);
    }

    objective_showtoplayersinmask(var_ff1a269e47c0ccf8);
    waitframe();
  }

  function_96a7c9b33a270e68(var_1c4d0a52b5056c8e, undefined, undefined, var_d1ed4e61f424bba2);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    objective_addclienttomask(var_ff1a269e47c0ccf8, player);
  }

  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, undefined, var_d1ed4e61f424bba2);
  objective_showtoplayersinmask(var_ff1a269e47c0ccf8);
  objective_position(var_ff1a269e47c0ccf8, scriptable.origin + (0, 0, var_e21a4e4ab2fa08c1));
}

function function_13e41339e76b417b(var_1c4d0a52b5056c8e, scriptable, var_4ada07a78193b9ff, var_e21a4e4ab2fa08c1, var_52dfc279216dc878 = 400, timeout = 120) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(var_4ada07a78193b9ff);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_5ed7d4383b903b70 = 0;
  distance = var_52dfc279216dc878 * var_52dfc279216dc878;
  var_14d5e0c113f99a3f = gettime() + utility::function_4b74c15943231980(timeout);

  while(!var_5ed7d4383b903b70) {
    if(gettime() >= var_14d5e0c113f99a3f) {
      var_5ed7d4383b903b70 = 1;
      break;
    }

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, scriptable.origin) <= distance) {
        var_5ed7d4383b903b70 = 1;
        break;
      }
    }

    waitframe();
  }

  var_1348ae8d95a313d0 = function_958b5aaa19d0bdd3(scriptable.origin, var_64bb57aa2d6e8b35.players, var_e21a4e4ab2fa08c1);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, var_1348ae8d95a313d0);
  thread function_35d5d28d7dc77223(var_1c4d0a52b5056c8e, var_1348ae8d95a313d0, undefined, undefined, var_4ada07a78193b9ff);
}

function function_35d5d28d7dc77223(var_1c4d0a52b5056c8e, markerid, var_673a46a090941cc1, var_d1ed4e61f424bba2, var_4ada07a78193b9ff) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e waittill(var_4ada07a78193b9ff);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, var_673a46a090941cc1, markerid, var_d1ed4e61f424bba2);
}

function function_958b5aaa19d0bdd3(origin, squad, var_e21a4e4ab2fa08c1, var_ceb5041bbd60f9ab = "sat_ob_objectivemarker_location") {
  objectivemarkerid = level ob_story_mission_utils::function_b9cb179f9577f32a(origin, var_e21a4e4ab2fa08c1, squad, var_ceb5041bbd60f9ab);
  objective_removeallfrommask(objectivemarkerid);
  return objectivemarkerid;
}

function function_74a8bcee7c974875(origin, radius, var_30a2e41d73cfdb9d) {
  if(var_30a2e41d73cfdb9d) {
    var_3c64682afac31b6b = origin;
  } else {
    var_3c64682afac31b6b = origin + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius / 2;
  }

  var_8acf37bb8e644fd0 = spawnquestcircle("Quest_Ob", var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius, undefined);
  var_8acf37bb8e644fd0 hide();
  return var_8acf37bb8e644fd0;
}

function function_ad748956f61194e7(var_1c4d0a52b5056c8e, var_673a46a090941cc1, var_ff1a269e47c0ccf8, var_d1ed4e61f424bba2) {
  if(!isDefined(var_1c4d0a52b5056c8e.var_9946051df5bb1b76)) {
    var_1c4d0a52b5056c8e.var_9946051df5bb1b76 = [];
  }

  if(!isDefined(var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1)) {
    var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1 = [];
  }

  if(!isDefined(var_1c4d0a52b5056c8e.var_d19f326becc90ca3)) {
    var_1c4d0a52b5056c8e.var_d19f326becc90ca3 = [];
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  if(var_673a46a090941cc1) {
    logstring("[Pisces] Adding an objective scriptable: " + var_673a46a090941cc1.script_noteworthy);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_673a46a090941cc1 enablescriptableplayeruse(player);
    }

    var_1c4d0a52b5056c8e.var_9946051df5bb1b76[var_1c4d0a52b5056c8e.var_9946051df5bb1b76.size] = var_673a46a090941cc1;
  }

  if(var_ff1a269e47c0ccf8) {
    objective_struct = {};
    objective_struct.var_b8a81212f5cac515 = [var_ff1a269e47c0ccf8];
    logstring("[Pisces] Adding an objective marker: " + var_ff1a269e47c0ccf8);
    objective_struct thread ob_story_mission_utils::function_d5c26a8718a339cd(var_ff1a269e47c0ccf8, var_64bb57aa2d6e8b35.players);
    var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1[var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1.size] = var_ff1a269e47c0ccf8;
  }

  if(var_d1ed4e61f424bba2) {
    logstring("[Pisces] Adding an objective circle: " + var_d1ed4e61f424bba2 getentitynumber());

    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_d1ed4e61f424bba2 showtoplayer(player);
    }

    var_1c4d0a52b5056c8e.var_d19f326becc90ca3[var_1c4d0a52b5056c8e.var_d19f326becc90ca3.size] = var_d1ed4e61f424bba2;
  }
}

function function_96a7c9b33a270e68(var_1c4d0a52b5056c8e, var_673a46a090941cc1, var_ff1a269e47c0ccf8, var_d1ed4e61f424bba2) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  if(var_673a46a090941cc1 && var_1c4d0a52b5056c8e.var_9946051df5bb1b76) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_673a46a090941cc1 disablescriptableplayeruse(player);
    }

    var_1c4d0a52b5056c8e.var_9946051df5bb1b76 = arrayremove(var_1c4d0a52b5056c8e.var_9946051df5bb1b76, var_673a46a090941cc1);
  }

  if(var_ff1a269e47c0ccf8 && var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1) {
    objective_struct = {};
    objective_struct.var_b8a81212f5cac515 = [var_ff1a269e47c0ccf8];
    objective_struct ob_story_mission_utils::function_bf67716fb8dfd3d4(var_ff1a269e47c0ccf8, var_64bb57aa2d6e8b35.players);
    var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1 = arrayremove(var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1, var_ff1a269e47c0ccf8);

    if(var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1.size > 0) {
      var_d1ba4327b4cf1fc4 = randomintrange(0, var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1.size);
      thread ob_story_mission_utils::function_a20b40a12195dad1(var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1[var_d1ba4327b4cf1fc4], var_64bb57aa2d6e8b35.players);
    }
  }

  if(var_d1ed4e61f424bba2 && var_1c4d0a52b5056c8e.var_d19f326becc90ca3) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_d1ed4e61f424bba2 hidefromplayer(player);
    }

    var_1c4d0a52b5056c8e.var_d19f326becc90ca3 = arrayremove(var_1c4d0a52b5056c8e.var_d19f326becc90ca3, var_d1ed4e61f424bba2);
  }
}

function function_25b294af9cb92199(var_1c4d0a52b5056c8e, var_673a46a090941cc1, var_ff1a269e47c0ccf8, var_d1ed4e61f424bba2) {
  function_96a7c9b33a270e68(var_1c4d0a52b5056c8e, var_673a46a090941cc1, var_ff1a269e47c0ccf8, var_d1ed4e61f424bba2);

  if(var_ff1a269e47c0ccf8) {
    objective_struct = {};
    objective_struct.var_b8a81212f5cac515 = [var_ff1a269e47c0ccf8];
    level ob_story_mission_utils::function_db37c902cddcf209(var_ff1a269e47c0ccf8);
  }

  if(var_d1ed4e61f424bba2) {
    var_d1ed4e61f424bba2 delete();
  }
}

function function_295c3a8c84b5f276(var_1c4d0a52b5056c8e) {
  foreach(var_1348ae8d95a313d0 in var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1) {
    if(isPlayer(self)) {
      ob_story_mission_utils::function_db37c902cddcf209(var_1348ae8d95a313d0);
      continue;
    }

    level ob_story_mission_utils::function_db37c902cddcf209(var_1348ae8d95a313d0);
  }

  foreach(var_8acf37bb8e644fd0 in var_1c4d0a52b5056c8e.var_d19f326becc90ca3) {
    var_8acf37bb8e644fd0 delete();
  }

  foreach(scriptable in var_1c4d0a52b5056c8e.var_9946051df5bb1b76) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      scriptable disablescriptableplayeruse(player);
    }
  }

  var_1c4d0a52b5056c8e.var_9946051df5bb1b76 = [];
  var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1 = [];
  var_1c4d0a52b5056c8e.var_d19f326becc90ca3 = [];
}

function function_b0c7903dfc15bb55(var_1c4d0a52b5056c8e, player) {
  foreach(scriptable in var_1c4d0a52b5056c8e.var_9946051df5bb1b76) {
    scriptable enablescriptableplayeruse(player);
  }

  foreach(var_1348ae8d95a313d0 in var_1c4d0a52b5056c8e.var_c74f7917cd01d5b1) {
    level thread ob_story_mission_utils::function_d5c26a8718a339cd(var_1348ae8d95a313d0, [player]);
  }

  foreach(var_8acf37bb8e644fd0 in var_1c4d0a52b5056c8e.var_d19f326becc90ca3) {
    var_8acf37bb8e644fd0 showtoplayer(player);
  }

  if(var_1c4d0a52b5056c8e.var_261e6593c1f614bf) {
    namespace_b451b5202140ccde::function_bb923ce693c606f9(var_1c4d0a52b5056c8e.var_261e6593c1f614bf.name, [player], {
      #difficulty: var_1c4d0a52b5056c8e.var_261e6593c1f614bf.difficulty, #state: var_1c4d0a52b5056c8e.var_261e6593c1f614bf.state
    });
  }

  if(var_1c4d0a52b5056c8e.is_active) {
    if(level.var_73a4e0b3bc183e6c) {
      namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(level.var_73a4e0b3bc183e6c, [player]);

      if(!var_1c4d0a52b5056c8e.var_c93ae41ba8ecfc0) {
        level.var_73a4e0b3bc183e6c disablescriptableplayeruse(player);
      }
    }

    if(level.var_ddc663badcb8aef) {
      namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(level.var_ddc663badcb8aef, [player]);
    }

    return;
  }

  if(level.var_73a4e0b3bc183e6c) {
    namespace_1df2b87c9ee61204::function_a499824164a33b4f(level.var_73a4e0b3bc183e6c, [player]);
  }

  if(level.var_ddc663badcb8aef) {
    namespace_1df2b87c9ee61204::function_a499824164a33b4f(level.var_ddc663badcb8aef, [player]);
  }
}

function function_4e6096eafa47b6a1() {}

function function_3da45cad6a7e086f(var_1c4d0a52b5056c8e, script_notify, var_43d5ab157834a085, var_e21a4e4ab2fa08c1 = 750, var_ceb5041bbd60f9ab = "sat_ob_objectivemarker_location") {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  circle_radius = 4000;
  Karma = utility::getStruct("pisces_karma_grotto_interact", "targetname");
  var_8acf37bb8e644fd0 = function_74a8bcee7c974875(var_43d5ab157834a085.origin, circle_radius, 1);
  markerid = function_958b5aaa19d0bdd3(var_43d5ab157834a085.origin, var_64bb57aa2d6e8b35.players, var_e21a4e4ab2fa08c1, var_ceb5041bbd60f9ab);
  thread function_a834290448d67c2c(var_1c4d0a52b5056c8e, var_8acf37bb8e644fd0, Karma, script_notify, circle_radius);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, markerid, var_8acf37bb8e644fd0);
  var_1c4d0a52b5056c8e waittill(script_notify);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, markerid, var_8acf37bb8e644fd0);
}

function function_3c72b7c172d9daf7(var_1c4d0a52b5056c8e, script_notify) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1a00a5a2ba836d4d = utility::getStructArray("pisces_aquaduct_weapon_cache", "targetname");
  var_a262fb111cfa520c = utility::array_random(var_1a00a5a2ba836d4d);
  var_dc21504e32f2eda6 = function_958b5aaa19d0bdd3(var_a262fb111cfa520c.origin, var_64bb57aa2d6e8b35.players, 100, "sat_ob_objectivemarker_storymissionmain");
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, var_dc21504e32f2eda6);

  while(!function_3d35ec283782d3d0(var_1a00a5a2ba836d4d, var_64bb57aa2d6e8b35, 30625)) {
    waitframe();
  }

  var_1c4d0a52b5056c8e notify(script_notify);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, var_dc21504e32f2eda6);
}

function function_60b0f34142a92fb8(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_92c5bfc40547f69e = utility::getStruct("pisces_vtol_pickup_location", "targetname");
  var_dc21504e32f2eda6 = function_958b5aaa19d0bdd3(var_92c5bfc40547f69e.origin, var_64bb57aa2d6e8b35.players, 1500);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, var_dc21504e32f2eda6);

  while(!level.var_c8edf8be9ed4eda1) {
    waitframe();
  }

  thread function_6b032f2f36a742e2(var_1c4d0a52b5056c8e, var_92c5bfc40547f69e.origin, 1200);
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2031ec258c0f401b", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_2031ec258c0f401b"};
  var_1d57e6a36b8a76c = level.var_c8edf8be9ed4eda1;
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, var_dc21504e32f2eda6);
  objective_struct = {};
  objective_struct.var_b8a81212f5cac515 = [];
  objective_struct.var_9be376218db54aba = "sat_ob_objectivemarker_storymissionmain";
  objectivemarkerid = objective_struct ob_story_mission_utils::function_b0fb462142682571(var_1d57e6a36b8a76c, var_64bb57aa2d6e8b35.players, 250);
  objective_removeallfrommask(objectivemarkerid);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, objectivemarkerid);
  level thread function_a02e7879daaf2d33(var_1c4d0a52b5056c8e, var_1d57e6a36b8a76c);
  level thread function_cb9c455d248f43bb(var_1c4d0a52b5056c8e, var_1d57e6a36b8a76c);
  var_1d57e6a36b8a76c waittill(#"hash_6ee03989669684f4");
  var_4018dd9b053f390f = utility::getStructArray("pisces_vtol_surfing_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.45);
  level thread overlord::playconversation("pisces_karma_hack_vtol_complete", var_64bb57aa2d6e8b35.players);
  namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_3333138986fc32a4", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e.var_261e6593c1f614bf = {
    #difficulty: 1, #state: 2, #name: % "hash_3333138986fc32a4"};
  var_1d57e6a36b8a76c thread function_18f004d5bc474bca(var_1c4d0a52b5056c8e, "pickup_left", "pisces_vtol_flight_left", 1);
  var_1d57e6a36b8a76c thread function_18f004d5bc474bca(var_1c4d0a52b5056c8e, "car_factory_start", "pisces_vtol_first_ping", 1);
  var_1d57e6a36b8a76c thread function_18f004d5bc474bca(var_1c4d0a52b5056c8e, "car_factory_end", "pisces_vtol_second_ping", 1);
  var_1d57e6a36b8a76c thread function_7964d268a6973e86(var_1c4d0a52b5056c8e);
  level thread function_be730389ba7c1c5b(var_1c4d0a52b5056c8e, var_1d57e6a36b8a76c);
  var_1d57e6a36b8a76c waittill(#"car_factory_start");
  var_4018dd9b053f390f = utility::getStructArray("pisces_end_vtol_surfing_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.5);
  var_1d57e6a36b8a76c waittill(#"hash_f1308f80dfa669c0");
  var_4018dd9b053f390f = utility::getStructArray("pisces_end_vtol_surfing_respawn", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.6);
  var_1d57e6a36b8a76c waittill(#"hash_657597264d6c57cc");
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, objectivemarkerid);
  var_1c4d0a52b5056c8e notify(#"hash_fef3930053e0aa33");
}

function function_a02e7879daaf2d33(var_1c4d0a52b5056c8e, var_1d57e6a36b8a76c) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1d57e6a36b8a76c endon(#"hash_6ee03989669684f4");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(true) {
    if(var_1d57e6a36b8a76c.progress) {
      var_73862f863a72a63e = float(var_1d57e6a36b8a76c.progress);
      progress = mapfloat(0, 30, 0, 100, var_73862f863a72a63e);
      progress = int(progress);
      var_1c4d0a52b5056c8e namespace_261e6593c1f614bf::function_759924b87215156b(progress, 100, var_64bb57aa2d6e8b35.players);
    }

    wait 0.5;
  }
}

function function_cb9c455d248f43bb(var_1c4d0a52b5056c8e, var_1d57e6a36b8a76c) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1d57e6a36b8a76c endon(#"hash_6ee03989669684f4");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(true) {
    if(isDefined(var_1d57e6a36b8a76c.progress)) {
      var_73862f863a72a63e = float(var_1d57e6a36b8a76c.progress);
      progress = mapfloat(0, 30, 0, 100, var_73862f863a72a63e);

      if(progress >= 10) {
        break;
      }
    }

    wait 0.5;
  }

  level thread overlord::playconversation("pisces_vtol_hack_progress", var_64bb57aa2d6e8b35.players);
}

function function_7618aa395ace1204(var_1c4d0a52b5056c8e, origin, radius, script_notify) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(script_notify);
  var_5ed7d4383b903b70 = 0;
  distance = radius * radius;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(!var_5ed7d4383b903b70) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, origin) <= distance) {
        var_5ed7d4383b903b70 = 1;
        break;
      }
    }

    waitframe();
  }

  var_1c4d0a52b5056c8e notify(script_notify);
}

function function_3d35ec283782d3d0(var_1a00a5a2ba836d4d, var_64bb57aa2d6e8b35, dist) {
  foreach(struct in var_1a00a5a2ba836d4d) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(struct.origin, player.origin) <= dist) {
        return 1;
      }
    }
  }
}

function function_83619dc8b2d451f2() {
  var_638836375bbdfd02 = utility::getStructArray("pisces_step_02_center_struct", "targetname");
  var_43d5ab157834a085 = utility::array_random(var_638836375bbdfd02);

  if(!var_43d5ab157834a085) {
    return;
  }

  if(var_43d5ab157834a085.ents.size != 2) {
    assert("<dev string:x4b>");
    return;
  }

  return var_43d5ab157834a085;
}

function function_d16454167591693b(var_1c4d0a52b5056c8e, var_43d5ab157834a085, circle_radius, var_e21a4e4ab2fa08c1 = 500, var_ceb5041bbd60f9ab = "sat_ob_objectivemarker_location") {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  scriptables = var_43d5ab157834a085.ents;

  foreach(ent in var_43d5ab157834a085.ents) {
    if(ent.var_5ac2b33a07d16f6a.size <= 0) {
      level utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", ent);
    }

    ent.var_5ac2b33a07d16f6a[ent.var_5ac2b33a07d16f6a.size] = var_64bb57aa2d6e8b35;
  }

  var_8acf37bb8e644fd0 = function_74a8bcee7c974875(var_43d5ab157834a085.origin, 2500, 1);
  markerid = function_958b5aaa19d0bdd3(var_43d5ab157834a085.origin, var_64bb57aa2d6e8b35.players, var_e21a4e4ab2fa08c1, var_ceb5041bbd60f9ab);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, markerid, var_8acf37bb8e644fd0);
  thread function_7223fb300fa30c94(var_1c4d0a52b5056c8e, var_43d5ab157834a085, markerid, var_8acf37bb8e644fd0, scriptables);
}

function function_70f56db01bd9ddb1(var_1c4d0a52b5056c8e, var_43d5ab157834a085, var_ceb5041bbd60f9ab) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_66b824837ea099fb = var_43d5ab157834a085.var_66b824837ea099fb;

  if(var_66b824837ea099fb.var_5ac2b33a07d16f6a.size <= 0) {
    level utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", var_66b824837ea099fb);
  }

  var_66b824837ea099fb.var_5ac2b33a07d16f6a[var_66b824837ea099fb.var_5ac2b33a07d16f6a.size] = var_64bb57aa2d6e8b35;
  thread function_3d550c18da19bd9a(var_1c4d0a52b5056c8e, var_66b824837ea099fb, 1500, 1);
  thread function_5d59f10454b77754(var_1c4d0a52b5056c8e, var_66b824837ea099fb, var_43d5ab157834a085);
}

function function_3d550c18da19bd9a(var_1c4d0a52b5056c8e, scriptable, circle_radius = 1000, var_72f2b20fb6f167fd = 1) {
  var_8acf37bb8e644fd0 = function_74a8bcee7c974875(scriptable.origin, circle_radius);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_dc21504e32f2eda6 = undefined;

  if(var_72f2b20fb6f167fd) {
    var_dc21504e32f2eda6 = function_958b5aaa19d0bdd3(scriptable.origin, var_64bb57aa2d6e8b35.players, 1000, "sat_ob_objectivemarker_location");
  }

  function_ad748956f61194e7(var_1c4d0a52b5056c8e, scriptable, var_dc21504e32f2eda6, var_8acf37bb8e644fd0);
  thread function_b8673a79e23f0633(var_1c4d0a52b5056c8e, scriptable, scriptable.script_noteworthy, var_dc21504e32f2eda6, var_8acf37bb8e644fd0, circle_radius);
}

function function_b8673a79e23f0633(var_1c4d0a52b5056c8e, scriptable, var_4ada07a78193b9ff, objective_marker, var_d1ed4e61f424bba2, circle_radius) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(var_4ada07a78193b9ff);

  if(!isDefined(var_1c4d0a52b5056c8e.var_f37fc71d9fd2c856)) {
    var_1c4d0a52b5056c8e.var_f37fc71d9fd2c856 = 1;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  radius = circle_radius;
  var_c4ee686de4669900 = 3;
  var_c27509d6a4c00fd = 0;

  while(var_c27509d6a4c00fd < var_c4ee686de4669900 && var_1c4d0a52b5056c8e.var_f37fc71d9fd2c856) {
    search_radius = radius * radius / 3;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(scriptable.origin, player.origin) <= search_radius) {
        radius /= 2;
        var_3c64682afac31b6b = scriptable.origin + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius / 2;
        var_d1ed4e61f424bba2.origin = (var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius);
        var_c27509d6a4c00fd++;
      }
    }

    waitframe();
  }

  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, objective_marker, var_d1ed4e61f424bba2);
  markerid = function_958b5aaa19d0bdd3(scriptable.origin + (0, 0, 25), var_64bb57aa2d6e8b35.players);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, markerid);
  thread function_35d5d28d7dc77223(var_1c4d0a52b5056c8e, markerid, scriptable, undefined, var_4ada07a78193b9ff);
}

function function_7223fb300fa30c94(var_1c4d0a52b5056c8e, var_43d5ab157834a085, markerid, var_8acf37bb8e644fd0, scriptables, var_e92b29c2b1919b41 = 2000) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_5ed7d4383b903b70 = 0;
  var_667b546003f69cdc = var_e92b29c2b1919b41 * var_e92b29c2b1919b41;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(!var_5ed7d4383b903b70) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, var_43d5ab157834a085.origin) <= var_667b546003f69cdc) {
        var_5ed7d4383b903b70 = 1;
        break;
      }
    }

    waitframe();
  }

  var_1c4d0a52b5056c8e notify(#"hash_a34f82c52505d475");
  thread function_b6064ef3cc093038(var_1c4d0a52b5056c8e);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, markerid, var_8acf37bb8e644fd0);
  thread function_3f784ba7a59c07fa(var_1c4d0a52b5056c8e, scriptables, var_43d5ab157834a085);

  foreach(scriptable in scriptables) {
    thread function_3d550c18da19bd9a(var_1c4d0a52b5056c8e, scriptable);
  }

  var_1c4d0a52b5056c8e utility::waittill_all_in_array(["sat_ob_activity_pisces_step_02_a_interact", "sat_ob_activity_pisces_step_02_b_interact"]);
}

function function_3f784ba7a59c07fa(var_1c4d0a52b5056c8e, scriptables, var_43d5ab157834a085) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"hash_541c49d050ba6bc3");
  progress = 0;

  if(!isDefined(var_1c4d0a52b5056c8e.var_f37fc71d9fd2c856)) {
    var_1c4d0a52b5056c8e.var_f37fc71d9fd2c856 = 1;
  }

  while(true) {
    msg = var_1c4d0a52b5056c8e utility::waittill_any_in_array_return(["sat_ob_activity_pisces_step_02_a_interact", "sat_ob_activity_pisces_step_02_b_interact"]);

    foreach(scriptable in scriptables) {
      if(scriptable.script_noteworthy == msg) {
        var_3530f244dc40e73c = scriptable;
        break;
      }
    }

    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
    scriptables = arrayremove(scriptables, var_3530f244dc40e73c);
    var_3530f244dc40e73c.var_5ac2b33a07d16f6a = arrayremove(var_3530f244dc40e73c.var_5ac2b33a07d16f6a, var_64bb57aa2d6e8b35);

    if(var_3530f244dc40e73c.var_5ac2b33a07d16f6a.size <= 0) {
      level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", var_3530f244dc40e73c);
    }

    progress++;
    namespace_261e6593c1f614bf::function_759924b87215156b(progress, 2, var_64bb57aa2d6e8b35.players);
  }
}

function function_5d59f10454b77754(var_1c4d0a52b5056c8e, var_66b824837ea099fb, var_43d5ab157834a085) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"hash_2b6c460c1d79aff4");
  progress = 0;
  var_1c4d0a52b5056c8e waittill(#"sat_ob_activity_pisces_step_02_c_interact");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_66b824837ea099fb.var_5ac2b33a07d16f6a = arrayremove(var_66b824837ea099fb.var_5ac2b33a07d16f6a, var_64bb57aa2d6e8b35);

  if(var_66b824837ea099fb.var_5ac2b33a07d16f6a.size <= 0) {
    level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", var_66b824837ea099fb);
  }

  progress++;
  namespace_261e6593c1f614bf::function_759924b87215156b(progress, 1, var_64bb57aa2d6e8b35.players);
}

function function_c5252f9caa43458e(var_1c4d0a52b5056c8e, var_9c780437b659d928) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_636f255a94d01489 = 0;
  var_1348ae8d95a313d0 = function_958b5aaa19d0bdd3(var_9c780437b659d928.origin, var_64bb57aa2d6e8b35.players, 50, "sat_ob_objectivemarker_storymissionmain");
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, var_1348ae8d95a313d0);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    var_9c780437b659d928 enablescriptableplayeruse(player);
  }

  var_1c4d0a52b5056c8e.var_c93ae41ba8ecfc0 = 1;

  while(!var_636f255a94d01489) {
    var_9c780437b659d928 waittill(#"hash_1654571e780f94b6", player, var_60223267ea846f6a);

    foreach(var_9b04e2175c66d870 in var_64bb57aa2d6e8b35.players) {
      if(var_9b04e2175c66d870 == player) {
        var_636f255a94d01489 = 1;
        break;
      }
    }
  }

  function_96a7c9b33a270e68(var_1c4d0a52b5056c8e, undefined, var_1348ae8d95a313d0);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player equipment_mp::giveequipment("equip_" + "super_mega_jump", "secondary");
    maxammo = var_9c780437b659d928 equipment_mp::getequipmentmaxammo("equip_" + "super_mega_jump");
    player equipment_mp::setequipmentammo("equip_" + "super_mega_jump", maxammo);
    var_a5d12f916a781628 = player supers_mp::getsuperpointsneeded(undefined, #"tactical");
    player supers_mp::setsuperbasepoints(var_a5d12f916a781628, undefined, #"tactical");
  }

  wait 1;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player thread utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_89712717ea90983f", 3, 0, 1);
  }
}

function function_e8983f5325d65d6b(var_1c4d0a52b5056c8e, var_9c780437b659d928) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_9c780437b659d928 waittill(#"hash_1654571e780f94b6", player, var_60223267ea846f6a);
  var_1c4d0a52b5056c8e thread function_fde859de4858f491([player], "hint_war_machine", &"sat_ob/hint_use_war_machine_gamepad", &"sat_ob/hint_use_war_machine_kbm");
}

function function_28781482e28935df(var_1c4d0a52b5056c8e, var_43d5ab157834a085, radius = 500, script_notify) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  markerid = function_958b5aaa19d0bdd3(var_43d5ab157834a085.origin, var_64bb57aa2d6e8b35.players, 200);
  function_ad748956f61194e7(var_1c4d0a52b5056c8e, undefined, markerid);
  thread function_7618aa395ace1204(var_1c4d0a52b5056c8e, var_43d5ab157834a085.origin, radius, script_notify);
  var_1c4d0a52b5056c8e waittill(script_notify);
  function_25b294af9cb92199(var_1c4d0a52b5056c8e, undefined, markerid);
}

function function_e432d8fb586c6810(var_1c4d0a52b5056c8e, var_43d5ab157834a085) {
  if(var_43d5ab157834a085.script_noteworthy) {
    requestid = ai_spawn_director::function_80502e55e6a8229a(var_43d5ab157834a085.script_noteworthy);
    data = function_9b649316adcccbaa(requestid);

    if(data.status == 1) {
      ai_spawn_director::function_5c8b22954b3bfa37(requestid, &function_338e12e674aad19a, var_43d5ab157834a085);
      ai_spawn_director::function_b28d0dc6aeb87f0b(requestid, &function_18255fcd971038c2, var_43d5ab157834a085);
      ai_spawn_director::function_71b3c575c1426546(requestid, &function_53636239e84ec36c, var_43d5ab157834a085);
      function_ef57f478f96b050c(requestid, 1);
      childthread function_7867078581892126(var_1c4d0a52b5056c8e, var_43d5ab157834a085);
      childthread utility::function_5085f5ebc9b25c97("NOTIFY_PISCES_WATERTREATMENT_VTOL_REINFORCE_COMPLETE", 0.2, &ai_spawn_director::function_580d43812763f207, requestid, 2);
    }
  }
}

function function_53636239e84ec36c(requestid, userdata, agent, data) {
  if(userdata.var_66b824837ea099fb) {
    agent function_fa32376aaa88a7a2(userdata.var_66b824837ea099fb.origin, 2000);
  }

  if(isalive(agent) && agent.subclass == "ob_shielded") {
    agent.var_ee914ad666562200 = 1;
  }
}

function function_18255fcd971038c2(requestid, userdata, vtol) {
  var_66f828344b89a9be = ai_spawn_director::function_5d069e637e2d0a05(requestid);
  var_90dd60545b8c2245 = [];
  var_216baae8265fb6a = undefined;
  vtol waittill(#"unloaded");

  foreach(rider in vtol.riders) {
    var_66f828344b89a9be = arrayremove(var_66f828344b89a9be, rider);
  }

  foreach(agent in var_66f828344b89a9be) {
    if(isalive(agent) && agent.subclass == "ob_specop_bot") {
      var_216baae8265fb6a = agent;
      continue;
    }

    if(isalive(agent)) {
      var_90dd60545b8c2245[var_90dd60545b8c2245.size] = agent;
    }
  }

  if(var_216baae8265fb6a && var_90dd60545b8c2245) {
    namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);

    return;
  }
}

function function_338e12e674aad19a(requestid, userdata, wavenumber) {
  var_43d5ab157834a085 = userdata;

  if(!var_43d5ab157834a085.var_66b824837ea099fb) {
    return 0;
  }

  return var_43d5ab157834a085.var_66b824837ea099fb.reinforce;
}

function function_7867078581892126(var_1c4d0a52b5056c8e, var_43d5ab157834a085) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"hash_2b6c460c1d79aff4");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  radius = 900;
  distance = radius * radius;

  if(!var_43d5ab157834a085.var_66b824837ea099fb) {
    return;
  }

  var_43d5ab157834a085.var_66b824837ea099fb.reinforce = 0;

  while(true) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, var_43d5ab157834a085.var_66b824837ea099fb.origin) <= distance) {
        var_43d5ab157834a085.var_66b824837ea099fb.reinforce = 1;
        break;
      }
    }

    wait 0.1;
  }
}

function function_b478ccb36213eb3a(var_1c4d0a52b5056c8e, var_43d5ab157834a085) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  if(!var_43d5ab157834a085.script_noteworthy) {
    return;
  }

  var_2bc1956aeadd9afa = var_43d5ab157834a085.script_noteworthy + "_drones";
  var_fcc2ad89d891bc43 = utility::getStructArray(var_2bc1956aeadd9afa, "script_noteworthy");

  foreach(var_d9f255374a7007c0 in var_fcc2ad89d891bc43) {
    var_79a5d1b19829d994 = 2;

    if(var_64bb57aa2d6e8b35.players.size <= 2) {
      var_79a5d1b19829d994 = 1;
    }

    for(i = 0; i < var_79a5d1b19829d994; i++) {
      dronetype = "shock";

      if(utility::cointoss()) {
        dronetype = "explosive";
      }

      offset = (randomfloatrange(-40, 40), randomfloatrange(-40, 40), randomfloatrange(150, 200));
      var_87257f7ce1f35891 = utility::array_random(var_64bb57aa2d6e8b35.players);
      level.var_c63da770f8512d0e namespace_afd630c962d60666::function_b6314e90da277a0b(dronetype, var_87257f7ce1f35891, [var_d9f255374a7007c0.origin + offset]);
    }
  }
}

function function_4bdc9e1123ffe499() {}

function function_f1f1e3aff653ed26(squad, var_222727ae51abda5a, vo_alias) {
  wait var_222727ae51abda5a;
  var_4f9d2d74b02b03a0 = function_5ae5ebb567b2aa17(squad);

  if(isDefined(var_4f9d2d74b02b03a0)) {
    var_4f9d2d74b02b03a0 dialogue::say_self(vo_alias, 0);
  }
}

function private function_b21acf40cb955554(squad) {
  var_1c4d0a52b5056c8e = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_5abf87b4c52972d4 = utility::getStruct("s_evacuation_announcer_guild", "targetname");
  level.var_c2d590d0e4db3cd9 = utility::spawn_tag_origin();
  level.var_c2d590d0e4db3cd9.origin = var_5abf87b4c52972d4.origin;
  level.var_c2d590d0e4db3cd9 thread function_64da619edff24de1();
  level childthread function_d37cf8c3a55b8844(var_1c4d0a52b5056c8e);
}

function private function_d37cf8c3a55b8844(var_1c4d0a52b5056c8e) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  overlord::playconversation("pisces_intro_marshall_david_karma_start", var_64bb57aa2d6e8b35.players);
}

function private function_64da619edff24de1() {
  var_e450959d60e89891 = 3;

  for(i = 0; i < var_e450959d60e89891; i++) {
    self playSound("dx_wc_wari_clft_gpa1_alerthazardcontainme");
    wait 6;
    self playSound("dx_wc_wari_clft_gpa1_evacuationorderremai");
    wait 5;
    self playSound("dx_wc_wari_clft_gpa1_proceedtotheclosestg");
    wait 12;
  }
}

function private function_21db59568afa30ed(squad) {
  var_1c4d0a52b5056c8e = self;
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"hash_903aa03c2287e80a");
  var_1c4d0a52b5056c8e childthread function_fececeb0895dcb54(squad);
  var_1c4d0a52b5056c8e childthread function_8f4178815e8f8df1(squad);
  var_1c4d0a52b5056c8e childthread function_50fae1e5599aeb10(squad);
}

function private function_d1da25f78ec72beb(squad) {
  var_1c4d0a52b5056c8e = self;
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e childthread function_7c79c231d498c495(squad);
}

function private function_83860e6691c40f74(squad) {
  var_1c4d0a52b5056c8e = self;
  var_8165eef4a0d11b1d = getnoentvolumearray("trig_clifftown_pisces_guild_vo_initial_encounter", #targetname);
  var_7ef18d67fd8e8eb6 = getnoentvolumearray("trig_clifftown_pisces_guild_vo_combat", #targetname);

  foreach(trigger in var_8165eef4a0d11b1d) {
    level thread function_c346822ea402edda(var_1c4d0a52b5056c8e, trigger, "NOTIFY_PISCES_INTIAL_ENCOUNTER_ENGAGED");
  }

  foreach(trigger in var_7ef18d67fd8e8eb6) {
    level thread function_c346822ea402edda(var_1c4d0a52b5056c8e, trigger, "NOTIFY_PISCES_CLIFFTOWN_GUILD_VO", 0);
  }
}

function function_770f7884f659c9db(var_1c4d0a52b5056c8e, origin, radius) {
  var_1c4d0a52b5056c8e endon(#"reset");
  level endon(#"pisces_karma_scene_starts");
  var_1c4d0a52b5056c8e endon(#"hash_903aa03c2287e80a");
  level endon(#"flag_pisces_karma_scene_play");
  var_1c4d0a52b5056c8e notify(#"hash_4088c7127ff2f08d");
  var_5ed7d4383b903b70 = 0;
  distance = radius * radius;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(!var_5ed7d4383b903b70) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, origin) <= distance) {
        var_5ed7d4383b903b70 = 1;
        break;
      }
    }

    waitframe();
  }

  wait 8;
  overlord::playconversation("pisces_avalons_gone_to_hell_grotto_karma_arrives", var_64bb57aa2d6e8b35.players);
  wait 4.5;
  overlord::playconversation("pisces_clifftown_theyre_closing_in_on_the_grotto", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e notify(#"hash_1adc74f977bae8d3");
}

function function_f552b1b3f3b36bf1(var_1c4d0a52b5056c8e) {
  var_714f4bca4a2262e2 = [];
  var_63d39317b96a1a21 = [];
  var_ef090796a586d02c = 0;
  squad_leader = squad_utility::getsquadleader(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  if(namespace_299913de46d0a77::is_active(squad_leader, #"pisces_step_06")) {
    var_714f4bca4a2262e2 = ["pisces_shipyard_hot_jungle_conversation", "dx_wc_wari_rdtw_karm_bettergettothatconta"];
    var_ef090796a586d02c = 60;
  }

  var_4bb8a1d0b8201252 = utility::create_deck(var_714f4bca4a2262e2, 1, 1);
  var_f66207cc8525e0b8 = utility::create_deck(var_63d39317b96a1a21, 1, 1);
  namespace_a44ea015d13493::function_dc4e170d2a0bcc7b(var_1c4d0a52b5056c8e, var_4bb8a1d0b8201252, var_f66207cc8525e0b8, 60, var_ef090796a586d02c);
}

function function_3f5b567a763bf0ae(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"pisces_intro_complete");
  Karma = utility::getStruct("pisces_karma_grotto_interact", "targetname");
  thread function_770f7884f659c9db(var_1c4d0a52b5056c8e, Karma.origin, 9000);
}

function private function_a89ff6baf2b40baf() {
  var_1c4d0a52b5056c8e = self;
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"pisces_step_01_weapon_cache");
  wait 40;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  overlord::playconversation("pisces_intro_menendez_conversation_harper_david", var_64bb57aa2d6e8b35.players);
}

function function_b6064ef3cc093038(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"sat_ob_activity_pisces_step_02_a_interact");
  var_1c4d0a52b5056c8e endon(#"sat_ob_activity_pisces_step_02_b_interact");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  overlord::playconversation("pisces_water_treatment_plant_arrival", var_64bb57aa2d6e8b35.players);
  var_1c4d0a52b5056c8e endon(#"hash_2ae355cc03eee2e5");
  wait 2;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_guia_damnitintruders");
  wait 2;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_guig_whataretheydoinghere");
  wait 2;
  overlord::playconversation("pisces_water_treatment_plant_inceneration_protocol", var_64bb57aa2d6e8b35.players);
  wait 5;
  overlord::playevent("pisces_biometric_look_for_bodies_extract_data_karma", var_64bb57aa2d6e8b35.players);
  wait 3;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_guie_itsthoseassholes");
  wait 2;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_guie_getridofem");
  wait 3;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_gui6_dontletemnearanythin");
}

function function_988fffa1571389b0(var_1c4d0a52b5056c8e) {
  self notify(#"hash_e482abe08b5a30c0");
  self endon(#"hash_e482abe08b5a30c0");
  var_1c4d0a52b5056c8e endon(#"reset");
  var_1c4d0a52b5056c8e endon(#"hash_541c49d050ba6bc3");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  collected = 0;

  while(true) {
    var_1c4d0a52b5056c8e utility::waittill_any_in_array(["sat_ob_activity_pisces_step_02_a_interact", "sat_ob_activity_pisces_step_02_b_interact", "sat_ob_activity_pisces_step_02_c_interact"]);
    var_1c4d0a52b5056c8e namespace_a44ea015d13493::function_a75a6225c05ffc2a();
    collected++;

    switch (collected) {
      case 1:
        var_1c4d0a52b5056c8e notify(#"hash_2ae355cc03eee2e5");
        level thread overlord::playconversation("pisces_biometric_this_place_a_morgue_chip_1", var_64bb57aa2d6e8b35.players);
        wait 3;
        function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_guig_theyremessingwiththe");
        wait 1;
        function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_gui6_stopthem");
        wait 3;
        function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_bdsr_gui6_taketheshot");
        break;
      case 2:
        level thread overlord::playconversation("pisces_biometric_got_lucky_getting_close_chip_2", var_64bb57aa2d6e8b35.players);
        var_1c4d0a52b5056c8e notify(#"hash_b4122504fb02a668");
        break;
      default:
        level thread overlord::playconversation("pisces_biometric_baseline_matched_3", var_64bb57aa2d6e8b35.players);
        break;
    }
  }
}

function function_90be8b11528d669b(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  var_1c4d0a52b5056c8e waittill(#"hash_b4122504fb02a668");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  wait 3;
  level thread overlord::playconversation("pisces_biometric_search_holdout_guild", var_64bb57aa2d6e8b35.players);
}

function function_6b032f2f36a742e2(var_1c4d0a52b5056c8e, origin, radius) {
  var_1c4d0a52b5056c8e endon(#"reset");
  var_5ed7d4383b903b70 = 0;
  distance = radius * radius;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  while(!var_5ed7d4383b903b70) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(player.origin, origin) <= distance) {
        var_5ed7d4383b903b70 = 1;
        break;
      }
    }

    waitframe();
  }

  var_1c4d0a52b5056c8e thread function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_kinetic_jump", &"sat_ob/hint_kinetic_jump_gamepad", &"sat_ob/hint_kinetic_jump_kbm");
  overlord::playconversation("pisces_vtol_hack_approach", var_64bb57aa2d6e8b35.players);
}

function private function_fececeb0895dcb54(squad) {
  level endon(#"flag_pisces_karma_scene_play");
  level endon(#"pisces_karma_scene_starts");
  self waittill(#"NOTIFY_PISCES_INTIAL_ENCOUNTER_ENGAGED");
  level thread overlord::playconversation("pisces_intro_guild_combat_first_encounter", squad);
}

function private function_8f4178815e8f8df1(squad) {
  var_1c4d0a52b5056c8e = self;
  level endon(#"pisces_karma_scene_starts");
  level endon(#"hash_4088c7127ff2f08d");
  self waittill(#"hash_860a4efb70fba5d1");
  wait 3;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  thread function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_black_hat", &"sat_ob_story_missions_capricorn/black_hat_hint", &"sat_ob_story_missions_capricorn/black_hat_hint", 5);
  overlord::playconversation("pisces_watch_out_for_guild_vtol", squad);
  self waittill(#"hash_5878e448a6cfaab5");
}

function private function_50fae1e5599aeb10(squad) {
  level endon(#"flag_pisces_karma_scene_play");
  level endon(#"pisces_karma_scene_starts");
  var_1c4d0a52b5056c8e = self;
  var_1c4d0a52b5056c8e waittill(#"hash_1adc74f977bae8d3");

  for(count = 0; count < 4; count++) {
    self waittill(#"NOTIFY_PISCES_CLIFFTOWN_GUILD_VO");

    switch (count) {
      case 0:
        level thread overlord::playconversation("pisces_clifftown_fight_fan_out_dont_let_her_escape", squad);
        break;
      case 1:
        level thread overlord::playconversation("pisces_clifftown_fight_this_crew_with_her", squad);
        break;
      case 2:
        level thread overlord::playconversation("pisces_clifftown_no_one_else_gets_by", squad);
        break;
      case 3:
        level thread overlord::playconversation("pisces_clifftown_dont_let_em_slip_through", squad);
        break;
    }
  }

  self notify(#"hash_7d76e2222ea9c50d");
}

function private function_7c79c231d498c495(squad) {
  self waittill(#"hash_3882cfa9a0adb7b2");
  level thread overlord::playevent("pisces_guild_water_treatment_backup", squad);
}

function function_18f004d5bc474bca(var_1c4d0a52b5056c8e, var_a509828140e9c2fb, event_ref, var_f36da5a54b41436c) {
  vtol = self;
  var_1c4d0a52b5056c8e endon(#"reset");
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol waittill(var_a509828140e9c2fb);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    parent = player getmovingplatformparent();

    if(event_ref && parent == vtol) {
      if(var_f36da5a54b41436c) {
        level thread overlord::playconversation(event_ref, [player]);
        continue;
      }

      level thread overlord::playevent(event_ref, [player]);
    }
  }
}

function function_be730389ba7c1c5b(var_1c4d0a52b5056c8e, vtol) {
  var_1c4d0a52b5056c8e endon(#"reset");
  wait 2;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    parent = player getmovingplatformparent();

    if(parent != vtol) {
      overlord::playconversation("pisces_players_ground", [player]);
    }
  }

  wait 20;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    parent = player getmovingplatformparent();

    if(parent != vtol) {
      overlord::playconversation("pisces_banter_confidence_on_insider_conv", [player]);
    }
  }
}

function function_376d8a21fb5b1559(var_1c4d0a52b5056c8e) {
  var_1c4d0a52b5056c8e endon(#"NOTIFY_PISCES_SQUAD_NEAR_JUGGERBOT");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  wait 1;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_shpy_guif_wevegotaproblem");
  wait 3;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_shpy_guia_thosebastardsfromthe");
  wait 2;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_shpy_gui6_howdtheygethere");
  overlord::playconversation("pisces_shipyard_bridges_intro", var_64bb57aa2d6e8b35.players);
  wait 6;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_shpy_guif_sealofftheyard");
  wait 15;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_shpy_guif_theyreheadingforthed");
  wait 6;
  function_f1f1e3aff653ed26(var_64bb57aa2d6e8b35.players, 0, "dx_wc_wari_shpy_guie_lockdownthedocks");
}

function function_7964d268a6973e86(var_1c4d0a52b5056c8e) {
  vtol = self;
  var_1c4d0a52b5056c8e endon(#"reset");
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol waittill(#"hash_2e2f1530129c5447");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);
  function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_wingsuit_deploy", &"sat_ob/hint_wingsuit_deploy");
}

function function_47500c7f7436da6e() {
  var_1c4d0a52b5056c8e = self;
  var_1c4d0a52b5056c8e endon(#"reset");
  var_471168ab1ac9e360 = getnoentvolumearray("pisces_ascender_toast_trigger", #targetname)[0];

  while(true) {
    var_471168ab1ac9e360 waittill(#"trigger", ent);
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

    if(arraycontains(var_64bb57aa2d6e8b35.players, ent)) {
      function_fde859de4858f491([ent], "hint_ascenders", &"sat_ob/hint_ascenders");
    }
  }
}

function function_fde859de4858f491(players, var_df5b90e716ef83a7 = "hint_wingsuit_deploy", var_f6265b75eb751fe1 = &"sat_ob/bigmap_avalon", var_d0f27fc78fd36d9a, delay = 0) {
  wait delay;

  foreach(player in players) {
    if(var_d0f27fc78fd36d9a && !player usinggamepad()) {
      player utility::callsharedfunc(#"hint", #"add_simple", var_df5b90e716ef83a7, var_d0f27fc78fd36d9a, 10);
      continue;
    }

    player utility::callsharedfunc(#"hint", #"add_simple", var_df5b90e716ef83a7, var_f6265b75eb751fe1, 10);
  }
}

function function_c9b90cfea8188a9() {}

function private function_ee55d35a02139f0e() {
  self endon(#"hash_dc5fcb8b5f6abcd6");
  var_da4417cdfe3f78ab = self.var_b3c4f79b8c302cda / self.var_97e2aacbf618e289;

  if(!self.trigger) {
    return;
  }

  while(true) {
    childthread function_8d23e997653ec71b(self.var_c50975df917250a5);
    var_c48605a69d4de5b0 = 0;

    while(var_c48605a69d4de5b0 < self.var_97e2aacbf618e289) {
      childthread function_ef5d9255058ac86e(self.trigger, self.trigger_radius);
      var_c48605a69d4de5b0++;
      wait var_da4417cdfe3f78ab;
    }

    childthread function_ef5d9255058ac86e(self.trigger, self.trigger_radius);
    childthread function_8d23e997653ec71b(self.var_c50975df917250a5, 0);
    wait self.var_940c9c31c2951824;
  }
}

function private function_99c1974c4ccbbe06(player) {
  electric_switch = self;
  electric_switch utility::function_7c10ea82c1e305b8("electrical_box", "unusable_off");
  electric_switch utility::function_7c10ea82c1e305b8("electrical_sparks", "off");
  electric_switch utility::function_7c10ea82c1e305b8("switch_sfx", "sfx_switch_off");
  electric_switch.var_531da998eb836b5e notify(#"hash_dc5fcb8b5f6abcd6");
  function_8d23e997653ec71b(electric_switch.var_531da998eb836b5e.var_c50975df917250a5, 0);
  wait electric_switch.var_531da998eb836b5e.var_dfbe1f8eaf30d30a;
  electric_switch.var_531da998eb836b5e thread function_ee55d35a02139f0e();
  electric_switch utility::function_7c10ea82c1e305b8("electrical_box", "on");
  electric_switch utility::function_7c10ea82c1e305b8("electrical_sparks", "on");
  electric_switch utility::function_7c10ea82c1e305b8("switch_sfx", "sfx_switch_on");
}

function private function_ef5d9255058ac86e(trigger, trigger_radius) {
  var_2cb9fba4482b9d09 = 5;
  shock_duration = 6;

  if(!trigger) {
    return;
  }

  nearbyplayers = getplayersinradius(trigger.origin, trigger_radius);

  foreach(player in nearbyplayers) {
    if(player istouching(trigger)) {
      thread function_5def29db18a37067(player, shock_duration, var_2cb9fba4482b9d09);
    }
  }
}

function private function_8d23e997653ec71b(var_c50975df917250a5, var_bcbff0270055a8e5 = 1) {
  foreach(var_669f70e91089aa48 in var_c50975df917250a5) {
    if(var_bcbff0270055a8e5) {
      if(!var_669f70e91089aa48.var_69a5c07987659cdf) {
        if(!isDefined(level._effect[var_669f70e91089aa48.script_noteworthy])) {
          assertmsg("<dev string:x84>" + (isxhash(var_669f70e91089aa48.script_noteworthy) ? getxhashsourcename(var_669f70e91089aa48.script_noteworthy) : var_669f70e91089aa48.script_noteworthy) + "<dev string:x88>");
          break;
        }

        var_669f70e91089aa48.var_69a5c07987659cdf = spawnfx(utility::getfx(var_669f70e91089aa48.script_noteworthy), var_669f70e91089aa48.origin, anglesToForward(var_669f70e91089aa48.angles));
      }

      triggerfx(var_669f70e91089aa48.var_69a5c07987659cdf);
      playsoundatpos(var_669f70e91089aa48.origin, "evt_pisces_electric_pool");
      continue;
    }

    if(!var_bcbff0270055a8e5 && var_669f70e91089aa48.var_69a5c07987659cdf) {
      var_669f70e91089aa48.var_69a5c07987659cdf delete();
      var_669f70e91089aa48.var_69a5c07987659cdf = undefined;
    }
  }
}

function private function_5def29db18a37067(victim, shock_duration, damage) {
  victim endon(#"disconnect");

  if(!isPlayer(victim)) {
    return;
  }

  victim shock_stick::function_904e61c3aefb61c2(1);

  if(victim.revivingteammate) {
    victim.var_45ab03788f1a0a4d = 1;
  }

  victim utility::function_32b24db3127bff40("shockStickVfx", "vfx_start");
  victim dodamage(damage, victim.origin, victim, victim, "MOD_UNKNOWN", undefined, "none", undefined, 65536);

  if(!victim.islaststand) {
    gestureref = "vm_ges_shockstick_react";
    curweapon = utility::function_64003742d8f5c781(victim getcurrentweapon());

    if(victim isswitchingweapon()) {
      var_c872f0924b2c4aeb = victim function_ca1904a5dd87fd53();

      if(var_c872f0924b2c4aeb) {
        curweapon = utility::function_64003742d8f5c781(var_c872f0924b2c4aeb);
      }
    }

    if(weapon::isfistweapon(curweapon)) {
      gestureref = "vm_ges_shockstick_react_fists";
    }

    var_82d487f644ca8867 = victim getheldoffhand();

    if(isDefined(curweapon) && curweapon.basenamehash != % "none" && !weapon::isakimbo(curweapon) && (isnullweapon(var_82d487f644ca8867) || !var_82d487f644ca8867.var_ce6d3fe64c890912)) {
      var_e5f38235339f5503 = 5;

      while(var_e5f38235339f5503 > 0 && !isnullweapon(curweapon) && !victim isgestureplaying(gestureref) && !victim.islaststand) {
        victim forceplaygestureviewmodel(gestureref);
        waitframe();
        var_e5f38235339f5503--;
        curweapon = utility::function_64003742d8f5c781(victim getcurrentweapon());
      }
    }
  }

  victim startforcedfire();
  victim shock_stick::function_ef03efbecb279b8a(1);
  victim setmovespeedscale(0.8);
  victim setempjammed(1);
  wait shock_duration;

  if(!victim) {
    return;
  }

  victim shock_stick::function_904e61c3aefb61c2(0);
  victim stopgestureviewmodel(gestureref);
  victim stopforcedfire();
  victim utility::function_32b24db3127bff40("shockStickVfx", "off");
  victim shock_stick::function_ef03efbecb279b8a(0);
  victim setmovespeedscale(1);
  victim setempjammed(0);
}

function function_b901ac51e5fe584d() {}

function function_f49b36c86fb00e12() {
  level utility::flag_wait("flag_pisces_vtol_surfing_start");
  level thread function_3db79199abff84d1();
}

function function_3db79199abff84d1(heli_ref) {
  var_b3c31f7f53c026fd = utility::getStruct("pisces_vtol_spawn", "targetname");
  spawn_ref = {};
  spawn_ref.origin = var_b3c31f7f53c026fd.origin + (0, 0, 10);
  vtol = function_fea60f3b1ce187df(var_b3c31f7f53c026fd.origin, var_b3c31f7f53c026fd.angles, %"hash_3de08ee4ce53144f");
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol thread function_6af93316c49097d3();
  vtol thread function_208437a931520f76();
  vtol thread function_586dd8500725ebf3(vtol);
  vtol thread function_8fc97d0badc26b3();
  vtol thread function_dfa8397c1511f8de();
  vtol thread function_16c7793363d11fa2();
  waitframe();
  vtol thread follow_path(var_b3c31f7f53c026fd);
  vtol waittill(#"hash_657597264d6c57cc");
  vtol thread vtol_crash();
}

function function_fea60f3b1ce187df(spawn_location, spawn_angles, var_39f9fc210c19a1b3) {
  spawnnode = spawnStruct();
  spawnnode.origin = spawn_location;
  spawnnode.angles = spawn_angles;
  var_6434572d2f2dc708 = var_39f9fc210c19a1b3;
  spawnnode.vehicletype = var_6434572d2f2dc708;
  spawnnode.targetname = "sat_ob_pisces_vtol";
  spawnnode.team = "team_hundred_ninety";
  vtol = namespace_28acf6540b1bc740::function_6e45a2d6c3928441(spawnnode, var_39f9fc210c19a1b3, 0, 1);
  vehicle_tracking::register_instance(vtol);
  vtol.team = "team_hundred_ninety";
  vtol setvehicleteam("team_hundred_ninety");
  vtol vehicle_damage::set_can_damage(0);
  vtol.var_300686ebe3a78e39 = 1;
  vtol.var_24954f14e27b448d = 0;
  vtol.var_1c590489c81560c9 = 1;
  vtol.var_5e585054698af751 = 1;
  vtol sethoverparams(35, 15, 15);
  vtol setyawspeed(20, 45, 45, 0.05);
  vtol setmaxpitchroll(10, 10);
  vtol forcenetfieldhighlod(1);
  vtol thread function_a071100741971776(1);
  Ramp = vtol function_809b5ea6d595f54c();
  vtol.Ramp = Ramp;
  return vtol;
}

function function_ebb4b708b620d56d() {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");
  checks = 0;

  while(true) {
    nearby_players = getplayersinradius(vtol.origin, 2000);
    count = vtol function_b3f9c4df5070f658(nearby_players);

    if(nearby_players.size > 0 && count >= nearby_players.size) {
      checks += 4;
    } else if(count > 0) {
      checks++;
    } else {
      checks--;
    }

    checks = maxint(checks, 0);
    vtol.progress = checks;

    if(checks >= 30) {
      break;
    }

    wait 0.5;
  }

  vtol.team = level.players[0].team;
  vtol setvehicleteam(level.players[0].team);
}

function function_b3f9c4df5070f658(nearby_players) {
  vtol = self;
  count = 0;

  foreach(player in nearby_players) {
    var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

    if(var_950c5eed6692bff6.var_95187d00e551cc6 == "pisces_step_03") {
      parent = player getmovingplatformparent();

      if(parent == vtol) {
        count++;
      }
    }
  }

  return count;
}

function function_6af93316c49097d3() {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol waittill(#"hash_f1308f80dfa669c0", target_node);
  var_b019719ed237b270 = utility::getStructArray("pisces_rocket_spawn", "targetname");
  vtol stoploopsound();
  vtol playLoopSound("evt_pisces_rpg_alarm_fast_lp");

  foreach(spawn_struct in var_b019719ed237b270) {
    v_forward = anglesToForward(vtol.angles);
    v_up = anglestoup(vtol.angles);
    magicbullet("sat_la_fang_mp", spawn_struct.origin, vtol.origin + v_up * -200 + v_forward * 1000);
    wait 0.65;
  }
}

function function_dfa8397c1511f8de() {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol waittill(#"hash_3b535275e18fc08a");
  vtol playLoopSound("evt_pisces_rpg_alarm_lp");
  vtol playSound("veh_vtol_warship_impact_heavy");
  vtol setscriptablepartstate("body_damage_medium", "on");
  vtol setscriptablepartstate("glass", "bullet_damage");
  vtol setscriptablepartstate("blinking_lights", "on");
}

function function_16c7793363d11fa2() {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol waittill(#"hash_f1308f80dfa669c0");
  players = getplayersinradius(vtol.origin, 2000);
  playFXOnTag(utility::getfx("pisces_vtol_explode_air"), vtol, "tag_origin");
  var_1ca241967b48a59b = snd::play([0.05, "veh_vtol_warship_engine_explode"], [vtol, (0, 0, 24)]);
  var_1ca241967b48a59b forcenetfieldhighlod(1);
  var_1ca241967b48a59b utility::delaycall(0.25, &playsound, "veh_vtol_warship_impact_heavy");

  foreach(player in players) {
    parent = player getmovingplatformparent();

    if(parent == vtol) {
      up = anglestoup(player.angles);
      forward = anglesToForward(vtol.angles);
      player setOrigin(player.origin + (0, 0, 20));
      player function_a4a572d8d09b0f46();
      player setvelocity(up * 1000 + forward * -150);
    }
  }

  wait 0.2;
  vtol vehicle_allowplayerstandon(0);
}

function function_8fc97d0badc26b3() {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");

  while(true) {
    vtol waittill(#"stealth_event", target_node);
    structs = target_node utility::get_linked_structs();

    foreach(struct in structs) {
      broadcaststealthevent(vtol, "combat", undefined, struct.origin);
    }
  }
}

function function_208437a931520f76() {
  vtol = self;
  var_8b9664d0bacc28b2 = utility::getStructArray("pisces_rocket_soldier_spawn_01", "targetname");
  var_8b9663d0bacc267f = utility::getStructArray("pisces_rocket_soldier_spawn_02", "targetname");
  var_8b9662d0bacc244c = utility::getStructArray("pisces_rocket_soldier_spawn_03", "targetname");
  var_9d181b9adaee7836 = function_29cc086f1c4acfca(var_8b9664d0bacc28b2, vtol);
  var_9d181a9adaee7603 = function_29cc086f1c4acfca(var_8b9663d0bacc267f, vtol);
  var_9d18199adaee73d0 = function_29cc086f1c4acfca(var_8b9662d0bacc244c, vtol);
  vtol waittill(#"hash_657597264d6c57cc");
  function_6838782d653fa210(var_9d181b9adaee7836);
  function_6838782d653fa210(var_9d181a9adaee7603);
  function_6838782d653fa210(var_9d18199adaee73d0);
}

function function_29cc086f1c4acfca(var_b019719ed237b270, vtol) {
  groupid = ai_spawn_director::function_e19f6a00c4bb7490("pisces_rocket_soldiers", 0, 1, 1);
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", groupid, &function_d13d827b6cfbd714, vtol);

  foreach(spawn_struct in var_b019719ed237b270) {
    ai_spawn_director::function_9893a28f1d682a28(groupid, "sat_ob_enemy_specialist_rocketeer", spawn_struct.origin, spawn_struct.angles, 1, 1, 1, "team_hundred_ninety", undefined, undefined, undefined, undefined, 5);
  }

  return groupid;
}

function function_586dd8500725ebf3(vtol) {
  requestid = ai_spawn_director::function_80502e55e6a8229a("pisces_vtol_ride_cliff_enc");
  data = function_9b649316adcccbaa(requestid);

  if(data.status == 1) {
    ai_spawn_director::function_71b3c575c1426546(requestid, &function_d13d827b6cfbd714, vtol);
    function_ef57f478f96b050c(requestid, 1);
  }
}

function function_d13d827b6cfbd714(requestid, vtol, agent, data) {
  agent.favoriteenemy = vtol;
  agent function_fa32376aaa88a7a2(agent.origin, 6500);
}

function function_27de374d301224d4() {
  level endon(#"game_ended");

  while(true) {
    result = function_d7a6a3aa35eea019();

    if(result) {
      break;
    }

    wait 0.1;
  }

  wait 10;
  function_3db79199abff84d1();
}

function function_d7a6a3aa35eea019() {
  foreach(var_1c4d0a52b5056c8e in level.var_42dab0e41aeeb067) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

      if(var_950c5eed6692bff6.var_95187d00e551cc6 == "pisces_step_06") {
        return true;
      }
    }
  }

  return false;
}

function private function_157766a53eeb2321() {
  vtol = self;
  vtol notify(#"hash_c5756aeaf0f38f2");
  var_d92c77a36e405d = spawnscriptable("sat_ob_pisces_vtol_explode_main", vtol.origin, vtol.angles);
  var_1ca241967b48a59b = snd::play([0.05, "veh_vtol_warship_explode"], [vtol, (0, 0, 60)]);
  var_1ca241967b48a59b forcenetfieldhighlod(1);
  level thread function_c137bc4d520e6d18(var_d92c77a36e405d);
  vtol vehicle_damage::explode();
  vtol radiusdamage(vtol.origin, 1024, 9999, 9998, vtol, "MOD_EXPLOSIVE");
  waitframe();
  var_1ca241967b48a59b utility::delaycall(0.25, &playsound, "veh_vtol_warship_engine_explode");
  var_1ca241967b48a59b utility::delaycall(0.5, &playsound, "veh_vtol_warship_impact_heavy");
  agents = getaiarrayinradius(vtol.origin, 1024, "team_hundred_ninety");

  foreach(agent in agents) {
    agent dodamage(99999, vtol.origin, vtol, undefined, "MOD_EXPLOSIVE");
  }

  vtol function_4b939ee7049a6c6b();
}

function function_c137bc4d520e6d18(var_d92c77a36e405d) {
  wait 20;
  var_d92c77a36e405d freescriptable();
}

function private function_4b939ee7049a6c6b() {
  vtol = self;

  if(isDefined(vtol.turret)) {
    vtol.turret setentityowner(undefined);

    if(isDefined(vtol.turret.firetarget)) {
      vtol.turret.firetarget delete();
    }
  }

  vtol vehicle_damage::set_can_damage(1);
  vehicle_tracking::deregister_instance(vtol);
  vtol.Ramp delete();
  vehicle_tracking::delete_vehicle(vtol);
}

function private function_809b5ea6d595f54c() {
  var_c2e1e07fa4abfd = self gettagorigin("tag_ramp_lower_animate");
  var_188150528118979a = self gettagangles("tag_ramp_lower_animate");
  Ramp = spawn("script_model", var_c2e1e07fa4abfd);
  Ramp.angles = var_188150528118979a;
  Ramp setModel(%"veh_sat_mil_air_vtol_buzzard_ramp_lower");
  Ramp linkTo(self, "tag_ramp_lower_animate");
  Ramp.parent = self;

  if(self.var_b69574d70876a99) {
    Ramp hide();
  }

  Ramp thread damage::monitordamage(self.maxhealth, "none", &namespace_cf9a4f547edbca10::function_16e6097399a5dc2c, &namespace_cf9a4f547edbca10::function_16e6097399a5dc2c, 1);
  return Ramp;
}

function private function_37a0dbe2bdc3e74d(goalpos = self.origin, stopatgoal = 0, var_5197ba25f206c925 = 50, var_4a88447cc8119c69 = 1, var_95e620bd6ca41487 = 1000, speed = 60, goalyaw) {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");
  vtol setneargoalnotifydist(var_5197ba25f206c925);
  goalheight = goalpos[2];

  if(var_4a88447cc8119c69) {
    goalheight = function_cb6673ea89ac3d02(goalpos[0], goalpos[1], var_95e620bd6ca41487);
  }

  var_27ac9934915b21a5 = (goalpos[0], goalpos[1], goalheight);
  goalyaw = goalyaw ?? vectortoyaw(var_27ac9934915b21a5 - self.origin);
  self vehicle_helisetai(var_27ac9934915b21a5, speed, undefined, undefined, 1, 1, goalyaw, 0, 0, stopatgoal, 0, 0, stopatgoal);
}

function private follow_path(var_30085f70fc117162) {
  vtol = self;
  vtol endon(#"death");
  vtol endon(#"crashing");

  for(current_node = var_30085f70fc117162; current_node.target; current_node = target_node) {
    target_node = utility::getStruct(current_node.target, "targetname");

    if(target_node.script_noteworthy == "pickup_spot") {
      vtol thread function_37a0dbe2bdc3e74d(target_node.origin, 1, 200, 1, 275, target_node.speed);
    } else {
      vtol thread function_37a0dbe2bdc3e74d(target_node.origin, 0, 500, 1, target_node.height, target_node.speed);
    }

    vtol setrotorsactive(1);
    vtol waittill(#"near_goal");

    if(target_node.script_noteworthy) {
      vtol notify(target_node.script_noteworthy, target_node);
    }

    if(target_node.script_noteworthy == "pickup_spot") {
      function_b882cb1e5040b06b();
      wait 3;
      level thread function_f49b36c86fb00e12();
      continue;
    }

    if(target_node.script_noteworthy == "wait") {
      wait 5;
    }
  }

  vtol notify(#"hash_657597264d6c57cc");
}

function function_b882cb1e5040b06b() {
  vtol = self;
  level.var_c8edf8be9ed4eda1 = vtol;
  vtol function_ebb4b708b620d56d();
  utility::flag_clear("flag_pisces_vtol_surfing_start");
  vtol notify(#"hash_6ee03989669684f4");
  level.var_c8edf8be9ed4eda1 = undefined;
  level thread function_8d8ed554cd1270d3();
}

function function_170890e44a13b90a() {
  vtol = self;
  var_7002a144b4b849f2 = level.players[0] calloutmarkerping::function_81aa43aad6e47820(vtol getentitynumber());
  vtol thread calloutmarkerping::function_3c501da3379eca0a(level.players[0], var_7002a144b4b849f2, ["death", "crashing"], undefined, 30);
}

function function_cb6673ea89ac3d02(x, y, var_95e620bd6ca41487) {
  groundheight = function_a266b209b93f56ce(x, y);
  trueheight = groundheight + var_95e620bd6ca41487;
  return trueheight;
}

function private function_a071100741971776(delay) {
  self endon(#"death");
  self endon(#"crashing");
  wait delay;
  self setscriptablepartstate("engine", "on_all", 1);
  self setscriptablepartstate("blinking_lights", "on", 0);
  self setscriptablepartstate("thrusters", "horizontal", 1);
  wait 1;
  self setscriptablepartstate("thrusters", "dynamic", 1);
}

function private function_a266b209b93f56ce(x, y) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  z = -99999;
  currz = self.origin[2] + 2000;
  minz = 0;
  ignorelist = [self];
  trc = trace::sphere_trace((x, y, currz), (x, y, z), 50, ignorelist, undefined, 1);

  if(trc["position"][2] < minz) {
    hightrace = minz;
  } else {
    hightrace = trc["position"][2];
  }

  return hightrace;
}

function function_f22eda33589da5e2(goal, var_5197ba25f206c925) {
  heli = self;
  heli endon(#"death");
  dist = var_5197ba25f206c925 * var_5197ba25f206c925;

  while(true) {
    if(distancesquared(heli.origin, goal) <= dist) {
      break;
    }

    waitframe();
  }

  heli notify(#"hash_66b9a70c077ff887");
}

function private vtol_crash(speed = 60, weaponkilledby) {
  vtol = self;
  vtol clearlookatent();
  vtol setscriptablepartstate("engine", "off", 0);
  vtol setscriptablepartstate("blinking_lights", "on", 0);
  vtol setscriptablepartstate("body_damage_heavy", "on", 0);
  vtol vehicle_setspeed(speed, 30, 60);
  vtol setmaxpitchroll(10, 10);
  playFXOnTag(utility::getfx("pisces_vtol_fire_trail"), vtol, "tag_origin");
  var_c611f6e9faf1da57 = utility::getStruct("pisces_vtol_crash_location", "targetname");

  if(!var_c611f6e9faf1da57) {
    vtol function_157766a53eeb2321();
    return;
  }

  vtol thread function_13a7b7feae537550(240);
  vtol thread function_37a0dbe2bdc3e74d(var_c611f6e9faf1da57.origin, 0, 40, 0);
  vtol thread function_cccd4d46d31f96aa(var_c611f6e9faf1da57.origin);
}

function private function_cccd4d46d31f96aa(var_629e0f44e9254cd) {
  vtol = self;

  for(var_6100f7d0b1061bbd = distance(vtol.origin, var_629e0f44e9254cd); true; var_6100f7d0b1061bbd = var_b4b6a32e269bef7e) {
    wait 0.25;
    var_b4b6a32e269bef7e = distance(vtol.origin, var_629e0f44e9254cd);

    if(var_6100f7d0b1061bbd - var_b4b6a32e269bef7e <= 0) {
      vtol function_157766a53eeb2321();
      break;
    }
  }
}

function function_13a7b7feae537550(speed = 180) {
  vtol = self;
  vtol endon(#"death");
  snd::play([0.05, "veh_ob_vtol_warship_crash_deathspin_explo"], [vtol, (0, 0, 60)]);
  vtol setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(vtol)) {
    vtol settargetyaw(vtol.angles[1] + speed * 0.5);
    wait 0.5;
  }
}

function function_94fcd05371a93fad() {}

function function_e96ae41dd58c1d13() {
  thread function_45ea69f64a2630f6("trig_clifftown_pisces_intro_vtol_01");
  thread function_45ea69f64a2630f6("trig_clifftown_pisces_intro_vtol_02");
  thread function_45ea69f64a2630f6("trig_clifftown_pisces_intro_vtol_03");
}

function function_45ea69f64a2630f6(trigger_name) {
  if(isstring(trigger_name)) {
    trigger = getnoentvolumearray(trigger_name, #targetname)[0];
  } else {
    trigger = trigger_name;
  }

  if(!trigger) {
    return;
  }

  while(true) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[ent.sessionsquadid];
      break;
    }
  }

  function_dbf5795cca9fb0bb(trigger.target, var_1c4d0a52b5056c8e);
}

function function_dbf5795cca9fb0bb(targetname, var_1c4d0a52b5056c8e) {
  requestid = ai_spawn_director::function_80502e55e6a8229a(targetname);
  data = function_9b649316adcccbaa(requestid);

  if(data.status == 1) {
    ai_spawn_director::function_baa5d26d8804d5da(requestid, &function_8287a33d751e33ae, var_1c4d0a52b5056c8e);
    function_ef57f478f96b050c(requestid, 1);
    var_1c4d0a52b5056c8e notify(#"hash_860a4efb70fba5d1");
  }
}

function function_8287a33d751e33ae(requestid, userdata, agent, data) {
  var_1c4d0a52b5056c8e = userdata;

  if(isalive(agent) && agent.agent_type == "actor_sat_ob_enemy_guild_bot") {
    var_1c4d0a52b5056c8e notify(#"hash_5878e448a6cfaab5");
  }
}

function function_236c112be1910f3d() {}

function private function_3263181e5e21e7ff(var_1c4d0a52b5056c8e, drone, spawn_options) {
  var_1c4d0a52b5056c8e endon(#"reset");
  drone waittill(#"death");
  var_814a15afca8d55db = drone namespace_afd630c962d60666::function_814a15afca8d55db();
  thread spawn_drone(var_1c4d0a52b5056c8e, 180, var_814a15afca8d55db, spawn_options);
}

function private spawn_drone(var_1c4d0a52b5056c8e, delay_time, var_814a15afca8d55db, spawn_options) {
  drone = undefined;
  wait delay_time;

  if(var_814a15afca8d55db) {
    drone = namespace_afd630c962d60666::function_d664e23d9508b462(spawn_options);
    drone namespace_afd630c962d60666::function_e0de4dce57ae487();
    drone thread namespace_afd630c962d60666::function_dbc3536438aea5e0();
    drone thread namespace_afd630c962d60666::function_ca8bc107d17150f6();
    drone thread function_c2a1a725ce145532(var_1c4d0a52b5056c8e);

    drone thread namespace_afd630c962d60666::function_5fc6b44c9edd444a();
  } else {
    drone = namespace_afd630c962d60666::function_b6314e90da277a0b(spawn_options.var_cdffe119ed60d14d, spawn_options.target, [spawn_options.spawnpos], undefined, spawn_options);
  }

  if(drone && spawn_options.respawn_on_death) {
    thread function_3263181e5e21e7ff(var_1c4d0a52b5056c8e, drone, spawn_options);
  }

  return drone;
}

function private function_c2a1a725ce145532(var_1c4d0a52b5056c8e) {
  self endon(#"main_drone_destroyed");
  self endon(#"hash_8154588cf50b2c1b");
  self endon(#"death");
  utility::waittill_any("drone_first_damage", "player_scanned");
  thread function_626c84bb868d8100(var_1c4d0a52b5056c8e);
}

function private function_626c84bb868d8100(var_1c4d0a52b5056c8e) {
  drone = self;
  drone endon(#"main_drone_destroyed");
  drone endon(#"hash_8154588cf50b2c1b");
  drone endon(#"death");
  wait 0.3;
  drone namespace_afd630c962d60666::function_b62d57c03a13139d();
  drone utility::waittill_any_timeout(drone.var_4922a62c04b53c20, "engage_phase");
  drone namespace_afd630c962d60666::function_5366327c25ea5eb2();

  if(!isDefined(drone) || !isDefined(drone.targetplayer) || !isDefined(drone.targetplayer.origin)) {
    return;
  }

  spawn_position = math::function_78a5b128a3e32460(drone.targetplayer.origin, 500) + (0, 0, 300);
  spawn_options = {
    #target: drone.targetplayer, #var_cdffe119ed60d14d: "turret", #respawn_on_death: 0, #spawn_angles: drone.angles, #difficulty_region: drone.difficulty, #var_2858c1d9ffae3f84: drone.var_26ad585bf3f8d930.var_2858c1d9ffae3f84, #var_2e324f70088600b3: 0, #canmove: 1, #spawnpos: spawn_position, #enableaimassist: 1, #candamage: 1
  };
  level.var_c63da770f8512d0e thread spawn_drone(var_1c4d0a52b5056c8e, 0, 0, spawn_options);
}

function function_426f131e2b2b4efe() {}

function function_dd871c48c6386112() {
  level utility::flag_wait("flag_pisces_spawn_juggerbot");
  level utility::flag_clear("flag_pisces_spawn_juggerbot");
  spawn_distance = 2250000;
  spawn_struct = utility::getStruct("pisces_shipyard_juggerbot_encounter", "targetname");

  while(!function_1ae3f95f2776d052(spawn_distance, spawn_struct)) {
    wait 0.1;
  }

  level thread function_3ab44dc162e539e3();
}

function function_1ae3f95f2776d052(spawn_distance, spawn_struct) {
  foreach(var_1c4d0a52b5056c8e in level.var_42dab0e41aeeb067) {
    if(var_1c4d0a52b5056c8e.step_index == 6) {
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

      foreach(player in var_64bb57aa2d6e8b35.players) {
        if(distancesquared(player.origin, spawn_struct.origin) <= spawn_distance) {
          return 1;
        }
      }
    }
  }
}

function function_3ab44dc162e539e3() {
  struct = utility::getStruct("pisces_shipyard_juggerbot_encounter", "targetname");
  requestid = ai_spawn_director::spawn_request(%"hash_741a5e77406cc825", struct.origin, 1000, 1, 1, 0);
  function_64ac8c4e752f4dca(requestid, 0);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_c646215cb4a6c9f9);
}

function function_c646215cb4a6c9f9(requestid, userdata, agent, data) {
  agent setgoalpos(agent.origin, 1250);
  level.var_811426aa26f03c79 = agent;
  level notify(#"NOTIFY_PISCES_SQUAD_NEAR_JUGGERBOT");
  level thread function_c52bd539a54cbe19(agent);
}

function function_c52bd539a54cbe19(agent) {
  agent waittill(#"death");
  level.var_811426aa26f03c79 = undefined;
  wait 5;
  level thread function_dd871c48c6386112();
}

function function_1515514a6abe527e() {}

function function_538a561de3ad7815() {
  structs = utility::getStructArray("pisces_surprise_shipment", "targetname");

  foreach(struct in structs) {
    level thread function_afe6fdf6f4041dd5(struct);
  }
}

function function_afe6fdf6f4041dd5(struct) {
  scriptable = spawnscriptable("sat_ob_surprise_shipping_container", struct.origin, struct.angles);
  scriptable setscriptablepartstate("state", "visible");
  scriptable.var_41c91f0196923af0 = struct.script_noteworthy;
  level thread function_7f97b843d4762612(scriptable);
}

function function_7f97b843d4762612(scriptable) {
  while(true) {
    players = getplayersinradius(scriptable.origin, 500);

    if(players.size > 0) {
      break;
    }

    wait 0.1;
  }

  function_50e6226e32c4e36b(scriptable, scriptable.var_41c91f0196923af0);
}

function function_50e6226e32c4e36b(scriptable, var_41c91f0196923af0 = "bots") {
  scriptable setscriptablepartstate("state", "activate");
  encounter_name = "ai_encounter:" + "sat_ob_pisces_surprise_shipment";
  requestid = ai_spawn_director::spawn_request(encounter_name, scriptable.origin, 0, 1, 1);
  function_1a9d724a960fa19d(requestid, var_41c91f0196923af0, 1);
  ai_spawn_director::function_5a08798970350207(requestid, &function_d51af2e21d9aba20, scriptable);
}

function function_d51af2e21d9aba20(requestid, scriptable) {
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  agents = var_41f9287c4987add7.ai;
  forward = anglestoright(scriptable.angles);
  right = anglesToForward(scriptable.angles);
  var_c731fed4add8a04d = [72, 72, -72, -72, 96, 96, -96, -96];
  var_723cbc5853a62022 = [12, -12, 12, -12, 12, -12, 12, -12];
  rotations = [-90, -90, 90, 90, -90, -90, 90, 90];

  for(i = 0; i < agents.size; i++) {
    enemy = agents[i];
    targetloc = scriptable.origin + forward * var_c731fed4add8a04d[i] + right * var_723cbc5853a62022[i] + (0, 0, 11);
    targetangles = scriptable.angles + (0, rotations[i], 0);
    enemy forceteleport(targetloc, targetangles);
    enemy function_fa32376aaa88a7a2(scriptable.origin, 2000);
  }

  level thread function_c612ee386eede3c2(requestid, scriptable);
}

function function_c612ee386eede3c2(requestid, scriptable) {
  while(true) {
    players = getplayersinradius(scriptable.origin, 10000);

    if(players.size <= 0) {
      break;
    }

    wait 0.5;
  }

  scriptable setscriptablepartstate("state", "visible");
  ai_spawn_director::function_c0dbeea93ba5e2fe(requestid);
  level thread function_7f97b843d4762612(scriptable);
}

function function_decde4cf3f14cff6() {}

function function_c346822ea402edda(var_1c4d0a52b5056c8e, trigger_name, var_ecdeb0673fd37d58, var_a489514894de55fa = 1) {
  var_1c4d0a52b5056c8e endon(#"reset");

  if(var_a489514894de55fa) {
    var_1c4d0a52b5056c8e endon(var_ecdeb0673fd37d58);
  }

  if(isstring(trigger_name)) {
    trigger = getnoentvolumearray(trigger_name, #targetname)[0];
  } else {
    trigger = trigger_name;
  }

  if(!trigger) {
    return;
  }

  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121) {
    trigger waittill(#"trigger", ent);

    if(isPlayer(ent)) {
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_1c4d0a52b5056c8e.team, var_1c4d0a52b5056c8e.sessionsquadid);

      foreach(player in var_64bb57aa2d6e8b35.players) {
        if(player == ent) {
          var_8e8a0ccf37a88121 = 1;
          break;
        }
      }
    }
  }

  var_1c4d0a52b5056c8e notify(var_ecdeb0673fd37d58);
}

function function_41fafa62cf7ceb1e(var_1c4d0a52b5056c8e, var_e1ae3a7d876c13ca, var_ecdeb0673fd37d58, min_dist) {
  var_1c4d0a52b5056c8e endon(#"reset", var_ecdeb0673fd37d58);
  player = self;
  struct = utility::getStruct(var_e1ae3a7d876c13ca, "targetname");

  if(!struct || !struct.radius) {
    return;
  }

  if(!isDefined(min_dist)) {
    min_dist = struct.radius;
  }

  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121) {
    var_2a80491bd0b645ad = distance2d(struct.origin, player.origin);

    if(var_2a80491bd0b645ad < min_dist) {
      var_8e8a0ccf37a88121 = 1;
      break;
    }

    wait 0.1;
  }

  var_1c4d0a52b5056c8e notify(var_ecdeb0673fd37d58);
}

function function_5ae5ebb567b2aa17(squad) {
  var_bb11e66f1db4b247 = utility::array_random(squad);
  var_e1bcef3f163144fb = getaiarrayinradius(var_bb11e66f1db4b247.origin, 1000, "team_hundred_ninety");
  [var_4f9d2d74b02b03a0] = function_628bac9faa9d1e86(var_e1bcef3f163144fb, var_bb11e66f1db4b247.origin);
  return var_4f9d2d74b02b03a0;
}

function function_f7e3e987c6a4cce() {}

function private function_c44869e2149fa994() {
  var_d3376381d2036bfb = getentitylessscriptablearray("jbm_scriptable", "script_noteworthy", (55325.6, -37174.9, 1991), 50);
  var_ba8807672d17367a = getentitylessscriptablearray("jbm_scriptable", "script_noteworthy", (26623.2, -54699.4, 80), 50);
  var_d3376381d2036bfb = arraycombine(var_d3376381d2036bfb, var_ba8807672d17367a);

  foreach(scriptable in var_d3376381d2036bfb) {
    scriptable.var_bae076b69d0e1226 = scriptable getscriptablepartstate("body");
    scriptable.var_616b6a2838cf6e6d = scriptable getscriptablepartstate("jailbreak_icon");
    scriptable setscriptablepartstate("body", "invisible");
    scriptable setscriptablepartstate("jailbreak_icon", "off");
  }
}

function function_33e0a340dcbca083() {
  var_2aa39202c1071ba1 = getnoentvolumearray("s_pisces_cushion", #targetname);

  foreach(volume in var_2aa39202c1071ba1) {
    trigger::makeenterexittrigger(volume, &function_f70752961844ef74, &function_8f7ebf1504adb39a);
  }
}

function private function_f70752961844ef74(player, trigger, options) {
  if(isPlayer(player)) {
    player.falldamageprotection = 1;
  }
}

function private function_8f7ebf1504adb39a(player, trigger, options) {
  if(isPlayer(player)) {
    player.falldamageprotection = undefined;
  }
}

function function_9c32cff895a9f830() {
  var_e62ddf25df72a992 = ["MERC_CAMP_Q2_CLIFF_TOWN_01", "MERC_CAMP_Q2_CLIFFTOWN_SQUAD2", "MERC_CAMP_Q2_CLIFFTOWN_SQUAD3", "MERC_CAMP_Q2_CLIFFTOWN_SQUAD4", "MERC_CAMP_Q2_CLIFFTOWN_SQUAD5"];

  foreach(var_d42b9661d44a5255 in var_e62ddf25df72a992) {
    if(isDefined(level.activities.definitions[var_d42b9661d44a5255])) {
      activity_instance_common::createactivityinstance("REV_OB_MERC_CAMP", var_d42b9661d44a5255, undefined, undefined);
    }
  }
}

function pisces_clifftown_VTOL_flyover() {
  var_da79dfdfd6f5c0a = utility::getStructArray("pisces_clifftown_VTOL_flyover", "script_noteworthy");
  level utility::flag_wait("pisces_clifftown_VTOL_flyover");

  foreach(var_2d4e0730a66b0dbd in var_da79dfdfd6f5c0a) {
    thread ob_story_mission_utils::function_273dfd9583646854(var_2d4e0730a66b0dbd.targetname, undefined, undefined, undefined, 110, 140, 0, 80, 40);
    wait 0.8;
  }
}

function function_89902426bec207e1() {
  level utility::flag_wait("ob_merc_ambients_initialized");
  var_be4c249876c685f = ["clifftown_pisces_vtol_01", "clifftown_pisces_vtol_02", "clifftown_pisces_vtol_03"];
  var_3928b6efad576da = [];

  foreach(var_260c1dae21199a30 in var_be4c249876c685f) {
    requestid = function_9af53217f6ebd241(var_260c1dae21199a30);

    if(requestid) {
      requestid = ai_spawn_director::function_80502e55e6a8229a(var_260c1dae21199a30);
      var_3928b6efad576da = arraycombineunique(var_3928b6efad576da, [requestid]);
    }
  }

  var_3928b6efad576da = arraycombineunique(var_3928b6efad576da, ai_spawn_director::function_4cc9aafe98c53c7f("clifftown_perimeter_ambients"));

  foreach(requestid in var_3928b6efad576da) {
    function_ef57f478f96b050c(requestid, 0);
  }
}

function function_cde9bb0c8e31aab2() {
  level utility::flag_wait("ob_merc_ambients_initialized");
  var_3928b6efad576da = [];
  var_3928b6efad576da = arraycombineunique(var_3928b6efad576da, ai_spawn_director::function_4cc9aafe98c53c7f("pisces_clifftown_outskirts_ambients"));
  var_3928b6efad576da = arraycombineunique(var_3928b6efad576da, ai_spawn_director::function_4cc9aafe98c53c7f("pisces_aqueduct_ambients"));
  var_3928b6efad576da = arraycombineunique(var_3928b6efad576da, ai_spawn_director::function_4cc9aafe98c53c7f("pisces_forest_ambients"));

  foreach(requestid in var_3928b6efad576da) {
    function_ef57f478f96b050c(requestid, 0);
  }
}

function function_ee0579948a338b1a(instance, note, param, var_64ffacba090c91be) {
  if(instance == level.var_73a4e0b3bc183e6c) {
    instance.var_8319698d133f84d7 = [];
    instance function_7653c765b6c7b815();

    foreach(player in level.players) {
      var_1c4d0a52b5056c8e = level.var_42dab0e41aeeb067[player.sessionsquadid];

      if(var_1c4d0a52b5056c8e.var_c93ae41ba8ecfc0) {
        instance enablescriptableplayeruse(player);
        instance.var_8319698d133f84d7[instance.var_8319698d133f84d7.size] = player;
      }
    }
  }
}

function private function_cddb50034003950e(var_8fe65b23a5b0f090) {
  var_8fe65b23a5b0f090 endon(#"reset");

  if(getdvarint(@ "hash_7450bb2def95d390", 0)) {
    return;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  childthread namespace_299913de46d0a77::function_cddb50034003950e(var_64bb57aa2d6e8b35);
}