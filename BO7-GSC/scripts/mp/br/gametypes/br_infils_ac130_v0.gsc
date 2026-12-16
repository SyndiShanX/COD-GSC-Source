/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_infils_ac130_v0.gsc
**********************************************************/

#using scripts\mp\br\gametypes\br_infils_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\anim;
#using scripts\common\utility;

#namespace br_infils_ac130_v0;

function init() {
  assert(isDefined(level.infilstruct));
  level.infilstruct.var_cee5041ecb30a2c5 = &function_a8719d48afa1b495;
  level.infilstruct.var_3bead1a95b75d55d = &function_2295b0f632c0d19d;
  level.infilstruct.var_3a2e6ef0dea2917f = "mp_donetsk_c130_intro";
  level.infilstruct.binktime = 3.2;
  var_cb5da7fb5911ef80 = ["cam_orbit_br_ac130_player1", "cam_orbit_br_ac130_player2", "cam_orbit_br_ac130_player3", "cam_orbit_br_ac130_player4"];
  br_infils_util::function_976fa613093e4036(var_cb5da7fb5911ef80);
  br_infils_util::function_8e44037c2a8b1713("prematch", &function_16099e95853c6c9a);
  br_infils_util::function_8e44037c2a8b1713("cinematic", &function_11aab49d338dbd41);
  br_infils_util::function_8e44037c2a8b1713("animatic", &function_99a8cb5a5eecbc74);
  level._effect["vfx_br_ac130_clouds"] = loadfxasset("vfx_iw8_br_gameplay_infil_ac130_clouds");
  level._effect["vfx_br_infil_cloud_anim"] = loadfxasset("vfx_iw8_br_gameplay_infil_cloud_anim");
}

