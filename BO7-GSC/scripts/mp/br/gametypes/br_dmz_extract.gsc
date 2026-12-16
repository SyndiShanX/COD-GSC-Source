/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_dmz_extract.gsc
******************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_dmz_inventory.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_3c73e783818a9a01;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49ad4836e54c2e6b;
#using script_4f9ce8d249a99f4a;
#using script_599653855a4317f1;
#using script_5ae27f052cdec39;
#using script_5c65d346ac65390c;
#using scripts\mp\br\gametypes\br_dmz_radiation.gsc;
#using script_629fd7d4479d556d;
#using script_63a08d721a3267bc;
#using script_6995a3eb7d571a9f;
#using script_69ea0c12304c130;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_72af5a878a9d3397;
#using script_78fc8c746d423a6d;
#using script_7b1e082b2533e255;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\scriptable;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\dead_drop;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\lightarmor;
#using scripts\mp\playerlogic;
#using scripts\mp\poi;
#using scripts\mp\rank;

#namespace br_dmz_extract;

function function_fb438ffedd78db4d() {
  if(getdvarint(@ "hash_25b11256c0da51a1", 1) == 0) {
    return;
  }

  level._effect["vfx_smk_signal"] = loadfxasset("vfx_requests_mp_gameplay_smoke_signal");
  level._effect["vfx_smk_signal_gr"] = loadfxasset("vfx_requests_mp_gameplay_smoke_signal_gr");
  level._effect["vfx_smk_signal_dmz"] = loadfxasset("vfx_iw9_level_mp_dmz_hydro_smoke_signal");
  level._effect["vfx_smk_signal_dmz_diss"] = loadfxasset("vfx_iw9_level_mp_dmz_hydro_smoke_signal_diss");
  function_22ef3cb526e68b9a();
  level thread function_5b9b5314db009568();
  level.var_30246516d8d25d0b = [];
  level.var_5038f6d0f1a58a1 = getdvarint(@ "hash_bf86d2b0958e8803", 300);
  level.var_359ce85a01f56694 = getdvarint(@ "hash_9eb35fd11109d87d", 60);
  level.var_6de7c03c1bcdb843 = getdvarint(@ "hash_28cc46b930476566", 10);
  level.var_5fdb5bc5aa39e0bb = getdvarint(@ "hash_ed723ab06879fdb5", 60);
  level.var_3530e34a1187b12d = int(getdvarint(@ "hash_918d5ea00183221c", 999) * 100);
  level.dmzsamepoiexfil = getdvarint(@ "scr_dmz_dmzsamepoiexfil", 0);
  level.dmznumofpoiawayexfil = getdvarint(@ "scr_dmz_dmznumofpoiawayexfil", 2);
  level.var_3d798bac592497b3 = getdvarint(@ "hash_8e317ce550e11531", 30);
  level.var_f0977b6e9593b81f = getdvarint(@ "scr_dmz_exfilremoveonuse", 0);
  level.var_b29d3275a2ffc08f = getdvarint(@ "scr_dmz_exfilunlockonmissioncomplete", 0);
  level.var_90f2e891e45980ad = getdvarint(@ "scr_dmz_exfilusesharedpool", 0);
  level.var_5490e302b357c211 = getdvarint(@ "hash_4f0a08cc7285b3c7", 0);
  level.var_14ef269f4353db33 = getdvarint(@ "scr_dmz_exfilforceshared", 1);
  level.var_d01538164e6a98e0 = getdvarint(@ "scr_dmz_exfilinitialshared", 3);
  level.var_18c62ee54a9c7ab7 = getdvarint(@ "hash_f96d14f35aba8181", 0) == 1;
  level.var_8e2cb07639d24517 = getdvarint(@ "hash_7aceaf0413d3f442", 1);
  level.var_6c3bb337e66f259b = getdvarint(@ "hash_71de0410d6b8a154", 5000);
  level.var_6a5c4946ab9d021c = getdvarint(@ "hash_ba94141588893ff2", 1);
  level.var_c95df45c4cc038f9 = getdvarint(@ "hash_987da8ab1c15d96b", 1) == 1;
  level.var_543af563e07d0248 = getdvarint(@ "hash_761322608da01456", 0) == 1;
  level.var_1c2698a105e47727 = getdvarint(@ "scr_dmz_exfilusesharedpoolcount", 2);
  level.var_7a5f329a74e3e3d9 = getdvarint(@ "hash_4726749f66554ee", 1);
  level.var_7223d0e4908bd934 = getdvarint(@ "scr_dmz_exfilusesharedpoolmaxteams", 2);
  level.var_30247f0e5d1c9720 = getdvarint(@ "hash_4ac155bcb91cc93e", 5);
  level.var_3be30f02c0a8d304 = getdvarint(@ "hash_6719472694f0112", 2000);
  level.var_2346a38423d8d1f2 = getdvarint(@ "hash_b41c17e4ff85fb3c", 0);
  level.var_b8ce9185137f1694 = getdvarint(@ "hash_87418a428facd9bb", 1);
  level.var_30a5dac15ef731e9 = getdvarint(@ "hash_8d43db8f06ffda3f", 1);
  level.var_4f74382c1e8654d3 = getdvarint(@ "hash_f9f43c362802ca01", 5);
  level.var_6517b5e7ec492ba6 = getdvarint(@ "hash_277d1a4cbe10e33c", 4);
  level.var_287a5a5409bf75c1 = getdvarint(@ "hash_1d32c1595de57577", 15);
  level.var_95c030a9552f9ea3 = getdvarint(@ "hash_a9ebe44e535cc367", 0);
  level.var_fe2feff5285baba4 = getdvarint(@ "scr_dmz_exfil_req_missions", 0);

  if(level.var_fe2feff5285baba4 || level.var_b29d3275a2ffc08f) {
    level.var_ada9165e7db9197f = &function_fc75fca8fd97260a;
  }

  level.var_82183582532028ee = getdvarint(@ "scr_dmz_exfil_req_time", 0);
  level.var_955f22c0255f926f = getdvarint(@ "hash_62cc42aa2aca04c9", 1);
  level.var_a7d8df628c58c7ac = getdvarfloat(@ "hash_82ca0dece965efba", 0);
  level.var_c696476c7f95297d = getdvarfloat(@ "hash_3bbb199dfb8a5bc7", 0.9);
  level.var_4358ce988181623a = getdvarint(@ "hash_5d13b090ca102618", 900) * 1000;
  level.var_e8176d346dc762f9 = gettime();
  level thread function_53fec858686dda58();
  level thread function_221618d37edccdde();

  level thread function_5bdb168dff69ea72();

  callback::add(#"player_assimilated", &function_cc4df0f5d896f2e);
  scriptable::scriptable_addusedcallbackbypart("dmz_exfil_site", &function_dbecc504293f9e50);
  namespace_258bbdad74becc8::function_1d2922e920c75075(level.var_359ce85a01f56694, level.var_3be30f02c0a8d304, level.var_5fdb5bc5aa39e0bb, level.var_30247f0e5d1c9720, level.var_9e5d1779e30d44c1, getdvarint(@ "hash_a3c1d41c94507f92", 279), level.var_287a5a5409bf75c1, level.var_3530e34a1187b12d);
  function_ab53c5ced7ecccb8();
}

function function_ab53c5ced7ecccb8() {
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("airspace_too_crowded", &function_d8d5e9e6077a8c2a);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("initial_splash", &function_6b016a5cd7600374);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("setup_gas_masks", &function_ff2c48ed32397237);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("player_exfil_timer", &playerexfiltimer);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("exfil_players", &exfilplayers);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("reset_exfil", &function_2dec803197cab58d);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("remove_exfil", &function_39abc13345734b18);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("music_stop", &function_f95664a1c2c37f73);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("music_reset", &function_443941cb64e3a118);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("music_start", &function_e8530fd82c46cbe7);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("music_exfil_end", &function_d688f2ea7c209e0a);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("dialog_start_exfil", &function_6952b8a447d51466);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("dialog_handle_touchdown", &function_e468fe9aab779571);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("dialog_final_warning", &function_24e469b3972069a8);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("dialog_final_leaving", &function_ffed99335c722a94);
  namespace_258bbdad74becc8::function_4f59fb1b4a31f9a1("dialog_shortcut", &function_ae49c9adb27c82ce);
}

function function_53fec858686dda58() {
  while(!isDefined(level.teamnamelist)) {
    waitframe();
  }

  foreach(team in level.teamnamelist) {
    level.teamdata[team]["exfils"] = [];
  }
}

function function_5b9b5314db009568() {
  wait 1;
  level.var_402fc61a2e5b565b = [];

  foreach(entry in level.teamnamelist) {
    level.var_402fc61a2e5b565b[entry] = 0;
  }
}

function function_22ef3cb526e68b9a() {
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_waitfor_exfil", 1, "neutral", "MP_INGAME_ONLY/OBJ_EXFIL_NOTACTIVE_CAPS", "ui_map_icon_extraction", 0);
  gamelogic_mp::setwaypointiconinfo("icon_waypoint_active_exfil", 1, "neutral", "MP_INGAME_ONLY/OBJ_Exfil_CAPS", "ui_map_icon_extraction", 0);
}

function function_bdfb03bd8abf37a1(node, droptoground) {
  var_b39e24994c29a086 = spawnStruct();

  if(!isDefined(droptoground)) {
    droptoground = getdvarint(@ "hash_2f6aa396e5e4e4f1", 1) == 1;
  }

  if(isDefined(node.script_poi)) {
    var_b39e24994c29a086.script_poi = node.script_poi;
  } else {
    var_b39e24994c29a086.script_poi = poi::poi_findpoioriginisin(node.origin);
  }

  var_b39e24994c29a086.angles = node.angles;
  var_b39e24994c29a086.origin = droptoground ? br_public::droptogroundmultitrace(getclosestpointonnavmesh(node.origin)) : node.origin;
  var_b39e24994c29a086.modelname = "dmz_exfil_site_xmodel";
  var_b39e24994c29a086.activatedteams = [];

  if(isDefined(node.target)) {
    helinode = utility::getStruct(node.target, "targetname");

    if(isDefined(helinode)) {
      var_b39e24994c29a086.helitargetorigin = helinode.origin;
      var_b39e24994c29a086.helitargetangles = helinode.angles;
    }
  }

  if(isDefined(node.script_label)) {
    if(node.script_label == "land") {
      var_b39e24994c29a086.land = 1;
    }
  }

  return var_b39e24994c29a086;
}

function function_221618d37edccdde() {
  if(getdvarint(@ "hash_61c64c6e38290aa1", 0) == 1) {
    return;
  }

  waitframe();
  level endon(#"game_ended");
  level.var_5569afdc4b79b04a = [];
  level.var_dba01aa7bec3cb73 = [];
  level.var_26811598ec3607cb = [];
  var_a92bcca429006dcb = [];
  var_c553a6d4d2649a82 = getdvarint(@ "hash_41d95a4caf9b2e7d", 0) == 1;
  var_ed59379e581f838b = "dmz_squadExfilPoint";

  if(level.var_6a5c4946ab9d021c == 1) {
    var_ed59379e581f838b = "dmz_communalExfilPoint" + level.var_955f22c0255f926f;
  }

  foreach(node in utility::getStructArray(var_ed59379e581f838b, "script_noteworthy")) {
    if(var_c553a6d4d2649a82 && !isDefined(node.script_poi)) {
      continue;
    }

    if(isDefined(node.script_poi) && arraycontains(level.var_e38f0af66eb58ff2, node.script_poi)) {
      continue;
    }

    if(isDefined(level.var_3b780ab5b8dc525f)) {
      var_b39e24994c29a086 = [[level.var_3b780ab5b8dc525f]](node);
    } else {
      var_b39e24994c29a086 = function_bdfb03bd8abf37a1(node);
    }

    var_a92bcca429006dcb[var_a92bcca429006dcb.size] = var_b39e24994c29a086;
  }

  foreach(node in utility::getStructArray("dmz_communalExfilPointFinal", "script_noteworthy")) {
    if(var_c553a6d4d2649a82 && !isDefined(node.script_poi)) {
      continue;
    }

    if(isDefined(node.script_poi) && arraycontains(level.var_e38f0af66eb58ff2, node.script_poi)) {
      continue;
    }

    var_b39e24994c29a086 = function_bdfb03bd8abf37a1(node);
    level.var_dba01aa7bec3cb73[level.var_dba01aa7bec3cb73.size] = var_b39e24994c29a086;
  }

  assert(var_a92bcca429006dcb.size > 0, "<dev string:x24>" + var_ed59379e581f838b + "<dev string:x52>");
  function_b1db48a18c9abeaa(var_a92bcca429006dcb);

  if(level.var_90f2e891e45980ad == 1) {
    function_7f897c3876e685a0();
  }

  if(level.var_8e2cb07639d24517 == 1) {
    level thread function_a13155df60a1f6c();
  }

  level thread function_e81fbae0ba82fd4f();
}

function private function_b1db48a18c9abeaa(var_b39e24994c29a086, var_329a1e80698a3c56) {
  var_476b630a6ff118be = 0;
  level.var_e868d57dc2b67a91 = [];

  foreach(exfil in var_b39e24994c29a086) {
    var_476b630a6ff118be++;
    exfil.var_cd301cf2b9f05998 = var_476b630a6ff118be;
    level.var_5569afdc4b79b04a[level.var_5569afdc4b79b04a.size] = exfil;

    if(var_329a1e80698a3c56) {
      function_92c78e2d9b909f4f(exfil);
      exfil.ent setscriptablepartstate("dmz_exfil_icon", "communal_icon");
    }

    if(isDefined(exfil.script_poi)) {
      if(!isDefined(level.var_e868d57dc2b67a91[exfil.script_poi])) {
        level.var_e868d57dc2b67a91[exfil.script_poi] = [];
      }

      level.var_e868d57dc2b67a91[exfil.script_poi][level.var_e868d57dc2b67a91[exfil.script_poi].size] = exfil;
    }
  }
}

function private function_7f897c3876e685a0() {
  assert(isDefined(level.var_e868d57dc2b67a91), "<dev string:x5a>");
  level.var_49474a7df2a8952 = [];

  if(getdvarint(@ "hash_a4617fb891ca21cb", 0) == 1) {
    foreach(exfil in level.var_5569afdc4b79b04a) {
      level.var_49474a7df2a8952[level.var_49474a7df2a8952.size] = exfil;
    }

    return;
  }

  foreach(var_24bbfa24774a2da2 in level.var_e868d57dc2b67a91) {
    randomizedinfo = arrayrandomize(var_24bbfa24774a2da2);

    for(i = 0; i < level.var_1c2698a105e47727; i++) {
      level.var_49474a7df2a8952[level.var_49474a7df2a8952.size] = randomizedinfo[i];
    }
  }
}

function private function_ebc005d80ead61a7(var_2e6b72227f8cfacf) {
  level.var_3bcd4146ea6c9584 = [];
  var_476b630a6ff118be = 0;
  level.var_e868d57dc2b67a91 = [];

  foreach(exfil in var_2e6b72227f8cfacf) {
    var_476b630a6ff118be++;
    exfil.var_cd301cf2b9f05998 = var_476b630a6ff118be;
    exfil.teamtimers = [];
    exfil thread function_80050f57a0aba8c4();
    level.var_5569afdc4b79b04a[level.var_5569afdc4b79b04a.size] = exfil;
    function_92c78e2d9b909f4f(exfil);
    exfil.ent setscriptablepartstate("dmz_exfil_icon", "communal_icon");
  }
}

function private function_80050f57a0aba8c4() {
  level endon(#"game_ended");

  while(true) {
    players = utility::playersincylinder(self.origin, 500);

    if(players.size > 0) {
      foreach(player in players) {
        if(!isDefined(self.teamtimers[player.team]) || self.teamtimers[player.team] == 0) {
          self.teamtimers[player.team] = 1;
          function_7749dfbb09e0e8f6(player.team);
        }
      }
    }

    wait 1;
  }
}

function private function_7749dfbb09e0e8f6(team) {
  exfiltimer = level.var_3d798bac592497b3;

  while(exfiltimer > 0) {
    players = utility::playersincylinder(self.origin, 500);

    foreach(player in players) {
      if(!isDefined(player.var_865e05e9fa3040f9) && player.team == team) {
        self.var_77f46a6090b89414[self.var_77f46a6090b89414.size] = player;
        player thread playerexfiltimer(self.origin, exfiltimer, 500);
      }
    }

    exfiltimer--;
    wait 1;
  }

  players = utility::playersincylinder(self.origin, 500);
  teammates = [];

  foreach(player in players) {
    if(player.team == team) {
      teammates[teammates.size] = player;
    }
  }

  exfilplayers(teammates);
  self.teamtimers[team] = 0;
}

function playerexfiltimer(heli, time, dist) {
  self notify(#"hash_aaed2e43241cbf99");
  self endon(#"disconnect");
  self endon(#"hash_aaed2e43241cbf99");
  timer = time;

  if(!isDefined(timer)) {
    return;
  }

  while(timer > 0) {
    if(timer < 11) {
      self setentitysoundcontext("lobby_fade", "on");
    }

    if(isDefined(dist) && (!isDefined(self) || distance(heli.pos, self.origin) > dist)) {
      break;
    }

    if(timer < 80) {
      self setclientomnvar("ui_match_start_countdown", timer);
    }

    timer--;
    wait 1;
  }

  namespace_258bbdad74becc8::function_a8c95d76ce77978a();
  self setclientomnvar("ui_match_start_countdown", 0);
  self setentitysoundcontext("lobby_fade", "", 2);
}

function function_ef11b325984b4fa0() {
  self notify(#"hash_aaed2e43241cbf99");
  namespace_258bbdad74becc8::function_a8c95d76ce77978a();
  self setclientomnvar("ui_match_start_countdown", 0);
}

function private function_a13155df60a1f6c() {
  level waittill(#"dmz_radiation_started");

  if(!br_dmz_radiation::radiation_isinit()) {
    assertmsg("<dev string:x8b>");
    return;
  }

  wait 5;
  level thread function_13781606558654a0();
}

function private function_13781606558654a0() {
  assert(isDefined(level.var_f2f9685f7b5d1101), "<dev string:xd4>");

  while(true) {
    if(level.var_f2f9685f7b5d1101.size > 0) {
      foreach(exfil in level.var_f2f9685f7b5d1101) {
        if(br_dmz_radiation::radiation_isinradiation(exfil.origin)) {
          function_55032b1b52ccf31a(exfil);
          level.var_f2f9685f7b5d1101 = arrayremove(level.var_f2f9685f7b5d1101, exfil);
        }
      }
    } else {
      level thread function_ab931e3fd2203622();
      return;
    }

    wait 1;
  }
}

function private function_ab931e3fd2203622() {
  if(!isDefined(level.var_465909675164e0aa)) {
    return;
  }

  radspeed = br_dmz_radiation::radiation_getspeed();
  var_53acde08b15ec227 = distance2d(level.var_63abf3155531a6bc.origin, level.radiation.startorigin);
  var_276282b8b26372d7 = distance2d(level.var_465909675164e0aa.origin, level.radiation.startorigin);
  timer = (var_276282b8b26372d7 - var_53acde08b15ec227) / radspeed;
  var_f9a0a00012bad8d6 = level.var_465909675164e0aa;
  function_92c78e2d9b909f4f(var_f9a0a00012bad8d6);

  if(isDefined(var_f9a0a00012bad8d6.ent)) {
    var_f9a0a00012bad8d6.ent setscriptablepartstate("dmz_exfil_site", "standby");
    var_f9a0a00012bad8d6.ent setscriptablepartstate("dmz_exfil_icon", "final_exfil_icon");
  }

  thread function_6f653744f33e2628("dmz_exfil_pilot_called_final");
  timer -= level.var_30247f0e5d1c9720 + 5;
  timer -= level.var_287a5a5409bf75c1;

  if(level.players.size <= 0) {
    return;
  }

  thread function_3c6a80441ac38188(var_f9a0a00012bad8d6.ent, undefined, undefined, level.players[randomint(level.players.size)], timer, 0, 1);
}

function private function_55032b1b52ccf31a(exfil) {
  if(!isDefined(exfil)) {
    return;
  }

  if(!isDefined(level.var_6cea45c0b3bd2ff4)) {
    level.var_6cea45c0b3bd2ff4 = [];
  }

  var_1104fc25d4889ce3 = function_9f78e66163a3047(exfil);

  if(exfil.globallyvisible && level.var_6c3bb337e66f259b > 0) {
    var_1104fc25d4889ce3 = player_utility::script_getplayersinradius(exfil.origin, level.var_6c3bb337e66f259b);
  }

  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_907c5df93740fe15", arrayremove(var_1104fc25d4889ce3, level.var_6cea45c0b3bd2ff4));
  level.var_6cea45c0b3bd2ff4 = arraycombineunique(level.var_6cea45c0b3bd2ff4, var_1104fc25d4889ce3);

  if(isDefined(exfil.ent)) {
    exfil.ent notify(#"disable");
    exfil.ent.disabled = 1;
    exfil.ent setscriptablepartstate("dmz_exfil_icon", "disabled_icon");
    exfil.ent setscriptablepartstate("dmz_exfil_smoke", "stop");
    exfil.ent setscriptablepartstate("dmz_exfil_site", "standby");
  }

  level.var_5569afdc4b79b04a = arrayremove(level.var_5569afdc4b79b04a, exfil);

  if(isDefined(exfil.script_poi) && isDefined(level.var_e868d57dc2b67a91[exfil.script_poi])) {
    level.var_e868d57dc2b67a91[exfil.script_poi] = arrayremove(level.var_e868d57dc2b67a91[exfil.script_poi], exfil);
  }

  if(isDefined(level.var_49474a7df2a8952)) {
    level.var_49474a7df2a8952 = arrayremove(level.var_49474a7df2a8952, exfil);
  }
}

function private function_9f78e66163a3047(exfil) {
  if(!isDefined(exfil)) {
    return [];
  }

  if(exfil.globallyvisible) {
    return level.players;
  }

  visibleplayers = [];

  if(isDefined(exfil.activatedteams)) {
    foreach(team in exfil.activatedteams) {
      visibleplayers = arraycombine(visibleplayers, teams::getteamdata(team, "players"));
    }
  }

  return visibleplayers;
}

function private function_34d90ddce3807e42() {
  radiationorigin = br_dmz_radiation::radiation_getorigin();

  if(!isDefined(radiationorigin)) {
    return;
  }

  nodes = utility::getStructArray("dmz_communalExfilPoint" + level.var_955f22c0255f926f, "script_noteworthy");

  if(nodes.size > 0) {
    var_a867301de7d0946b = getdvarint(@ "hash_65d6b521ab74dc34", 1);
    var_5e26a5b46b569251 = getdvarint(@ "hash_df07ea3ec5250762", 4);
    var_4890eaaf83cc0341 = var_a867301de7d0946b >= var_5e26a5b46b569251 ? var_a867301de7d0946b : randomintrange(var_a867301de7d0946b, var_5e26a5b46b569251);

    if(var_4890eaaf83cc0341 <= 0) {
      return;
    }

    var_28bdae79248d53d = [];

    if(getdvarint(@ "hash_2317bf1ebb6514f7", 0) == 1) {
      var_28bdae79248d53d[var_28bdae79248d53d.size] = sortbydistance(nodes, radiationorigin)[nodes.size - 1];
    } else {
      var_28bdae79248d53d[var_28bdae79248d53d.size] = utility::array_random(utility::array_slice(sortbydistance(nodes, radiationorigin), int(max(0, nodes.size - 2))));

      foreach(exclusiondistance in [45000, 25000, 10000, 3000]) {
        foreach(node in arrayrandomize(nodes)) {
          validnode = 1;

          foreach(var_35f1eb17377adda4 in var_28bdae79248d53d) {
            if(distance(var_35f1eb17377adda4.origin, node.origin) < exclusiondistance) {
              validnode = 0;
              break;
            }
          }

          if(validnode) {
            var_28bdae79248d53d[var_28bdae79248d53d.size] = node;

            if(var_28bdae79248d53d.size >= var_4890eaaf83cc0341) {
              break;
            }
          }
        }

        if(var_28bdae79248d53d.size >= var_4890eaaf83cc0341) {
          break;
        }
      }
    }

    var_b4b3447b9ebcb9f5 = [];
    var_9b81857a50c96bd6 = getdvarint(@ "scr_dmz_exfils_useendareas", 1) == 1;

    foreach(node in var_28bdae79248d53d) {
      groundpos = br_public::droptogroundmultitrace(node.origin);
      var_b39e24994c29a086 = spawnStruct();

      if(isDefined(node.script_poi)) {
        var_b39e24994c29a086.script_poi = node.script_poi;
      } else {
        var_b39e24994c29a086.script_poi = poi::poi_findpoioriginisin(node.origin);
      }

      var_b39e24994c29a086.angles = node.angles;
      var_b39e24994c29a086.origin = groundpos;
      var_b39e24994c29a086.activatedteams = [];
      var_b39e24994c29a086.modelname = var_9b81857a50c96bd6 ? "dmz_exfil_zone_xmodel" : "dmz_exfil_site_xmodel";
      var_b4b3447b9ebcb9f5[var_b4b3447b9ebcb9f5.size] = var_b39e24994c29a086;
    }

    if(var_9b81857a50c96bd6) {
      function_ebc005d80ead61a7(var_b4b3447b9ebcb9f5);
    } else {
      function_b1db48a18c9abeaa(var_b4b3447b9ebcb9f5, 1);
    }

    level thread function_13fddfa293f1427a(var_b4b3447b9ebcb9f5);
  }
}

function function_13fddfa293f1427a(var_b4b3447b9ebcb9f5) {
  foreach(var_b39e24994c29a086 in var_b4b3447b9ebcb9f5) {
    level thread function_48664292159c1393(var_b39e24994c29a086);
  }
}

function function_48664292159c1393(loc) {
  if(!level.supportsai) {
    return;
  }

  var_2dc8e25f2dff6dc6 = getdvarint(@ "hash_f895a6b12aceb46", 12);

  if(var_2dc8e25f2dff6dc6 <= 0) {
    return;
  }

  assert(flags::gameflagexists("<dev string:x105>") && flags::gameflag("<dev string:x105>"), "<dev string:x113>");
  var_9ca84d94a91673c6 = getdvarint(@ "hash_b7f14fbc972e9210", 6);
  var_c8d2b467e93a9799 = getdvarint(@ "hash_99e18e59aca26047", 6);

  if(isDefined(level.var_7ba393bd5b21cc2d)) {
    team = level.var_7ba393bd5b21cc2d;
  } else {
    team = "team_hundred_ninety_four";
  }

  reinforceorigin = loc;
  priority = "high";
  category = "reinforcements";
  subcategory = "exfil";
  poiname = poi::poi_findpoioriginisin(reinforceorigin);
  summonradius = getdvarint(@ "hash_63d7f015b040d9c6", 5000);
  var_1d0559597384148f = ai_reinforcements::function_d0a9530035c6dc35(reinforceorigin, summonradius, team, var_9ca84d94a91673c6, undefined, 1024, 1024, undefined);

  if(isarray(var_1d0559597384148f)) {
    var_2dc8e25f2dff6dc6 -= var_1d0559597384148f.size;

    if(var_2dc8e25f2dff6dc6 <= 0) {
      return;
    }

    foreach(agent in var_1d0559597384148f) {
      vector = rotatevector((1, 0, 0), (0, randomint(360), 0));
      wanderorigin = vector * randomfloatrange(512, 1536) + reinforceorigin;
      wanderorigin = agent getclosestreachablepointonnavmesh(wanderorigin);
      ai_behavior::function_7b154a7c7eb87672(agent, wanderorigin, 256, 256);
    }
  }

  if(!dmzexfil_shouldreinforce()) {
    return;
  }

  if(var_2dc8e25f2dff6dc6 > 2 && level.var_5261767313e4e145) {
    agents_heli = [[utility::getsharedfunc(#"heli", #"requestReinforcements")]](min(var_2dc8e25f2dff6dc6, var_c8d2b467e93a9799), reinforceorigin, priority, category, subcategory, undefined, team, 1, poiname);

    if(isarray(agents_heli)) {
      var_2dc8e25f2dff6dc6 -= agents_heli.size - 2;

      if(var_2dc8e25f2dff6dc6 <= 0) {
        return;
      }

      foreach(agent in agents_heli) {
        vector = rotatevector((1, 0, 0), (0, randomint(360), 0));
        wanderorigin = vector * randomfloatrange(512, 1536) + reinforceorigin;
        wanderorigin = agent getclosestreachablepointonnavmesh(wanderorigin);
        ai_behavior::function_7b154a7c7eb87672(agent, wanderorigin, 256, 256);
      }
    }
  }
}

function function_8d9b12542cfde4c9(agent) {
  agent endon(#"death");
  level endon(#"game_ended");

  while(true) {
    agent thread debug::drawsphere(agent.origin, 32, 1, (0, 1, 0));
    wait 1;
  }
}

function function_f9e85cfd4e9e58ba(var_b39e24994c29a086, model) {
  if(isDefined(var_b39e24994c29a086.ent)) {
    return;
  }

  if(!isDefined(model)) {
    model = var_b39e24994c29a086.modelname;
  }

  ent = spawn("script_model", var_b39e24994c29a086.origin);
  ent setModel(model);
  ent.angles = var_b39e24994c29a086.angles;
  ent.info = var_b39e24994c29a086;
  calloutmarkerping::function_6052d1ed5729bcfc(ent);
  ent setscriptablepartstate("dmz_exfil_smoke", "smoking", 0);
  ent setscriptablepartstate("dmz_exfil_site", "ready", 0);
  ent hide();
  var_b39e24994c29a086.ent = ent;
}

function function_92c78e2d9b909f4f(var_b39e24994c29a086) {
  if(!isDefined(level.var_f2f9685f7b5d1101)) {
    level.var_f2f9685f7b5d1101 = [];
  }

  if(!isDefined(var_b39e24994c29a086.ent)) {
    function_f9e85cfd4e9e58ba(var_b39e24994c29a086);
  }

  var_b39e24994c29a086.ent show();
  var_b39e24994c29a086.globallyvisible = 1;
  level.var_f2f9685f7b5d1101[level.var_f2f9685f7b5d1101.size] = var_b39e24994c29a086;
}

function function_6f117c45b0aa32af(var_b39e24994c29a086) {
  if(!isDefined(level.var_f2f9685f7b5d1101)) {
    return;
  }

  if(!isDefined(var_b39e24994c29a086.ent)) {
    return;
  }

  var_b39e24994c29a086.ent hide();
  var_b39e24994c29a086.globallyvisible = 0;
  level.var_f2f9685f7b5d1101 = arrayremove(level.var_f2f9685f7b5d1101, var_b39e24994c29a086);
}

function function_c376b5ff922a6aa3(var_b39e24994c29a086) {
  if(!isDefined(var_b39e24994c29a086.ent)) {
    function_f9e85cfd4e9e58ba(var_b39e24994c29a086);
  }

  foreach(team in var_b39e24994c29a086.activatedteams) {
    foreach(player in teams::getteamdata(team, "players")) {
      var_b39e24994c29a086.ent showtoplayer(player);
    }
  }
}

function function_e464fddf839c405d(var_b39e24994c29a086, team) {
  if(!isDefined(var_b39e24994c29a086.ent)) {
    function_f9e85cfd4e9e58ba(var_b39e24994c29a086);
  }

  foreach(player in teams::getteamdata(team, "players")) {
    var_b39e24994c29a086.ent showtoplayer(player);
  }
}

function function_cc4df0f5d896f2e(params) {
  player = self;
  oldteam = params.oldteam;
  newteam = params.newteam;
  var_bb59459aed4f412f = level.teamdata[oldteam]["exfils"];
  var_64ff0174b1b55a1c = level.teamdata[newteam]["exfils"];

  foreach(exfil in var_bb59459aed4f412f) {
    exfil.ent hidefromplayer(player);
  }

  foreach(exfil in var_64ff0174b1b55a1c) {
    exfil.ent showtoplayer(player);
  }

  players = teams::getteamdata(newteam, "players");

  foreach(teammate in players) {
    if(teammate.var_c47d88da14c2d892) {
      player setclientomnvar("ui_owns_personal_exfil", 1);
      break;
    }
  }
}

function function_e0fbeef0ec5bdcb1() {
  self endon(#"disable");
  numagents = getdvarint(@ "hash_1ce7b251c3164b2c", 6);

  if(numagents == 0) {
    return;
  }

  reinforcedist = getdvarint(@ "hash_3d1b037bbe89b3ac", 4000);
  reinforcedistsq = reinforcedist * reinforcedist;

  while(true) {
    foreach(team in self.info.activatedteams) {
      foreach(player in teams::getteamdata(team, "players")) {
        if(distancesquared(self.origin, player.origin) < reinforcedistsq) {
          var_61024386eed8a5b5 = ai_reinforcements::reinforce_requestreinforcements(numagents, self.origin, "medium", "reinforcements", "ExtractAmbush", undefined, undefined, 1, poi::poi_findpoioriginisin(player.origin));
          return;
        }
      }
    }

    wait 1;
  }
}

function exfilplayers(players, var_b39e24994c29a086 = namespace_258bbdad74becc8::function_2656673ab5dbdb77(players, 0, 0, 0, 0)) {
  namespace_270efdbcaaeb3dab::function_7a94d3bdaf4c4656(players);

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player.extracted = 1;
    function_1bb87157810cee85([player]);
  }

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player thread onplayerexfilsuccess(var_b39e24994c29a086);
  }
}

function onplayerexfilsuccess(var_b39e24994c29a086) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(self)) {
    if(getdvarint(@ "hash_83914b051f41c82d", 1) == 1 && !br_gametypes::isfeaturedisabled(#"teamSpectate")) {
      br_spectate::migratespectators(self, undefined, 0);
    }

    thread fadetoblack();

    if(level.var_30246516d8d25d0b[self.team]) {
      self setclientomnvar("ui_dmz_extract_successful", 2);
    } else {
      fullyextracted = 1;

      foreach(player in teams::getteamdata(self.team, "players")) {
        if(!player.extracted) {
          fullyextracted = 0;
          break;
        }
      }

      if(fullyextracted) {
        level.var_30246516d8d25d0b[self.team] = 1;
        self setclientomnvar("ui_dmz_extract_successful", 2);
      } else {
        self setclientomnvar("ui_dmz_extract_successful", 1);
      }
    }

    utility::callsharedfunc(#"hash_740a260767cadaef", #"player_win");
    self.var_8ef52d653dbeb62e = 0;
    self.exfilpos = self.origin;
    self.spawnprotection = 1;
    lightarmor::setlightarmorvalue(self, 1000, undefined, 0);
    val::group_register("exfil_success", ["usability", "offhand_weapons", "killstreaks", "supers", "gesture", "weapon", "weapon_switch"]);
    val::group_set("exfil_success", 0);
    self allowmovement(0);
    self allowfire(0);
    self freezecontrols(1);
    self notify(#"successful_exfil");
    namespace_ddca46d216b096e2::function_d276eb6bb422bfee(self);
    wait 0.25;

    if(getdvarint(@ "hash_a186ff3c324cdd8e", 1) == 1) {
      if(isDefined(level.var_edb349a0183d32de[self.team])) {
        self playerlinkTo(level.var_edb349a0183d32de[self.team]);
      } else {
        br_spectate::function_e0f574e347de642f(0);
        self playerlinkTo(level.var_edb349a0183d32de[self.team]);
      }
    }

    br_gametype_dmz::function_5e153df8b89de9c7();
    function_e94f75fb46982689(self);
    thread hud_message::showsplash("callout_exfil_success");
  }

  if(isDefined(self)) {
    if(isDefined(self.exfilpos)) {
      self setOrigin(self.exfilpos);
    }

    player_utility::function_dbe5a52a6654a982();
    player_utility::function_9d378d725bb4831e("br_dmz_extract::onPlayerExfilSuccess()");
    self sethidenameplate(0);
    self disableoffhandprimaryweapons();
    self disableoffhandsecondaryweapons();
    self disableweapons();
    self disableweaponswitch();
    self setcamerathirdperson(1);
    self allowcrouch(0);
    self allowmelee(0);
    self allowjump(0);
    self allowprone(0);
    self.ignoreme = 1;
    self.plotarmor = 1;
    hud_message::showerrormessage(%"mp_br_ingame/extracted_success");
    br_dmz_inventory::snapshotinventory_extract(var_b39e24994c29a086);

    if(!isDefined(self.var_eb64e02eb122d6e2)) {
      self.var_eb64e02eb122d6e2 = 0;
    }

    totalcashvalue = self.totalcashvalue ?? 0;
    self.var_eb64e02eb122d6e2 += dead_drop::function_53746bc1fffa38f3(totalcashvalue, self, getdvarfloat(@ "hash_ce8c20ac42e3c18a", 0.75));
    var_379afc21b7daf966 = getdvarfloat(@ "hash_b733889f0b8c700", 1);
    var_6a818b2394bf207 = int(min(totalcashvalue / var_379afc21b7daf966, getdvarint(@ "hash_890df0079e1885b8", 10000)));
    self.var_28a375b9936df349 = var_6a818b2394bf207;
    flatbonus = rank::getscoreinfoxp(#"dmz_extraction_bonus");

    if(dmz_dog_tag::hasdogtag(self)) {
      flatbonus += getdvarint(@ "hash_2b3cb1f1b979a35b", 500);
    }

    points::doscoreevent(#"dmz_extraction_bonus", undefined, undefined, flatbonus + var_6a818b2394bf207, undefined, undefined, undefined, undefined, undefined, undefined, {
      #var_ef32324b503188b8: 1
    });
    level thread handleplayerexfildone(self);
    wait 1;
    br_gametype_dmz::function_8ad966643eb205e0();
  }
}

function function_15ac8da5f05653b9() {
  flatbonus = rank::getscoreinfoxp(#"dmz_extraction_bonus");

  if(dmz_dog_tag::hasdogtag(self)) {
    flatbonus += getdvarint(@ "hash_2b3cb1f1b979a35b", 500);
  }

  points::doscoreevent(#"dmz_extraction_bonus", undefined, undefined, flatbonus, undefined, undefined, undefined, undefined, undefined, undefined, {
    #var_ef32324b503188b8: 1
  });
  br_gametype_dmz::function_8ad966643eb205e0(1);
  namespace_947907a9df1b18c7::savecash(self);
}

function function_e94f75fb46982689(player) {
  current_team = "unset";

  if(isDefined(player.sessionteam)) {
    current_team = player.sessionteam;
  }

  if(isDefined(player.team)) {
    current_team = player.team;
  }

  lpconlevel = "0";

  if(isDefined(level.var_9514298721e96fad) && isDefined(level.var_9514298721e96fad.var_c1f88dc08a4f699b)) {
    lpconlevel = string(level.var_9514298721e96fad.var_c1f88dc08a4f699b);
  }

  var_b3ee3c552a41fd9e = player namespace_b89e5a196c93a093::snapshotbackpack();
  var_3bd74208532ff4af = [];
  var_ccbcd97179de61bf = player br_dmz_inventory::snapshotinventory();
  var_80332670868723c3 = [];
  stowedweapon = namespace_b89e5a196c93a093::function_3b4976a12ea5037b(player);

  if(!isDefined(stowedweapon)) {
    stowedweapon = "none";
  } else {
    stowedweapon = stowedweapon.basename;
  }

  foreach(item in var_b3ee3c552a41fd9e) {
    if(!isDefined(item.lootid)) {
      var_3bd74208532ff4af[var_3bd74208532ff4af.size] = "null";
      continue;
    }

    itemref = string(item.lootid);
    var_3bd74208532ff4af[var_3bd74208532ff4af.size] = itemref;
  }

  foreach(item in var_ccbcd97179de61bf) {
    if(isDefined(item.lootid)) {
      itemref = item.lootid;
      var_80332670868723c3[var_80332670868723c3.size] = itemref;
    }
  }

  [streak, perks] = namespace_947907a9df1b18c7::function_d697313dc15ad4e1(player);

  if(!isDefined(streak)) {
    streak = 0;
  }

  data = spawnStruct();
  data.player = player;
  data.current_team = current_team;
  data.x = player.origin[0];
  data.y = player.origin[1];
  data.z = player.origin[2];
  data.xrot = player.angles[0];
  data.yrot = player.angles[1];
  data.zrot = player.angles[2];
  data.lpconlevel = lpconlevel;
  data.matchtimeelapsed = int(game_utility_mp::getsecondspassed());
  data.extractiontype = "0";
  data.cashtotal = player.plundercount;
  data.backpackitems = var_3bd74208532ff4af;
  data.stowedweapon = stowedweapon;
  data.loadoutitems = var_80332670868723c3;
  data.mission1status = "none";
  data.mission2status = "none";
  data.mission3status = "none";
  data.newitemsunlocked = [];
  data.exfilstreak = streak;
  telemetry_utils::function_af2d366f9522f76f("callback_dmz_on_exfil", data);
}

function handleplayerexfildone(player) {
  br::updateclientmatchdata(player);
  spectatetimer = 5;
  player.var_8ef52d653dbeb62e = 1;
  wait spectatetimer;

  if(isDefined(player)) {
    if(player.inlaststand) {
      player thread laststand::exit("last_stand_self_revive");
    }

    if(player.gasmaskequipped) {
      player thread br_pickups::removegasmaskbr();
    }

    if(player.insertingarmorplate) {
      player notify(#"try_armor_cancel", "game_end");
    }

    player damage_effects::onexitdeathsdoor(0);
    player.spawnprotection = 1;
    level.skipplaybodycountsound = 1;
    player playerlogic::removefromalivecount(1, "dmzExfil");
    teams::validatealivecount("extract", player.team, player, "handlePlayerExfilDone");

    if(level.var_30246516d8d25d0b[player.team]) {
      if(isDefined(self.exfilpos)) {
        spawnpoint = spawnStruct();
        spawnpoint.origin = player.exfilpos;
        spawnpoint.angles = player.angles;
        player playerlogic::spawnintermission(spawnpoint, undefined, 0);
      } else {
        player br_spectate::spawnintermissionatplayer(player);
      }

      player.br_spectatorinitialized = 1;
      player notify(#"br_spectatorInitialized");
    } else {
      player thread br_spectate::spawnspectator();
      function_6150020dbb4c7077([player], 1);
    }

    player setclientomnvar("ui_br_squad_eliminated_active", 1);
    player setclientomnvar("ui_round_end_title", game["round_end"]["victory"]);
    player setclientomnvar("ui_round_end_reason", game["end_reason"]["objective_completed"]);
    player setclientdvar(@ "ui_opensummary", 1);
  }

  level thread br_gametype_dmz::function_f5c3fdf1885d56c6();
}

function dmz_fadetoblackforplayer(player, fadetoblack, fadetime) {
  player notify(#"start_fade_to_black");
  player endon(#"start_fade_to_black");
  player endon(#"disconnect");
  assert(!isDefined(fadetime) || fadetime >= 0, "<dev string:x196>");
  fadealpha = 0;

  if(fadetoblack) {
    fadealpha = 1;
  }

  if(!isDefined(fadetime) || fadetime == 0) {
    player setclientomnvar("ui_total_fade", fadealpha);
    return;
  }

  finalalpha = fadealpha;
  fadealpha = 0;
  fadetimecounter = int(fadetime / level.framedurationseconds);
  fadechange = 1 / fadetimecounter;

  if(!fadetoblack) {
    fadechange *= -1;
    fadealpha = 1;
  }

  while(fadetimecounter > 0) {
    fadealpha += fadechange;
    player setclientomnvar("ui_total_fade", fadealpha);
    fadetimecounter--;
    waitframe();
  }

  player setclientomnvar("ui_total_fade", finalalpha);
  player notify(#"hash_47aa9917b1b2c72b");
}

function fadetoblack() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level dmz_fadetoblackforplayer(self, 1, 0.25);
  utility::waittill_any_timeout(4, "force_spectate_done", "br_team_fully_eliminated", "br_spectatorInitialized");
  level dmz_fadetoblackforplayer(self, 0, 1);
}

function function_17678f7f9b15613() {
  self waittill(#"force_spectate_done");

  if(self.hidehudenabled) {
    utility::hidehuddisable();
  }
}

function function_2dec803197cab58d(team) {
  self endon(#"disable");
  wait level.var_6de7c03c1bcdb843;
  self setscriptablepartstate("dmz_exfil_smoke", "smoking", 1);
  self setscriptablepartstate("dmz_exfil_site", "ready", 1);

  if(isDefined(team)) {
    self.activatedteams[team] = team;
    function_e900249ca02e0db7(team, self.info);
  }
}

function function_53ad577432dc079d(ent) {
  if(isDefined(ent)) {
    if(level.var_c95df45c4cc038f9 && (!level.var_543af563e07d0248 || !level.radiation.spreading)) {
      level thread function_48664292159c1393(ent.origin);
    }

    thread function_3c6a80441ac38188(ent, undefined, undefined, self);
  }
}

function dmzexfil_shouldreinforce() {
  if(level.var_4358ce988181623a > 0) {
    currentpercentage = clamp((gettime() - level.var_e8176d346dc762f9) / level.var_4358ce988181623a, 0, 1);
    dif = level.var_c696476c7f95297d - level.var_a7d8df628c58c7ac;
    c = clamp(dif * currentpercentage + level.var_a7d8df628c58c7ac, 0, 1);
    return utility::percent_chance(c);
  } else if(level.var_4358ce988181623a == 0) {
    return utility::percent_chance(level.var_c696476c7f95297d);
  }

  return 1;
}

function function_43b04abc8d2878ab() {
  if(!isDefined(level.var_5d8294bbbe868b77)) {
    level.var_5d8294bbbe868b77 = [];
  }

  if(!isDefined(level.var_5d8294bbbe868b77[self.team])) {
    level.var_5d8294bbbe868b77[self.team] = 0;
  }

  if(level.var_5d8294bbbe868b77[self.team] >= getdvarint(@ "hash_bd34018fbf7c5375", 1)) {
    return false;
  }

  var_cb3bf324b2a67926 = sortbydistance(level.var_fcbf790d61cdee9b, self.origin);

  foreach(exfil in var_cb3bf324b2a67926) {
    if(exfil.personal || exfil.globallyvisible) {
      continue;
    }

    exfil.personal = 1;
    level.var_5d8294bbbe868b77[self.team] += 1;
    function_e464fddf839c405d(exfil, self.team);
    exfil.ent setscriptablepartstate("dmz_exfil_icon", "personal_icon");
    return true;
  }

  return false;
}

function function_e81fbae0ba82fd4f() {
  level endon(#"game_ended");

  while(!isDefined(level.var_5569afdc4b79b04a)) {
    waitframe();
  }

  if(level.mapname == "mp_ai_firefight") {
    foreach(exfil in level.var_5569afdc4b79b04a) {
      function_92c78e2d9b909f4f(exfil);
    }

    return;
  }

  while(!isDefined(level.radiation)) {
    waitframe();
  }

  while(!isDefined(level.radiation.origin)) {
    waitframe();
  }

  while(!(isDefined(level.var_f9ba6d6273c5cc67) && isDefined(level.var_f9ba6d6273c5cc67.spawndatamap))) {
    waitframe();
  }

  movetonavmesh = getdvarint(@ "hash_b4f00bd105203ec9", 1);
  level.var_88e24a878261ac6a = utility::getStructArray("dmz_hostage_exfil", "script_noteworthy");

  foreach(exfil in level.var_88e24a878261ac6a) {
    exfil.origin = (0, 0, -10) + (movetonavmesh == 1 ? br_public::droptogroundmultitrace(getclosestpointonnavmesh(exfil.origin)) : exfil.origin);
    exfil.modelname = "dmz_exfil_site_xmodel";

    if(isDefined(exfil.target)) {
      helinode = utility::getStruct(exfil.target, "targetname");

      if(isDefined(helinode)) {
        exfil.helitargetorigin = helinode.origin;
        exfil.helitargetangles = helinode.angles;
      }
    }

    if(isDefined(exfil.script_label)) {
      if(exfil.script_label == "land") {
        exfil.land = 1;
      }
    }
  }

  if(level.var_18c62ee54a9c7ab7) {
    var_fcbf790d61cdee9b = [];

    foreach(exfil in level.var_5569afdc4b79b04a) {
      var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
    }

    foreach(exfil in level.var_88e24a878261ac6a) {
      var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
    }

    foreach(exfil in level.var_dba01aa7bec3cb73) {
      var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
    }

    foreach(exfil in var_fcbf790d61cdee9b) {
      function_92c78e2d9b909f4f(exfil);
    }
  } else if(level.var_d01538164e6a98e0 != 0) {
    if(level.var_d01538164e6a98e0 < 0) {
      var_23478e649e4a0b6 = abs(level.var_d01538164e6a98e0);

      foreach(var_24bbfa24774a2da2 in level.var_e868d57dc2b67a91) {
        exfils = arrayrandomize(var_24bbfa24774a2da2);

        for(i = 0; i < var_23478e649e4a0b6; i++) {
          function_92c78e2d9b909f4f(exfils[i]);
        }
      }
    } else {
      exfils = arrayrandomize(level.var_5569afdc4b79b04a);

      if(exfils.size < level.var_d01538164e6a98e0) {
        level.var_d01538164e6a98e0 = exfils.size;
      }

      var_ef55e94d04ddf021 = spawnStruct();
      var_ef55e94d04ddf021.points = [];
      var_ef55e94d04ddf021.var_d6835ebd90e08adf = [];
      var_ef55e94d04ddf021.var_d6835ebd90e08adf[0] = [];
      var_ef55e94d04ddf021.var_d6835ebd90e08adf[1] = [];
      var_ef55e94d04ddf021.var_d6835ebd90e08adf[2] = [];
      var_ef55e94d04ddf021.var_d6835ebd90e08adf[3] = [];
      var_ef55e94d04ddf021.var_d0117078b057a72f = [];
      var_ef55e94d04ddf021.var_d0117078b057a72f[0] = [];
      var_ef55e94d04ddf021.var_d0117078b057a72f[1] = [];
      var_ef55e94d04ddf021.var_d0117078b057a72f[2] = [];
      var_ef55e94d04ddf021.var_d0117078b057a72f[3] = [];
      var_ef55e94d04ddf021.indexopen = [];
      var_fcbf790d61cdee9b = [];

      foreach(exfil in level.var_5569afdc4b79b04a) {
        var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
      }

      movetonavmesh = getdvarint(@ "hash_b4f00bd105203ec9", 1);

      foreach(exfil in level.var_88e24a878261ac6a) {
        if(!exfil.chosen) {
          exfil.origin = (0, 0, -10) + (movetonavmesh == 1 ? br_public::droptogroundmultitrace(getclosestpointonnavmesh(exfil.origin)) : exfil.origin);
          exfil.modelname = "dmz_exfil_site_xmodel";
          var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
        }
      }

      level.var_fcbf790d61cdee9b = var_fcbf790d61cdee9b;
      var_cb3bf324b2a67926 = sortbydistance(var_fcbf790d61cdee9b, level.radiation.origin);

      foreach(point in var_cb3bf324b2a67926) {
        relpos = point.origin - level.radiation.origin;
        point.relpos = relpos;
        index = (relpos[0] < 0 ? -1 : 0) + (relpos[1] < 0 ? 3 : 1);
        var_ef55e94d04ddf021.var_d6835ebd90e08adf[index][var_ef55e94d04ddf021.var_d6835ebd90e08adf[index].size] = point;
      }

      foreach(point in level.var_dba01aa7bec3cb73) {
        relpos = point.origin;
        point.relpos = relpos;
        index = (relpos[0] < 0 ? -1 : 0) + (relpos[1] < 0 ? 3 : 1);
        var_ef55e94d04ddf021.var_d0117078b057a72f[index][var_ef55e94d04ddf021.var_d0117078b057a72f[index].size] = point;
      }

      radindex = (level.radiation.origin[0] * -1 < 0 ? -1 : 0) + (level.radiation.origin[1] * -1 < 0 ? 3 : 1);

      for(i = 0; i < 4; i++) {
        if(i != radindex) {
          var_ef55e94d04ddf021.indexopen[var_ef55e94d04ddf021.indexopen.size] = i;
        }
      }

      var_ef55e94d04ddf021.indexopen = arrayrandomize(var_ef55e94d04ddf021.indexopen);
      level.var_465909675164e0aa = var_ef55e94d04ddf021.var_d0117078b057a72f[radindex][randomint(var_ef55e94d04ddf021.var_d0117078b057a72f[radindex].size)];

      if(!isDefined(level.var_465909675164e0aa)) {
        var_d00a638f4be5fd8c = sortbydistance(level.var_dba01aa7bec3cb73, level.radiation.origin);
        level.var_465909675164e0aa = var_d00a638f4be5fd8c[var_d00a638f4be5fd8c.size - 1];
      }

      level.var_b91821e0db3a3c18 = var_ef55e94d04ddf021;
      var_c74814b1f9b1ddf7 = undefined;

      if(isDefined(level.var_cc7aa90ec5700d6) && getdvarint(@ "hash_4d4f07cdde717aaf", 0)) {
        var_c74814b1f9b1ddf7 = [[level.var_cc7aa90ec5700d6]](var_cb3bf324b2a67926, level.var_dba01aa7bec3cb73, level.var_465909675164e0aa, level.var_d01538164e6a98e0, level.radiation);

        if(isDefined(var_c74814b1f9b1ddf7) && var_c74814b1f9b1ddf7.size == level.var_d01538164e6a98e0) {
          var_c74814b1f9b1ddf7 = arrayreverse(var_c74814b1f9b1ddf7);
        }
      }

      if(!isDefined(var_c74814b1f9b1ddf7)) {
        targetdist = getdvarfloat(@ "hash_d92c4387f959542c", 0.65);
        maxrandom = getdvarint(@ "hash_f24f686449931240", 2);
        mindist = getdvarint(@ "hash_5d9984a8fa843de9", 20000);
        mindist *= mindist;
        midpoint = level.radiation.origin + (level.var_465909675164e0aa.origin - level.radiation.origin) * targetdist;
        closestpoints = sortbydistance(var_cb3bf324b2a67926, midpoint);
        var_c74814b1f9b1ddf7 = [closestpoints[randomint(maxrandom)]];
        failed = 0;

        for(i = 0; i < level.var_d01538164e6a98e0 - 1; i++) {
          index = i;
          attempts = 0;
          pointfound = 0;

          while(!pointfound && attempts < var_ef55e94d04ddf021.indexopen.size) {
            while(index >= var_ef55e94d04ddf021.indexopen.size) {
              index -= var_ef55e94d04ddf021.indexopen.size;
            }

            foreach(point in var_ef55e94d04ddf021.var_d6835ebd90e08adf[var_ef55e94d04ddf021.indexopen[index]]) {
              if(distance2dsquared(point.origin, level.radiation.origin) < mindist) {
                continue;
              }

              valid = 1;

              foreach(usedpoint in var_c74814b1f9b1ddf7) {
                if(distance2dsquared(point.origin, usedpoint.origin) < mindist) {
                  valid = 0;
                  break;
                }
              }

              if(!valid) {
                continue;
              }

              var_c74814b1f9b1ddf7[var_c74814b1f9b1ddf7.size] = point;
              pointfound = 1;
              break;
            }

            index += 1;
            attempts += 1;
          }

          if(!pointfound) {
            failed += 1;
          }
        }

        if(failed > 0) {
          assertmsg("<dev string:x1ca>");

          for(i = 0; i < failed; i++) {
            var_c74814b1f9b1ddf7[var_c74814b1f9b1ddf7.size] = utility::array_random(var_cb3bf324b2a67926);
          }
        }
      }

      foreach(e in var_c74814b1f9b1ddf7) {
        function_92c78e2d9b909f4f(e);
      }

      assert(var_c74814b1f9b1ddf7.size == level.var_d01538164e6a98e0, "<dev string:x201>");
      level.var_63abf3155531a6bc = var_c74814b1f9b1ddf7[0];
    }

    timer = game_utility_mp::function_82e3606d184524fe();
    waittime = int(max(timer - level.var_5038f6d0f1a58a1, 0));

    if(waittime <= 0) {
      return;
    }

    wait waittime;
    level notify(#"hash_bb5db5112db86a0a");
    return;
  }

  level.var_979f9dbde24edcf6 = [];

  foreach(player in level.players) {
    exfils = teams::getteamdata(player.team, "exfils");

    if(isDefined(exfils) && exfils.size > 0) {
      continue;
    }

    if(level.var_fe2feff5285baba4 == 0 && level.var_82183582532028ee == 0) {
      function_83a0b4b45262d77c(player.team, "dmz_exfil_intro");
    }

    if(isDefined(player) && isDefined(level.var_5569afdc4b79b04a) && isDefined(level.var_5569afdc4b79b04a[0])) {
      exfil = level.var_5569afdc4b79b04a[0];
      maxdist = 0;
      assert(isDefined(level.teamdata[player.team]["<dev string:x23b>"]), "<dev string:x246>");

      if(isDefined(level.teamdata[player.team]["startPoint"])) {
        var_f3efc59fe1e58da3 = level.teamdata[player.team]["startPoint"].poi;
        targetpoi = undefined;
        var_3fd5e771fb025b5 = level.var_90f2e891e45980ad ? level.var_49474a7df2a8952 : level.var_5569afdc4b79b04a;

        if(level.dmznumofpoiawayexfil >= level.poi.size) {
          level.dmznumofpoiawayexfil = level.poi.size - 1;
        }

        if(level.var_a18aeb1d6e49bf3a == 0 && isDefined(var_f3efc59fe1e58da3) && isDefined(level.poi[var_f3efc59fe1e58da3]["otherPoiByDist"])) {
          targetpoi = level.poi[var_f3efc59fe1e58da3]["otherPoiByDist"][level.dmznumofpoiawayexfil];
        }

        for(i = 1; i < var_3fd5e771fb025b5.size; i++) {
          if(level.dmzsamepoiexfil == 1) {
            if(isDefined(var_f3efc59fe1e58da3) && var_3fd5e771fb025b5[i].script_poi != var_f3efc59fe1e58da3) {
              continue;
            }
          } else if(level.dmznumofpoiawayexfil != 0 && isDefined(targetpoi)) {
            if(var_3fd5e771fb025b5[i].script_poi != targetpoi) {
              continue;
            }
          }

          dist = distance2dsquared(player.origin, var_3fd5e771fb025b5[i].origin);

          if(dist > maxdist) {
            maxdist = dist;
            exfil = var_3fd5e771fb025b5[i];
          }
        }
      }

      if(getdvarint(@ "hash_7f50c115586dc8ca", -1) != -1) {
        exfil = level.var_5569afdc4b79b04a[getdvarint(@ "hash_7f50c115586dc8ca", 0)];
      }

      if(level.var_fe2feff5285baba4 || level.var_82183582532028ee != 0) {
        level.var_979f9dbde24edcf6[player.team] = exfil;
        continue;
      }

      if(level.var_14ef269f4353db33) {
        function_92c78e2d9b909f4f(exfil);
        continue;
      }

      exfil.activatedteams[player.team] = player.team;
      function_e900249ca02e0db7(player.team, exfil);

      if(getdvarint(@ "hash_f0fc10ceb2d6142c", 0) == 0) {
        if(isDefined(exfil.activatedteams) && exfil.activatedteams.size > 0) {
          function_c376b5ff922a6aa3(exfil);
          continue;
        }

        function_92c78e2d9b909f4f(exfil);
      }
    }
  }

  timer = game_utility_mp::function_82e3606d184524fe();
  waittime = int(max(timer - level.var_5038f6d0f1a58a1, 0));

  if(waittime <= 0) {
    return;
  }

  wait waittime;
  level notify(#"hash_bb5db5112db86a0a");
}

function private function_5bdb168dff69ea72() {
  wait 10;

  while(true) {
    if(getDvar(@ "hash_ec9d0bc135119057", "") != "") {
      val = getDvar(@ "hash_ec9d0bc135119057", "");
      setDvar(@ "hash_ec9d0bc135119057", "");

      if(isDefined(level.var_f2f9685f7b5d1101)) {
        foreach(exfil in level.var_f2f9685f7b5d1101) {
          function_6f117c45b0aa32af(exfil);
        }
      }

      vals = strtok(val, " ");
      movetonavmesh = getdvarint(@ "hash_b4f00bd105203ec9", 1);
      var_fcbf790d61cdee9b = [];

      if(arraycontains(vals, "hostage") && isDefined(level.var_88e24a878261ac6a)) {
        foreach(exfil in level.var_88e24a878261ac6a) {
          exfil.origin = (0, 0, -10) + (movetonavmesh == 1 ? br_public::droptogroundmultitrace(getclosestpointonnavmesh(exfil.origin)) : exfil.origin);
          exfil.modelname = "dmz_exfil_site_xmodel";
          var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
        }
      }

      if(arraycontains(vals, "normal") && isDefined(level.var_5569afdc4b79b04a)) {
        foreach(exfil in level.var_5569afdc4b79b04a) {
          var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
        }
      }

      if(arraycontains(vals, "final") && isDefined(level.var_dba01aa7bec3cb73)) {
        foreach(exfil in level.var_dba01aa7bec3cb73) {
          var_fcbf790d61cdee9b[var_fcbf790d61cdee9b.size] = exfil;
        }
      }

      foreach(exfil in var_fcbf790d61cdee9b) {
        function_92c78e2d9b909f4f(exfil);
      }
    }

    if(getdvarint(@ "hash_a48fc6794f79a816", 0) == 1) {
      player = level.players[0];
      activitystruct = spawnStruct();
      activitystruct.script_poi = arrayrandomize(level.poi)[0];
      player.brmissionscompleted++;
      player setclientomnvar("ui_dmz_missions_completed", player.brmissionscompleted);
      function_fc75fca8fd97260a(player.team, activitystruct);
      wait 4;
    }

    if(getdvarint(@ "hash_dfbc149f9d4e85bf", 0) == 1) {
      foreach(player in level.players) {
        player dodamage(999999, player.origin, player, undefined, "MOD_TRIGGER_HURT", "danger_circle_br");
      }

      setDvar(@ "hash_dfbc149f9d4e85bf", 0);
    }

    wait 1;
  }
}

function function_fc75fca8fd97260a(team, activity) {
  level.var_402fc61a2e5b565b[team]++;

  if(level.dmzradiationstart) {
    return;
  }

  if(level.var_b29d3275a2ffc08f) {
    if(level.var_402fc61a2e5b565b[team] % level.var_b29d3275a2ffc08f != 0) {
      return;
    }

    if(level.var_90f2e891e45980ad) {
      var_5575aeabda31d314 = level.var_49474a7df2a8952[0];

      foreach(exfil in level.var_49474a7df2a8952) {
        if(!isDefined(exfil.activatedteams[team])) {
          if(exfil.activatedteams.size > level.var_7223d0e4908bd934) {
            var_5575aeabda31d314 = exfil;
            continue;
          }

          if(level.var_7a5f329a74e3e3d9 && isDefined(level.teamdata[team]["startPoint"].script_poi) && exfil.script_poi == level.teamdata[team]["startPoint"].script_poi) {
            continue;
          }

          level thread function_f30df5ac10624404(exfil, team);
          return;
        }
      }

      if(isDefined(var_5575aeabda31d314)) {
        level.var_7223d0e4908bd934 += 1;
        level thread function_f30df5ac10624404(var_5575aeabda31d314, team);
      }

      return;
    } else {
      players = teams::getfriendlyplayers(team, 1);
      poi = activity.script_poi ?? poi::poi_findpoioriginisin(players[0].origin);
      exfil = function_ebffa521e2494445(team, activity.script_poi);

      if(isDefined(exfil)) {
        level thread function_f30df5ac10624404(exfil, team);
        return;
      }
    }
  }

  if(level.var_402fc61a2e5b565b[team] != level.var_fe2feff5285baba4) {
    return;
  }

  level thread function_70afcb0d663120c0(team);
}

function function_f30df5ac10624404(exfil, team) {
  wait 4;
  exfil.activatedteams[team] = team;
  function_e900249ca02e0db7(team, exfil);
  players = teams::getfriendlyplayers(team, 1);
  br_gametype_dmz::showdmzsplash("dmz_exfil_ready", players, exfil.script_poi);

  if(getdvarint(@ "hash_f0fc10ceb2d6142c", 0) == 0) {
    if(isDefined(exfil.activatedteams) && exfil.activatedteams.size > 0) {
      function_c376b5ff922a6aa3(exfil);
      return;
    }

    function_92c78e2d9b909f4f(exfil);
  }
}

function function_70afcb0d663120c0(team) {
  wait 4;
  exfil = level.var_979f9dbde24edcf6[team];
  exfil.activatedteams[team] = team;
  function_e900249ca02e0db7(team, exfil);
  players = teams::getfriendlyplayers(team, 1);
  br_gametype_dmz::showdmzsplash("dmz_exfil_ready", players, exfil.script_poi);
  dialog::leaderdialog("dmz_contract_complete_2", team);

  if(getdvarint(@ "hash_f0fc10ceb2d6142c", 0) == 0) {
    if(isDefined(exfil.activatedteams) && exfil.activatedteams.size > 0) {
      function_c376b5ff922a6aa3(exfil);
      return;
    }

    function_92c78e2d9b909f4f(exfil);
  }
}

function function_ebffa521e2494445(team, poi) {
  newinfo = undefined;

  if(!isDefined(level.var_e868d57dc2b67a91[poi])) {
    return;
  }

  foreach(exfil in level.var_e868d57dc2b67a91[poi]) {
    if(exfil.activatedteams.size == 0 || level.var_5490e302b357c211) {
      newinfo = exfil;
    }

    if(isDefined(exfil.activatedteams[team])) {
      return;
    }
  }

  return newinfo;
}

function function_d8d5e9e6077a8c2a(player) {
  player function_5167894d8bec718c(undefined, &"killstreaks/air_space_too_crowded");
}

function function_6b016a5cd7600374(players, poi, finalexfil) {
  if(finalexfil) {
    br_gametype_dmz::showdmzsplash("dmz_exfil_inbound_final", players, poi);
    return;
  }

  br_gametype_dmz::showdmzsplash("dmz_exfil_inbound", players, poi);
}

function function_1a4092b955e7feff(players, finalexfil) {
  function_3a782115a775fbd7("dmz_exfil_start", players, finalexfil, "dmz_exfil_start_classic");

  foreach(player in players) {
    if(isPlayer(player)) {
      player.var_646195396fad84ff = 1;
    }
  }
}

function function_6952b8a447d51466(players, team, finalexfil, ent, waittimer) {
  if(!finalexfil) {
    if(gamelogic_mp::gettimeremaining() / 1000 < 30 + level.var_359ce85a01f56694 || br_dmz_radiation::function_ab7a4adeb9f8baa3()) {
      function_83a0b4b45262d77c(team, "dmz_exfil_pilot_called_gas");
    } else {
      function_83a0b4b45262d77c(team, "dmz_exfil_pilot_called_default");
    }
  }

  if(waittimer >= 45) {
    waittimer -= 30;
    wait waittimer;
    dmzexfil_playdialog("dmz_exfil_pilot_called_30out", players);
    waittimer = 30;
  }

  if(waittimer >= 30) {
    waittimer -= 15;
    wait waittimer;
    dmzexfil_playdialog("dmz_exfil_pilot_called_15out", players);
    waittimer = 15;
  }

  wait waittimer;

  if(!isDefined(ent) || ent.disabled) {
    return;
  }

  dmzexfil_playdialog("dmz_exfil_pilot_called_close", players);
}

function function_e468fe9aab779571(players, heli) {
  if(isDefined(heli.gasmasks)) {
    dmzexfil_playdialog("dmz_exfil_pilot_called_masks", players);
    return;
  }

  dmzexfil_playdialog("dmz_exfil_pilot_called_touchdown", players);
}

function function_ffed99335c722a94(players, finalexfil) {
  if(finalexfil) {
    dmzexfil_playdialog("dmz_exfil_pilot_called_final_leaving", players);
  }
}

function function_24e469b3972069a8(players) {
  dmzexfil_playdialog("dmz_exfil_pilot_called_final_warning", players);
}

function function_ae49c9adb27c82ce() {
  if(!isDefined(self)) {
    assertmsg("<dev string:x299>");
    return;
  }

  if(!isDefined(self.team)) {
    assertmsg("<dev string:x2ea>");
    return;
  }

  function_83a0b4b45262d77c(self.team, "dmz_exfil_pilot_called_shortcut");
}

function function_ff2c48ed32397237(heli) {
  if(gamelogic_mp::gettimeremaining() / 1000 < 30 || br_dmz_radiation::function_ab7a4adeb9f8baa3()) {
    var_7a152023a27184c3 = heli.angles + (0, -90, -18);
    var_b9d649f53f364699 = [(33, 40, -198), (-15, 40, -198), (-58, 40, -198), (-105, 40, -198)];

    foreach(offset in var_b9d649f53f364699) {
      relativeoffset = rotatevector(offset, heli.angles);
      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(heli.origin + relativeoffset, var_7a152023a27184c3);
      gasmask = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_equip_gasmask", 108, spawnoptions);
      gasmask utility::scriptable_setparententity(heli, offset);
    }
  }
}

function function_f95664a1c2c37f73(players, finalexfil) {}

function function_443941cb64e3a118(players) {
  foreach(player in players) {
    if(isPlayer(player) && !player.extracted) {
      player.var_646195396fad84ff = undefined;
      player notify(#"hash_965975ef98a0b221");
      function_6150020dbb4c7077([player], 2);
    }
  }
}

function function_e8530fd82c46cbe7(players, finalexfil) {
  function_3a782115a775fbd7("dmz_exfil_start", players, finalexfil, "dmz_exfil_start_classic");

  foreach(player in players) {
    thread function_58f2728b9c7d5d2f(player);
  }
}

function function_d688f2ea7c209e0a(players) {}

function function_1bb87157810cee85(players) {
  function_3a782115a775fbd7("dmz_exfil_end", players);
  function_b3a0b0d0ec1d8e14(players, 4);
}

function function_af200e33d843d3a2(players) {
  function_3a782115a775fbd7("dmz_exfil_manual", players);
  function_b3a0b0d0ec1d8e14(players, 4);
}

function function_58f2728b9c7d5d2f(player) {
  player notify(#"hash_965975ef98a0b221");
  player endon(#"hash_965975ef98a0b221");
  player waittill(#"hash_4809b43e8fb8bf84");

  if(player.extracted) {
    return;
  }

  function_6150020dbb4c7077([player], 1);
  function_3a782115a775fbd7("dmz_exfil_abort", [player]);
}

function function_39abc13345734b18(ent, playersleft) {
  if(level.var_f0977b6e9593b81f && playersleft) {
    ent.info.used = 1;
    ent delete();
    return;
  }
}

function function_3c6a80441ac38188(ent, part, state, player, waittime, var_4e318ede2873b206, finalexfil) {
  namespace_258bbdad74becc8::function_1bb3c6e05245b596(ent, part, state, player, waittime, var_4e318ede2873b206, finalexfil);
}

function function_a227cba369fcd5b9() {
  self endon(#"death_or_disconnect");
  pickups::playerplaygestureweaponanim("iw8_ges_plyr_plunder_smoke", 1.867);
}

function function_5167894d8bec718c(weaponobject, localizedstring) {
  self iprintlnbold(localizedstring);
  self playlocalsound("fly_pickup_deny");

  if(isDefined(weaponobject)) {
    ammo = self getweaponammoclip(weaponobject);
    self setweaponammoclip(weaponobject, ammo + 1);
  }
}

function callback_vehicledamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, partname, eventid) {
  if(isDefined(attacker)) {
    if(isDefined(attacker.owner)) {
      attacker = attacker.owner;
    }
  }

  if(level.var_573719d6a9716fc4) {
    return;
  }

  if((attacker == self || isDefined(attacker.pers) && attacker.pers["team"] == self.team && !level.friendlyfire && level.teambased) && attacker != self.owner) {
    return;
  }

  if(self.health <= 0) {
    return;
  }

  damage = killstreak::getmodifiedantikillstreakdamage(attacker, objweapon, meansofdeath, damage, self.maxhealth, 3, 4, 5);
  killstreaks::killstreakhit(attacker, objweapon, self, meansofdeath, damage);
  attacker damagefeedback::updatedamagefeedback("");

  if(self.health - damage <= 900 && !self.smoking) {
    self.smoking = 1;
  }

  self vehicle_finishdamage(inflictor, attacker, damage, dflags, meansofdeath, objweapon, point, dir, hitloc, timeoffset, modelindex, #"tag_origin", partname);
}

function dmzexfil_playdialog(dialog, players) {
  soundname = game["dialog"][dialog];

  foreach(player in players) {
    if(player::isreallyalive(player)) {
      player queuedialogforplayer(#"queue1", soundname, dialog, 2);
    }
  }
}

function function_6f653744f33e2628(dialog) {
  soundname = game["dialog"][dialog];

  foreach(player in level.players) {
    if(!isbot(player) && player::isreallyalive(player)) {
      player queuedialogforplayer(#"queue1", soundname, dialog, 2);
    }
  }
}

function function_83a0b4b45262d77c(teamname, dialog) {
  soundname = game["dialog"][dialog];

  foreach(teammember in teams::getteamdata(teamname, "players")) {
    if(player::isreallyalive(teammember)) {
      teammember queuedialogforplayer(#"queue1", soundname, dialog, 2);
    }
  }
}

function function_dbecc504293f9e50(instance, part, state, player, bautouse, usestring) {
  if(!(isDefined(instance) && isDefined(player))) {
    return;
  }

  player thread function_53ad577432dc079d(instance.entity);
  instance setscriptablepartstate("dmz_exfil_site", "standby");
}

function function_3a782115a775fbd7(music, var_4ad8e3ee5793e87c, var_da4f9c50ac9d819e, var_a9cd7414d9ab7419) {
  musicstate = audio_utility::function_d4d265f3dcd0a13c(music);
  var_845a3ad27c199c21 = audio_utility::function_d4d265f3dcd0a13c(var_a9cd7414d9ab7419);

  if(isarray(var_4ad8e3ee5793e87c)) {
    players = var_4ad8e3ee5793e87c;
    audio_utility::function_6a0ed3b9fb942369(players, musicstate, undefined, undefined, var_845a3ad27c199c21);
    return;
  }

  if(isstring(var_4ad8e3ee5793e87c)) {
    team = var_4ad8e3ee5793e87c;
    audio_utility::function_bbf712dc44d33e6c(team, musicstate, undefined, var_845a3ad27c199c21);
  }
}

function function_b3a0b0d0ec1d8e14(players, fadetime) {
  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player setsoundsubmix("iw9_mp_dmz_exfil_fadeout", fadetime);
    player.var_a367d2c471f89d37 = 1;
  }

  overlord::function_887cf4f7cba8cfa8(players, "exfil_fadeout", 120);
}

function function_6150020dbb4c7077(players, fadetime) {
  foreach(player in players) {
    player clearsoundsubmix("iw9_mp_dmz_exfil_fadeout", fadetime);
    player.var_a367d2c471f89d37 = undefined;
  }

  overlord::function_ec9b8fd48f81a9e7(players, "exfil_fadeout");
}

function function_e900249ca02e0db7(team, var_b39e24994c29a086) {
  var_df36367715a20af9 = arraycombine(teams::getteamdata(team, "exfils"), [var_b39e24994c29a086]);
  teams::setteamdata(team, "exfils", var_df36367715a20af9);

  namespace_7d364f5c25c0e483::function_da3c97d1c3fcb277("<dev string:x33f>", team, undefined, undefined, undefined, undefined, var_b39e24994c29a086.script_poi, var_b39e24994c29a086.origin);
}