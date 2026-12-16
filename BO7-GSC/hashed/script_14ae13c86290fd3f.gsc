/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14ae13c86290fd3f.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_2bf5529af94c9a0;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_3d91366b290e8832;
#using script_407972ed40797fe5;
#using script_4270f9a42eb76d6f;
#using script_49e4a4c208f44b76;
#using script_4ce55cfc81c444ad;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using script_678806a161fee2b3;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\anim;

#namespace namespace_c2c41d228842ac73;

function init() {
  level.var_a3bf8eb31b920fc1 = {};
  level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34 = utility::getStructArray("podium_playerpos");
  level.var_a3bf8eb31b920fc1.var_67d83e7ff7837521 = utility::getStructArray("podium_zombie_spot");
  level.var_a3bf8eb31b920fc1.props = utility::getStructArray("podium_prop");
  level.var_a3bf8eb31b920fc1.camera = utility::getStruct("podium_camera_shot3");
  level.var_a3bf8eb31b920fc1.var_afbb3850a76dde4d = utility::getStruct("podium_gem_spot");
  level.var_a3bf8eb31b920fc1.var_3fa3c2e82dcf4410 = utility::getStruct("podium_stuned_papaback");
  function_2ff96ed716f6d009();
  initsound();
  function_12e6a4fc9bdbd587();
  level.var_a3bf8eb31b920fc1.var_1e5103b2cc189907 = [];

  for(var_509cca96c01e3313 = 0; true; var_509cca96c01e3313++) {
    shot = utility::getStruct("podium_camera_shot" + var_509cca96c01e3313);

    if(!isDefined(shot)) {
      break;
    }

    args = strtok(shot.script_parameters, ";");
    assert(args.size >= 4);
    shot.var_c6db5c05a5f1e16e = float(args[0]);
    shot.var_9b703e3ad83159ff = float(args[1]);
    shot.var_3b388b4a90360b19 = float(args[2]);
    shot.var_4cd5f3a8cff8be9 = int(args[3]);

    if(isDefined(shot.target)) {
      shot.targetstruct = utility::getStruct(shot.target, "targetname");
    }

    level.var_a3bf8eb31b920fc1.var_1e5103b2cc189907[level.var_a3bf8eb31b920fc1.var_1e5103b2cc189907.size] = shot;
  }
}

#using_animtree("script_model");

function function_12e6a4fc9bdbd587() {
  level.scr_animtree["ztron_podium"] = #animtree;
  level.scr_anim["ztron_podium"]["ph_parade_un_cheering_01"] = % ph_parade_un_cheering_01;
  level.scr_eventanim["ztron_podium"]["ph_parade_un_cheering_01"] = % "ph_parade_un_cheering_01";
  level.scr_anim["ztron_podium"]["jlr_patrol_victory_celebrate03"] = % jlr_patrol_victory_celebrate03;
  level.scr_eventanim["ztron_podium"]["jlr_patrol_victory_celebrate03"] = % "jlr_patrol_victory_celebrate03";
  level.scr_anim["ztron_podium"]["jlr_patrol_victory_celebrate04"] = % jlr_patrol_victory_celebrate04;
  level.scr_eventanim["ztron_podium"]["jlr_patrol_victory_celebrate04"] = % "jlr_patrol_victory_celebrate04";
  level.scr_anim["ztron_podium"]["jlr_patrol_victory_celebrate02"] = % jlr_patrol_victory_celebrate02;
  level.scr_eventanim["ztron_podium"]["jlr_patrol_victory_celebrate02"] = % "jlr_patrol_victory_celebrate02";
  level.scr_anim["ztron_podium"]["jlr_patrol_victory_celebrate01"] = % jlr_patrol_victory_celebrate01;
  level.scr_eventanim["ztron_podium"]["jlr_patrol_victory_celebrate01"] = % "jlr_patrol_victory_celebrate01";
  level.scr_anim["ztron_podium"]["shipcrib_lounge_sit_idle_02"] = % shipcrib_lounge_sit_idle_02;
  level.scr_eventanim["ztron_podium"]["shipcrib_lounge_sit_idle_02"] = % "shipcrib_lounge_sit_idle_02";
}

function function_bbe511f24bd5a8da(var_334b9a11b47a8c07) {
  text = "podium_skit_4th_line1";

  if(var_334b9a11b47a8c07.size > 0) {
    randomindex = randomint(var_334b9a11b47a8c07.size);
    text = var_334b9a11b47a8c07[randomindex];
    var_334b9a11b47a8c07[randomindex] = undefined;
    function_cdc669dbc8ea2101(var_334b9a11b47a8c07);
  }

  return text;
}

