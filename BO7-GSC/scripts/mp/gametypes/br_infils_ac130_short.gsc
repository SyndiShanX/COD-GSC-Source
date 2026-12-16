/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_infils_ac130_short.gsc
**********************************************************/

#using scripts\mp\utility\audio_utility.gsc;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_infils_common;
#using scripts\mp\gametypes\br_infils_util;
#using scripts\mp\music_and_dialog;
#using scripts\mp\operator;
#using scripts\mp\utility\player;

#namespace br_infils_ac130_short;

function init() {
  assert(isDefined(level.infilstruct));

  setdevdvarifuninitialized(@ "hash_bfded00ac93c45b7", 1);
  setdevdvarifuninitialized(@ "hash_7f1da0c3501cbdf2", 1);

  level.infilstruct.c130model = "black::veh9_mil_air_cargo_plane_exterior_infil";
  level.infilstruct.var_f265685cdcfee833 = "veh9_mil_air_cargo_plane_interior_infil";
  level.infilstruct.var_9d24745d02be135e = "tag_body_animate";
  level.infilstruct.c130soundalias = "veh_br_infil_c17_distant_lp";
  level.infilstruct.var_ea87d0ead0c54f1c = 1;
  level.infilstruct.var_dfeffb86c1dd09b6 = 1;
  level.infilstruct.var_cee5041ecb30a2c5 = &function_fdfe0dc503c4f44;
  level.infilstruct.var_3bead1a95b75d55d = &function_2295b0f632c0d19d;
  level.infilstruct.jumpfunc = &jumpfunc;
  level.infilstruct.var_9a4f6a9353c9055c = &function_9a4f6a9353c9055c;
  var_cb5da7fb5911ef80 = ["cam_orbit_br_infil_ac130_player1", "cam_orbit_br_infil_ac130_player2", "cam_orbit_br_infil_ac130_player3", "cam_orbit_br_infil_ac130_player4", "cam_orbit_br_infil_ac130_player1"];
  br_infils_util::function_976fa613093e4036(var_cb5da7fb5911ef80);
  br_infils_util::function_8e44037c2a8b1713("prematch", &function_16099e95853c6c9a);
  br_infils_util::function_8e44037c2a8b1713("fadedown", &function_d9d6020ba12f7226);
  game["dialog"]["infil_ac130_5_seconds"] = "dx_br_dmzc_infl_ldms_drop";
}

