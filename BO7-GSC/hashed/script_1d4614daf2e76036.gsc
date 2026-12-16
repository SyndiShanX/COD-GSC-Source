/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1d4614daf2e76036.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_169d47bdecd29782;
#using script_194f8050b4a6d3a1;
#using script_1b56c93663a131b8;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_2ac9beb1e2a3768f;
#using script_33603468db56cdce;
#using script_3edd59d0d3fc3262;
#using script_48f5e14d6e16ff6;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_5fc1b76d5342bc8c;
#using script_636bd827a012af12;
#using script_72c560c01b74f3db;
#using script_7e49e414c2648d6f;
#using scripts\anim\dialogue;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\puzzles\connection_puzzle;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\coop;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\ob;
#using scripts\mp\objidpoolmanager;

#namespace Cancer;

function private autoexec __init__system__() {
  system::register(#"hash_7b842898f5abb88d", undefined, &init, undefined);
}

function init() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    thread function_f8b07947b934d579();
    return;
  }

  level thread setup();
}

function function_c871dbbe5173d823(params) {
  player = self;
  var_707e2473484a8efb = level.var_aff8b187fbf77518[player.sessionsquadid];

  if(!isDefined(var_707e2473484a8efb) || var_707e2473484a8efb.var_5ebd07c7dc9fa2ed) {
    var_707e2473484a8efb = {};
    var_707e2473484a8efb.team = player.team;
    var_707e2473484a8efb.sessionsquadid = player.sessionsquadid;
    level.var_aff8b187fbf77518[player.sessionsquadid] = var_707e2473484a8efb;
    level thread start(var_707e2473484a8efb);
  }

  function_a457f5105a75f1e3(var_707e2473484a8efb, player);
  function_910d23500d2edeac(var_707e2473484a8efb, player);
  player endon(#"disconnect");

  while(getbuildversion() != "SHIP") {
    player waittill(#"hash_1b6b9613636daa6a");
    var_707e2473484a8efb notify(#"reset");
    waitframe();
    logstring("[Cancer] Restarting for squad ", player.sessionsquadid, " since progress was reset for ", player.name);

    if(player == (squad_utility::getsquadleader(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid) ?? player)) {
      level thread start(var_707e2473484a8efb);
    }
  }
}

function function_79a4606fc3858ae5(params) {
  player = self;
  var_707e2473484a8efb = level.var_aff8b187fbf77518[player.sessionsquadid];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(player.team, player.sessionsquadid);
  player function_86f92269bbd15253(player.var_1348ae8d95a313d0);
  player function_de4f9a1a3cc1dc34(level.var_30e6c9f02fa6bf2c);
  player function_de4f9a1a3cc1dc34(var_707e2473484a8efb.var_1348ae8d95a313d0, var_707e2473484a8efb.var_b4c56c56efd83b78);

  if(!isDefined(var_64bb57aa2d6e8b35) || var_64bb57aa2d6e8b35.players.size == 0) {
    logstring("[Cancer] Resetting for squad ", player.sessionsquadid, " since all players left the match.");

    if(var_707e2473484a8efb) {
      var_707e2473484a8efb notify(#"reset");
      var_707e2473484a8efb.var_5ebd07c7dc9fa2ed = 1;
      function_d497a6a770678eec(var_707e2473484a8efb);

      if(var_707e2473484a8efb.step_index == 2) {
        function_8233f91da3a1a43e();
      }

      session_id = player.sessionsquadid;
      waitframe();

      if(var_707e2473484a8efb.var_5ebd07c7dc9fa2ed) {
        level.var_aff8b187fbf77518[session_id] = undefined;
      }
    }
  }
}

function start(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  level utility::flag_wait("flag_cancer_setup_complete");
  function_d497a6a770678eec(var_707e2473484a8efb);
  logstring("Cancer started for squad: " + var_707e2473484a8efb.sessionsquadid);
  childthread function_1206da2d7cde55d6(var_707e2473484a8efb);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  childthread intro(var_707e2473484a8efb);
  childthread function_473cacaeba76b595(var_707e2473484a8efb);
  childthread outro(var_707e2473484a8efb);
}

function intro(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_707e2473484a8efb namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"cancer_intro");
  var_707e2473484a8efb.is_active = 1;
  var_707e2473484a8efb.step_index = 0;
  var_707e2473484a8efb notify(#"hash_94cce38bfd23e76c");
  var_64bb57aa2d6e8b35 thread function_e10fb351d6e56516(var_707e2473484a8efb);
  level thread function_cddb50034003950e(var_707e2473484a8efb);

  foreach(var_8a52f1ad442f7d5c in level.var_cfc7b4f833215f35) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, var_64bb57aa2d6e8b35.players);
  }

  level thread function_5532d53cd7c7e1e();
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_cancer_flyover", {
    #countdown: 0, #var_8f8f55b6ea6d7aff: 1, #var_f30dcea9829795ca: 1, #timeout: 21, #players: var_64bb57aa2d6e8b35.players
  });
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_cancer_load", {
    #countdown: 0, #var_f30dcea9829795ca: 1, #timeout: 33, #players: var_64bb57aa2d6e8b35.players
  });
  var_707e2473484a8efb notify(#"hash_19cd1bea834ea737");
  level utility::flag_set("cancer_spawn_resort_guards");
  var_64bb57aa2d6e8b35.players[0] thread chyron::function_a6d314bf326b0e52("cancer_intro");
  var_707e2473484a8efb thread function_61662a38bc9a6ef8();
  var_707e2473484a8efb thread function_33cc9bc0687d7103();
  var_707e2473484a8efb thread function_6fe5aa19daafbc5c();
  level thread function_24937c38eca312d6(var_707e2473484a8efb);
  var_707e2473484a8efb thread function_fde859de4858f491(var_64bb57aa2d6e8b35.players, "hint_displacer_field", &"sat_ob/hint_displacer_field_gamepad", &"sat_ob/hint_displacer_field_kbm", 8);
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_saferoom_entered");
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"cancer_intro");
}

function private function_e2d81aff8efd0dd9(state, squad) {
  switch (state) {
    case #"hash_1c39674e5b0de0f3":
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_restricted_area_b_lp");
      break;
    case #"hash_9e02cd4a0f3ca981":
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_combat_b_lp", 2, 72, 2, 8, 32);
      break;
    case #"hash_3015d6b4c9f55525":
    case #"hash_7b6614415d1b2e48":
    default:
      break;
  }
}

function private function_e6a89b1246b14995(squad) {
  assert(snd::issquad(squad));

  while(true) {
    var_55c3e60c84ced0f4 = 0;

    foreach(player in squad.players) {
      if(player iswingsuitdeployed()) {
        var_55c3e60c84ced0f4 += 1;
      }
    }

    if(var_55c3e60c84ced0f4 == 0) {
      break;
    }

    waitframe();
  }
}