function function_2ff96ed716f6d009() {
  level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc = [];
  level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc[level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc.size] = #"hash_e6daf99955714a13";
  level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc[level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc.size] = #"hash_e6dafb9955714d79";
  level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc[level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc.size] = #"hash_e6dafc9955714f2c";
  level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc[level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc.size] = #"hash_e6dafe9955715292";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346 = [];
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6daf99955714a13";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6dafb9955714d79";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6dafc9955714f2c";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6dafe9955715292";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6dafa9955714bc6";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_b7603f8c2f80f460";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6dafd99557150df";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6daff9955715445";
  level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346[level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346.size] = #"hash_e6db0099557155f8";
  level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113 = [];
  level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113[level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113.size] = #"hash_1661053646456d6f";
  level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113[level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113.size] = #"hash_1661063646456f22";
  level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113[level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113.size] = #"hash_16610736464570d5";
  level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113[level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113.size] = #"hash_16610036464564f0";
  level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113[level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113.size] = #"hash_16610136464566a3";
  level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0 = [];
  level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0[level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0.size] = #"hash_8099234a5c38b02c";
  level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0[level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0.size] = #"hash_8099264a5c38b545";
  level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0[level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0.size] = #"hash_8099254a5c38b392";
  level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0[level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0.size] = #"hash_8099204a5c38ab13";
  level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45 = [];
  level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45[level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45.size] = #"hash_22004919889d36bb";
  level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45[level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45.size] = #"hash_22004a19889d386e";
  level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45[level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45.size] = #"hash_22004b19889d3a21";
  level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45[level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45.size] = #"hash_22004c19889d3bd4";
  level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45[level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45.size] = #"hash_22004d19889d3d87";
  level.var_a3bf8eb31b920fc1.papaback = [];
  level.var_a3bf8eb31b920fc1.papaback[level.var_a3bf8eb31b920fc1.papaback.size] = #"hash_b933bf4412fdecb8";
  level.var_a3bf8eb31b920fc1.papaback[level.var_a3bf8eb31b920fc1.papaback.size] = #"hash_b933c24412fdf1d1";
  level.var_a3bf8eb31b920fc1.papaback[level.var_a3bf8eb31b920fc1.papaback.size] = #"hash_b933c14412fdf01e";
  level.var_a3bf8eb31b920fc1.papaback[level.var_a3bf8eb31b920fc1.papaback.size] = #"hash_b933c44412fdf537";
  level.var_a3bf8eb31b920fc1.papaback[level.var_a3bf8eb31b920fc1.papaback.size] = #"hash_b933c34412fdf384";
  level.var_a3bf8eb31b920fc1.papaback[level.var_a3bf8eb31b920fc1.papaback.size] = #"hash_b933c64412fdf89d";
  level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769 = [];
  level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769[level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769.size] = #"hash_11fa630c821c1976";
  level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769[level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769.size] = #"hash_e745ef4e8814f665";
  level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769[level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769.size] = #"hash_a7a478b3b7712802";
}

function initsound() {
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_podium_postg_intro", "uin_potg_intro");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_podium_raygun_fire", "evt_ztron_outro_raygun_fire");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_podium_raygun_impact", "evt_ztron_outro_raygun_impact");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_outro_gem_shower", "evt_ztron_outro_gem_shower");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_ai_silverback_vocal_roar_short", "zmb_ztron_ai_silverback_vocal_roar_short");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_outro_mamaback_takeoff", "evt_ztron_outro_mamaback_takeoff");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_outro_mamaback_land", "evt_ztron_outro_mamaback_land");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_outro_mamaback_land_last", "evt_ztron_outro_mamaback_land_last");
}

function function_b2c66142e7cc2971(var_1d10db24608c4ac9) {
  foreach(player in level.players) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_podium_postg_intro", undefined, player);
    level thread game_utility::fadetoblackforplayer(player, var_1d10db24608c4ac9, 0.5);
  }

  wait 0.5;
}

function function_e42b15566a3a043a(var_34d18399157da935) {
  foreach(player in level.players) {
    player utility::function_bed40b09860f8227(var_34d18399157da935);
  }
}

function sortbyscore(lhs, rhs) {
  return lhs.ztron.score.points > rhs.ztron.score.points;
}

