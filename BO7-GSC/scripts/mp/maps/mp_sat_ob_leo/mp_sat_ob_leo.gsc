/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo.gsc
***********************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\ob\jailbreak_machine.gsc;
#using script_3d4b3584d0660f20;
#using script_441ed1e831256735;
#using script_b6e1b91bd537d5b;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ob_leo\mp_sat_ob_leo_audio;

#namespace mp_sat_ob_leo;

function main() {
  level.var_a67a07be9f1df1cc = 1;
  precacheshader("compass_map_mp_sat_ob_leo");
  namespace_ffc8435b0f244783::main();
  load::main();
  level._effect["menendez_disappear"] = loadfxasset("vfx_mp_wc_leo_nic_character_spawn_cradle");
  level._effect["menendez_summon"] = loadfxasset("vfx_mp_wc_leo_nic_menendez_summon_cradle");
  level._effect["blinking_red_light"] = loadfxasset("vfx_iw9_level_global_blinking_red_light");
  level._effect["blinking_white_light"] = loadfxasset("vfx_core_vehicle_aircraft_light_white_blink_lit");
  level._effect["player_machete_marker"] = loadfxasset("vfx_sat_wc_leo_target_killstreak_machete_white");
  level overlord::function_ddcc4b96977bcf4a(["ob/overlord_ob.csv", "ob/overlord_ob_leo.csv"]);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  function_950f91fbcc054ac4();
  function_dbfeeac249797239();
  level.Leo = spawnStruct();
  level thread namespace_9ecaa3f24c4e395f::function_8cf7281eaa34cdc4();
  level thread namespace_9ecaa3f24c4e395f::function_eb8dcfcada984e40();
  level thread function_791492f0fee0bc5e();
  level thread namespace_4fae4dbdcfe7db94::function_114cdd1a4d524d36();
  level thread namespace_4fae4dbdcfe7db94::function_f623e63eb7c1489d();
  thread namespace_4fae4dbdcfe7db94::function_3b1db922e1a57bc8();
  setdvarifuninitialized(@ "hash_ca08f59b64628422", "sat_leo_outro");
  level.default_goalradius = 128;
  level.var_8899b54bb25b4c92 = "white";

  if(ob::nightmare()) {
    level.gametypebundle.var_e6dcd9048a0034b = 0;
    setgameprops(%"mp_sat_ob_virgo_nightmare");
    var_ebf896695bc2833d = getEntArray("nm_exploit_clip", "targetname");

    foreach(clip in var_ebf896695bc2833d) {
      clip.origin += (0, 0, 256);
    }

    var_789e227563a429bc = getEntArray("nm_exploit_model", "targetname");

    foreach(model in var_789e227563a429bc) {
      model.origin += (0, 0, 256);
    }

    return;
  }

  var_ebf896695bc2833d = getEntArray("nm_exploit_clip", "targetname");

  foreach(clip in var_ebf896695bc2833d) {
    clip delete();
  }

  var_789e227563a429bc = getEntArray("nm_exploit_model", "targetname");

  foreach(model in var_789e227563a429bc) {
    model delete();
  }
}

function function_dbfeeac249797239() {
  callback::add(#"player_spawned", &namespace_4fae4dbdcfe7db94::player_setup);

  if(!ob::nightmare()) {
    level thread function_26d4345393086bd3();
    namespace_3d0e89fcae161ec7::function_7c9d046e3ec59f53();
    namespace_3d0e89fcae161ec7::function_8efae75b2bbd10f();
  } else {
    namespace_3d0e89fcae161ec7::function_d64c96fadd5aae1b();
  }

  namespace_3d0e89fcae161ec7::function_26c9c0f6bd70a428();
  level thread ob_gametype_story_mission::function_a535ecaaab8427b7();

  thread function_9d4b3c602ee56afe();
  thread function_8abe061d826dd0f3();
}

function function_26d4345393086bd3() {
  utility::flag_wait("scriptables_ready");
  scriptables = getentitylessscriptablearray("leo_jailbreak", "script_noteworthy");

  if(scriptables.size > 0) {
    scriptables[0] jailbreak_machine::init(0, 1, 1);
  }
}

function function_950f91fbcc054ac4() {
  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level callback::callback("region_difficulties_registered");
  }
}

