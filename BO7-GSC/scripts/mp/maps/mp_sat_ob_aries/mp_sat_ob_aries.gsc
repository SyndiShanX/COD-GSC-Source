/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries.gsc
***************************************************************/

#using scripts\mp\overlord.gsc;
#using script_25f60d241ab08921;
#using script_3256648b54dbcce4;
#using script_636bd827a012af12;
#using scripts\mp\telemetry_coop.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ob_aries\mp_sat_ob_aries_audio;
#using scripts\mp\outofbounds;

#namespace mp_sat_ob_aries;

function main() {
  level.var_a67a07be9f1df1cc = 1;
  precacheshader("compass_map_mp_sat_ob_aries");
  namespace_f5fc7cc26a37fd25::main();
  load::main();
  function_950f91fbcc054ac4();
  outofbounds::registeroobentercallback("player", &function_2b21ee45f81825e1);
  level overlord::function_ddcc4b96977bcf4a(["ob/overlord_ob.csv", "ob/overlord_ob_aries.csv"]);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setdvarifuninitialized(@ "hash_ca08f59b64628422", "sat_aries_outro");
  function_b5be2a293295f87b();
  level thread function_b235c904b2fb0fc2();
  level thread function_ffa4ce425b163311();
  setDvar(@ "hash_fbb8d521a6914269", 16);
  setDvar(@ "hash_592417bef799b135", 1);
  setDvar(@ "bg_compassshowenemies", 1);
  level thread ob_story_mission_utils::function_b0bc4cf3be6ad752("OutOfBounds");

  if(!ob::nightmare()) {
    var_f517acbf38e5fe5f = getEntArray("trig_laser_hurt", "targetname");

    foreach(trig in var_f517acbf38e5fe5f) {
      trig delete();
    }

    return;
  }

  var_f517acbf38e5fe5f = getEntArray("trig_laser_hurt", "targetname");

  foreach(trig in var_f517acbf38e5fe5f) {
    trig delete();
  }

  var_b2847202e6ba3325 = getEntArray("trig_boss_hurt", "targetname");

  foreach(trig in var_b2847202e6ba3325) {
    trig delete();
  }
}

function function_950f91fbcc054ac4() {
  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level callback::callback("region_difficulties_registered");
  }
}

function function_b235c904b2fb0fc2() {
  compass::setupminimap("compass_map_mp_sat_ob_aries");
  level utility::flag_wait_or_timeout("story_mission_party_check_complete", 15);
  wait 1;
  compass::function_d876edab17bb774();
}

function function_b5be2a293295f87b() {
  callback::add(#"player_spawned", &namespace_828503b7950aaa5d::player_setup);

  if(!ob::nightmare()) {
    namespace_d79e60c8a8de0591::function_5de80b69cadf84b8();
    namespace_d79e60c8a8de0591::function_962c4f9cb7a921e9();
    namespace_d79e60c8a8de0591::function_26078fc52e194559();
  } else {
    setgameprops(%"mp_sat_ob_virgo_nightmare");
    namespace_d79e60c8a8de0591::function_3fd951b2f2b783a1();
  }

  namespace_d79e60c8a8de0591::function_e436133437cda485();
  level thread ob_gametype_story_mission::function_a535ecaaab8427b7();
}

function function_7be4c04ab57caefa(params) {
  outofbounds::registerentforoob(self, "player");
}

function function_2b21ee45f81825e1(exitnotify, clearnotify, triggertype) {
  telemetry_coop::function_48065623105118c3();
  closest_point = getclosestpointonnavmesh(self.origin);

  if(isDefined(closest_point)) {
    self setOrigin(closest_point + (0, 0, 32));
    self setvelocity((0, 0, 0));
    return;
  }

  a_spawn_points = getspawnarray("mp_ob_spawn_start");
  self setOrigin(a_spawn_points[0].origin + (0, 0, 32));
  self setplayerangles(a_spawn_points[0].angles);
}

function function_ffa4ce425b163311() {
  aries_boss_ai_clips = getEntArray("aries_boss_ai_clips", "targetname");
  var_2e0494c11f965cc6 = getEnt("nm_barge_clip", "targetname");
  var_2c0a9bb9a49960ab = getEntArray("nm_barge_cover", "targetname");
  var_379a42c258a70b6f = getEntArray("nm_barge_cover_clip", "targetname");
  var_c4f24b21d84eefdf = arraycombine(var_2c0a9bb9a49960ab, var_379a42c258a70b6f);

  if(!ob::nightmare()) {
    if(isDefined(aries_boss_ai_clips)) {
      foreach(clip in aries_boss_ai_clips) {
        clip connectpaths();
      }
    }

    if(isDefined(var_2e0494c11f965cc6)) {
      var_2e0494c11f965cc6 disconnectPaths();
      waitframe();
      var_2e0494c11f965cc6 delete();
    }

    if(isDefined(var_c4f24b21d84eefdf)) {
      foreach(cover in var_c4f24b21d84eefdf) {
        cover delete();
      }
    }

    return;
  }

  if(isDefined(var_2e0494c11f965cc6)) {
    var_2e0494c11f965cc6 connectpaths();
    waitframe();
    var_2e0494c11f965cc6 delete();
  }

  if(isDefined(var_c4f24b21d84eefdf)) {
    foreach(cover in var_c4f24b21d84eefdf) {
      cover movez(512, 0.25);
    }
  }

  if(isDefined(var_379a42c258a70b6f)) {
    foreach(clip in var_379a42c258a70b6f) {
      clip disconnectPaths();
    }
  }
}