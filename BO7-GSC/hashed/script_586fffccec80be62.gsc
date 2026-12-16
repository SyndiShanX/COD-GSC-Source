/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_586fffccec80be62.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_34b50456e3922412;
#using script_49e4a4c208f44b76;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\chyron;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;

#namespace namespace_602eac590c396927;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_3982de3bfbc906de", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_NM_JPN";
  activity_common::registeractivitytype("OB_VIRGO_NM_JPN", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_JPN", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_JPN", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_JPN", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_VIRGO_NM_JPN");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9aa246a2cd18b18();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];

  if(!ob::nightmare()) {
    activity_instance waittill(#"_never_");
  }

  activity_instance thread function_74558de0340b871();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {}

function function_d9aa246a2cd18b18() {}

function function_283298f8179649fe() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level thread namespace_a350a26c6d662a6a::function_be0e9dd8c09bbe32();
}

function function_74558de0340b871() {
  activity_instance = self;
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_VIRGO_NM_JPN";
  function_283298f8179649fe();
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  thread namespace_f2edc2f859db17b9::function_fa12be8cccf8e03();
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("on", "jpn_wall_start", #targetname);
  var_ddf418d05908b2d6 = utility::getStruct("nm_jpn_case", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    level thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_vision_pulse", "super_active_camo", #"default");
  }

  level thread ob_story_mission_utils::function_e6799e9a19df2365("nm_jpn_cache", %"itemspawnlist:ob_sat_items_equipment", 2);

  if(level.players.size > 2) {
    var_83fb2972126d7a2 = 2;
  }

  if(level.players.size <= 2) {
    var_83fb2972126d7a2 = 3;
  }

  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_driveway", "flag_nm_barge_complete", 1, undefined, undefined, undefined, var_83fb2972126d7a2);
  chyron::function_d41002779543c80e(undefined, 0.01, 0.01);
  gate = getEnt("japan_garden_gate", "targetname");

  if(isDefined(gate)) {
    gate delete();
  }

  var_d965643ab26fafc = getEnt("script_brush_japan_fight", "targetname");

  if(isDefined(var_d965643ab26fafc)) {
    var_d965643ab26fafc delete();
  }

  var_6d9abb9cdad5eb46 = getEnt("jpn_parking_forklift", "targetname");

  if(isDefined(var_6d9abb9cdad5eb46)) {
    var_6d9abb9cdad5eb46 delete();
  }

  trucks = getEntArray("virgo_jpn_trucks", "targetname");
  var_1dcd194de34ceffa = getEntArray("virgo_jpn_trucks_clips", "targetname");

  foreach(clip in var_1dcd194de34ceffa) {
    if(isDefined(clip)) {
      clip connectpaths();
      waitframe();
      clip delete();
    }
  }

  foreach(truck in trucks) {
    if(isDefined(truck)) {
      truck delete();
    }
  }

  level.var_b665aa562eab878e = getEnt("nm_abom_trigger", "targetname");

  if(isDefined(level.var_b665aa562eab878e)) {
    level.var_b665aa562eab878e utility::trigger_off();
  }

  level thread function_b8ca9865f3e5c31b();
  level thread function_eb093890f173a38b();
  function_374817da884d7814(undefined, "nm_overlord_glich_start");
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  function_da16d9dabe0dfe13("jpn_nm_activity", %"hash_3bf31e4ce3a428b6");
  wait 4.5;
  thread function_1d876dc232998589();
  ob_gametype_story_mission::function_b69ee4ccc5e7a2ae("OB_VIRGO_NM_JPN_ABOM");
  level utility::exploder("fx_freeway_crashsite_bc");
  level utility::exploder("fx_freeway_crashsite");
  level utility::exploder("fx_drone_crash");
  function_22718d0054fdad84("nm_jpb_abom_struct", "sat_spawner_zombie_abom_toxic_hvt_ob", "jpn_nm_boss", undefined, %"hash_3bf31d4ce3a42703", "nm_jpn_circle_struct");
  function_a25acb62ddab20e2("nm_minion_zombie", 0);
  function_a25acb62ddab20e2("nm_minion_zombie_2", 0);
  namespace_f2edc2f859db17b9::nightmare_teleport("OB_VIRGO_NM_LA");
  level utility::flag_set("flag_nm_jpn_complete");
  level thread namespace_f2edc2f859db17b9::function_5dd43e7cb0682d57("nm_jpb_abom_struct", "OB_VIRGO_NM_LA");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_b8ca9865f3e5c31b() {
  target = utility::getStruct("starting_gen_spawn", "targetname");
  array = getEntArray("jpn_start_gen", "targetname");

  if(isDefined(target)) {
    var_e5c58e558239c75c = function_47c86977a18df38b(array, target.origin);
    obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(var_e5c58e558239c75c.origin, 24);
  }

  level utility::flag_wait("start_power_hunt_nm");

  if(isDefined(var_e5c58e558239c75c)) {
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
    playFX(level._effect["enemy_vfx"], var_e5c58e558239c75c.origin + (0, 0, 32));
    var_e5c58e558239c75c delete();
  }

  clip = getEnt("nm_jpn_start_clip", "targetname");

  if(isDefined(clip)) {
    clip delete();
  }

  if(isDefined(target)) {
    thread function_63f351724bc5b16a(target);
  }
}

function function_374817da884d7814(timer = 20, ref) {
  if(isDefined(ref)) {
    namespace_f2edc2f859db17b9::function_70467d6be224da52(ref);
  }

  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_sector_start");
  ob_story_mission_utils::function_689502f655e7322f(%"hash_5d225874b0380a76");
  utility::flag_wait_or_timeout("start_power_hunt_nm", timer);
  ob_story_mission_utils::function_94bd9141862a4ba6(level.players);
  wait 0.5;
}

function function_eb093890f173a38b() {
  clip = getEnt("clip_garden_door", "targetname");
  scene_struct = utility::getStruct("script_struct_puzzle_door", "targetname");

  if(isDefined(scene_struct)) {
    scene_struct thread scene::play(undefined, "exit", "scene_sat_virgo_puzzle_doors");
  }

  if(isDefined(clip)) {
    clip delete();
  }
}

function function_1d876dc232998589() {
  button = getEnt("nm_boss_button", "targetname");
  var_56443bb309bbe166 = utility::getStruct("nm_boss_button_struct", "targetname");

  if(!isDefined(button) || !isDefined(var_56443bb309bbe166)) {
    utility::flag_set("abom_released");
    return;
  }

  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(button.origin);
  utility::flag_wait("abom_released");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
}

function function_703d63fc5b64ec19(player) {
  utility::flag_set("abom_released");
}

function function_22718d0054fdad84(var_e04c0425c57a325, var_5e77624b2a04adb5 = "sat_spawner_zombie_mimic_ob", var_b17f6dae1a6fddcc, var_1cd67039bb7e233d = 1, var_fe1f2d43c5caacde, var_fcb964ac6f23a112) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_miniboss_start");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  level utility::flag_clear("nightmare_encouter_done");
  obj = var_fe1f2d43c5caacde ?? % "hash_58ceb76ce380e3be";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();

  if(isDefined(level.var_b665aa562eab878e)) {
    level.var_b665aa562eab878e utility::trigger_on();
  }

  wait 1;

  if(isDefined(var_fcb964ac6f23a112)) {
    var_631693a2a75f9966 = 10;
    start_radius = 6000;
    radius = 800;
    circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_fcb964ac6f23a112.origin, start_radius);
    circle brcirclemoveTo(var_fcb964ac6f23a112.origin[0], var_fcb964ac6f23a112.origin[1], radius, var_631693a2a75f9966);
    level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_fcb964ac6f23a112.origin, var_fcb964ac6f23a112.origin, start_radius, radius, var_631693a2a75f9966);
  }

  utility::flag_wait("abom_released");
  function_c6ab690d8fd83913();
  result = level.var_59f362bdb847f822;

  if(!isDefined(result)) {
    result = 1;
  }

  team = "team_two_hundred";
  spawn_pos = getclosestpointonnavmesh(var_e04c0425c57a325[0].origin);
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  var_75c09537c5af1737 = mp_agent::spawnnewagentaitype(var_5e77624b2a04adb5, spawn_pos, var_e04c0425c57a325[0].angles, team);
  var_75c09537c5af1737 namespace_f2edc2f859db17b9::function_d2101c607d6cab99(result);
  var_75c09537c5af1737.var_be5ccf6d16f6b59e = 1;
  level.var_4805218da92045b4 = var_75c09537c5af1737.health;
  var_75c09537c5af1737 thread function_15f55bca883ebf72();
  var_75c09537c5af1737.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_1479331fab8bab62");
  var_75c09537c5af1737.var_24954f14e27b448d = 1;
  var_75c09537c5af1737 hudoutlineenable("outline_depth_red");
  var_75c09537c5af1737 zombie_utils::function_a8ce00e0448cb6f0("sprint", "aitype_default", 0);
  var_75c09537c5af1737 enabletraversals(0);
  thread namespace_f2edc2f859db17b9::function_71a629495c527f04(var_75c09537c5af1737);
  var_75c09537c5af1737 thread function_86ad98c896fd55fc();
  level.var_75c09537c5af1737 = var_75c09537c5af1737;
  walls = getEntArray("nm_jpn_container_cradle_wall", "script_noteworthy");

  foreach(wall in walls) {
    if(isDefined(wall)) {
      wall delete();
    }
  }

  level utility::flag_set("nightmare_encouter_active");

  if(var_1cd67039bb7e233d) {
    level.var_6300fea966601734 = [3, 6, 8, 10];
    thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "nightmare_encouter_done");
  }

  var_75c09537c5af1737 waittill(#"death");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }

  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"stop_circle");
  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead");
}