function function_791492f0fee0bc5e() {
  compass::setupminimap("compass_map_mp_sat_ob_leo");
  level utility::flag_wait_or_timeout("story_mission_party_check_complete", 15);
  wait 1;
  compass::function_d876edab17bb774();
}

function function_9d4b3c602ee56afe() {
  setdevdvarifuninitialized(@ "hash_64cde311e2354de6", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_e524988145d4bac3", "<dev string:x24>");
  var_72b946e7b2453d02 = utility::getStruct("<dev string:x26>", "<dev string:x46>");
  var_c6e451950b363145 = utility::getStruct("<dev string:x51>", "<dev string:x46>");

  if(!isDefined(var_72b946e7b2453d02)) {
    return;
  }

  while(true) {
    if(getdvarint(@ "hash_64cde311e2354de6") == 1) {
      if(!level utility::flag("<dev string:x6f>")) {
        if(var_c6e451950b363145 scene::get_state() == "<dev string:x81>") {
          var_c6e451950b363145 scene::stop();
        }

        utility::stop_exploder("<dev string:x89>");
        level utility::flag_clear("<dev string:x9f>");
        setDvar(@ "hash_e524988145d4bac3", 0);
        var_72b946e7b2453d02 thread scene::play();
        level utility::flag_set("<dev string:x6f>");
        waitframe();
        var_72b946e7b2453d02 scene::stop();
        level.players[0] setOrigin((3584, 3136, -40968));
        level.players[0] setplayerangles((0, 180, 0));
      }
    } else if(getdvarint(@ "hash_64cde311e2354de6") == 0) {
      if(level utility::flag("<dev string:x6f>")) {
        if(var_72b946e7b2453d02 scene::get_state() == "<dev string:x81>") {
          var_72b946e7b2453d02 scene::stop();
        }

        level utility::flag_clear("<dev string:x6f>");
      }
    }

    if(getdvarint(@ "hash_e524988145d4bac3") == 1) {
      if(!level utility::flag("<dev string:x9f>")) {
        if(var_72b946e7b2453d02 scene::get_state() == "<dev string:x81>") {
          var_72b946e7b2453d02 scene::stop();
        }

        level utility::flag_clear("<dev string:x6f>");
        setDvar(@ "hash_64cde311e2354de6", 0);
        namespace_4fae4dbdcfe7db94::function_7ef23a62d6556750();
        namespace_4fae4dbdcfe7db94::function_b11f02a770404e83(1, 0.05);

        foreach(struct in level.var_6e37e4867416dc04) {
          var_2625efdafde82b32 = getEntArray(struct.target, #targetname);

          foreach(ent in var_2625efdafde82b32) {
            if(isDefined(ent)) {
              ent hide();
            }
          }
        }

        var_c6e451950b363145 thread scene::play();
        utility::exploder("<dev string:x89>");
        level utility::flag_set("<dev string:x9f>");
        waitframe();
        var_c6e451950b363145 scene::stop();
      }
    } else if(getdvarint(@ "hash_e524988145d4bac3") == 0) {
      if(level utility::flag("<dev string:x9f>")) {
        if(var_c6e451950b363145 scene::get_state() == "<dev string:x81>") {
          var_c6e451950b363145 scene::stop();
        }

        utility::stop_exploder("<dev string:x89>");
        level utility::flag_clear("<dev string:x9f>");
      }
    }

    wait 0.5;
  }
}

function function_8abe061d826dd0f3() {
  setdevdvarifuninitialized(@ "hash_8654b7e8fa452fff", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_3281ead04b48dd20", "<dev string:x24>");
  setdevdvarifuninitialized(@ "hash_82fe9148b4aeae78", "<dev string:x24>");
}

# /