function function_fdfe0dc503c4f44(movingc130) {
  animstruct = spawnStruct();
  animstruct.origin = getdvarvector(@ "br_infil_anim_pos", (0, 0, 0));
  animstruct.angles = (0, 0, 0);
  animstruct.cleanupfunc = &infilcleanup;
  animstruct.var_751e0e63f6c6f6ec = &function_1ad287fcb5253b3c;
  animstruct.movingc130 = movingc130;
  animstruct.movingc130.animname = "movingC130";
  animstruct.camerarunner = animstruct br_infils_util::spawn_script_model("generic_prop_x30", "camera");
  animstruct.camerarunner.angles = getdvarvector(@ "hash_a243c97d0dc94bd7", animstruct.camerarunner.angles);
  animstruct.camerarunner linkTo(animstruct.movingc130, "tag_body_animate", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[0] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag1");
  animstruct.playertags[1] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag2");
  animstruct.playertags[2] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag3");
  animstruct.playertags[3] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag4");
  animstruct.playertags[0] linkTo(animstruct.camerarunner, "j_prop_2", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[1] linkTo(animstruct.camerarunner, "j_prop_3", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[2] linkTo(animstruct.camerarunner, "j_prop_4", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[3] linkTo(animstruct.camerarunner, "j_prop_5", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[0] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player1");
  animstruct.playermodels[1] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player2");
  animstruct.playermodels[2] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player3");
  animstruct.playermodels[3] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player4");
  animstruct.playermodels[0] linkTo(animstruct.playertags[0], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[1] linkTo(animstruct.playertags[1], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[2] linkTo(animstruct.playertags[2], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[3] linkTo(animstruct.playertags[3], "tag_player", (0, 0, 0), (0, 0, 0));
  skins = ["milsim_western_a", "milsim_western_b", "milsim_western_c", "milsim_western_d", "milsim_eastern_a", "milsim_eastern_b", "milsim_eastern_c", "milsim_eastern_d"];
  randomskins = utility::array_randomize(skins);
  animstruct.playermodels[0] function_91ed8e384d4e1fa6(randomskins[0]);
  animstruct.playermodels[1] function_91ed8e384d4e1fa6(randomskins[1]);
  animstruct.playermodels[2] function_91ed8e384d4e1fa6(randomskins[2]);
  animstruct.playermodels[3] function_91ed8e384d4e1fa6(randomskins[3]);
  animstruct.packs = [];
  n = 0;
  animstruct.packs[n] = animstruct br_infils_util::create_animpack("prelooping", 0);
  animstruct.packs[n] br_infils_util::add_pack_startfunc([45], &function_6997506bbd112cbe);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.movingc130, level.br_anim["wz_br_jup_infil_idle_crgopln"]);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.camerarunner, level.br_anim["wz_br_jup_infil_transition_gprop"]);
  animstruct.packs[n] br_infils_util::function_4e87e96bc5852dc0(animstruct.camerarunner, "tag_origin", level.br_anim["wz_br_jup_infil_transition_gprop"], "wz_br_jup_infil_transition_xcam");
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[0], level.br_anim["wz_br_jup_infil_transition_plyr1"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[1], level.br_anim["wz_br_jup_infil_transition_plyr2"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[2], level.br_anim["wz_br_jup_infil_transition_plyr3"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[3], level.br_anim["wz_br_jup_infil_transition_plyr4"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[0], level.br_anim["wz_br_jup_infil_transition_plyr1"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[1], level.br_anim["wz_br_jup_infil_transition_plyr2"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[2], level.br_anim["wz_br_jup_infil_transition_plyr3"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[3], level.br_anim["wz_br_jup_infil_transition_plyr4"]);
  n++;
  animstruct.packs[n] = animstruct br_infils_util::create_animpack("looping", 1);
  animstruct.packs[n] br_infils_util::add_pack_startfunc([45], &function_2382a170e8bf0851);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.movingc130, level.br_anim["wz_br_jup_infil_idle_crgopln"]);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.camerarunner, level.br_anim["wz_infil_g_prop_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[0], level.br_anim["wz_infil_drone_guy1_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[1], level.br_anim["wz_infil_drone_guy2_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[2], level.br_anim["wz_infil_drone_guy3_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[3], level.br_anim["wz_infil_drone_guy4_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[0], level.br_anim["wz_infil_drone_guy1_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[1], level.br_anim["wz_infil_drone_guy2_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[2], level.br_anim["wz_infil_drone_guy3_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[3], level.br_anim["wz_infil_drone_guy4_idle_sh010"]);
  animstruct.packs[n] br_infils_util::function_4e87e96bc5852dc0(animstruct.camerarunner, "j_prop_1");
  return animstruct;
}

function function_2382a170e8bf0851(array) {
  pack = self.activepack;
  assert(isDefined(pack));
  var_3a238e44047ac624 = 0;
  var_9403e3d4f0d932b8 = 4;

  var_3a238e44047ac624 = br_infils_common::function_5e7c30c827f65843();
  var_9403e3d4f0d932b8 = br_infils_common::function_486c89102889361c();

  br_infils_util::refreshteamvisibility(level.infilstruct.players);
  teams = function_b0d92cfa8cc72e75(level.infilstruct.players);

  foreach(players in teams) {
    numplayers = players.size;

    if(var_3a238e44047ac624) {
      numplayers = var_9403e3d4f0d932b8;
    }

    possibleindices = [1, 2, 3, 4];
    usedindices = [];
    playercount = 0;

    foreach(player in players) {
      player.infilanimindex = possibleindices[playercount % possibleindices.size];
      player.var_edbda953d7469bd7 = numplayers;
      playercount++;
      usedindices[usedindices.size] = player.infilanimindex;
    }
  }

  if(var_3a238e44047ac624) {
    pack.var_ebbf2026208f047d = function_5713d46873b29625(pack.var_ebbf2026208f047d);
    var_15a6be3ad1787021 = 0;

    foreach(proxy in pack.var_ebbf2026208f047d) {
      if(var_15a6be3ad1787021 < var_9403e3d4f0d932b8) {
        proxy show();
        continue;
      }

      proxy hide();
    }

    for(idx = 0; idx < var_9403e3d4f0d932b8; idx++) {
      foreach(player in players) {
        self.parachutes[idx] showtoplayer(player);
        self.var_c98edf6c8c06ef9d[idx] showtoplayer(player);
      }
    }
  }

  if(array.size >= 1 && isnumber(array[0])) {
    foreach(player in level.infilstruct.players) {
      player setclientdvar(@ "cg_fov", array[0]);
      player setclientdvar(@ "cg_disable_user_fov", 1);
    }
  }
}

function function_6997506bbd112cbe(array) {
  function_2382a170e8bf0851(array);
  teleporttomovingplane();
}

function function_6fdcd4475087fc56() {
  self.manualoverridewindmaterial = undefined;
  player::setwind("1");
  self setallstreamloaddist(0);
}

function teleporttomovingplane() {
  self.movingc130 setscriptablepartstate("running_lights", "on");
  setomnvar("ui_hide_player_icons", 0);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setallstreamloaddist(0);
    player clearpredictedstreampos();
  }

  if(isDefined(self.movingc130)) {
    if(!level.infilstruct.var_df720711dd79fea7 || br_infils_util::function_7d2f9d2a086bd511()) {
      self.movingc130 notify(#"start_moving");
    }
  }

  level notify(#"hash_c14217752dacdeed");
  thread function_327cc5b9e5eeb626();
  br_infils_util::function_fffda20dc2c2df07(&function_6fdcd4475087fc56);
}

function function_327cc5b9e5eeb626() {
  wait 0.1;
  function_8480689471b795a0();
}

function function_8480689471b795a0() {
  self.movingc130 setscriptablepartstate("int_lights_green_all", "on");
}

function function_2295b0f632c0d19d() {
  self clearclienttriggeraudiozone(3);
  var_7ac18a39f81dd485 = self getplayerangles(1);
  playerforward = anglesToForward(var_7ac18a39f81dd485);
  planeforward = anglesToForward(level.infilstruct.c130.angles);
  planeright = anglestoright(level.infilstruct.c130.angles);
  dotforward = vectordot(playerforward, planeforward);
  dotright = vectordot(playerforward, planeright);

  if(!isDefined(self.infilanimindex)) {
    self.infilanimindex = 1;
  }

  var_6c53fff8fbaa5143 = "j_prop_" + self.infilanimindex + 1;
  cos45 = cos(45);

  if(dotforward < -1 * cos45) {
    return ["wz_infil_gprop_standard_sh010", level.br_anim["wz_infil_gprop_standard_sh010"], "wz_infil_standardforward_jump_sh010", var_6c53fff8fbaa5143];
  }

  if(dotright > cos45) {
    return ["wz_infil_gprop_l90_sh010", level.br_anim["wz_infil_gprop_l90_sh010"], "wz_infil_l90_jump_sh010", var_6c53fff8fbaa5143];
  }

  if(dotright < -1 * cos45) {
    return ["wz_infil_gprop_r90_sh010", level.br_anim["wz_infil_gprop_r90_sh010"], "wz_infil_r90_jump_sh010", var_6c53fff8fbaa5143];
  }

  if(dotright > 0) {
    return ["wz_infil_gprop_l180_sh010", level.br_anim["wz_infil_gprop_l180_sh010"], "wz_infil_l180_jump_sh010", var_6c53fff8fbaa5143];
  }

  return ["wz_infil_gprop_r180_sh010", level.br_anim["wz_infil_gprop_r180_sh010"], "wz_infil_r180_jump_sh010", var_6c53fff8fbaa5143];
}

function jumpfunc() {
  if(getdvarint(@ "hash_549df6ab370a2bc4", 1)) {
    self lerpfovscalefactor(0, 0);
    self setclientdvar(@ "cg_disable_user_fov", 0);
  }
}

function function_9a4f6a9353c9055c() {
  self endon(#"disconnect");
  self lerpfov(65, 0.5);

  if(getdvarint(@ "hash_549df6ab370a2bc4", 1)) {
    self lerpfovscalefactor(1, 0.5);
  }

  wait 1;

  if(isDefined(self.var_5d1d2a9db3eeaa3f)) {
    self.var_5d1d2a9db3eeaa3f = undefined;
    self disablephysicaldepthoffieldscripting();
  }

  self setclientdvar(@ "cg_fov", 65);
  self setclientdvar(@ "cg_disable_user_fov", 0);
}

function private function_16099e95853c6c9a() {
  level.nosuspensemusic = 1;
  thread music_and_dialog::stopsuspensemusic();
  audio_utility::snd_transient_load("mp_gamemode_br_infils");
}

function private function_d9d6020ba12f7226() {
  level thread function_818e211bb54ccc2a();
}

function private function_818e211bb54ccc2a() {
  clearmusicstate();
  wait 2.5;
  audio_utility::function_5b885ff87a1180d4(level.players, "mp_br_lobby_fade", 0);
}

function infilcleanup() {
  br_infils_util::function_3855f5796f4d2b65();
  audio_utility::snd_transient_unload("mp_gamemode_br_infils");
  br_infils_common::cleanupents();
}

function function_1ad287fcb5253b3c() {
  cloudfx = level._effect["vfx_br_ac130_clouds"];
  var_35669ea5bb13ef70 = level._effect["vfx_br_ac130_oneshot"];

  if(isDefined(cloudfx)) {
    stopFXOnTag(cloudfx, self, "tag_body");
  }

  if(isDefined(var_35669ea5bb13ef70)) {
    stopFXOnTag(var_35669ea5bb13ef70, self, "tag_body");
  }
}

function private function_b0d92cfa8cc72e75(players) {
  assert(isarray(players));
  teams = [];

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isDefined(teams[player.team])) {
      teams[player.team] = [];
    }

    teams[player.team][teams[player.team].size] = player;
  }

  return teams;
}

function private function_91ed8e384d4e1fa6(skinname) {
  body = operator::function_4e6b11f7340acc24(skinname);
  head = operator::function_115f78fb5f506daa(skinname);

  if(body == "" || head == "") {
    return;
  }

  self function_ce21f4102d5d17f6(body, head, "iw9_avatar_scriptable_mp");
}

function function_60ca5349741930ba() {
  self setallstreamloaddist(0);
}