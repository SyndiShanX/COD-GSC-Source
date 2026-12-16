/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo.gsc
***************************************************************/

#using scripts\mp\overlord.gsc;
#using script_34b50456e3922412;
#using script_50fb9476adfdc82b;
#using script_7dfad52114571a85;
#using script_cea808c219d9690;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_audio;
#using scripts\mp\maps\mp_sat_ob_virgo\mp_sat_ob_virgo_lighting;

#namespace mp_sat_ob_virgo;

function main() {
  level.var_a67a07be9f1df1cc = 1;
  precacheshader("compass_map_mp_sat_ob_virgo");
  namespace_2e934bd8682aa640::main();
  namespace_bab338b0011a8736::main();
  load::main();
  function_950f91fbcc054ac4();
  level overlord::function_ddcc4b96977bcf4a(["ob/overlord_ob.csv", "ob/overlord_ob_virgo.csv"]);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setdvarifuninitialized(@ "hash_ca08f59b64628422", "sat_virgo_outro");
  function_2637c8558cf2b37c();

  if(!ob::nightmare()) {
    callback::add(#"player_spawned", &namespace_61df759ff4848e08::function_ac8a27a537d8ac9c);
  }

  namespace_61df759ff4848e08::function_80ec39a335250bac();
  namespace_61df759ff4848e08::init_vehicles();
  namespace_a445344683b95f2d::function_f6bafdf6a70fee60();
  namespace_61df759ff4848e08::function_62429e1b1c34454c();
  namespace_61df759ff4848e08::function_b1fc65a6ea673a38();
  setgameprops(%"mp_sat_ob_virgo");
  level.Virgo = spawnStruct();
  level thread namespace_61df759ff4848e08::function_3af329f7a69f7b06();
  level thread namespace_61df759ff4848e08::function_dbc4595e2e99750();
  level.default_goalradius = 128;
  level thread function_7840c7aae8b9fe1d();

  if(ob::nightmare()) {
    level._effect["enemy_vfx"] = loadfxasset("vfx_sat_wc_ai_cradle_spawn_burst_med_01");
    level.gametypebundle.var_e6dcd9048a0034b = 0;
    setgameprops(%"mp_sat_ob_virgo_nightmare");
    return;
  }

  thread function_5fb3a8c37ab7de60();
}

function function_7840c7aae8b9fe1d() {
  compass::setupminimap("compass_map_mp_sat_ob_virgo");
  level utility::flag_wait_or_timeout("story_mission_party_check_complete", 15);
  wait 1;
  compass::function_d876edab17bb774();
}

function function_950f91fbcc054ac4() {
  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level callback::callback("region_difficulties_registered");
  }
}

function function_2637c8558cf2b37c() {
  if(!ob::nightmare()) {
    namespace_ad09a443c9b6429e::function_dde497892d9a4eca();
    namespace_ad09a443c9b6429e::function_2410a69c1fa2d233();
    namespace_ad09a443c9b6429e::function_e15d9f76a8b270bd();
  } else {
    namespace_ad09a443c9b6429e::function_b22efc63f5e59851();
  }

  namespace_ad09a443c9b6429e::function_47f8cd4d310fc003();
  level thread ob_gametype_story_mission::function_a535ecaaab8427b7();
}

function function_5fb3a8c37ab7de60() {
  var_27dc14fa7d0d9942 = getscriptablearray("jpn_start_gen", #targetname);
  garden_gen = getscriptablearray("garden_gen", #targetname);
  var_4a77c5e7c085af87 = getscriptablearray("hut_gen", #targetname);
  var_227d1f2d7283e328 = getscriptablearray("parking_gen", #targetname);
  models = getEntArray("nm_gen_model", "script_noteworthy");
  clips = getEntArray("nm_gen_clip", "targetname");
  container = getEntArray("nm_jpn_abom_container", "targetname");
  var_40bc9f1d0538f79 = getEntArray("nm_jpn_abom_container_clips", "targetname");
  new_array = arraycombine(models, clips, container, var_40bc9f1d0538f79);
  scriptable_array = arraycombine(garden_gen, var_4a77c5e7c085af87, var_227d1f2d7283e328, var_27dc14fa7d0d9942);

  foreach(g in scriptable_array) {
    if(isDefined(g)) {
      g setscriptablepartstate("force_field_power_supply", "off");
    }
  }

  foreach(ent in new_array) {
    if(isDefined(ent)) {
      ent delete();
    }
  }

  clip = getEnt("nm_jpn_start_clip", "targetname");

  if(isDefined(clip)) {
    clip delete();
  }

  var_8ed2a1b4ec85d890 = getEnt("nm_boss_button", "targetname");

  if(isDefined(var_8ed2a1b4ec85d890)) {
    var_8ed2a1b4ec85d890 delete();
  }

  truck = getEnt("nm_la_truck", "targetname");
  var_8cde3cca7daf6b6d = getEnt("nm_la_truck_clips", "targetname");

  if(isDefined(truck)) {
    truck delete();
  }

  if(isDefined(var_8cde3cca7daf6b6d)) {
    var_8cde3cca7daf6b6d delete();
  }

  var_73dbc68de7b1f4f8 = getEnt("nm_la_truck_2", "targetname");
  var_d16d56e21c78f118 = getEnt("nm_la_truck_2_clips", "targetname");

  if(isDefined(var_73dbc68de7b1f4f8)) {
    var_73dbc68de7b1f4f8 delete();
  }

  if(isDefined(var_d16d56e21c78f118)) {
    var_d16d56e21c78f118 delete();
  }

  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_start", #targetname);
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_1", #targetname);
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_2", #targetname);
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_3", #targetname);
}