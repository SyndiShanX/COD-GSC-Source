/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_cosmodrome\mp_sat_rm_cosmodrome.gsc
*************************************************************************/

#using script_12f27689484d598;
#using script_16ea1b94f0f381b3;
#using scripts\mp\common\equipment\combataxe.gsc;
#using script_1f0925d68f1e342a;
#using script_208a12cbcccbfa63;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using scripts\mp\common\equipment\dart_mark_zero.gsc;
#using scripts\mp\common\equipment\tac_insert.gsc;
#using scripts\mp\common\equipment\bunkerbuster.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\common\equipment\sensor_grenade.gsc;
#using scripts\mp\common\equipment\trophy_system.gsc;
#using script_400030cfadc03f31;
#using script_44280f644740bac;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using script_4d0423a04b5e07d6;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\common\equipment\ied.gsc;
#using scripts\mp\common\equipment\c4.gsc;
#using scripts\mp\common\equipment\ammo_box.gsc;
#using script_5f79c84fc810da15;
#using scripts\mp\common\equipment\smart_seeker.gsc;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using script_72b7a9ef90d206fc;
#using scripts\mp\common\equipment\proximity_alarm.gsc;
#using script_d4343cc8d54c793;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\flags;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_cosmodrome\gen\mp_sat_rm_cosmodrome_art;
#using scripts\mp\maps\mp_sat_rm_cosmodrome\mp_sat_rm_cosmodrome_fx;
#using scripts\mp\maps\mp_sat_rm_cosmodrome\mp_sat_rm_cosmodrome_lighting;

#namespace mp_sat_rm_cosmodrome;

function main() {
  mp_sat_rm_cosmodrome_art::main();
  namespace_43ab95148e0233ac::main();
  namespace_2d8154e353871d1a::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_cosmodrome");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_6f4c3ddec246f296 = getdvarint(@ "hash_ba681a2e853d7437", 0);

  if(level.var_6f4c3ddec246f296 == 0) {
    level.var_6f4c3ddec246f296 = 1;
  }

  level thread function_f8811ef20776826();
  level thread function_46574308874ef95f();
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  callback::add(#"player_spawned", &function_f05e511ed70ead15);
  callback::add(#"player_damaged", &on_player_damaged);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_aefba574b205ea72", &force_fire_rocket);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c2ec8d4b2e02fcf3", &function_5fb26a3787c0bdf9);
  level.var_28e6231348b9a83c = getdvarint(@ "hash_48d080b9bc0c0de5", 0);
  level.var_a097903136baf807 = getdvarint(@ "hash_6b1afb51b04e4e17", 0);
  level.var_19d58327ab9ef21c = {
    #var_1d58efe97d178088: 0
  };
  namespace_ec33f26de741e14e::function_5a52677cbdd3e5e5("<dev string:x24>");
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x30>", "<dev string:x24>", &function_1fdbd1b6292f7453, "<dev string:x43>", "<dev string:x60>", undefined);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x66>", "<dev string:x24>", &force_fire_rocket, "<dev string:x78>", "<dev string:x60>", undefined);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:x8e>", "<dev string:x24>", &function_5fb26a3787c0bdf9, "<dev string:xa1>", "<dev string:x60>", undefined);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:xbf>", "<dev string:x24>", &function_fdf7e5475c31e2df, "<dev string:xdb>", "<dev string:x60>", undefined);
  namespace_ec33f26de741e14e::function_f07ceb2fdbb97f90("<dev string:xf1>", "<dev string:x24>", &function_1d0b5330a2108fd5, "<dev string:x106>", "<dev string:x60>", undefined);
  namespace_ec33f26de741e14e::function_67acbc0c7e614803("<dev string:x12b>", "<dev string:x24>");
}

function private function_17e7739d2ce3fc20() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"weapon_inspect");
    force_fire_rocket();
  }
}