function function_a8719d48afa1b495(movingc130) {
  animstruct = spawnStruct();
  animstruct.origin = getdvarvector(@ "br_infil_anim_pos", (0, 0, 0));
  animstruct.angles = (0, 0, 0);
  animstruct.cleanupfunc = &function_fa70e3629f82e53b;
  animstruct.var_751e0e63f6c6f6ec = &function_1ad287fcb5253b3c;
  animstruct.movingc130 = movingc130;
  animstruct.staticc130 = getEnt("infil_plane", #script_noteworthy);

  if(isDefined(animstruct.staticc130)) {
    animstruct.staticc130 show();
    animstruct.staticc130.animname = "c130";
  } else {
    animstruct.staticc130 = animstruct br_infils_util::spawn_script_model("veh8_mil_air_acharlie130_magma_animated", "c130");
  }

  if(isDefined(animstruct.movingc130)) {
    animstruct.movingc130.animname = "movingC130";
    animstruct.movingc130.innards.animname = "movingC130";
    animstruct.movingc130.animstruct = animstruct;
  }

  animstruct.camera = animstruct br_infils_util::spawn_script_model("generic_prop_x5", "camera");
  animstruct.camera linkTo(animstruct.staticc130, "", (0, 0, 0), (0, 0, 0));

  if(isDefined(animstruct.movingc130)) {
    animstruct.movingcam = animstruct br_infils_util::spawn_script_model("generic_prop_x5", "cameramoving");
    animstruct.movingcam linkTo(animstruct.movingc130, "", (0, 0, 0), (0, 0, 0));
  }

  animstruct.var_21f0343cdb0961ac = animstruct br_infils_util::spawn_script_model("generic_prop_x5", "parent");
  animstruct.var_21f0343cdb0961ac linkTo(animstruct.staticc130, "", (0, 0, 0), (0, 0, 0));
  animstruct.playertags = [];
  animstruct.playertags[0] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag1");
  animstruct.playertags[1] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag2");
  animstruct.playertags[2] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag3");
  animstruct.playertags[3] = animstruct br_infils_util::spawn_script_model("tag_player", "playerTag4");
  animstruct.playertags[0] linkTo(animstruct.var_21f0343cdb0961ac, "j_prop_1", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[1] linkTo(animstruct.var_21f0343cdb0961ac, "j_prop_2", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[2] linkTo(animstruct.var_21f0343cdb0961ac, "j_prop_3", (0, 0, 0), (0, 0, 0));
  animstruct.playertags[3] linkTo(animstruct.var_21f0343cdb0961ac, "j_prop_4", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels = [];
  animstruct.playermodels[0] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player1");
  animstruct.playermodels[1] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player2");
  animstruct.playermodels[2] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player3");
  animstruct.playermodels[3] = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "player4");
  animstruct.playermodels[0] linkTo(animstruct.playertags[0], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[1] linkTo(animstruct.playertags[1], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[2] linkTo(animstruct.playertags[2], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.playermodels[3] linkTo(animstruct.playertags[3], "tag_player", (0, 0, 0), (0, 0, 0));
  animstruct.doorchief = animstruct br_infils_util::spawn_script_model("fullbody_usmc_ar_br_infil", "doorChief");
  animstruct.doorchief linkTo(animstruct.var_21f0343cdb0961ac, "j_prop_5", (0, 0, 0), (0, 0, 0));
  animstruct.cloudanimfx = spawnfx(level._effect["vfx_br_infil_cloud_anim"], animstruct.staticc130.origin);
  animstruct.packs = [];
  n = 0;
  animstruct.packs[n] = animstruct br_infils_util::create_animpack("scene1");
  animstruct.packs[n] br_infils_util::add_pack_startfunc([], &function_418b6894c6117b16);
  animstruct.packs[n] br_infils_util::function_9597cbd14a6857e3([], &function_49745c7eb311e7db);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.staticc130, level.br_anim["sdr_mp_infil_ac130_redux_players_ac130"]);

  if(isDefined(animstruct.movingc130)) {
    animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.movingc130, level.br_anim["sdr_mp_infil_ac130_redux_players_ac130"]);
  }

  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.camera, level.br_anim["sdr_mp_infil_ac130_redux_players_cam"]);

  if(isDefined(animstruct.movingcam)) {
    animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.movingcam, level.br_anim["sdr_mp_infil_ac130_redux_players_cam"]);
  }

  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.var_21f0343cdb0961ac, level.br_anim["sdr_mp_infil_ac130_redux_character_link"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[0], level.br_anim["sdr_mp_infil_ac130_redux_player1"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[1], level.br_anim["sdr_mp_infil_ac130_redux_player2"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[2], level.br_anim["sdr_mp_infil_ac130_redux_player3"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[3], level.br_anim["sdr_mp_infil_ac130_redux_player4"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[0], level.br_anim["sdr_mp_infil_ac130_redux_player1"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[1], level.br_anim["sdr_mp_infil_ac130_redux_player2"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[2], level.br_anim["sdr_mp_infil_ac130_redux_player3"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[3], level.br_anim["sdr_mp_infil_ac130_redux_player4"]);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.doorchief, level.br_anim["sdr_mp_infil_ac130_redux_doorchief"]);
  animstruct.packs[n] br_infils_util::function_4e87e96bc5852dc0(animstruct.camera, ["j_prop_1", "j_prop_2", "j_prop_3", "j_prop_4"], level.br_anim["sdr_mp_infil_ac130_redux_players_ac130"]);

  if(!isDefined(level.scr_notetrack["c130"]["any"]["gored"])) {
    animation::addnotetrack_customfunction("c130", "gored", &function_c3c0fb045468d829);
    animation::addnotetrack_customfunction("c130", "gogreen", &function_5c94f144893cac99);
    animation::addnotetrack_customfunction("c130", "opendoor", &function_89803b991877c99b);
    animation::addnotetrack_customfunction("c130", "transitionstart", &function_7e34cbf1b9243cb4);
    animation::addnotetrack_customfunction("camera", "transition", &transitionfunc);
  }

  n++;
  animstruct.packs[n] = animstruct br_infils_util::create_animpack("looping", 1);
  animstruct.packs[n] br_infils_util::add_pack_startfunc([], &function_d08f2d7f11cd8058);
  animstruct.packs[n] br_infils_util::function_9597cbd14a6857e3([], &function_e5ebb228460bf05);

  if(isDefined(animstruct.movingc130)) {
    animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.movingc130, level.br_anim["sdr_mp_infil_ac130_loop2_plane"]);
    animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.movingc130.innards, level.br_anim["sdr_mp_infil_ac130_loop2_plane"]);
  }

  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.var_21f0343cdb0961ac, level.br_anim["sdr_mp_infil_ac130_loop_genpropx10"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[0], level.br_anim["sdr_mp_infil_ac130_loop_pl01"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[1], level.br_anim["sdr_mp_infil_ac130_loop_pl02"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[2], level.br_anim["sdr_mp_infil_ac130_loop_pl03"]);
  animstruct.packs[n] br_infils_util::function_9371dd9b5a3be26e(animstruct.playertags[3], level.br_anim["sdr_mp_infil_ac130_loop_pl04"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[0], level.br_anim["sdr_mp_infil_ac130_loop_pl01"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[1], level.br_anim["sdr_mp_infil_ac130_loop_pl02"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[2], level.br_anim["sdr_mp_infil_ac130_loop_pl03"]);
  animstruct.packs[n] br_infils_util::function_23a63ce49ef69d8f(animstruct.playermodels[3], level.br_anim["sdr_mp_infil_ac130_loop_pl04"]);
  animstruct.packs[n] br_infils_util::add_pack_modelanim(animstruct.doorchief, level.br_anim["sdr_mp_infil_ac130_loop_doorchief"]);
  animstruct.packs[n] br_infils_util::function_4e87e96bc5852dc0(animstruct.camera, ["j_prop_1", "j_prop_2", "j_prop_3", "j_prop_4"]);
  return animstruct;
}

function function_418b6894c6117b16(array) {
  if(isDefined(self.movingc130)) {
    self.movingc130 stoploopsound();
  }

  self.doorchief hide();
  playFXOnTag(level._effect["vfx_br_ac130_clouds"], self.staticc130, "tag_body");
  thread clearsoundsubmixmpbrinfilanim();
  thread offlight();
  thread infil_light_dvars();
  thread delaystreamtomovingplane();
}

function function_49745c7eb311e7db(player, array) {
  assert(isDefined(player));
  var_d4c0c761c30a5938 = 34;
  var_ce05f4f6be26fe25 = 5.6;
  var_557b4c05a5389149 = 50.7;
  var_a401234361e805a0 = 2;
  var_2236739e78e9538b = 4;
  player setsoundsubmix("mp_br_infil_anim", 0);
  player setsoundsubmix("mp_br_infil_music", 0);
  player setsoundsubmix("mp_br_infil_ac130", 0);
  player setclienttriggeraudiozone("mp_br_c130_infil_int", 1);
  player setclientdvar(@ "cg_fov", var_d4c0c761c30a5938);
  player enablephysicaldepthoffieldscripting();
  player setphysicaldepthoffield(var_ce05f4f6be26fe25, var_557b4c05a5389149, var_a401234361e805a0, var_2236739e78e9538b);
  self.doorchief showtoplayer(player);
}

function function_d08f2d7f11cd8058(array) {
  stopFXOnTag(level._effect["vfx_br_ac130_clouds"], self.staticc130, "tag_body");
  self.staticc130 stoploopsound();

  if(isDefined(self.movingc130)) {
    self.movingc130 playLoopSound("br_ac130_lp");
  }
}

function function_e5ebb228460bf05(player, array) {}

function function_fa70e3629f82e53b() {
  br_infils_util::function_3855f5796f4d2b65();
  br_infils_common::cleanupents();
}

function private clearsoundsubmixmpbrinfilanim() {
  br_infils_util::waitandpause(0.65);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("mp_br_infil_anim", 3);
  }
}

function private clearsoundsubmixfadetoblackamb() {
  br_infils_util::waitandpause(0.5);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("fade_to_black_all_except_music_scripted5_and_amb_br_hack", 1);
  }
}

function private clearsoundsubmixmpbrinfilac130() {
  br_infils_util::waitandpause(7.7);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("mp_br_infil_ac130", 30);
  }
}

function private offlight() {
  var_863e9828b6a3c16b = getentitylessscriptablearray("infil_blinking_light", #script_noteworthy);

  foreach(lightcontroller in var_863e9828b6a3c16b) {
    lightcontroller setscriptablepartstate("light_blinking_slow", "light_off_hold", 1);
  }
}

function private function_c3c0fb045468d829(c130) {
  var_863e9828b6a3c16b = getentitylessscriptablearray("infil_blinking_light", #script_noteworthy);

  foreach(lightcontroller in var_863e9828b6a3c16b) {
    lightcontroller setscriptablepartstate("light_blinking_slow", "light_on", 1);
  }
}

function private function_5c94f144893cac99(c130) {
  var_863e9828b6a3c16b = getentitylessscriptablearray("infil_blinking_light", #script_noteworthy);

  foreach(lightcontroller in var_863e9828b6a3c16b) {
    lightcontroller setscriptablepartstate("light_blinking_slow", "light_jump", 1);
  }
}

function private function_89803b991877c99b(c130) {
  foreach(player in level.infilstruct.players) {
    if(!isDefined(player) || isbot(player)) {
      continue;
    }

    player player::setwind("100", 1);
  }

  level.infilstruct.animstruct.doorchief player::setwind("100");
}

function private clearplayerwind() {
  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player player::setwind("1");
    player.manualoverridewindmaterial = undefined;
  }

  self.doorchief player::setwind("0");
}

function private function_7e34cbf1b9243cb4(c130) {
  triggerfx(level.infilstruct.animstruct.cloudanimfx);
}

function private transitionfunc(c130) {
  level.infilstruct.animstruct notify(#"infil_reset_light_dvars");
  level.infilstruct.animstruct clearplayerwind();
  var_18d0df245861d5ee = 65;
  var_a8f0a20f605c8643 = 14;
  var_77bbca38fad0b92b = 35;
  var_daed827896c0c1f6 = 2;
  var_be99de3cab37743d = 4;

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setallstreamloaddist(0);
    player setclienttriggeraudiozone("mp_br_c130_infil_ext", 2);
  }

  if(isDefined(level.infilstruct.animstruct.movingc130)) {
    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      cameraent = level.infilstruct.animstruct.movingcam;
      cameratag = undefined;

      if(isarray(level.infilstruct.animstruct.activepack.camerainfo.var_a87edda589012079)) {
        assert(player.infilanimindex <= level.infilstruct.animstruct.activepack.camerainfo.var_a87edda589012079.size);
        cameratag = level.infilstruct.animstruct.activepack.camerainfo.var_a87edda589012079[player.infilanimindex - 1];
      } else {
        cameratag = level.infilstruct.animstruct.activepack.camerainfo.var_a87edda589012079;
      }

      player cameraunlink();
      player cameralinkTo(cameraent, cameratag, 1, 1);
      player setclientdvar(@ "cg_fov", var_18d0df245861d5ee);
      player setphysicaldepthoffield(var_a8f0a20f605c8643, var_77bbca38fad0b92b, var_daed827896c0c1f6, var_be99de3cab37743d);
    }

    level thread clearsoundsubmixfadetoblackamb();

    if(isDefined(level.infilstruct.animstruct.cloudanimfx)) {
      level.infilstruct.animstruct.cloudanimfx.origin = level.infilstruct.animstruct.movingc130.origin;
    }

    level.infilstruct.animstruct.var_21f0343cdb0961ac unlink();
    level.infilstruct.animstruct.var_21f0343cdb0961ac linkTo(level.infilstruct.animstruct.movingc130, "", (0, 0, 0), (0, 0, 0));
    level.infilstruct.animstruct.movingc130 notify(#"start_moving");
  }

  level.infilstruct.animstruct.staticc130 hide();
  setomnvar("ui_hide_player_icons", 0);
  level thread clearsoundsubmixmpbrinfilac130();
}

function private infil_light_dvars() {
  utility::waittill_any("infil_reset_light_dvars", "stopScene");
}

function private delaystreamtomovingplane() {
  self endon(#"stopScene");

  if(isDefined(self.movingc130)) {
    delaytime = getdvarint(@ "hash_d01d0472d843d39e", 8);
    wait delaytime;

    if(!isDefined(self.movingc130)) {
      return;
    }

    streamorigin = self.movingc130.origin;
    forward = getdvarint(@ "hash_7abcda2d7aabbe4c", 0);

    if(forward > 0) {
      dir = anglesToForward(self.movingc130.angles);
      streamorigin = self.movingc130.origin + dir * forward;
    }

    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player setpredictedstreamloaddist(0);
      player streamhint::playerstreamhintlocation(streamorigin);
    }
  }
}

function private stopstreamtomovingplane() {
  if(isDefined(self.movingc130) && getdvarint(@ "hash_eb8a05afa7735e5f", 1) == 1) {
    delaytime = getdvarint(@ "hash_b7c6d487b0f5506b", 5);
    wait delaytime;

    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player thread br_public::playerclearstreamhintorigin();
    }
  }
}

function function_16099e95853c6c9a() {
  var_4f36a20c84898388 = getEnt("infil_plane", #script_noteworthy);

  if(isDefined(var_4f36a20c84898388)) {
    var_4f36a20c84898388 hide();
  }
}

function function_11aab49d338dbd41() {
  br_infil_intro = audio_utility::function_d4d265f3dcd0a13c("br_infil_intro");

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setentitysoundcontext("lobby_fade", "", 2);
    player playlocalsound("br_infil_part1_lr");
    player clearsoundsubmix("mp_br_lobby_fade", 1.5);
    player setsoundsubmix("solo_cin_igc_music_br_hack", 0.5);
    player setplayermusicstate(br_infil_intro);
  }
}

function function_99a8cb5a5eecbc74() {
  level thread setsoundsubmixfadetoblackamb();
}

function private setsoundsubmixfadetoblackamb(players) {
  br_infils_util::waitandpause(2);

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("solo_cin_igc_music_br_hack", 0.5);
    player setsoundsubmix("fade_to_black_all_except_music_scripted5_and_amb_br_hack", 2);
  }
}

function function_2295b0f632c0d19d() {
  var_7ac18a39f81dd485 = self getplayerangles(1);
  playerforward = anglesToForward(var_7ac18a39f81dd485);
  planeforward = anglesToForward(level.infilstruct.c130.angles);
  planeright = anglestoright(level.infilstruct.c130.angles);
  dotforward = vectordot(playerforward, planeforward);
  dotright = vectordot(playerforward, planeright);

  if(!isDefined(self.infilanimindex)) {
    self.infilanimindex = 1;
  }

  var_6c53fff8fbaa5143 = "j_prop_" + self.infilanimindex + 2;
  cos45 = cos(45);

  if(dotforward < -1 * cos45) {
    return ["sdr_mp_infil_ac130_jump_genpropx10", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10"], "sdr_mp_infil_ac130_jump", var_6c53fff8fbaa5143];
  }

  if(dotright > cos45) {
    return ["sdr_mp_infil_ac130_jump_genpropx10_90_l", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_90_l"], "sdr_mp_infil_ac130_jump_90_l", var_6c53fff8fbaa5143];
  }

  if(dotright < -1 * cos45) {
    return ["sdr_mp_infil_ac130_jump_genpropx10_90_r", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_90_r"], "sdr_mp_infil_ac130_jump_90_r", var_6c53fff8fbaa5143];
  }

  if(dotright > 0) {
    return ["sdr_mp_infil_ac130_jump_genpropx10_180_l", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_180_l"], "sdr_mp_infil_ac130_jump_180_l", var_6c53fff8fbaa5143];
  }

  return ["sdr_mp_infil_ac130_jump_genpropx10_180_r", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_180_r"], "sdr_mp_infil_ac130_jump_180_r", var_6c53fff8fbaa5143];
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