/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn.gsc
***********************************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using script_17ecb46df92fab1;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_6e89a33620f0ed2d;
#using script_72c560c01b74f3db;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ob_capricorn\mp_sat_ob_capricorn_audio;

#namespace mp_sat_ob_capricorn;

function main() {
  level.var_a67a07be9f1df1cc = 1;
  namespace_ffc2a71e3b519b58::main();
  load::main();
  function_b235c904b2fb0fc2("restricted_area");
  level._effect["capricorn_boat_lights"] = loadfxasset("vfx_sat_ob_capricorn_patrol_boat_lights");
  level._effect["vfx_sat_core_weapons_muz_ar"] = loadfxasset("vfx_sat_core_weapons_muz_ar");
  level._effect["vfx_sat_core_weapons_muz_sm"] = loadfxasset("vfx_sat_core_weapons_muz_sm");
  level._effect["vfx_sat_core_weapons_muz_sn"] = loadfxasset("vfx_sat_core_weapons_muz_sn");
  level._effect["vfx_sat_core_weapons_muz_ar"] = loadfxasset("vfx_sat_core_weapons_muz_ar");
  level._effect["vfx_sat_core_weapons_muz_la_stisaac"] = loadfxasset("vfx_sat_core_weapons_muz_la_stisaac");
  level._effect["vfx_sat_ob_capricorn_turret_destroy"] = loadfxasset("vfx_sat_ob_capricorn_turret_destroy");
  level.var_5a7959a6b7acf7fd = 1;
  function_950f91fbcc054ac4();
  setdvarifuninitialized(@ "hash_ca08f59b64628422", "sat_capricorn_outro");
  level overlord::function_ddcc4b96977bcf4a(["ob/overlord_ob.csv", "ob/overlord_ob_capricorn.csv"]);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_409cf34875e21eb5 = 0.5;
  level.var_75d8bf80bd40a615 = 175;
  level.var_6dd339a918cc7198 = 64;
  level.var_5ac924e35a6a476 = 0.3;
  level.Capricorn = spawnStruct();
  level.Capricorn.var_5a4cc1c983294d5 = 0;
  utility::registersharedfunc(#"gametype", #"hash_d0ae11f21e6c5ad7", &function_3385d47d2aba9417);
  utility::registersharedfunc(#"gametype", #"hash_b64530c1428fda8", &function_e953c5deb1ba19e8);
  utility::registersharedfunc(#"ai", #"get_aitype_default_spawn_team_sharedfunc", &function_4d67f4920eab933d);
  level thread ob::function_26fd7480f329bfda(["sat_usa_pl_cyan", "sat_chn_pl_gold", "sat_zaf_pl_peach", "sat_usa_pl_orange"]);
  setdvarifuninitialized(@ "hash_ea04b56bf0ddb214", 0);

  if(getdvarint(@ "hash_6a18e4fcb76092c6")) {
    level.onplayerconnect = &function_2113903fa2678482;

    return;
  }

  function_f7cbd36156eb36b0();
}

function private function_3385d47d2aba9417(vehicle, player) {
  if(isDefined(vehicle)) {
    vehicle notify(#"player_enter", player);
    player notify(#"player_enter", vehicle);
  }
}

function function_c89c8c8e27d1c8ec() {
  setDvar(@ "hash_1d03444cd52cc348", 0);
}

function private function_e953c5deb1ba19e8(player) {
  player setsoundsubmix("mp_sat_ob_capricorn_default");
}

function private function_950f91fbcc054ac4() {
  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level callback::callback("region_difficulties_registered");
  }
}

function private function_f7cbd36156eb36b0() {
  callback::add(#"player_spawned", &function_6dc804f1c45d763d);
  namespace_23c896690c713ef2::function_f7cbd36156eb36b0();
  level thread ob_gametype_story_mission::function_a535ecaaab8427b7();
}

function private function_6dc804f1c45d763d(params) {
  params.player clearsoundsubmix("mp_sat_ob_capricorn_emp_explode", 0);
  params.player ob_gametype_story_mission::function_bdbb24f577154fa7("sat_defaultsuit_ob_no_skydiving", 1);
}

function function_b235c904b2fb0fc2(zone_name) {
  volume = getnoentvolumearray("minimap_volume_" + zone_name, "targetname")[0];
  compass::setupminimap("compass_map_mp_sat_ob_capricorn_" + zone_name, undefined, undefined, volume);
}

function function_776ea74dd9e92d46(waitflag, var_c839cdf3f9a8875d, var_1288e7582a6bdb5 = undefined) {
  level utility::flag_wait(waitflag);
  cancel_waypoint_objective_handler(var_c839cdf3f9a8875d, var_1288e7582a6bdb5);
}

function cancel_waypoint_objective_handler(var_c839cdf3f9a8875d, var_1288e7582a6bdb5 = undefined) {
  namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(var_c839cdf3f9a8875d, var_1288e7582a6bdb5);
}

function function_4d67f4920eab933d() {
  return "team_hundred_ninety";
}

function function_128e7dbd16b3d0d9(activityinstance, var_a7e3f21b2148116e, var_9324dbdc8a9851e6) {
  if(getdvarint(@ "hash_8d15b5b3f90ff719", 0) == 1) {
    return;
  }

  var_b3daf67a5a5ba863 = utility::getStructArray(var_a7e3f21b2148116e, "targetname");

  if(!activityinstance.var_41f9287c4987add7) {
    activityinstance.var_41f9287c4987add7 = [];
  }

  if(!activityinstance.var_41f9287c4987add7[var_a7e3f21b2148116e]) {
    activityinstance.var_41f9287c4987add7[var_a7e3f21b2148116e] = {};
  }

  var_8ea06d8443f2de87 = [];

  foreach(node in var_b3daf67a5a5ba863) {
    drone = namespace_afd630c962d60666::function_b6314e90da277a0b(node.script_noteworthy, level.players[0], undefined, node, var_9324dbdc8a9851e6);
    var_8ea06d8443f2de87[var_8ea06d8443f2de87.size] = drone;
  }

  activityinstance.var_41f9287c4987add7[var_a7e3f21b2148116e].var_8ea06d8443f2de87 = var_8ea06d8443f2de87;
}

function function_36a2524eb4edf91a(activityinstance, encounter_name) {
  level waittill(#"hash_a90894fda4feb874");
  encounterid = activityinstance namespace_76de21d55cf80789::function_306a1676777f93e2(encounter_name);

  if(activityinstance.var_9c4a0b2cae577c1b[encounterid]) {
    activityinstance namespace_76de21d55cf80789::function_46dadc3aca2ffac0(encounterid, 0);
  }

  function_37c2c567a08ed046(activityinstance, encounter_name);
}

function function_37c2c567a08ed046(activityinstance, var_a7e3f21b2148116e) {
  if(!activityinstance.var_41f9287c4987add7[var_a7e3f21b2148116e].var_8ea06d8443f2de87) {
    return;
  }

  var_8ea06d8443f2de87 = activityinstance.var_41f9287c4987add7[var_a7e3f21b2148116e].var_8ea06d8443f2de87;

  if(var_8ea06d8443f2de87.size > 0) {
    foreach(drone in var_8ea06d8443f2de87) {
      if(drone && isalive(drone)) {
        drone delete();
      }
    }
  }

  activityinstance.var_41f9287c4987add7[var_a7e3f21b2148116e].var_8ea06d8443f2de87 = [];
}

function function_d1e2187515b5099f(targetname) {
  level utility::flag_wait("scriptables_ready");
  var_bc6fa27befd14d8f = getEntArray(targetname, #targetname);

  foreach(FF in var_bc6fa27befd14d8f) {
    FF.var_51d890fe4a0d83c9 = getscriptablearray(FF.target, #targetname);

    if(isDefined(FF.var_51d890fe4a0d83c9)) {
      foreach(scriptable in FF.var_51d890fe4a0d83c9) {
        if(scriptable.script_noteworthy == "power_supply") {
          scriptable setscriptablepartstate("force_field_power_supply", "destroyed");
        }
      }
    }

    FF namespace_e9f211e55bd34cf6::function_167016d5d5b8a44c();
  }
}

function function_4fb7fff71f7b9c03() {
  allstreamed = 0;

  while(!allstreamed) {
    allstreamed = 1;

    foreach(player in level.players) {
      if(player utility::ent_flag("player_additional_stream_pos_waiting")) {
        allstreamed = 0;
        break;
      }
    }

    if(allstreamed) {
      break;
    }

    wait 0.25;
  }
}

function private function_2113903fa2678482(player) {
  player utility::ent_flag_wait("<dev string:x24>");
  thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 0);
  adddebugcommand("<dev string:x35>");
  thread function_a354f2ba6890269();
}

function private function_a354f2ba6890269() {
  var_ca9cbc82281c6790 = utility::getStruct("<dev string:x3a>");
  var_45c9a84e864902a6 = utility::getStruct("<dev string:x54>");
  ob_story_mission_utils::function_f20a9fe6c594f5b3(1);
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x70>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x76>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x7a>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x7f>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x84>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x91>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:x9e>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:xab>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:xb8>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:xc5>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:xd2>");
  var_45c9a84e864902a6 scene::add_spawn_function(&function_f6e6a22d6746d658, "<dev string:xe0>");

  while(true) {
    if(getdvarint(@ "hash_70c49851c8525226")) {
      var_ca9cbc82281c6790 thread scene::pre_stream_play(2);
      wait 90;
      var_ca9cbc82281c6790 scene::stop();
    }

    if(getdvarint(@ "hash_d86f226668944013")) {
      var_45c9a84e864902a6 scene::pre_stream_play(2);
    }
  }
}

function function_f6e6a22d6746d658() {
  self endon(#"death");
  tag = "<dev string:xee>";

  while(true) {
    self waittill(#"fire");
    linked_ents = self getlinkedchildren();

    if(isDefined(linked_ents[0])) {
      gun = linked_ents[0];
      data = gun function_7ca48b456a70eda7();
      start = gun gettagorigin(tag);
      playFXOnTag(data.var_5f379ea55d1800d6, gun, tag);

      if(soundexists(data.var_7049eff624cd105a)) {
        playsoundatpos(start, data.var_7049eff624cd105a);
      }
    }
  }
}

function function_7ca48b456a70eda7() {
  if(isDefined(self.model)) {
    if(issubstr(self.model, "<dev string:xf8>")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("<dev string:xfe>");
      data.var_7049eff624cd105a = "<dev string:x11a>";
      return data;
    }

    if(issubstr(self.model, "<dev string:x12c>")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("<dev string:x132>");
      data.var_7049eff624cd105a = "<dev string:x14e>";
      return data;
    }

    if(issubstr(self.model, "<dev string:x164>")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("<dev string:x16a>");
      data.var_7049eff624cd105a = "<dev string:x186>";
      return data;
    }

    if(issubstr(self.model, "<dev string:x19c>")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("<dev string:xfe>");
      data.var_7049eff624cd105a = "<dev string:x1a3>";
      return data;
    }

    if(issubstr(self.model, "<dev string:x1ba>")) {
      data = spawnStruct();
      data.var_5f379ea55d1800d6 = utility::getfx("<dev string:x1bf>");
      data.var_7049eff624cd105a = "<dev string:x1e3>";
      return data;
    }
  }
}

function function_3a920e7f3abe6dd5(var_bd3dc139b2001bb2, suffix = "01") {
  if(!getdvarint(@ "hash_66175c5ff0964741", 1)) {
    return 0;
  }

  requestid = ai_spawn_director::function_80502e55e6a8229a(var_bd3dc139b2001bb2);

  while(true) {
    data = ai_spawn_director::function_181ce8ebdc7945c1(requestid);

    if(data.ai.size == data.var_f05db2e05804484d) {
      enemies = data.ai;
      break;
    }

    waitframe();
  }

  var_90dd60545b8c2245 = [];

  foreach(enemy in enemies) {
    if(enemy.script_noteworthy == "anchor_" + suffix) {
      var_216baae8265fb6a = enemy;
    }

    if(enemy.script_noteworthy == "tether_" + suffix) {
      var_90dd60545b8c2245[var_90dd60545b8c2245.size] = enemy;
    }
  }

  if(!isDefined(var_216baae8265fb6a) || !var_90dd60545b8c2245.size) {
    return 0;
  }

  while(!isDefined(var_216baae8265fb6a.enemy)) {
    waitframe();
  }

  namespace_6280c51a6036a58a::function_6198eaa0deba2b53(var_216baae8265fb6a, var_90dd60545b8c2245);
}