function private function_1fdbd1b6292f7453(host, args) {
  level notify(#"hash_b18331c1bbe1a5f1");

  foreach(scriptable in level.var_6c5f766de6910113) {
    scriptable delete();
  }

  level thread function_46574308874ef95f();
}

function private force_fire_rocket(host, args) {
  level.var_6c5f766de6910113["<dev string:x13c>"] show();
  level notify(#"hash_15d84da6bb2c264f");
  waitframe();
  level notify(#"lift_complete");
  waitframe();
  level notify(#"force_fire_rocket");
  waitframe();
  level notify(#"force_lighting_end");
}

function private function_5fb26a3787c0bdf9(host, args) {
  if(!isDefined(level.var_e2641dff3bf338c6)) {
    level.var_e2641dff3bf338c6 = 0;
  }

  level.var_e2641dff3bf338c6 = !level.var_e2641dff3bf338c6;
  var_3e9ac18ae70e983d = getEnt("<dev string:x143>", "<dev string:x154>");

  if(level.var_e2641dff3bf338c6) {
    var_470ee58c8ac63d99 = {
      #var_8d91eadeb08242e9: 999, #var_959cc31f7b31d1d1: 0, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 1, #var_6fb860f7c9723d4e: 0
    };
    var_32c268196ad6161b = {
      #var_8d91eadeb08242e9: 999, #var_959cc31f7b31d1d1: 0, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
    };
    var_5d1243b769a757c6 = {
      #var_8d91eadeb08242e9: 999, #var_959cc31f7b31d1d1: 0, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
    };
    var_7ed152d8f436fd1c = {
      #var_8d91eadeb08242e9: 999, #var_959cc31f7b31d1d1: 0, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
    };
    var_f3c1816385837674 = {
      #var_8d91eadeb08242e9: 999, #var_959cc31f7b31d1d1: 0, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
    };
    level.var_47b7f498f5a66856 = [var_470ee58c8ac63d99, var_32c268196ad6161b, var_5d1243b769a757c6, var_7ed152d8f436fd1c, var_f3c1816385837674];

    foreach(var_76f3544d9f354a1a in level.var_47b7f498f5a66856) {
      thread function_2627c5eda1ee307a(var_76f3544d9f354a1a, var_3e9ac18ae70e983d);
    }

    return;
  }

  level notify(#"hash_1dc252bbac29a714");
  level notify(#"hash_9ba880da6e315fa2");
}

function private function_1d0b5330a2108fd5(host, args) {
  if(!isDefined(level.var_bff6b898e5539b42)) {
    level.var_bff6b898e5539b42 = 0;
  }

  level.var_bff6b898e5539b42 = !level.var_bff6b898e5539b42;

  if(level.var_bff6b898e5539b42) {
    level.var_f0371dcb5fec4d33.origin = level.var_f0371dcb5fec4d33.original_origin;
    return;
  }

  level.var_f0371dcb5fec4d33.origin = level.var_f0371dcb5fec4d33.var_55256cb15b170af5;
}

function private function_fdf7e5475c31e2df(host, args) {
  level.var_19d58327ab9ef21c.var_1d58efe97d178088 = !level.var_19d58327ab9ef21c.var_1d58efe97d178088;
  iprintlnbold("<dev string:x15f>" + (level.var_19d58327ab9ef21c.var_1d58efe97d178088 ? "<dev string:x16e>" : "<dev string:x173>"));
}

function private on_player_connect(e_player) {
  var_31f92796ec1bdb5d = getdvarint(@ "hash_ed509f3a300edf7e", 0);

  if(var_31f92796ec1bdb5d) {
    e_player thread function_17e7739d2ce3fc20();
  }
}

function private function_46574308874ef95f() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_85fcf44f9e99698a = getentitylessscriptablearray("launch_sequence_lights", "targetname");
  level.var_f0371dcb5fec4d33 = getEnt("world_blocksight", "targetname");

  if(level.var_f0371dcb5fec4d33) {
    level.var_f0371dcb5fec4d33.original_origin = level.var_f0371dcb5fec4d33.origin;
    level.var_f0371dcb5fec4d33.var_55256cb15b170af5 = level.var_f0371dcb5fec4d33.origin - (0, 0, 500);
    level.var_f0371dcb5fec4d33.origin = level.var_f0371dcb5fec4d33.var_55256cb15b170af5;
  }

  level.var_23790ec23d08e3d7 = {
    #gantry_origin: utility::getStruct("gantry_origin", "targetname"), #rocket_origin: utility::getStruct("rocket_origin", "targetname")
  };

  if(!isDefined(level.var_23790ec23d08e3d7.rocket_origin) || !isDefined(level.var_23790ec23d08e3d7.gantry_origin)) {
    return;
  }

  level.var_6c5f766de6910113 = [];
  level.var_6c5f766de6910113["rocket"] = function_2a6c4ff2bdc19645("sat_machinery_rocket_set_fxsim", level.var_23790ec23d08e3d7.rocket_origin);
  level.var_6c5f766de6910113["lift"] = function_2a6c4ff2bdc19645("sat_machinery_lift_rocket_loader_fxsim", level.var_23790ec23d08e3d7.rocket_origin);
  level.var_6c5f766de6910113["gantry_left"] = function_2a6c4ff2bdc19645("sat_building_rocket_gantry_left_arm_grapple_fxsim", level.var_23790ec23d08e3d7.gantry_origin);
  level.var_6c5f766de6910113["gantry_right"] = function_2a6c4ff2bdc19645("sat_building_rocket_gantry_right_arm_grapple_fxsim", level.var_23790ec23d08e3d7.gantry_origin);
  level.var_e64d6fe00735b5cf = getEnt("playerRocketBlocker", "script_noteworthy");

  if(isDefined(level.var_e64d6fe00735b5cf)) {
    level.var_e64d6fe00735b5cf.origin = level.var_6c5f766de6910113["rocket"] gettagorigin("tag_rocket") + (-700, 0, 100);
    level.var_e64d6fe00735b5cf.angles = level.var_6c5f766de6910113["rocket"] gettagangles("tag_rocket");
    level.var_e64d6fe00735b5cf linkTo(level.var_6c5f766de6910113["rocket"], "tag_rocket");
  }

  var_3e9ac18ae70e983d = getEnt("rocket_deatharea", "targetname");
  level.var_6943b4d650579256 = var_3e9ac18ae70e983d.origin;
  var_3e9ac18ae70e983d utility::trigger_off();
  flags::function_2f3408423ccc9b2e("prematch_done");
  level thread function_1451e412885c8892();
  level thread function_64b89e1d1bf3ac67();
  level waittill(#"lift_complete");
  level thread function_fc3c835fa2d3e9ec();
  var_d1d6ca936758bd1e = game_utility_mp::gettimelimit();
  var_27d60be5cc3c34c9 = var_d1d6ca936758bd1e / 2 - var_d1d6ca936758bd1e * game_utility_mp::gettimepassedpercentage() / 100;
  var_dd55d4cad4977358 = clamp(var_27d60be5cc3c34c9, 10, 99999);
  level utility::waittill_any_timeout(var_dd55d4cad4977358, "force_fire_rocket", "score_halftime");
  level notify(#"rocket_fired");
  function_eb5de336bd8eb64b(var_85fcf44f9e99698a, 1);
  level thread function_d1a6eb25b920c1ce();
  level utility::waittill_any_timeout(26, "force_lighting_end");
  level thread function_3c4fa5a6db94a76b(var_3e9ac18ae70e983d, var_85fcf44f9e99698a);

  while(true) {
    level waittill(#"force_fire_rocket");
    function_eb5de336bd8eb64b(var_85fcf44f9e99698a, 1);
    level thread function_3c4fa5a6db94a76b(var_3e9ac18ae70e983d, var_85fcf44f9e99698a);
  }
}

function private function_2a6c4ff2bdc19645(var_1479f07b528e4ff7, struct) {
  var_605fd2b44da7f4be = spawn("script_model", struct.origin);
  var_605fd2b44da7f4be.angles = struct.angles;
  var_605fd2b44da7f4be setModel(var_1479f07b528e4ff7);
  return var_605fd2b44da7f4be;
}

function private function_fc3c835fa2d3e9ec() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"rocket_fired");

  if(!level.teambased || !level.scorelimit || game_utility_mp::isroundbased()) {
    return;
  }

  var_9effc6c0d2232923 = randomfloatrange(0.4, 0.6);
  var_5a31900a1e9966c7 = level.scorelimit * var_9effc6c0d2232923;

  while(true) {
    foreach(team in level.teamnamelist) {
      teamscore = int(game["teamScores"][team]);

      if(teamscore >= var_5a31900a1e9966c7) {
        wait 10;
        level notify(#"score_halftime");
        return;
      }
    }

    wait 10;
  }
}

function private function_720b4cc2627271d2(var_5889311f44bf06e3, var_91a795e70c5b8886, var_5597fbd8c22a5009, var_887b0af17705f0f9, var_f8bba7f771166d4) {
  if(!var_5889311f44bf06e3) {
    level.var_6c5f766de6910113["rocket"] scriptmodelplayanim(var_91a795e70c5b8886, "rocket_notes");
  } else {
    level.var_a6f480aeac0c193e = game_utility::gettimepassed();
    spawnmayhem("fired_rocket", "sat_machinery_rocket_set_launch_fxsim", level.var_6c5f766de6910113["rocket"].origin, level.var_6c5f766de6910113["rocket"].angles);
    playmayhem("fired_rocket");
    function_a6b3bbd0c6c366dc("fired_rocket", level.var_a6f480aeac0c193e - game_utility::gettimepassed());
    thread function_94515d727f2bbb19(var_91a795e70c5b8886);
  }

  if(var_5597fbd8c22a5009) {
    level.var_6c5f766de6910113["lift"] scriptmodelplayanim(var_5597fbd8c22a5009, "rocket_lift_notes");
  }

  level.var_6c5f766de6910113["gantry_left"] scriptmodelplayanim(var_887b0af17705f0f9, "rocket_grabber_left_notes");
  level.var_6c5f766de6910113["gantry_right"] scriptmodelplayanim(var_f8bba7f771166d4, "rocket_grabber_right_notes");
}

function private function_94515d727f2bbb19(var_91a795e70c5b8886) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  level endon(#"force_fire_rocket");
  var_32a30dbdff44ceef = level.var_6c5f766de6910113["rocket"] getlinkedchildren();
  level.var_6c5f766de6910113["rocket"] hide();

  if(!isDefined(level.var_6c5f766de6910113["rocket_invis"])) {
    level.var_6c5f766de6910113["rocket_invis"] = function_2a6c4ff2bdc19645("sat_machinery_rocket_set_fxsim_coll_only", level.var_23790ec23d08e3d7.rocket_origin);
  }

  level.var_6c5f766de6910113["rocket_invis"] show();
  level.var_6c5f766de6910113["rocket_invis"] scriptmodelplayanim(var_91a795e70c5b8886, "rocket_notes");
  level.var_6c5f766de6910113["rocket_invis"] thread function_a3f0bd429eaecd5d();
  level thread function_80d03e7d289183fe(level.var_6c5f766de6910113["rocket_invis"]);
  wait 7;
  var_42c957abdc0010e2 = level.var_6c5f766de6910113["rocket_invis"] getlinkedchildren();
  var_1f2e99b089a7ecaf = arraycombine(var_32a30dbdff44ceef, var_42c957abdc0010e2);

  foreach(var_f65e282f5912b4e in var_1f2e99b089a7ecaf) {
    var_842c3f33040cc831 = function_5e9cd01d92881b38(var_f65e282f5912b4e);
    destroy_ent(var_f65e282f5912b4e, var_842c3f33040cc831);
  }

  wait 30;
  level.var_6c5f766de6910113["rocket_invis"] notify(#"stopped_moving");
  level.var_6c5f766de6910113["rocket_invis"] scriptmodelpauseanim(1);
  level.var_6c5f766de6910113["rocket_invis"] hide();
}

function private function_eb5de336bd8eb64b(var_85fcf44f9e99698a, var_6fb860f7c9723d4e) {
  foreach(var_eed63a3a98a66a39 in var_85fcf44f9e99698a) {
    var_eed63a3a98a66a39 setscriptablepartstate("base", var_6fb860f7c9723d4e ? "on" : "off");
  }
}

function private function_1451e412885c8892() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"force_fire_rocket", #"lift_complete");

  foreach(scriptable in level.var_6c5f766de6910113) {
    scriptable setscriptablepartstate("base", "lift_mp");
  }

  level.var_6c5f766de6910113["rocket"] thread function_a3f0bd429eaecd5d();
  level.var_6c5f766de6910113["lift"] thread function_a3f0bd429eaecd5d(70);
  level thread function_89179acaf6bd7558();
  level thread function_ede74bbc54ab63f2(1);
  function_720b4cc2627271d2(0, "sat_machinery_rocket_set_load_fxsim", "sat_machinery_lift_rocket_loader_load_fxsim", "sat_building_rocket_gantry_left_arm_grapple_load_fxsim", "sat_building_rocket_gantry_right_arm_grapple_load_fxsim");
  level.var_6c5f766de6910113["rocket"] waittillmatch(#"hash_ee2a9b703f64faa5", #"lift_anim_done");
  level thread function_3e8967c24e783372(level.var_6c5f766de6910113["rocket"].origin);
  level.var_6c5f766de6910113["rocket"] notify(#"stopped_moving");
  level notify(#"lift_complete");
}

function private function_3c4fa5a6db94a76b(var_3e9ac18ae70e983d, var_85fcf44f9e99698a) {
  self notify(#"hash_d25dfbe16372f1e7");
  self endon(#"hash_d25dfbe16372f1e7");
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"force_fire_rocket");

  if(level.fired_rocket) {
    level.var_6c5f766de6910113["<dev string:x179>"] setscriptablepartstate("<dev string:x185>", "<dev string:x18a>");
    level.var_6c5f766de6910113["<dev string:x192>"] setscriptablepartstate("<dev string:x185>", "<dev string:x18a>");
    waitframe();
  }

  level thread function_18358658c673070a(var_3e9ac18ae70e983d);
  level thread function_43c92f1cb4d4cb9a(var_3e9ac18ae70e983d.origin);
  level thread function_7afcb75e92f8635c();
  level thread function_4c633612ab2e06c4();
  level thread function_ede74bbc54ab63f2(0);
  level.var_6c5f766de6910113["gantry_left"] setscriptablepartstate("base", "launch_mp");
  level.var_6c5f766de6910113["gantry_right"] setscriptablepartstate("base", "launch_mp");
  function_720b4cc2627271d2(1, "sat_machinery_rocket_set_launch_fxsim", undefined, "sat_building_rocket_gantry_left_arm_grapple_release_fxsim", "sat_building_rocket_gantry_right_arm_grapple_release_fxsim");
  level thread function_879fd5b4e9023097();

  level.fired_rocket = 1;

  level utility::waittill_any_timeout(30);
  function_eb5de336bd8eb64b(var_85fcf44f9e99698a, 0);
}

function private function_879fd5b4e9023097() {
  self notify(#"hash_ad47958e120efaec");
  self endon(#"hash_ad47958e120efaec");
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  level utility::waittill_any_timeout(35, "force_fire_rocket");
  level.var_a6f480aeac0c193e = undefined;
  killmayhem("fired_rocket");
}

function private function_7afcb75e92f8635c() {
  wait 2;
  function_34c2cac936b61109(1);
  wait 9;
  function_34c2cac936b61109(0);
}

function private function_34c2cac936b61109(var_6fb860f7c9723d4e) {
  if(!isDefined(level.var_f0371dcb5fec4d33)) {
    return;
  }

  if(var_6fb860f7c9723d4e) {
    level.var_f0371dcb5fec4d33.origin = level.var_f0371dcb5fec4d33.original_origin;
    return;
  }

  level.var_f0371dcb5fec4d33.origin = level.var_f0371dcb5fec4d33.var_55256cb15b170af5;
}

function private function_4c633612ab2e06c4() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");

  if(!isDefined(level.var_e64d6fe00735b5cf)) {
    return;
  }

  wait 8;
  level.var_e64d6fe00735b5cf unlink();
  level.var_e64d6fe00735b5cf.origin -= (0, 0, 5000);
}

function private function_43c92f1cb4d4cb9a(var_6952ce9a498e6e35) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  level.var_6952ce9a498e6e35 = var_6952ce9a498e6e35 - (0, 0, 1000);
  level.var_5928478bb4fae4c6 = {
    #n_start_time: game_utility::gettimepassed(), #var_dc58879cfee40e71: 4, #var_2c5c9b56bc3bbf6c: [level.var_6f4c3ddec246f296 * 0.07, level.var_6f4c3ddec246f296 * 0.04, level.var_6f4c3ddec246f296 * 0.01]
  };
  earthquakeadvanced(level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[0], level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[1], level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[2], level.var_5928478bb4fae4c6.var_dc58879cfee40e71, level.var_6952ce9a498e6e35, 1400, 2000, 4000);
  playrumbleonposition("cosmodrome_warning_rumble", level.var_6952ce9a498e6e35);
  wait 2;
  level.var_5928478bb4fae4c6 = {
    #n_start_time: game_utility::gettimepassed(), #var_dc58879cfee40e71: 6.5, #var_2c5c9b56bc3bbf6c: [level.var_6f4c3ddec246f296 * 0.1, level.var_6f4c3ddec246f296 * 0.05, level.var_6f4c3ddec246f296 * 0.02]
  };
  earthquakeadvanced(level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[0], level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[1], level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[2], level.var_5928478bb4fae4c6.var_dc58879cfee40e71, level.var_6952ce9a498e6e35, 1400, 2000, 4000);
  playrumbleonposition("cosmodrome_liftoff_rumble", level.var_6952ce9a498e6e35);
  wait 3;
  level.var_5928478bb4fae4c6 = {
    #n_start_time: game_utility::gettimepassed(), #var_dc58879cfee40e71: 22, #var_2c5c9b56bc3bbf6c: [level.var_6f4c3ddec246f296 * 0.15, level.var_6f4c3ddec246f296 * 0.08, level.var_6f4c3ddec246f296 * 0.03]
  };
  earthquakeadvanced(level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[0], level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[1], level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c[2], level.var_5928478bb4fae4c6.var_dc58879cfee40e71, level.var_6952ce9a498e6e35, 1400, 2000, 4000);
  playrumbleonposition("cosmodrome_liftoff_rumble_extended", level.var_6952ce9a498e6e35);
  wait level.var_5928478bb4fae4c6.var_dc58879cfee40e71;
  level.var_5928478bb4fae4c6 = undefined;
}

function private function_3e8967c24e783372(var_6952ce9a498e6e35) {
  earthquakeadvanced(0.07, 0.05, 0.04, 0.9, var_6952ce9a498e6e35, 7000, 9000, 15000);
  playrumbleonposition("cosmodrome_raise_complete_rumble", var_6952ce9a498e6e35);
}

function private function_f05e511ed70ead15(params) {
  if(isDefined(level.var_5928478bb4fae4c6)) {
    var_2bd3c2cb1912fc = level.var_5928478bb4fae4c6.var_dc58879cfee40e71 - (game_utility::gettimepassed() - level.var_5928478bb4fae4c6.n_start_time) / 1000;
    var_b0b90fd3087ca018 = [];

    foreach(var_bea6eca350241084 in level.var_5928478bb4fae4c6.var_2c5c9b56bc3bbf6c) {
      var_b0b90fd3087ca018[var_b0b90fd3087ca018.size] = var_bea6eca350241084 * var_2bd3c2cb1912fc / level.var_5928478bb4fae4c6.var_dc58879cfee40e71;
    }

    self function_1424d4f7ff5404c5(var_b0b90fd3087ca018[0], var_b0b90fd3087ca018[1], var_b0b90fd3087ca018[2], var_2bd3c2cb1912fc, level.var_6952ce9a498e6e35, 1000, 2000, 5000);
  }
}

function private function_ede74bbc54ab63f2(var_1310387d790c38e) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  var_d36e831f0a95dcfb = utility::getStruct("gantry_r_sound_origin", "targetname").origin;
  var_b2d956caabc6282c = utility::getStruct("gantry_l_sound_origin", "targetname").origin;

  if(var_1310387d790c38e) {
    playsoundatpos(var_d36e831f0a95dcfb, "evt_arm_close_r");
    playsoundatpos(var_b2d956caabc6282c, "evt_arm_close_l");
    return;
  }

  playsoundatpos(var_d36e831f0a95dcfb, "evt_arm_open_r");
  playsoundatpos(var_b2d956caabc6282c, "evt_arm_open_l");
}

function private function_89179acaf6bd7558() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  var_852f23f78e83c457 = utility::getStruct("lift_sound_origin", "targetname").origin;
  playsoundatpos(var_852f23f78e83c457, "evt_main_lift_raise");
  wait 35;
  playsoundatpos(var_852f23f78e83c457, "evt_main_lift_lower");
}

function private function_80d03e7d289183fe(var_cb5e934b6846ac66) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  var_f54e1e46c01c6e6e = utility::getStruct("launch_sound_origin", "targetname");

  if(!isDefined(var_f54e1e46c01c6e6e)) {
    return;
  }

  var_852f23f78e83c457 = var_f54e1e46c01c6e6e.origin;
  var_33772b9667e1f2ab = spawn("script_model", var_852f23f78e83c457);
  var_33772b9667e1f2ab enablelinkTo();
  var_33772b9667e1f2ab linkTo(var_cb5e934b6846ac66, "tag_fx");
  wait 1;
  var_33772b9667e1f2ab playsoundonmovingent("evt_missile_ignition");
  wait 1;
  var_33772b9667e1f2ab playsoundonmovingent("evt_missile_launch_main");
}

function private function_6b7811bd1b96d512(var_5748a1f0b1137626, var_75c03ffb9ea339e2) {
  foreach(var_408b68fa515f6644 in [(142, 1498, 238), (-1336, 839, 239), (-1482, -102, 224), (-1216, -1495, 155), (562, -2387, 165), (-120, -1578, 177), (1581, -154, 135)]) {
    if(level.var_28e6231348b9a83c) {
      iprintlnbold("<dev string:x19f>" + var_5748a1f0b1137626 + "<dev string:x1a6>" + var_75c03ffb9ea339e2);
    }

    playsoundatpos(var_408b68fa515f6644, var_5748a1f0b1137626);
  }
}

function private function_64b89e1d1bf3ac67() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"hash_19a5f98eabbf1319");
  wait 14;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq02_rupa", "Engine chill down commencing");
  wait 20;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq05_rupa", "Support gantry retracting.");
  wait 16;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq06_rupa", "Support gantry retracted.");
  level waittill(#"lift_complete");
  wait 3;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq07_rupa", "Launch vehicle is now on internal power.");
  wait 16;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq08_rupa", "Engine chill down complete.");
  var_e350a67a31c67ce7 = randomintrange(20, 30);
  wait var_e350a67a31c67ce7;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq04_rupa", "Flight computers now have navigation authority");
}

function private function_d1a6eb25b920c1ce() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  level notify(#"hash_19a5f98eabbf1319");
  wait 5;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq03_rupa", "Ground staff to evacuate launch area.");
  wait 15;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq09_rupa", "10");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq10_rupa", "9");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq11_rupa", "8");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq12_rupa", "7");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq13_rupa", "6");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq14_rupa", "5");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq15_rupa", "4");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq16_rupa", "Ignition");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq17_rupa", "2");
  wait 1;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq18_rupa", "1");
  wait 4;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq19_rupa", "Ground Clamps retracted. We have liftoff.");
  wait 8;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq20_rupa", "Vehicle has cleared the tower.");
  wait 7;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq21_rupa", "Vehicle is pitching down range.");
  wait 5;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq22_rupa", "Executing roll maneuver.");
  wait 8;
  function_6b7811bd1b96d512("dx_mp_lnch_rcksq23_rupa", "Vehicle is passing through sound barrier.");
}

function private function_18358658c673070a(var_3e9ac18ae70e983d) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"force_fire_rocket");
  level thread function_65788d95d028ba35(var_3e9ac18ae70e983d);
}

function private function_65788d95d028ba35(var_3e9ac18ae70e983d) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"force_fire_rocket", #"hash_9ba880da6e315fa2");
  var_470ee58c8ac63d99 = {
    #var_8d91eadeb08242e9: 12, #var_959cc31f7b31d1d1: 1, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 1, #var_6fb860f7c9723d4e: 0
  };
  var_32c268196ad6161b = {
    #var_8d91eadeb08242e9: 7, #var_959cc31f7b31d1d1: 10, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
  };
  var_5d1243b769a757c6 = {
    #var_8d91eadeb08242e9: 6, #var_959cc31f7b31d1d1: 15, #var_fbbe51f449352aa1: 1, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
  };
  var_7ed152d8f436fd1c = {
    #var_8d91eadeb08242e9: 11, #var_959cc31f7b31d1d1: 9, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
  };
  var_f3c1816385837674 = {
    #var_8d91eadeb08242e9: 4.5, #var_959cc31f7b31d1d1: 9, #var_fbbe51f449352aa1: 0, #var_35a8d13f3ac27a06: 0, #var_6fb860f7c9723d4e: 0
  };
  level.var_47b7f498f5a66856 = [var_470ee58c8ac63d99, var_32c268196ad6161b, var_5d1243b769a757c6, var_7ed152d8f436fd1c, var_f3c1816385837674];

  foreach(var_76f3544d9f354a1a in level.var_47b7f498f5a66856) {
    thread function_2627c5eda1ee307a(var_76f3544d9f354a1a, var_3e9ac18ae70e983d);
  }

  thread function_c8f910922895505b(level.var_47b7f498f5a66856);
}

function private function_2627c5eda1ee307a(var_76f3544d9f354a1a, var_3e9ac18ae70e983d) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"force_fire_rocket", #"hash_9ba880da6e315fa2");
  wait var_76f3544d9f354a1a.var_959cc31f7b31d1d1;
  var_76f3544d9f354a1a.var_6fb860f7c9723d4e = 1;

  if(var_76f3544d9f354a1a.var_35a8d13f3ac27a06) {
    var_3e9ac18ae70e983d thread function_64d9a879fe56ccaf();
    var_3e9ac18ae70e983d utility::trigger_on();
  }

  wait var_76f3544d9f354a1a.var_8d91eadeb08242e9;
  var_76f3544d9f354a1a.var_6fb860f7c9723d4e = 0;

  if(var_76f3544d9f354a1a.var_35a8d13f3ac27a06) {
    level notify(#"hash_1dc252bbac29a714");
    var_3e9ac18ae70e983d utility::trigger_off();
  }

  if(var_76f3544d9f354a1a.var_fbbe51f449352aa1) {
    level notify(#"hash_9ba880da6e315fa2");
  }
}

function private function_c8f910922895505b(var_47b7f498f5a66856) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"force_fire_rocket", #"hash_9ba880da6e315fa2");

  while(true) {
    if(level.var_19d58327ab9ef21c.var_1d58efe97d178088) {
      iprintlnbold("<dev string:x1af>" + var_47b7f498f5a66856[0].var_6fb860f7c9723d4e + "<dev string:x1c0>" + var_47b7f498f5a66856[1].var_6fb860f7c9723d4e + "<dev string:x1c8>" + var_47b7f498f5a66856[2].var_6fb860f7c9723d4e + "<dev string:x1d4>" + var_47b7f498f5a66856[3].var_6fb860f7c9723d4e + "<dev string:x1de>" + var_47b7f498f5a66856[4].var_6fb860f7c9723d4e);
    }

    waitframe();
  }
}

function private function_64d9a879fe56ccaf() {
  self notify(#"hash_abc9636bdecfd3b5");
  self endon(#"hash_abc9636bdecfd3b5");
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"hash_9ba880da6e315fa2", #"hash_1dc252bbac29a714");
  thread function_596e54db3486796c();
  level.var_88211030571c1e28 = [];
  trigger::makeenterexittrigger(self, &function_1e9b8e140eb8caa6, &function_f5fd19cb53f05910);

  if(level.var_a097903136baf807) {
    thread function_a9acfa52c8b86f0b();
  }

  while(level.var_47b7f498f5a66856[0].var_6fb860f7c9723d4e) {
    foreach(var_5a4ed1a0caf168d9 in level.var_88211030571c1e28) {
      if(isPlayer(var_5a4ed1a0caf168d9) && isalive(var_5a4ed1a0caf168d9)) {
        var_6f23186a59ab3703 = distancesquared(self.origin, var_5a4ed1a0caf168d9.origin - (0, 0, 0));
        var_4afd0426f53be352 = mapfloat(20000, 250000, 100, 8, var_6f23186a59ab3703);

        if(var_5a4ed1a0caf168d9.isjuggernaut) {
          var_4afd0426f53be352 *= 40;
        }

        var_5a4ed1a0caf168d9 dodamage(var_4afd0426f53be352, var_5a4ed1a0caf168d9.origin, var_5a4ed1a0caf168d9, self, "MOD_FIRE", "sat_cosmodrome_rocket_mp");
        continue;
      }

      if(!isPlayer(var_5a4ed1a0caf168d9)) {
        var_6f23186a59ab3703 = distancesquared(self.origin, var_5a4ed1a0caf168d9.origin - (0, 0, 0));
        var_4afd0426f53be352 = mapfloat(20000, 250000, 100, 8, var_6f23186a59ab3703);
        var_5a4ed1a0caf168d9 dodamage(var_4afd0426f53be352, var_5a4ed1a0caf168d9.origin, var_5a4ed1a0caf168d9, self, "MOD_FIRE", "sat_cosmodrome_rocket_mp");
      }
    }

    wait 0.21;
  }
}

function private on_player_damaged(data) {
  if(data.smeansofdeath != "MOD_FIRE") {
    return;
  }

  if(isDefined(data.einflictor) && data.einflictor.targetname == "rocket_deatharea") {
    bundle = molotov::function_3e9310b1a77da960();
    data.victim thread damage_effects::enableburnfxfortime(0.5, undefined, bundle.var_a0477622ba8b51c8, bundle.var_d399d81ccb8fce5d);
  }
}

function private function_a9acfa52c8b86f0b() {
  self notify(#"hash_68c875d4112d5eb5");
  self endon(#"hash_68c875d4112d5eb5");
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"hash_1dc252bbac29a714");

  while(true) {
    drawtrigger(self, (1, 0, 0.5), 0, 3);
    waitframe();
  }
}

function private function_1e9b8e140eb8caa6(var_fd3a9f9e9a2a06c2, trigger) {
  if(!arraycontains(level.var_88211030571c1e28, var_fd3a9f9e9a2a06c2) && isalive(var_fd3a9f9e9a2a06c2)) {
    level.var_88211030571c1e28[level.var_88211030571c1e28.size] = var_fd3a9f9e9a2a06c2;
  }
}

function private function_f5fd19cb53f05910(var_cfc19047cc2d028c, trigger) {
  if(arraycontains(level.var_88211030571c1e28, var_cfc19047cc2d028c)) {
    level.var_88211030571c1e28 = arrayremove(level.var_88211030571c1e28, var_cfc19047cc2d028c);
  }
}

function private function_596e54db3486796c() {
  self notify(#"hash_5f245076e88ff57a");
  self endon(#"hash_5f245076e88ff57a");
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1", #"hash_9ba880da6e315fa2");
  level.var_c48adc141cf8a769 = [];
  self.var_bb2bc7f9eb94b00a = self.origin + (-75, 0, -300);

  while(true) {
    var_e3b5f9b5bbe75a4a = [[level.getactiveequipmentarray]]();
    var_dab072d2afa4788b = arraycombine(level.activekillstreaks, var_e3b5f9b5bbe75a4a, level.grenades, level.vehicle.all, level.cratedata.crates);
    var_dab072d2afa4788b = function_5713d46873b29625(var_dab072d2afa4788b);
    var_dab072d2afa4788b = arrayremoveduplicates(var_dab072d2afa4788b);

    foreach(ent in var_dab072d2afa4788b) {
      var_842c3f33040cc831 = function_5e9cd01d92881b38(ent);

      if(isDefined(var_842c3f33040cc831)) {
        function_8951543f6006ab82(ent, var_842c3f33040cc831);
      }
    }

    waitframe();
  }
}

function private function_5e9cd01d92881b38(ent) {
  if(isDefined(ent.equipmentref)) {
    return ent.equipmentref;
  }

  if(isDefined(ent.streakname)) {
    return ent.streakname;
  }

  if(isDefined(ent.streakref)) {
    return ent.streakref;
  }

  if(isDefined(ent.superref)) {
    return ent.superref;
  }

  if(isDefined(ent.vehiclename)) {
    return ent.vehiclename;
  }

  if(isDefined(ent.streakinfo.streakname)) {
    return ent.streakinfo.streakname;
  }
}

function private function_8951543f6006ab82(ent, var_842c3f33040cc831) {
  if(arraycontains(level.var_c48adc141cf8a769, ent)) {
    return;
  }

  var_dc0f9ea3463d4b69 = arraycontains(["skybreak", "vtol_warship", "ground_drone_unit"], var_842c3f33040cc831);
  var_146dce289af99ab8 = arraycontains(["dawg", "airdrop_crate"], var_842c3f33040cc831) || !var_dc0f9ea3463d4b69 && !level.var_47b7f498f5a66856[4].var_6fb860f7c9723d4e;
  var_9cc54dfa89450726 = distancesquared(self.var_bb2bc7f9eb94b00a, ent.origin);

  if(!level.var_47b7f498f5a66856[0].var_6fb860f7c9723d4e) {
    var_28295be977d7e3ca = 0;
  } else {
    var_28295be977d7e3ca = var_9cc54dfa89450726 < 120000;
  }

  var_dceb32a465a9b25 = !var_146dce289af99ab8 && (level.var_47b7f498f5a66856[3].var_6fb860f7c9723d4e || var_dc0f9ea3463d4b69) && distance2d(self.var_bb2bc7f9eb94b00a, ent.origin) < (var_dc0f9ea3463d4b69 ? 600 : 280) && ent.origin[2] > self.origin[2];

  if(var_28295be977d7e3ca || var_dceb32a465a9b25) {
    destroy_ent(ent, var_842c3f33040cc831);
  }
}

function private destroy_ent(ent, var_215b31ffda04019b) {
  if(!isDefined(var_215b31ffda04019b)) {
    return;
  }

  if(arraycontains(["equip_cluster_grenade_submunition", "equip_semtex", "equip_frag", "equip_emp", "equip_flash", "equip_concussion", "equip_gas_grenade", "equip_impact_grenade"], var_215b31ffda04019b)) {
    ent detonate();
    return;
  }

  if(arraycontains(["rcxd", "sniper_drone", "tank_drone", "ground_drone_unit", "dawg", "valkyrie_rocket"], var_215b31ffda04019b)) {
    ent dodamage(999999, self.origin);
    return;
  }

  if(isDefined(level.var_4f976f4af41f874a[var_215b31ffda04019b])) {
    if(!arraycontains(["skybreak", "vtol_warship", "ground_drone_unit"], var_215b31ffda04019b) && var_215b31ffda04019b != "dawg") {
      level.var_c48adc141cf8a769[level.var_c48adc141cf8a769.size] = ent;
    }

    ent thread[[level.var_4f976f4af41f874a[var_215b31ffda04019b]]]();
  }
}

function private function_f8811ef20776826() {
  level.var_4f976f4af41f874a = [];
  level.var_4f976f4af41f874a["equip_c4"] = &function_daa0d160fe0b404a;
  level.var_4f976f4af41f874a["equip_ied"] = &function_4b152e4e49c1e9ed;
  level.var_4f976f4af41f874a["equip_shockstick"] = &function_dcda743fff0571bb;
  level.var_4f976f4af41f874a["equip_thermobaric_grenade"] = &function_fb09304cb964c412;
  level.var_4f976f4af41f874a["equip_molotov"] = &function_c24ab978ee5d24f1;
  level.var_4f976f4af41f874a["equip_smoke"] = &function_dad8046a0d0bb95e;
  level.var_4f976f4af41f874a["equip_combataxe"] = &function_940b7cfda2a66aef;
  level.var_4f976f4af41f874a["equip_cluster_grenade"] = &function_c2c55411b0272894;
  level.var_4f976f4af41f874a["equip_bunkerbuster"] = &function_4f0195dd99a85af1;
  level.var_4f976f4af41f874a["equip_mini_sentry"] = &function_e33ff72be09f0b20;
  level.var_4f976f4af41f874a["equip_decoy"] = &function_5d123bff2917bdbf;
  level.var_4f976f4af41f874a["equip_sensor_grenade"] = &destroy_sensor_grenade;
  level.var_4f976f4af41f874a["equip_proximity_alarm"] = &proximity_alarm::proximity_alarm_destroy;
  level.var_4f976f4af41f874a["equip_dart_mark_zero"] = &function_92063190d4e75273;
  level.var_4f976f4af41f874a["veh_sat_dart_mark_zero_controlled"] = &function_92063190d4e75273;
  level.var_4f976f4af41f874a["equip_smart_seeker"] = &smart_seeker::function_16e1c3f278107106;
  level.var_4f976f4af41f874a["equip_drone_launcher"] = &function_ea0615f3b8d3ec16;
  level.var_4f976f4af41f874a["super_drone_launcher"] = &function_6ead10556500a837;
  level.var_4f976f4af41f874a["equip_combat_hologram"] = &function_37074b691b661ac1;
  level.var_4f976f4af41f874a["super_ammo_drop"] = &function_609bdc259a906fbc;
  level.var_4f976f4af41f874a["equip_tac_insert"] = &function_dfc8591f7c7023ed;
  level.var_4f976f4af41f874a["equip_trophy"] = &function_9ae3905c6a5c1b67;
  level.var_4f976f4af41f874a["equip_landmine"] = &function_36f1cdde50bcc897;
  level.var_4f976f4af41f874a["equip_gas_trap_plantable"] = &function_873982f7598a8ed8;
  level.var_4f976f4af41f874a["equip_jammer"] = &function_58bbe933056a46bd;
  level.var_4f976f4af41f874a["super_combat_link"] = &function_8f46f249232e14aa;
  level.var_4f976f4af41f874a["dawg"] = &function_b82280a13ea43f14;
  level.var_4f976f4af41f874a["missile_turret"] = &function_85103ed458952b83;
  level.var_4f976f4af41f874a["remote_turret"] = &function_7740e864b7858226;
  level.var_4f976f4af41f874a["airdrop_crate"] = &function_5bdbd24ac8f02fa8;
  level.var_4f976f4af41f874a["radiation_blast"] = &function_8334edb75cb4f7f1;
  level.var_4f976f4af41f874a["skybreak"] = &function_1151edf9542df5f5;
  level.var_4f976f4af41f874a["vtol_warship"] = &function_2fae7d53f980c154;
}

function private function_a3f0bd429eaecd5d(var_dc58879cfee40e71 = 0) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  self endon(#"stopped_moving");

  if(var_dc58879cfee40e71 > 0) {
    thread function_35124d90a932286a(var_dc58879cfee40e71);
  }

  while(true) {
    var_776fd84ad2a5216c = self getlinkedchildren();

    foreach(var_531b7892bf8b0887 in var_776fd84ad2a5216c) {
      if(isDefined(var_531b7892bf8b0887) && isDefined(var_531b7892bf8b0887.equipmentref) && var_531b7892bf8b0887.equipmentref == "equip_molotov") {
        var_531b7892bf8b0887 thread function_c24ab978ee5d24f1();
      }
    }

    waitframe();
  }
}

function private function_35124d90a932286a(var_dc58879cfee40e71) {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait var_dc58879cfee40e71;
  self notify(#"stopped_moving");
}

function function_daa0d160fe0b404a() {
  c4::c4_detonate();
}

function function_4b152e4e49c1e9ed() {
  ied::ied_explode(self);
}

function function_fb09304cb964c412() {
  self notify(#"instant_explode");
}

function function_dcda743fff0571bb() {
  shock_stick::shockstick_destroy(0);
}

function function_5d123bff2917bdbf() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  self endon(#"death");
  wait 0.2;

  if(self && !self.exploding) {
    decoy_grenade::_destroy();
  }
}

function function_c24ab978ee5d24f1() {
  molotov::function_884f345c3db7df55(1);
}

function function_13e4627eee678242(var_6188706888afc67) {
  thread molotov::molotov_pool_end(1);
}

function function_dad8046a0d0bb95e() {}

function destroy_sensor_grenade() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.2;

  if(self && !self.isdying) {
    sensor_grenade::destroy_sensor_grenade();
  }
}

function function_76848a9dc69f6a38() {
  self notify(#"touching_platform");
}

function function_c2c55411b0272894() {
  self stopsounds();
  self detonate();
}

function function_92063190d4e75273() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.2;

  if(self && !self.exploding) {
    if(self.vehiclename) {
      self dodamage(99999, self.origin, undefined, undefined, "MOD_CRUSH");
      return;
    }

    dart_mark_zero::function_e3e9b944bde1ba13();
  }
}

function function_940b7cfda2a66aef() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.1;

  if(self) {
    combataxe::function_9d8f65a089e1b61();
  }
}

function function_4f0195dd99a85af1() {
  bunkerbuster::_detonate(self);
}

function function_e33ff72be09f0b20() {
  if(!utility::ent_flag_exist("mini_sentry_deployed")) {
    wait 0.2;
  }

  if(self && !self.isdying) {
    mini_sentry::function_ec8447ff35a8ead4();
  }
}

function function_ea0615f3b8d3ec16() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.3;

  if(self && !self.is_destroyed) {
    drone_launcher::function_8ef85b782b966479(undefined, 0);
  }
}

function function_6ead10556500a837() {
  drone_launcher::function_29a35e16524e5519(undefined, 0, 0);
}

function function_873982f7598a8ed8() {
  gas_trap::gas_trap_delete(0.3);
}

function function_37074b691b661ac1() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.1;

  if(self && !self.var_918f5731d316cbc) {
    combat_hologram::function_a1760bfbab69a563(undefined, 0);
  }
}

function function_8f46f249232e14aa() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.3;

  if(self && !self.isdestroyed) {
    namespace_bd369e5c649bd92b::function_2591addd453cc91d();
  }
}

function function_58bbe933056a46bd() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.3;

  if(self && !self.isdestroyed) {
    jammer::jammer_destroy();
  }
}

function function_609bdc259a906fbc() {
  ammo_box::ammobox_delete(0.3, 1);
}

function function_dfc8591f7c7023ed() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.3;

  if(self && !self.isdestroyed) {
    tac_insert::tacinsert_destroy(1);
  }
}

function function_9ae3905c6a5c1b67() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");
  wait 0.3;

  if(self) {
    trophy_system::trophy_destroy(1);
  }
}