function function_e10fb351d6e56516(var_707e2473484a8efb) {
  level endon(#"game_ended");
  self notify(#"hash_89a7d04b767c4897");
  self endon(#"hash_89a7d04b767c4897");
  var_707e2473484a8efb endon(#"reset");
  squad = self;
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["cancer_intro", "cancer_confront", "cancer_outro"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));

  switch (var_950c5eed6692bff6.var_95187d00e551cc6) {
    case #"hash_aebb739b7e169f48":
    default:
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"cancer_intro");
      level utility::flag_wait("ob_infil_completed");
      var_707e2473484a8efb waittill(#"hash_19cd1bea834ea737");
      namespace_6d6019dc2e6fcbab::function_54ea0af205a8525f(squad, &function_e2d81aff8efd0dd9, 0, 3.33333);
      var_707e2473484a8efb waittill(#"notify_cancer_resort_approached");
      var_707e2473484a8efb waittill(#"notify_cancer_lobby_entered");
      var_707e2473484a8efb waittill(#"notify_cancer_elevator_shaft_entered");
      var_707e2473484a8efb waittill(#"notify_cancer_penthouse_entered");
      namespace_6d6019dc2e6fcbab::function_9decba9f8c0cb18(squad);
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      break;
    case #"hash_f5dd9ea6baf15895":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"cancer_confront");
      var_707e2473484a8efb waittill(#"hash_8dfc963adcf4bf");
      namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_aries_fresh_hell_lp");
      wait 16;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      var_707e2473484a8efb waittill(#"hash_426247e792ae6db7");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_contract_accept_c", 3, 120, 0, 12, 8);
      var_707e2473484a8efb waittill(#"hash_30bb638bb30f6cb0");
      wait 4.8;
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_combat_e_lp", 3, 155, 14, 28, 56);
      var_707e2473484a8efb waittill(#"hash_c9d94531e9824938");
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      var_707e2473484a8efb waittill(#"hash_77a5c5df855b8aab");
      break;
    case #"hash_27e185242c731efd":
      namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"cancer_outro");
      namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_gemini_incoming_lp", 4, 116, 4, 16, 48);
      function_e6a89b1246b14995(squad);
      var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_sanctum_reached");
      wait 3;
      namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
      var_707e2473484a8efb waittill(#"hash_59db8a35650dc4");
      break;
  }
}

function function_473cacaeba76b595(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_707e2473484a8efb namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"cancer_confront");
  var_707e2473484a8efb.is_active = 1;
  var_707e2473484a8efb.step_index = 1;
  var_707e2473484a8efb notify(#"hash_94cce38bfd23e76c");
  function_b10ce1ca3b3c42ab();
  var_64bb57aa2d6e8b35 thread function_e10fb351d6e56516(var_707e2473484a8efb);

  while(!level.var_41afaeeb40e38a58) {
    waitframe();
  }

  var_707e2473484a8efb utility::waittill_notify_or_timeout("notify_cancer_enable_computer_interact", 30);
  level.var_41afaeeb40e38a58 setscriptablepartstate("nexus_activity_joiner_phone", "visible");

  foreach(player in var_64bb57aa2d6e8b35.players) {
    level.var_41afaeeb40e38a58 enablescriptableplayeruse(player);
  }
}

function outro(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_707e2473484a8efb namespace_299913de46d0a77::function_800aae15896dfec6(var_64bb57aa2d6e8b35.players, #"cancer_outro");
  thread function_ba5de45a742651a4(1);
  thread function_32493132174c387d(1);
  thread function_629a1fcdca83a336(1);
  thread function_fe8a217a216aa549(1);
  thread function_ef17e3aaa2a3c254(1);
  thread function_d4fcc1eecd0a48f4(1);
  thread function_b15a1a19f750abd5(1);
  thread function_5f33f32b562a4dbe(1);
  thread function_cfd6c319693e822e(1);
  level thread function_5532d53cd7c7e1e();
  level thread function_b10ce1ca3b3c42ab();
  var_4018dd9b053f390f = utility::getStructArray("cancer_skyscraper_respawn_point", "targetname");
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(var_4018dd9b053f390f, 0.66);
  var_707e2473484a8efb.is_active = 1;
  var_707e2473484a8efb.step_index = 2;
  var_707e2473484a8efb notify(#"hash_94cce38bfd23e76c");
  var_64bb57aa2d6e8b35 thread function_e10fb351d6e56516(var_707e2473484a8efb);
  var_2a967179b9d0ed94 = utility::getStructArray("cancer_post_confront_teleport", "targetname");

  if(!var_2a967179b9d0ed94) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_2a967179b9d0ed94 = utility::getStructArray("cancer_post_confront_teleport", "targetname");
  coop::function_4b925fa6e959c883(var_64bb57aa2d6e8b35, var_2a967179b9d0ed94);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    coop::function_c89f335dd8d1333b(var_64bb57aa2d6e8b35, player);
  }

  waitframe();

  foreach(player in var_64bb57aa2d6e8b35.players) {
    forward = anglesToForward(player.angles);
    player setvelocity(forward * 800);
    player skydive_beginfreefall();
    player skydive_setdeploymentstatus(1);
    player skydive_deployparachute();
  }

  level thread function_dd2132f1499c3a68(var_707e2473484a8efb);
  level thread function_a45de09128efe060(var_707e2473484a8efb);
  var_707e2473484a8efb thread function_e21b276e97639607();
  var_707e2473484a8efb thread function_c21e560d945e8a0c();
  var_707e2473484a8efb thread function_250269d940d7a6d3();
  level utility::flag_set("flag_cancer_skyscrapper_spawn_enemies");
  var_707e2473484a8efb waittill(#"hash_59db8a35650dc4");
  namespace_299913de46d0a77::mark_complete(var_64bb57aa2d6e8b35.players, #"cancer_outro");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(var_64bb57aa2d6e8b35.players, "sat_wc_mission8and9", [#"cancer_outro", #"gemini_complete"]);
  var_29c7001cc55ded5a = var_64bb57aa2d6e8b35.players[0];

  foreach(player in var_64bb57aa2d6e8b35.players) {
    if(player isfireteamleader()) {
      var_29c7001cc55ded5a = player;
      break;
    }
  }

  var_707e2473484a8efb notify(#"hash_dba872feb5950e79");
  function_8233f91da3a1a43e();
  playlistid = var_29c7001cc55ded5a function_ba1793aee415985f() ? getdvarint(@ "hash_a82a427d7c689951", 270) : getdvarint(@ "hash_e31f787a43f4e011", 272);
  level namespace_b3838f71602cbab1::function_a67658b80a231508(var_29c7001cc55ded5a, playlistid, "sat_gemini_intro_antechamber");
}

function setup() {
  if(getdvarint(@ "hash_f04a59c64f211d19", 0)) {
    return;
  }

  if(level.var_a67a07be9f1df1cc) {
    return;
  }

  level.var_aff8b187fbf77518 = [];
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_c871dbbe5173d823);
  level callback::add(#"player_disconnect", &function_79a4606fc3858ae5);
  level callback::add(#"hash_cef9136f9b434dc1", &function_79a4606fc3858ae5);
  utility::flag_wait("scriptables_ready");
  function_96f789141c171703();
  function_db15637eb5b72565();
  function_74cf581ac7358b88();
  function_e549e2e32b6e5f82();
  function_12624897b438692b();
  function_9c302c61f914a6af();
  function_c03d18a4fc312214();
  thread function_293349321a6b7a44();

  if(!level.var_2fef2a2f954a54f4) {
    level.var_2fef2a2f954a54f4 = spawnStruct();
    level.var_2fef2a2f954a54f4.var_cb9987f960013967 = [];
    level.var_2fef2a2f954a54f4.var_ac0cf1acba9f7ad0 = [];
  }

  level thread function_66934d7b9a050888();
  level thread function_c23d7221b4622948();
  thread function_339bb5247b45d056();
  level thread function_e6799e9a19df2365();
  level thread function_9e184a05a15fe947();
  level utility::flag_set("flag_cancer_setup_complete");
}

function function_96f789141c171703() {
  interact_struct = utility::getStruct("sat_ob_cancer_outro_interact", "targetname");

  if(interact_struct) {
    interact_offset = (0, 0, -16);
    var_b68446624e2066 = 72;
    var_2a967179b9d0ed94 = utility::getStructArray(interact_struct.target, "targetname");
    level.var_71feac8fdd772584 = interaction::register_interact(interact_struct.origin + interact_offset, var_b68446624e2066, &function_3ca4296385ebc7c6);
    level.var_71feac8fdd772584.var_2a967179b9d0ed94 = var_2a967179b9d0ed94;
    level.var_71feac8fdd772584 interaction::function_316e9b54139e4683(&function_3b0798f24b669ad7);
    level.var_71feac8fdd772584 sethintdisplayrange(200);
    level.var_71feac8fdd772584 sethintdisplayfov(360);
    level.var_71feac8fdd772584 setusefov(45);
    level.var_71feac8fdd772584 setuseholdduration(600);
    level.var_71feac8fdd772584 disableplayeruseforallplayers();
  }
}

function function_12624897b438692b() {
  structs = utility::getStructArray("cancer_penthouse_ascender", "targetname");

  foreach(struct in structs) {
    scriptables = getentitylessscriptablearray(undefined, undefined, struct.origin, 200);

    foreach(scriptable in scriptables) {
      if(scriptable.classname == "scriptable_t10_ascender_zipline_01" && scriptable getscriptableparthasstate("top", "off")) {
        scriptable setscriptablepartstate("top", "off");
      }
    }
  }

  scriptables = getentitylessscriptablearray("cancer_skyscraper_ascender", #script_noteworthy);

  foreach(scriptable in scriptables) {
    scriptable setscriptablepartstate("model", "hidden");
  }

  var_3c5462860949fae9 = getEntArray("cancer_skyscraper_ascender_collision", #targetname);

  foreach(ent in var_3c5462860949fae9) {
    ent delete();
  }
}

function function_9c302c61f914a6af() {
  structs = utility::getStructArray("CANCER_RESORT_LOBBY_DOOR", "targetname");

  foreach(struct in structs) {
    scriptables = getentitylessscriptablearray(undefined, undefined, struct.origin, 200);

    foreach(scriptable in scriptables) {
      if(scriptable scriptableisdoor()) {
        scriptable scriptabledoorfreeze();
      }
    }
  }
}

function function_c23d7221b4622948() {
  level.var_3c860ae2ecac1274 = spawn("script_origin", (0, 0, 0));
  level.var_3c860de2ecac190d = spawn("script_origin", (0, 0, 0));
  var_c987612067cca48c = utility::getStructArray("penthouse_horror_audio_location_01", "targetname");
  var_c987642067ccab25 = utility::getStructArray("penthouse_horror_audio_location_02", "targetname");

  if(var_c987612067cca48c.size > 0) {
    level thread function_bb3bc91ea7e32d3b(level.var_3c860ae2ecac1274, var_c987612067cca48c);
  }

  wait randomfloatrange(3, 5);

  if(var_c987642067ccab25.size > 0) {
    level thread function_bb3bc91ea7e32d3b(level.var_3c860de2ecac190d, var_c987642067ccab25);
  }
}

function function_db15637eb5b72565() {
  level.var_cfc7b4f833215f35 = [];
  var_da0cdf525631a913 = utility::getStruct("cancer_locate_ability_crate", "targetname");

  if(var_da0cdf525631a913) {
    level.cancer_locate_ability_crate = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_da0cdf525631a913.origin, "super_survival_life_drain", "super_war_machine", #"default", var_da0cdf525631a913.angles);
    namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(level.cancer_locate_ability_crate);
    level.var_cfc7b4f833215f35[level.var_cfc7b4f833215f35.size] = level.cancer_locate_ability_crate;
  }

  var_da0cdf525631a913 = utility::getStruct("cancer_outro_ability_crate", "targetname");

  if(var_da0cdf525631a913) {
    level.cancer_outro_ability_crate = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_da0cdf525631a913.origin, "super_grappling_hook_sm", "super_teleport", #"tactical", var_da0cdf525631a913.angles);
    namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(level.cancer_outro_ability_crate);
    level.var_cfc7b4f833215f35[level.var_cfc7b4f833215f35.size] = level.cancer_outro_ability_crate;
  }
}

function function_e549e2e32b6e5f82() {
  structs = utility::getStructArray("cancer_objective_location", "targetname");

  foreach(struct in structs) {
    radius = struct.radius ?? 1000;
    function_1c4c7ef874191be2("cancer_objective_location", struct.origin, radius, 1);
  }
}

function function_3ca4296385ebc7c6(player) {
  interact = self;
  var_707e2473484a8efb = level.var_aff8b187fbf77518[player.sessionsquadid];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    interact disableplayeruse(player);
  }

  if(isDefined(var_707e2473484a8efb)) {
    var_707e2473484a8efb notify(#"hash_59db8a35650dc4");
  }

  level notify(#"hash_59db8a35650dc4");
}

function function_3b0798f24b669ad7(interact, player) {
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

  if(var_950c5eed6692bff6.var_95187d00e551cc6 == "cancer_outro") {
    return {
      #var_26bbd300351fde34: 0, #string: &"sat_ob_activities/cancer_open", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_64d1ec601ac62333(var_310c26e7749060f2, radius = 1000, player) {
  requestid = ai_spawn_director::spawn_request("ai_encounter:enc_cancer_safehouse", var_310c26e7749060f2, radius, 1, 1, 1);
  ai_spawn_director::function_5a08798970350207(requestid, &function_9b05c38e528168df, player);
}

function function_9b05c38e528168df(requestid, userdata) {
  while(!ai_spawn_director::function_16096fa7d6fa6642(requestid, 0, 1)) {
    wait 1;
  }
}

function function_e6799e9a19df2365() {
  level thread ob_story_mission_utils::function_e6799e9a19df2365("s_cancer_resort_caches");
}

function function_74cf581ac7358b88() {
  thread ob_story_mission_utils::function_74568e1a469e1eba("s_cancer_penthouse_weapon", "flag_cancer_skyscrapper_spawn_enemies", 1);
  thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cancer_penthouse_equipment", "flag_cancer_skyscrapper_spawn_enemies", 1);
}

function function_1206da2d7cde55d6(var_707e2473484a8efb) {
  var_707e2473484a8efb waittill(#"hash_94cce38bfd23e76c");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    function_4b2b323f40370860(player);
  }
}

function function_4b2b323f40370860(player) {
  player ob_story_mission_utils::function_3b9c5aa009cba304("classtable_sat_ob_cancer", 0, 2);
  player armor::setarmorhealth(player.maxarmorhealth);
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

function function_66934d7b9a050888() {
  if(!level.var_3e88d7f87549a4be) {
    level.var_3e88d7f87549a4be = getentitylessscriptablearray("sat_ob_cancer_lab_bookshelf", #targetname)[0];

    if(level.var_3e88d7f87549a4be) {
      level.var_2ea72b2277dea2b5 = getEnt("sat_ob_cancer_lab_bookshelf_clip", #targetname);
      level.var_3e88d7f87549a4be setscriptablepartstate("interact", "usable");
      level.var_3e88d7f87549a4be setscriptablepartstate("case", "closed");
      level.var_2ea72b2277dea2b5 connectpaths();
      level.var_2ea72b2277dea2b5 movex(-100, 1);
      wait 1;
      level.var_2ea72b2277dea2b5 disconnectPaths();
      interaction::function_2558ae94964fd952(level.var_3e88d7f87549a4be, &function_1b63d8e0734a7f8d);
      level.var_3e88d7f87549a4be.var_490060d47d9e122a = "cancer";
      function_f0944e129708e75d(level.var_3e88d7f87549a4be.var_490060d47d9e122a);
      level.var_3e88d7f87549a4be thread ob_story_mission_utils::function_e89ed2a08ce38bbf("cancer_lab_door", level.var_9cfbdfc2d57e1de8);
    }
  }
}

function function_1b63d8e0734a7f8d(player) {
  level.var_3e88d7f87549a4be setscriptablepartstate("interact", "unusable");
  player thread connection_puzzle::open(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a);
  finished = level utility::waittill_any_return("ConnectionPuzzleFailed", "ConnectionPuzzleCompleted", "ConnectionPuzzleClosed", "death_or_disconnect");

  if(finished == "ConnectionPuzzleCompleted" || connection_puzzle::function_f0d5c9bf7a35bc2a(level.var_9cfbdfc2d57e1de8, self.var_490060d47d9e122a)) {
    player connection_puzzle::close();
    level.var_2ea72b2277dea2b5 connectpaths();
    level.var_2ea72b2277dea2b5 movex(100, 1);
    self setscriptablepartstate("case", "open");
    level.var_3e88d7f87549a4be thread ob_story_mission_utils::function_b0619f8519b7f826();
    level utility::flag_set("flag_cancer_saferoom_bookcase_opening");
    wait 1;
    level utility::flag_set("flag_cancer_saferoom_bookcase_open");
    level.var_2ea72b2277dea2b5 disconnectPaths();
    return;
  }

  waitframe();
  self setscriptablepartstate("interact", "usable");
}

function function_f0944e129708e75d(var_490060d47d9e122a) {
  asset = hashcat(%"scriptedwidget:", "scripted_widget_connection_puzzle_3side_4player_sat_default");
  level thread connection_puzzle::function_63faa73f96ef8b00(asset, var_490060d47d9e122a, var_490060d47d9e122a);
  level.var_9cfbdfc2d57e1de8 = asset;
}

function function_65fce6a30f7c343a() {
  if(level.var_3e88d7f87549a4be getscriptablepartstate("case") == "open") {
    level.var_3e88d7f87549a4be setscriptablepartstate("interact", "usable");
    level.var_3e88d7f87549a4be setscriptablepartstate("case", "closed");
    level.var_2ea72b2277dea2b5 connectpaths();
    level.var_2ea72b2277dea2b5 movex(-100, 1);
    wait 1;
    level.var_2ea72b2277dea2b5 disconnectPaths();
    connection_puzzle::function_2ce208f3887b3e60(level.var_9cfbdfc2d57e1de8, level.var_3e88d7f87549a4be.var_490060d47d9e122a);
    level.var_3e88d7f87549a4be thread ob_story_mission_utils::function_e89ed2a08ce38bbf("cancer_lab_door", level.var_9cfbdfc2d57e1de8);
    utility::flag_clear("flag_cancer_saferoom_bookcase_open");
  }
}

function function_98fc72386d20d5a4(var_6b5e62d83b7f270 = 1, var_707e2473484a8efb) {
  var_5a349ab68e4b2fdf = 2;

  if(!isDefined(level.var_564973691d5f1f77)) {
    level.var_564973691d5f1f77 = 0;
  }

  if(var_6b5e62d83b7f270 == level.var_564973691d5f1f77) {
    return;
  }

  e_cancer_sky_ele_a_l = getEnt("e_cancer_sky_ele_a_l", #targetname);
  e_cancer_sky_ele_a_r = getEnt("e_cancer_sky_ele_a_r", #targetname);
  e_cancer_sky_ele_b_l = getEnt("e_cancer_sky_ele_b_l", #targetname);
  e_cancer_sky_ele_b_r = getEnt("e_cancer_sky_ele_b_r", #targetname);
  e_cancer_sky_ele_a_col = getEnt("e_cancer_sky_ele_a_col", #targetname);
  e_cancer_sky_ele_b_col = getEnt("e_cancer_sky_ele_b_col", #targetname);
  e_cancer_sky_ele_clip_a_l = getEnt("e_cancer_sky_ele_clip_a_l", #targetname);
  e_cancer_sky_ele_clip_a_r = getEnt("e_cancer_sky_ele_clip_a_r", #targetname);
  e_cancer_sky_ele_clip_b_l = getEnt("e_cancer_sky_ele_clip_b_l", #targetname);
  e_cancer_sky_ele_clip_b_r = getEnt("e_cancer_sky_ele_clip_b_r", #targetname);
  var_ff676ea5b5eb51e5 = getEntArray("e_cancer_sky_ele_mid_l", #targetname);
  var_ff6780a5b5eb797b = getEntArray("e_cancer_sky_ele_mid_r", #targetname);
  var_32ffcd4a2d28503b = getEntArray("e_cancer_sky_ele_mid_col", #targetname);
  var_7a2bcd9a227e2f1 = [e_cancer_sky_ele_a_l, e_cancer_sky_ele_b_l];
  var_7a2bcd9a227e2f1 = arraycombine(var_7a2bcd9a227e2f1, var_ff676ea5b5eb51e5);
  var_7a2c6d9a227f8ef = [e_cancer_sky_ele_a_r, e_cancer_sky_ele_b_r];
  var_7a2c6d9a227f8ef = arraycombine(var_7a2c6d9a227f8ef, var_ff6780a5b5eb797b);
  var_64dff157d2b0733c = [e_cancer_sky_ele_clip_a_l, e_cancer_sky_ele_clip_b_l];
  var_64dfe757d2b05d3e = [e_cancer_sky_ele_clip_a_r, e_cancer_sky_ele_clip_b_r];
  var_b8e7d91015b3f91a = anglestoright(e_cancer_sky_ele_a_l.angles);

  foreach(door in var_7a2c6d9a227f8ef) {
    door_right = anglestoright(door.angles);
    multiplier = var_6b5e62d83b7f270 ? 40 : -40;
    var_96f7c312a7ef0bf7 = door.origin + door_right * multiplier;
    door moveTo(var_96f7c312a7ef0bf7, var_5a349ab68e4b2fdf, 0.5, 0.5);

    if(var_6b5e62d83b7f270) {
      playsoundatpos(door.origin + (0, 0, 50), "evt_cancer_elevator_door_open");
    }
  }

  foreach(door in var_7a2bcd9a227e2f1) {
    door_right = anglestoright(door.angles);
    multiplier = var_6b5e62d83b7f270 ? -40 : 40;
    var_96f7c312a7ef0bf7 = door.origin + door_right * multiplier;
    door moveTo(var_96f7c312a7ef0bf7, var_5a349ab68e4b2fdf, 0.5, 0.5);
  }

  foreach(col in var_32ffcd4a2d28503b) {
    if(var_6b5e62d83b7f270) {
      col notsolid();
      continue;
    }

    col solid();
  }

  foreach(clip in var_64dfe757d2b05d3e) {
    multiplier = var_6b5e62d83b7f270 ? 40 : -40;
    clip thread function_ae683284ccb9a641(var_b8e7d91015b3f91a, multiplier, var_5a349ab68e4b2fdf);
  }

  foreach(clip in var_64dff157d2b0733c) {
    multiplier = var_6b5e62d83b7f270 ? -40 : 40;
    clip thread function_ae683284ccb9a641(var_b8e7d91015b3f91a, multiplier, var_5a349ab68e4b2fdf);
  }

  var_d9db838faf5d9d46 = var_6b5e62d83b7f270 ? 80 : -80;
  var_9003a6f5c705106d = -1 * var_d9db838faf5d9d46;
  var_c44f071ae7a67cfb = e_cancer_sky_ele_a_col.origin + var_b8e7d91015b3f91a * var_d9db838faf5d9d46;
  var_c44f081ae7a67f2e = e_cancer_sky_ele_b_col.origin + var_b8e7d91015b3f91a * var_9003a6f5c705106d;
  e_cancer_sky_ele_a_col moveTo(var_c44f071ae7a67cfb, 2, 0.5, 0.5);
  e_cancer_sky_ele_b_col moveTo(var_c44f081ae7a67f2e, 2, 0.5, 0.5);
  level.var_564973691d5f1f77 = var_6b5e62d83b7f270;

  if(var_6b5e62d83b7f270 && var_707e2473484a8efb) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
    overlord::playconversation("cancer_skyscraper_terrace_outro_conversation", var_64bb57aa2d6e8b35.players);
  }
}

function function_ae683284ccb9a641(var_b8e7d91015b3f91a, multiplier, var_64344c2915be3ecc) {
  self connectpaths();
  var_96f7c312a7ef0bf7 = self.origin + var_b8e7d91015b3f91a * multiplier;
  self moveTo(var_96f7c312a7ef0bf7, var_64344c2915be3ecc, 0.5, 0.5);
  wait var_64344c2915be3ecc;
  self disconnectPaths();
}

function function_dd2132f1499c3a68(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  var_ad14a62e207ad093 = utility::getStructArray("cancer_wingsuit_magic_bullet", "targetname");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  shots_fired = 0;

  while(shots_fired < 15) {
    var_2ea9843bc1bfdfeb = utility::array_random(var_64bb57aa2d6e8b35.players);
    target_right = anglestoright(var_2ea9843bc1bfdfeb.origin);
    target_up = anglestoup(var_2ea9843bc1bfdfeb.origin);
    target_location = var_2ea9843bc1bfdfeb.origin + target_right * randomfloatrange(-250, 250) + target_up * randomfloatrange(-1200, -900);
    var_5a2fd716252a672 = utility::array_random(var_ad14a62e207ad093);
    magicbullet("sat_ar_hawk_mp", var_5a2fd716252a672.origin, target_location);
    shots_fired++;
    wait randomfloatrange(0.3, 0.5);
  }
}

function function_a45de09128efe060(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  var_23790ec23d08e3d7 = utility::getStructArray("cancer_wingsuit_magic_rocket", "targetname");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  foreach(var_17cfda6049c55bbe in var_23790ec23d08e3d7) {
    var_2ea9843bc1bfdfeb = utility::array_random(var_64bb57aa2d6e8b35.players);
    target_right = anglestoright(var_2ea9843bc1bfdfeb.origin);
    target_up = anglestoup(var_2ea9843bc1bfdfeb.origin);
    target_location = var_2ea9843bc1bfdfeb.origin + target_right * randomfloatrange(-250, 250) + target_up * randomfloatrange(-2000, -1600);
    magicbullet("sat_la_fang_mp", var_17cfda6049c55bbe.origin, target_location);
    wait randomfloatrange(1, 1.5);
  }
}

function function_c03d18a4fc312214(should_delete) {
  var_c5c81b268e1c2b87 = getEnt("cancer_radio_tower_markup", #targetname);

  if(var_c5c81b268e1c2b87) {
    var_c5c81b268e1c2b87 hide();
    var_c5c81b268e1c2b87 connectpaths();

    if(should_delete) {
      var_c5c81b268e1c2b87 delete();
    }
  }
}

function function_f8b07947b934d579() {
  level endon(#"game_ended");
  e_cancer_sky_ele_a_l = getEnt("e_cancer_sky_ele_a_l", #targetname);
  e_cancer_sky_ele_a_r = getEnt("e_cancer_sky_ele_a_r", #targetname);
  e_cancer_sky_ele_b_l = getEnt("e_cancer_sky_ele_b_l", #targetname);
  e_cancer_sky_ele_b_r = getEnt("e_cancer_sky_ele_b_r", #targetname);
  e_cancer_sky_ele_a_col = getEnt("e_cancer_sky_ele_a_col", #targetname);
  e_cancer_sky_ele_b_col = getEnt("e_cancer_sky_ele_b_col", #targetname);
  e_cancer_sky_ele_clip_a_l = getEnt("e_cancer_sky_ele_clip_a_l", #targetname);
  e_cancer_sky_ele_clip_a_r = getEnt("e_cancer_sky_ele_clip_a_r", #targetname);
  e_cancer_sky_ele_clip_b_l = getEnt("e_cancer_sky_ele_clip_b_l", #targetname);
  e_cancer_sky_ele_clip_b_r = getEnt("e_cancer_sky_ele_clip_b_r", #targetname);
  var_ff676ea5b5eb51e5 = getEntArray("e_cancer_sky_ele_mid_l", #targetname);
  var_ff6780a5b5eb797b = getEntArray("e_cancer_sky_ele_mid_r", #targetname);
  var_32ffcd4a2d28503b = getEntArray("e_cancer_sky_ele_mid_col", #targetname);
  var_7a2db5fb749db60b = [e_cancer_sky_ele_a_l, e_cancer_sky_ele_a_r, e_cancer_sky_ele_b_l, e_cancer_sky_ele_b_r, e_cancer_sky_ele_a_col, e_cancer_sky_ele_b_col, e_cancer_sky_ele_clip_a_l, e_cancer_sky_ele_clip_a_r, e_cancer_sky_ele_clip_b_l, e_cancer_sky_ele_clip_b_r];
  var_7a2db5fb749db60b = arraycombine(var_7a2db5fb749db60b, var_ff676ea5b5eb51e5, var_ff6780a5b5eb797b, var_32ffcd4a2d28503b);

  foreach(ent in var_7a2db5fb749db60b) {
    if(ent) {
      ent delete();
    }
  }

  e_cancer_sky_stairwell_01 = getEnt("e_cancer_sky_stairwell_01", #targetname);
  e_cancer_sky_stairwell_col = getEnt("e_cancer_sky_stairwell_col", #targetname);
  var_e4989dd6785a4a3f = [e_cancer_sky_stairwell_01, e_cancer_sky_stairwell_col];

  foreach(blocker in var_e4989dd6785a4a3f) {
    if(blocker) {
      blocker delete();
    }
  }

  function_c03d18a4fc312214(1);
  ents = getEntArray("cancer_collision", #targetname);

  foreach(ent in ents) {
    ent delete();
  }

  ents = getEntArray("cancer_collision", #script_noteworthy);

  foreach(ent in ents) {
    ent delete();
  }

  volumes = getEntArray("cancer_goal_volume", #targetname);

  foreach(volume in volumes) {
    volume delete();
  }

  utility::flag_wait("scriptables_ready");
  scriptables = getentitylessscriptablearray("cancer_scriptables", #script_noteworthy);

  foreach(scriptable in scriptables) {
    scriptable setscriptablepartstate("model", "hidden");
  }

  var_3f50c01279b083a0 = getEntArray("cancer_scriptables", #script_noteworthy);

  foreach(var_70cfeb7b42260d93 in var_3f50c01279b083a0) {
    var_70cfeb7b42260d93 delete();
  }
}

function function_6b9d01c283ebe5e7() {}

function private function_61662a38bc9a6ef8() {
  var_707e2473484a8efb = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_6a8f96c924ddeccb = getnoentvolumearray("trig_cancer_resort_locked_entrance", #targetname);
  var_e141dfcc71e84060 = getnoentvolumearray("trig_cancer_garage_enter", #targetname);
  var_9b1a9ec060d2b6d8 = getnoentvolumearray("trig_cancer_garage_escalators", #targetname);
  var_7143e049e8fe7277 = getnoentvolumearray("trig_cancer_lobby_enter", #targetname);
  var_671031fe95d5a16d = getnoentvolumearray("trig_cancer_elevator_shaft_approach", #targetname);
  var_84000bf670b9aa94 = getnoentvolumearray("trig_cancer_penthouse_enter", #targetname);
  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_resort_approach", "notify_cancer_resort_approached");

  foreach(trigger in var_6a8f96c924ddeccb) {
    level thread function_4b3fada1990a8b35(var_707e2473484a8efb, trigger, "notify_cancer_resort_locked_entrance");
  }

  foreach(trigger in var_e141dfcc71e84060) {
    level thread function_4b3fada1990a8b35(var_707e2473484a8efb, trigger, "notify_cancer_garage_entered");
  }

  foreach(trigger in var_9b1a9ec060d2b6d8) {
    level thread function_4b3fada1990a8b35(var_707e2473484a8efb, trigger, "notify_cancer_garage_escalators_reached");
  }

  foreach(trigger in var_7143e049e8fe7277) {
    level thread function_4b3fada1990a8b35(var_707e2473484a8efb, trigger, "notify_cancer_lobby_entered");
  }

  foreach(trigger in var_671031fe95d5a16d) {
    level thread function_4b3fada1990a8b35(var_707e2473484a8efb, trigger, "notify_cancer_elevator_shaft_approached");

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player thread function_c27766d3e5ce65b5(var_707e2473484a8efb, trigger, "notify_cancer_elevator_shaft_approached");
    }
  }

  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_elevator_shaft_enter", "notify_cancer_elevator_shaft_entered");
  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_elevator_shaft_ascend", "notify_cancer_elevator_shaft_ascent");
  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_penthouse_doors", "notify_cancer_penthouse_doors");

  foreach(trigger in var_84000bf670b9aa94) {
    level thread function_4b3fada1990a8b35(var_707e2473484a8efb, trigger, "notify_cancer_penthouse_entered");

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player thread function_c27766d3e5ce65b5(var_707e2473484a8efb, trigger, "notify_cancer_penthouse_entered");
    }
  }

  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_penthouse_bookcase", "notify_cancer_penthouse_bookcase_approached");
  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_penthouse_saferoom_terminal", "notify_cancer_penthouse_saferoom_entered");

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player thread function_c27766d3e5ce65b5(var_707e2473484a8efb, "trig_cancer_elevator_shaft_ascend", "notify_cancer_elevator_shaft_ascent");
    player thread function_c27766d3e5ce65b5(var_707e2473484a8efb, "trig_cancer_penthouse_bookcase", "notify_cancer_penthouse_bookcase_approached");
    player thread function_c27766d3e5ce65b5(var_707e2473484a8efb, "trig_cancer_penthouse_saferoom_terminal", "notify_cancer_penthouse_saferoom_entered");
  }

  var_707e2473484a8efb thread function_dbb611101636eb40();
}

function private function_dbb611101636eb40() {
  var_707e2473484a8efb = self;
  var_38444b2973e3f9af = ["notify_cancer_resort_approached", "notify_cancer_garage_entered", "notify_cancer_lobby_entered", "notify_cancer_penthouse_entered", "notify_cancer_penthouse_saferoom_entered"];
  var_2c71c43e8063bfa3 = ["notify_cancer_resort_approached"];
  var_915bc5f2f1a3b975 = ["notify_cancer_resort_locked_entrance", "notify_cancer_garage_entered"];
  var_6c68298a03491a06 = ["notify_cancer_garage_escalators_reached", "notify_cancer_lobby_entered"];
  var_1da8043da522cfc3 = ["notify_cancer_elevator_shaft_entered", "notify_cancer_elevator_shaft_ascent", "notify_cancer_penthouse_doors", "notify_cancer_penthouse_entered"];
  var_f8ba75559e752bb4 = [var_2c71c43e8063bfa3, var_915bc5f2f1a3b975, var_6c68298a03491a06, var_1da8043da522cfc3];
  var_fc9d741ca1553e8 = -1;

  while(true) {
    var_7032b8ce17cfd0b7 = var_707e2473484a8efb utility::waittill_any_in_array_return(var_38444b2973e3f9af);
    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        foreach(var_3cb3eba5f7e246a0 in var_f8ba75559e752bb4[i]) {
          var_707e2473484a8efb notify("cancel_watcher" + var_3cb3eba5f7e246a0);

          if(i == 2) {
            var_707e2473484a8efb notify(#"hash_8faf577ca2d97574");
            level notify(#"hash_f69d932f551d724b");
          }
        }
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size - 1) {
        return;
      }
    }
  }
}

function private function_d6efc599c2911bed() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"hash_59db8a35650dc4");
  var_38444b2973e3f9af = ["notify_cancer_skyscraper_lobby_reached", "notify_cancer_skyscraper_lobby_elevators_entered", "notify_cancer_skyscraper_terrace_elevators_entered", "notify_cancer_skyscraper_sanctum_reached"];
  var_686717ddfbcecf67 = ["notify_cancer_skyscraper_lobby_reached"];
  var_9aaf6b8eff93a860 = ["notify_cancer_skyscraper_lobby_elevators_reached", "notify_cancer_skyscraper_lobby_elevators_entered", "notify_cancer_skyscraper_lobby_elevators_ascent"];
  var_b9e20a60e7503c69 = ["notify_cancer_skyscraper_terrace_elevators_entered", "notify_cancer_skyscraper_terrace_elevators_ascent"];
  var_41a5ffde528b15ec = ["notify_cancer_skyscraper_sanctum_reached"];
  var_f8ba75559e752bb4 = [var_686717ddfbcecf67, var_9aaf6b8eff93a860, var_b9e20a60e7503c69, var_41a5ffde528b15ec];
  var_fc9d741ca1553e8 = -1;

  while(true) {
    var_7032b8ce17cfd0b7 = var_707e2473484a8efb utility::waittill_any_in_array_return(var_38444b2973e3f9af);
    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        foreach(var_3cb3eba5f7e246a0 in var_f8ba75559e752bb4[i]) {
          var_707e2473484a8efb notify("cancel_watcher" + var_3cb3eba5f7e246a0);
        }
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size - 1) {
        return;
      }
    }
  }
}

function private function_e21b276e97639607() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"hash_59db8a35650dc4");
  var_707e2473484a8efb thread function_d6efc599c2911bed();
  level thread function_8f027ec67b543dff(var_707e2473484a8efb, "s_cancer_skyscraper_center", "notify_cancer_skyscraper_approached");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_lobby", "notify_cancer_skyscraper_lobby_reached");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_lobby_elevators", "notify_cancer_skyscraper_lobby_elevators_reached");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_lobby_elevators_entered", "notify_cancer_skyscraper_lobby_elevators_entered");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_lobby_elevators_ascent", "notify_cancer_skyscraper_lobby_elevators_ascent");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_terrace", "notify_cancer_skyscraper_terrace_reached", 0);
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_terrace_elevators_entered", "notify_cancer_skyscraper_terrace_elevators_entered");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_terrace_elevators_ascent", "notify_cancer_skyscraper_terrace_elevators_ascent");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_roof", "notify_cancer_skyscraper_roof_reached");
  level childthread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_skyscraper_sanctum", "notify_cancer_skyscraper_sanctum_reached");
}

function function_7dc9e3027f815539() {}

function private function_6fe5aa19daafbc5c() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"hash_12d5cf384c4e5158");
  var_707e2473484a8efb thread function_3832c53d1a4e6418();
  var_707e2473484a8efb childthread function_6a0200253bae669b();
  var_707e2473484a8efb childthread function_aa0591fec335d398();
  var_707e2473484a8efb childthread function_a7674856335697ea();
  var_707e2473484a8efb childthread function_814b5fb60aed952();
  var_707e2473484a8efb childthread function_f405e2478b4c7735();
  var_707e2473484a8efb childthread function_f8a18a3dd8aaf148();
  var_707e2473484a8efb childthread function_98d786ccd1542575();
  var_707e2473484a8efb childthread function_d09f1845e67a52ed();
  var_707e2473484a8efb childthread function_2920bea57f242052();
  var_707e2473484a8efb childthread function_b16895f409c0ded0();
  var_707e2473484a8efb childthread function_ec748334803d62c5();
  var_707e2473484a8efb childthread function_b6f238a4d827f2f();
  var_707e2473484a8efb childthread function_2534a89fa2c9f203();
}

function private function_3832c53d1a4e6418() {
  var_707e2473484a8efb = self;
  var_38444b2973e3f9af = ["notify_cancer_garage_entered", "notify_cancer_lobby_entered", "notify_cancer_elevator_shaft_entered", "notify_cancer_elevator_shaft_ascent", "notify_cancer_penthouse_doors", "notify_cancer_penthouse_entered", "notify_cancer_penthouse_bookcase_approached", "notify_cancer_penthouse_saferoom_entered"];
  var_fc9d741ca1553e8 = -1;

  while(true) {
    var_7032b8ce17cfd0b7 = var_707e2473484a8efb utility::waittill_any_in_array_return(var_38444b2973e3f9af);
    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        var_707e2473484a8efb notify("cancel_vo_watcher" + var_38444b2973e3f9af[i]);
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size - 1) {
        return;
      }
    }
  }
}

function private function_6a0200253bae669b() {
  var_707e2473484a8efb = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  wait 1;
  overlord::playconversation("cancer_intro_conversation", var_64bb57aa2d6e8b35.players);
  var_707e2473484a8efb notify(#"notify_cancer_intro_beach_vo_complete");
}

function private function_aa0591fec335d398(squad) {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"notify_cancer_resort_approached", "cancel_vo_watcher" + "notify_cancer_garage_entered");
  level endon(#"notify_cancer_guard_entered_combat");
  var_707e2473484a8efb waittill(#"notify_cancer_intro_beach_vo_complete");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_intro_banter_conversation", var_64bb57aa2d6e8b35.players, 0.5);
}

function private function_a7674856335697ea() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_garage_entered");
  level endon(#"notify_cancer_guard_entered_combat");
  var_707e2473484a8efb waittill(#"notify_cancer_resort_approached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_cfhp_guif_howmanymorecratesdow", "enc_cancer_initial_resort_guards", "3");
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1.5, "dx_wc_wcan_cfhp_guie_allofthembosswantsth", "enc_cancer_initial_resort_guards", "2");
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1.5, "dx_wc_wcan_cfhp_guif_cantwaittobedonewith", "enc_cancer_initial_resort_guards", "3");
}

function private function_814b5fb60aed952() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_garage_entered");
  var_707e2473484a8efb endon(#"notify_cancer_garage_entered");
  notify_msg = utility::waittill_any_ents_return(var_707e2473484a8efb, "notify_cancer_intro_beach_vo_complete", level, "notify_cancer_guard_entered_combat");
  var_707e2473484a8efb childthread function_6c1479a84a58d085();
  wait 0.5;
  function_e1ab9f0b70970c1b("enc_cancer_initial_resort_guards");

  if(notify_msg == "notify_cancer_intro_beach_vo_complete") {
    level waittill(#"notify_cancer_guard_entered_combat");
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
    overlord::function_e155a19c69aed191(var_64bb57aa2d6e8b35.players);
    wait 0.5;
  }

  while(overlord::function_dce0a14273dfa0a8(var_64bb57aa2d6e8b35.players)) {
    waitframe();
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_skyscraper_engage", var_64bb57aa2d6e8b35.players);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_cfhp_guia_itsmasonsteamtakeemo", "enc_cancer_initial_resort_guards", "1");
}

function private function_6c1479a84a58d085() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_garage_entered");
  var_707e2473484a8efb endon(#"hash_8faf577ca2d97574");
  level waittill(#"NOTIFY_CANCER_RESORT_RETREAT_00");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_cfhp_gui6_dontletthemin", "enc_cancer_initial_resort_guards", "6");
  overlord::playevent("cancer_resort_right_place", var_64bb57aa2d6e8b35.players);
}

function private function_f405e2478b4c7735() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_garage_entered");
  var_707e2473484a8efb endon(#"notify_cancer_garage_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_resort_locked_entrance");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_lobby_locked_conversation", var_64bb57aa2d6e8b35.players);
}

function private function_f8a18a3dd8aaf148() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_lobby_entered");
  level endon(#"NOTIFY_CANCER_RESORT_RETREAT_02");
  var_707e2473484a8efb waittill(#"notify_cancer_garage_entered");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_cfhp_guie_holdthembackkeepthem", "enc_cancer_initial_resort_guards", "2");
  wait 15;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_garage_push_forward", var_64bb57aa2d6e8b35.players);
}

function private function_98d786ccd1542575() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_lobby_entered");
  var_707e2473484a8efb endon(#"notify_cancer_lobby_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_garage_entered");
  level utility::flag_wait("NOTIFY_CANCER_RESORT_RETREAT_02");
  var_707e2473484a8efb childthread function_67ec180f8c7376b4();
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1.5, "dx_wc_wcan_cfhp_guig_pullbacknow", "enc_cancer_initial_resort_guards", "4");
  overlord::playconversation("cancer_garage_retreat_conversation", var_64bb57aa2d6e8b35.players, 2);
  level notify(#"notify_cancer_garage_retreat_vo_complete");
}

function private function_67ec180f8c7376b4() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_lobby_entered");
  var_707e2473484a8efb endon(#"notify_cancer_lobby_entered");
  notify_msg = level utility::waittill_any_return("NOTIFY_CANCER_RESORT_RETREAT_03", "notify_cancer_garage_bot_damaged", "notify_cancer_garage_retreat_vo_complete");

  if(notify_msg != "notify_cancer_garage_retreat_vo_complete") {
    level waittill(#"notify_cancer_garage_retreat_vo_complete");
  } else {
    level utility::waittill_any("NOTIFY_CANCER_RESORT_RETREAT_03", "notify_cancer_garage_bot_damaged");
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_garage_shit_more_robots", var_64bb57aa2d6e8b35.players);
}

function private function_d09f1845e67a52ed() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_elevator_shaft_entered");
  var_707e2473484a8efb endon(#"notify_cancer_elevator_shaft_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_lobby_entered");
  var_707e2473484a8efb thread function_6e844cff391eb946();
  var_707e2473484a8efb thread function_bf804054429aca0a();
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_lobby_enter_conversation", var_64bb57aa2d6e8b35.players);
  level utility::flag_set("flag_cancer_resort_elevator_reveal");
  overlord::playevent("cancer_lobby_use_elevator", var_64bb57aa2d6e8b35.players);
}

function private function_6e844cff391eb946() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_lobby_elevators_ascent");
  var_707e2473484a8efb endon(#"notify_cancer_skyscraper_lobby_elevators_ascent");
  var_707e2473484a8efb waittill(#"notify_cancer_elevator_shaft_approached");
  level utility::flag_set("flag_cancer_resort_elevator_reveal");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  while(overlord::function_dce0a14273dfa0a8(var_64bb57aa2d6e8b35.players)) {
    waitframe();
  }

  overlord::playconversation("cancer_lobby_elevator_malfunctioning_conversation", var_64bb57aa2d6e8b35.players, 1);
}

function private function_bf804054429aca0a() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_penthouse_entered");
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_entered");
  wait 300;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_nag_get_to_penthouse", var_64bb57aa2d6e8b35.players);
}

function private function_2920bea57f242052() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_penthouse_entered");
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_doors");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_shaft_get_doors_open", var_64bb57aa2d6e8b35.players);
}

function private function_b16895f409c0ded0() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_penthouse_bookcase_approached");
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_bookcase_approached");
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_entered");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_penthouse_check_your_corners", var_64bb57aa2d6e8b35.players);
  wait 10;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_penthouse_arrived_conversation", var_64bb57aa2d6e8b35.players);
  wait 15;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_penthouse_search_conversation", var_64bb57aa2d6e8b35.players);
  var_707e2473484a8efb childthread function_1eff5233e5a0d5f();
}

function private function_1eff5233e5a0d5f() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_penthouse_bookcase_approached");
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_bookcase_approached");
  wait 300;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_nag_search_penthouse", var_64bb57aa2d6e8b35.players);
}

function private function_ec748334803d62c5() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_saferoom_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_bookcase_approached");

  if(utility::flag("flag_cancer_saferoom_bookcase_open")) {
    return;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_penthouse_bookcase_conversation", var_64bb57aa2d6e8b35.players);
}

function private function_b6f238a4d827f2f() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_saferoom_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_bookcase_approached");

  if(utility::flag("flag_cancer_saferoom_bookcase_open")) {
    return;
  } else {
    utility::flag_wait("flag_cancer_saferoom_bookcase_open");
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_penthouse_saferoom_found_bingo", var_64bb57aa2d6e8b35.players);
}

function private function_2534a89fa2c9f203() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_saferoom_entered");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_penthouse_saferoom_terminal_found_falkner_lab", var_64bb57aa2d6e8b35.players, 1, undefined, 1);
  level utility::flag_set("flag_cancer_penthouse_saferoom_vo_done");
  overlord::playevent("cancer_penthouse_saferoom_worth_taking_look", var_64bb57aa2d6e8b35.players);
}

function function_1eb3e9b156ca2e4e() {}

function private function_250269d940d7a6d3() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"hash_59db8a35650dc4");
  var_707e2473484a8efb thread function_44305d7e3a8e81ab();
  var_707e2473484a8efb childthread function_6dfa94b62984e459();
  var_707e2473484a8efb childthread function_e64291c03959e14();
  var_707e2473484a8efb childthread function_93f93142dc3da2af();
  var_707e2473484a8efb childthread function_fc2a548e6254c7f3();
  var_707e2473484a8efb childthread function_c5d42f6cb4c7a553();
  var_707e2473484a8efb childthread function_1cdeb793268a8c1c();
  var_707e2473484a8efb childthread function_ec05e44dbe884d3e();
  var_707e2473484a8efb childthread function_9a7eb409c29e3225();
  var_707e2473484a8efb childthread function_95917b762bc0a4a8();
  var_707e2473484a8efb childthread function_899d65c84fddbbc8();
}

function private function_44305d7e3a8e81ab() {
  var_707e2473484a8efb = self;
  var_38444b2973e3f9af = ["notify_cancer_skyscraper_entrance_enemy_spawn", "notify_cancer_skyscraper_lobby_reached", "notify_cancer_skyscraper_lobby_elevators_reached", "notify_cancer_skyscraper_lobby_elevators_ascent", "notify_cancer_skyscraper_terrace_elevators_ascent", "notify_cancer_skyscraper_sanctum_reached"];
  var_fc9d741ca1553e8 = -1;

  while(true) {
    var_7032b8ce17cfd0b7 = var_707e2473484a8efb utility::waittill_any_in_array_return(var_38444b2973e3f9af);
    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        var_707e2473484a8efb notify("cancel_vo_watcher" + var_38444b2973e3f9af[i]);
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size - 1) {
        return;
      }
    }
  }
}

function private function_6dfa94b62984e459(squad) {
  var_707e2473484a8efb = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_skyscraper_approach_conversation", var_64bb57aa2d6e8b35.players);
  var_707e2473484a8efb childthread function_a0c3284b8225dff5("notify_cancer_skyscraper_lobby_reached");
}

function private function_e64291c03959e14() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_entrance_enemy_spawn");
  var_707e2473484a8efb endon(#"notify_cancer_skyscraper_entrance_enemy_spawn");
  var_2729c771954e820 = 0;
  var_304bd848daa878d1 = 0;

  while(!var_2729c771954e820 || !var_304bd848daa878d1) {
    var_dafdd6e681e04ce7 = utility::waittill_any_ents_return(level, "notify_cancer_guard_entered_combat", var_707e2473484a8efb, "notify_cancer_skyscraper_approached");

    if(var_dafdd6e681e04ce7 == "notify_cancer_skyscraper_approached") {
      var_304bd848daa878d1 = 1;
    } else {
      var_2729c771954e820 = 1;
    }

    wait 0.5;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 3, "dx_wc_wcan_csta_guia_itsthem", "enc_cancer_skyscrapper_parking_lot_guards", "1");
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_csta_guig_takeemdown", "enc_cancer_skyscrapper_parking_lot_guards", "4");
}

function private function_93f93142dc3da2af() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_roof_reached");
  var_707e2473484a8efb endon(#"notify_cancer_skyscraper_sanctum_reached");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_roof_reached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_skyscraper_roof_conversation", var_64bb57aa2d6e8b35.players);
}

function private function_fc2a548e6254c7f3() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_entrance_enemy_spawn");
  var_707e2473484a8efb endon(#"notify_cancer_skyscraper_lobby_reached");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_entrance_enemy_spawn");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_skyscraper_perimeter_reinforcements_conversation", var_64bb57aa2d6e8b35.players, 5);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_csta_guie_lockitdowndontletthe", "enc_cancer_skyscraper_parking_lot_entrance", "2");
}

function private function_c5d42f6cb4c7a553() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_lobby_reached");
  var_707e2473484a8efb endon(#"notify_cancer_skyscraper_lobby_elevators_reached");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_lobby_reached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_skyscraper_sanctum_top_floor", var_64bb57aa2d6e8b35.players, undefined, undefined, 1);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_csta_guie_cutemdownstopthemher", "enc_cancer_skyscraper_lobby", "2");
  overlord::playevent("cancer_skyscraper_more_guild_inbound", var_64bb57aa2d6e8b35.players);
  var_707e2473484a8efb utility::delay_notify(10, "notify_cancer_skyscraper_lobby_elevators_reached");
}

function private function_1cdeb793268a8c1c() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_lobby_elevators_reached");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_lobby_elevators_reached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(!utility::flag("flag_cancer_skyscraper_holdout_complete")) {
    overlord::playconversation("cancer_skyscraper_terrace_intro_conversation", var_64bb57aa2d6e8b35.players);
    var_707e2473484a8efb notify(#"notify_cancer_outro_holdout_hack_start");
    level utility::flag_wait("flag_cancer_skyscraper_holdout_complete");
    var_707e2473484a8efb childthread function_a0c3254b8225d95c("notify_cancer_skyscraper_sanctum_reached");
  }
}

function private function_ec05e44dbe884d3e() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_lobby_elevators_ascent");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_lobby_elevators_ascent");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 0.5, "dx_wc_wcan_csta_guia_withdrawandhold", "enc_cancer_skyscraper_mid_level_holdout", "1");
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 0.5, "dx_wc_wcan_csta_guia_moving", "enc_cancer_skyscraper_mid_level_holdout", "1");
}

function private function_9a7eb409c29e3225() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_terrace_reached");
  var_707e2473484a8efb endon(#"notify_cancer_skyscraper_sanctum_reached");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_terrace_reached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  function_e1ab9f0b70970c1b("enc_cancer_skyscraper_mid_level_holdout");
  waitframe();
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_csta_guia_theyrepushingonus", "enc_cancer_skyscraper_mid_level_holdout", "1");
  function_7cd194ee5a43a421(var_64bb57aa2d6e8b35.players, 1, "dx_wc_wcan_csta_guif_shitgetback", "enc_cancer_skyscraper_mid_level_holdout", "3");
  wait 1;

  if(!utility::flag("flag_cancer_outro_terrace_encounter_cleared")) {
    overlord::playevent("cancer_skyscraper_push_through", var_64bb57aa2d6e8b35.players);
  }

  level utility::flag_wait("flag_cancer_outro_terrace_encounter_cleared");
  overlord::playevent("cancer_skyscraper_theyre_down", var_64bb57aa2d6e8b35.players);
}

function private function_95917b762bc0a4a8() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + "notify_cancer_skyscraper_terrace_elevators_ascent");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_terrace_elevators_ascent");

  while(!level.var_2fef2a2f954a54f4.var_e33ad676cf08f4cf) {
    waitframe();
  }

  level.var_2fef2a2f954a54f4.var_e33ad676cf08f4cf dialogue::say_self("dx_wc_wcan_csta_guif_whatdoyoumeantheyrei");
  level.var_2fef2a2f954a54f4.var_e33ad676cf08f4cf dialogue::say_self_delayed(0.5, "dx_wc_wcan_csta_guif_idontcarewhatyouseal");
}

function private function_899d65c84fddbbc8() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_sanctum_reached");
  level utility::waittill_notify_or_timeout("notify_cancer_guard_entered_combat", 3);
  level.var_2fef2a2f954a54f4.var_e33ad676cf08f4cf dialogue::stop_dialogue();
  level.var_2fef2a2f954a54f4.var_e33ad676cf08f4cf dialogue::say_self_delayed(0.5, "dx_wc_wcan_csta_guig_theyrehere");
  level utility::flag_wait("flag_cancer_outro_boardroom_encounter_cleared");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playconversation("cancer_skyscraper_sanctum_conversation", var_64bb57aa2d6e8b35.players, 1.5);
}

function private function_a0c3284b8225dff5(var_ca774c418c611860) {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + var_ca774c418c611860);
  var_707e2473484a8efb endon(var_ca774c418c611860);
  wait 300;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_nag_find_sanctum", var_64bb57aa2d6e8b35.players);
}

function private function_a0c3254b8225d95c(var_ca774c418c611860) {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_vo_watcher" + var_ca774c418c611860);
  var_707e2473484a8efb endon(var_ca774c418c611860);
  wait 300;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  overlord::playevent("cancer_nag_get_to_sanctum", var_64bb57aa2d6e8b35.players);
}

function function_4a004f7afd34648e() {}

function function_7cd194ee5a43a421(squad, var_222727ae51abda5a, vo_alias, var_9190a125fb44a540, var_ecab00da5a323542) {
  wait var_222727ae51abda5a;
  count = 0;

  while(count < 5) {
    var_4f9d2d74b02b03a0 = function_7bce28700ba989da(squad, var_9190a125fb44a540);

    if(var_4f9d2d74b02b03a0 && isalive(var_4f9d2d74b02b03a0)) {
      var_4f9d2d74b02b03a0 endon(#"death");
      var_4f9d2d74b02b03a0.battlechatterallowed = 0;
      var_4f9d2d74b02b03a0 dialogue::say_self(vo_alias, 0);

      if(var_ecab00da5a323542) {
        var_4f9d2d74b02b03a0.battlechatter.npcid = var_ecab00da5a323542;
      }

      var_4f9d2d74b02b03a0.battlechatterallowed = 1;
      break;
    }

    count++;
    wait 0.1;
  }
}

function function_e1ab9f0b70970c1b(var_bd3dc139b2001bb2) {
  requestid = ai_spawn_director::function_80502e55e6a8229a(var_bd3dc139b2001bb2);
  requestdata = function_9b649316adcccbaa(requestid);

  if(isDefined(requestdata)) {
    foreach(ai in requestdata.ai) {
      if(ai dialogue::is_speaking()) {
        ai dialogue::stop_dialogue();
      }
    }
  }
}

function function_7931afb046853863() {}

function private function_29e51afa00ecdd1b() {
  var_707e2473484a8efb = self;
  var_38444b2973e3f9af = ["notify_cancer_garage_entered", "notify_cancer_lobby_entered", "notify_cancer_penthouse_entered", "notify_cancer_penthouse_bookcase_approached", "notify_cancer_penthouse_saferoom_entered"];
  var_fc9d741ca1553e8 = -1;
  var_2a97f9b07633966f = 0;

  while(true) {
    var_7032b8ce17cfd0b7 = var_707e2473484a8efb utility::waittill_any_in_array_return(var_38444b2973e3f9af);
    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        var_707e2473484a8efb notify("cancel_objective_watcher" + var_38444b2973e3f9af[i]);
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
      var_707e2473484a8efb thread function_20d85e440957d181(var_7032b8ce17cfd0b7, var_64bb57aa2d6e8b35.players);

      if(var_fc9d741ca1553e8 >= 1 && !var_2a97f9b07633966f) {
        var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
        var_707e2473484a8efb thread namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("cancer_intro_waypoint_lobby", {
          #squad: var_707e2473484a8efb.sessionsquadid, #team: var_707e2473484a8efb.team
        });
        var_2a97f9b07633966f = 1;
      }

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size - 1) {
        return;
      }
    }
  }
}

function private function_44541415e621a155() {
  player = self;
  var_38444b2973e3f9af = ["notify_cancer_penthouse_entered", "notify_cancer_penthouse_bookcase_approached", "notify_cancer_penthouse_saferoom_entered"];
  var_fc9d741ca1553e8 = -1;
  var_2a97f9b07633966f = 0;

  while(true) {
    var_7032b8ce17cfd0b7 = player utility::waittill_any_in_array_return(var_38444b2973e3f9af);
    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        player notify("cancel_objective_watcher" + var_38444b2973e3f9af[i]);
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;
      player thread function_beaef0d23f0f13d8(var_7032b8ce17cfd0b7);

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size) {
        return;
      }
    }
  }
}

function private function_33cc9bc0687d7103() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"hash_12d5cf384c4e5158");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_confront_start_marker", "targetname");

  if(var_1646669c40467190) {
    level.var_30e6c9f02fa6bf2c = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, undefined, "sat_ob_objectivemarker_storymissionmain");
  }

  namespace_b451b5202140ccde::function_bb923ce693c606f9(%"hash_540becff28dc440e", var_64bb57aa2d6e8b35.players, {
    #difficulty: 3, #state: 1
  });
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 1, #name: % "hash_540becff28dc440e"};
  var_707e2473484a8efb childthread ob_story_mission_utils::function_56960723e6738b6c(undefined, "cancer_intro_waypoint_lobby", "sat_ob_objectivemarker_location", "notify_cancer_lobby_entered", undefined, {
    #squad: var_707e2473484a8efb.sessionsquadid, #team: var_707e2473484a8efb.team
  }, 0, 0, 64, 1, 1, undefined, undefined, (0, 0, 16));

  foreach(player in var_64bb57aa2d6e8b35.players) {
    var_707e2473484a8efb childthread function_6bc8d20f1ef0dc55(player);
  }

  var_707e2473484a8efb childthread function_ee6da15ce5abd443();
  var_707e2473484a8efb childthread function_99ebe9abaaaf9760();
  var_707e2473484a8efb childthread function_9bb4556162f76a21();
  var_707e2473484a8efb childthread function_29e51afa00ecdd1b();
}

function private function_6bc8d20f1ef0dc55(player) {
  var_707e2473484a8efb = self;
  player thread function_25fd26e33e4608f9(var_707e2473484a8efb);
  player thread function_9907b8f61eb43fe(var_707e2473484a8efb);
  player thread function_44541415e621a155();
}

function private function_beaef0d23f0f13d8(var_ecdeb0673fd37d58) {
  player = self;

  switch (var_ecdeb0673fd37d58) {
    case #"hash_8ba4f6295fad9731":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_72bb3c7d9a0ec4ff", [player]);
      break;
    case #"hash_75a554be97929545":
      if(!utility::flag("flag_cancer_saferoom_bookcase_open")) {
        namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_6e22c3669e004af5", [player]);
        level utility::flag_wait("flag_cancer_saferoom_bookcase_open");
      }
    case #"hash_2ce2559ddfd78eb8":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_7e8e22c6486bac0c", [player]);
      break;
  }
}

function private function_ee6da15ce5abd443() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_lobby_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_lobby_entered");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_707e2473484a8efb thread namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d("cancer_intro_waypoint_lobby", var_64bb57aa2d6e8b35.players);
}

function private function_25fd26e33e4608f9(var_707e2473484a8efb) {
  player = self;
  player endon(#"disconnect");
  player endon("cancel_objective_watcher" + "notify_cancer_penthouse_entered");
  player endon(#"notify_cancer_penthouse_entered");
  level utility::flag_wait("flag_cancer_resort_elevator_reveal");
  var_1646669c40467190 = utility::getStruct("cancer_breadcrumb_elevator_shaft", "targetname");
  player.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, [player], 120);
  player thread function_74c09c5e5b741025(player.var_1348ae8d95a313d0);
  player childthread function_1a6408cf636c3174();
}

function private function_1a6408cf636c3174() {
  player = self;
  player waittill(#"notify_cancer_elevator_shaft_ascent");
  function_86f92269bbd15253(player.var_1348ae8d95a313d0);
  var_1646669c40467190 = utility::getStruct("cancer_intro_waypoint_penthouse", "targetname");
  player.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, [player], undefined, "sat_ob_objectivemarker_storymissionmain");
  function_74c09c5e5b741025(player.var_1348ae8d95a313d0);
}

function private function_99ebe9abaaaf9760() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_penthouse_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_entered");
  var_707e2473484a8efb.var_66ba198d514b0772 = 1;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_aa23cefad18cb0ef = utility::getStruct("sat_ob_cancer_penthouse_marker", "targetname");

  if(level.var_3e88d7f87549a4be) {
    circle_origin = level.var_3e88d7f87549a4be.origin;
  } else {
    circle_origin = var_aa23cefad18cb0ef.origin;
  }

  var_707e2473484a8efb.var_b4c56c56efd83b78 = ob_story_mission_utils::function_ab06e28322870f4(circle_origin, 2000, var_64bb57aa2d6e8b35.players);
  level thread function_df1fb95e56c9f336(var_707e2473484a8efb, var_707e2473484a8efb.var_b4c56c56efd83b78, circle_origin);
  add_objective(var_707e2473484a8efb, undefined, var_707e2473484a8efb.var_b4c56c56efd83b78);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    var_707e2473484a8efb.var_b4c56c56efd83b78 hidefromplayer(player);
  }

  var_707e2473484a8efb thread function_b83e6faf34c6d2c8();
  var_707e2473484a8efb notify(#"notify_cancer_penthouse_obj_setup_complete");
}

function private function_9907b8f61eb43fe(var_707e2473484a8efb) {
  player = self;
  player endon(#"disconnect");
  player endon("cancel_objective_watcher" + "notify_cancer_penthouse_entered");
  player waittill(#"notify_cancer_penthouse_entered");
  function_86f92269bbd15253(player.var_1348ae8d95a313d0);
  var_707e2473484a8efb utility::waittill_notify_or_timeout("notify_cancer_penthouse_obj_setup_complete", 1);

  if(var_707e2473484a8efb.var_b4c56c56efd83b78) {
    var_707e2473484a8efb.var_b4c56c56efd83b78 showtoplayer(player);
  }

  player thread function_83aa79d85a25f327(var_707e2473484a8efb);
}

function private function_9bb4556162f76a21() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_penthouse_bookcase_approached");
  var_707e2473484a8efb utility::waittill_any("notify_cancer_penthouse_bookcase_approached", "notify_cancer_penthouse_bookcase_pity_timeout");

  if(var_707e2473484a8efb.var_b4c56c56efd83b78) {
    clear_objective(var_707e2473484a8efb, undefined, var_707e2473484a8efb.var_b4c56c56efd83b78);
    var_707e2473484a8efb.var_b4c56c56efd83b78 = undefined;
  }
}

function private function_83aa79d85a25f327(var_707e2473484a8efb) {
  player = self;
  player endon(#"disconnect");

  if(var_707e2473484a8efb.var_b4c56c56efd83b78) {
    notify_msg = var_707e2473484a8efb utility::waittill_any_return("notify_cancer_penthouse_bookcase_approached", "notify_cancer_penthouse_bookcase_pity_timeout");
    var_19e3098851f4a2cb = 0;

    if(notify_msg == "notify_cancer_penthouse_bookcase_pity_timeout") {
      var_19e3098851f4a2cb = 1;
    }
  }

  if(!utility::flag("flag_cancer_saferoom_bookcase_open")) {
    player.var_1348ae8d95a313d0 = function_344620f30a10644d(level.var_3e88d7f87549a4be.origin, [player], 75, "sat_ob_objectivemarker_storymissionmain", var_19e3098851f4a2cb);
    function_74c09c5e5b741025(player.var_1348ae8d95a313d0);
    level utility::flag_wait("flag_cancer_saferoom_bookcase_open");
    function_86f92269bbd15253(player.var_1348ae8d95a313d0);
  }

  var_1646669c40467190 = utility::getStruct("cancer_breadcrumb_office", "targetname");
  player.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, [player], 40);
  function_74c09c5e5b741025(player.var_1348ae8d95a313d0);
  player waittill(#"notify_cancer_penthouse_saferoom_entered");
  function_86f92269bbd15253(player.var_1348ae8d95a313d0);
  level utility::flag_wait_or_timeout("flag_cancer_penthouse_saferoom_vo_done", 8);
  var_707e2473484a8efb notify(#"notify_cancer_enable_computer_interact");
  function_74c09c5e5b741025(level.var_30e6c9f02fa6bf2c);
}

function function_74c874a4877ddf46() {}

function private function_f19be56bda383508() {
  var_707e2473484a8efb = self;
  var_38444b2973e3f9af = ["notify_cancer_skyscraper_approached", "notify_cancer_skyscraper_lobby_reached", "notify_cancer_outro_holdout_hack_start", "notify_cancer_skyscraper_holdout_complete", "notify_cancer_skyscraper_lobby_elevators_entered", "notify_cancer_skyscraper_terrace_reached", "notify_cancer_skyscraper_terrace_elevators_entered", "notify_cancer_skyscraper_sanctum_reached"];
  var_fc9d741ca1553e8 = -1;

  while(true) {
    var_7032b8ce17cfd0b7 = var_707e2473484a8efb utility::waittill_any_in_array_return(var_38444b2973e3f9af);

    if(var_7032b8ce17cfd0b7 == "notify_cancer_skyscraper_terrace_reached" && !utility::flag("flag_cancer_skyscraper_holdout_complete")) {
      continue;
    }

    var_46928244caf3966f = function_f02c63b99c9614c9(var_38444b2973e3f9af, var_7032b8ce17cfd0b7);

    if(var_46928244caf3966f > var_fc9d741ca1553e8) {
      if(var_fc9d741ca1553e8 < 0) {
        var_fc9d741ca1553e8 = 0;
      }

      for(i = var_fc9d741ca1553e8; i < var_46928244caf3966f; i++) {
        var_707e2473484a8efb notify("cancel_objective_watcher" + var_38444b2973e3f9af[i]);
      }

      var_fc9d741ca1553e8 = var_46928244caf3966f;
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
      var_707e2473484a8efb thread function_20d85e440957d181(var_7032b8ce17cfd0b7, var_64bb57aa2d6e8b35.players);

      if(var_fc9d741ca1553e8 >= 4) {
        function_98fc72386d20d5a4(1, var_707e2473484a8efb);
        utility::flag_set("flag_cancer_skyscraper_holdout_complete");
      }

      if(var_fc9d741ca1553e8 >= var_38444b2973e3f9af.size - 1) {
        return;
      }
    }
  }
}

function private function_c21e560d945e8a0c() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon(#"hash_59db8a35650dc4");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_707e2473484a8efb thread function_f19be56bda383508();
  namespace_b451b5202140ccde::function_bb923ce693c606f9(%"hash_2b2db6084d32ee11", var_64bb57aa2d6e8b35.players, {
    #difficulty: 3, #state: 1
  });
  var_707e2473484a8efb.var_261e6593c1f614bf = {
    #difficulty: 3, #state: 1, #name: % "hash_2b2db6084d32ee11"};
  var_707e2473484a8efb childthread function_aa939723fecb26ed();
  var_707e2473484a8efb childthread function_f1d249812e5c8c8();
  var_707e2473484a8efb childthread function_5d27350c55439f27();
  var_707e2473484a8efb thread function_c1dbef6004296557();
  var_707e2473484a8efb childthread function_ac35be921ba7f926();
}

function private function_aa939723fecb26ed() {
  var_707e2473484a8efb = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    level.var_71feac8fdd772584 enableplayeruse(player);
  }

  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_skyscraper_skyscraper_marker", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, 250, "sat_ob_objectivemarker_storymissionmain");
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
}

function private function_f1d249812e5c8c8() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_skyscraper_approached");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_approached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_707e2473484a8efb.var_1348ae8d95a313d0) {
    clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  }

  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_skyscraper_lobby_marker", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, 75);
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
}

function private function_5d27350c55439f27() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_skyscraper_lobby_elevators_entered");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_lobby_reached");

  if(!utility::flag("flag_cancer_skyscraper_holdout_complete")) {
    var_707e2473484a8efb childthread function_1938dab65ed06a57();
    level utility::flag_wait("flag_cancer_skyscraper_holdout_complete");
  }

  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_lobby_elevators_entered");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_707e2473484a8efb.var_1348ae8d95a313d0) {
    clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  }

  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_skyscraper_terrace_marker", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, 75);
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
}

function private function_1938dab65ed06a57() {
  var_707e2473484a8efb = self;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_707e2473484a8efb.var_1348ae8d95a313d0) {
    clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  }

  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_skyscraper_holdout_marker", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, 75);
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  var_707e2473484a8efb waittill(#"notify_cancer_outro_holdout_hack_start");
  level utility::flag_wait_or_timeout("flag_cancer_skyscraper_holdout_titan_dead", 45);
  wait 3.5;
  level thread function_98fc72386d20d5a4(1, var_707e2473484a8efb);
  clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_skyscraper_lobby_elevators_marker", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, 75);
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  var_707e2473484a8efb notify(#"notify_cancer_skyscraper_holdout_complete");
  level utility::flag_set("flag_cancer_skyscraper_holdout_complete");
}

function private function_ac35be921ba7f926() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_skyscraper_terrace_reached");
  level utility::flag_wait("flag_cancer_skyscraper_holdout_complete");
  var_707e2473484a8efb waittill(#"notify_cancer_skyscraper_terrace_reached");
  level notify(#"hash_beea93fe5d82a483");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_707e2473484a8efb.var_1348ae8d95a313d0) {
    clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  }

  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_skyscraper_terrace_elevators_marker", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, 75);
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
}

function private function_c1dbef6004296557() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_skyscraper_sanctum_reached");
  var_707e2473484a8efb utility::waittill_any("notify_cancer_skyscraper_terrace_elevators_entered", "notify_cancer_skyscraper_sanctum_reached");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_707e2473484a8efb.var_1348ae8d95a313d0) {
    clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  }

  var_1646669c40467190 = utility::getStruct("sat_ob_cancer_outro_interact", "targetname");
  var_707e2473484a8efb.var_1348ae8d95a313d0 = function_344620f30a10644d(var_1646669c40467190.origin, var_64bb57aa2d6e8b35.players, undefined, "sat_ob_objectivemarker_storymissionmain");
  add_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
  var_707e2473484a8efb waittill(#"hash_59db8a35650dc4");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  clear_objective(var_707e2473484a8efb, var_707e2473484a8efb.var_1348ae8d95a313d0);
}

function function_ebe88782cc2865e4() {}

function private function_20d85e440957d181(var_ecdeb0673fd37d58, squad) {
  self notify(#"hash_432b72063826d815");
  self endon(#"hash_432b72063826d815");
  var_707e2473484a8efb = self;

  switch (var_ecdeb0673fd37d58) {
    case #"hash_2fd0a36685f1d83":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2eafa40ccd804409", squad);
      var_707e2473484a8efb.var_261e6593c1f614bf = {
        #difficulty: 3, #state: 2, #name: % "hash_2eafa40ccd804409"};
      break;
    case #"hash_e757b13eca675de2":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_2d15161cbee6ddfc", squad);
      var_707e2473484a8efb.var_261e6593c1f614bf = {
        #difficulty: 3, #state: 2, #name: % "hash_2d15161cbee6ddfc"};
      break;
    case #"hash_c734acb82ff902b1":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_7f658a35f67cfb36", squad);
      var_707e2473484a8efb.var_261e6593c1f614bf = {
        #difficulty: 3, #state: 2, #name: % "hash_7f658a35f67cfb36"};
      break;
    case #"hash_b5f5291a579f1c74":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_3f35a14d25fc643e", squad);
      var_707e2473484a8efb.var_261e6593c1f614bf = {
        #difficulty: 3, #state: 2, #name: % "hash_bb40b528b5b6f52"};
      break;
    case #"hash_d26a05735bb8343":
    case #"hash_30bdbe99f6763067":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_7f658a35f67cfb36", squad);
      var_707e2473484a8efb.var_261e6593c1f614bf = {
        #difficulty: 3, #state: 2, #name: % "hash_7f658a35f67cfb36"};
      break;
    case #"hash_7ee1bd798ef1e55a":
      namespace_b451b5202140ccde::function_16223345ffbb5859(%"hash_7a178675e8f1442b", squad);
      var_707e2473484a8efb.var_261e6593c1f614bf = {
        #difficulty: 3, #state: 2, #name: % "hash_7a178675e8f1442b"};
      break;
  }
}

function function_344620f30a10644d(origin, squad, var_e21a4e4ab2fa08c1, var_ceb5041bbd60f9ab = "sat_ob_objectivemarker_location", var_a5963fd6f5dfd4e1 = 0) {
  objectivemarkerid = level ob_story_mission_utils::function_b9cb179f9577f32a(origin, var_e21a4e4ab2fa08c1, squad, var_ceb5041bbd60f9ab, var_a5963fd6f5dfd4e1);
  objective_removeallfrommask(objectivemarkerid);
  return objectivemarkerid;
}

function add_objective(var_707e2473484a8efb, var_1348ae8d95a313d0, var_8acf37bb8e644fd0) {
  if(!isDefined(var_707e2473484a8efb.var_c74f7917cd01d5b1)) {
    var_707e2473484a8efb.var_c74f7917cd01d5b1 = [];
  }

  if(!isDefined(var_707e2473484a8efb.var_e2ea023d354f6c8c)) {
    var_707e2473484a8efb.var_e2ea023d354f6c8c = [];
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_1348ae8d95a313d0) {
    logstring("[Cancer] Adding an objective marker: " + var_1348ae8d95a313d0);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      objidpoolmanager::objective_playermask_addshowplayer(var_1348ae8d95a313d0, player);
    }

    function_2b8e3d3ae2a6414a(var_1348ae8d95a313d0, 0);
    var_707e2473484a8efb.var_c74f7917cd01d5b1[var_707e2473484a8efb.var_c74f7917cd01d5b1.size] = var_1348ae8d95a313d0;
  }

  if(var_8acf37bb8e644fd0) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_8acf37bb8e644fd0 showtoplayer(player);
    }

    logstring("[Cancer] Adding an objective circle");
    var_707e2473484a8efb.var_e2ea023d354f6c8c[var_707e2473484a8efb.var_e2ea023d354f6c8c.size] = var_8acf37bb8e644fd0;
  }
}

function function_74c09c5e5b741025(var_1348ae8d95a313d0, var_8acf37bb8e644fd0) {
  player = self;

  if(!isDefined(player.var_c74f7917cd01d5b1)) {
    player.var_c74f7917cd01d5b1 = [];
  }

  if(!isDefined(player.var_e2ea023d354f6c8c)) {
    player.var_e2ea023d354f6c8c = [];
  }

  if(var_1348ae8d95a313d0) {
    logstring("[Cancer] Adding an objective marker: " + var_1348ae8d95a313d0);
    objidpoolmanager::objective_playermask_addshowplayer(var_1348ae8d95a313d0, player);
    function_2b8e3d3ae2a6414a(var_1348ae8d95a313d0, 0);
    player.var_c74f7917cd01d5b1[player.var_c74f7917cd01d5b1.size] = var_1348ae8d95a313d0;
  }

  if(var_8acf37bb8e644fd0) {
    logstring("[Cancer] Adding an objective circle");
    var_8acf37bb8e644fd0 showtoplayer(player);
    player.var_e2ea023d354f6c8c[player.var_e2ea023d354f6c8c.size] = var_8acf37bb8e644fd0;
  }
}

function remove_objective(var_707e2473484a8efb, var_1348ae8d95a313d0, var_8acf37bb8e644fd0) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  if(var_1348ae8d95a313d0 && var_707e2473484a8efb.var_c74f7917cd01d5b1) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      objidpoolmanager::objective_playermask_hidefrom(var_1348ae8d95a313d0, player);
    }

    function_2b8e3d3ae2a6414a(var_1348ae8d95a313d0, 1);
    var_707e2473484a8efb.var_c74f7917cd01d5b1 = arrayremove(var_707e2473484a8efb.var_c74f7917cd01d5b1, var_1348ae8d95a313d0);
  }

  if(var_8acf37bb8e644fd0 && var_707e2473484a8efb.var_e2ea023d354f6c8c) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_8acf37bb8e644fd0 hidefromplayer(player);
    }

    var_707e2473484a8efb.var_e2ea023d354f6c8c = arrayremove(var_707e2473484a8efb.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0);
  }
}

function function_de4f9a1a3cc1dc34(var_1348ae8d95a313d0, var_8acf37bb8e644fd0) {
  player = self;

  if(var_1348ae8d95a313d0 && player.var_c74f7917cd01d5b1) {
    objidpoolmanager::objective_playermask_hidefrom(var_1348ae8d95a313d0, player);
    function_2b8e3d3ae2a6414a(var_1348ae8d95a313d0, 1);
    player.var_c74f7917cd01d5b1 = arrayremove(player.var_c74f7917cd01d5b1, var_1348ae8d95a313d0);
  }

  if(var_8acf37bb8e644fd0 && player.var_e2ea023d354f6c8c) {
    var_8acf37bb8e644fd0 hidefromplayer(player);
    player.var_e2ea023d354f6c8c = arrayremove(player.var_e2ea023d354f6c8c, var_8acf37bb8e644fd0);
  }
}

function clear_objective(var_707e2473484a8efb, var_1348ae8d95a313d0, var_8acf37bb8e644fd0) {
  remove_objective(var_707e2473484a8efb, var_1348ae8d95a313d0, var_8acf37bb8e644fd0);

  if(var_1348ae8d95a313d0) {
    objective_delete(var_1348ae8d95a313d0);
  }

  if(var_8acf37bb8e644fd0) {
    var_8acf37bb8e644fd0 delete();
  }
}

function function_86f92269bbd15253(var_1348ae8d95a313d0, var_8acf37bb8e644fd0) {
  player = self;
  function_de4f9a1a3cc1dc34(var_1348ae8d95a313d0, var_8acf37bb8e644fd0);

  if(var_1348ae8d95a313d0) {
    objective_delete(var_1348ae8d95a313d0);
  }

  if(var_8acf37bb8e644fd0) {
    var_8acf37bb8e644fd0 delete();
  }
}

function function_d497a6a770678eec(var_707e2473484a8efb) {
  foreach(var_1348ae8d95a313d0 in var_707e2473484a8efb.var_c74f7917cd01d5b1) {
    objective_delete(var_1348ae8d95a313d0);
  }

  foreach(var_8acf37bb8e644fd0 in var_707e2473484a8efb.var_e2ea023d354f6c8c) {
    var_8acf37bb8e644fd0 delete();
  }

  var_707e2473484a8efb.var_c74f7917cd01d5b1 = [];
  var_707e2473484a8efb.var_e2ea023d354f6c8c = [];
}

function function_a457f5105a75f1e3(var_707e2473484a8efb, player) {
  foreach(var_1348ae8d95a313d0 in var_707e2473484a8efb.var_c74f7917cd01d5b1) {
    objidpoolmanager::objective_playermask_addshowplayer(var_1348ae8d95a313d0, player);
  }

  foreach(var_8acf37bb8e644fd0 in var_707e2473484a8efb.var_e2ea023d354f6c8c) {
    var_8acf37bb8e644fd0 showtoplayer(player);
  }

  if(var_707e2473484a8efb.var_261e6593c1f614bf) {
    namespace_b451b5202140ccde::function_bb923ce693c606f9(var_707e2473484a8efb.var_261e6593c1f614bf.name, [player], {
      #difficulty: var_707e2473484a8efb.var_261e6593c1f614bf.difficulty, #state: var_707e2473484a8efb.var_261e6593c1f614bf.state
    });

    if(var_707e2473484a8efb.var_261e6593c1f614bf.name == % "hash_540becff28dc440e") {
      var_707e2473484a8efb thread function_6bc8d20f1ef0dc55(player);
    }
  }
}

function function_910d23500d2edeac(var_707e2473484a8efb, player) {
  if(var_707e2473484a8efb.is_active) {
    function_4b2b323f40370860(player);

    foreach(var_8a52f1ad442f7d5c in level.var_cfc7b4f833215f35) {
      namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [player]);
    }

    player function_95c8146c48e8b44f(var_707e2473484a8efb);
  } else {
    foreach(var_8a52f1ad442f7d5c in level.var_cfc7b4f833215f35) {
      namespace_1df2b87c9ee61204::function_a499824164a33b4f(var_8a52f1ad442f7d5c, [player]);
    }
  }

  if(level.var_30e6c9f02fa6bf2c) {
    objidpoolmanager::objective_playermask_hidefrom(level.var_30e6c9f02fa6bf2c, player);
  }

  while(!isDefined(level.var_41afaeeb40e38a58)) {
    waitframe();
  }

  level.var_41afaeeb40e38a58 disablescriptableplayeruse(player);
}

function private function_df1fb95e56c9f336(var_707e2473484a8efb, var_8acf37bb8e644fd0, target_origin, var_a489514894de55fa) {
  var_707e2473484a8efb endon(#"reset");

  if(var_a489514894de55fa) {
    var_707e2473484a8efb endon(var_a489514894de55fa);
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  radius = var_8acf37bb8e644fd0.origin[2];
  var_c27509d6a4c00fd = 0;

  while(var_8acf37bb8e644fd0) {
    search_radius = radius * radius / 3;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(target_origin, player.origin) <= search_radius) {
        radius /= 2;
        var_3c64682afac31b6b = target_origin + vectorNormalize(utility::function_9e0df7b136ab833c()) * radius / 2;
        var_8acf37bb8e644fd0.origin = (var_3c64682afac31b6b[0], var_3c64682afac31b6b[1], radius);
        var_c27509d6a4c00fd++;
      }
    }

    waitframe();
  }
}

function private function_b83e6faf34c6d2c8() {
  var_707e2473484a8efb = self;
  var_707e2473484a8efb endon("cancel_objective_watcher" + "notify_cancer_penthouse_bookcase_approached");
  var_707e2473484a8efb endon(#"notify_cancer_penthouse_bookcase_approached");
  wait 90;
  var_707e2473484a8efb notify(#"notify_cancer_penthouse_bookcase_pity_timeout");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player notify(#"notify_cancer_penthouse_bookcase_pity_timeout");
  }
}

function function_9a0936d2fa27ef7() {}

function function_4b3fada1990a8b35(var_707e2473484a8efb, trigger_name, var_ecdeb0673fd37d58, var_bb9a9864b211302a = 1) {
  var_707e2473484a8efb endon(#"reset");
  var_707e2473484a8efb endon(#"hash_dba872feb5950e79");
  var_707e2473484a8efb endon("cancel_watcher" + var_ecdeb0673fd37d58);

  if(var_bb9a9864b211302a) {
    var_707e2473484a8efb endon(var_ecdeb0673fd37d58);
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
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

      foreach(player in var_64bb57aa2d6e8b35.players) {
        if(player == ent) {
          var_8e8a0ccf37a88121 = var_bb9a9864b211302a;
          var_707e2473484a8efb notify(var_ecdeb0673fd37d58);
        }
      }
    }
  }
}

function function_c27766d3e5ce65b5(var_707e2473484a8efb, trigger_name, var_ecdeb0673fd37d58) {
  var_707e2473484a8efb endon(#"reset");
  var_707e2473484a8efb endon(#"hash_dba872feb5950e79");
  player = self;
  player endon(var_ecdeb0673fd37d58);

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

    if(player == ent) {
      var_8e8a0ccf37a88121 = 1;
      break;
    }
  }

  player notify(var_ecdeb0673fd37d58);
}

function function_29ce94ac71862940(trigger_name, level_notify, var_e66ec63126d3d3dd = 0) {
  level endon(level_notify);
  level endon(#"hash_f69d932f551d724b");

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
      var_8e8a0ccf37a88121 = 1;
      break;
    }
  }

  if(var_e66ec63126d3d3dd) {
    utility::flag_set(level_notify);
    return;
  }

  level notify(level_notify);
}

function function_8f027ec67b543dff(var_707e2473484a8efb, var_e1ae3a7d876c13ca, var_ecdeb0673fd37d58, min_dist) {
  var_707e2473484a8efb endon(#"reset", var_ecdeb0673fd37d58);
  struct = utility::getStruct(var_e1ae3a7d876c13ca, "targetname");

  if(!struct || !struct.radius) {
    return;
  }

  if(!isDefined(min_dist)) {
    min_dist = struct.radius;
  }

  min_dist_squared = squared(min_dist);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      var_3c033499e8ad713 = distance2dsquared(struct.origin, player.origin);

      if(var_3c033499e8ad713 < min_dist_squared) {
        var_8e8a0ccf37a88121 = 1;
        break;
      }
    }

    waitframe();
  }

  var_707e2473484a8efb notify(var_ecdeb0673fd37d58);
  level notify(var_ecdeb0673fd37d58);
}

function function_7bce28700ba989da(squad, var_bd3dc139b2001bb2) {
  var_d1dccb67d3159a35 = ai_spawn_director::function_5d069e637e2d0a05(var_bd3dc139b2001bb2);

  if(!squad || squad.size < 1 || !var_d1dccb67d3159a35 || var_d1dccb67d3159a35.size < 1) {
    return;
  }

  var_5f62d2f1c3725618 = ai_spawn_director::function_181ce8ebdc7945c1(var_bd3dc139b2001bb2);

  if(!var_5f62d2f1c3725618) {
    return;
  }

  var_412a392f3e71958c = function_628bac9faa9d1e86(squad, var_5f62d2f1c3725618.origin);
  [var_71a08cbc167f535d] = function_628bac9faa9d1e86(var_d1dccb67d3159a35, var_412a392f3e71958c[0].origin);
  return var_71a08cbc167f535d;
}

function function_fc9e9e2d9f68fa94(var_d2d271756f568edb) {
  level endon(#"notify_cancer_guard_entered_combat");
  agent = self;

  while(true) {
    agent waittill(#"enemy");

    if(isPlayer(agent.enemy)) {
      player = agent.enemy;
      var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(player);

      if(var_950c5eed6692bff6.var_95187d00e551cc6 == var_d2d271756f568edb) {
        agent dialogue::stop_dialogue();
        level notify(#"notify_cancer_guard_entered_combat");
      }
    }

    waitframe();
  }
}

function function_b7beb9b5c0ccf2bd() {}

function function_339bb5247b45d056(var_f80420a7c0307413 = 0) {
  level utility::flag_clear("notify_cancer_garage_bot_reveal");
  level utility::flag_clear("NOTIFY_CANCER_RESORT_RETREAT_02");
  level utility::flag_wait("cancer_spawn_resort_guards");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_initial_resort_guards", var_f80420a7c0307413, 0, &function_bc3a998c5347dc3b);
  function_b5760ea0fd42ff6d();
  function_e9bf7f3c3d2f00c0();
  childthread function_64f79685e5104466();

  if(var_f80420a7c0307413) {
    utility::flag_clear("NOTIFY_CANCER_RESORT_GUARD_FIRST_DEATH");
  }

  requestid = ai_spawn_director::function_80502e55e6a8229a("enc_cancer_initial_resort_guards");

  if(requestid) {
    childthread utility::function_5085f5ebc9b25c97("NOTIFY_CANCER_RESORT_GUARD_FIRST_DEATH", 0.2, &ai_spawn_director::function_580d43812763f207, requestid, 0);
  }
}

function function_b5760ea0fd42ff6d() {
  var_f9c7ff66596425c9 = getnoentvolumearray("trig_cancer_initial_resort_guard_retreat_00", #targetname);
  var_f9c7fe6659642396 = getnoentvolumearray("trig_cancer_initial_resort_guard_retreat_01", #targetname);
  var_f9c7fd6659642163 = getnoentvolumearray("trig_cancer_initial_resort_guard_retreat_02", #targetname);
  var_f9c7fc6659641f30 = getnoentvolumearray("trig_cancer_initial_resort_guard_retreat_03", #targetname);

  foreach(trigger in var_f9c7ff66596425c9) {
    level thread function_29ce94ac71862940(trigger, "NOTIFY_CANCER_RESORT_RETREAT_00");
  }

  foreach(trigger in var_f9c7fe6659642396) {
    level thread function_29ce94ac71862940(trigger, "NOTIFY_CANCER_RESORT_RETREAT_01");
  }

  foreach(trigger in var_f9c7fd6659642163) {
    level thread function_29ce94ac71862940(trigger, "NOTIFY_CANCER_RESORT_RETREAT_02", 1);
  }

  foreach(trigger in var_f9c7fc6659641f30) {
    level thread function_29ce94ac71862940(trigger, "NOTIFY_CANCER_RESORT_RETREAT_03");
  }
}

function function_e9bf7f3c3d2f00c0() {
  level thread function_c143e27cbdf8b2c4("NOTIFY_CANCER_RESORT_RETREAT_00", "NOTIFY_CANCER_RESORT_GUARD_FIRST_DEATH");
  level thread function_c143e27cbdf8b2c4("NOTIFY_CANCER_RESORT_RETREAT_01");
  level thread function_c143e27cbdf8b2c4("NOTIFY_CANCER_RESORT_RETREAT_02");
  level thread function_c143e27cbdf8b2c4("NOTIFY_CANCER_RESORT_RETREAT_03");
}

function function_c143e27cbdf8b2c4(var_72617f2d924e28ff, var_8ffd9f2a0dd87d7f) {
  level endon(#"hash_f69d932f551d724b");
  level waittill(var_72617f2d924e28ff);

  if(var_8ffd9f2a0dd87d7f) {
    utility::flag_wait("NOTIFY_CANCER_RESORT_GUARD_FIRST_DEATH");
  }

  var_37c9e0fb4384f4fd = utility::array_removedead_or_dying(ai_spawn_director::function_5d069e637e2d0a05("enc_cancer_initial_resort_guards"));

  foreach(guard in var_37c9e0fb4384f4fd) {
    if(guard.var_72617f2d924e28ff && guard.var_72617f2d924e28ff == var_72617f2d924e28ff) {
      wait randomfloatrange(0.1, 0.45);

      if(isalive(guard)) {
        guard thread function_5e5fec2fcf9a5368();
      }
    }

    if(var_72617f2d924e28ff == "NOTIFY_CANCER_RESORT_RETREAT_03") {
      guard utility::ent_flag_set("ENT_FLAG_CANCER_GUARD_RETREAT_ONLY");
    }
  }
}

function function_bc3a998c5347dc3b(requestid, userdata, agent, data) {
  agent.script_noteworthy = data.script_noteworthy;
  agent thread function_fc9e9e2d9f68fa94("cancer_intro");
  cancer_resort_garage_awareness_vol = getnoentvolumearray("cancer_resort_garage_awareness_vol", #targetname)[0];

  if(cancer_resort_garage_awareness_vol) {
    agent function_23741795e43fc95c(cancer_resort_garage_awareness_vol);
  }

  if(agent.script_noteworthy) {
    switch (agent.script_noteworthy) {
      case #"hash_13e5e7c8b1684d24":
        agent.var_61240b19d92f68d8 = 1;
      case #"hash_240821eda20bcd05":
        agent.var_72617f2d924e28ff = "NOTIFY_CANCER_RESORT_RETREAT_00";
        break;
      case #"hash_a9190c8ac0391ef":
        agent.var_61240b19d92f68d8 = 1;
      case #"hash_240820eda20bcb72":
        agent.var_72617f2d924e28ff = "NOTIFY_CANCER_RESORT_RETREAT_01";
        agent thread function_974b3d0acfab52e6(["NOTIFY_CANCER_RESORT_RETREAT_00", "NOTIFY_CANCER_RESORT_GUARD_FIRST_DEATH"], "NOTIFY_CANCER_RESORT_RETREAT_01");
        break;
      case #"hash_2d0fdc8a7dd3fc6":
        agent.var_61240b19d92f68d8 = 1;
      case #"hash_24081feda20bc9df":
        agent.var_72617f2d924e28ff = "NOTIFY_CANCER_RESORT_RETREAT_02";
        agent.var_acf026e860480aa1 = 1;
        agent.var_fec54ea248ceba8e = 1;
        break;
      case #"hash_fbd8a6c8a45389d1":
        agent.var_61240b19d92f68d8 = 1;
      case #"hash_24081eeda20bc84c":
        agent.var_72617f2d924e28ff = "NOTIFY_CANCER_RESORT_RETREAT_03";
        agent.var_acf026e860480aa1 = 1;
        agent.var_fec54ea248ceba8e = 1;
        agent thread function_974b3d0acfab52e6(["NOTIFY_CANCER_RESORT_RETREAT_00"], "NOTIFY_CANCER_RESORT_RETREAT_03");
        break;
      case #"hash_9bb1e2fd05365254":
        if(data.script_parameters) {
          data.script_parameters = agent.script_parameters;
        }

        agent thread function_104e48827b4f435e();
        agent thread function_4e130dd71d0794dc();
        break;
      default:
        break;
    }
  }
}

function function_5e5fec2fcf9a5368() {
  self endon(#"death");
  var_3009552061473f4b = 0.2;
  cancer_resort_guards_retreat_goal_lobby = getEnt("cancer_resort_guards_retreat_goal_lobby", #targetname);
  cancer_resort_guards_retreat_goal_garage = getEnt("cancer_resort_guards_retreat_goal_garage", #targetname);
  cancer_resort_guards_retreat_goal_garage_b = getEnt("cancer_resort_guards_retreat_goal_garage_b", #targetname);
  cancer_resort_guards_retreat_goal_lobby_door = getEnt("cancer_resort_guards_retreat_goal_lobby_door", #targetname);
  cancer_resort_guards_retreat_goal_lobby_door_b = getEnt("cancer_resort_guards_retreat_goal_lobby_door_b", #targetname);
  utility::demeanor_override("sprint");
  self.stealth_enabled = 0;

  if(!self.var_61240b19d92f68d8 && cancer_resort_guards_retreat_goal_garage) {
    self setgoalvolumeauto(cancer_resort_guards_retreat_goal_garage);
  } else if(cancer_resort_guards_retreat_goal_garage_b) {
    self setgoalvolumeauto(cancer_resort_guards_retreat_goal_garage_b);
  } else {
    iprintlnbold("<dev string:xc3>");
  }

  utility::waittill_notify_or_timeout_return("goal", 8);
  var_9797ee1f9f2db5c6 = randomfloat(1);

  if(var_9797ee1f9f2db5c6 > var_3009552061473f4b && self.var_72617f2d924e28ff != "NOTIFY_CANCER_RESORT_RETREAT_00") {
    self.ignoreall = 0;
    self.goalradius = 250;
    self.var_acf026e860480aa1 = 1;
    self.var_fec54ea248ceba8e = 1;
    utility::demeanor_override("combat");
    utility::ent_flag_wait("ENT_FLAG_CANCER_GUARD_RETREAT_ONLY");
  }

  foreach(var_707e2473484a8efb in level.var_aff8b187fbf77518) {
    var_707e2473484a8efb notify(#"hash_c0b0b3968cce9fb7");
  }

  self.ignoreall = 1;
  ai::set_forcegoal();
  self.allowstrafe = 0;
  thread function_9a1a4028a7d35d9e();
  utility::demeanor_override("sprint");
  utility::delaythread(1.5, &function_6c7ae3d48a89e677);

  if(cancer_resort_guards_retreat_goal_lobby) {
    self setgoalvolumeauto(cancer_resort_guards_retreat_goal_lobby);

    if(!self.var_61240b19d92f68d8 && cancer_resort_guards_retreat_goal_lobby_door) {
      self waittill(#"goal");
      self setgoalvolumeauto(cancer_resort_guards_retreat_goal_lobby_door);
    } else if(cancer_resort_guards_retreat_goal_lobby_door_b) {
      self waittill(#"goal");
      self setgoalvolumeauto(cancer_resort_guards_retreat_goal_lobby_door_b);
    }
  } else {
    iprintlnbold("<dev string:xc3>");
  }

  self waittill(#"goal");
  near_players = sortbydistancecullbyradius(level.players, self.origin, 1000);

  foreach(player in near_players) {
    if(self seerecently(player, 0.85)) {
      if(!self.var_61240b19d92f68d8 && cancer_resort_guards_retreat_goal_lobby_door) {
        level notify(#"NOTIFY_CANCER_RESORT_LOBBY_SMOKE_RETREAT");
      } else if(cancer_resort_guards_retreat_goal_lobby_door_b) {
        level notify(#"NOTIFY_CANCER_RESORT_LOBBY_SMOKE_RETREAT_B");
      }

      wait 1.25;
      break;
    }
  }

  ai::function_dd7b3233e5b07718(1);
}

function private function_6c7ae3d48a89e677() {
  self endon(#"death");

  while(true) {
    near_players = sortbydistancecullbyradius(level.players, self.origin, 2000);

    foreach(player in near_players) {
      if(!self seerecently(player, 2)) {
        ai::function_dd7b3233e5b07718(1);
        return;
      }
    }

    wait 0.5;
  }
}

function function_974b3d0acfab52e6(var_1c036940646042ce, var_65e77c927e62b090) {
  self endon(#"death");
  self endon(var_65e77c927e62b090);
  self.ignoreall = 1;
  self.goalradius = 64;
  self.fixednode = 1;
  level utility::waittill_any_in_array(var_1c036940646042ce);
  self.ignoreall = 0;
  self.fixednode = 0;

  if(self.script_parameters) {
    goal = utility::getStruct(self.script_parameters, "targetname");

    if(goal) {
      self function_fa32376aaa88a7a2(goal.origin, 3000);
      namespace_56c17948148b183f::go_to_node(goal);
      self setgoalpos(goal.origin, goal.radius);
      level notify(#"hash_2dbeb7f127d286c3");
    }
  }
}

function function_104e48827b4f435e() {
  self endon(#"death");
  self.ignoreall = 1;
  self.goalradius = 64;
  self.fixednode = 1;
  self.var_ee914ad666562200 = 1;
  level waittill(#"NOTIFY_CANCER_RESORT_RETREAT_02");
  level utility::waittill_notify_or_timeout("NOTIFY_CANCER_RESORT_RETREAT_03", 3.5);
  self.ignoreall = 0;

  if(self.script_parameters) {
    goal = utility::getStruct(self.script_parameters, "targetname");

    if(goal) {
      namespace_56c17948148b183f::go_to_node(goal);
      self setgoalpos(goal.origin, goal.radius);
      level utility::flag_set("notify_cancer_garage_bot_reveal");
      self waittill(#"goal");
      self.var_ee914ad666562200 = 0;
      self.fixednode = 0;
    }
  }
}

function function_4e130dd71d0794dc() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(isPlayer(attacker)) {
      level notify(#"notify_cancer_garage_bot_damaged");
    }

    waitframe();
  }
}

function function_64f79685e5104466() {
  self notify(#"hash_5a5e79159a49ab54");
  self endon(#"hash_5a5e79159a49ab54");
  cancer_resort_guards_retreat_goal_lobby = getEnt("cancer_resort_guards_retreat_goal_lobby", #targetname);
  cancer_resort_guards_retreat_goal_lobby_door = getEnt("cancer_resort_guards_retreat_goal_lobby_door", #targetname);
  cancer_resort_guards_retreat_goal_lobby_door_b = getEnt("cancer_resort_guards_retreat_goal_lobby_door_b", #targetname);
  level waittill(#"NOTIFY_CANCER_RESORT_RETREAT_03");
  smokegrenadeweapon = equipment_mp::getweaponfromequipmentref("equip_smoke");

  if(!smokegrenadeweapon) {
    return;
  }

  while(true) {
    msg = level utility::waittill_any_return("NOTIFY_CANCER_RESORT_LOBBY_SMOKE_RETREAT", "NOTIFY_CANCER_RESORT_LOBBY_SMOKE_RETREAT_B");

    if(msg == "NOTIFY_CANCER_RESORT_LOBBY_SMOKE_RETREAT_B") {
      ground_pos = getclosestpointonnavmesh(cancer_resort_guards_retreat_goal_lobby_door_b.origin);
    } else if(cancer_resort_guards_retreat_goal_lobby_door) {
      ground_pos = getclosestpointonnavmesh(cancer_resort_guards_retreat_goal_lobby_door.origin);
    } else {
      ground_pos = getclosestpointonnavmesh(cancer_resort_guards_retreat_goal_lobby.origin);
    }

    var_be193bb11259a280 = 8000;
    smokegrenadeent = magicgrenademanual(smokegrenadeweapon.basename, ground_pos, (0, 0, -10), 0);
    thread utility::delaythread(0.05, &utility::play_sound_in_space, "smoke_grenade_expl_trans", smokegrenadeent.origin);
    var_e6b2169840aaa3e = spawnStruct();
    var_e6b2169840aaa3e.origin = smokegrenadeent.origin;
    var_e6b2169840aaa3e.endtime = gettime() + var_be193bb11259a280;
    wait 6.5;
  }
}

function private function_9a1a4028a7d35d9e() {
  utility::ent_flag_set("ai_nerf");
  ai::function_38dbe69f03da5207(int(self.health * 0.5) + 1);

  if(isDefined(self.armorhealth)) {
    self.armorhealth = int(self.armorhealth * 0.5) + 1;
  }

  self.ignoresuppression = 1;
}

function function_5532d53cd7c7e1e() {
  level utility::flag_clear("flag_cancer_resort_elevator_reveal");
  level utility::flag_clear("flag_cancer_penthouse_saferoom_vo_done");
  level thread function_339bb5247b45d056(1);
  level thread function_65fce6a30f7c343a();
}

function function_b10ce1ca3b3c42ab() {
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a["CANCER_CONFRONT_PENTHOUSE_01"];

  if(var_380798684b2af534) {
    level namespace_f072bc6489450c19::function_d65108bd52726c7c(var_380798684b2af534);
  }
}

function function_485dd58fbbefe627() {}

function function_293349321a6b7a44() {
  var_8057125332e839b = utility::getStruct("cancer_resort_elevator_door_interact", "targetname");
  interact_offset = (-2, 0, -20);
  var_b68446624e2066 = 72;
  var_88fb3cfba7e847f4 = interaction::register_interact(var_8057125332e839b.origin + interact_offset, var_b68446624e2066, &function_93ed2c4b2e49e1e5, &"sat_ob_activities/cancer_open", undefined, undefined, undefined, "HINT_BUTTON");
  var_88fb3cfba7e847f4 setusableenabled(1);
  var_88fb3cfba7e847f4 sethintdisplayrange(200);
  var_88fb3cfba7e847f4 sethintdisplayfov(360);
  var_88fb3cfba7e847f4 setusefov(45);
  var_88fb3cfba7e847f4 setuseholdduration(600);
}

function private function_93ed2c4b2e49e1e5(player) {
  thread function_41ddb216f785c08f();
  self delete();
}

function function_41ddb216f785c08f() {
  var_600a656b1f7fccbc = (0, 24, 0);
  var_1bac8038488b46fd = 2;
  cancer_penthouse_elevator_doors_l = getEnt("cancer_penthouse_elevator_doors_l", #targetname);
  cancer_penthouse_elevator_doors_r = getEnt("cancer_penthouse_elevator_doors_r", #targetname);
  cancer_penthouse_elevator_doors_clip_l = getEnt("cancer_penthouse_elevator_doors_clip_l", #targetname);
  cancer_penthouse_elevator_doors_clip_r = getEnt("cancer_penthouse_elevator_doors_clip_r", #targetname);

  if(!cancer_penthouse_elevator_doors_l) {
    cancer_penthouse_elevator_doors_l = getscriptablearray("cancer_penthouse_elevator_doors_l", #targetname)[0];
  }

  if(!cancer_penthouse_elevator_doors_r) {
    cancer_penthouse_elevator_doors_r = getscriptablearray("cancer_penthouse_elevator_doors_r", #targetname)[0];
  }

  if(cancer_penthouse_elevator_doors_l) {
    cancer_penthouse_elevator_doors_l moveTo(cancer_penthouse_elevator_doors_l.origin + var_600a656b1f7fccbc, var_1bac8038488b46fd);
  }

  if(cancer_penthouse_elevator_doors_r) {
    cancer_penthouse_elevator_doors_r moveTo(cancer_penthouse_elevator_doors_r.origin - var_600a656b1f7fccbc, var_1bac8038488b46fd);
  }

  if(cancer_penthouse_elevator_doors_clip_l) {
    cancer_penthouse_elevator_doors_clip_l connectpaths();
    cancer_penthouse_elevator_doors_clip_l moveTo(cancer_penthouse_elevator_doors_clip_l.origin + var_600a656b1f7fccbc, var_1bac8038488b46fd);
  }

  if(cancer_penthouse_elevator_doors_clip_r) {
    cancer_penthouse_elevator_doors_clip_r connectpaths();
    cancer_penthouse_elevator_doors_clip_r moveTo(cancer_penthouse_elevator_doors_clip_r.origin - var_600a656b1f7fccbc, var_1bac8038488b46fd);
  }

  playsoundatpos(cancer_penthouse_elevator_doors_l.origin + (0, 0, 50), "evt_cancer_pent_elevator_door_open");
}

function function_fa1fe6195d44f732() {}

function function_ba5de45a742651a4(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_pre_1_enemies", var_f80420a7c0307413);
}

function function_85fe251fa0f3574f() {}

function function_32493132174c387d(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_pre_2_enemies", var_f80420a7c0307413);
}

function function_126ca9ff059ade6c() {}

function function_629a1fcdca83a336(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_pre_3_enemies", var_f80420a7c0307413);
}

function function_b50d6623825994ab() {}

function function_fe8a217a216aa549(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscrapper_parking_lot_guards", var_f80420a7c0307413, 1, &function_863ce808951314e2);
}

function function_863ce808951314e2(requestid, userdata, agent, data) {
  agent thread function_fc9e9e2d9f68fa94("cancer_outro");
  agent function_fa32376aaa88a7a2(agent.origin, 4000);
}

function function_b7f2bd6d8027d2a() {}

function function_ef17e3aaa2a3c254(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_parking_lot_roof", var_f80420a7c0307413);
}

function function_2e97a072da5f5f0a() {}

function function_d4fcc1eecd0a48f4(var_f80420a7c0307413 = 0) {
  level thread function_29ce94ac71862940("notify_cancer_skyscraper_entrance_enemy_spawn", "notify_cancer_skyscraper_entrance_enemy_spawn");
  level waittill(#"notify_cancer_skyscraper_entrance_enemy_spawn");

  foreach(var_707e2473484a8efb in level.var_aff8b187fbf77518) {
    var_707e2473484a8efb notify(#"notify_cancer_skyscraper_entrance_enemy_spawn");
  }

  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_parking_lot_entrance", var_f80420a7c0307413);
}

function function_82d19e2ed2ea257e() {}

function function_b15a1a19f750abd5(var_f80420a7c0307413) {
  level thread function_29ce94ac71862940("notify_cancer_skyscraper_lobby_enemy_spawn", "notify_cancer_skyscraper_lobby_enemy_spawn");
  level waittill(#"notify_cancer_skyscraper_lobby_enemy_spawn");
  requestid = ai_spawn_director::function_80502e55e6a8229a("enc_cancer_skyscraper_lobby");
  data = function_9b649316adcccbaa(requestid);

  if(data.status == 1) {
    level.var_f3eb940b8590ddc9 = spawnStruct();

    if(!isDefined(level.var_f3eb940b8590ddc9.ai_array)) {
      level.var_f3eb940b8590ddc9.ai_array = [];
    }

    function_ef57f478f96b050c(requestid, 1);

    iprintlnbold("<dev string:xd3>");

    ai_spawn_director::function_71b3c575c1426546(requestid, &function_78f51851f036a128, level.var_f3eb940b8590ddc9);
    namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(requestid, &function_a7ef1fb1d30f3774, level.var_f3eb940b8590ddc9);
  }
}

function function_78f51851f036a128(requestid, userdata, agent, data) {
  level endon(#"hash_59db8a35650dc4");

  if(!isDefined(agent)) {
    return;
  }

  agent function_fa32376aaa88a7a2(agent.origin, 4000);
  struct = userdata;
  struct.ai_array = arraycombineunique(struct.ai_array, [agent]);
  agent waittill(#"death");

  if(arraycontains(struct.ai_array, agent)) {
    struct.ai_array = arrayremove(struct.ai_array, agent);
  }
}

function function_a7ef1fb1d30f3774(requestid, struct) {
  level endon(#"hash_59db8a35650dc4");
  wait 5;
  start_time = gettime();
  time_passed = 0;

  while(struct.ai_array.size > 1 && time_passed < 20000) {
    time_passed = gettime() - start_time;
    waitframe();
  }

  level notify(#"hash_5b7f2da0ee9188b5");
}

function function_969e4aec87708477() {}

function function_5f33f32b562a4dbe(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");

  if(!isDefined(level.var_e3babcb8f7252f5b)) {
    level.var_e3babcb8f7252f5b = spawnStruct();
  }

  if(!isDefined(level.var_e3babcb8f7252f5b.ai_array)) {
    level.var_e3babcb8f7252f5b.ai_array = [];
  }

  if(var_f80420a7c0307413) {
    level.var_e3babcb8f7252f5b.ai_array = [];
  }

  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_mid_level_holdout", var_f80420a7c0307413, 1, &function_9b33f72b93da1592, level.var_e3babcb8f7252f5b, &function_cac1aeb7759473ef, level.var_e3babcb8f7252f5b);
}

function function_9b33f72b93da1592(requestid, userdata, agent, data) {
  level endon(#"hash_59db8a35650dc4");

  if(!isDefined(agent)) {
    return;
  }

  agent thread function_fc9e9e2d9f68fa94("cancer_outro");
  agent thread function_469c5fb2761fca08();
  agent function_fa32376aaa88a7a2(agent.origin, 4000);
  struct = userdata;
  struct.ai_array = arraycombineunique(struct.ai_array, [agent]);
  agent waittill(#"death");

  if(arraycontains(struct.ai_array, agent)) {
    struct.ai_array = arrayremove(struct.ai_array, agent);
  }
}

function function_469c5fb2761fca08() {
  self endon(#"death");
  struct = utility::getStruct("mid_level_stairway_retreater_goal", "targetname");
  var_d8b0051cd758080d = utility::getStruct("mid_level_left_goal", "targetname");
  self setgoalpos(self.origin, self.radius);
  level waittill(#"hash_beea93fe5d82a483");
  self setgoalpos(var_d8b0051cd758080d.origin, var_d8b0051cd758080d.radius);
  self.goalradius = 65;
  ai::set_forcegoal();
  self.allowstrafe = 0;
}

function function_cac1aeb7759473ef(requestid, struct) {
  level endon(#"hash_59db8a35650dc4");

  while(struct.ai_array.size > 0) {
    waitframe();
  }

  level utility::flag_set("flag_cancer_outro_terrace_encounter_cleared");
}

function function_3d05a7c4e8c36a7f() {}

function function_cfd6c319693e822e(var_f80420a7c0307413 = 0) {
  level utility::flag_wait("flag_cancer_skyscrapper_spawn_enemies");
  level.var_2fef2a2f954a54f4 thread function_68bf5eb20e9da8d("enc_cancer_skyscraper_top_boardroom", var_f80420a7c0307413, 1, &function_13f8571275f25987);
}

function function_13f8571275f25987(requestid, userdata, agent, data) {
  level endon(#"hash_59db8a35650dc4");
  agent thread function_fc9e9e2d9f68fa94("cancer_outro");
  agent utility::set_battlechatter(0);
  agent.battlechatter.npcid = "3";
  level.var_2fef2a2f954a54f4.var_e33ad676cf08f4cf = agent;
  agent waittill(#"death");
  level utility::flag_set("flag_cancer_outro_boardroom_encounter_cleared");
}

function function_9e184a05a15fe947() {
  structs = utility::getStructArray("cancer_skyscraper_lock_door", "targetname");

  foreach(struct in structs) {
    scriptables = getentitylessscriptablearray(undefined, undefined, struct.origin, 200);

    foreach(scriptable in scriptables) {
      if(scriptable scriptableisdoor()) {
        scriptable function_c418bbc62bf5558e();
      }
    }
  }

  level thread function_63cb30943535c388();
}

function function_63cb30943535c388() {
  level waittill(#"hash_5b7f2da0ee9188b5");
  structs = utility::getStructArray("cancer_skyscraper_lock_door", "targetname");
  var_1e35d33bccf12043 = utility::getStruct("lobby_door_open");

  foreach(struct in structs) {
    scriptables = getentitylessscriptablearray(undefined, undefined, struct.origin, 50);

    foreach(scriptable in scriptables) {
      if(scriptable scriptableisdoor()) {
        scriptable function_578c8264a51e84e1();
        scriptable scriptabledooropen("away", var_1e35d33bccf12043.origin);
      }
    }
  }

  level thread function_31552129e94101d1();
}

function function_a5c2e9dda87360db() {}

function function_31552129e94101d1() {
  iprintlnbold("<dev string:xe6>");

  requestid = ai_spawn_director::function_80502e55e6a8229a("enc_cancer_skyscraper_lobby_reinforce");
  data = function_9b649316adcccbaa(requestid);

  if(data.status == 1) {
    level.var_f67ec2b3b9446f03 = spawnStruct();

    if(!isDefined(level.var_f67ec2b3b9446f03.ai_array)) {
      level.var_f67ec2b3b9446f03.ai_array = [];
    }

    function_ef57f478f96b050c(requestid, 1);

    iprintlnbold("<dev string:x103>");

    ai_spawn_director::function_71b3c575c1426546(requestid, &function_1fcd298224e83fc5, level.var_f67ec2b3b9446f03);
  }
}

function function_1fcd298224e83fc5(requestid, userdata, agent, data) {
  agent function_fa32376aaa88a7a2(agent.origin, 4000);
  agent thread function_ec4b2f8a93582d8b();
}

function function_ec4b2f8a93582d8b() {
  wait 1;

  if(self.script_noteworthy == "lobby_reinforcement_jugg") {
    iprintlnbold("<dev string:x128>");

    self waittill(#"death");

    iprintlnbold("<dev string:x147>");

    utility::flag_set("flag_cancer_skyscraper_holdout_titan_dead");
  }
}

function function_8233f91da3a1a43e() {
  level utility::flag_clear("flag_cancer_outro_terrace_encounter_cleared");
  level utility::flag_clear("flag_cancer_skyscraper_holdout_complete");
  level thread function_98fc72386d20d5a4(0);
}

function function_4567eeb628434cfc() {}

function function_68bf5eb20e9da8d(encounter_name, var_f80420a7c0307413 = 0, var_19a90e8e5da456ea = 1, var_c0beec751c665154 = undefined, var_57432d7d3e0cb193 = undefined, var_531a5d7d8a693acb = undefined, var_dcdc4a8ce8700558 = undefined) {
  requestid = ai_spawn_director::function_80502e55e6a8229a(encounter_name);

  if(!requestid) {
    return;
  }

  data = function_9b649316adcccbaa(requestid);

  if(arraycontains(self.var_cb9987f960013967, encounter_name)) {
    if(!var_f80420a7c0307413) {
      return;
    } else {
      if(arraycontains(self.var_ac0cf1acba9f7ad0, encounter_name)) {
        return;
      }

      self.var_ac0cf1acba9f7ad0[self.var_ac0cf1acba9f7ad0.size] = encounter_name;
      players_nearby = 1;

      while(players_nearby) {
        if(getplayerinfluenceatposition(data.origin) < 0.1) {
          players_nearby = 0;
        }

        wait 1;
      }

      function_17ee483eb76a9759(requestid, 1);
      waitframe();
    }
  }

  while(data.status != 1) {
    wait 1;
    data = function_9b649316adcccbaa(requestid);
  }

  function_ef57f478f96b050c(requestid, 1);
  function_64ac8c4e752f4dca(requestid, var_19a90e8e5da456ea);
  self.var_cb9987f960013967 = arraycombineunique(self.var_cb9987f960013967, [encounter_name]);

  iprintlnbold(encounter_name + "<dev string:x152>");

  if(var_c0beec751c665154) {
    ai_spawn_director::function_71b3c575c1426546(requestid, var_c0beec751c665154, var_57432d7d3e0cb193);
  }

  if(var_531a5d7d8a693acb) {
    namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(requestid, var_531a5d7d8a693acb, var_dcdc4a8ce8700558);
  }

  self.var_ac0cf1acba9f7ad0 = arrayremove(self.var_ac0cf1acba9f7ad0, encounter_name);
}

function function_6947009142975441() {}

function function_bb3bc91ea7e32d3b(emitter, var_ac2cb97e7e9db4c8) {
  level endon(#"game_ended");
  dist = 2500;

  while(true) {
    params = function_4d7d0a9677311946(var_ac2cb97e7e9db4c8, dist);

    if(params.result) {
      emitter.origin = params.origin;

      foreach(var_707e2473484a8efb in level.var_aff8b187fbf77518) {
        if(var_707e2473484a8efb.step_index == 0 && var_707e2473484a8efb.var_66ba198d514b0772) {
          var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

          foreach(player in var_64bb57aa2d6e8b35.players) {
            player playsoundtoplayer("amb_emt_cancer_horror_vox", player, emitter);
          }
        }
      }

      wait randomfloatrange(3, 6);
      continue;
    }

    wait 0.5;
  }
}

function function_4d7d0a9677311946(var_ac2cb97e7e9db4c8, dist) {
  params = {};
  params.result = 0;
  params.origin = var_ac2cb97e7e9db4c8[0].origin;
  var_399a0f97e8cb8e0b = var_ac2cb97e7e9db4c8[randomintrange(0, var_ac2cb97e7e9db4c8.size - 1)];

  foreach(var_707e2473484a8efb in level.var_aff8b187fbf77518) {
    if(var_707e2473484a8efb.step_index == 0) {
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

      foreach(player in var_64bb57aa2d6e8b35.players) {
        if(distancesquared(player.origin, var_399a0f97e8cb8e0b.origin) < dist) {
          return params;
        }
      }
    }
  }

  params.result = 1;
  params.origin = var_399a0f97e8cb8e0b.origin;
  return params;
}

function function_95c8146c48e8b44f(var_707e2473484a8efb) {
  self endon(#"disconnect");
  var_327906c472d61b58 = utility::flag("flag_cancer_saferoom_music_started");
  var_be8546f2a31b0a3e = utility::flag("flag_cancer_saferoom_bookcase_opening") || utility::flag("flag_cancer_saferoom_bookcase_open");
  is_closed = var_327906c472d61b58 && !var_be8546f2a31b0a3e;

  if(!var_327906c472d61b58) {
    self clearsoundsubmix("mp_sat_ob_cancer_saferoom_occ_mx_mute");
    self clearsoundsubmix("mp_sat_ob_cancer_saferoom_mx_mute");
    return;
  }

  if(is_closed) {
    self clearsoundsubmix("mp_sat_ob_cancer_saferoom_occ_mx_mute");
    self setsoundsubmix("mp_sat_ob_cancer_saferoom_mx_mute");
    return;
  }

  if(var_be8546f2a31b0a3e) {
    self clearsoundsubmix("mp_sat_ob_cancer_saferoom_mx_mute", 1.5);
    self setsoundsubmix("mp_sat_ob_cancer_saferoom_occ_mx_mute", 1.5);
  }
}

function function_4f2bbb39e7ff5e3c(var_707e2473484a8efb) {
  level endon(#"game_ended");
  var_707e2473484a8efb endon(#"reset");
  var_5f69f0d7ed202678 = utility::getStruct("saferoom_music_audio_location", "targetname");

  if(isstruct(var_5f69f0d7ed202678) && isvector(var_5f69f0d7ed202678.origin)) {
    level.var_35d9b730f05b999d = snd::play("evt_mx_saferoom_classical", var_5f69f0d7ed202678.origin);
    utility::flag_set("flag_cancer_saferoom_music_started");
    var_707e2473484a8efb waittill(#"hash_cb417506fb764fb2");
    snd::stop(level.var_35d9b730f05b999d);
    level.var_35d9b730f05b999d = undefined;
    utility::flag_clear("flag_cancer_saferoom_music_started");
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player function_95c8146c48e8b44f(var_707e2473484a8efb);
    }
  }
}

function function_24937c38eca312d6(var_707e2473484a8efb) {
  var_707e2473484a8efb endon(#"reset");
  var_707e2473484a8efb endon(#"hash_924bee8343f36b42");
  level thread function_4b3fada1990a8b35(var_707e2473484a8efb, "trig_cancer_penthouse_enter", "notify_cancer_penthouse_start_music");
  var_707e2473484a8efb waittill(#"notify_cancer_penthouse_start_music");
  level thread function_4f2bbb39e7ff5e3c(var_707e2473484a8efb);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_707e2473484a8efb.team, var_707e2473484a8efb.sessionsquadid);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player function_95c8146c48e8b44f(var_707e2473484a8efb);
  }

  if(!utility::flag("flag_cancer_saferoom_bookcase_opening")) {
    utility::flag_wait("flag_cancer_saferoom_bookcase_opening");

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player function_95c8146c48e8b44f(var_707e2473484a8efb);
    }
  }
}

function private function_cddb50034003950e(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"reset");

  if(getdvarint(@ "hash_5f6ca140af42ebad", 0)) {
    return;
  }

  utility::flag_wait("flag_cancer_setup_complete");

  if(!getdvarint(@ "hash_e3fc9f81504917a1", 0)) {
    if(!isDefined(level.var_370d9a47c33c152d)) {
      level.var_370d9a47c33c152d = getnoentvolumearray("cancer_oob_volume", #targetname);
    }
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  childthread namespace_299913de46d0a77::function_cddb50034003950e(var_64bb57aa2d6e8b35, level.var_370d9a47c33c152d);
}