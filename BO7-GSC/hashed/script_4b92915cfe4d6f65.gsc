/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b92915cfe4d6f65.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1b56c93663a131b8;
#using script_208a12cbcccbfa63;
#using script_2a9058c1321cd25d;
#using script_3edd59d0d3fc3262;
#using script_4d0423a04b5e07d6;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_5560f3066718e34c;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6e05fdc2c6f5fa06;
#using script_78c71390bb3043df;
#using script_7e49e414c2648d6f;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using script_e9bca00ec07d3c6;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_spawn;
#using scripts\mp\ai_behavior;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;

#namespace namespace_51f488be7b9ad4d7;

function private autoexec __init__system__() {
  system::register(#"hash_a3417908a718d50e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  activity_common::registeractivitytype("REV_OB_TAURUS_CRADLE_VENTS", &activity_type_init);
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_a14472827f675095);
  utility::add_fx("war_machine_warning_startup", "vfx_sat_light_razors_warmachine_charge_up_flash");
  utility::add_fx("war_machine_warning_loop", "vfx_sat_light_razors_warmachine_charge_up");
  utility::add_fx("vfx_sat_wc_cradle_impact_target_giantmachete_size36", "vfx_sat_wc_cradle_impact_target_giantmachete_size36");
}

function function_a14472827f675095(params) {
  self notify(#"hash_673879a2c2311054");
  self endon(#"hash_673879a2c2311054");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("scriptables_ready");
  utility::ent_flag_wait("squad_play_begin");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(self, #"taurus_cradle_vents");

  if(!isDefined(level.var_519484a5bdaa7c24)) {
    classtableentry = getscriptbundle(hashcat(%"classtableentry:", "classtableentry_sat_ob_taurus_intro_loadout"));
    level.var_519484a5bdaa7c24 = {
      #var_580e4aea7c7b515e: "starting_loadout", #var_2ca80bcc5333a5a4: class::function_79947c7814a64d0e(classtableentry)
    };
  }

  if(!isDefined(self.var_424d3c02b8e7ec3c)) {
    function_d626cc76cae468c1(self, level.var_519484a5bdaa7c24, 3);
  }

  if(!isDefined(level.var_608a21fe7a130c68)) {
    level.var_608a21fe7a130c68 = [];
  }

  if(!isDefined(level.var_608a21fe7a130c68[self.sessionsquadid])) {
    var_8fe65b23a5b0f090 = {
      #sessionsquadid: self.sessionsquadid, #team: self.team
    };
    var_8fe65b23a5b0f090.var_4c53a3a5e79ba3fb = [];

    if(!isDefined(level.var_8c4d2cc2e46af824)) {
      level.var_8c4d2cc2e46af824 = [];
    }

    level.var_608a21fe7a130c68[self.sessionsquadid] = var_8fe65b23a5b0f090;
    thread function_4135e559691c4a64(var_8fe65b23a5b0f090, self);
  } else {
    var_8fe65b23a5b0f090 = level.var_608a21fe7a130c68[self.sessionsquadid];
    activity_participation::function_bc67362dace4370c(var_8fe65b23a5b0f090.activity_instance, self, "PlayerJoinedInteract");
  }

  while(!isDefined(var_8fe65b23a5b0f090.activity_instance)) {
    waitframe();
  }

  foreach(var_311b268ad22ff9d6, players in var_8fe65b23a5b0f090.var_4c53a3a5e79ba3fb) {
    if(!arraycontains(players, self)) {
      var_8fe65b23a5b0f090.activity_instance[[level.var_8c4d2cc2e46af824[var_311b268ad22ff9d6]]]([self]);
    }
  }

  foreach(var_8a52f1ad442f7d5c in level.var_da660fbb5b0731a5) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [self]);
  }

  if(isDefined(var_8fe65b23a5b0f090.activity_instance.var_d084144714e08adc) && !isDefined(self.var_71c37977095602df)) {
    ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_taurus_razor", var_8fe65b23a5b0f090.activity_instance.var_d084144714e08adc);
  }

  thread function_4a88b972a328643d();
  namespace_299913de46d0a77::function_679891aca49647ad(self, #"taurus_cradle_vents");
}

function private function_d626cc76cae468c1(player, loadout, var_7c0d29caa7b948c6) {
  if(loadout && player.var_424d3c02b8e7ec3c != loadout.var_580e4aea7c7b515e) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, var_7c0d29caa7b948c6, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
  }
}

function function_ab99775c77a56eda(var_311b268ad22ff9d6, fn, var_60f4e3672e19042a) {
  activity_instance = self;
  var_8fe65b23a5b0f090 = function_61508267d6776fc7(self);
  var_8fe65b23a5b0f090.var_4c53a3a5e79ba3fb[var_311b268ad22ff9d6] = var_60f4e3672e19042a;
  level.var_8c4d2cc2e46af824[var_311b268ad22ff9d6] = fn;
  activity_instance[[fn]](var_60f4e3672e19042a);
}

function function_21f65b2ef8734bc4(id) {
  activity_instance = self;
  var_8fe65b23a5b0f090 = function_61508267d6776fc7(activity_instance);

  if(isDefined(var_8fe65b23a5b0f090.var_4c53a3a5e79ba3fb[id])) {
    var_8fe65b23a5b0f090.var_4c53a3a5e79ba3fb[id] = undefined;
  }
}

function function_61508267d6776fc7(activity_instance) {
  return level.var_608a21fe7a130c68[activity_instance.playerparticipants[0].sessionsquadid];
}

function function_4135e559691c4a64(var_8fe65b23a5b0f090, var_6e6722e90aa68436) {
  var_7b2dbfaf93e81e82 = undefined;

  while(!isDefined(var_7b2dbfaf93e81e82)) {
    for(i = 0; i < level.var_53a31e55f8ad3941.size; i++) {
      if(activity_instance_common::getactivitystate(level.var_53a31e55f8ad3941[i]) == "Idle") {
        var_7b2dbfaf93e81e82 = level.var_53a31e55f8ad3941[i];
        break;
      }
    }

    if(getdvarint(@ "hash_9dc08401ce6fce3e", -1) >= 0) {
      var_7b2dbfaf93e81e82 = level.var_53a31e55f8ad3941[getdvarint(@ "hash_9dc08401ce6fce3e")];
    }

    if(isDefined(var_7b2dbfaf93e81e82)) {
      var_8fe65b23a5b0f090.activity_instance = var_7b2dbfaf93e81e82;
      activity_participation::function_bc67362dace4370c(var_7b2dbfaf93e81e82, self, "PlayerJoinedInteract");
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
      var_64bb57aa2d6e8b35 childthread function_36251fbcd76814b3(var_7b2dbfaf93e81e82);
      break;
    } else {
      iprintlnbold("<dev string:x24>");
    }

    wait 5;
  }
}

function function_36251fbcd76814b3(activity_instance) {
  level endon(#"game_ended");
  self notify(#"hash_e73658106b2a527c");
  self endon(#"hash_e73658106b2a527c");
  activity_instance endon(#"reset");
  squad = self;
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["taurus_intro", "taurus_destroy_supplies", "taurus_cradle_vents"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"taurus_cradle_vents");
  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));
  utility::flag_wait("ob_infil_completed");
  activity_instance waittill(#"hash_e45235202c233be7");
  activity_instance waittill(#"hash_c5bfc824aa5fb098");
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_miniboss_lp", 4, 118, 4, 24, 24);
  activity_instance waittill(#"hash_c5bfcb24aa5fb5b1");
  activity_instance waittill(#"hash_c5bfca24aa5fb3fe");
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_skyline_combat_lp", 4, 118, 4, 24, 24);
  activity_instance waittill(#"hash_c5bfcd24aa5fb917");
  activity_instance waittill(#"hash_c5bfcc24aa5fb764");
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_capricorn_skyline_emp_defend_lp", 4, 118, 4, 24, 24);
  activity_instance waittill(#"hash_ed43a07ed6cf1b18");
  namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
}

function function_4a88b972a328643d() {
  self waittill(#"hash_1b6b9613636daa6a");
  level.var_608a21fe7a130c68 = undefined;
  thread function_a14472827f675095({});
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_CRADLE_VENTS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_CRADLE_VENTS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_CRADLE_VENTS", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_CRADLE_VENTS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_TAURUS_CRADLE_VENTS");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_TAURUS_CRADLE_VENTS");
  level callback::add(#"hash_9a299cdcfc8a796a", &function_a37dc7b93aef05bf);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(level.var_53a31e55f8ad3941)) {
    level.var_53a31e55f8ad3941 = [];
  }

  index = int(function_41bec0232e24ee41(activity_instance.varianttag, "TAURUS_CRADLE_VENTS_")) - 1;

  if(!isDefined(level.var_5b98d3d891adda13)) {
    level.var_5b98d3d891adda13 = [];
  }

  if(!isDefined(level.var_5b98d3d891adda13[index])) {
    level.var_5b98d3d891adda13[index] = utility::getStruct(activity_instance.varianttag, "targetname");
  }

  self.var_11169ae0af2b5d18 = level.var_5b98d3d891adda13[index];

  while(!isDefined(self.var_11169ae0af2b5d18)) {
    self.var_11169ae0af2b5d18 = utility::getStruct(activity_instance.varianttag, "targetname");

    iprintlnbold("<dev string:x61>" + activity_instance.varianttag);

    wait 0.5;
  }

  function_9611e7d808c60e70();

  if(!isDefined(level.var_53a31e55f8ad3941[index])) {
    thread function_f10d45a85d968a4();
    thread function_a0b2bacd5c9d7ee1();
  }

  level.var_53a31e55f8ad3941[index] = self;

  if(!level.var_f13d40f16fdc59d5) {
    level.var_f13d40f16fdc59d5 = 1;
    thread function_40babb966ce5b795(self);
    function_120c836bea63fe52();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_120c836bea63fe52() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(self.varianttag)) {
    var_edd0cb6e9ee724e9 = "e_cover_" + self.varianttag;
    self.var_da9112fb5199f4a2 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
    waitframe();
    var_edd0cb6e9ee724e9 = "covernode_" + self.varianttag;
    namespace_20068dc888f24d36::function_32cfd42b1e17145d(var_edd0cb6e9ee724e9);
  }
}

function private function_a37dc7b93aef05bf(params) {
  RAZOR = params.RAZOR;
  RAZOR.var_fcad186e2c469201 = 0;
  RAZOR.var_284295d15924d5e2 = 0;
  RAZOR.var_fbfd19c92fa30b2a = 0;
  RAZOR.var_ffe8650b1759974c = 0;
  RAZOR callback::add(#"on_ai_damaged", &function_79cc214536b14036);
  RAZOR callback::add(#"on_ai_killed", &function_dc976377b39c05fb);
  RAZOR callback::add(#"hash_20f2195a792fe267", &function_1aebfd41d1eb146a);
  RAZOR callback::add(#"hash_77581cf1ebaf5f7b", &function_f77df7086f745d85);
  RAZOR callback::add(#"hash_ea491f8bd85b22e0", &function_f5b65e4858a43e07);
  RAZOR callback::add(#"hash_743a17b5d2cdff27", &function_966a7f10cd110958);
  RAZOR callback::add(#"hash_d1496b2ebd724dcb", &function_eddd5be5346bbc04);
  RAZOR callback::add(#"hash_c6a9aa40faded202", &function_1bbbbfdbf5ac4ebf);
  RAZOR callback::add(#"hash_f095f31175704c94", &function_95002684b6906b85);
  RAZOR callback::add(#"hash_e77d2088d2c8e47b", &function_d2b05b641beec7b2);
  RAZOR val::set("razor", "prone", 0);
  RAZOR.disablebulletwhizbyreaction = 1;
  RAZOR.disabledodge = 1;
  RAZOR.battlechatterallowed = 0;
  RAZOR.grenadeawareness = 0;
  RAZOR.disablegrenaderesponse = 1;
  RAZOR.var_b73c033f1d73bd80 = 1;
  RAZOR.var_2f7b28254901f8d6 = 1;
  RAZOR.var_a3533d900f6c3499 = 0;
  RAZOR thread function_ef10c51c4520d828();

  RAZOR thread function_8eee4959d21ad4be();
}

function private function_79cc214536b14036(params) {
  RAZOR = self;
  logstring("[TAURUS_BOSS_FIGHT] - Squad " + self.activity_instance.playerparticipants[0].sessionsquadid + " - new boss health: " + self.health);
}

function private function_dc976377b39c05fb(params) {
  RAZOR = self;

  if(RAZOR.drone_launcher || RAZOR.var_bb76fda8247c793d && RAZOR.var_bb76fda8247c793d.size > 0) {
    RAZOR callback::callback(#"hash_c01295ba6fceedef");
  }
}

function private function_1aebfd41d1eb146a(params) {
  RAZOR = self;
  var_78b9f658d7f1e5fc = params.var_78b9f658d7f1e5fc;

  if(RAZOR utility::ent_flag("teleport_disable")) {
    return false;
  }

  if(RAZOR utility::ent_flag("force_teleport_pending")) {
    assert(isDefined(RAZOR.var_a79858a9f4df59a5));
    RAZOR.activity_instance thread function_2ce23532501bb580();
    return true;
  }

  if(gettime() < var_78b9f658d7f1e5fc + 2000) {
    return false;
  }

  if(RAZOR.var_b5a766d4bfae0926 && gettime() < RAZOR.var_b5a766d4bfae0926) {
    return false;
  }

  if(isDefined(RAZOR.activity_instance.marker)) {
    min_dist = squared(400);

    if(distancesquared(RAZOR.origin, RAZOR.activity_instance.marker.origin) < min_dist) {
      return true;
    }
  }

  var_e16400de2dc108b7 = RAZOR.var_e16400de2dc108b7 ?? RAZOR.maxhealth;

  if(var_e16400de2dc108b7 - RAZOR.health > 350) {
    RAZOR.activity_instance thread function_2ce23532501bb580();
    return true;
  }

  return false;
}

function private function_f77df7086f745d85(params) {
  RAZOR = self;
  target_loc = params.var_43718e5d70973abe;

  if(RAZOR utility::ent_flag("force_teleport_pending")) {
    assert(isDefined(RAZOR.var_a79858a9f4df59a5));
    params.var_75279a674dedfdeb = RAZOR.var_a79858a9f4df59a5;
    params.var_4b02ab0c40324c03 = RAZOR.var_85e153619e5f94cd;

    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      sphere(params.var_75279a674dedfdeb, 3, (1, 1, 0), 0, 400);
      line(RAZOR.origin, params.var_75279a674dedfdeb, (1, 1, 0), 1, 0, 400);
      print3d(params.var_75279a674dedfdeb, "<dev string:x7c>", (1, 1, 0), 1, 0.75, 400, 0);
    }

    return true;
  }

  if(utility::percent_chance(25) || !target_loc || utility::playerwithindistance(RAZOR, target_loc, 256)) {
    var_a1e68c33991c906f = RAZOR.activity_instance function_bca3d29631e7a365(RAZOR.activity_instance.var_11169ae0af2b5d18.var_c2f00c5e8cbc4819);
    params.var_75279a674dedfdeb = var_a1e68c33991c906f.origin;

    if(var_a1e68c33991c906f.script_noteworthy == "taurus_boss_teleport") {
      params.var_4b02ab0c40324c03 = 1;
    }

    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      sphere(params.var_75279a674dedfdeb, 3, (1, 1, 0), 0, 400);
      line(RAZOR.origin, params.var_75279a674dedfdeb, (1, 1, 0), 1, 0, 400);
      print3d(params.var_75279a674dedfdeb, "<dev string:x8b>", (1, 1, 0), 1, 0.75, 400, 0);
    }

    return true;
  }

  return false;
}

function function_bca3d29631e7a365(struct_array) {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  var_a1e68c33991c906f = utility::array_random(struct_array);
  var_617399512183e890 = [];
  min_dist = squared(256);

  foreach(var_a1e68c33991c906f in struct_array) {
    foreach(player in activity_instance.playerparticipants) {
      if(distancesquared(var_a1e68c33991c906f.origin, player.origin) > min_dist && !utility::playerwithindistance(RAZOR, var_a1e68c33991c906f.origin, 256)) {
        var_617399512183e890[var_617399512183e890.size] = var_a1e68c33991c906f;
      }
    }
  }

  if(activity_instance.var_bd41962e459d97d9.size > 0) {
    foreach(var_a1e68c33991c906f in var_617399512183e890) {
      foreach(ai in activity_instance.var_bd41962e459d97d9) {
        if(distancesquared(var_a1e68c33991c906f.origin, ai.origin) < min_dist) {
          arrayremove(var_617399512183e890, var_a1e68c33991c906f);
        }
      }
    }
  }

  min_dist = squared(400);

  if(isDefined(activity_instance.marker)) {
    foreach(var_a1e68c33991c906f in var_617399512183e890) {
      if(distancesquared(var_a1e68c33991c906f.origin, activity_instance.marker.origin) < min_dist) {
        arrayremove(var_617399512183e890, var_a1e68c33991c906f);
      }
    }
  }

  var_a1e68c33991c906f = utility::array_random(var_617399512183e890);

  if(isDefined(activity_instance.var_c9076aaa9d6dcb98)) {
    if(activity_instance.var_c9076aaa9d6dcb98 == var_a1e68c33991c906f) {
      arrayremove(var_617399512183e890, activity_instance.var_c9076aaa9d6dcb98);
      var_a1e68c33991c906f = utility::array_random(var_617399512183e890);
    }
  }

  if(!isDefined(var_a1e68c33991c906f)) {
    iprintlnbold("<dev string:x9d>");

    var_a1e68c33991c906f = utility::array_random(struct_array);
  }

  activity_instance.var_c9076aaa9d6dcb98 = var_a1e68c33991c906f;
  return var_a1e68c33991c906f;
}

function private function_d5e895388c0cdf13(var_b5a766d4bfae0926) {
  RAZOR = self;
  RAZOR.var_e16400de2dc108b7 = RAZOR.health;
  RAZOR.var_b5a766d4bfae0926 = var_b5a766d4bfae0926;
}

function private function_f5b65e4858a43e07(params) {
  RAZOR = self;
  RAZOR notify(#"Razor_Teleport");

  if(RAZOR.var_284295d15924d5e2) {
    var_5e943102167d6e16 = 180;

    foreach(player in RAZOR.activity_instance.playerparticipants) {
      if(distancesquared(player.origin, RAZOR.origin) < var_5e943102167d6e16 * var_5e943102167d6e16) {
        RAZOR function_b3c3716e2fedee4b(RAZOR.origin + (0, 0, 5), RAZOR.origin + (0, 0, 64), 2);
        break;
      }
    }
  }
}

function private function_966a7f10cd110958(params) {
  RAZOR = self;
  RAZOR function_d5e895388c0cdf13();
  RAZOR.var_fcad186e2c469201++;
  var_799263dc920c5ca0 = 1;

  if(RAZOR utility::ent_flag("force_teleport_pending")) {
    RAZOR utility::ent_flag_clear("force_teleport_pending");
    RAZOR.var_a79858a9f4df59a5 = undefined;
    var_799263dc920c5ca0 = istrue(RAZOR.var_36cd0b35247165ee);

    if(isDefined(RAZOR.var_9f3d4a54fa18cfcf)) {
      RAZOR notify(RAZOR.var_9f3d4a54fa18cfcf);
    }

    if(isDefined(RAZOR.var_814f68b17a6eab46)) {
      RAZOR thread function_2c7a806fe75f1e7(RAZOR.var_814f68b17a6eab46);
    }
  }

  if(var_799263dc920c5ca0 && !getdvarint(@ "hash_27845278616984bc", 0)) {
    RAZOR thread function_e8b15e54fea6e08f();
  }
}

function private function_e8b15e54fea6e08f() {
  self notify(#"hash_27e6fbbc15422978");
  self endon(#"hash_27e6fbbc15422978");
  RAZOR = self;
  RAZOR endon(#"death", #"Razor_Teleport");
  RAZOR thread function_850514b11463cb87();
  var_4b57246eaf76c8c8 = gettime();
  var_3c629d62e2943359 = var_4b57246eaf76c8c8 + randomfloatrange(1500, 3000);

  if(RAZOR.var_ace4896b0731607.var_4b02ab0c40324c03) {
    if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
      print3d(RAZOR.origin, "<dev string:xc2>", (1, 1, 0), 1, 1, 400);
    }

    var_3c629d62e2943359 = var_4b57246eaf76c8c8 + randomintrange(5000, 8000);
  }

  while(true) {
    var_1326515b7bd5e5ff = 1;

    if(gettime() > var_3c629d62e2943359) {
      if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
        print3d(RAZOR getEye(), "<dev string:xd3>", (1, 0.3, 0.3), 1, 1, 400);
      }

      var_1326515b7bd5e5ff = 0;
    } else {
      var_b027474e52c87c20 = gettime() - var_4b57246eaf76c8c8;
      var_e64a264226a86b16 = RAZOR._blackboard.shootparams_lastshoottime ?? 0;
      var_e64a264226a86b16 = max(var_e64a264226a86b16, var_4b57246eaf76c8c8);
      var_b883f5691d00fb67 = gettime() - var_e64a264226a86b16;

      if(var_b883f5691d00fb67 > 3000) {
        if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
          print3d(RAZOR getEye(), "<dev string:xea>", (1, 0.3, 0.3), 1, 1, 400);
        }

        var_1326515b7bd5e5ff = 0;
      }
    }

    if(var_1326515b7bd5e5ff) {
      RAZOR setgoalpos(RAZOR.origin, 8);
      wait 0.1;
      continue;
    }

    break;
  }

  RAZOR setgoalpos(RAZOR.origin, 800);
  RAZOR notify(#"razor_post_teleport_release");
}

function private function_850514b11463cb87() {
  self notify(#"hash_667c4e8f724a02fe");
  self endon(#"hash_667c4e8f724a02fe");
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR notify(#"hash_27b56bded285a50a");
  RAZOR utility::waittill_any("razor_post_teleport_release", "razor_teleport");

  if(getdvarint(@ "hash_e9b0e88454e8bf21", 0)) {
    print3d(RAZOR getEye() + (0, 0, -15), "<dev string:x115>", (1, 0.3, 0.3), 1, 1, 400);
  }

  RAZOR thread function_65086b7f8b06ccce();
}

function private function_2c7a806fe75f1e7(flag) {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR utility::ent_flag_set("teleport_disable");
  RAZOR utility::function_adae3a467e19ce3(flag);
  RAZOR utility::ent_flag_clear("teleport_disable");
}

function private function_b13fbfca816682f8(var_52c4f551e99d04c0, var_814491e062de715c, var_84a7c8af08c0afa5, var_118c57a17951a6d4) {
  RAZOR = self;

  if(isvector(var_52c4f551e99d04c0)) {
    RAZOR.var_a79858a9f4df59a5 = var_52c4f551e99d04c0;
    RAZOR.var_85e153619e5f94cd = 0;
  } else {
    RAZOR.var_a79858a9f4df59a5 = var_52c4f551e99d04c0.origin;
    RAZOR.var_85e153619e5f94cd = var_52c4f551e99d04c0.script_noteworthy == "taurus_boss_teleport";
  }

  RAZOR.var_9f3d4a54fa18cfcf = var_814491e062de715c;
  RAZOR.var_814f68b17a6eab46 = var_84a7c8af08c0afa5;
  RAZOR.var_36cd0b35247165ee = var_118c57a17951a6d4;
  RAZOR utility::ent_flag_set("force_teleport_pending");
}

function private function_ef10c51c4520d828() {
  RAZOR = self;
  RAZOR endon(#"death");

  while(true) {
    if(isDefined(RAZOR.activity_instance.var_11169ae0af2b5d18)) {
      max_distance = squared(2500);

      if(distancesquared(RAZOR.origin, RAZOR.activity_instance.var_11169ae0af2b5d18.origin) > max_distance) {
        var_a1e68c33991c906f = RAZOR.activity_instance function_bca3d29631e7a365(RAZOR.activity_instance.var_11169ae0af2b5d18.var_c2f00c5e8cbc4819);
        RAZOR function_b13fbfca816682f8(var_a1e68c33991c906f);
      }
    }

    wait 1;
  }
}

function private function_8eee4959d21ad4be() {
  RAZOR = self;
  RAZOR endon(#"death");

  while(true) {
    while(!getdvarint(@ "hash_faaa3c0c13657135", 0)) {
      waitframe();
    }

    setDvar(@ "hash_faaa3c0c13657135", 0);
    RAZOR utility::ent_flag_set("<dev string:x129>");
    RAZOR function_b13fbfca816682f8((-42396, 29355, 1597), "<dev string:x145>", "<dev string:x129>");
    RAZOR waittill(#"hash_c389bb06fc35fd37");
    iprintlnbold("<dev string:x161>");
    wait 10;
    RAZOR utility::ent_flag_clear("<dev string:x129>");
    iprintlnbold("<dev string:x175>");
  }
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(self.var_11169ae0af2b5d18)) {
    self.var_11169ae0af2b5d18 = utility::getStruct(activity_instance.varianttag, "targetname");
  }

  if(getDvar(@ "hash_76c1f431f7edc201") == "<dev string:x191>") {
    level utility::flag_wait("<dev string:x1a9>");
    level utility::flag_wait("<dev string:x1ba>");
    squad = teams::function_72b89edf6b47c40a(activity_instance.playerparticipants[0]);
    coop::function_6b96c51a1cdab478({
      #structs: self.var_11169ae0af2b5d18.var_14f8bdeecca4b86e, #squad: squad
    });
  }

  squad = teams::function_72b89edf6b47c40a(activity_instance.playerparticipants[0]);
  squad thread namespace_299913de46d0a77::function_fdb4e3d9c458f254(self.var_11169ae0af2b5d18.var_2a2e2818eea75418, 0.8);

  if(getdvarint(@ "hash_a122dd0c3e6f6ee0", 0)) {
    iprintlnbold("straight to razor boss fight");
    wait 1;
  } else {
    wait 2;
    level thread overlord::playconversation("taurus_cradle_vents_back_from_void", activity_instance.playerparticipants);
    wait 5;
    activity_instance thread function_ab99775c77a56eda("catchup_initial_objectives", &catchup_initial_objectives, arraycopy(activity_instance.playerparticipants));
    wait 15;
    activity_instance function_21f65b2ef8734bc4("catchup_initial_objectives");
  }

  function_bc062c88b06b3767();
  activity_instance.var_eac788c031d77572 = 1;

  if(activity_instance_common::getactivitystate(activity_instance) == "Active") {
    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function catchup_initial_objectives(players) {
  activity_instance = self;
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_601048da2ab7b8dd", players);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance thread function_1b10585c0a2c7dc6("REV_OB_TAURUS_CRADLE_VENTS", activity_instance.varianttag);

  if(getdvarint(@ "hash_8bd16c6d701b3215", 1)) {
    foreach(player in self.playerparticipants) {
      player utility::ent_flag_set("taurus_cradle_vent_ended");
    }
  } else {
    namespace_299913de46d0a77::mark_complete(activity_instance.playerparticipants, #"taurus_cradle_vents");
  }

  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(activity_instance.playerparticipants, "sat_wc_mission10and11", [#"taurus_cradle_vents", #"libra_complete"]);
  namespace_b451b5202140ccde::setdifficulty(4, activity_instance.playerparticipants);
  namespace_b451b5202140ccde::completed(activity_instance.playerparticipants, %"hash_36d20eb82f556666", 1);
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  activity_instance waittill(#"instance_destroyed");
  level.var_608a21fe7a130c68 = [];

  if(isDefined(var_380798684b2af534)) {
    level namespace_f072bc6489450c19::function_d65108bd52726c7c(var_380798684b2af534);
  }
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(!activity_instance.playerparticipants.size && activity_instance_common::getactivitystate(activity_instance) == "Active" && !activity_instance.var_eac788c031d77572) {
    if(isDefined(activity_instance.var_52ce2a5e160675aa)) {
      ai_spawn_director::function_c0dbeea93ba5e2fe(activity_instance.var_239038cef4e118da, 1, 1);
    }

    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function function_f10d45a85d968a4() {
  exclusion_zones = self.var_8339fb4f2d23dabf.zones["Exclusion_Zone"].spheres;
  objective_name = self.varianttag;

  if(!isDefined(exclusion_zones)) {
    exclusion_zones = [];
  }

  exclusion_zones[exclusion_zones.size] = self.var_11169ae0af2b5d18;

  foreach(Exclusion_Zone in exclusion_zones) {
    if(isDefined(Exclusion_Zone)) {
      function_1c4c7ef874191be2(objective_name, Exclusion_Zone.origin, Exclusion_Zone.radius, 1);
    }
  }
}

function function_a0b2bacd5c9d7ee1() {
  self.var_11169ae0af2b5d18.var_3b631e33b48e17af = [];

  foreach(struct in self.var_11169ae0af2b5d18.var_ff9c14d6f59251cc) {
    bad_place = function_8bf6c5fe849106c4(struct.origin, struct.angles, 8, struct.radius, struct.radius);

    if(isDefined(bad_place)) {
      self.var_11169ae0af2b5d18.var_3b631e33b48e17af[self.var_11169ae0af2b5d18.var_3b631e33b48e17af.size] = bad_place;
    }
  }

  utility::waittill_any_ents(self, "activity_ended", self, "instance_destroyed");

  foreach(bad_place in self.var_11169ae0af2b5d18.var_3b631e33b48e17af) {
    if(bad_place) {
      destroynavobstacle(bad_place);
    }
  }
}

function function_bc062c88b06b3767() {
  activity_instance = self;
  function_ed540f5e72c5b19f("sat_cin_taurus_razor_intro", activity_instance.var_11169ae0af2b5d18.var_562b1dde7c41e6e5, 32);
  activity_instance notify(#"hash_e45235202c233be7");
  activity_instance.var_3e1725fab7bc1b79 = 0;
  function_731d8baaaaac59ed();

  if(activity_instance.playerparticipants.size == 1) {
    activity_instance.var_52ce2a5e160675aa.maxhealth = 4000;
    activity_instance.var_52ce2a5e160675aa.health = activity_instance.var_52ce2a5e160675aa.maxhealth;
  } else if(activity_instance.playerparticipants.size == 2) {
    activity_instance.var_52ce2a5e160675aa.maxhealth = 5000;
    activity_instance.var_52ce2a5e160675aa.health = activity_instance.var_52ce2a5e160675aa.maxhealth;
  } else if(activity_instance.playerparticipants.size == 3) {
    activity_instance.var_52ce2a5e160675aa namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty_darkaether");
    activity_instance.var_52ce2a5e160675aa.maxhealth = 7000;
    activity_instance.var_52ce2a5e160675aa.health = activity_instance.var_52ce2a5e160675aa.maxhealth;
  } else if(activity_instance.playerparticipants.size == 4) {
    activity_instance.var_52ce2a5e160675aa namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty_darkaether");
    activity_instance.var_52ce2a5e160675aa.maxhealth = 9000;
    activity_instance.var_52ce2a5e160675aa.health = activity_instance.var_52ce2a5e160675aa.maxhealth;
  }

  activity_instance.var_1b427daee5caa57c = int(activity_instance.var_52ce2a5e160675aa.maxhealth / 5);
  activity_instance.health_threshold_1 = int(activity_instance.var_52ce2a5e160675aa.maxhealth - activity_instance.var_1b427daee5caa57c);
  activity_instance.health_threshold_2 = int(activity_instance.health_threshold_1 - activity_instance.var_1b427daee5caa57c);
  activity_instance.var_3bc9af44c80b4d3e = int(activity_instance.health_threshold_2 - activity_instance.var_1b427daee5caa57c);
  activity_instance.var_3bc9b244c80b53d7 = int(activity_instance.var_3bc9af44c80b4d3e - activity_instance.var_1b427daee5caa57c);
  activity_instance.var_3bc9b144c80b51a4 = int(activity_instance.var_3bc9b244c80b53d7 - activity_instance.var_1b427daee5caa57c);
  var_fbe65c220e7f250e = int(activity_instance.var_1b427daee5caa57c / 2);
  activity_instance.health_threshold_1 = int(activity_instance.var_52ce2a5e160675aa.maxhealth - var_fbe65c220e7f250e);
  var_405af1a71a6c2a30 = int(activity_instance.var_1b427daee5caa57c / 3);
  var_5f19c73c3971bff = int(activity_instance.var_1b427daee5caa57c - var_405af1a71a6c2a30);
  activity_instance.health_threshold_2 = int(activity_instance.var_52ce2a5e160675aa.maxhealth - activity_instance.var_1b427daee5caa57c - var_5f19c73c3971bff);
  activity_instance thread function_44de213cc1ec0fdb(activity_instance.var_52ce2a5e160675aa.health, activity_instance.var_52ce2a5e160675aa.maxhealth);
  activity_instance thread function_dfd369a96d2aa41b();
  activity_instance thread function_4874c9860b48338a();

  if(!isDefined(activity_instance.var_52ce2a5e160675aa)) {
    count = 0;
    max_time = 100;

    while(!isDefined(activity_instance.var_52ce2a5e160675aa) && count < max_time) {
      count++;
      waitframe();
    }
  }

  if(isDefined(activity_instance.var_52ce2a5e160675aa)) {
    logstring("[TAURUS_BOSS_FIGHT] taurus razor boss is defined for squad: " + activity_instance.playerparticipants[0].sessionsquadid);
    activity_instance.var_52ce2a5e160675aa waittill(#"death");
    logstring("[TAURUS_BOSS_FIGHT] taurus razor boss has been defeated for squad: " + activity_instance.playerparticipants[0].sessionsquadid);
  }

  activity_instance notify(#"hash_ed43a07ed6cf1b18");

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  foreach(ai in activity_instance.var_bd41962e459d97d9) {
    if(isDefined(ai)) {
      ai kill();
    }
  }

  if(isDefined(self.var_56205fc45af46c07)) {
    self.var_56205fc45af46c07 function_4b939ee7049a6c6b();
  } else {
    thread function_f29829806d21d257();
  }

  wait 4;

  if(getdvarint(@ "hash_8bd16c6d701b3215", 1)) {
    namespace_299913de46d0a77::mark_complete(self.playerparticipants, #"taurus_cradle_vents");
  }

  function_ed540f5e72c5b19f("sat_cin_taurus_exfil", activity_instance.var_11169ae0af2b5d18.var_72a6aa9735e66b4e, 49);
  activity_instance notify(#"hash_71354c266616adf6");
}

function function_f29829806d21d257() {
  wait 5;

  if(isDefined(self.var_56205fc45af46c07)) {
    self.var_56205fc45af46c07 function_4b939ee7049a6c6b();
  }
}

function function_9611e7d808c60e70() {
  if(!isDefined(self.var_11169ae0af2b5d18.var_fa230970c8a669e1)) {
    self.var_11169ae0af2b5d18.var_fa230970c8a669e1 = utility::getStructArray(self.var_11169ae0af2b5d18.target, "targetname");
  }

  self.var_11169ae0af2b5d18.var_14f8bdeecca4b86e = [];
  self.var_11169ae0af2b5d18.var_562b1dde7c41e6e5 = [];
  self.var_11169ae0af2b5d18.var_72a6aa9735e66b4e = [];
  self.var_11169ae0af2b5d18.var_812b5de9f4d3e02e = [];
  self.var_11169ae0af2b5d18.var_bfada7313477273a = [];
  self.var_11169ae0af2b5d18.var_9f93a4a08339bf62 = [];
  self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn = [];
  self.var_11169ae0af2b5d18.var_a0ba48fcf76a069f = [];
  self.var_11169ae0af2b5d18.var_757e83b6546673b9 = [];
  self.var_11169ae0af2b5d18.var_ff9c14d6f59251cc = [];
  self.var_11169ae0af2b5d18.var_2a2e2818eea75418 = [];

  foreach(target in self.var_11169ae0af2b5d18.var_fa230970c8a669e1) {
    if(isDefined(target.script_noteworthy)) {
      if(target.script_noteworthy == "heli_reinforceNode") {
        self.var_11169ae0af2b5d18.var_52e071281ce0bea5 = target;
      }

      if(target.script_noteworthy == "taurus_boss_location_teleport") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_14f8bdeecca4b86e, target)) {
          self.var_11169ae0af2b5d18.var_14f8bdeecca4b86e[self.var_11169ae0af2b5d18.var_14f8bdeecca4b86e.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_intro_teleport") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_562b1dde7c41e6e5, target)) {
          self.var_11169ae0af2b5d18.var_562b1dde7c41e6e5[self.var_11169ae0af2b5d18.var_562b1dde7c41e6e5.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_outro_teleport") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_72a6aa9735e66b4e, target)) {
          self.var_11169ae0af2b5d18.var_72a6aa9735e66b4e[self.var_11169ae0af2b5d18.var_72a6aa9735e66b4e.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_ai_spawn") {
        self.var_11169ae0af2b5d18.var_f1f56825ed43a336 = target;
      }

      if(target.script_noteworthy == "taurus_boss_teleport") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_812b5de9f4d3e02e, target)) {
          self.var_11169ae0af2b5d18.var_812b5de9f4d3e02e[self.var_11169ae0af2b5d18.var_812b5de9f4d3e02e.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_teleport_ground") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_bfada7313477273a, target)) {
          self.var_11169ae0af2b5d18.var_bfada7313477273a[self.var_11169ae0af2b5d18.var_bfada7313477273a.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_teleport_threshold") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_9f93a4a08339bf62, target)) {
          self.var_11169ae0af2b5d18.var_9f93a4a08339bf62[self.var_11169ae0af2b5d18.var_9f93a4a08339bf62.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_vtol_strafe_spawn") {
        if(!arraycontains(self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn, target)) {
          self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn[self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn.size] = target;
          target.var_34323f6064980a97 = utility::getStruct(target.target, "targetname");
        }
      }

      if(target.script_noteworthy == "taurus_boss_mega_jump") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_a0ba48fcf76a069f, target)) {
          self.var_11169ae0af2b5d18.var_a0ba48fcf76a069f[self.var_11169ae0af2b5d18.var_a0ba48fcf76a069f.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_mega_jump_ground") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_757e83b6546673b9, target)) {
          self.var_11169ae0af2b5d18.var_757e83b6546673b9[self.var_11169ae0af2b5d18.var_757e83b6546673b9.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_hide_struct") {
        self.var_11169ae0af2b5d18.taurus_boss_hide_struct = target;
      }

      if(target.script_noteworthy == "taurus_boss_block_traversal_struct") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_ff9c14d6f59251cc, target)) {
          self.var_11169ae0af2b5d18.var_ff9c14d6f59251cc[self.var_11169ae0af2b5d18.var_ff9c14d6f59251cc.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_respawn_struct") {
        if(!arraycontains(self.var_11169ae0af2b5d18.var_2a2e2818eea75418, target)) {
          self.var_11169ae0af2b5d18.var_2a2e2818eea75418[self.var_11169ae0af2b5d18.var_2a2e2818eea75418.size] = target;
        }
      }

      if(target.script_noteworthy == "taurus_boss_area_goal_target") {
        self.var_11169ae0af2b5d18.taurus_boss_area_goal_target = target;
      }
    }
  }

  self.var_11169ae0af2b5d18.var_c2f00c5e8cbc4819 = arraycombine(self.var_11169ae0af2b5d18.var_812b5de9f4d3e02e, self.var_11169ae0af2b5d18.var_bfada7313477273a);
}

function function_6582602a0f68fd95(einflictor, attacker, idamage, idflags, damagetype, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  damage = idamage;

  if(isPlayer(attacker) || isPlayer(attacker.owner)) {
    if(isPlayer(attacker.owner) && isDefined(attacker.occupants)) {
      damage = 0;
      return damage;
    }

    if(self.activity_instance.var_bceb4defa877a28b) {
      var_a210c32b01101c5b = self.activity_instance.shield;
      var_15f6c90aba19016a = self.activity_instance.shield.radius;

      if(isDefined(attacker) && isDefined(var_a210c32b01101c5b) && isDefined(var_15f6c90aba19016a)) {
        var_3573d20ad2b8b4d6 = utility::playerwithindistance(attacker, var_a210c32b01101c5b.origin, var_15f6c90aba19016a);

        if(var_3573d20ad2b8b4d6) {
          damage = function_b161705ab2ec5e2a(damage);
          var_21c2113034863f2a = self.var_21c2113034863f2a ?? self.maxhealth;

          if(var_21c2113034863f2a - self.health > 350) {
            self.activity_instance.shield notify(#"bubble_shield_end");
          }
        } else if(isDefined(vpoint)) {
          dist = distancesquared(var_a210c32b01101c5b.origin, vpoint);
          max_dist = squared(var_15f6c90aba19016a);

          if((damagetype == "MOD_EXPLOSIVE" || damagetype == "MOD_GRENADE_SPLASH") && dist <= max_dist) {
            damage = function_b161705ab2ec5e2a(damage);
            var_21c2113034863f2a = self.var_21c2113034863f2a ?? self.maxhealth;

            if(var_21c2113034863f2a - self.health > 350) {
              self.activity_instance.shield notify(#"bubble_shield_end");
            }
          } else {
            damage = 0;
          }
        } else {
          damage = 0;
        }
      } else {
        damage = 0;
      }
    } else {
      damage = function_b161705ab2ec5e2a(damage);

      if(isDefined(sweapon) && issubstr(sweapon.basename, "molotov")) {
        if(!isDefined(self.var_4ed5aebdeccf4ab3) || isDefined(self.var_4ed5aebdeccf4ab3) && self.var_4ed5aebdeccf4ab3 != sweapon) {
          var_a1e68c33991c906f = self.activity_instance function_bca3d29631e7a365(self.activity_instance.var_11169ae0af2b5d18.var_c2f00c5e8cbc4819);
          function_b13fbfca816682f8(var_a1e68c33991c906f, undefined, undefined, 1);
          self.var_4ed5aebdeccf4ab3 = sweapon;
        }
      }
    }
  } else {
    damage = 0;
  }

  if(damage != 0) {
    function_68eb2f3b0a8d487b(damage);
  }

  attackerentnum = isent(attacker) ? attacker getentitynumber() : "??";
  logstring("[TAURUS_BOSS_FIGHT] - Squad " + self.activity_instance.playerparticipants[0].sessionsquadid + " - damage: " + damage + " , attacker: " + attackerentnum + " , weapon: " + sweapon.basename + " , damagetype: " + damagetype);
  return damage;
}

function function_b161705ab2ec5e2a(damage) {
  if(damage > 350) {
    if(self.activity_instance.playerparticipants.size < 2) {
      damage = 250;
    } else {
      damage = 350;
    }
  }

  return damage;
}

function function_44de213cc1ec0fdb(health, maxhealth) {
  activity_instance = self;
  var_d084144714e08adc = spawnStruct();
  var_d084144714e08adc.health = health;
  var_d084144714e08adc.maxhealth = maxhealth;

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_taurus_razor", var_d084144714e08adc);
  }

  activity_instance.var_d084144714e08adc = var_d084144714e08adc;
}

function private function_68eb2f3b0a8d487b(damage) {
  if(!isDefined(self)) {
    return;
  }

  activity_instance = self.activity_instance;

  if(activity_instance.var_d084144714e08adc) {
    activity_instance.var_d084144714e08adc.health -= damage;

    foreach(player in activity_instance.playerparticipants) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1);
    }
  }
}

function function_ed540f5e72c5b19f(bink, structs, timeout) {
  wait 1;
  var_64bb57aa2d6e8b35 = function_61508267d6776fc7(self);
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886(bink, {
    #timeout: timeout, #countdown: 0, #structs: structs, #players: self.playerparticipants
  });
}

function function_dfd369a96d2aa41b() {
  activity_instance = self;
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_58b2fa2816579c03", activity_instance.playerparticipants);
  z_offset = 80;
  obj_id = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_boss");

  if(!isDefined(activity_instance.var_b8a81212f5cac515)) {
    activity_instance.var_b8a81212f5cac515 = [];
  }

  activity_instance.var_b8a81212f5cac515[activity_instance.var_b8a81212f5cac515.size] = obj_id;
  objidpoolmanager::objective_set_play_intro(obj_id, 0);
  objidpoolmanager::objective_set_play_outro(obj_id, 0);
  objidpoolmanager::update_objective_onentity(obj_id, activity_instance.var_52ce2a5e160675aa);
  objidpoolmanager::update_objective_setzoffset(obj_id, z_offset);
  function_2b8e3d3ae2a6414a(obj_id, 0);
  activity_instance.objective_id = obj_id;

  if(isDefined(activity_instance.var_52ce2a5e160675aa)) {
    activity_instance.var_52ce2a5e160675aa waittill(#"death");
  }

  activity_instance ob_story_mission_utils::function_bf67716fb8dfd3d4(activity_instance.objective_id, activity_instance.playerparticipants);
  activity_instance ob_story_mission_utils::function_94bd9141862a4ba6(activity_instance.playerparticipants);
}

function function_731d8baaaaac59ed() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_bd3dc139b2001bb2 = activity_instance.varianttag + "_enc_vol";
  activity_instance.var_239038cef4e118da = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 0, 1, 1);

  if(activity_instance.playerparticipants.size <= 2) {
    function_1a9d724a960fa19d(activity_instance.var_239038cef4e118da, "squad_size_small", 1);
  }

  if(activity_instance.playerparticipants.size >= 3) {
    function_1a9d724a960fa19d(activity_instance.var_239038cef4e118da, "squad_size_large", 1);
  }

  function_64ac8c4e752f4dca(activity_instance.var_239038cef4e118da, 0);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(activity_instance.var_239038cef4e118da, &function_5b4302ab50e521fe, activity_instance);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_239038cef4e118da, &function_e89fa165da5ce379, activity_instance);
  ai_spawn_director::function_5c8b22954b3bfa37(activity_instance.var_239038cef4e118da, &function_8dda102ee4c0220e, activity_instance);
  activity_instance utility::waittill_any_timeout(5, "hunter_spawned");
}

function function_8dda102ee4c0220e(requestid, userdata, wavenumber) {
  activity_instance = userdata;

  if(activity_instance.var_52ce2a5e160675aa utility::ent_flag("big_boss_hide")) {
    return true;
  }

  return false;
}

function function_5b4302ab50e521fe(requestid, userdata) {
  activity_instance = userdata;
  activity_instance notify(#"hunter_spawned");
}

function private function_e89fa165da5ce379(request_id, userdata, agent, data) {
  activity_instance = userdata;
  agent.activity_instance = activity_instance;
  activity_instance.var_3e1725fab7bc1b79++;

  if(!isDefined(activity_instance.var_bd41962e459d97d9)) {
    activity_instance.var_bd41962e459d97d9 = [];
  }

  activity_instance.var_bd41962e459d97d9[activity_instance.var_bd41962e459d97d9.size] = agent;

  if(!agent callback::exists(#"on_ai_killed", &function_2d7e57043c3c2b3d)) {
    agent callback::add(#"on_ai_killed", &function_2d7e57043c3c2b3d);
  }

  if(issubstr(agent.classname, "razor")) {
    activity_instance.var_52ce2a5e160675aa = agent;
    agent.var_e404556cbd0d36fd = &function_6582602a0f68fd95;
    agent thread function_77dd95f6dced42b9();
  }

  agent.var_9f2ea1a062933d97 = 800;
  agent thread function_65086b7f8b06ccce(agent.var_9f2ea1a062933d97);

  if(getdvarint(@ "hash_3fdaf23f5ca285d", 0)) {
    if(agent != activity_instance.var_52ce2a5e160675aa) {
      var_6535037930e36dd6 = randomfloatrange(0.5, 2);
      agent utility::delaycall(var_6535037930e36dd6, &kill);
    }
  }

}

function private function_2d7e57043c3c2b3d(params) {
  if(isDefined(self.activity_instance) && self.activity_instance.state == "Active") {
    activity_instance = self.activity_instance;
    activity_instance.var_bd41962e459d97d9 = arrayremove(activity_instance.var_bd41962e459d97d9, self);
    activity_instance.var_3e1725fab7bc1b79--;
  }
}

function private function_65086b7f8b06ccce(var_9f2ea1a062933d97) {
  self notify(#"hash_24b70e870833679d");
  self endon(#"hash_24b70e870833679d");
  self endon(#"death", #"hash_27b56bded285a50a");
  activity_instance = self.activity_instance;

  if(!isDefined(var_9f2ea1a062933d97)) {
    var_9f2ea1a062933d97 = 800;
  }

  if(issubstr(self.classname, "razor")) {
    var_9f2ea1a062933d97 = 500;
  }

  activity_instance.hunterradius = 5000;

  while(true) {
    activity_instance = self.activity_instance;

    if(isDefined(activity_instance) && activity_instance.state == "Active") {
      if(!isDefined(self.favoriteenemy) || !arraycontains(activity_instance.playerparticipants, self.favoriteenemy) || !activity_instance function_65f4adfe6b7a9508(self.favoriteenemy)) {
        self.favoriteenemy = activity_instance function_d8d8b0d55f488e99(self);
      }

      if(isDefined(self.favoriteenemy)) {
        self getenemyinfo(self.favoriteenemy);
        goal_pos = getclosestpointonnavmesh(self.favoriteenemy.origin);
        var_a3005f3f454b4fd9 = distancesquared(goal_pos, self.origin);

        if(var_a3005f3f454b4fd9 < squared(activity_instance.hunterradius) && var_a3005f3f454b4fd9 > squared(var_9f2ea1a062933d97)) {
          self setstealthstate("combat");

          if(issubstr(self.agent_type, "jugg")) {
            self.goalradius = int(var_9f2ea1a062933d97);
            self.script_goalradius = var_9f2ea1a062933d97;
            self setgoalpos(goal_pos);
          } else {
            self notify(#"hash_7078c4bdb4d4c709");
            thread ai_behavior::behavior_combatRushOrigin(self, goal_pos, var_9f2ea1a062933d97);
          }

          if(getdvarint(@ "hash_8a5c774d1873a7a7", 0)) {
            debugstar(goal_pos, (1, 1, 0), 20, "<dev string:x1cd>", 1);
            line(self.origin, goal_pos, (1, 1, 0), 1, 0, 20);
          }
        } else {
          self notify(#"hash_7078c4bdb4d4c709");
        }
      }
    } else {
      break;
    }

    wait 1;
  }
}

function private function_d8d8b0d55f488e99(agent = undefined) {
  activity_instance = self;
  candidates = [];

  foreach(player in activity_instance.playerparticipants) {
    if(function_65f4adfe6b7a9508(player, agent)) {
      candidates[candidates.size] = player;
    }
  }

  if(candidates.size <= 0) {
    return;
  }

  randindex = randomintrange(0, candidates.size);
  return candidates[randindex];
}

function private function_65f4adfe6b7a9508(player, agent = undefined) {
  activity_instance = self;

  if(isDefined(agent)) {
    if(distancesquared(player.origin, agent.origin) > squared(activity_instance.hunterradius)) {
      return false;
    }
  }

  return !player::isinlaststand(player) && !player ob_laststand::is_eliminated();
}

function private is_eliminated(player) {
  return player ob_laststand::is_eliminated();
}

function function_77dd95f6dced42b9() {
  self endon(#"death");
  activity_instance = self.activity_instance;
  var_31bf6e21e8e4deda = [];
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_4";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_5";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_6";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_7";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_8";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_9";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_10";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_12";
  var_31bf6e21e8e4deda[var_31bf6e21e8e4deda.size] = "razor_boss_fight_taunt_13";
  var_13cf1865ac0d04b6 = [];
  var_13cf1865ac0d04b6[var_13cf1865ac0d04b6.size] = "razor_boss_fight_taunt_2";
  var_13cf1865ac0d04b6[var_13cf1865ac0d04b6.size] = "razor_boss_fight_taunt_3";
  var_13cf1865ac0d04b6[var_13cf1865ac0d04b6.size] = "razor_boss_fight_taunt_11";
  var_d5633abaebd046a1 = var_31bf6e21e8e4deda;
  var_d3156f14f38a752d = undefined;
  wait randomintrange(12, 14);

  while(true) {
    arrayrandomize(var_d5633abaebd046a1);
    vo = utility::array_random(var_d5633abaebd046a1);

    if(vo == var_d3156f14f38a752d) {
      while(true) {
        vo = utility::array_random(var_d5633abaebd046a1);

        if(vo != var_d3156f14f38a752d) {
          break;
        }

        waitframe();
      }
    }

    if(!utility::ent_flag("big_boss_hide") && self.activity_instance.playerparticipants.size > 0) {
      overlord::playevent(vo, self.activity_instance.playerparticipants);
    }

    var_d3156f14f38a752d = vo;
    var_d5633abaebd046a1 = arrayremove(var_d5633abaebd046a1, vo);

    if(var_d5633abaebd046a1.size == 0) {
      if(isDefined(activity_instance.var_a1b05901ea89932e)) {
        if(!isDefined(activity_instance.var_ac974cf17d813e21)) {
          var_d5633abaebd046a1 = var_13cf1865ac0d04b6;
          activity_instance.var_ac974cf17d813e21 = 1;
        } else {
          return;
        }
      }
    }

    wait randomintrange(20, 25);
  }
}

function private function_4874c9860b48338a() {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;
  assert(isDefined(RAZOR));
  RAZOR endon(#"death");

  if(!isDefined(self.var_11169ae0af2b5d18.var_9f93a4a08339bf62) || isDefined(self.var_11169ae0af2b5d18.var_9f93a4a08339bf62) && self.var_11169ae0af2b5d18.var_9f93a4a08339bf62.size == 0) {
    return;
  }

  var_ecc516716509b577 = 2;
  var_6c1e68f1b60bece1 = activity_instance.health_threshold_1;
  activity_instance function_9acb3bd7e71bfd47(var_6c1e68f1b60bece1, var_ecc516716509b577);

  iprintlnbold("<dev string:x1eb>");

  logstring("[TAURUS_BOSS_FIGHT] PHASE 2 START for squad: " + activity_instance.playerparticipants[0].sessionsquadid);
  activity_instance function_9acb3cd7e71bff7a(activity_instance.health_threshold_2);

  iprintlnbold("<dev string:x1f9>");

  logstring("[TAURUS_BOSS_FIGHT] PHASE 3 START for squad: " + activity_instance.playerparticipants[0].sessionsquadid);
  RAZOR.var_284295d15924d5e2 = 1;
  activity_instance function_9acb3dd7e71c01ad(activity_instance.var_3bc9af44c80b4d3e);

  iprintlnbold("<dev string:x207>");

  logstring("[TAURUS_BOSS_FIGHT] PHASE 4 START for squad: " + activity_instance.playerparticipants[0].sessionsquadid);
  activity_instance function_9acb36d7e71bf248();

  iprintlnbold("<dev string:x215>");

  logstring("[TAURUS_BOSS_FIGHT] PHASE 5 START for squad: " + activity_instance.playerparticipants[0].sessionsquadid);
  RAZOR.var_ffe8650b1759974c = 1;
  activity_instance function_9acb37d7e71bf47b();
}

function private function_9acb3bd7e71bfd47(var_c9b1bbb785d009e7, var_e3a5075273a650b4) {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;
  assert(isDefined(RAZOR));
  RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfc824aa5fb098");

  while(RAZOR.health > var_c9b1bbb785d009e7) {
    if(RAZOR.var_fcad186e2c469201 > var_e3a5075273a650b4) {
      break;
    }

    waitframe();
  }
}

function private function_9acb3cd7e71bff7a(var_c9b1bbb785d009e7) {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;
  assert(isDefined(RAZOR));
  RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfcb24aa5fb5b1");

  while(true) {
    activity_instance function_bc7cf11dc82a083e();
    var_1f4357b0ee25cdcb = gettime() + randomintrange(3000, 8000);

    while(gettime() < var_1f4357b0ee25cdcb) {
      if(RAZOR.health <= var_c9b1bbb785d009e7) {
        return;
      }

      waitframe();
    }
  }
}

function private function_1bb79f83302713e3(var_a9de52c7113fabb9, var_a9ba64c711175897, minhealth) {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;

  while(isalive(RAZOR) && RAZOR.health > minhealth && !isDefined(activity_instance.var_27313d55834be815)) {
    activity_instance function_91773fb391603245();
    var_1e1a241d04ab8a02 = randomfloatrange(var_a9de52c7113fabb9, var_a9ba64c711175897);
    wait var_1e1a241d04ab8a02;
  }
}

function private function_9acb3dd7e71c01ad(var_c9b1bbb785d009e7) {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;
  assert(isDefined(RAZOR));
  RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfca24aa5fb3fe");
  var_bbe935c718216472 = 12;
  var_bbc63fc717fb32b8 = 16;
  activity_instance thread function_1bb79f83302713e3(var_bbe935c718216472, var_bbc63fc717fb32b8, var_c9b1bbb785d009e7);
  var_cfd01053bd757843 = [0, 1];
  var_996d6d70fe40e090 = [60, 40];

  while(RAZOR.health > var_c9b1bbb785d009e7) {
    var_f1cac850679fe7c = utility::random_weighted(var_cfd01053bd757843, var_996d6d70fe40e090);
    cooldown_time = randomfloatrange(4, 8);

    switch (var_f1cac850679fe7c) {
      case 0:
        activity_instance function_bc7cf11dc82a083e();
        break;
      case 1:
        activity_instance bubble_shield_teleport(var_c9b1bbb785d009e7);
        break;
      default:
        assertmsg("<dev string:x223>" + var_f1cac850679fe7c);
        break;
    }

    if(RAZOR.health <= var_c9b1bbb785d009e7) {
      cooldown_time = 1;
    }

    wait cooldown_time;
  }
}

function private function_9acb36d7e71bf248() {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;
  assert(isDefined(RAZOR));
  RAZOR endon(#"death");
  activity_instance notify(#"hash_c5bfcd24aa5fb917");

  iprintlnbold("<dev string:x249>");

  if(ai::function_4dfef669cb588e3f(RAZOR)) {
    while(ai::function_4dfef669cb588e3f(RAZOR)) {
      waitframe();
    }
  }

  activity_instance thread function_f3c9b06d9dbaa1af();
  RAZOR utility::ent_flag_set("big_boss_hide");
  RAZOR val::set("razor_teleport_hide", "damage", 0);
  RAZOR val::set("razor_teleport_hide", "ignoreall", 1);
  RAZOR val::set("razor_teleport_hide", "hide", 1);
  ob_story_mission_utils::function_bf67716fb8dfd3d4(activity_instance.objective_id, activity_instance.playerparticipants);
  var_d7d7dab076f95ec = utility::function_1808878d1c511ce8(self.var_11169ae0af2b5d18.taurus_boss_hide_struct.origin, self.var_11169ae0af2b5d18.taurus_boss_hide_struct.angles);
  RAZOR function_b13fbfca816682f8(self.var_11169ae0af2b5d18.taurus_boss_hide_struct, "bubble_shield_teleport", "big_boss_attack");
  RAZOR motionwarpcancel();
  RAZOR linkTo(var_d7d7dab076f95ec, "tag_origin");

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_3b2d60bb28baec16();
  }

  activity_instance utility::waittill_any_timeout(5, "hunter_spawned");
  var_88a7f1372bf07da5 = 3;

  if(activity_instance.playerparticipants.size >= 3) {
    var_88a7f1372bf07da5 = 4;
  }

  count = 0;
  max_time = 3600;

  while(activity_instance.var_3e1725fab7bc1b79 > var_88a7f1372bf07da5 && count < max_time) {
    count++;
    waitframe();
  }

  var_a1e68c33991c906f = utility::array_random(self.var_11169ae0af2b5d18.var_9f93a4a08339bf62);
  var_617399512183e890 = [];
  min_dist = squared(256);

  foreach(var_a1e68c33991c906f in self.var_11169ae0af2b5d18.var_9f93a4a08339bf62) {
    foreach(player in self.playerparticipants) {
      if(distancesquared(var_a1e68c33991c906f.origin, player.origin) > min_dist) {
        var_617399512183e890[var_617399512183e890.size] = var_a1e68c33991c906f;
      }
    }
  }

  var_a1e68c33991c906f = utility::array_random(var_617399512183e890);

  if(!isDefined(var_a1e68c33991c906f)) {
    iprintlnbold("<dev string:x276>");

    var_a1e68c33991c906f = utility::array_random(self.var_11169ae0af2b5d18.var_9f93a4a08339bf62);
  }

  var_a1e68c33991c906f.radius = 32;
  RAZOR motionwarpcancel();
  RAZOR unlink();
  RAZOR val::reset_all("razor_teleport_hide");
  RAZOR function_b13fbfca816682f8(var_a1e68c33991c906f, "boss_hide_teleport", "big_boss_hide");

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_e231206f1628d4c6(1);
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }

  ob_story_mission_utils::function_d5c26a8718a339cd(activity_instance.objective_id, activity_instance.playerparticipants);
  utility::array_delete([var_d7d7dab076f95ec]);
  RAZOR utility::ent_flag_clear("big_boss_hide");
}

function private function_9acb37d7e71bf47b() {
  activity_instance = self;
  RAZOR = self.var_52ce2a5e160675aa;
  assert(isDefined(RAZOR));
  RAZOR endon(#"death");
  wait 1;
  level overlord::playevent("razor_boss_fight_taunt_1", activity_instance.playerparticipants);
  wait 5;
  activity_instance.var_a1b05901ea89932e = 1;
  activity_instance notify(#"hash_c5bfcc24aa5fb764");
  var_bbe935c718216472 = 5;
  var_bbc63fc717fb32b8 = 10;
  activity_instance thread function_1bb79f83302713e3(var_bbe935c718216472, var_bbc63fc717fb32b8, 0);
  var_cfd01053bd757843 = [0, 1, 2];
  var_a04c9e27cc30177a = 55;
  var_346dc2a06799a4b5 = 25;
  var_994324430bfafc92 = 20;
  var_bcaa8cd0b4bcecf6 = [var_a04c9e27cc30177a, var_346dc2a06799a4b5, var_994324430bfafc92];
  var_996d6d70fe40e090 = arraycopy(var_bcaa8cd0b4bcecf6);

  while(true) {
    var_f1cac850679fe7c = utility::random_weighted(var_cfd01053bd757843, var_996d6d70fe40e090);

    foreach(var_3df0bb51e760c566, var_5031d18f5ddb55fb in var_996d6d70fe40e090) {
      if(var_3df0bb51e760c566 == var_f1cac850679fe7c) {
        var_fb00f779ddbbeb85 = int(var_996d6d70fe40e090[var_3df0bb51e760c566] * 0.5);
        var_996d6d70fe40e090[var_3df0bb51e760c566] = max(var_fb00f779ddbbeb85, 5);
        continue;
      }

      var_996d6d70fe40e090[var_3df0bb51e760c566] = var_bcaa8cd0b4bcecf6[var_3df0bb51e760c566];
    }

    cooldown_time = randomfloatrange(2, 5);

    switch (var_f1cac850679fe7c) {
      case 0:
        activity_instance function_bc7cf11dc82a083e();
        break;
      case 1:
        activity_instance bubble_shield_teleport(0);
        break;
      case 2:
        success = activity_instance function_968e8f8e79b0ddc6();

        if(!success) {
          cooldown_time = 0.5;
        }

        break;
      default:
        assertmsg("<dev string:x2ad>" + var_f1cac850679fe7c);
        break;
    }

    wait cooldown_time;
  }
}

function function_91773fb391603245() {
  activity_instance = self;

  if(self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn.size == 0) {
    return;
  }

  if(isDefined(self.var_56205fc45af46c07)) {
    return;
  }

  if(self.var_41964d9110b1cf5["vehicles"].size > self.var_d3254054df6fc17a["vehicles"] || self.var_41964d9110b1cf5["entities"].size > self.var_d3254054df6fc17a["entities"]) {
    return;
  }

  victim = utility::array_random(self.playerparticipants);

  if(!isDefined(victim)) {
    return;
  }

  degrees = 75;

  foreach(node in self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn) {
    if(utility::within_fov(victim gettagorigin("tag_eye"), victim getplayerangles(), node.origin, cos(degrees))) {
      var_5d227cecd1afd2d0 = node;
    }
  }

  if(!isDefined(var_5d227cecd1afd2d0)) {
    var_5d227cecd1afd2d0 = utility::array_random(self.var_11169ae0af2b5d18.taurus_boss_vtol_strafe_spawn);
  }

  var_5d227cecd1afd2d0 vehicle_spawn::set_flag(10);
  var_e4199ca140e107b4 = var_5d227cecd1afd2d0.var_34323f6064980a97;
  activity_instance.var_e13ea20d2b31d303 = namespace_cf9a4f547edbca10::function_879241d6eca278b();
  var_1d847054e3aef4b0 = {
    #isattacking: 0, #var_24954f14e27b448d: 1, #target: victim, #spawnnode: var_5d227cecd1afd2d0
  };
  self.var_56205fc45af46c07 = self[[self.var_e13ea20d2b31d303.spawn]](var_1d847054e3aef4b0);

  if(!isDefined(self.var_56205fc45af46c07)) {
    return;
  }

  self.var_52ce2a5e160675aa utility::ent_flag_set("big_boss_attack");
  activity_instance thread function_171fd21f399e254a();

  if(isDefined(self.var_25c4fc9f3ad68e42)) {
    self.var_56205fc45af46c07.health = self.var_25c4fc9f3ad68e42;
  }

  self.var_56205fc45af46c07 vehicle_allowplayerstandon(0);
  self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.var_2f436ee6869ef2b2]](victim);
  var_914be7a30f89a273 = utility::function_1808878d1c511ce8(var_e4199ca140e107b4.origin, var_e4199ca140e107b4.angles);
  thread function_68dab18d72e987c1();
  self.var_56205fc45af46c07.activity_instance = activity_instance;
  self.var_56205fc45af46c07.var_3a79afe576bae9 = &function_7ceb400fbfa14217;
  thread function_59771e58d5fef03c(victim);
  function_177acf97c65b3c3c(victim, var_e4199ca140e107b4, var_914be7a30f89a273);

  if(isDefined(self.var_56205fc45af46c07)) {
    self.var_56205fc45af46c07 utility::waittill_any("near_goal", "death");

    if(isDefined(self.var_56205fc45af46c07)) {
      thread namespace_10644456bd81b45c::function_360d7e0860217cf4(self.var_56205fc45af46c07);

      if(arraycontains(self.var_41964d9110b1cf5["vehicles"], self.var_56205fc45af46c07)) {
        self.var_41964d9110b1cf5["vehicles"] = arrayremove(self.var_41964d9110b1cf5["vehicles"], self.var_56205fc45af46c07);
      }

      self.var_56205fc45af46c07 waittill(#"death");
    }
  }

  utility::array_delete([var_914be7a30f89a273]);
  self.var_56205fc45af46c07 = undefined;
  self.var_52ce2a5e160675aa utility::ent_flag_clear("big_boss_attack");
}

function function_59771e58d5fef03c(victim) {
  self.var_56205fc45af46c07 endon(#"death");
  var_7c2267ca376ef252 = 0;
  min_dist = squared(4000);

  while(!var_7c2267ca376ef252 && isDefined(victim)) {
    if(isDefined(victim)) {
      if(distancesquared(self.var_56205fc45af46c07.origin, victim.origin) <= min_dist) {
        var_7c2267ca376ef252 = 1;
        break;
      }
    }

    waitframe();
  }

  if(!isDefined(victim)) {
    return;
  }

  ignore_array = [victim];
  result = trace::ray_trace(victim.origin + (0, 0, 1000), victim.origin + (0, 0, -1000), ignore_array);
  ground_pos = result["position"];

  if(isDefined(ground_pos)) {
    if(self.shield) {
      var_d5aa60bffa31a70d = distance2d(ground_pos, self.shield.origin);

      if(var_d5aa60bffa31a70d <= self.shield.radius) {
        ground_pos = (ground_pos[0], ground_pos[1], victim.origin[2]);
      }
    }

    self.marker = utility::function_1808878d1c511ce8(ground_pos, (0, 0, 0));
    playFXOnTag(utility::getfx("vfx_sat_wc_cradle_impact_target_giantmachete_size36"), self.marker, "tag_origin");
    self.var_56205fc45af46c07 thread function_11fa678a514a2efc(self);
    self.var_56205fc45af46c07 function_d0bc53ce89f46daa(self.marker, 2);
    self.var_56205fc45af46c07 notify(#"done_shooting");
  }
}

function function_11fa678a514a2efc(activity_instance) {
  utility::waittill_any("death", "done_shooting");

  if(isDefined(activity_instance.marker)) {
    killfxontag(utility::getfx("vfx_sat_wc_cradle_impact_target_giantmachete_size36"), activity_instance.marker, "tag_origin");
  }

  utility::array_delete([activity_instance.marker]);
}

function function_d0bc53ce89f46daa(target, missilecount) {
  self endon(#"death");
  self endon(#"crashing");
  missiletags = ["tag_fx_missiles_right", "tag_fx_rockets_right", "tag_fx_missiles_left", "tag_fx_rockets_left"];
  var_71ffb3b5903d6ac0 = ["fire_missile_4", "fire_missile_4", "fire_missile_1", "fire_missile_1"];
  wait 1;
  shots = 0;

  while(shots < missilecount) {
    if(!target) {
      break;
    }

    var_ad9e617e3c1fb0aa = self gettagorigin(missiletags[1]);
    targetpos = target.origin;
    var_606d7606836b794 = vectorNormalize(var_ad9e617e3c1fb0aa - targetpos);
    targetpitch = vectortopitch(var_606d7606836b794 * -1);
    var_f0bdade03f04e976 = (targetpitch + 5, self.angles[1], self.angles[2]);
    var_fb87996113bb6bd9 = anglesToForward(var_f0bdade03f04e976);
    var_614260aaf8f69a08 = var_ad9e617e3c1fb0aa + var_fb87996113bb6bd9 * 50;
    var_5d88509d1ece9b99 = var_ad9e617e3c1fb0aa + var_fb87996113bb6bd9 * 100;
    missileright = weapon_utility::_magicbullet(self.missileweapon, var_614260aaf8f69a08, var_5d88509d1ece9b99, self);
    missileright missile_settargetEnt(target);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[1], "on", 0);
    wait 0.5;
    var_e102635e44e9e649 = self gettagorigin(missiletags[3]);
    targetpos = target.origin;
    var_5bab3eff246dd10b = vectorNormalize(var_e102635e44e9e649 - targetpos);
    targetpitch = vectortopitch(var_5bab3eff246dd10b * -1);
    var_f0bdade03f04e976 = (targetpitch + 5, self.angles[1], self.angles[2]);
    var_fb87996113bb6bd9 = anglesToForward(var_f0bdade03f04e976);
    var_baece2beb8c3f959 = var_e102635e44e9e649 + var_fb87996113bb6bd9 * 50;
    var_8cac471c45ae8448 = var_e102635e44e9e649 + var_fb87996113bb6bd9 * 100;
    var_9fda9c8a137c36fb = weapon_utility::_magicbullet(self.missileweapon, var_baece2beb8c3f959, var_8cac471c45ae8448, self);
    var_9fda9c8a137c36fb missile_settargetEnt(target);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[3], "on", 0);
    wait 0.5;
    shots += 2;
  }
}

function function_177acf97c65b3c3c(victim, var_e4199ca140e107b4, var_914be7a30f89a273) {
  self.var_56205fc45af46c07 endon(#"death");
  var_7c2267ca376ef252 = 0;
  min_dist = squared(4500);

  while(!var_7c2267ca376ef252 && isDefined(victim)) {
    if(isDefined(victim)) {
      if(distancesquared(self.var_56205fc45af46c07.origin, victim.origin) <= min_dist) {
        var_7c2267ca376ef252 = 1;
        break;
      }
    }

    waitframe();
  }

  self.var_56205fc45af46c07.exitnode = var_e4199ca140e107b4;
  self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.var_6fc2f4f8c208d047]](var_914be7a30f89a273);
  self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.flyaway]]();
}

function private function_4b939ee7049a6c6b() {
  if(isDefined(self.turret)) {
    self.turret setentityowner(undefined);

    if(isDefined(self.turret.firetarget)) {
      self.turret.firetarget delete();
    }
  }

  if(isDefined(self.var_795c9a23417e649c)) {
    self.var_795c9a23417e649c setentityowner(undefined);
    self.var_795c9a23417e649c delete();
  }

  if(isDefined(self.var_bf973a4d1cadadc9)) {
    self.var_bf973a4d1cadadc9 setentityowner(undefined);
    self.var_bf973a4d1cadadc9 delete();
  }

  namespace_37f5741ccbccb7a::function_f04f59d2046db4a1();
}

function function_68dab18d72e987c1() {
  activity_instance = self;

  while(isalive(activity_instance.var_56205fc45af46c07)) {
    activity_instance.var_56205fc45af46c07 waittill(#"damage", damage, attacker, direction_vec, point, damagetype, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    activity_instance.var_25c4fc9f3ad68e42 = activity_instance.var_56205fc45af46c07.health;
  }
}

function function_7ceb400fbfa14217(data) {
  if(isPlayer(data.attacker)) {
    if(self.targetname == "taurus_boss_01") {
      self.activity_instance.var_27313d55834be815 = 1;
    }
  }

  return true;
}

function private function_40babb966ce5b795(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");

  if(!isDefined(level.var_2f458e68d9c2a57d)) {
    level.var_2f458e68d9c2a57d = 0;
  }

  wait 5;

  if(level.var_2f458e68d9c2a57d) {
    return;
  }

  level.var_2f458e68d9c2a57d = 1;

  if(!isDefined(activity_instance.var_4bb40ad1eb3955d4)) {
    activity_instance.var_4bb40ad1eb3955d4 = [];
  }

  var_33d16dd08c6942b = utility::getStructArray("bot_ambush", "script_noteworthy");

  foreach(var_1db6818f2baade5a in var_33d16dd08c6942b) {
    var_f6bcf6ae48d76938 = var_1db6818f2baade5a.targetname;
    var_5c69f913c66dbf0a = getnoentvolumearray(var_f6bcf6ae48d76938 + "_trigger", "targetname");
    var_89dbc1c81b2e1ebd = undefined;

    if(isarray(var_5c69f913c66dbf0a) && var_5c69f913c66dbf0a.size > 0) {
      var_89dbc1c81b2e1ebd = var_5c69f913c66dbf0a[0];
    }

    if(!var_89dbc1c81b2e1ebd) {
      continue;
    }

    var_89dbc1c81b2e1ebd.triggered = 0;
    var_b019719ed237b270 = utility::getStructArray(var_89dbc1c81b2e1ebd.target, "targetname");
    spawned_bots = namespace_299913de46d0a77::function_a02051276eee66cf(var_b019719ed237b270, "ambush");
    var_a3692e022fe7659e = var_1db6818f2baade5a.targetname + "_enc";
    var_35a47d77cbc5f1a6 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_a3692e022fe7659e, 1, 0, 1, 2);
    activity_instance.var_4bb40ad1eb3955d4[var_89dbc1c81b2e1ebd.target] = {
      #var_7d120394360b3228: var_35a47d77cbc5f1a6, #bots: spawned_bots, #spawns: var_b019719ed237b270, #trigger: var_89dbc1c81b2e1ebd
    };
    trigger::makeenterexittrigger(var_89dbc1c81b2e1ebd, &function_48f68b82bfef5544, undefined, undefined, undefined, undefined, self);
  }
}

function private function_48f68b82bfef5544(enteringentity, trigger, payload) {
  if(trigger.triggered) {
    return;
  }

  if(!isPlayer(enteringentity)) {
    return;
  }

  activity_instance = payload;
  ambushes = activity_instance.var_4bb40ad1eb3955d4;
  var_b537224d99a2539 = getarraykeys(ambushes);

  if(!arraycontains(var_b537224d99a2539, trigger.target)) {
    return;
  }

  var_6d498e1c9c14affb = activity_instance.var_4bb40ad1eb3955d4[trigger.target];

  if(!var_6d498e1c9c14affb) {
    return;
  }

  if(!var_6d498e1c9c14affb.bots || !isarray(var_6d498e1c9c14affb.bots) || var_6d498e1c9c14affb.bots.size == 0) {
    return;
  }

  foreach(bot in var_6d498e1c9c14affb.bots) {
    bot notify(#"ambush");
  }
}

function private function_76a669a782c346f0(var_d00d527c90eba19d) {
  RAZOR = self;
  RAZOR endon(#"death", #"end_stay_in_shield");

  while(true) {
    RAZOR setgoalpos(var_d00d527c90eba19d, 32);
    RAZOR.fixednode = 1;
    wait 0.5;
  }
}

function private function_1d6ce4c5b4240b9d(minhealth) {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  shield = activity_instance.shield;
  assert(shield);
  RAZOR endon(#"death");
  shield endon(#"death");

  while(true) {
    if(RAZOR.health <= minhealth) {
      activity_instance notify(#"razor_bubble_shield_interrupt");
    }

    waitframe();
  }
}

function private function_5628fd1cdf4748eb() {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR waittill(#"end_stay_in_shield");
  newweapon = weapon_utility::function_d2c8356dc369d9ce(RAZOR.var_8f92cbd3ff8d3175.basename);
  RAZOR.weapon = newweapon;
  RAZOR utility::initweapon(newweapon);
  RAZOR giveweapon(newweapon);
  RAZOR setspawnweapon(newweapon);
  RAZOR.primaryweapon = newweapon;
}

function private function_e16e83f7e46ed269(shield, var_58dc2db5b9d8a507) {
  RAZOR = self;
  RAZOR endon(#"death", #"end_stay_in_shield");

  if(shield) {
    shield endon(#"death");
  }

  var_92e857b04f5111db = 2.5;
  initial_delay = var_58dc2db5b9d8a507 - var_92e857b04f5111db;

  if(initial_delay > 0) {
    wait initial_delay;
  }

  var_93c9079bec8ece92 = 0;
  var_7998f87f299c14df = 0;

  while(true) {
    delaytime = RAZOR function_fa51b1f4b7a829fe();

    if(delaytime == 0) {
      if(var_93c9079bec8ece92) {
        killfxontag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
        var_93c9079bec8ece92 = 0;
      }

      if(!var_7998f87f299c14df) {
        playFXOnTag(utility::getfx("war_machine_warning_loop"), RAZOR, "tag_weapon_right");
        var_7998f87f299c14df = 1;
      }
    } else if(delaytime <= var_92e857b04f5111db) {
      if(!var_93c9079bec8ece92) {
        playFXOnTag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
        var_93c9079bec8ece92 = 1;
      }
    } else {
      if(var_93c9079bec8ece92) {
        killfxontag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
        var_93c9079bec8ece92 = 0;
      }

      if(var_7998f87f299c14df) {
        killfxontag(utility::getfx("war_machine_warning_loop"), RAZOR, "tag_weapon_right");
        var_7998f87f299c14df = 0;
      }
    }

    waitframe();
  }
}

function private function_264e3dda5056dca7(shield, var_58dc2db5b9d8a507) {
  RAZOR = self;
  RAZOR function_e16e83f7e46ed269(shield, var_58dc2db5b9d8a507);

  if(isalive(RAZOR)) {
    killfxontag(utility::getfx("war_machine_warning_startup"), RAZOR, "tag_weapon_right");
    killfxontag(utility::getfx("war_machine_warning_loop"), RAZOR, "tag_weapon_right");
  }
}

function private function_2c4a011b9a84f664(shield) {
  RAZOR = self;
  RAZOR endon(#"death", #"end_stay_in_shield");
  shield endon(#"death");
  RAZOR.var_8f92cbd3ff8d3175 = RAZOR.primaryweapon;
  newweapon = weapon_utility::function_d2c8356dc369d9ce("war_machine_razor_sat_ob");
  RAZOR.weapon = newweapon;
  RAZOR utility::initweapon(newweapon);
  RAZOR giveweapon(newweapon);
  RAZOR setspawnweapon(newweapon);
  RAZOR.primaryweapon = newweapon;
  var_58dc2db5b9d8a507 = 3.5;
  RAZOR thread function_22d00184f533125f(var_58dc2db5b9d8a507);
  RAZOR thread function_264e3dda5056dca7(shield, var_58dc2db5b9d8a507);
  RAZOR.activity_instance thread function_50cabc879ebfbb3();
  RAZOR thread function_5628fd1cdf4748eb();
}

function bubble_shield_teleport(minhealth) {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  RAZOR endon(#"death");
  RAZOR utility::ent_flag_set("big_boss_attack");
  var_a1e68c33991c906f = utility::array_random(activity_instance.var_11169ae0af2b5d18.var_9f93a4a08339bf62);
  var_617399512183e890 = [];
  min_dist = squared(256);

  foreach(var_a1e68c33991c906f in activity_instance.var_11169ae0af2b5d18.var_9f93a4a08339bf62) {
    foreach(player in activity_instance.playerparticipants) {
      if(distancesquared(var_a1e68c33991c906f.origin, player.origin) > min_dist) {
        var_617399512183e890[var_617399512183e890.size] = var_a1e68c33991c906f;
      }
    }
  }

  var_a1e68c33991c906f = utility::array_random(var_617399512183e890);

  if(isDefined(activity_instance.var_dbe8004bae378861)) {
    if(activity_instance.var_dbe8004bae378861 == var_a1e68c33991c906f) {
      arrayremove(var_617399512183e890, activity_instance.var_dbe8004bae378861);
      var_a1e68c33991c906f = utility::array_random(var_617399512183e890);
    }
  }

  if(!isDefined(var_a1e68c33991c906f)) {
    iprintlnbold("<dev string:x276>");

    var_a1e68c33991c906f = utility::array_random(activity_instance.var_11169ae0af2b5d18.var_9f93a4a08339bf62);
  }

  activity_instance.var_dbe8004bae378861 = var_a1e68c33991c906f;
  var_a1e68c33991c906f.radius = 32;
  RAZOR function_b13fbfca816682f8(var_a1e68c33991c906f, "bubble_shield_teleport", "big_boss_attack");
  RAZOR waittill(#"bubble_shield_teleport");
  thread function_11086c3ca7f3123d();
  var_a0e4dc67a15b6ee = var_a1e68c33991c906f.origin;
  var_72f93e0da430a9ca = trace::create_default_contents(1);
  var_687f3eea0075eb21 = trace::ray_trace(var_a1e68c33991c906f.origin, var_a1e68c33991c906f.origin + (0, 0, -100), undefined, var_72f93e0da430a9ca);
  var_a0e4dc67a15b6ee = var_687f3eea0075eb21["position"];
  var_549d3e66dbad96c9 = utility::spawn_model("eqp_sat_wm_bubble_shield_razor", var_a0e4dc67a15b6ee, var_a1e68c33991c906f.angles);
  var_549d3e66dbad96c9 setscriptablepartstate(#"visibility", #"show");
  var_549d3e66dbad96c9 setscriptablepartstate(#"active", #"active");
  RAZOR thread utility::delete_on_death(var_549d3e66dbad96c9);
  RAZOR notify(#"hash_27b56bded285a50a");
  RAZOR thread function_76a669a782c346f0(var_a1e68c33991c906f.origin);
  activity_instance bubble_shield(var_549d3e66dbad96c9);
  activity_instance thread function_7e7a59c6146f57c8();
  activity_instance thread function_1d6ce4c5b4240b9d(minhealth);

  if(RAZOR.var_fbfd19c92fa30b2a) {
    RAZOR thread function_1cb0df0e704933c();
  }

  RAZOR thread function_2c4a011b9a84f664(activity_instance.shield);
  result = utility::waittill_any_ents_return(activity_instance.shield, "bubble_shield_end", activity_instance.shield, "bubble_shield_broken", activity_instance.shield, "bubble_shield_overridden", activity_instance, "razor_bubble_shield_interrupt");
  RAZOR notify(#"end_stay_in_shield");

  if(isDefined(result)) {
    if(result == "razor_bubble_shield_interrupt") {
      activity_instance.shield notify(#"bubble_shield_end");
    }
  }

  var_549d3e66dbad96c9 setscriptablepartstate(#"destroy", #"active");
  RAZOR.fixednode = 0;
  RAZOR setgoalentity(var_549d3e66dbad96c9);

  foreach(player in activity_instance.playerparticipants) {
    player ob_story_mission_utils::function_8461cd72518a3a5b();
  }

  activity_instance.var_bceb4defa877a28b = 0;
  wait 1;
  RAZOR thread function_65086b7f8b06ccce();
  RAZOR cleargoalentity();
  var_549d3e66dbad96c9 delete();
  var_a1e68c33991c906f = RAZOR.activity_instance function_bca3d29631e7a365(RAZOR.activity_instance.var_11169ae0af2b5d18.var_c2f00c5e8cbc4819);
  RAZOR function_b13fbfca816682f8(var_a1e68c33991c906f, "teleport_after_big_boss_attack", "big_boss_attack", 1);
  RAZOR utility::ent_flag_clear("big_boss_attack");
}

function private function_22d00184f533125f(var_9f3bc39e1f4b516d) {
  RAZOR = self;
  RAZOR.dontevershoot = 1;
  RAZOR utility::waittill_any_timeout(var_9f3bc39e1f4b516d, "death", "end_stay_in_shield");
  RAZOR.dontevershoot = 0;
}

function bubble_shield(var_549d3e66dbad96c9) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  assert(isDefined(bundle), "<dev string:x2d3>");

  if(bundle.var_1bff71f32e38282c) {
    players = getplayersinradius(var_549d3e66dbad96c9.origin, 500);

    foreach(player in players) {
      player prestreamasset("model", bundle.var_1bff71f32e38282c, 500);
      player thread function_c3ce29ab93cae117(bundle.var_1bff71f32e38282c, var_549d3e66dbad96c9);
    }
  }

  init_data();
  shield = function_31c2c3f7530be71b(var_549d3e66dbad96c9);
  self.shield = shield;
  thread function_a9b73497aea883d8(shield);
}

function private function_7e7a59c6146f57c8() {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  var_a210c32b01101c5b = activity_instance.shield;
  var_15f6c90aba19016a = activity_instance.shield.radius;
  RAZOR endon(#"death", #"end_stay_in_shield");
  var_8a8336bd0bc966b3 = 2000;
  var_3c271829d1a03dbd = gettime();
  var_eb9705697b0d091 = [];

  while(isDefined(var_a210c32b01101c5b)) {
    activity_instance.var_bceb4defa877a28b = utility::playerwithindistance(RAZOR, var_a210c32b01101c5b.origin, var_15f6c90aba19016a);

    if(activity_instance.var_bceb4defa877a28b) {
      var_3c271829d1a03dbd = gettime();
    } else {
      var_f8bf8cfdd99a37c7 = gettime() - var_3c271829d1a03dbd;

      if(var_f8bf8cfdd99a37c7 > var_8a8336bd0bc966b3) {
        activity_instance notify(#"razor_bubble_shield_interrupt");
        break;
      }
    }

    foreach(player in activity_instance.playerparticipants) {
      var_3573d20ad2b8b4d6 = utility::playerwithindistance(player, var_a210c32b01101c5b.origin, var_15f6c90aba19016a);
      var_44d33f520d75a4ee = activity_instance.var_bceb4defa877a28b && !var_3573d20ad2b8b4d6;

      if(!isDefined(var_eb9705697b0d091[player.guid]) || var_eb9705697b0d091[player.guid] != var_44d33f520d75a4ee) {
        if(var_44d33f520d75a4ee) {
          player ob_story_mission_utils::function_c3ec2281422ef667();
        } else {
          player ob_story_mission_utils::function_8461cd72518a3a5b();
        }
      }

      var_eb9705697b0d091[player.guid] = var_44d33f520d75a4ee;
    }

    waitframe();
  }
}

function private init_data() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  data = {};
  data.var_7ff2b15d178975ed = bundle.var_24f0532b0a0098f8 ?? 0;
  data.health = self.var_f6ce3f6c3c2ead86.bundle.var_480290b6ae0cd3b9 ?? bundle.bubbleshieldhealth ?? 1600;
  data.lifetime = supers_mp::function_b302d192481449e7(level.superglobals.staticsuperdata["super_bubble_shield"]);
  data.var_3080e759a26cd844 = bundle.var_446db2ad6d1ca831;
  data.var_6ed782b00e2247f = bundle.var_b8ef4ce26234af32;
  data.var_48afd0d39aecdecc = bundle.var_b9092e554648f288 ?? 1;
  data.var_69fccb1b1188f88c = bundle.var_82b0075c1a3056fd ?? 10;
  data.var_130a5cdc70c98749 = bundle.var_74e2daa5af97f986;
  data.xmodel = bundle.var_1bff71f32e38282c;
  data.var_f7f3c29a983ac216 = bundle.var_f7f3c29a983ac216 ?? 1000;
  data.var_c272397339d03bc2 = bundle.var_ef38ec7471ff4caf;
  data.var_7466ff13ec4679d4 = bundle.var_9416a2eea30b924b;
  data.var_3f469df3353cc979 = bundle.var_8b579fc538551ca0;
  data.var_366598a7478a3ab5 = bundle.var_7c7b182f000fd78;
  data.var_130a5cdc70c98749 = 0;
  self.var_76d21985b86ceb6d = data;
}

function private function_31c2c3f7530be71b(grenade) {
  assert(grenade, "<dev string:x330>");
  data = self.var_76d21985b86ceb6d;
  assert(isDefined(data.xmodel), "<dev string:x357>");
  var_7c170ceae0649b57 = [#"teamselect", self.var_52ce2a5e160675aa.team];
  shield = spawnscriptable("super_bubble_shield", grenade.origin, (0, 0, 0), undefined, var_7c170ceae0649b57);
  shield.connectedplayer = self;
  shield.var_3080e759a26cd844 = data.var_3080e759a26cd844;
  shield.var_6ed782b00e2247f = data.var_6ed782b00e2247f;
  shield.maxhealth = max(data.health, 1);
  shield.health = data.health;
  shield.radius = function_decb653c5689e4ca(data.xmodel)[1];
  shield.var_c272397339d03bc2 = data.var_c272397339d03bc2;
  shield.var_7466ff13ec4679d4 = data.var_7466ff13ec4679d4;
  shield.var_3f469df3353cc979 = data.var_3f469df3353cc979;
  shield.var_cd361b3d06fd5f62 = data.var_366598a7478a3ab5 ? shield.radius * data.var_366598a7478a3ab5 : shield.radius;
  shield.var_f7f3c29a983ac216 = data.var_f7f3c29a983ac216;

  if(data.var_130a5cdc70c98749) {
    shield.var_9812589bfcf2d959 = function_8bf6c5fe849106c4(grenade.origin, shield.angles, 8, 1.5 * shield.radius, shield.radius);

    if(grenade getlinkedparent()) {
      grenade thread function_17bb190e2627faed(shield);
    }
  }

  if(!isDefined(level.var_a0dcc921bb9a5edb)) {
    level.var_a0dcc921bb9a5edb = [];
  }

  level.var_a0dcc921bb9a5edb[level.var_a0dcc921bb9a5edb.size] = shield;

  if(!isDefined(self.var_6c00fba3cff48bda)) {
    self.var_6c00fba3cff48bda = [];
  }

  self.var_6c00fba3cff48bda[self.var_6c00fba3cff48bda.size] = shield;
  shield.var_e0fea5cb3722761c = shield;
  shield.var_a16ffdbb5f30f3c3 = 0;
  return shield;
}

function private function_17bb190e2627faed(shield) {
  while(true) {
    if(shield.var_9812589bfcf2d959) {
      destroynavobstacle(shield.var_9812589bfcf2d959);
    }

    if(self) {
      shield.var_9812589bfcf2d959 = function_8bf6c5fe849106c4(shield.origin, shield.angles, 8, 1.5 * shield.radius, shield.radius);
    } else {
      return;
    }

    waitframe();
  }
}

function private function_5c8bd21a54425f4b(lifetime) {
  self endon(#"hash_e95ced04f8eba21a");
  wait lifetime;
  self notify(#"bubble_shield_end");
}

function private function_17e3d2b7a35618a7(time) {
  self endon(#"hash_e95ced04f8eba21a");
  wait time;
  function_4c933c70377b9554("shield_heavy_damaged");
}

function private function_a9b73497aea883d8(BubbleShield) {
  activity_instance = self;
  BubbleShield endon(#"death");
  result = utility::waittill_any_ents_return(BubbleShield, "bubble_shield_end", BubbleShield, "bubble_shield_broken", BubbleShield, "bubble_shield_overridden", activity_instance.var_52ce2a5e160675aa, "death");
  bubble_shield_end(BubbleShield);
}

function private bubble_shield_end(BubbleShield, var_cdc765ea8454942 = 0) {
  if(!var_cdc765ea8454942) {
    BubbleShield.var_e0fea5cb3722761c setscriptablepartstate("shield_base", "shield_destroyed");
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_bubble_shield");
  BubbleShield notify(#"hash_e95ced04f8eba21a");

  if(isDefined(BubbleShield.var_9812589bfcf2d959)) {
    destroynavobstacle(BubbleShield.var_9812589bfcf2d959);
    BubbleShield.var_9812589bfcf2d959 = undefined;
  }

  assert(arraycontains(level.var_a0dcc921bb9a5edb, BubbleShield), "<dev string:x370>");
  level.var_a0dcc921bb9a5edb = arrayremove(level.var_a0dcc921bb9a5edb, BubbleShield);

  if(BubbleShield.connectedplayer) {
    BubbleShield.connectedplayer.var_6c00fba3cff48bda = arrayremove(BubbleShield.connectedplayer.var_6c00fba3cff48bda, BubbleShield);
  }

  BubbleShield.var_de268bc611446f83 = undefined;

  if(!var_cdc765ea8454942) {
    wait 1;
  }

  BubbleShield.var_e0fea5cb3722761c freescriptable();
  BubbleShield.var_e0fea5cb3722761c = undefined;
}

function private function_c3ce29ab93cae117(var_2c8bae8aeb289cc1, grenade) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait 2;
  self prestreamasset("model", var_2c8bae8aeb289cc1, -1);
}

function private function_4c933c70377b9554(new_state) {
  var_87705ec7eac1724b = self getscriptablepartstate("shield_base");

  if(var_87705ec7eac1724b != new_state) {
    self setscriptablepartstate("shield_base", new_state);
  }
}

function private function_eddd5be5346bbc04(params) {
  RAZOR = self;

  if(RAZOR utility::ent_flag("razor_scripted_mega_jumps")) {
    if(RAZOR.var_436d85c3fa135df6) {
      return (gettime() > params.var_3b0e88701692e2de + 100);
    }

    return (gettime() > params.var_3b0e88701692e2de + 2000);
  }

  return false;
}

function private function_1bbbbfdbf5ac4ebf(params) {
  RAZOR = self;

  if(RAZOR.var_436d85c3fa135df6) {
    params.var_eb4fa5ef492fcbeb = 0;
    params.var_c32f1dabd0a40652 = RAZOR.var_436d85c3fa135df6[0];
    params.var_61eb9e7b72b14237 = RAZOR.var_436d85c3fa135df6[1];
    RAZOR.var_436d85c3fa135df6 = undefined;
  } else {
    RAZOR.activity_instance function_d4485ee4aeb0e70f(params);
  }

  return true;
}

function private function_95002684b6906b85(params) {
  RAZOR = self;
  RAZOR endon(#"death");
  RAZOR notify(#"Razor_Teleport");

  if(RAZOR.var_ffe8650b1759974c) {
    wait 1.5;
    var_80d912b322c791b9 = anglesToForward((0, RAZOR.angles[1], 0));
    var_9dd41c98183c3514 = 16384;
    var_7c4df563cb5625b6 = 25000000;
    var_6bd24b5908983b7e = 60;
    var_6f277c6717c1733d = cos(var_6bd24b5908983b7e);
    var_4b390795688cbed1 = arraycopy(RAZOR.activity_instance.playerparticipants);

    foreach(player in var_4b390795688cbed1) {
      if(!isalive(player)) {
        continue;
      }

      var_432605291f2cb6e9 = distancesquared(player.origin, params.jump_end);

      if(var_432605291f2cb6e9 <= var_9dd41c98183c3514) {
        continue;
      }

      var_23e55f91a5a9f5ee = distancesquared(player.origin, RAZOR.origin);

      if(var_23e55f91a5a9f5ee > var_7c4df563cb5625b6) {
        continue;
      }

      var_eb6684aa34a63d0f = vectornormalize2(player.origin - RAZOR.origin);
      var_685dcddaa76d6f32 = vectordot(var_80d912b322c791b9, var_eb6684aa34a63d0f);

      if(var_685dcddaa76d6f32 < var_6f277c6717c1733d) {
        continue;
      }

      RAZOR function_b3c3716e2fedee4b(RAZOR.origin, player.origin, 3);
      wait 0.1;
    }
  }
}

function private function_d2b05b641beec7b2(params) {
  RAZOR = self;
  RAZOR notify(#"hash_76ac8b75cbe5b289");
}

function private function_5cfd84c20e94e1b2(var_f47a191be88e41ef, target_point) {
  var_9b29474c307e8c9c = 16384;
  var_eef34eebe53b91da = 3240000;
  var_c04454b446a533d3 = distance2dsquared(var_f47a191be88e41ef, target_point);
  return var_c04454b446a533d3 > var_9b29474c307e8c9c && var_c04454b446a533d3 < var_eef34eebe53b91da;
}

function private function_5416a4b3b09fb827(activity_instance) {
  RAZOR = self;
  var_c35a8d063792e83a = [];

  foreach(player in activity_instance.playerparticipants) {
    potential_target = getclosestpointonnavmesh(player.origin);
    var_b647018b2d624684 = potential_target + (0, 0, 650);
    var_de1ccfa13154a3fd = potential_target + (0, 0, -100);
    trace_result = RAZOR trace::ai_trace(var_b647018b2d624684, var_de1ccfa13154a3fd, undefined, [player, RAZOR]);

    if(trace_result["fraction"] > 0.95) {
      continue;
    }

    var_a817bdcdf488eda8 = trace_result["shape_position"];

    if(var_a817bdcdf488eda8[2] - player.origin[2] > 100) {
      continue;
    }

    var_c35a8d063792e83a[var_c35a8d063792e83a.size] = var_a817bdcdf488eda8;
  }

  return var_c35a8d063792e83a;
}

function private function_d45fc0d8a6f5f84b(starting_pos, var_a817bdcdf488eda8, activity_instance) {
  RAZOR = self;

  var_4a16b12b459935b0 = 60;

  var_fd15319d4621523a = 20;
  var_8857832290e905a8 = var_fd15319d4621523a * 2;
  var_f0b9ebb3a03994e4 = starting_pos - var_a817bdcdf488eda8;

  if(length2d(var_f0b9ebb3a03994e4) > 0) {
    var_b747624055b1917 = vectornormalize2(var_f0b9ebb3a03994e4);
    var_d5eac5e9e21c4e0e = var_a817bdcdf488eda8 + var_b747624055b1917 * var_8857832290e905a8;
    var_fbee9060f99165c9 = var_d5eac5e9e21c4e0e + (0, 0, 650);
    var_d50c7a5e62bb2d38 = var_d5eac5e9e21c4e0e + (0, 0, -100);
    trace_result = trace::sphere_trace(var_fbee9060f99165c9, var_d50c7a5e62bb2d38, var_fd15319d4621523a, activity_instance.playerparticipants);

    if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
      line(var_fbee9060f99165c9, var_d50c7a5e62bb2d38, (1, 1, 1), 1, 0, var_4a16b12b459935b0);
    }

    var_90e69e5eec27f33b = trace_result["position"];

    if(abs(var_90e69e5eec27f33b[2] - var_a817bdcdf488eda8[2]) > 5) {
      if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
        cylinder(var_90e69e5eec27f33b, var_90e69e5eec27f33b + (0, 0, 32), var_fd15319d4621523a, (1, 0, 0), 0, var_4a16b12b459935b0);
      }

      return true;
    } else {
      if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
        cylinder(var_90e69e5eec27f33b, var_90e69e5eec27f33b + (0, 0, 32), var_fd15319d4621523a, (0, 1, 0), 0, var_4a16b12b459935b0);
      }
    }
  }

  return false;
}

function private function_120a444c59c41919(landingpos) {
  RAZOR = self;
  var_25214b3188d90aee = (0, 0, -1);
  gravity = getgravity();
  move_time = 2.5;
  delta = landingpos - RAZOR.origin;
  drop = 0.5 * gravity * squared(move_time);
  drop *= var_25214b3188d90aee;
  launch_velocity = (delta - drop) / move_time;
  var_654bd66f947de151 = 400;
  trace_start = RAZOR.origin + vectorNormalize(launch_velocity) * 5;
  trace_end = RAZOR.origin + vectorNormalize(launch_velocity) * var_654bd66f947de151;
  var_f2c61c5d3b0ac3d1 = trace::create_solid_ai_contents(1);
  trace_result = RAZOR trace::ai_trace(trace_start, trace_end, undefined, RAZOR, var_f2c61c5d3b0ac3d1);

  if(trace_result["fraction"] < 0.95) {
    return 0;
  }

  return 1;
}

function private function_81f29517d4ea81d4(activity_instance, var_6917a1a13a3ef4be) {
  RAZOR = self;
  var_643dea988edc292a = var_6917a1a13a3ef4be[0];
  var_ed74471f44b5efe2 = 1700;

  foreach(var_194a3772ae49e0f in var_6917a1a13a3ef4be) {
    if(var_194a3772ae49e0f[2] >= var_ed74471f44b5efe2) {
      var_643dea988edc292a = var_194a3772ae49e0f;
      break;
    }
  }

  if(function_5cfd84c20e94e1b2(RAZOR.origin, var_643dea988edc292a) && !RAZOR function_d45fc0d8a6f5f84b(RAZOR.origin, var_643dea988edc292a) && !RAZOR function_120a444c59c41919(var_643dea988edc292a)) {
    if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
      iprintlnbold("<dev string:x39b>");
    }

    return [RAZOR.origin, var_643dea988edc292a];
  }

  var_28a54381c8d403f0 = arrayrandomize(activity_instance.var_11169ae0af2b5d18.var_a0ba48fcf76a069f);
  var_cdf60087c76d54a7 = arrayrandomize(activity_instance.var_11169ae0af2b5d18.var_757e83b6546673b9);

  foreach(start_struct in var_28a54381c8d403f0) {
    foreach(var_fe41cd39c047e1b9 in var_cdf60087c76d54a7) {
      if(function_5cfd84c20e94e1b2(start_struct.origin, var_fe41cd39c047e1b9.origin)) {
        if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
          iprintlnbold("<dev string:x3bc>");
        }

        return [start_struct.origin, var_fe41cd39c047e1b9.origin];
      }
    }
  }
}

function private function_105c2a18996320ad(activity_instance) {
  RAZOR = self;
  var_342ea920f91c7dc9 = 0;
  var_80fca5618361e816 = RAZOR.origin;
  var_d8ac1dec21839783 = RAZOR trace::ai_trace(RAZOR.origin + (0, 0, 5), RAZOR.origin + (0, 0, 650), undefined, [RAZOR]);

  if(var_d8ac1dec21839783["fraction"] < 1) {
    min_dist = 9999;

    foreach(var_d80eedd7e54c15c2 in activity_instance.var_11169ae0af2b5d18.var_757e83b6546673b9) {
      curr_dist = distance(RAZOR.origin, var_d80eedd7e54c15c2.origin);

      if(curr_dist < min_dist) {
        var_342ea920f91c7dc9 = 1;
        var_80fca5618361e816 = var_d80eedd7e54c15c2.origin;
        min_dist = curr_dist;
      }
    }
  }

  var_95710648a8c1a89d = 5;
  var_e67d2b409143afde = arrayrandomize(activity_instance.var_11169ae0af2b5d18.var_757e83b6546673b9);

  foreach(var_ed92d3edd3eded9 in var_e67d2b409143afde) {
    if(function_5cfd84c20e94e1b2(var_80fca5618361e816, var_ed92d3edd3eded9.origin)) {
      if(!var_342ea920f91c7dc9 && !RAZOR function_120a444c59c41919(var_ed92d3edd3eded9.origin)) {
        var_95710648a8c1a89d--;

        if(var_95710648a8c1a89d <= 0) {
          break;
        } else {
          continue;
        }
      }

      if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
        iprintlnbold("<dev string:x3df>");
      }

      return [var_80fca5618361e816, var_ed92d3edd3eded9.origin];
    }
  }
}

function private function_d4485ee4aeb0e70f(params) {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  params.var_eb4fa5ef492fcbeb = 0;

  if(!params.var_6917a1a13a3ef4be) {
    var_6917a1a13a3ef4be = RAZOR function_5416a4b3b09fb827(activity_instance);
    params.var_6917a1a13a3ef4be = arrayrandomize(var_6917a1a13a3ef4be);
    params.var_eb4fa5ef492fcbeb = 1;
    return;
  }

  var_6917a1a13a3ef4be = params.var_6917a1a13a3ef4be;

  if(var_6917a1a13a3ef4be.size > 0) {
    var_c1ea8b98c273941c = params.var_5d18b4a4c790b5cc ?? 0;

    if(var_c1ea8b98c273941c < var_6917a1a13a3ef4be.size) {
      var_942cd634ae969b3a = var_6917a1a13a3ef4be[var_c1ea8b98c273941c];
      var_2c24a20606b60e40 = 3;
      var_58ff8df189e76d0f = arrayrandomize(activity_instance.var_11169ae0af2b5d18.var_a0ba48fcf76a069f);

      foreach(current_struct in var_58ff8df189e76d0f) {
        if(!function_5cfd84c20e94e1b2(current_struct.origin, var_942cd634ae969b3a)) {
          continue;
        }

        if(RAZOR function_d45fc0d8a6f5f84b(current_struct.origin, var_942cd634ae969b3a, activity_instance)) {
          var_2c24a20606b60e40--;

          if(var_2c24a20606b60e40 <= 0) {
            break;
          }

          continue;
        }

        if(getdvarint(@ "hash_fe1c45c378010b9d", 0)) {
          iprintlnbold("<dev string:x3fe>");
        }

        params.var_c32f1dabd0a40652 = current_struct.origin;
        params.var_61eb9e7b72b14237 = var_942cd634ae969b3a;
        return;
      }

      params.var_5d18b4a4c790b5cc = var_c1ea8b98c273941c + 1;
      params.var_eb4fa5ef492fcbeb = 1;
      return;
    } else {
      var_1a8d4ebdec9faee6 = RAZOR function_81f29517d4ea81d4(activity_instance, var_6917a1a13a3ef4be);

      if(isDefined(var_1a8d4ebdec9faee6)) {
        params.var_c32f1dabd0a40652 = var_1a8d4ebdec9faee6[0];
        params.var_61eb9e7b72b14237 = var_1a8d4ebdec9faee6[1];
      }

      return;
    }

    return;
  }

  var_160a6154a3b3dbc9 = RAZOR function_105c2a18996320ad(activity_instance);

  if(isDefined(var_160a6154a3b3dbc9)) {
    params.var_c32f1dabd0a40652 = var_160a6154a3b3dbc9[0];
    params.var_61eb9e7b72b14237 = var_160a6154a3b3dbc9[1];
  }

  return;
}

function private function_bc7cf11dc82a083e(var_213fa1f384d2a4a9) {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  RAZOR endon(#"death");
  RAZOR utility::ent_flag_set("big_boss_attack");
  var_f00a9529c1f078f8 = var_213fa1f384d2a4a9 ?? 1;
  activity_instance thread function_f1398095a078956();

  for(var_6ab4eb7fecd7cc74 = 0; var_6ab4eb7fecd7cc74 < var_f00a9529c1f078f8; var_6ab4eb7fecd7cc74++) {
    if(var_6ab4eb7fecd7cc74 > 0) {
      var_887c61941305730d = RAZOR.origin;
      jump_end = undefined;
      var_6917a1a13a3ef4be = RAZOR function_5416a4b3b09fb827(activity_instance);

      if(var_6917a1a13a3ef4be.size > 0) {
        var_6917a1a13a3ef4be = arrayrandomize(var_6917a1a13a3ef4be);

        foreach(location in var_6917a1a13a3ef4be) {
          if(function_5cfd84c20e94e1b2(var_887c61941305730d, location)) {
            jump_end = location;
            break;
          }
        }
      }

      if(!isDefined(jump_end)) {
        var_e67d2b409143afde = arrayrandomize(activity_instance.var_11169ae0af2b5d18.var_757e83b6546673b9);

        foreach(var_ed92d3edd3eded9 in var_e67d2b409143afde) {
          if(function_5cfd84c20e94e1b2(var_887c61941305730d, var_ed92d3edd3eded9.origin)) {
            jump_end = var_ed92d3edd3eded9.origin;
            break;
          }
        }
      }

      if(!isDefined(jump_end)) {
        var_afe275f3230ec4c9 = arrayrandomize(activity_instance.var_11169ae0af2b5d18.var_a0ba48fcf76a069f);

        foreach(var_ed92d3edd3eded9 in var_afe275f3230ec4c9) {
          if(function_5cfd84c20e94e1b2(var_887c61941305730d, var_ed92d3edd3eded9.origin)) {
            jump_end = var_ed92d3edd3eded9.origin;
            break;
          }
        }
      }

      if(!isDefined(jump_end)) {
        break;
      } else {
        RAZOR.var_436d85c3fa135df6 = [var_887c61941305730d, jump_end];
      }
    }

    RAZOR utility::ent_flag_set("razor_scripted_mega_jumps");
    RAZOR waittill(#"hash_76ac8b75cbe5b289");
    RAZOR utility::ent_flag_clear("razor_scripted_mega_jumps");
    RAZOR function_d5e895388c0cdf13(gettime() + randomintrange(550, 800));
    RAZOR thread function_4f1235c57b026135();
  }

  RAZOR utility::ent_flag_clear("big_boss_attack");
  return true;
}

function private function_4f1235c57b026135() {
  self notify(#"hash_ad349087bfc1cad9");
  self endon(#"hash_ad349087bfc1cad9");
  RAZOR = self;
  RAZOR endon(#"death", #"Razor_Teleport");
  wait 5;
  var_a1e68c33991c906f = RAZOR.activity_instance function_bca3d29631e7a365(RAZOR.activity_instance.var_11169ae0af2b5d18.var_c2f00c5e8cbc4819);
  RAZOR function_b13fbfca816682f8(var_a1e68c33991c906f, undefined, undefined, 1);
}

function private function_1cb0df0e704933c(launchorigin, var_139ce90b9e096f2c) {
  RAZOR = self;
  RAZOR endon(#"death");
  var_a98cb6d17a72550d = 5000;
  var_8c33d36d010ba0f4 = RAZOR.var_e394d1e674023dd1 ?? 0;

  if(gettime() < var_8c33d36d010ba0f4 + var_a98cb6d17a72550d) {
    return false;
  }

  if(RAZOR.var_bb76fda8247c793d && RAZOR.var_bb76fda8247c793d.size > 0) {
    foreach(drone in RAZOR.var_bb76fda8247c793d) {
      if(drone) {
        drone drone_launcher::function_66eeda40c88833f();
      }
    }

    wait 0.1;
    RAZOR callback::callback(#"hash_c01295ba6fceedef");
  }

  var_ee7873751a1ab517 = RAZOR drone_launcher::begin_use();

  if(!var_ee7873751a1ab517) {
    return false;
  }

  if(!isDefined(RAZOR.plantedsuperequip)) {
    RAZOR.plantedsuperequip = [];
  }

  var_3b035b7204475b94 = launchorigin ?? RAZOR.origin + (0, 0, 32);
  var_1c53d5ae2e2de845 = var_139ce90b9e096f2c ?? anglesToForward(RAZOR.angles) * 64;
  Launcher = magicgrenademanual("sat_drone_launcher_ob", var_3b035b7204475b94, var_1c53d5ae2e2de845, 0, RAZOR);
  RAZOR.var_e394d1e674023dd1 = gettime();
  Launcher.var_4cd3e9607eb21843 = {
    #var_b6942603b770a629: 120, #var_ce5b6ca4e6c2675c: 80, #drone_model: "veh_sat_mil_air_drone_launcher_quad_razor"};
  Launcher waittill(#"death");
  return true;
}

function private function_968e8f8e79b0ddc6() {
  activity_instance = self;
  RAZOR = activity_instance.var_52ce2a5e160675aa;
  RAZOR endon(#"death");
  RAZOR utility::ent_flag_set("big_boss_attack");
  activity_instance thread function_7741acaf7f4a099c();
  var_a1e68c33991c906f = utility::array_random(RAZOR.activity_instance.var_11169ae0af2b5d18.var_9f93a4a08339bf62);
  RAZOR function_b13fbfca816682f8(var_a1e68c33991c906f, "drone_launcher_teleport_done");
  var_a698e366dc8d1cc4 = 1;

  if(var_a698e366dc8d1cc4) {
    RAZOR waittill(#"drone_launcher_teleport_done");
  }

  success = RAZOR function_1cb0df0e704933c();
  RAZOR utility::function_adae3a467e19ce3("force_teleport_pending");
  RAZOR utility::ent_flag_clear("big_boss_attack");
  return success;
}

function function_2ce23532501bb580() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_8cf436f52891576a)) {
    activity_instance.var_8cf436f52891576a = [];
    activity_instance.var_8cf436f52891576a[activity_instance.var_8cf436f52891576a.size] = "razor_boss_fight_teleporting_samuels";
    activity_instance.var_8cf436f52891576a[activity_instance.var_8cf436f52891576a.size] = "razor_boss_fight_teleporting_harper";
    activity_instance.var_8cf436f52891576a[activity_instance.var_8cf436f52891576a.size] = "razor_boss_fight_teleporting_5050";
  }

  if(activity_instance.var_8cf436f52891576a.size > 0) {
    vo = utility::array_random(activity_instance.var_8cf436f52891576a);
    activity_instance.var_8cf436f52891576a = arrayremove(activity_instance.var_8cf436f52891576a, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playevent(vo, activity_instance.playerparticipants);
    }
  }
}

function function_f1398095a078956() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_e968415139b33e54)) {
    activity_instance.var_e968415139b33e54 = [];
    activity_instance.var_e968415139b33e54[activity_instance.var_e968415139b33e54.size] = "razor_boss_fight_mega_jump_samuels";
    activity_instance.var_e968415139b33e54[activity_instance.var_e968415139b33e54.size] = "razor_boss_fight_mega_jump_harper";
    activity_instance.var_e968415139b33e54[activity_instance.var_e968415139b33e54.size] = "razor_boss_fight_mega_jump_5050";
  }

  wait 1.5;

  if(activity_instance.var_e968415139b33e54.size > 0) {
    vo = utility::array_random(activity_instance.var_e968415139b33e54);
    activity_instance.var_e968415139b33e54 = arrayremove(activity_instance.var_e968415139b33e54, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playevent(vo, activity_instance.playerparticipants);
    }
  }
}

function function_11086c3ca7f3123d() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_e19834acaf969fdb)) {
    activity_instance.var_e19834acaf969fdb = [];
    activity_instance.var_e19834acaf969fdb[activity_instance.var_e19834acaf969fdb.size] = "razor_boss_fight_bubble_shield_harper";
    activity_instance.var_e19834acaf969fdb[activity_instance.var_e19834acaf969fdb.size] = "razor_boss_fight_bubble_shield_5050";

    if(!isDefined(activity_instance.var_558d243bbe1669f6)) {
      level thread overlord::playevent("razor_boss_fight_bubble_shield_first_time_samuels", activity_instance.playerparticipants);
      activity_instance.var_558d243bbe1669f6 = 1;
      return;
    }
  }

  wait 0.5;

  if(activity_instance.var_e19834acaf969fdb.size > 0) {
    vo = utility::array_random(activity_instance.var_e19834acaf969fdb);
    activity_instance.var_e19834acaf969fdb = arrayremove(activity_instance.var_e19834acaf969fdb, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playevent(vo, activity_instance.playerparticipants);
    }
  }
}

function function_50cabc879ebfbb3() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_24b237aa7ade3951)) {
    activity_instance.var_24b237aa7ade3951 = [];
    activity_instance.var_24b237aa7ade3951[activity_instance.var_24b237aa7ade3951.size] = "razor_boss_fight_war_machine_samuels";
    activity_instance.var_24b237aa7ade3951[activity_instance.var_24b237aa7ade3951.size] = "razor_boss_fight_war_machine_harper";
    activity_instance.var_24b237aa7ade3951[activity_instance.var_24b237aa7ade3951.size] = "razor_boss_fight_war_machine_5050";
  }

  wait 2;

  if(activity_instance.var_52ce2a5e160675aa.primaryweapon.basename != "war_machine_razor_sat_ob") {
    return;
  }

  if(!isDefined(activity_instance.shield)) {
    return;
  }

  if(isDefined(activity_instance.var_ce983dd5e63888e0)) {
    return;
  }

  if(activity_instance.var_24b237aa7ade3951.size > 0) {
    vo = utility::array_random(activity_instance.var_24b237aa7ade3951);
    activity_instance.var_24b237aa7ade3951 = arrayremove(activity_instance.var_24b237aa7ade3951, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playevent(vo, activity_instance.playerparticipants);
    }
  }
}

function function_7741acaf7f4a099c() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_c5a64ff4015a20ae)) {
    activity_instance.var_c5a64ff4015a20ae = [];
    activity_instance.var_c5a64ff4015a20ae[activity_instance.var_c5a64ff4015a20ae.size] = "razor_boss_fight_drone_launcher_samuels";
    activity_instance.var_c5a64ff4015a20ae[activity_instance.var_c5a64ff4015a20ae.size] = "razor_boss_fight_drone_launcher_harper";
    activity_instance.var_c5a64ff4015a20ae[activity_instance.var_c5a64ff4015a20ae.size] = "razor_boss_fight_drone_launcher_5050";
  }

  wait 0.5;

  if(activity_instance.var_c5a64ff4015a20ae.size > 0) {
    vo = utility::array_random(activity_instance.var_c5a64ff4015a20ae);
    activity_instance.var_c5a64ff4015a20ae = arrayremove(activity_instance.var_c5a64ff4015a20ae, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playevent(vo, activity_instance.playerparticipants);
    }
  }
}

function function_171fd21f399e254a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_ce983dd5e63888e0)) {
    activity_instance.var_ce983dd5e63888e0 = [];
    activity_instance.var_ce983dd5e63888e0[activity_instance.var_ce983dd5e63888e0.size] = "razor_boss_fight_vtol_samuels";
    activity_instance.var_ce983dd5e63888e0[activity_instance.var_ce983dd5e63888e0.size] = "razor_boss_fight_vtol_harper";
    activity_instance.var_ce983dd5e63888e0[activity_instance.var_ce983dd5e63888e0.size] = "razor_boss_fight_vtol_5050";
  }

  activity_instance.var_ce983dd5e63888e0 = 1;
  wait 0.5;

  if(activity_instance.var_ce983dd5e63888e0.size > 0) {
    vo = utility::array_random(activity_instance.var_ce983dd5e63888e0);
    activity_instance.var_ce983dd5e63888e0 = arrayremove(activity_instance.var_ce983dd5e63888e0, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playevent(vo, activity_instance.playerparticipants);
    }
  }

  activity_instance.var_ce983dd5e63888e0 = undefined;
}

function function_f3c9b06d9dbaa1af() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_52ce2a5e160675aa endon(#"death");

  if(!isDefined(activity_instance.var_c7cc1f4a652d256d)) {
    activity_instance.var_c7cc1f4a652d256d = [];
    activity_instance.var_c7cc1f4a652d256d[activity_instance.var_c7cc1f4a652d256d.size] = "razor_boss_fight_teleport_hide_convo_1";
    activity_instance.var_c7cc1f4a652d256d[activity_instance.var_c7cc1f4a652d256d.size] = "razor_boss_fight_teleport_hide_convo_2";
    activity_instance.var_c7cc1f4a652d256d[activity_instance.var_c7cc1f4a652d256d.size] = "razor_boss_fight_teleport_hide_convo_3";
  }

  wait 1;

  if(activity_instance.var_c7cc1f4a652d256d.size > 0) {
    vo = utility::array_random(activity_instance.var_c7cc1f4a652d256d);
    activity_instance.var_c7cc1f4a652d256d = arrayremove(activity_instance.var_c7cc1f4a652d256d, vo);

    if(activity_instance.playerparticipants.size > 0) {
      level overlord::playconversation(vo, activity_instance.playerparticipants, undefined, 1);
    }
  }
}