function function_36f1cdde50bcc897() {
  if(isDefined(self.var_95bfba95499bb5ee) && self.var_95bfba95499bb5ee) {
    thread utility::callsharedfunc(#"landmine", #"deletemine");
    return;
  }

  thread utility::callsharedfunc(#"landmine", #"hash_e6633009f3a8858a");
}

function function_b82280a13ea43f14() {
  self.var_c4e26a8fd03fdeea = 1;
  self.var_4e066f8aa40be1ae = 1;
  self dodamage(99999, self.origin, undefined, undefined, "MOD_CRUSH");
}

function function_85103ed458952b83() {
  self notify(#"kill_turret", 1, 1);
}

function function_7740e864b7858226() {
  self notify(#"kill_turret", 1, 1, 0, 1);
}

function function_8334edb75cb4f7f1() {
  self notify(#"kill_turret", 1, 1);
}

function function_5bdbd24ac8f02fa8() {
  level endon(#"game_ended", #"hash_b18331c1bbe1a5f1");

  if(self.cratetype == "dawg") {
    return;
  }

  if(self.cratetype == "killstreak") {
    self.boobytrapped = 1;
    self.var_53caaa320dbae415 = 1;
    self.var_88529b256d95a199 = 0;
    thread airdrop::capturecrate(undefined);
    self notify(#"carepackage_detonated");
    thread airdrop::deletecrateimmediate();
  }
}

function function_2fae7d53f980c154() {
  if(level.var_47b7f498f5a66856[1].var_6fb860f7c9723d4e) {
    self dodamage(999999, self.origin);
    self notify(#"collision");
  }
}

function function_1151edf9542df5f5() {
  if(level.var_47b7f498f5a66856[2].var_6fb860f7c9723d4e) {
    self dodamage(999999, self.origin, level.var_6c5f766de6910113["rocket"]);
  }
}