function function_15f55bca883ebf72() {
  self endon(#"death");
  phases = 4;
  thread function_faf6dde69b942000(phases);
  thread function_a87505e13f037c4f();

  while(true) {
    self waittill(#"hash_b92be75ac8e15ac7");

    switch (level.var_f2d2ff8771f5c297) {
      case 1:
        thread function_83513074a5553505(phases);
        break;
      case 2:
        thread function_83512d74a5552e6c(phases);
        break;
      case 3:
        thread function_83512e74a555309f(phases);
        break;
      case 4:
        wait 1;
        break;
      default:
        wait 1;
        break;
    }

    iprintln("<dev string:x24>");
  }
}

function function_faf6dde69b942000(var_46d1b44fc5e4eb7b = 4) {
  var_75c09537c5af1737 = self;
  var_75c09537c5af1737 endon(#"death");
  var_bf1316595b384341 = var_75c09537c5af1737.health;
  var_abbebdb114e4f57f = 1;

  while(isalive(var_75c09537c5af1737)) {
    while(var_abbebdb114e4f57f < var_46d1b44fc5e4eb7b + 1) {
      var_1b427daee5caa57c = var_bf1316595b384341 - var_bf1316595b384341 / var_46d1b44fc5e4eb7b * var_abbebdb114e4f57f;

      while(var_75c09537c5af1737.health > var_1b427daee5caa57c) {
        waitframe();
      }

      level.var_f2d2ff8771f5c297 = var_abbebdb114e4f57f;
      var_75c09537c5af1737 notify(#"hash_b92be75ac8e15ac7");
      var_abbebdb114e4f57f++;
    }
  }
}

function function_83513074a5553505(var_46d1b44fc5e4eb7b) {
  var_75c09537c5af1737 = self;
  var_75c09537c5af1737 endon(#"death");

  while(level.var_f2d2ff8771f5c297 == 1) {
    namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(var_75c09537c5af1737, var_75c09537c5af1737.origin, (0, 0, 0), "from_zombie_base_toxic", 20, 64, 32, undefined, 1);
    wait 5;
  }
}

function function_83512d74a5552e6c(var_46d1b44fc5e4eb7b) {
  var_75c09537c5af1737 = self;
  var_75c09537c5af1737 endon(#"death");
  function_a25acb62ddab20e2("nm_minion_zombie_2", 1);
  level.var_6300fea966601734 = [8, 12, 16, 20];
  namespace_f2edc2f859db17b9::function_6220fab481566436(0);

  while(level.var_f2d2ff8771f5c297 == 2) {
    namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(var_75c09537c5af1737, var_75c09537c5af1737.origin, (0, 0, 0), "from_zombie_base_toxic", 20, 64, 32, undefined, 1);
    wait 2.5;
  }
}

function function_83512e74a555309f(var_46d1b44fc5e4eb7b) {
  var_75c09537c5af1737 = self;
  var_75c09537c5af1737 endon(#"death");
  var_75c09537c5af1737.var_4bce31da81afb507 = 50;
  var_75c09537c5af1737 zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "super_sprint_fight", 0);

  while(level.var_f2d2ff8771f5c297 == 3) {
    namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(var_75c09537c5af1737, var_75c09537c5af1737.origin, (0, 0, 0), "from_zombie_base_toxic", 20, 64, 32, undefined, 1);
    wait 2;
  }
}

function function_a87505e13f037c4f() {
  var_75c09537c5af1737 = self;
  var_75c09537c5af1737 endon(#"death");

  while(isalive(var_75c09537c5af1737)) {
    self waittill(#"bull_charge_loop_end");
    namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(var_75c09537c5af1737, var_75c09537c5af1737.origin, (0, 0, 0), "from_zombie_base_toxic", 10, 64, 32);
  }
}

function private function_86ad98c896fd55fc() {
  var_a4acf6c520b26c3d = self;
  wait 1;

  if(!isDefined(var_a4acf6c520b26c3d)) {
    return;
  }

  var_a4acf6c520b26c3d function_786bb6aa1b76c7ee("roar_end_time", 4000);
  var_a4acf6c520b26c3d function_786bb6aa1b76c7ee("in_bull_charge", 1);
}

function function_da16d9dabe0dfe13(var_b17f6dae1a6fddcc, var_fe1f2d43c5caacde) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7(undefined, "nm_power_supply_start");
  obj = var_fe1f2d43c5caacde ?? % "hash_6531ee359f17a7aa";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(220);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  level utility::flag_set("nightmare_encouter_active");
  level utility::flag_set("power_hunt_event");
  level utility::flag_wait("start_power_hunt_nm");
  level.var_6300fea966601734 = [2, 4, 6, 8];
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a(var_b17f6dae1a6fddcc, "flag_flowers_killed", undefined, 3);
  function_40d1c996d99ab6b("garden_gen");
  level.var_9a7facf0cbad27fd = &namespace_f2edc2f859db17b9::function_51ac155be471a4fb;
  var_198e4e540b7816d = level.var_7970c2d7c1911118;
  level.var_7970c2d7c1911118 = utility::getStruct("nm_jpn_spawn_1_struct", "targetname");

  if(!isDefined(level.var_7970c2d7c1911118)) {
    level.var_7970c2d7c1911118 = var_198e4e540b7816d;
  }

  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a((43138, -45514, 438));
  function_a2c0cfb8e8fbf2b1("hut_gen");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  var_198e4e540b7816d = level.var_7970c2d7c1911118;
  struct = spawnStruct();
  struct.origin = (43128, -44364, 96);
  struct.angles = (0, 90, 0);
  level.var_7970c2d7c1911118 = struct;

  if(!isDefined(level.var_7970c2d7c1911118)) {
    level.var_7970c2d7c1911118 = var_198e4e540b7816d;
  }

  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a((43222, -43896, 438));
  function_990acb141ee3ca1("parking_gen");
  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level notify(#"hash_64413f8853d99e37");
  level thread function_6488d9399373bcac();
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("flag_flowers_killed");
  level notify(#"hash_aefc5c470125baf8");
  level notify(#"stop_circle");
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c(undefined, "nm_power_supply_end");
}

function function_6488d9399373bcac() {
  if(isDefined(level.var_395ee7a7c5dbd208)) {
    level.var_395ee7a7c5dbd208 = utility::array_removedead_or_dying(level.var_395ee7a7c5dbd208);

    foreach(agent in level.var_395ee7a7c5dbd208) {
      if(isalive(agent)) {
        agent thread function_2ef3f21c0f62e537();
      }
    }
  }
}

function function_2ef3f21c0f62e537() {
  agent = self;
  wait randomfloatrange(0.1, 0.3);
  playFX(level._effect["enemy_vfx"], agent.origin);
  agent kill();
}

function function_e62b0511fe001bd5(color = "outline_depth_cyan") {
  flowers = [];
  flowers[flowers.size] = "garden_flower_a";
  flowers[flowers.size] = "garden_flower_b";
  flowers[flowers.size] = "garden_flower_c";
  flowers[flowers.size] = "garden_flower_d";
  level.var_6d9a23107f9757f4 = 0;
  level.var_3bc8f455e56fda5 = flowers.size;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6d9a23107f9757f4, level.var_3bc8f455e56fda5);

  for(i = 0; i < flowers.size; i++) {
    thread namespace_f2edc2f859db17b9::function_9b0cb421f6954d0(flowers[i], color, "team_two_hundred");
  }

  while(level.var_6d9a23107f9757f4 < flowers.size) {
    wait 0.5;
  }

  wait 1;
}

function function_48f924397b3708d3(color = "outline_depth_cyan") {
  flowers = [];
  flowers[flowers.size] = "botanical_flower_a";
  flowers[flowers.size] = "botanical_flower_b";
  flowers[flowers.size] = "botanical_flower_c";
  flowers[flowers.size] = "botanical_flower_d";
  level.var_6d9a23107f9757f4 = 0;
  level.var_3bc8f455e56fda5 = flowers.size;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6d9a23107f9757f4, level.var_3bc8f455e56fda5);

  for(i = 0; i < flowers.size; i++) {
    thread namespace_f2edc2f859db17b9::function_9b0cb421f6954d0(flowers[i], color, "team_two_hundred");
  }

  while(level.var_6d9a23107f9757f4 < flowers.size) {
    wait 0.5;
  }

  wait 1;
}

function function_9e3992118b0e403(color = "outline_depth_cyan") {
  flowers = [];
  flowers[flowers.size] = "driveway_flower_a";
  flowers[flowers.size] = "driveway_flower_b";
  flowers[flowers.size] = "driveway_flower_c";
  flowers[flowers.size] = "driveway_flower_d";
  flowers[flowers.size] = "driveway_flower_e";
  flowers[flowers.size] = "driveway_flower_f";
  level.var_6d9a23107f9757f4 = 0;
  level.var_3bc8f455e56fda5 = flowers.size;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_6d9a23107f9757f4, level.var_3bc8f455e56fda5);

  for(i = 0; i < flowers.size; i++) {
    thread namespace_f2edc2f859db17b9::function_9b0cb421f6954d0(flowers[i], color, "team_two_hundred");
  }

  while(level.var_6d9a23107f9757f4 < flowers.size) {
    wait 0.5;
  }
}

function function_40d1c996d99ab6b(targetname) {
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("on", "jpn_wall_1", #targetname);
  var_c1f2d13891715df0 = [];
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "garden_gen_a";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "garden_gen_b";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "garden_gen_c";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "garden_gen_d";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "garden_gen_e";
  level.var_a2d0cc6cadd7d1db = 0;
  level.var_6e14f7906bf9e064 = var_c1f2d13891715df0.size;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_a2d0cc6cadd7d1db, level.var_6e14f7906bf9e064);
  garden_gen = getscriptablearray(targetname, #targetname);
  models = getEntArray(targetname, "targetname");
  var_81a99f7382e368df = getEntArray("nm_gen_clip", "targetname");
  models = arrayremove(models, garden_gen);
  result = function_bada281df76923db(garden_gen, models, 6);
  garden_gen = result.var_8b3f350d65110c5d;
  models = result.models;
  var_81a99f7382e368df = result.clips;

  foreach(model in models) {
    if(isDefined(model)) {
      level utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", model);
    }
  }

  while(level.var_a2d0cc6cadd7d1db < var_c1f2d13891715df0.size) {
    foreach(g in garden_gen) {
      if(g getscriptablepartstate("force_field_power_supply", 1) == "destroyed" && !g.destroyed) {
        g.destroyed = 1;
        model = function_47c86977a18df38b(models, g.origin, 128);

        if(isDefined(model)) {
          if(isDefined(model.target)) {
            target = utility::getStruct(model.target, "targetname");
          }

          level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", model);
          level utility::callsharedfunc(#"vision_pulse", #"hash_ed694d536b107c46", model);
          playFX(level._effect["enemy_vfx"], model.origin + (0, 0, 32));
          model delete();
        }

        clip = function_47c86977a18df38b(var_81a99f7382e368df, g.origin, 128);

        if(isDefined(clip)) {
          clip delete();
        }

        level.var_a2d0cc6cadd7d1db++;
        ob_story_mission_utils::function_315d79883d962ba7(level.var_a2d0cc6cadd7d1db, level.var_6e14f7906bf9e064);
        thread function_63f351724bc5b16a(target);
      }
    }

    wait 0.5;
  }

  clip = getEnt("nm_jpn_wall_1_clip", "targetname");

  if(isDefined(clip)) {
    clip delete();
  }

  thread namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_zone_opened");
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_1", #targetname);
  thread function_edc2f35d92ae544c(garden_gen, models, var_81a99f7382e368df);
  wait 1;
}

function function_a2c0cfb8e8fbf2b1(targetname) {
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("on", "jpn_wall_2", #targetname);
  var_c1f2d13891715df0 = [];
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "hut_gen_a";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "hut_gen_b";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "hut_gen_c";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "hut_gen_d";
  level.var_a2d0cc6cadd7d1db = 0;
  level.var_6e14f7906bf9e064 = var_c1f2d13891715df0.size;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_a2d0cc6cadd7d1db, level.var_6e14f7906bf9e064);
  hut_gen = getscriptablearray(targetname, #targetname);
  models = getEntArray(targetname, "targetname");
  var_81a99f7382e368df = getEntArray("nm_gen_clip", "targetname");
  models = arrayremove(models, hut_gen);
  result = function_bada281df76923db(hut_gen, models, 5);
  hut_gen = result.var_8b3f350d65110c5d;
  models = result.models;
  var_81a99f7382e368df = result.clips;

  foreach(model in models) {
    level utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", model);
  }

  while(level.var_a2d0cc6cadd7d1db < var_c1f2d13891715df0.size) {
    foreach(g in hut_gen) {
      if(g getscriptablepartstate("force_field_power_supply", 1) == "destroyed" && !g.destroyed) {
        g.destroyed = 1;
        model = function_47c86977a18df38b(models, g.origin, 128);

        if(isDefined(model)) {
          if(isDefined(model.target)) {
            target = utility::getStruct(model.target, "targetname");
          } else {
            target = getclosestpointonnavmesh(model.origin);
          }

          level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", model);
          level utility::callsharedfunc(#"vision_pulse", #"hash_ed694d536b107c46", model);
          playFX(level._effect["enemy_vfx"], model.origin + (0, 0, 32));
          model delete();
        }

        clip = function_47c86977a18df38b(var_81a99f7382e368df, g.origin, 128);

        if(isDefined(clip)) {
          clip delete();
        }

        level.var_a2d0cc6cadd7d1db++;
        ob_story_mission_utils::function_315d79883d962ba7(level.var_a2d0cc6cadd7d1db, level.var_6e14f7906bf9e064);
        thread function_63f351724bc5b16a(target);
      }
    }

    wait 0.5;
  }

  thread namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_zone_opened");
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_2", #targetname);
  thread function_edc2f35d92ae544c(hut_gen, models, var_81a99f7382e368df);
  wait 1;
}

function function_990acb141ee3ca1(targetname) {
  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("on", "jpn_wall_3", #targetname);
  var_c1f2d13891715df0 = [];
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "parking_gen_a";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "parking_gen_b";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "parking_gen_c";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "parking_gen_d";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "parking_gen_e";
  var_c1f2d13891715df0[var_c1f2d13891715df0.size] = "parking_gen_f";
  level.var_a2d0cc6cadd7d1db = 0;
  level.var_6e14f7906bf9e064 = var_c1f2d13891715df0.size;
  ob_story_mission_utils::function_315d79883d962ba7(level.var_a2d0cc6cadd7d1db, level.var_6e14f7906bf9e064);
  parking_gen = getscriptablearray(targetname, #targetname);
  models = getEntArray(targetname, "targetname");
  var_81a99f7382e368df = getEntArray("nm_gen_clip", "targetname");
  models = arrayremove(models, parking_gen);
  result = function_bada281df76923db(parking_gen, models, 8);
  parking_gen = result.var_8b3f350d65110c5d;
  models = result.models;
  var_81a99f7382e368df = result.clips;

  foreach(model in models) {
    level utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", model);
  }

  thread function_81c08065979e34b0();

  while(level.var_a2d0cc6cadd7d1db < var_c1f2d13891715df0.size) {
    foreach(g in parking_gen) {
      if(g getscriptablepartstate("force_field_power_supply", 1) == "destroyed" && !g.destroyed) {
        g.destroyed = 1;
        model = function_47c86977a18df38b(models, g.origin, 128);

        if(isDefined(model)) {
          if(isDefined(model.target)) {
            target = utility::getStruct(model.target, "targetname");
          }

          level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", model);
          level utility::callsharedfunc(#"vision_pulse", #"hash_ed694d536b107c46", model);
          playFX(level._effect["enemy_vfx"], model.origin + (0, 0, 32));
          model delete();
        }

        clip = function_47c86977a18df38b(var_81a99f7382e368df, g.origin, 128);

        if(isDefined(clip)) {
          clip delete();
        }

        level.var_a2d0cc6cadd7d1db++;
        ob_story_mission_utils::function_315d79883d962ba7(level.var_a2d0cc6cadd7d1db, level.var_6e14f7906bf9e064);
        thread function_63f351724bc5b16a(target);
      }
    }

    wait 0.5;
  }

  level thread namespace_f2edc2f859db17b9::function_7e4765db24e0ee73("off", "jpn_wall_3", #targetname);
  thread function_edc2f35d92ae544c(parking_gen, models, var_81a99f7382e368df);
  wait 1;
}

function function_63f351724bc5b16a(target) {
  team = "team_two_hundred";

  if(!isDefined(level.var_395ee7a7c5dbd208)) {
    level.var_395ee7a7c5dbd208 = [];
  }

  count = 2;

  for(i = 0; i < count; i++) {
    if(isDefined(target)) {
      spawn_pos = getclosestpointonnavmesh(target.origin);
    } else {
      return;
    }

    playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
    zombie = mp_agent::spawnnewagentaitype("sat_spawner_zombie_base_armored_heavy_ob", spawn_pos, (0, 0, 0), team);
    zombie zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "super_sprint_fight", 99);

    if(isDefined(zombie)) {
      level.var_395ee7a7c5dbd208[level.var_395ee7a7c5dbd208.size] = zombie;
    }
  }
}

function function_81c08065979e34b0() {
  if(!isDefined(level.var_395ee7a7c5dbd208)) {
    level.var_395ee7a7c5dbd208 = [];
  }

  utility::flag_wait("spawn_jpn_mimic");
  spawn_pos = getclosestpointonnavmesh((43142, -44258, 86));
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  Mimic = mp_agent::spawnnewagentaitype("sat_spawner_zombie_mimic_hvt_ob", spawn_pos, (0, 270, 0), "team_two_hundred");

  if(isDefined(Mimic)) {
    Mimic zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "super_sprint_fight", 99);
    level.var_395ee7a7c5dbd208[level.var_395ee7a7c5dbd208.size] = Mimic;
  }
}

function function_edc2f35d92ae544c(array, var_756d2f7be327db64, var_81a99f7382e368df) {
  if(isDefined(array)) {
    foreach(g in array) {
      if(g getscriptablepartstate("force_field_power_supply", 1) != "destroyed") {
        g setscriptablepartstate("force_field_power_supply", "off");
        clip = function_47c86977a18df38b(var_81a99f7382e368df, g.origin, 128);
      }

      if(isDefined(clip)) {
        clip delete();
      }
    }
  }

  if(isDefined(var_756d2f7be327db64)) {
    foreach(model in var_756d2f7be327db64) {
      if(isDefined(model)) {
        level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", model);
        level utility::callsharedfunc(#"vision_pulse", #"hash_ed694d536b107c46", model);
        wait 1;
        playFX(level._effect["enemy_vfx"], model.origin + (0, 0, 32));
        model delete();
      }
    }
  }
}

function function_c6ab690d8fd83913() {
  switch (level.players.size) {
    case 1:
      scaler = 0.5;
      break;
    case 2:
      scaler = 0.8;
      break;
    case 3:
      scaler = 1;
      break;
    case 4:
      scaler = 1.5;
      break;
    default:
      scaler = 1;
      break;
  }

  level.var_59f362bdb847f822 = scaler;
}

function function_bada281df76923db(var_30883862600d7802, var_a266d359f9e29f8d, count) {
  result = spawnStruct();
  var_81a99f7382e368df = getEntArray("nm_gen_clip", "targetname");

  if(!isDefined(count)) {
    count = 5;
  }

  var_2d6a08bd5d3dae17 = var_30883862600d7802.size - count;

  if(var_2d6a08bd5d3dae17 <= 0) {
    result.var_8b3f350d65110c5d = var_30883862600d7802;
    result.models = var_a266d359f9e29f8d;
    result.clips = var_81a99f7382e368df;
    return result;
  }

  removed = [];

  while(removed.size < var_2d6a08bd5d3dae17 && var_30883862600d7802.size > 0) {
    idx = randomint(var_30883862600d7802.size);
    removed[removed.size] = var_30883862600d7802[idx];
    var_30883862600d7802 = arrayremove(var_30883862600d7802, var_30883862600d7802[idx]);
  }

  foreach(var_e5c58e558239c75c in removed) {
    model = function_47c86977a18df38b(var_a266d359f9e29f8d, var_e5c58e558239c75c.origin, 128);

    if(isDefined(model)) {
      var_a266d359f9e29f8d = arrayremove(var_a266d359f9e29f8d, model);
      model delete();
    }

    if(isDefined(var_e5c58e558239c75c)) {
      var_30883862600d7802 = arrayremove(var_30883862600d7802, var_e5c58e558239c75c);

      if(var_e5c58e558239c75c getscriptablepartstate("force_field_power_supply", 1) != "destroyed") {
        var_e5c58e558239c75c setscriptablepartstate("force_field_power_supply", "off");
      }

      clip = function_47c86977a18df38b(var_81a99f7382e368df, var_e5c58e558239c75c.origin, 128);

      if(isDefined(clip)) {
        var_81a99f7382e368df = arrayremove(var_81a99f7382e368df, clip);
        clip delete();
      }
    }
  }

  result.var_8b3f350d65110c5d = var_30883862600d7802;
  result.models = var_a266d359f9e29f8d;
  result.clips = var_81a99f7382e368df;
  return result;
}