function podiumScene(var_874eefd9958c8b42 = 0) {
  level endon(#"request_end_game_again");
  level.var_a3bf8eb31b920fc1.var_874eefd9958c8b42 = var_874eefd9958c8b42;
  setomnvarforallclients("ui_ztron_player_in_podium", 1);
  wait 1;
  laststate = namespace_609fd939f61b7ae1::function_6cacd29a4f2b9588(4);
  namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "podiumScene");
  level.ztron.var_6cfa99f2d797699d = 1;

  foreach(player in level.players) {
    player notify(#"game_over_podium_scene");

    if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
      player thread streamhint::playerstreamhintlocation(level.var_a3bf8eb31b920fc1.camera.origin);
    }

    player.ztron.var_6cfa99f2d797699d = 1;
    player namespace_a9612201fa22447e::function_545666b11d318ade(2);
    player val::set("ztron_cutscene", "show_hud", 0);
    player lerpfovscalefactor(0, 0);
    player status_effects::function_4306f85454d862ba();
  }

  namespace_a9612201fa22447e::function_ce7fbecb1ea8d56f();

  if(!var_874eefd9958c8b42) {
    function_b2c66142e7cc2971(1);
  }

  function_e42b15566a3a043a(1);
  level thread namespace_52aba2f352ef9408::function_9fc51a12002e4f4f(1);
  namespace_fc6a66b92e03bbb8::function_118f675e6049a8e0();
  namespace_fc6a66b92e03bbb8::function_7a2117987200404f(2);
  level thread namespace_8917829bec39bfe7::function_e0e05f88577eca1f();

  foreach(prop in level.var_a3bf8eb31b920fc1.props) {
    assert(!isDefined(prop.scriptmodel));
    prop.scriptmodel = spawn("script_model", prop.origin);
    prop.scriptmodel setModel(prop.script_label);
    prop.scriptmodel.angles = prop.angles;
  }

  foreach(guy in level.var_a3bf8eb31b920fc1.var_67d83e7ff7837521) {
    assert(!isDefined(guy.scriptmodel));
    guy.scriptmodel = spawn("script_model", guy.origin);
    guy.scriptmodel setModel("c_t10_zmb_zod_zombie_01_dancing");
    guy.scriptmodel.angles = guy.angles;
    var_ff1e7874dbab005e = 0;

    if(isDefined(guy.script_parameters)) {
      toks = strtok(guy.script_parameters, ";");

      if(toks.size > 0) {
        var_ff1e7874dbab005e = int(toks[0]);
      }
    }

    var_78aad759af5afd51 = spawn("script_model", guy.origin);
    var_78aad759af5afd51 setModel("c_t10_zmb_zod_zombie_head_dancing");
    var_78aad759af5afd51 linkTo(guy.scriptmodel, "j_neck", (-9, 1, 0), (0, 0, 0));
    guy.scriptmodel.var_78aad759af5afd51 = var_78aad759af5afd51;
    guy.scriptmodel.ztron = spawnStruct();
    guy.scriptmodel thread function_b2fd4a09396c69bb(guy.script_int, var_ff1e7874dbab005e);
  }

  if(getdvarint(@ "hash_1de29596e4d6da8f") == 1) {
    foreach(player in level.players) {
      sortedplayers[0] = player;
      sortedplayers[1] = player;
      sortedplayers[2] = player;
      sortedplayers[3] = player;
      break;
    }
  } else {
    sortedplayers = arraysort(level.players, undefined, &sortbyscore);
  }

  if(level.var_a3bf8eb31b920fc1.var_874eefd9958c8b42) {
    level thread function_637a13b7bc85c383();
  }

  winner = sortedplayers[0];
  wait 2;
  level.var_a3bf8eb31b920fc1.var_abd9a155f1358c78 = [];

  foreach(spot in level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34) {
    idx = int(spot.script_noteworthy) - 1;

    if(idx < sortedplayers.size) {
      player = sortedplayers[idx];

      if(!isDefined(player)) {
        continue;
      }

      player player::updatesessionstate("playing");
      player setOrigin(spot.origin);
      player setplayerangles(spot.angles);
      player.deathspectatepos = spot.origin;
      player thread function_76907cd47eb60cf1(idx);
      spot.var_b00d9832659ab771 = player;
    }
  }

  var_fe31e421dc7c04ed = spawn("script_model", (0, 0, 0));
  var_fe31e421dc7c04ed setModel("tag_origin");

  foreach(player in level.players) {
    player namespace_50e888b3bf11cfc3::function_809a93d6e1ad8a5c(0);
    player cameralinkTo(var_fe31e421dc7c04ed, "tag_origin", 1, 1);
    player notify(#"outro_start");
  }

  wait 1;
  namespace_a9612201fa22447e::function_ed63f265289260bb();
  var_fe31e421dc7c04ed thread function_9d63227532f3e3dc();
  level thread function_5251ea32a88aaa5b(winner);
  level thread function_42a2a0e641ada072();
  level thread function_ba7ffb8186403432();
  level thread function_fda9f39980eca8bd();
  wait 2;
  level notify(#"hash_b25409ae06db4c42");
  level notify(#"hash_a38d7b771f4f5445");
  level utility::waittill_any_timeout(60.2, "podium_abort");
  function_b2c66142e7cc2971(1);
  wait 1;
  level notify(#"podiumCleanUp");

  foreach(prop in level.var_a3bf8eb31b920fc1.props) {
    assert(isDefined(prop.scriptmodel));
    prop.scriptmodel delete();
    prop.scriptmodel = undefined;
  }

  foreach(spot in level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34) {
    if(isDefined(spot.chicken)) {
      spot.chicken delete();
      spot.chicken = undefined;
    }
  }

  foreach(guy in level.var_a3bf8eb31b920fc1.var_67d83e7ff7837521) {
    if(isDefined(guy.scriptmodel.var_78aad759af5afd51)) {
      guy.scriptmodel.var_78aad759af5afd51 delete();
      guy.scriptmodel.var_78aad759af5afd51 = undefined;
    }

    if(isDefined(guy.scriptmodel)) {
      guy.scriptmodel delete();
      guy.scriptmodel = undefined;
    }
  }

  foreach(var_840b3ea9b6567e49 in level.var_a3bf8eb31b920fc1.var_385c146025fb58d3) {
    thread namespace_bf36a39c10a995db::function_80170eb99c373718(var_840b3ea9b6567e49);
  }

  foreach(player in level.players) {
    player cameraunlink();
    player namespace_50e888b3bf11cfc3::function_809a93d6e1ad8a5c(1);
    player player::updatesessionstate("spectator");
    level thread game_utility::fadetoblackforplayerkeepui(player, 1, 0.6);
    player val::reset("ztron_cutscene", "show_hud");
  }

  function_e42b15566a3a043a(1);
  var_fe31e421dc7c04ed delete();
  wait 0.6;
  setomnvarforallclients("post_game_state", 8);
  wait 0.6;
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("game_over", namespace_609fd939f61b7ae1::function_d0ec00d4cc5debc7());
  function_b2c66142e7cc2971(0);
  namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "gameOver");
  wait 3;
  namespace_609fd939f61b7ae1::function_6cacd29a4f2b9588(laststate);
  setomnvarforallclients("ui_ztron_player_in_podium", 0);
  level notify(#"podiumalldone");
}

function function_9d63227532f3e3dc() {
  level endon(#"ztron_game_is_over");
  self endon(#"entitydeleted");
  var_59ffab16431f9610 = 1;

  foreach(shot in level.var_a3bf8eb31b920fc1.var_1e5103b2cc189907) {
    var_2f34fb95c2c957a8 = distance(self.origin, shot.origin);

    if(var_2f34fb95c2c957a8 > 1) {
      var_26c068028ca311d4 = 1;
    }

    if(var_26c068028ca311d4 && !var_59ffab16431f9610) {
      function_b2c66142e7cc2971(1);
    }

    self.origin = shot.origin;
    self.angles = shot.angles;

    if(var_26c068028ca311d4) {
      function_b2c66142e7cc2971(0);
    }

    if(shot.var_c6db5c05a5f1e16e > 0) {
      wait shot.var_c6db5c05a5f1e16e;
    }

    traveltime = shot.var_9b703e3ad83159ff;

    if(shot.var_3b388b4a90360b19 == 0) {
      traveltime -= 0.5;
    }

    if(isDefined(shot.targetstruct)) {
      self moveTo(shot.targetstruct.origin, shot.var_9b703e3ad83159ff);
      self rotateTo(shot.targetstruct.angles, shot.var_9b703e3ad83159ff);
    }

    wait traveltime;

    if(shot.var_3b388b4a90360b19 > 0) {
      wait shot.var_3b388b4a90360b19;
    }

    var_59ffab16431f9610 = 0;
    var_26c068028ca311d4 = 0;
  }
}

function create_player_rig(animname, spawnpos, spawnang) {
  self.animname = animname;

  if(!isDefined(spawnpos)) {
    spawnpos = (0, 0, 0);
  }

  if(!isDefined(spawnang)) {
    spawnang = (0, 0, 0);
  }

  self function_e19ccf4da1a61ba7(spawnpos);
  player_rig = spawn("script_arms", self.origin, 0, 0, self);
  self.player_rig = player_rig;
  player_rig.origin = spawnpos;
  player_rig.angles = spawnang;
  player_rig.player = self;
  player_rig hide(1);
  player_rig.animname = animname;
  player_rig useanimtree(#animtree);
  player_rig.updatedversion = 1;
  self playerlinktoabsolute(player_rig, "tag_player");
}

function function_76907cd47eb60cf1(idx) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  angles = self.angles;
  origin = self.origin;
  myanim = [];

  switch (idx) {
    case 0:
      myanim[0] = ["ph_parade_un_cheering_01", getanimlength(%ph_parade_un_cheering_01)];
      myanim[1] = ["jlr_patrol_victory_celebrate03", getanimlength(%jlr_patrol_victory_celebrate03)];
      myanim[2] = ["jlr_patrol_victory_celebrate04", getanimlength(%jlr_patrol_victory_celebrate04)];
      var_8875e5294e2d509f = 43;
      break;
    case 1:
      myanim[0] = ["jlr_patrol_victory_celebrate02", getanimlength(%jlr_patrol_victory_celebrate02)];
      var_8875e5294e2d509f = 44;
      break;
    case 2:
      myanim[0] = ["jlr_patrol_victory_celebrate01", getanimlength(%jlr_patrol_victory_celebrate01)];
      var_8875e5294e2d509f = 45;
      break;
    case 3:
      myanim[0] = ["shipcrib_lounge_sit_idle_02", getanimlength(%shipcrib_lounge_sit_idle_02)];
      var_8875e5294e2d509f = 46;
      break;
  }

  thread function_5337f99a4f5d9abb(var_8875e5294e2d509f, idx);

  if(!isDefined(self.player_rig)) {
    create_player_rig("ztron_podium", self.origin, self.angles);
  }

  animstruct = spawnStruct();
  animstruct.origin = self.origin;
  animstruct.angles = self.angles;
  self.ztron.var_a356d3eaafb671a6 = animstruct;
  var_32f98140eca3cc5d = undefined;
  randomindex = 0;
  waitframe();
  weapon = self getcurrentprimaryweapon();

  if(isweapon(weapon) && !isnullweapon(weapon)) {
    inventory_utility::_takeweapon(weapon);
  }

  while(true) {
    self.angles = angles;
    self.origin = origin;

    if(var_32f98140eca3cc5d) {
      randomindex = randomint(myanim.size);
    } else if(randomindex >= myanim.size) {
      randomindex = 0;
    }

    var_85736400fadeac33 = myanim[randomindex];
    randomindex += 1;
    self.ztron.var_a356d3eaafb671a6 thread anim_mp::anim_player_solo(self, self.player_rig, var_85736400fadeac33[0]);
    wait var_85736400fadeac33[1];
  }
}

function function_5337f99a4f5d9abb(var_4f31dbacaac87752, idx) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  level waittill(#"hash_b25409ae06db4c42");

  switch (idx) {
    case 0:
      thread function_aac350187dec08a4(var_4f31dbacaac87752);
      break;
    case 1:
      thread function_10245ab56f5d0694(var_4f31dbacaac87752);
      break;
    case 2:
      thread function_7693f4f60a9d844d(var_4f31dbacaac87752);
      break;
    case 3:
      thread function_934714d53a43871c(var_4f31dbacaac87752);
      break;
    default:
      assert(0);
      break;
  }
}

function function_aac350187dec08a4(var_4f31dbacaac87752) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"podium_player_name", 0, 0, [self.sessionuimemberindex]);
  wait 1;
  level notify(#"hash_3a5e52bbc39e1c91");
  wait 2;
  level utility::waittill_any_timeout(7, "ztron_podium_showPlaces");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_74e5f62c3f6e4224", 0, 0);
  wait 1;
  namespace_2dd658552b1714b4::function_927bb94feca983e8(#"hash_df82f4396736d284", 0, 0);
  wait 14;
  var_faafa81d8dbadcbc = level.players.size > 1 ? level.var_a3bf8eb31b920fc1.var_5ae2ec7493d09346 : level.var_a3bf8eb31b920fc1.var_6e87a8cd6610b4bc;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(var_faafa81d8dbadcbc);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 4;
  level notify(#"gem_drop");
  level notify(#"hash_158aa14943ef7405");
  wait 2;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(var_faafa81d8dbadcbc);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 4;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(var_faafa81d8dbadcbc);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 5;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(var_faafa81d8dbadcbc);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
}

function function_10245ab56f5d0694(var_4f31dbacaac87752) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  level waittill(#"hash_3a5e52bbc39e1c91");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"podium_player_name", 0, 0, [self.sessionuimemberindex]);
  wait 2;
  level notify(#"hash_7d5c782c9416b38d");

  if(level.var_a3bf8eb31b920fc1.var_abd9a155f1358c78.size == 2) {
    wait 5;
    level notify(#"ztron_podium_showPlaces");
  } else {
    level utility::waittill_any_timeout(5, "ztron_podium_showPlaces");
  }

  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_2776e4916c709448", 0, 0);
  wait 5;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 4;
  namespace_2dd658552b1714b4::function_927bb94feca983e8(#"hash_3487830bad929478", 0, 0);
  wait 19;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2eb7493d09113);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
}

function function_7693f4f60a9d844d(var_4f31dbacaac87752) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  level waittill(#"hash_7d5c782c9416b38d");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"podium_player_name", 0, 0, [self.sessionuimemberindex]);
  wait 2;
  level notify(#"hash_2a4a15e11b70b32");

  if(level.var_112a8c3c85284746.var_abd9a155f1358c78.size == 3) {
    wait 3;
    level notify(#"ztron_podium_showPlaces");
  } else {
    level utility::waittill_any_timeout(3, "ztron_podium_showPlaces");
  }

  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_20ab772f04c0ce0b", 0, 0);
  wait 7;
  namespace_2dd658552b1714b4::function_927bb94feca983e8(#"hash_6086fd2df05d72b1", 0, 0);
  wait 5;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 6;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2ea7493d08ee0);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  level waittill(#"hash_923b6cfb7355e3d2");
  wait 2;
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_98f15775b91f9bed", 0, 0);
}

function function_934714d53a43871c(var_4f31dbacaac87752) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  level waittill(#"hash_2a4a15e11b70b32");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"podium_player_name", 0, 0, [self.sessionuimemberindex]);
  wait 3;
  level notify(#"ztron_podium_showPlaces");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"podium_skit_4th_line1", 0, 0);
  wait 3;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 5;
  namespace_2dd658552b1714b4::function_927bb94feca983e8(#"hash_11bfe0b25280851c", 0, 0);
  wait 4;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
  wait 10.5;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_5ae2f17493d09e45);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
}

function function_5251ea32a88aaa5b(winner) {
  level endon(#"ztron_game_is_over");
  level endon(#"podiumCleanUp");
  wait 2.5;

  while(isDefined(winner)) {
    if(winner useButtonPressed()) {
      level notify(#"podium_abort");
      return;
    }

    waitframe();
  }
}

function function_42a2a0e641ada072() {
  level endon(#"podiumCleanUp");
  level waittill(#"gem_drop");
  gems = 50;

  if(isDefined(level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34[0].var_b00d9832659ab771)) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_outro_gem_shower", undefined, level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34[0].var_b00d9832659ab771);
  }

  level.var_a3bf8eb31b920fc1.var_385c146025fb58d3 = [];

  while(gems) {
    gems--;
    spot = level.var_a3bf8eb31b920fc1.var_afbb3850a76dde4d.origin + (randomintrange(-128, 128), randomintrange(-128, 128), randomintrange(300, 500));
    params = spawnStruct();
    params.overridelifetime = 9999;
    params.scale = 1.5;

    if(!isDefined(params.launchforce)) {
      params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 100);
    }

    itembundlename = level.ztron.var_3d47c37a446a0d92[utility::array_random(level.ztron.var_c5f22b2665289fe)];
    var_713cbb6b0aae959 = namespace_bf36a39c10a995db::spawnitem(itembundlename, spot, 0, undefined, params);
    level.var_a3bf8eb31b920fc1.var_385c146025fb58d3[level.var_a3bf8eb31b920fc1.var_385c146025fb58d3.size] = var_713cbb6b0aae959;
    waitframe();
  }
}

function function_637a13b7bc85c383() {
  level endon(#"podiumCleanUp");
  org = utility::spawn_model("tag_origin", level.var_a3bf8eb31b920fc1.var_3fa3c2e82dcf4410.origin, level.var_a3bf8eb31b920fc1.var_3fa3c2e82dcf4410.angles);
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "podiumCleanUp");
  var_3fa3c2e82dcf4410 = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("papaback"), level.var_a3bf8eb31b920fc1.var_3fa3c2e82dcf4410.origin, undefined, undefined, 1, 1);
  var_3fa3c2e82dcf4410 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "podiumCleanUp");
  waitframe();
  var_3fa3c2e82dcf4410 forceteleport(var_3fa3c2e82dcf4410.origin, level.var_a3bf8eb31b920fc1.var_3fa3c2e82dcf4410.angles);
  var_3fa3c2e82dcf4410.var_9f4fae59ff4e962a = 1;
  var_3fa3c2e82dcf4410.ignoreall = 1;
  var_3fa3c2e82dcf4410 linkTo(org);
  var_3fa3c2e82dcf4410.var_92e499f3236989f1 = org;
  var_3fa3c2e82dcf4410.ignoreme = 1;
  var_3fa3c2e82dcf4410.var_a436a6789de5017c = 1;
  var_3fa3c2e82dcf4410 notify(#"kill_think");
  level waittill(#"hash_a38d7b771f4f5445");
  playFXOnTag(utility::getfx("stun_head"), var_3fa3c2e82dcf4410, "j_head_end");
  playFXOnTag(utility::getfx("stun_head"), var_3fa3c2e82dcf4410, "j_head_end");
  wait 0.5;
  var_3fa3c2e82dcf4410 kill();
}

function function_ba7ffb8186403432() {
  level endon(#"podiumCleanUp");
  var_def333a8d396d091 = utility::getStruct("podium_mamaback_introspot", "targetname");
  var_1e82799bb05bfe23 = utility::getStruct("podium_mamaback_roofspot", "targetname");
  var_1ae93ebac9169521 = utility::getStructArray("podium_playerpos", "targetname");
  var_b0a4119e221c51f9 = var_1ae93ebac9169521[0];

  foreach(spot in var_1ae93ebac9169521) {
    if(spot.script_noteworthy == "1") {
      var_b0a4119e221c51f9 = spot;
      break;
    }
  }

  org = utility::spawn_model("tag_origin", var_def333a8d396d091.origin, var_def333a8d396d091.angles);
  org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "podiumCleanUp");
  level waittill(#"hash_158aa14943ef7405");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_lightning_bolt", org.origin);
  playFXOnTag(utility::getfx("lightningStrike"), org, "tag_origin");
  wait 1;
  playFXOnTag(utility::getfx("lightningStrike"), org, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_lightning_bolt", org.origin);
  papaback = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("papaback"), var_def333a8d396d091.origin, undefined, undefined, 1, 1);
  papaback endon(#"death");
  waitframe();
  papaback notify(#"kill_think");
  papaback forceteleport(papaback.origin, var_def333a8d396d091.angles);
  papaback thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "podiumCleanUp");
  papaback setCanDamage(0);
  papaback.var_9f4fae59ff4e962a = 1;
  papaback.ignoreall = 1;
  papaback linkTo(org);
  papaback.var_92e499f3236989f1 = org;
  papaback.ignoreme = 1;
  wait 0.5;
  playFXOnTag(utility::getfx("lightningStrike"), org, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_lightning_bolt", org.origin);
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_518b9c270d1d38f1");
  wait 3;
  level notify(#"ztron_outro_mood_happy");
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.papaback);
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae);
  wait 2;
  org moveTo(var_1e82799bb05bfe23.origin + (0, 0, 1500), 2);
  playFX(utility::getfx("turret_impact"), org.origin + (0, 0, 12));
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_outro_mamaback_takeoff", org.origin);
  wait 2;
  org.origin = var_1e82799bb05bfe23.origin + (0, 0, 1500);
  org.angles = var_1e82799bb05bfe23.angles;
  org moveTo(var_1e82799bb05bfe23.origin, 2);
  wait 2;
  playFX(utility::getfx("turret_impact"), org.origin + (0, 0, 12));
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_outro_mamaback_land", org.origin);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_ai_silverback_vocal_roar_short", undefined, papaback);
  level notify(#"hash_923b6cfb7355e3d2");
  wait 4;
  papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"textbubble_papaback_3");
  wait 2;
  wait 2;
  level notify(#"hash_3fcce427655c5146");
  playFX(utility::getfx("turret_impact"), org.origin + (0, 0, 12));
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_outro_mamaback_takeoff", org.orgin);
  org moveTo(var_1e82799bb05bfe23.origin + (0, 0, 1500), 2);
  wait 1;
  wait 0.25;
  level thread function_b702359d5c47af4d("", org, level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34[3]);
  wait 0.25;
  level thread function_b702359d5c47af4d("", org, level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34[2]);
  wait 0.25;
  level thread function_b702359d5c47af4d("", org, level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34[1], undefined, 1);
  wait 0.25;
  level thread function_b702359d5c47af4d("", org, level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34[0], "papabackWinner");
  level notify(#"ztron_outro_mood_lol");
  wait 1;
  org.origin = var_b0a4119e221c51f9.origin + (0, 0, 1500);
  org moveTo(var_b0a4119e221c51f9.origin, 1);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_ai_silverback_vocal_roar_short", undefined, papaback);
  wait 1;
  playFX(utility::getfx("turret_impact"), org.origin + (0, 0, 12));
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_outro_mamaback_land_last", org.origin);
  level notify(#"papabackWinner");

  if(level.var_a3bf8eb31b920fc1.var_874eefd9958c8b42) {
    papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_518b9f270d1d3e0a");
  } else {
    roll = randomint(100);

    if(roll == 0) {
      papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_a91805b5ce7bcbee");
    } else {
      papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_518b9a270d1d358b");
    }
  }

  papaback utility::waittill_any_timeout(3, "taunt_end", "death");
  level notify(#"hash_bff035cf826bdd2");
}

function function_fda9f39980eca8bd() {
  level endon(#"podiumCleanUp");
  level waittill(#"hash_3fcce427655c5146");
  wait 1;
  var_a8a06d44ffed45ae = function_bbe511f24bd5a8da(level.var_a3bf8eb31b920fc1.var_2c3575fcf051a769);
  var_abb4bdd4b6d86084 = [];

  foreach(spot in level.var_a3bf8eb31b920fc1.var_cb9e16c399a92a34) {
    idx = int(spot.script_noteworthy) - 1;

    if(idx == 0) {
      continue;
    }

    if(spot.var_b00d9832659ab771) {
      var_abb4bdd4b6d86084[var_abb4bdd4b6d86084.size] = spot.var_b00d9832659ab771;
    }
  }

  if(var_abb4bdd4b6d86084.size == 0) {
    return;
  }

  var_a5a249abbbf79f2 = var_abb4bdd4b6d86084[randomint(var_abb4bdd4b6d86084.size)];
  var_a5a249abbbf79f2 namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_a8a06d44ffed45ae, 0, 0);
}

function function_b2fd4a09396c69bb(var_8fb7da99a67cbe1b, var_ff1e7874dbab005e) {
  self endon(#"death");
  self useanimtree(#animtree);
  thread function_e6ad4ffcde392fc6();
  thread function_ace0033f3b6f38d3();
  thread function_787520d27e2cc950();

  if(var_ff1e7874dbab005e != 1) {
    thread function_4663539241202015(var_8fb7da99a67cbe1b);
  }
}

function function_e6ad4ffcde392fc6() {
  self endon(#"death");

  while(true) {
    if(!isDefined(level.ztron.var_cc2401fc489cfb47)) {
      wait randomfloatrange(0.1, 2);
      continue;
    }

    var_4bcb0442a5e20b5c = vectortoangles(level.ztron.var_cc2401fc489cfb47.origin - self.origin);
    self rotateTo((0, var_4bcb0442a5e20b5c[1], 0), randomfloatrange(0.5, 2));
    self waittill(#"rotatedone");
  }
}

function function_ace0033f3b6f38d3() {
  self endon(#"death");
  var_6f5569c00d713f74 = [["ai_t9_zm_zombie_base_attack_03", getanimlength(%ai_t9_zm_zombie_base_attack_03)], ["ai_t9_zm_zombie_base_attack_ranged_l_react_0", getanimlength(%ai_t9_zm_zombie_base_attack_ranged_l_react_0)], ["ai_t9_zm_zombie_base_attack_ranged_l_throw_01", getanimlength(%ai_t9_zm_zombie_base_attack_ranged_l_throw_01)], ["ai_t9_zm_zombie_base_attack_ranged_r_react_0", getanimlength(%ai_t9_zm_zombie_base_attack_ranged_r_react_0)], ["ai_t9_zm_zombie_base_attack_ranged_r_throw_01", getanimlength(%ai_t9_zm_zombie_base_attack_ranged_r_throw_01)]];
  var_b5304b2296bdecc5 = [["ai_t10_zm_zombie_dance_01", getanimlength(%ai_t10_zm_zombie_dance_01)], ["ai_t10_zm_zombie_dance_15", getanimlength(%ai_t10_zm_zombie_dance_15)], ["ai_t10_zm_zombie_dance_11", getanimlength(%ai_t10_zm_zombie_dance_11)], ["ai_t10_zm_zombie_dance_12", getanimlength(%ai_t10_zm_zombie_dance_12)], ["ai_t10_zm_zombie_dance_08", getanimlength(%ai_t10_zm_zombie_dance_08)], ["ai_t10_zm_zombie_dance_09", getanimlength(%ai_t10_zm_zombie_dance_09)]];
  self.animarray = var_6f5569c00d713f74;
  self.var_4f9d11bc1ee42052 = "ztron_outro_mood_angry";

  while(true) {
    result = level utility::waittill_any_in_array_return(["ztron_outro_mood_angry", "ztron_outro_mood_happy", "ztron_outro_mood_lol"]);

    if(!isDefined(self)) {
      return;
    }

    self.var_4f9d11bc1ee42052 = result;

    if(result == "ztron_outro_mood_angry") {
      self.animarray = var_6f5569c00d713f74;
    } else {
      self.animarray = var_b5304b2296bdecc5;
    }

    thread function_787520d27e2cc950();
  }
}

function function_787520d27e2cc950() {
  self endon(#"death");
  angles = self.angles;
  origin = self.origin;

  while(true) {
    self.angles = angles;
    self.origin = origin;
    var_e7720fb99709660 = self.animarray[randomint(self.animarray.size)];
    idleanim = var_e7720fb99709660[0];
    animlength = var_e7720fb99709660[1];
    self scriptmodelplayanim(idleanim);
    wait animlength;
  }
}

function function_4663539241202015(var_8fb7da99a67cbe1b) {
  self endon(#"death");
  wait randomfloatrange(1, 4);

  if(isDefined(var_8fb7da99a67cbe1b)) {
    wait var_8fb7da99a67cbe1b;
  }

  while(true) {
    if(randomint(100) <= 1) {
      namespace_2dd658552b1714b4::function_927bb94feca983e8(#"hash_91734abcfdd2dde6", 0, 0);
      wait 2;
    }

    wait 1;
  }
}

function function_b702359d5c47af4d(weapon, org, var_4ba98a4508f0cfde, var_87c66310656995ee, var_c3f8e8e8f5844f10) {
  level endon(#"podiumCleanUp");

  if(!isDefined(var_4ba98a4508f0cfde.var_b00d9832659ab771)) {
    return;
  }

  var_4ba98a4508f0cfde.var_b00d9832659ab771 endon(#"disconnect");
  Glow = "glow_" + var_4ba98a4508f0cfde.var_b00d9832659ab771.ztron.color;
  var_1e1a895196cdfff7 = namespace_388683a08a841bc8::function_bb0a58ae27b195fe(%"hash_1d1e9a024950ca1d");
  magicbullet(var_1e1a895196cdfff7.weaponobj[2], org.origin, var_4ba98a4508f0cfde.var_b00d9832659ab771.origin);
  magicbullet(var_1e1a895196cdfff7.weaponobj[2], org.origin, var_4ba98a4508f0cfde.var_b00d9832659ab771.origin);
  magicbullet(var_1e1a895196cdfff7.weaponobj[2], org.origin, var_4ba98a4508f0cfde.var_b00d9832659ab771.origin);
  magicbullet(var_1e1a895196cdfff7.weaponobj[2], org.origin, var_4ba98a4508f0cfde.var_b00d9832659ab771.origin);
  magicbullet(var_1e1a895196cdfff7.weaponobj[2], org.origin, var_4ba98a4508f0cfde.var_b00d9832659ab771.origin);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_podium_raygun_fire", org.origin);
  wait 0.4;
  playFXOnTag(utility::getfx("ztron_brimestone_explo"), var_4ba98a4508f0cfde.var_b00d9832659ab771, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_podium_raygun_impact", var_4ba98a4508f0cfde.var_b00d9832659ab771.origin);
  wait 0.1;
  var_4ba98a4508f0cfde.var_b00d9832659ab771 setOrigin(var_4ba98a4508f0cfde.origin + (0, 0, -100));
  var_4ba98a4508f0cfde.var_b00d9832659ab771 utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", "off");
  var_4ba98a4508f0cfde.var_b00d9832659ab771 playerhide();
  chicken = spawn("script_model", var_4ba98a4508f0cfde.origin);
  chicken thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "podiumCleanUp");
  chicken setModel("ztron_big_chicken");
  chicken useanimtree(#animtree);
  chicken.angles = var_4ba98a4508f0cfde.angles;
  chicken.angles += (0, randomintrange(-90, 90), 0);
  chicken.ztron = spawnStruct();
  var_4ba98a4508f0cfde.chicken = chicken;
  curanim = ["ai_sat_zm_a_chicken_idle_big", getanimlength(%ai_sat_zm_a_chicken_idle_big)];
  playFXOnTag(utility::getfx("chicken_explode"), chicken, "tag_origin");
  playFXOnTag(utility::getfx(Glow), chicken, "tag_origin");
  chicken endon(#"death");

  if(isDefined(var_87c66310656995ee)) {
    chicken namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_48daebbf16cea58a");
    chicken thread function_f31c0393f1d7bc07(var_87c66310656995ee);
  }

  while(true) {
    chicken.origin = var_4ba98a4508f0cfde.origin;
    chicken scriptmodelplayanim(curanim[0]);
    wait curanim[1];

    switch (randomint(4)) {
      case 0:
        curanim = ["ai_sat_zm_a_chicken_idle_big", getanimlength(%ai_sat_zm_a_chicken_idle_big)];
        break;
      case 1:
        curanim = ["ai_sat_zm_a_chicken_idle_a_big", getanimlength(%ai_sat_zm_a_chicken_idle_a_big)];
        break;
      case 2:
        curanim = ["ai_sat_zm_a_chicken_idle_peck_big", getanimlength(%ai_sat_zm_a_chicken_idle_peck_big)];

        if(!var_c3f8e8e8f5844f10) {
          chicken namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_c633a103df6edcb1");
        }

        break;
      case 3:
        curanim = ["ai_sat_zm_a_chicken_react_up_down_big", getanimlength(%ai_sat_zm_a_chicken_react_up_down_big)];

        if(!var_c3f8e8e8f5844f10) {
          chicken namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(#"hash_c6339e03df6ed798");
        }

        break;
    }
  }
}

function function_f31c0393f1d7bc07(note) {
  self endon(#"death");
  level waittill(note);
  playFXOnTag(utility::getfx("big_chicken_explode"), self, "tag_origin");
  waitframe();
  self hide();
  wait 1;
  playFXOnTag(utility::getfx("chicken_explode"), self, "tag_origin");
  wait 1;
  playFXOnTag(utility::getfx("chicken_explode"), self, "tag_origin");
  wait 0.5;
  playFXOnTag(utility::getfx("chicken_explode"), self, "tag_origin");
}