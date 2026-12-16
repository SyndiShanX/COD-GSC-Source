/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini.gsc
*****************************************************************/

#using scripts\mp\overlord.gsc;
#using script_21f6168ac622f17e;
#using scripts\mp\ob\jailbreak_machine.gsc;
#using script_73b3762a3f857e9f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_fx;

#namespace mp_sat_ob_gemini;

function main() {
  level.var_a67a07be9f1df1cc = 1;
  precacheshader("compass_map_mp_sat_ob_gemini");
  namespace_e4adab557f70d3e0::function_dde9e9b738e845df();
  namespace_e4adab557f70d3e0::function_a3f16c73525b6655();
  namespace_e4adab557f70d3e0::function_ff29aa5831c0eb02();
  namespace_e4adab557f70d3e0::function_3d68a0450cab12f3();
  namespace_9ab9a6b7a34223f8::main();
  load::main();
  function_950f91fbcc054ac4();
  level overlord::function_ddcc4b96977bcf4a(["ob/overlord_ob.csv", "ob/overlord_ob_gemini.csv"]);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setDvar(@ "hash_a5bc4354be7c0fe7", 0);
  setdvarifuninitialized(@ "hash_ca08f59b64628422", "sat_gemini_outro");
  setDvar(@ "hash_e9f70197071b36c9", 1);
  setDvar(@ "bg_compassshowenemies", 1);
  function_df3f1e1aaae33fc2();
  level thread function_b235c904b2fb0fc2();

  if(ob::nightmare()) {
    setgameprops("mp_sat_ob_virgo_nightmare");
    level.gametypebundle.var_e6dcd9048a0034b = 0;
    level.var_f303fef7aac37e7d = 1;
    nm_prison_front_doors = getEntArray("nm_prison_front_doors", "targetname");

    foreach(door in nm_prison_front_doors) {
      door delete();
    }

    m_oscar_ufo = getEnt("m_oscar_ufo", "targetname");

    if(isDefined(m_oscar_ufo)) {
      m_oscar_ufo hide();
    }

    return;
  }

  level thread namespace_3e6626bdf8d0fbba::function_539f246069fd0fa("nm_prison_shield");
  nm_cafeteria_blockers = getEntArray("nm_cafeteria_blockers", "targetname");

  foreach(blocker in nm_cafeteria_blockers) {
    if(isDefined(blocker)) {
      blocker delete();
    }
  }

  nm_cafeteria_blocker_clips = getEntArray("nm_cafeteria_blocker_clips", "targetname");

  foreach(clip in nm_cafeteria_blocker_clips) {
    if(isDefined(clip)) {
      clip delete();
    }
  }

  nm_cafe_flare_model = getEntArray("nm_cafe_flare_model", "targetname");

  foreach(var_bdfed7c115e8be86 in nm_cafe_flare_model) {
    if(isDefined(var_bdfed7c115e8be86)) {
      var_bdfed7c115e8be86 delete();
    }
  }

  thread function_e9890a9628059522();
  m_oscar_ufo = getEnt("m_oscar_ufo", "targetname");

  if(isDefined(m_oscar_ufo)) {
    m_oscar_ufo delete();
  }
}

function function_950f91fbcc054ac4() {
  if(level.var_bb86f77304f193c4.regiondifficultyenabled) {
    level callback::callback("region_difficulties_registered");
  }
}

function function_b235c904b2fb0fc2() {
  compass::setupminimap("compass_map_mp_sat_ob_gemini");
  level utility::flag_wait_or_timeout("story_mission_party_check_complete", 15);
  wait 1;
  compass::function_d876edab17bb774();
}

function function_df3f1e1aaae33fc2() {
  if(!ob::nightmare()) {
    callback::add(#"player_spawned", &namespace_3e6626bdf8d0fbba::player_setup);
    level thread function_26d4345393086bd3();
    namespace_2a93e3dea6adc42e::function_3e73da858166a840();
    namespace_2a93e3dea6adc42e::function_c4b14cf6527efb77();
    namespace_2a93e3dea6adc42e::function_e49a3335192f8ba2();
  } else {
    namespace_2a93e3dea6adc42e::function_de670c7a031e6ad6();
  }

  namespace_2a93e3dea6adc42e::function_9f3cf62b9569d0d8();
  level thread ob_gametype_story_mission::function_a535ecaaab8427b7();
}

function function_26d4345393086bd3() {
  utility::flag_wait("scriptables_ready");
  scriptables = getentitylessscriptablearray("gemini_jailbreak", #script_noteworthy);

  if(scriptables.size > 0) {
    scriptables[0] jailbreak_machine::init(0, 3, 1);
  }
}

function function_e9890a9628059522() {
  bm_nm_cafe_cell = getEnt("bm_nm_cafe_cell", "targetname");

  if(isDefined(bm_nm_cafe_cell)) {
    bm_nm_cafe_cell delete();
  }

  clips = getEntArray("nm_container_glass_clips", "script_noteworthy");

  if(isDefined(clips)) {
    foreach(item in clips) {
      item connectpaths();
    }
  }

  var_e0c6e35a01fb3d9f = getEntArray("nm_tube_main", "targetname");

  if(isDefined(var_e0c6e35a01fb3d9f)) {
    foreach(ent in var_e0c6e35a01fb3d9f) {
      ent delete();
    }
  }

  var_a5f7b1968d9dd21b = getEntArray("cradle_wall_mines", "targetname");

  if(isDefined(var_a5f7b1968d9dd21b)) {
    foreach(wall in var_a5f7b1968d9dd21b) {
      wall delete();
    }
  }
}