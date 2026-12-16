/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_pap_quest.gsc
************************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using script_4bf223434bdc0646;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_assault_rounds.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;

#namespace namespace_b3e148c395ea82a6;

function init() {
  level thread function_fa6edc60a0aca661();
  level thread function_7843016b27de3013();
  level thread function_16f790bb53c4d789();

  if(!game_utility::function_21211f3255f8ea58()) {
    level thread function_30fcd35ebb6e04df();
    level thread function_5bfe964562182de4("off");
  }

  if(!zm_quest::function_b0a5181ebe7bb905() && !getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    if(!isDefined(level.var_1d8bcf5a19244e0e)) {
      level.var_1d8bcf5a19244e0e = spawnStruct();
    }

    level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3 = [];
    level.var_1d8bcf5a19244e0e.var_fcdcd383b4f959ed = "";

    if(!isDefined(level.var_1d8bcf5a19244e0e.var_23edf8dfb11e1bf)) {
      level.var_1d8bcf5a19244e0e.var_23edf8dfb11e1bf = [];
    }

    if(!isDefined(level.var_1d8bcf5a19244e0e.var_8c6c59fc89ab90d1)) {
      level.var_1d8bcf5a19244e0e.var_8c6c59fc89ab90d1 = [];
    }
  }

  if(getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    level.var_1e1564f4cf6aa674 = spawnStruct();
    level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3 = [];
  }

  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_set("pause_ambient_ash");
  level.var_6ad5ce6098db9099 = zm_quest::get_quest(#"hash_83cebfb153a856aa");
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12", &function_7cae64426832e03b, &function_d0c2a44444831980);
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"hash_9ecf3b97fef2ab12", &function_7cae65426832e26e, &function_d0c2a74444832019);
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49", &function_7cae66426832e4a1, &function_d0c2a64444831de6);
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"hash_99282540551970a5", &function_7cae67426832e6d4, &function_d0c2a9444483247f);
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"hash_18b6a75593d833b5", &function_7cae68426832e907, &function_d0c2a8444483224c);
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"open_pap", &function_7cae69426832eb3a, &function_d0c2ab44448328e5);
  zm_quest::register_quest_step(#"hash_83cebfb153a856aa", #"hash_12c330ca1f698c0b", &function_7cae6a426832ed6d, &function_d0c2aa44448326b2);
  level._effect["beam_power"] = loadfxasset("vfx_sat_hornet_pap_world_seed_beam");
  utility::add_fx("pap_move_in", "vfx_t10_levels_zm_opal_pap_move_land");
  utility::add_fx("pap_move_away", "vfx_t10_levels_zm_opal_pap_move_away");
  callback::add("doorbuy_opened", &function_d45316e66f064e7e);
  callback::add("quest_item_used", &function_68fdf91d05c9225c);
  callback::add("on_zombie_ai_spawned", &function_97be7f92252977f9);
  callback::add(#"on_ai_killed", &function_6fb37d0c47c1efd0);
  callback::add(#"player_connect", &function_cc865ae17cc7f499);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_ad7936cf139a7fd7(3);
  }

  level thread function_bfad22a0d43eb483();
}

function function_cc865ae17cc7f499(params) {
  zm_save::function_1f44a48caae2acbf();

  if(level utility::flag("completed_pap_step_7")) {
    if(isDefined(level.var_1bfa0f96962ed5cb)) {
      level.var_1bfa0f96962ed5cb setscriptablepartstate("teahouse", "remove");
    }

    if(isDefined(level.var_c1d783648a59878a)) {
      level.var_1bfa0f96962ed5cb setscriptablepartstate("teahouse_2", "remove");
    }

    if(isDefined(level.var_c7b74815f8852bc4)) {
      level.var_c7b74815f8852bc4 setscriptablepartstate("teahouse_door", "remove");
    }

    if(isDefined(level.var_b30d42a5a5621ef8)) {
      level.var_b30d42a5a5621ef8 setscriptablepartstate("mayhem_collapse_1", "remove");
    }

    if(isDefined(level.var_28482b4ab6c94a7b)) {
      level.var_28482b4ab6c94a7b setscriptablepartstate("mayhem_end_a_1", "remove");
    }

    if(isDefined(level.var_28482c4ab6c94cae)) {
      level.var_28482c4ab6c94cae setscriptablepartstate("mayhem_end_b_1", "remove");
    }

    if(isDefined(level.var_b30d45a5a5622591)) {
      level.var_b30d45a5a5622591 setscriptablepartstate("mayhem_collapse_2", "remove");
    }

    if(isDefined(level.var_28561b4ab6d96ed0)) {
      level.var_28561b4ab6d96ed0 setscriptablepartstate("mayhem_end_a_2", "remove");
    }

    if(isDefined(level.var_28561e4ab6d97569)) {
      level.var_28561e4ab6d97569 setscriptablepartstate("mayhem_end_b_2", "remove");
    }

    if(isDefined(level.var_b30d44a5a562235e)) {
      level.var_b30d44a5a562235e setscriptablepartstate("mayhem_collapse_3", "remove");
    }

    if(isDefined(level.var_2851374ab6d3838d)) {
      level.var_2851374ab6d3838d setscriptablepartstate("mayhem_end_a_3", "remove");
    }

    if(isDefined(level.var_2851344ab6d37cf4)) {
      level.var_2851344ab6d37cf4 setscriptablepartstate("mayhem_end_b_3", "remove");
    }

    if(isDefined(level.var_285e584ab6e1e0a5)) {
      level.var_285e584ab6e1e0a5 setscriptablepartstate("mayhem_collapse_40", "remove");
    }

    if(isDefined(level.var_a95cf05032c14f0c)) {
      level.var_a95cf05032c14f0c setscriptablepartstate("mayhem_end_a_40", "remove");
    }

    if(isDefined(level.var_a95cf35032c155a5)) {
      level.var_a95cf35032c155a5 setscriptablepartstate("mayhem_end_b_40", "remove");
    }

    if(isDefined(level.var_285e574ab6e1de72)) {
      level.var_285e574ab6e1de72 setscriptablepartstate("mayhem_collapse_41", "remove");
    }

    if(isDefined(level.var_a9580c5032bb63c9)) {
      level.var_a9580c5032bb63c9 setscriptablepartstate("mayhem_end_a_41", "remove");
    }

    if(isDefined(level.var_a958095032bb5d30)) {
      level.var_a958095032bb5d30 setscriptablepartstate("mayhem_end_b_41", "remove");
    }

    if(isDefined(level.var_b30d46a5a56227c4)) {
      level.var_b30d46a5a56227c4 setscriptablepartstate("mayhem_collapse_5", "remove");
    }

    if(isDefined(level.var_285a034ab6dd2fdf)) {
      level.var_285a034ab6dd2fdf setscriptablepartstate("mayhem_end_a_5", "remove");
    }

    if(isDefined(level.var_285a044ab6dd3212)) {
      level.var_285a044ab6dd3212 setscriptablepartstate("mayhem_end_b_5", "remove");
    }

    if(isDefined(level.var_1516cb7495d00783)) {
      level.var_1516cb7495d00783 setscriptablepartstate("courtyard", "remove");
    }

    if(isDefined(level.var_1516ca7495d00550)) {
      level.var_1516ca7495d00550 setscriptablepartstate("courtyard", "remove");
    }
  }
}

function function_fa6edc60a0aca661() {
  var_5361a55e2775e976 = utility::getStruct("mayhem_teahouse");

  if(isDefined(var_5361a55e2775e976)) {
    level.var_1bfa0f96962ed5cb = spawnscriptable(%"hash_186c24bbe28ed40b", var_5361a55e2775e976.origin, var_5361a55e2775e976.angles);
    level.var_1bfa0f96962ed5cb utility::function_32b24db3127bff40("teahouse", "show");
    level.var_c1d783648a59878a = spawnscriptable(%"hash_186c24bbe28ed40b", var_5361a55e2775e976.origin, var_5361a55e2775e976.angles);
    level.var_c1d783648a59878a utility::function_32b24db3127bff40("teahouse_2", "show");
  }

  var_94f53d20117ceab = utility::getStruct("mayhem_teahouse_door");

  if(isDefined(var_94f53d20117ceab)) {
    level.var_c7b74815f8852bc4 = spawnscriptable(%"hash_186c24bbe28ed40b", var_94f53d20117ceab.origin, var_94f53d20117ceab.angles);
    level.var_c7b74815f8852bc4 utility::function_32b24db3127bff40("teahouse_door", "show");
  }

  level utility::flag_wait("zm_sat_hornet_pap_quest_cs_completed");
  var_d948fd9ff30650c5 = utility::getStruct("vfx_mayhem_collapse_1");
  var_d948fa9ff3064a2c = utility::getStruct("vfx_mayhem_collapse_2");
  var_d948fb9ff3064c5f = utility::getStruct("vfx_mayhem_collapse_3");
  var_e1c0bdc376cbdc02 = utility::getStruct("vfx_mayhem_collapse_40");
  var_e1c0bec376cbde35 = utility::getStruct("vfx_mayhem_collapse_41");
  var_d948f99ff30647f9 = utility::getStruct("vfx_mayhem_collapse_5");
  level.var_b30d42a5a5621ef8 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fd9ff30650c5.origin, var_d948fd9ff30650c5.angles);
  level.var_28482b4ab6c94a7b = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fd9ff30650c5.origin, var_d948fd9ff30650c5.angles);
  level.var_28482c4ab6c94cae = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fd9ff30650c5.origin, var_d948fd9ff30650c5.angles);
  level.var_b30d45a5a5622591 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fa9ff3064a2c.origin, var_d948fa9ff3064a2c.angles);
  level.var_28561b4ab6d96ed0 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fa9ff3064a2c.origin, var_d948fa9ff3064a2c.angles);
  level.var_28561e4ab6d97569 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fa9ff3064a2c.origin, var_d948fa9ff3064a2c.angles);
  level.var_b30d44a5a562235e = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fb9ff3064c5f.origin, var_d948fb9ff3064c5f.angles);
  level.var_2851374ab6d3838d = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fb9ff3064c5f.origin, var_d948fb9ff3064c5f.angles);
  level.var_2851344ab6d37cf4 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948fb9ff3064c5f.origin, var_d948fb9ff3064c5f.angles);
  level.var_285e584ab6e1e0a5 = spawnscriptable(%"hash_186c24bbe28ed40b", var_e1c0bdc376cbdc02.origin, var_e1c0bdc376cbdc02.angles);
  level.var_a95cf05032c14f0c = spawnscriptable(%"hash_186c24bbe28ed40b", var_e1c0bdc376cbdc02.origin, var_e1c0bdc376cbdc02.angles);
  level.var_a95cf35032c155a5 = spawnscriptable(%"hash_186c24bbe28ed40b", var_e1c0bdc376cbdc02.origin, var_e1c0bdc376cbdc02.angles);
  level.var_285e574ab6e1de72 = spawnscriptable(%"hash_186c24bbe28ed40b", var_e1c0bec376cbde35.origin, var_e1c0bec376cbde35.angles);
  level.var_a9580c5032bb63c9 = spawnscriptable(%"hash_186c24bbe28ed40b", var_e1c0bec376cbde35.origin, var_e1c0bec376cbde35.angles);
  level.var_a958095032bb5d30 = spawnscriptable(%"hash_186c24bbe28ed40b", var_e1c0bec376cbde35.origin, var_e1c0bec376cbde35.angles);
  level.var_b30d46a5a56227c4 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948f99ff30647f9.origin, var_d948f99ff30647f9.angles);
  level.var_285a034ab6dd2fdf = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948f99ff30647f9.origin, var_d948f99ff30647f9.angles);
  level.var_285a044ab6dd3212 = spawnscriptable(%"hash_186c24bbe28ed40b", var_d948f99ff30647f9.origin, var_d948f99ff30647f9.angles);
  level.var_b30d42a5a5621ef8 utility::function_32b24db3127bff40("mayhem_collapse_1", "show");
  level.var_b30d45a5a5622591 utility::function_32b24db3127bff40("mayhem_collapse_2", "show");
  level.var_b30d44a5a562235e utility::function_32b24db3127bff40("mayhem_collapse_3", "show");
  level.var_285e584ab6e1e0a5 utility::function_32b24db3127bff40("mayhem_collapse_40", "show");
  level.var_285e574ab6e1de72 utility::function_32b24db3127bff40("mayhem_collapse_41", "show");
  level.var_b30d46a5a56227c4 utility::function_32b24db3127bff40("mayhem_collapse_5", "show");
  var_9b5f97845af4393c = utility::getStruct("mayhem_courtyard_0");
  var_9b5f98845af43b6f = utility::getStruct("mayhem_courtyard_1");

  if(isDefined(var_9b5f97845af4393c)) {
    level.var_1516cb7495d00783 = spawnscriptable(%"hash_186c24bbe28ed40b", var_9b5f97845af4393c.origin, var_9b5f97845af4393c.angles);
    level.var_1516cb7495d00783 utility::function_32b24db3127bff40("courtyard", "show");
  }

  if(isDefined(var_9b5f98845af43b6f)) {
    level.var_1516ca7495d00550 = spawnscriptable(%"hash_186c24bbe28ed40b", var_9b5f98845af43b6f.origin, var_9b5f98845af43b6f.angles);
    level.var_1516ca7495d00550 utility::function_32b24db3127bff40("courtyard", "show");
  }

  teahouse_door_dmg = getEnt("teahouse_door_dmg", "targetname");
  teahouse_dmg = getEnt("teahouse_dmg", "targetname");
  teahouse_door = getEnt("teahouse_door", "targetname");

  if(isDefined(teahouse_door_dmg)) {
    teahouse_door_dmg hide();
  }

  if(isDefined(teahouse_dmg)) {
    teahouse_dmg hide();
  }

  level utility::flag_wait("power_on");

  if(isDefined(teahouse_door)) {
    teahouse_door delete();
  }

  bailey_walls = getEntArray("bailey_walls", "targetname");

  if(isDefined(bailey_walls)) {
    foreach(wall in bailey_walls) {
      wall delete();
    }
  }

  wait 3.25;

  if(isDefined(level.var_1516cb7495d00783)) {
    level.var_1516cb7495d00783 thread function_6d0a0b57862f34b();
  }

  wait 0.4;

  if(isDefined(level.var_1516ca7495d00550)) {
    level.var_1516ca7495d00550 thread function_6d0a0b57862f34b();
  }

  wait 0.3;
  level thread function_2a4c061322d696b3(teahouse_door_dmg);
  wait 0.2;
  level thread function_1f8b05a9f8456196(teahouse_dmg);
}

function function_6d0a0b57862f34b() {
  utility::function_32b24db3127bff40("courtyard", "collapse");
  wait 4;
  utility::function_32b24db3127bff40("courtyard", "remove");
}

function function_2a4c061322d696b3(teahouse_door_dmg) {
  level endon(#"game_ended");

  if(isDefined(level.var_c7b74815f8852bc4)) {
    var_13df393b0124399f = utility::getStruct("vfx_mayhem_teahouse_door");
    var_7e2be91fd21d6770 = spawnscriptable(%"hash_3d9076a7c511b6e1", var_13df393b0124399f.origin, var_13df393b0124399f.angles);
    level.var_c7b74815f8852bc4 utility::function_32b24db3127bff40("teahouse_door", "collapse");

    if(isDefined(teahouse_door_dmg)) {
      teahouse_door_dmg show();
    }

    wait 0.5;
    var_7e2be91fd21d6770 utility::function_32b24db3127bff40("visual", "collapse_teahouse_door");
    wait 0.5;
    level.var_c7b74815f8852bc4 utility::function_32b24db3127bff40("teahouse_door", "remove");
    wait 3;
    var_7e2be91fd21d6770 freescriptable();
  }
}

function function_1f8b05a9f8456196(teahouse_dmg) {
  if(isDefined(level.var_1bfa0f96962ed5cb)) {
    var_5361a55e2775e976 = utility::getStruct("vfx_mayhem_teahouse");
    var_8a93c8d541818cdf = spawnscriptable(%"hash_3d9076a7c511b6e1", var_5361a55e2775e976.origin, var_5361a55e2775e976.angles);
    var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "collapse_teahouse");
    level.var_1bfa0f96962ed5cb utility::function_32b24db3127bff40("teahouse", "collapse");
    level.var_c1d783648a59878a utility::function_32b24db3127bff40("teahouse_2", "collapse");
    wait 4;

    if(isDefined(teahouse_dmg)) {
      teahouse_dmg show();
    }

    wait 0.25;
    level.var_1bfa0f96962ed5cb utility::function_32b24db3127bff40("teahouse", "remove");
    level.var_c1d783648a59878a utility::function_32b24db3127bff40("teahouse_2", "remove");
  }
}

function function_bfad22a0d43eb483() {
  level utility::flag_wait("zm_sat_hornet_pap_quest_cs_completed");
  level thread function_6306dbeede39d1d7();
  level thread function_bdf602b91c95b683();
  level thread function_277e591e97d5d692();
  level utility::flag_wait("begin_round_logic");
  zm_save::function_1f44a48caae2acbf();
  wait 1;
  level thread function_fd91df3bcb0e5ff6();
  level thread zm_quest::start_quest(#"hash_83cebfb153a856aa");
}

function function_7cae64426832e03b(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_60376dd3f8070351();
    level thread function_26fded23cc11a183();
    level thread function_389ddc8b4bf8b55f();
  }

  level utility::flag_wait("completed_pap_step_1");
}

function function_d0c2a44444831980(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("path_chosen");
    level utility::flag_set("door_third_bailey_to_west_bailey");
    level utility::flag_set("door_third_bailey_to_lava_garden");
    level utility::flag_set("door_lava_garden_to_second_bailey");
    level utility::flag_set("door_west_bailey_to_broken_turrets");
    level utility::flag_set("recaptured");
    level utility::flag_set("banner_west");
    level utility::flag_set("banner_east");
    level.var_6ad5ce6098db9099.var_4dccbd0938637832 = 2;
    function_c18bdbf334f8dca0();
    function_dbba969b8138dd8f();
    var_3f91639de338c383 = utility::getStructArray("ar_bnr");

    foreach(var_631fe594d8d7fd66 in var_3f91639de338c383) {
      var_631fe594d8d7fd66.is_captured = 1;
    }

    if(!var_97787b06ac7d7c0f) {
      function_543179c3a70a24ee();
    }

    function_ecc91637c2a6fbb1();
  }

  level utility::flag_set("completed_pap_step_1");
}

function function_7cae65426832e26e(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_862fe24ad10ce978();
  }

  level utility::flag_wait("completed_pap_step_2");
}

function function_d0c2a74444832019(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("open_gate");
    level thread function_d84af0d2d9f5ad30();

    if(!var_97787b06ac7d7c0f) {
      level thread function_116362c59412bd67();
    }

    function_ecc91637c2a6fbb1();
  }

  level utility::flag_set("completed_pap_step_2");
}

function function_7cae66426832e4a1(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_fe5619642e569072();
    level thread function_c6ecc2a3f709e7da();
  }

  level utility::flag_wait("completed_pap_step_3");
}

function function_d0c2a64444831de6(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    if(!var_97787b06ac7d7c0f) {
      function_78e3df30184e468a();
    } else {
      level thread oni_spawn();
    }

    level thread function_c6ecc2a3f709e7da();
  }

  level utility::flag_set("completed_pap_step_3");
}

function function_7cae67426832e6d4(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("pap_door_found");
    level utility::flag_set("pap_special_dead");
  }

  level utility::flag_wait("completed_pap_step_4");
}

function function_d0c2a9444483247f(b_skipped, var_97787b06ac7d7c0f) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_ad7936cf139a7fd7(8);
  }

  if(b_skipped) {
    level thread function_33aec0696a5d893d();
  }

  level utility::flag_set("completed_pap_step_4");
}

function function_7cae68426832e907(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_pap_step_5");
}

function function_d0c2a8444483224c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    function_11e7549c11b7a2c();
  }

  level utility::flag_set("completed_pap_step_5");
}

function function_7cae69426832eb3a(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("completed_pap_step_6");
}

function function_d0c2ab44448328e5(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    level utility::flag_set("pap_open");

    if(!var_97787b06ac7d7c0f) {
      level thread function_862a6fb5f6326a9();
    } else if(isDefined(level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7)) {
      level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7 freescriptable();
    }

    function_ecc91637c2a6fbb1();
  }

  level utility::flag_set("completed_pap_step_6");
}

function function_7cae6a426832ed6d(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped && !var_97787b06ac7d7c0f) {
    level thread function_883b24fb102f2d60();
    level thread function_f6953edf42d8c16d();
  }

  level utility::flag_wait("completed_pap_step_7");
}

function function_d0c2aa44448326b2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("seed_charged");
    level utility::flag_set("power_on");
    level thread function_bd544d318f33f816();
    level thread function_821fc42d473d0b40();
    level thread function_a6bc0fd444d898e7();
    level thread function_12458eec1bd8398a();
    level thread function_36ef2aa33a8a09ec();
  }

  level val::set("power_on", "task_logic_activate", 1);

  if(var_97787b06ac7d7c0f) {
    level utility::flag_clear("pause_ambient_ash");
  }

  callback::remove("on_zombie_ai_spawned", &function_97be7f92252977f9);
  callback::remove(#"on_ai_killed", &function_6fb37d0c47c1efd0);
  function_c092b3e6ec3d0346();

  if(!var_97787b06ac7d7c0f && !b_skipped) {
    level thread function_668b3128737b8247();
    level thread function_564b22a62efd6c4f();
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928.interact)) {
    level.var_6ad5ce6098db9099.var_254898f77e247928.interact delete();
  }

  if(isDefined(level.var_1d8bcf5a19244e0e) && !zm_quest::function_b0a5181ebe7bb905() && !getdvarint(@ "hash_446bdaab1c4cbb2b", 0)) {
    level.var_1d8bcf5a19244e0e.var_fcdcd383b4f959ed = undefined;
    level.var_1d8bcf5a19244e0e.var_23edf8dfb11e1bf = undefined;
    level.var_1d8bcf5a19244e0e.var_8c6c59fc89ab90d1 = undefined;
    level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3 = undefined;
    level.var_1d8bcf5a19244e0e = undefined;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_83cebfb153a856aa", #"hash_f65352c5c3ebcf80", 1);
  level utility::flag_set("completed_pap_step_7");
}

function function_30fcd35ebb6e04df() {
  level utility::flag_wait("begin_round_logic");
  level.var_a4d31d6bbacf4b8c = spawnscriptable(%"hash_5bec4eb715595053", level.var_db52bcfd04d45a7a[0].origin, level.var_db52bcfd04d45a7a[0].angles);

  foreach(loc in level.var_db52bcfd04d45a7a) {
    loc.var_72ee3a4eceafc252 = utility::spawn_model("tag_origin", loc.var_370acb837a3a86c3.origin, loc.var_370acb837a3a86c3.angles);

    if(isDefined(loc.var_72ee3a4eceafc252)) {
      loc.var_370acb837a3a86c3 pack_a_punch::function_d38459448f4fef64(loc.var_72ee3a4eceafc252);

      if(loc.var_370acb837a3a86c3) {
        loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "off");
      }
    }

    if(loc.var_72ee3a4eceafc252 && loc.var_370acb837a3a86c3) {
      loc.var_72ee3a4eceafc252 moveTo(loc.origin + (0, 0, -9999), 0.1);
      loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("minimap_icon", "idle");
      loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("warp", "warp_out");
    }
  }

  level utility::flag_set("pap_setup");
}

function function_a6bc0fd444d898e7(var_41dcc092f720eb4a = 1) {
  level utility::flag_wait("pap_setup");

  if(isarray(level.var_db52bcfd04d45a7a)) {
    if(var_41dcc092f720eb4a) {
      foreach(loc in level.var_db52bcfd04d45a7a) {
        if(loc && loc.var_72ee3a4eceafc252 && loc.var_370acb837a3a86c3) {
          var_2c8520fd9497f8ad = utility::getStruct("pap_receptor");
          var_91cffc440e2463e = utility::getStructArray(var_2c8520fd9497f8ad.target);
          a_players = getplayersinradius(var_2c8520fd9497f8ad.origin, 100);

          foreach(player in a_players) {
            if(isDefined(player)) {
              player setOrigin(var_91cffc440e2463e[player getentitynumber()].origin);
            }
          }

          loc.var_72ee3a4eceafc252 moveTo(loc.origin, 0.1);
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("minimap_icon", "active");
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("warp", "warp_in");
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "on");
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("base", "pap_idle");
          playFX(level._effect["pap_move_in"], loc.origin, anglesToForward(loc.var_370acb837a3a86c3.angles));
          wait 0.1;

          if(level.pap_quest.clip_pap) {
            level.pap_quest.clip_pap solid();
            level.pap_quest.clip_pap moveTo(level.pap_quest.clip_pap.origin + (0, 0, 9999), 0.1);
            wait 0.2;
            level.pap_quest.clip_pap disconnectPaths();
          }
        }
      }
    } else {
      foreach(loc in level.var_db52bcfd04d45a7a) {
        if(loc && loc.var_72ee3a4eceafc252 && loc.var_370acb837a3a86c3) {
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "off");
          loc.var_72ee3a4eceafc252 moveTo(loc.origin + (0, 0, -9999), 0.1);
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("minimap_icon", "idle");
          loc.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("warp", "warp_out");
          playFX(level._effect["pap_move_away"], loc.var_370acb837a3a86c3.origin, anglesToForward(loc.var_370acb837a3a86c3.angles));
        }
      }
    }
  }

  level.var_a4d31d6bbacf4b8c utility::function_7c10ea82c1e305b8("fx", "off");
  wait 0.5;
  function_5bfe964562182de4("on");
  level.var_a4d31d6bbacf4b8c freescriptable();
}

function function_5bfe964562182de4(str_state) {
  var_d6440ea61ac8b6f2 = getEnt("clip_pap", "targetname");

  if(!isDefined(var_d6440ea61ac8b6f2)) {
    return;
  }

  if(str_state == "off") {
    var_d6440ea61ac8b6f2 connectpaths();
    waitframe();
    var_d6440ea61ac8b6f2 notsolid();
    return;
  }

  var_d6440ea61ac8b6f2 solid();
  waitframe();
  var_d6440ea61ac8b6f2 disconnectPaths();
}

function function_7843016b27de3013() {
  var_b0f5ca579d03b5c = getEntArray("zombie_door", "targetname");

  foreach(door in var_b0f5ca579d03b5c) {
    if(door.script_flag_set === "door_main_bailey_to_main_keep") {
      door triggerdisable();
      door thread function_7bdacb69d9e3c87f();
      continue;
    }

    if(door.target2 === "doorbuy_powered_door_7") {
      door triggerdisable();
      continue;
    }

    if(door.script_flag_set === "door_main_keep_to_top") {
      if(!game_utility::function_21211f3255f8ea58()) {
        door triggerdisable();
      }

      continue;
    }

    if(door.script_flag_set === "door_power_on") {
      door triggerdisable();
    }
  }
}

function function_26fded23cc11a183() {
  level.var_6ad5ce6098db9099.var_4dccbd0938637832 = 0;
  level.var_6ad5ce6098db9099.var_60f10a48d7117b2e = [];
  var_3f91639de338c383 = utility::getStructArray("ar_bnr");
  level utility::flag_wait_or_timeout("content_manager_populated", 15);
  level utility::flag_wait_or_timeout("arsenal_ready", 60);

  foreach(var_631fe594d8d7fd66 in var_3f91639de338c383) {
    var_631fe594d8d7fd66.var_4c3cc58c658fdb2b = function_47c86977a18df38b(level.var_aa68f0927495c6f6.var_64ab63766f4992a9, var_631fe594d8d7fd66.origin);
    var_631fe594d8d7fd66.var_a7b8af932c42ceec = 0;
    var_631fe594d8d7fd66.is_captured = 0;
    var_631fe594d8d7fd66.var_18b773b3291055b8 = 0;

    if(var_631fe594d8d7fd66.script_noteworthy == "0" || var_631fe594d8d7fd66.script_noteworthy == "2") {
      var_631fe594d8d7fd66.var_4c3cc58c658fdb2b utility::function_32b24db3127bff40("model", "zombie");
      var_afe1b0748facfa77 = vectorNormalize(anglesToForward(var_631fe594d8d7fd66.angles)) * 32 + var_631fe594d8d7fd66.origin;
      var_631fe594d8d7fd66.interact = interaction::register_interact(var_afe1b0748facfa77 + (0, 0, 64), 64, &function_edd6fd86cb0045ba, undefined, undefined, undefined, 1, undefined, 1);
      var_631fe594d8d7fd66.interact interaction::function_316e9b54139e4683(&namespace_132acff499720d13::function_cca8158cbbf50690);
      var_631fe594d8d7fd66.interact.var_631fe594d8d7fd66 = var_631fe594d8d7fd66;
      var_631fe594d8d7fd66.var_5cc061d568e1fe48 = 1;
      var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_ba755c3ed9de2375();

      if(var_631fe594d8d7fd66.script_noteworthy == "2") {
        var_631fe594d8d7fd66.var_c60fa5cf14135042 = "zone_lava_garden_b";
        var_631fe594d8d7fd66.str_flag = "banner_east";
      } else {
        var_631fe594d8d7fd66.var_c60fa5cf14135042 = "zone_west_bailey_b";
        var_631fe594d8d7fd66.str_flag = "banner_west";
      }

      var_631fe594d8d7fd66.zone = zone_manager::function_90e5c3e2272b0130(var_631fe594d8d7fd66.origin);
      var_631fe594d8d7fd66.zone_name = function_fbb7d4c98261e273(var_631fe594d8d7fd66.zone.script_zone_name);
      var_631fe594d8d7fd66.var_8c95002e8ce00540 = function_fbb7d4c98261e273(var_631fe594d8d7fd66.var_c60fa5cf14135042);
      zm_utility::function_549e7bc8f78816f2([var_631fe594d8d7fd66.zone_name], level.var_6f89b56853b0e818);
      zm_utility::function_549e7bc8f78816f2([var_631fe594d8d7fd66.var_8c95002e8ce00540], level.var_6f89b56853b0e818);
      level.var_6ad5ce6098db9099.var_60f10a48d7117b2e[level.var_6ad5ce6098db9099.var_60f10a48d7117b2e.size] = var_631fe594d8d7fd66.zone_name;
      level.var_6ad5ce6098db9099.var_60f10a48d7117b2e[level.var_6ad5ce6098db9099.var_60f10a48d7117b2e.size] = var_631fe594d8d7fd66.var_8c95002e8ce00540;
      var_631fe594d8d7fd66 thread function_5fc0a5718bf2f262();
    }
  }
}

function function_389ddc8b4bf8b55f() {
  level.var_6ad5ce6098db9099.var_3f91639de338c383 = [];
  var_3f91639de338c383 = utility::getStructArray("ar_bnr");

  foreach(var_631fe594d8d7fd66 in var_3f91639de338c383) {
    if(var_631fe594d8d7fd66.script_noteworthy == "0" || var_631fe594d8d7fd66.script_noteworthy == "2") {
      level.var_6ad5ce6098db9099.var_3f91639de338c383[level.var_6ad5ce6098db9099.var_3f91639de338c383.size] = var_631fe594d8d7fd66;
      var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_1eb6d09ba5998e12();
      var_631fe594d8d7fd66 thread function_e082e39f81428e54();
    }
  }

  level utility::flag_set("pap_banners_setup");
}

function function_e082e39f81428e54() {
  level endon(#"completed_pap_step_1", #"game_ended");
  self waittill(#"recaptured");
  level utility::flag_set(self.str_flag);
  level.var_6ad5ce6098db9099.var_60f10a48d7117b2e = arrayremove(level.var_6ad5ce6098db9099.var_60f10a48d7117b2e, self.zone_name);
  level.var_6ad5ce6098db9099.var_60f10a48d7117b2e = arrayremove(level.var_6ad5ce6098db9099.var_60f10a48d7117b2e, self.var_8c95002e8ce00540);
  level.var_6ad5ce6098db9099.var_3f91639de338c383 = arrayremove(level.var_6ad5ce6098db9099.var_3f91639de338c383, self);
  level.var_6ad5ce6098db9099.var_4dccbd0938637832++;

  if(level.var_6ad5ce6098db9099.var_4dccbd0938637832 > 1) {
    level utility::flag_set("recaptured");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      zm_quest::function_ad7936cf139a7fd7(6);
    }

    function_ecc91637c2a6fbb1();
    level utility::flag_set("completed_pap_step_1");
    return;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_ad7936cf139a7fd7(5);
  }

  function_ecc91637c2a6fbb1();
}

function function_edd6fd86cb0045ba(player) {
  if(player.interactions_disabled || self.var_631fe594d8d7fd66.var_a7b8af932c42ceec || self.var_631fe594d8d7fd66.is_captured || self.var_631fe594d8d7fd66.var_18b773b3291055b8) {
    return;
  }

  self.var_631fe594d8d7fd66.var_a7b8af932c42ceec = 1;
  self.var_631fe594d8d7fd66.var_87dd3688c0c064f4 = [];
  namespace_132acff499720d13::function_5c9b2c6a0019344(player, self.var_631fe594d8d7fd66);
  self.var_631fe594d8d7fd66.var_4c3cc58c658fdb2b thread namespace_132acff499720d13::function_e063c51cf066875d("player");
  self.var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_5462496b3794dac0(60, undefined, 1, undefined);
  self.var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_5755bf07c075b71c();
  self.var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_6919121fac8d500b();
  self.var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_6ed70e3e9718050();
  self.var_631fe594d8d7fd66 thread namespace_132acff499720d13::function_f984dd61f160154d();
  self.var_631fe594d8d7fd66 thread function_f5ea877fcda6f100();

  if(!isDefined(level.var_8952dce7e74c4efb)) {
    level.var_8952dce7e74c4efb = 1;
    level thread function_6031aaec15538482(player, "start");
  }
}

function function_f5ea877fcda6f100() {
  var_a77bb00f025e9731 = [];
  var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(self.origin);
  zone_name = var_8c4fe62d01999d1e.script_zone_name;
  var_a77bb00f025e9731[var_a77bb00f025e9731.size] = zone_name;
  var_279789a71e0b8eff = var_8c4fe62d01999d1e zone_manager::function_9be530aafa9bf229(1, 1);

  foreach(zone in var_279789a71e0b8eff) {
    var_a77bb00f025e9731[var_a77bb00f025e9731.size] = zone.script_zone_name;
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a(self.str_flag, var_a77bb00f025e9731, #"hash_637574d900fb0e8a");
  thread function_cd181b056fcad50(self.str_flag);
}

function function_cd181b056fcad50(var_b6ddd8c5c34be1b3) {
  var_5a1c0f3d18fe810f = utility::waittill_any_return("recaptured", "recapture_failed");
  player = function_47c86977a18df38b(level.players, self.origin);
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d(var_b6ddd8c5c34be1b3);

  if(var_5a1c0f3d18fe810f == "recapture_failed" && !isDefined(level.var_92f0bb2b2a532e7d)) {
    level.var_92f0bb2b2a532e7d = 1;

    if(isDefined(player)) {
      level thread function_6031aaec15538482(player, "fail");
    }

    return;
  }

  if(!isDefined(level.var_8f0df0c14a98e9f2)) {
    level.var_8f0df0c14a98e9f2 = 1;

    if(isDefined(player)) {
      level thread function_7d21ff99616b2601("banner_recaptured", 2, "positive", player);
    }
  }
}

function function_6306dbeede39d1d7() {
  level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0 = [];
  level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd = 2;
  level.var_6ad5ce6098db9099.var_7fa71543e1948601 = 0;
  var_757a5d8d50221591 = utility::getStruct("seal_west");
  var_e66fbb2fe286dab3 = utility::getStruct("seal_east");
  var_757a5d8d50221591 thread function_1cd37208f7b3525("sat_jap_sign_banner_01_flag", "banner_west");
  var_e66fbb2fe286dab3 thread function_1cd37208f7b3525("sat_jap_sign_banner_03_flag", "banner_east");
  level thread function_15dd98ee9d1636b5();
}

function function_1cd37208f7b3525(var_1479f07b528e4ff7, str_flag) {
  level endon(#"completed_pap_step_2");
  level utility::flag_wait("begin_round_logic");
  var_253790f77e125d34 = spawnscriptable(%"zm_sat_hornet_pap_fx", self.origin, self.angles);
  var_253790f77e125d34 utility::function_32b24db3127bff40("gate_glyph", "glyph_on");
  var_253790f77e125d34 thread function_4ae120ca14ba1e07(str_flag);
  level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0[level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0.size] = var_253790f77e125d34;
  level utility::flag_wait(str_flag);

  if(!isDefined(var_253790f77e125d34)) {
    return;
  }

  self.interact = interaction::register_interact(self.origin, 80, &function_f8678256a852a07b, undefined, undefined, undefined, 1);
  self.interact interaction::function_316e9b54139e4683(&function_cce563ed75ad6be5);
  self.interact.var_253790f77e125d34 = var_253790f77e125d34;
  self.interact.str_flag = str_flag;
  self.interact.var_41ee188bd6fdabde = 0;
  var_253790f77e125d34.interact = self.interact;
}

function function_f8678256a852a07b(player) {
  if(player.interactions_disabled || self.var_41ee188bd6fdabde || !level utility::flag(self.str_flag) || level utility::flag("open_gate") || level utility::flag("banner_west") && level utility::flag("banner_east") && !level.var_6ad5ce6098db9099.var_7fa71543e1948601) {
    return;
  }

  if(level utility::flag(self.str_flag)) {
    level.var_6ad5ce6098db9099.var_7fa71543e1948601++;
    self.var_41ee188bd6fdabde = 1;
    self.var_253790f77e125d34 utility::function_32b24db3127bff40("gate_glyph", "glyph_remove");

    if(!isDefined(level.var_80f345218cf87f1b)) {
      level.var_80f345218cf87f1b = 1;
      level thread function_80f345218cf87f1b(player);
    }

    level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd--;

    if(!level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd) {
      wait 3;
      level utility::flag_set("open_gate");
      function_ecc91637c2a6fbb1();

      foreach(var_253790f77e125d34 in level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0) {
        var_253790f77e125d34 freescriptable();
      }
    }

    self delete();
  }
}

function function_cce563ed75ad6be5(interact, player) {
  if(player.interactions_disabled || !level utility::flag(interact.str_flag) || level utility::flag("open_sesame") || interact.var_41ee188bd6fdabde || level utility::flag("banner_west") && level utility::flag("banner_east") && !level.var_6ad5ce6098db9099.var_7fa71543e1948601 || level utility::flag("open_gate")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(level.var_6ad5ce6098db9099.var_7fa71543e1948601 == 0 && level.var_6ad5ce6098db9099.var_4dccbd0938637832 == 2) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_SEALS", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_SEAL", #type: "HINT_BUTTON"};
}

function function_4ae120ca14ba1e07(str_flag) {
  level endon(#"completed_pap_step_2");
  level utility::flag_wait(str_flag);
  utility::function_32b24db3127bff40("gate_glyph", "glyph_off");
}

function function_15dd98ee9d1636b5() {
  var_4ed46be95235b8ff = utility::getStruct("gate_entrance");
  var_4ed46be95235b8ff.interact = interaction::register_interact(var_4ed46be95235b8ff.origin, 80, &function_fbc685cf103f703, undefined, undefined, undefined, 1);
  var_4ed46be95235b8ff.interact interaction::function_316e9b54139e4683(&function_cb4768dc7d042521);
}

function function_fbc685cf103f703(player) {
  if(player.interactions_disabled || self.var_41ee188bd6fdabde || !level utility::flag("banner_west") || !level utility::flag("banner_east") || level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd < 2 || level utility::flag("open_gate")) {
    return;
  }

  self.var_41ee188bd6fdabde = 1;

  foreach(var_5bb3110d4203b0b in level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0) {
    var_5bb3110d4203b0b utility::function_32b24db3127bff40("gate_glyph", "glyph_remove");
    level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd--;

    if(!level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd) {
      wait 3.5;
      level utility::flag_set("open_gate");

      foreach(var_5bb3110d4203b0b in level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0) {
        var_5bb3110d4203b0b freescriptable();
      }

      function_ecc91637c2a6fbb1();
    }
  }

  self delete();
}

function function_cb4768dc7d042521(interact, player) {
  if(player.interactions_disabled || level utility::flag("open_sesame") || interact.var_41ee188bd6fdabde || !level utility::flag("banner_west") || !level utility::flag("banner_east") || level.var_6ad5ce6098db9099.var_f0c415c8def2a9bd < 2 || level utility::flag("open_gate")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  if(level.var_6ad5ce6098db9099.var_7fa71543e1948601 == 0 && level.var_6ad5ce6098db9099.var_4dccbd0938637832 == 2) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_SEALS", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_SEAL", #type: "HINT_BUTTON"};
}

function function_7bdacb69d9e3c87f() {
  level endon(#"completed_pap_step_2");
  level utility::flag_wait("open_gate");

  foreach(door in self.doors) {
    door thread doorbuy::function_f3160e450543b4f1();
  }

  player = function_47c86977a18df38b(level.players, self.doors[0].origin);

  if(isDefined(player)) {
    level thread function_7d21ff99616b2601("gate_opened", 2.5, "negative", player);
  }

  function_ecc91637c2a6fbb1();
  level utility::flag_set("completed_pap_step_2");
}

function function_bdf602b91c95b683() {
  level endon(#"open_sesame");
  level.var_6ad5ce6098db9099.var_8cf3575a3d723376 = [];
  var_88b166dd74006c6d = utility::getStruct("pap_waypoint_west", "targetname");
  var_e8cc899b1cdc8617 = utility::getStruct("pap_waypoint_east", "targetname");
  level.var_6ad5ce6098db9099.var_8cf3575a3d723376[level.var_6ad5ce6098db9099.var_8cf3575a3d723376.size] = var_88b166dd74006c6d;
  level.var_6ad5ce6098db9099.var_8cf3575a3d723376[level.var_6ad5ce6098db9099.var_8cf3575a3d723376.size] = var_e8cc899b1cdc8617;
  level utility::flag_wait("open_gate");
  level utility::flag_wait_any("door_main_bailey_to_main_keep_west_path", "door_main_bailey_to_main_keep_east_path");

  if(level utility::flag("door_main_bailey_to_main_keep_west_path")) {
    level.var_6ad5ce6098db9099.var_595dfc9210307963 = utility::getStruct(var_88b166dd74006c6d.target);
  } else {
    level.var_6ad5ce6098db9099.var_595dfc9210307963 = utility::getStruct(var_e8cc899b1cdc8617.target);
  }

  function_ecc91637c2a6fbb1();
  level utility::flag_wait_any("door_main_keep_left_path_to_main_keep2", "door_main_keep_right_path_to_main_keep2");
  function_ecc91637c2a6fbb1();
}

function function_862fe24ad10ce978() {
  level endon(#"completed_pap_step_3");
  level utility::flag_wait("open_gate");
  var_8fdba9824de3ec3 = utility::getStruct("castle_spawn");
  var_6761390ea63cd7c0 = function_34c031570593d00b();
  zombie_type = function_b3988325430ce242("zombie_base_armored_light");
  wait 0.5;
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_4c173f4be50290de");

  for(i = 0; i < var_6761390ea63cd7c0; i++) {
    var_408e0c7d8bfc99ad = utility::function_7afe366c29a77c34(var_8fdba9824de3ec3.origin, var_8fdba9824de3ec3.radius);

    if(ispointonnavmesh(var_408e0c7d8bfc99ad)) {
      var_ea616919227739f = agent_manager::spawn_agent(zombie_type, var_408e0c7d8bfc99ad, var_8fdba9824de3ec3.angles, "team_two_hundred");

      if(isDefined(var_ea616919227739f)) {
        var_ea616919227739f zombie_utils::function_a8ce00e0448cb6f0("sprint", "pap_quest", 99);
        var_ea616919227739f.ignore_enemy_count = 1;
      }
    }

    wait 0.1;
  }
}

function function_fa2729fa362bdfad(s_spawn) {
  s_spawn.spawning = 1;

  if(!isDefined(s_spawn.script_animation)) {
    if(issubstr(self.subclass, "zombie_base")) {
      s_spawn.script_animation = "spawn_hop";
    } else {
      s_spawn.script_animation = "spawn";
    }
  }

  var_e32fed8cd3e8861a = spawnscriptable("zm_sat_hornet_pap_fx", s_spawn.origin, s_spawn.angles);
  var_e32fed8cd3e8861a setscriptablepartstate("visual", "zombie_guard");
  zone_spawner::function_ce10e453e7f7bb8e(s_spawn);
  var_e32fed8cd3e8861a freescriptable();
  s_spawn.spawning = undefined;
}

function function_fe5619642e569072() {
  level endon(#"completed_pap_step_3");
  var_3064dc2ce8b028d5 = getEnt("trigger_oni", "targetname");

  while(true) {
    var_3064dc2ce8b028d5 waittill(#"trigger", ent);

    if(isPlayer(ent) && !isDefined(level.var_2504d30250a8c5fe)) {
      level.var_2504d30250a8c5fe = ent;
      level thread oni_spawn();
      break;
    }
  }
}

function function_c6ecc2a3f709e7da() {
  var_eb315dd4406db9f6 = utility::getStruct("pap_entrance");
  var_a82cb5cfb3e63f31 = utility::getStruct(var_eb315dd4406db9f6.target);

  if(!game_utility::function_21211f3255f8ea58()) {
    interact = interaction::register_interact(var_eb315dd4406db9f6.origin + (0, 0, -8), 40, &function_af7a9ed54b5aefea, undefined, undefined, undefined, 1);
    interact interaction::function_316e9b54139e4683(&function_e07659888de0028c);
  }

  level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f = utility::spawn_model(%"hash_7c342f3ff488787c", var_a82cb5cfb3e63f31.origin, var_a82cb5cfb3e63f31.angles);
  level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f hide();
  v_pos = var_a82cb5cfb3e63f31.origin + (0, 0, -0.1);
  level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7 = spawnscriptable(%"hash_6bfddb3c9869da6c", v_pos, var_a82cb5cfb3e63f31.angles + (-90, -70, -70));
  level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7 setscriptablepartstate("pap_door", "visible");
}

function function_af7a9ed54b5aefea(player) {
  if(player.interactions_disabled || self.var_41ee188bd6fdabde || !level utility::flag("hanko_acquired")) {
    return;
  }

  self.var_41ee188bd6fdabde = 1;
  var_eb315dd4406db9f6 = utility::getStruct("pap_entrance");

  if(isDefined(level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f)) {
    level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f show();
    playsoundatpos(level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f.origin, #"hash_9f8a9e7f37396e60");
    wait 1;
    level.var_6ad5ce6098db9099.var_46c9e08b3794e3fb = spawnscriptable(%"hash_6bfddb3c9869da6c", var_eb315dd4406db9f6.origin, var_eb315dd4406db9f6.angles);
    level.var_6ad5ce6098db9099.var_46c9e08b3794e3fb setscriptablepartstate("pap_door", "light");
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7)) {
    level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7 setscriptablepartstate("pap_door", "hidden");
  }

  wait 1.5;

  if(isDefined(level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f)) {
    level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f hide();
    var_d7b8115c9a4fdaa2 = spawnscriptable(%"hash_505b4b96dc2dd495", level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f.origin, level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f.angles + (-90, -70, -70));
    var_d7b8115c9a4fdaa2 setscriptablepartstate("visual", "despawn");
    wait 1.5;
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7)) {
    level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7 setscriptablepartstate("pap_door", "open");
  }

  wait 0.5;
  level thread function_2e9e080237fd2e86();
  function_862a6fb5f6326a9();
}

function function_e07659888de0028c(interact, player) {
  if(player.interactions_disabled || interact.var_41ee188bd6fdabde || level utility::flag("completed_pap_step_6")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  } else if(level utility::flag("hanko_acquired")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_APPLY_HANKO", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_HORNET/PAP_QUEST_HANKO_REQUIRED", #type: "HINT_NOBUTTON"};
}

function function_862a6fb5f6326a9() {
  if(isDefined(level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f)) {
    level.var_6ad5ce6098db9099.var_fdf9272713ca0b5f hide();
  }

  var_b0f5ca579d03b5c = getEntArray("zombie_door", "targetname");

  foreach(door in var_b0f5ca579d03b5c) {
    if(door.script_flag_set === "door_main_keep_to_top") {
      foreach(door in door.doors) {
        door thread doorbuy::function_f3160e450543b4f1();
      }

      level utility::flag_set("pap_open");
      level utility::flag_set("completed_pap_step_6");
      function_ecc91637c2a6fbb1();
    }
  }

  if(!isDefined(level.var_a6d57ecdc2e2f223)) {
    level.var_a6d57ecdc2e2f223 = 1;
    level thread function_a6d57ecdc2e2f223();
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_46c9e08b3794e3fb)) {
    level.var_6ad5ce6098db9099.var_46c9e08b3794e3fb freescriptable();
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_46c9e08b3794e3fb)) {
    level.var_6ad5ce6098db9099.var_46c9e08b3794e3fb freescriptable();
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7)) {
    level.var_6ad5ce6098db9099.var_73f0b56e7b751cb7 freescriptable();
  }
}

function function_34c031570593d00b() {
  switch (level.players.size) {
    case 1:
      var_13499fc5a3a2f18c = 5;
      break;
    case 2:
      var_13499fc5a3a2f18c = 7;
      break;
    case 3:
      var_13499fc5a3a2f18c = 10;
      break;
    default:
      var_13499fc5a3a2f18c = 13;
      break;
  }

  return var_13499fc5a3a2f18c;
}

function function_1239fa7b7687f9bf() {
  switch (level.players.size) {
    case 1:
      var_13499fc5a3a2f18c = 10;
      break;
    case 2:
      var_13499fc5a3a2f18c = 12;
      break;
    case 3:
      var_13499fc5a3a2f18c = 14;
      break;
    default:
      var_13499fc5a3a2f18c = 16;
      break;
  }

  return var_13499fc5a3a2f18c;
}

function function_5471a0765d81e71f() {
  self waittill(#"death");

  if(level.var_fd95cdf8682b52bc) {
    level.var_fd95cdf8682b52bc--;
  }

  if(isDefined(self.var_f4b17e5aeaefa16d) && level.var_dd3790fa6c31accc) {
    level.var_dd3790fa6c31accc--;
  }
}

function oni_spawn() {
  if(zm_quest::function_73720cdf21c3cfd7(#"hash_83cebfb153a856aa", #"hanko_acquired")) {
    return;
  }

  var_826c6ae555520f04 = utility::getStruct("oni_trail_w");
  var_ed100f9a07836d02 = utility::getStruct("pap_special");

  if(isDefined(level.var_2504d30250a8c5fe)) {
    if(level.var_2504d30250a8c5fe.origin[0] >= var_ed100f9a07836d02.origin[0]) {
      var_826c6ae555520f04 = utility::getStruct("oni_trail_s");
    }
  }

  e_mover = utility::spawn_model("tag_origin", var_826c6ae555520f04.origin, var_826c6ae555520f04.angles);
  e_mover.var_c4c1edfeb33dd107 = spawnscriptable(%"zm_sat_hornet_pap_fx", e_mover.origin, e_mover.angles);
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_a9a7deee1b3f1238");
  waitframe();

  if(isDefined(e_mover) && isDefined(e_mover.var_c4c1edfeb33dd107)) {
    e_mover.var_c4c1edfeb33dd107 utility::scriptable_setparententity(e_mover);
    e_mover.var_c4c1edfeb33dd107 utility::function_32b24db3127bff40("visual", "oni_spawn");
    waitframe();
    e_mover.var_c4c1edfeb33dd107 utility::function_32b24db3127bff40("visual", "oni_trail");
    path = [var_826c6ae555520f04.origin];

    for(node = var_826c6ae555520f04; isDefined(node.target); node = var_c27efcf4d873bd51) {
      var_c27efcf4d873bd51 = utility::getStruct(node.target);
      path[path.size] = var_c27efcf4d873bd51.origin;
    }

    e_mover thread utility::function_2159dd4196ff4b81(path, 4, 1, 0, 0, 0.8, 0.5, 0);
    e_mover waittill(#"stop_curve");
    e_mover.var_c4c1edfeb33dd107 setscriptablepartstate("impact", "collect");
  }

  a_players = getplayersinradius(var_ed100f9a07836d02.origin, 1000);

  if(a_players.size) {
    for(i = 0; i < a_players.size; i++) {
      if(isDefined(a_players[i])) {
        player = a_players[i];
        break;
      }
    }
  }

  if(isDefined(player)) {
    var_c92fd117651f9a60 = vectortoangles(player.origin - var_ed100f9a07836d02.origin);
  } else {
    var_c92fd117651f9a60 = var_ed100f9a07836d02.angles;
  }

  level.var_9c55e091eafbda5b = agent_manager::spawn_agent("zombie_orion", var_ed100f9a07836d02.origin, var_c92fd117651f9a60, "team_two_hundred");

  if(isDefined(level.var_9c55e091eafbda5b)) {
    n_round = zm_utility::get_round_number();

    if(n_round < 12) {
      n_round = 12;
    }

    level.var_9c55e091eafbda5b zombie_utils::function_b9f07a39b299f9d6(n_round);
    level.var_9c55e091eafbda5b thread function_35cf14766158106c();
    level.var_9c55e091eafbda5b thread function_77a07e538fffc5f5();

    if(isDefined(player)) {
      level thread function_7d21ff99616b2601("oni_spawn", 3.5, undefined, player);
    }
  } else {
    level utility::flag_set("pap_special_dead");
    level utility::flag_set("completed_pap_step_4");
    function_2b6c240aad69590f(var_ed100f9a07836d02.origin);
  }

  wait 1;
  level utility::flag_set("pap_door_found");
  level utility::flag_set("completed_pap_step_3");
  function_ecc91637c2a6fbb1();

  if(isDefined(e_mover.var_c4c1edfeb33dd107)) {
    e_mover.var_c4c1edfeb33dd107 freescriptable();
  }

  e_mover delete();
}

function function_33aec0696a5d893d() {
  wait 5;

  if(isDefined(level.var_9c55e091eafbda5b)) {
    level.var_9c55e091eafbda5b kill();
  }

  if(!zm_quest::function_73720cdf21c3cfd7(#"hash_83cebfb153a856aa", #"hanko_acquired")) {
    function_2b6c240aad69590f(utility::getStruct("pap_special").origin);
  }
}

function function_77a07e538fffc5f5() {
  self endon(#"death");
  val::set("pap_oni", "ignore_cleanup", 1);
  val::set("pap_oni", "ammomod_immune", 0);
  val::set("pap_oni", "ignore_blackhole_bomb", 1);
  val::set("pap_oni", "shadow_rift_lethal_tele_immune", 1);
  self.var_190f8e8daa83f8c = 1;
  self.var_7ee152b43c7188e1 = 1;
  self.ignore_enemy_count = 1;
}

function function_35cf14766158106c() {
  if(level utility::flag("pap_special_dead") || level utility::flag("hanko_acquired")) {
    return;
  }

  self waittill(#"death");
  level utility::flag_set("pap_special_dead");
  level utility::flag_set("completed_pap_step_4");
  musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_a9a7deee1b3f1238");
  function_ecc91637c2a6fbb1();
  v_pos = self.origin;
  var_e25acb1b3e85d096 = zone_manager::function_90e5c3e2272b0130(utility::getStruct("pap_name").origin);

  if(var_e25acb1b3e85d096.zone_name == "zone_main_keep_top") {
    v_pos = utility::getStruct("pap_special").origin;
  }

  function_2b6c240aad69590f(v_pos);
}

function function_2b6c240aad69590f(v_pos) {
  itembundle = getscriptbundle(%"hash_4a63a65301074e30");
  spawnoptions = common_item::function_bc5ff2958b71a708(v_pos);
  spawnoptions.critical = 1;
  spawnoptions.var_fd47e835523b473f = 1;
  positioningdata = common_item::function_b4bee4333994e45a(v_pos, (0, 0, 0));
  level.var_6ad5ce6098db9099.var_fe42e209379e582f = common_item::function_2352d25db9e97696(itembundle, 1, positioningdata, spawnoptions);
  level.var_6ad5ce6098db9099.var_fe42e209379e582f setscriptablepartstate("zmloot_quest_hornet_pap_hanko", "visible");
  playsoundatpos(level.var_6ad5ce6098db9099.var_fe42e209379e582f.origin, "uin_zm_common_drop_item_key");
  level utility::flag_set("hanko_dropped");
  function_ecc91637c2a6fbb1();
}

function function_68fdf91d05c9225c(params) {
  itembundle = params.bundle;
  player = params.player;

  switch (itembundle.ref) {
    case #"hash_2031afad21bebf07":
      function_3b953d79b7c0128e(player);
      return;
  }
}

function function_3b953d79b7c0128e(player) {
  level.var_c3b4a2bc5c985294 = 1;
  zm_quest::function_4eefe6de31f5ddab(#"hash_83cebfb153a856aa", #"hanko_acquired", 1);
  player playsoundtoplayer("uin_zm_common_pickup_item_important", player);
  level thread function_7d21ff99616b2601("hanko_acquired", 0.25, "positive", player);
  var_1717f2f0352ec3d5 = zm_quest::function_23669314446ef229(#"mq");
  level zm_quest::function_b57dfe9625966b0b(#"mq", var_1717f2f0352ec3d5, #"hash_81e5e87b58751475", 3);
  zm_quest::function_55fa563df88a2834(#"mq", #"hash_81e5e87b58751475", 3, player);
  level utility::flag_set("hanko_acquired");
  level utility::flag_set("completed_pap_step_5");
  function_ecc91637c2a6fbb1();
}

function function_16f790bb53c4d789() {
  level utility::flag_wait("begin_round_logic");
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  var_7c06ccff26c8744e = utility::getStruct("pedestal");
  level.var_6ad5ce6098db9099.var_254898f77e247928 = utility::spawn_model(%"sat_zm_world_seed", var_1aa42e0234c5d37d.origin, var_1aa42e0234c5d37d.angles);
  level.var_6ad5ce6098db9099.var_871e06c56fc8ad07 = spawnscriptable(%"hash_689538f63d2319e2", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
  level.var_6ad5ce6098db9099.var_871e06c56fc8ad07 utility::function_7c10ea82c1e305b8("visual", "pedestal");
  level.var_6ad5ce6098db9099.var_b6e35db4ba0d7614 = 0;
  level.var_6ad5ce6098db9099.var_deb0d2ca018bfed8 = function_1239fa7b7687f9bf();
}

function function_f6953edf42d8c16d() {
  var_a65a556e144e8c0b = [];
  var_3305a2d594294379 = utility::getStruct("pap_room");
  level.var_6ad5ce6098db9099.zone = zone_manager::function_90e5c3e2272b0130(var_3305a2d594294379.origin);
  var_279789a71e0b8eff = level.var_6ad5ce6098db9099.zone zone_manager::function_9be530aafa9bf229(1, 1);
  var_c8423ec19f80f0d3 = arraycombine(var_279789a71e0b8eff, [level.var_6ad5ce6098db9099.zone]);
  var_79c84a925c286118 = namespace_c7157c2cd884c5d5::function_e05919b47b9a0cda("normal");

  foreach(zone in var_c8423ec19f80f0d3) {
    foreach(var_b1edbd9dec572875 in var_79c84a925c286118) {
      if(var_b1edbd9dec572875 == "zombie_base" || var_b1edbd9dec572875 == "zombie_base_armored_heavy" || var_b1edbd9dec572875 == "zombie_base_armored_light") {
        var_a65a556e144e8c0b[var_a65a556e144e8c0b.size] = zone_spawner::function_20c574a6ba7cc5c6(zone.script_zone_name, var_b1edbd9dec572875);
      }
    }
  }

  level thread function_d6a6d7c3a6a6ddc4(var_a65a556e144e8c0b);
}

function function_d6a6d7c3a6a6ddc4(var_a65a556e144e8c0b) {
  level endon(#"completed_pap_step_7");
  level.var_fd95cdf8682b52bc = 0;
  var_ab4c49769a763880 = function_34c031570593d00b();

  while(true) {
    if(level.var_fd95cdf8682b52bc < var_ab4c49769a763880 && zone_manager::function_91bf10cdf9f58492(level.var_6ad5ce6098db9099.zone.zone_name).size) {
      var_703b33e652831823 = utility::array_random(var_a65a556e144e8c0b);
      s_spawn_loc = utility::array_random(var_703b33e652831823);
      zombie_spawn(s_spawn_loc);
    }

    wait 0.25;
  }
}

function zombie_spawn(s_spawner) {
  var_727928867f05bd2a = ["zombie_base", "zombie_base_armored_light", "zombie_base_armored_heavy"];
  zombie_type = function_b3988325430ce242(utility::array_random(var_727928867f05bd2a));
  var_ea616919227739f = agent_manager::spawn_agent(zombie_type, s_spawner.origin, s_spawner.angles, "team_two_hundred");

  if(isDefined(var_ea616919227739f)) {
    var_ea616919227739f thread zone_spawner::function_ce10e453e7f7bb8e(s_spawner);
    var_ea616919227739f thread function_5471a0765d81e71f();
    var_ea616919227739f zm_utility::function_3954de7ad69d2e6d();
    var_ea616919227739f.var_45f79c4406a54e = 1;

    if(level.var_dd3790fa6c31accc < 5 && utility::cointoss()) {
      var_ea616919227739f.var_f4b17e5aeaefa16d = 1;
    }

    level.var_fd95cdf8682b52bc++;
  }
}

function function_6580683b94f4667e() {
  level endon(#"completed_pap_step_7");
  var_3305a2d594294379 = utility::getStruct("pap_room");
  zone = zone_manager::function_90e5c3e2272b0130(var_3305a2d594294379.origin);
  zone_name = zone.script_zone_name;
  level thread function_444e6daac7cafff2(zone_name);

  while(true) {
    var_974630840c9f7dd1 = zone_manager::function_91bf10cdf9f58492(zone_name);

    if(var_974630840c9f7dd1.size) {
      level utility::flag_set("pap_active");
      zone_spawner::function_2ce7db1d59b307d8(zone_name);

      foreach(player in var_974630840c9f7dd1) {
        player val::set("pap_charge", "round_spawning_ignore_player", 1);
      }
    } else {
      level utility::flag_clear("pap_active");
      zone_spawner::function_8a020f24a3b73c79(zone_name);

      foreach(player in var_974630840c9f7dd1) {
        player val::reset("pap_charge", "round_spawning_ignore_player");
      }
    }

    wait 0.5;
  }
}

function function_444e6daac7cafff2(zone_name) {
  level utility::flag_wait("power_on");
  wait 1;
  zone_spawner::function_8a020f24a3b73c79(zone_name);

  foreach(player in level.players) {
    player val::set("pap_charge", "round_spawning_ignore_player", 0);
  }
}

function function_6fb37d0c47c1efd0(sparams) {
  if(!level utility::flag("completed_pap_step_6")) {
    return;
  }

  zone = zone_manager::function_90e5c3e2272b0130(self.origin);

  if(zone != level.var_6ad5ce6098db9099.zone) {
    return;
  }

  if(isPlayer(sparams.eattacker) && !level utility::flag("completed_pap_step_7")) {
    var_92b21ca8efb6aef2 = distance2dsquared(level.var_6ad5ce6098db9099.var_254898f77e247928.origin, self.origin);

    if(var_92b21ca8efb6aef2 <= 62500 && !isDefined(level.var_6ad5ce6098db9099.b_completed) && isDefined(self.var_9f170546e7280cf8)) {
      level.var_6ad5ce6098db9099 thread function_d6acf515bc79fadf(var_92b21ca8efb6aef2, self getcentroid(), level.var_6ad5ce6098db9099.var_254898f77e247928.origin + (0, 0, 10));
    }
  }
}

function function_2e9e080237fd2e86() {
  var_3305a2d594294379 = utility::getStruct("pap_room");
  var_a77bb00f025e9731 = [];
  var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(var_3305a2d594294379.origin);
  zone_name = var_8c4fe62d01999d1e.script_zone_name;
  var_a77bb00f025e9731[var_a77bb00f025e9731.size] = zone_name;
  var_279789a71e0b8eff = var_8c4fe62d01999d1e zone_manager::function_9be530aafa9bf229(1, 1);

  foreach(zone in var_279789a71e0b8eff) {
    var_a77bb00f025e9731[var_a77bb00f025e9731.size] = zone.script_zone_name;
  }

  level thread namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("seed_charge", var_a77bb00f025e9731, #"hash_a3cdf6ccac66ba33");
  level utility::flag_wait("seed_charged");
  level thread namespace_3a4065374e79757b::function_e9fd14ede793ef0d("seed_charge");
}

function function_d6acf515bc79fadf(var_92b21ca8efb6aef2, v_org, v_dest) {
  n_time = var_92b21ca8efb6aef2 / 90000;
  var_7eeca3426600cbba = utility::spawn_model("tag_origin", v_org);
  var_7eeca3426600cbba.var_8a93c8d541818cdf = spawnscriptable(%"zm_sat_hornet_pap_fx", var_7eeca3426600cbba.origin);
  waitframe();
  var_7eeca3426600cbba.var_8a93c8d541818cdf utility::scriptable_setparententity(var_7eeca3426600cbba);
  var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("visual", "energy_trail");
  var_7eeca3426600cbba moveTo(v_dest, n_time);
  var_7eeca3426600cbba waittill(#"movedone");
  var_7eeca3426600cbba.var_8a93c8d541818cdf setscriptablepartstate("impact", "collect");

  if(self.var_b6e35db4ba0d7614 < level.var_6ad5ce6098db9099.var_deb0d2ca018bfed8) {
    self.var_b6e35db4ba0d7614++;

    if(self.var_b6e35db4ba0d7614 > 2 && !isDefined(level.var_da6db72a7d1745e0)) {
      level.var_da6db72a7d1745e0 = 1;
      level thread function_da6db72a7d1745e0();
    }

    if(!isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928.var_214bc6cea3285fe4)) {
      level.var_6ad5ce6098db9099.var_254898f77e247928.var_214bc6cea3285fe4 = 1;
      level.var_6ad5ce6098db9099.var_36c78645f0c2e9bb = spawnscriptable(%"zm_sat_hornet_pap_fx", level.var_6ad5ce6098db9099.var_254898f77e247928.origin + (0, 0, 10));
      level.var_6ad5ce6098db9099.var_36c78645f0c2e9bb utility::function_32b24db3127bff40("visual", "seed_ambient");
    }

    if(self.var_b6e35db4ba0d7614 >= level.var_6ad5ce6098db9099.var_deb0d2ca018bfed8) {
      self notify(#"Collected");

      if(!isDefined(self.b_completed)) {
        self.b_completed = 1;
        level utility::flag_set("seed_charged");
        var_4b676098ddbeb67e = spawnscriptable(%"zm_sat_hornet_pap_fx", level.var_6ad5ce6098db9099.var_254898f77e247928.origin + (0, 0, 10));
        var_4b676098ddbeb67e utility::function_32b24db3127bff40("visual", "attuned");
        earthquakeadvanced(0.4, 0.3, 0.2, 1.5, level.var_6ad5ce6098db9099.var_254898f77e247928.origin, 400, 600, 800);
        level thread function_cd8911ed82fa49c(level.var_6ad5ce6098db9099.var_254898f77e247928.origin, 400, "ground_pound_land");
        var_4b676098ddbeb67e function_3c73bc2f66ec5183(800);
        var_4b676098ddbeb67e freescriptable();
        wait 1;
        level thread function_855fe6e9d05070ad();
      }
    }
  }

  wait 0.5;
  var_7eeca3426600cbba.var_8a93c8d541818cdf freescriptable();
  var_7eeca3426600cbba delete();
}

function function_855fe6e9d05070ad() {
  level endon(#"game_ended");
  level utility::flag_wait("pap_setup");
  var_b5fd044cb523392c = utility::getStruct("pap_receptor");

  if(isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928)) {
    var_7cb33e012c8dcdaf = utility::spawn_model("tag_origin", level.var_6ad5ce6098db9099.var_254898f77e247928.origin + (0, 0, 10));
    var_7cb33e012c8dcdaf.var_4b676098ddbeb67e = spawnscriptable(%"zm_sat_hornet_pap_fx", level.var_6ad5ce6098db9099.var_254898f77e247928.origin + (0, 0, 10));
    var_7cb33e012c8dcdaf.var_4b676098ddbeb67e utility::function_32b24db3127bff40("visual", "attuned");
    wait 2;
    var_7cb33e012c8dcdaf.var_562783ccf24bafea = utility::spawn_model("tag_origin", var_7cb33e012c8dcdaf.origin);
    var_7cb33e012c8dcdaf.var_4b676098ddbeb67e utility::scriptable_setparententity(var_7cb33e012c8dcdaf.var_562783ccf24bafea);
    var_7cb33e012c8dcdaf.var_f9e940222a3863f1 = playfxontagsbetweenclients(level._effect["beam_power"], var_7cb33e012c8dcdaf, "tag_origin", var_7cb33e012c8dcdaf.var_562783ccf24bafea, "tag_origin");
    var_7cb33e012c8dcdaf.var_562783ccf24bafea moveTo(var_b5fd044cb523392c.origin, 0.25);
    wait 0.15;
    level.var_a4d31d6bbacf4b8c utility::function_7c10ea82c1e305b8("fx", "start");
    var_7cb33e012c8dcdaf.var_562783ccf24bafea waittill(#"movedone");
    var_7cb33e012c8dcdaf.var_4b676098ddbeb67e setscriptablepartstate("impact", "beam_end");
    level thread function_a53a9a5003ad5faa();
  }

  level utility::flag_set("completed_pap_step_7");
  zm_round_spawning::function_b1aacaee86092345(1, "pap_power");
  wait 4;
  wait 1;
  level val::set("power_on", "task_logic_activate", 1);

  if(isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928)) {
    if(isDefined(var_7cb33e012c8dcdaf.var_4b676098ddbeb67e)) {
      var_7cb33e012c8dcdaf.var_4b676098ddbeb67e setscriptablepartstate("visual", "power");
    }

    earthquakeadvanced(0.6, 0.3, 0.1, 1.5, level.var_6ad5ce6098db9099.var_254898f77e247928.origin, 800, 1000, 2000);
    level thread function_cd8911ed82fa49c(level.var_6ad5ce6098db9099.var_254898f77e247928.origin, 4000, "ground_pound_land");
  }

  level thread function_a6bc0fd444d898e7();
  level thread function_5dce91c80cb35a89();
  wait 0.5;
  level thread function_c5c35251fae794dc();
  level thread function_fbec7a4402d78637();
  level thread function_3b2889e665294018();
  function_a0565bbc8222f23f(var_7cb33e012c8dcdaf.var_4b676098ddbeb67e);
  function_a0565bbc8222f23f(var_7cb33e012c8dcdaf.var_f9e940222a3863f1);
  function_a0565bbc8222f23f(var_7cb33e012c8dcdaf);
  level utility::flag_set("power_on");
  function_12458eec1bd8398a();
  level thread function_36ef2aa33a8a09ec();
  level utility::flag_set("completed_pap_step_8");
  wait 1;
  level thread function_85cdcf47b98ca3c0();
  wait 7;
  zm_round_spawning::function_b1aacaee86092345(0, "pap_power");
}

function function_c5c35251fae794dc() {
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  var_817f60fa24e6d165 = spawnscriptable(%"zm_sat_hornet_pap_fx", var_1aa42e0234c5d37d.origin + (0, 0, 10));
  var_817f60fa24e6d165 setscriptablepartstate("visual", "power_blast");
  earthquakeadvanced(0.4, 0.3, 0.2, 8.5, var_1aa42e0234c5d37d.origin, 2000, 8000, 9000);
  playsoundatpos(var_1aa42e0234c5d37d.origin, #"hash_1b08210f2a7324db");
  wait 5;

  if(isDefined(var_817f60fa24e6d165)) {
    var_817f60fa24e6d165 freescriptable();
  }
}

function function_ba1efa50482a165a() {
  self endon(#"death");
  self playrumblelooponentity("ground_pound_land");
  wait 8.5;

  if(isDefined(self)) {
    self stoprumble("ground_pound_land");
  }
}

function function_fbec7a4402d78637() {
  wait 2;
  activateworldevent("we_vfx_world_seed_shockwave_ground_01");
  activateworldevent("we_vfx_world_seed_shockwave_ground_02");
}

function function_3b2889e665294018() {
  foreach(player in level.players) {
    if(isDefined(player) && isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928)) {
      player thread function_ba1efa50482a165a();
      player utility::function_32b24db3127bff40("hornet_pap_shockwave", "on");

      if(player function_5bf510005480ab04(level.var_6ad5ce6098db9099.var_254898f77e247928.origin, 0.7)) {
        player thread function_6943561c0d8f3b73("t10_ges_streak_nuke_death", 3);
      }
    }
  }

  wait 3;

  foreach(player in level.players) {
    if(isDefined(player)) {
      player utility::function_32b24db3127bff40("hornet_pap_shockwave", "off");
    }
  }
}

function function_a53a9a5003ad5faa() {
  level endon(#"power_on");
  var_d0f190960d9971b4 = getEnt("t_power_beam", "targetname");
  var_d0f190960d9971b4 thread function_3121b95b06f85927();

  while(true) {
    foreach(player in level.players) {
      if(player istouching(var_d0f190960d9971b4)) {
        player dodamage(5, var_d0f190960d9971b4.origin, var_d0f190960d9971b4);
      }
    }

    wait 0.25;
  }
}

function function_3121b95b06f85927() {
  level endon(#"power_on");

  while(true) {
    self waittill(#"trigger", ent);

    if(!isDefined(ent.var_cee8d8ffeae8773b) && isai(ent)) {
      ent.var_cee8d8ffeae8773b = 1;

      if(issubstr(ent.subclass, "zombie_base")) {
        ent.forceannihilate = 1;
        ent kill(self.origin, self);
        continue;
      }

      thread function_8ab7e4b315d2faa8(ent);
    }
  }
}

function function_8ab7e4b315d2faa8(ent) {
  level endon(#"power_on");
  ent endon(#"death");

  while(true) {
    n_damage = int(ent.health * 0.5);

    if(n_damage) {
      ent dodamage(n_damage, self.origin, self);
    }

    wait 1;
  }
}

function function_5dce91c80cb35a89() {
  level.var_6ad5ce6098db9099.var_8ece55dfc1d00878 = throttle::throttle_initialize("pap_kill");
  var_d0bf10f61a87b364 = getaiarray("team_two_hundred");

  if(isDefined(level.var_6ad5ce6098db9099.var_254898f77e247928)) {
    var_d0bf10f61a87b364 = utility::get_array_of_closest(level.var_6ad5ce6098db9099.var_254898f77e247928.origin, var_d0bf10f61a87b364);

    for(i = 0; i < var_d0bf10f61a87b364.size; i++) {
      if(isalive(var_d0bf10f61a87b364[i]) && var_d0bf10f61a87b364[i].aicategory === "normal") {
        throttle::throttle_wait_in_queue(level.var_6ad5ce6098db9099.var_8ece55dfc1d00878, var_d0bf10f61a87b364[i]);
        var_d0bf10f61a87b364[i] thread zm_utility::function_5bbd540197e3fd(100, 1.5, 2);
      }

      waitframe();
    }
  }
}

function function_3c73bc2f66ec5183(n_radius) {
  var_d0bf10f61a87b364 = getaiarrayinradius(self.origin, n_radius, "team_two_hundred");

  for(i = 0; i < var_d0bf10f61a87b364.size; i++) {
    if(var_d0bf10f61a87b364[i].aicategory === "normal") {
      var_d0bf10f61a87b364[i].forceannihilate = 1;
      var_d0bf10f61a87b364[i] kill();
    }

    waitframe();
  }
}

function function_12458eec1bd8398a() {
  var_b0f5ca579d03b5c = getEntArray("zombie_door", "targetname");

  foreach(var_53a8fe4eba7753a3 in var_b0f5ca579d03b5c) {
    if(var_53a8fe4eba7753a3.script_power === "power_on1" || var_53a8fe4eba7753a3.script_flag_set === "door_power_on") {
      foreach(door in var_53a8fe4eba7753a3.doors) {
        door doorbuy::function_f3160e450543b4f1();
      }
    }
  }

  level thread doorbuy::function_f036c23977df35fc(1);
  wait 0.9;
  level thread function_ded5f3db73098d7d(40);
  wait 0.3;
  level thread function_ded5f3db73098d7d(2);
  wait 0.1;
  level thread function_ded5f3db73098d7d(41);
  wait 0.5;
  level thread function_ded5f3db73098d7d(3);
  wait 0.1;
  level thread function_ded5f3db73098d7d(1);
  wait 0.3;
  level thread function_ded5f3db73098d7d(5);
}

function function_ded5f3db73098d7d(n_index) {
  var_ed100f9a07836d02 = utility::getStruct("vfx_mayhem_collapse_" + n_index);

  switch (n_index) {
    case 1:
      var_e7c3649b7afc0fdc = level.var_b30d42a5a5621ef8;
      var_1a66e5467a0b19b6 = level.var_28482b4ab6c94a7b;
      var_1a66e4467a0b1783 = level.var_28482c4ab6c94cae;
      break;
    case 2:
      var_e7c3649b7afc0fdc = level.var_b30d45a5a5622591;
      var_1a66e5467a0b19b6 = level.var_28561b4ab6d96ed0;
      var_1a66e4467a0b1783 = level.var_28561e4ab6d97569;
      break;
    case 3:
      var_e7c3649b7afc0fdc = level.var_b30d44a5a562235e;
      var_1a66e5467a0b19b6 = level.var_2851374ab6d3838d;
      var_1a66e4467a0b1783 = level.var_2851344ab6d37cf4;
      break;
    case 40:
      var_e7c3649b7afc0fdc = level.var_285e584ab6e1e0a5;
      var_1a66e5467a0b19b6 = level.var_a95cf05032c14f0c;
      var_1a66e4467a0b1783 = level.var_a95cf35032c155a5;
      break;
    case 41:
      var_e7c3649b7afc0fdc = level.var_285e574ab6e1de72;
      var_1a66e5467a0b19b6 = level.var_a9580c5032bb63c9;
      var_1a66e4467a0b1783 = level.var_a958095032bb5d30;
      break;
    case 5:
      var_e7c3649b7afc0fdc = level.var_b30d46a5a56227c4;
      var_1a66e5467a0b19b6 = level.var_285a034ab6dd2fdf;
      var_1a66e4467a0b1783 = level.var_285a044ab6dd3212;
      break;
  }

  if(n_index == 40) {
    var_f44669861aac0a47 = "mayhem_collapse_40";
    var_e2fdd3397bab4455 = "mayhem_end_a_40";
    var_e2fdd0397bab3dbc = "mayhem_end_b_40";
  } else if(n_index == 41) {
    var_f44669861aac0a47 = "mayhem_collapse_41";
    var_e2fdd3397bab4455 = "mayhem_end_a_41";
    var_e2fdd0397bab3dbc = "mayhem_end_b_41";
  } else {
    var_f44669861aac0a47 = "mayhem_collapse_" + n_index;
    var_e2fdd3397bab4455 = "mayhem_end_a_" + n_index;
    var_e2fdd0397bab3dbc = "mayhem_end_b_" + n_index;
  }

  if(isDefined(var_ed100f9a07836d02)) {
    var_8a93c8d541818cdf = spawnscriptable(%"hash_3d9076a7c511b6e1", var_ed100f9a07836d02.origin, var_ed100f9a07836d02.angles);
    var_8a93c8d541818cdf utility::function_32b24db3127bff40("visual", "collapse_" + n_index);
    var_e7c3649b7afc0fdc utility::function_32b24db3127bff40(var_f44669861aac0a47, "collapse");
    wait 0.6;
    var_e7c3649b7afc0fdc utility::function_32b24db3127bff40(var_f44669861aac0a47, "remove");
    var_c04b677b65b9cfc3 = 1;

    while(var_c04b677b65b9cfc3) {
      foreach(player in level.players) {
        if(distance2dsquared(var_ed100f9a07836d02.origin, player.origin) > 1000000) {
          var_c04b677b65b9cfc3 = 0;
        }
      }

      wait 1;
    }

    waitframe();
    var_1a66e5467a0b19b6 utility::function_32b24db3127bff40(var_e2fdd3397bab4455, "show");
    var_1a66e4467a0b1783 utility::function_32b24db3127bff40(var_e2fdd0397bab3dbc, "show");
    waitframe();
    var_1a66e5467a0b19b6 utility::function_32b24db3127bff40(var_e2fdd3397bab4455, "collapse");
    var_1a66e4467a0b1783 utility::function_32b24db3127bff40(var_e2fdd0397bab3dbc, "collapse");
    waitframe();
    var_1a66e5467a0b19b6 utility::function_32b24db3127bff40(var_e2fdd3397bab4455, "hide");
    var_1a66e4467a0b1783 utility::function_32b24db3127bff40(var_e2fdd0397bab3dbc, "hide");
    waitframe();
    var_1a66e5467a0b19b6 utility::function_32b24db3127bff40(var_e2fdd3397bab4455, "remove");
    var_1a66e4467a0b1783 utility::function_32b24db3127bff40(var_e2fdd0397bab3dbc, "remove");
  }
}

function function_fd91df3bcb0e5ff6() {
  var_e2fdd3397bab4455 = "mayhem_end_a_4a";
  var_e2fdd0397bab3dbc = "mayhem_end_b_4a";
  hidemayhem(var_e2fdd3397bab4455);
  hidemayhem(var_e2fdd0397bab3dbc);
  var_e2fdd3397bab4455 = "mayhem_end_a_4b";
  var_e2fdd0397bab3dbc = "mayhem_end_b_4b";
  hidemayhem(var_e2fdd3397bab4455);
  hidemayhem(var_e2fdd0397bab3dbc);

  for(i = 1; i < 4; i++) {
    var_e2fdd3397bab4455 = "mayhem_end_a_" + i;
    var_e2fdd0397bab3dbc = "mayhem_end_b_" + i;
    hidemayhem(var_e2fdd3397bab4455);
    hidemayhem(var_e2fdd0397bab3dbc);
  }

  hidemayhem("mayhem_end_a_5");
  hidemayhem("mayhem_end_b_5");
}

function function_97be7f92252977f9(sparams) {
  self endon(#"death");

  if(!level utility::flag("completed_pap_step_6") || level utility::flag("completed_pap_step_7")) {
    return;
  }

  thread function_6ec6da0ce67c0ed9();
}

function function_6ec6da0ce67c0ed9() {
  self endon(#"death");
  var_1aa42e0234c5d37d = utility::getStruct("seed");

  while(true) {
    self.var_9f170546e7280cf8 = 0;
    var_92b21ca8efb6aef2 = distance2dsquared(var_1aa42e0234c5d37d.origin, self.origin);

    if(var_92b21ca8efb6aef2 <= 62500 && !isDefined(level.var_6ad5ce6098db9099.b_completed) && zone_manager::function_90e5c3e2272b0130(self.origin) == level.var_6ad5ce6098db9099.zone) {
      self.var_9f170546e7280cf8 = 1;
    }

    if(self.var_9f170546e7280cf8 && !level utility::flag("completed_pap_step_7")) {
      function_7b8893987a6bacb8(1);
    } else {
      self.var_9f170546e7280cf8 = undefined;
      function_7b8893987a6bacb8(0);
    }

    wait 0.1;
  }
}

function function_80c9aa5438294f10() {
  v_org = self gettagorigin("j_mid_ri_1");
  v_ang = self gettagangles("j_mid_ri_1");
  knife = utility::spawn_model("execution_p47_me_sword01_v0", v_org, v_ang);
  knife linkTo(self, "j_mid_ri_1", (0, 1, 0), (180, 180, 180));
}

function function_883b24fb102f2d60() {
  var_d0bf10f61a87b364 = getaiarray("team_two_hundred");

  foreach(var_ea616919227739f in var_d0bf10f61a87b364) {
    if(issubstr(var_ea616919227739f.subclass, "zombie_base")) {
      var_ea616919227739f thread function_6ec6da0ce67c0ed9();
    }
  }
}

function private function_7b8893987a6bacb8(var_f1fbc291f2430b1e) {
  if(var_f1fbc291f2430b1e) {
    if(issubstr(self.subclass, "zombie_base")) {
      if(!namespace_b76ff2659823e89d::function_b8493889d87295a1() && self.var_45f79c4406a54e) {
        utility::function_32b24db3127bff40("base", "base_purple_eyes");
      }

      utility::function_32b24db3127bff40("hornet_pap_charge", "vfx_on");
    }

    return;
  }

  if(issubstr(self.subclass, "zombie_base")) {
    if(!namespace_b76ff2659823e89d::function_b8493889d87295a1() && self.var_45f79c4406a54e) {
      utility::function_32b24db3127bff40("base", "base_on");
    }

    utility::function_32b24db3127bff40("hornet_pap_charge", "vfx_off");
  }
}

function function_36ef2aa33a8a09ec() {
  level endon(#"game_ended");
  n_round = zm_utility::get_round_number();

  while(true) {
    wait randomfloatrange(10, 15);

    if(zm_utility::get_round_number() > n_round + 2) {
      break;
    }
  }

  level utility::flag_clear("pause_ambient_ash");
}

function function_668b3128737b8247() {
  level utility::flag_wait("power_on");
  s_start = utility::getStruct("k_start");
  var_ede3b496af27e4ba = spawnscriptable(%"zm_sat_hornet_pap_fx", s_start.origin, s_start.angles);
  var_ede3b496af27e4ba utility::function_32b24db3127bff40("visual", "katana_spawn");
  wait 1;
  var_ede3b496af27e4ba utility::function_32b24db3127bff40("visual", "katana_trail_kill");
  var_ede3b496af27e4ba.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", var_ede3b496af27e4ba.origin, var_ede3b496af27e4ba.angles);
  var_ede3b496af27e4ba utility::scriptable_setparententity(var_ede3b496af27e4ba.var_2b0c20cebe23ba0b);
  path = [s_start.origin];

  for(node = s_start; isDefined(node.target); node = var_c27efcf4d873bd51) {
    var_c27efcf4d873bd51 = utility::getStruct(node.target);
    path[path.size] = var_c27efcf4d873bd51.origin;
  }

  var_ede3b496af27e4ba.var_2b0c20cebe23ba0b thread utility::function_2159dd4196ff4b81(path, 10, 1);
  var_ede3b496af27e4ba.var_2b0c20cebe23ba0b thread function_e6a06431eb7d8dea();
  var_ede3b496af27e4ba.var_2b0c20cebe23ba0b waittill(#"stop_curve");
  var_ede3b496af27e4ba utility::function_32b24db3127bff40("visual", "hidden");
  var_7c06ccff26c8744e = utility::getStruct("pedestal");
  level thread function_bd544d318f33f816();
  var_4aba4433db85554b = spawnscriptable(%"zm_sat_hornet_pap_fx", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
  var_4aba4433db85554b setscriptablepartstate("visual", "katana_despawn");
  activateworldevent("we_vfx_hornet_sword_impact_pedestal");
  earthquakeadvanced(0.4, 0.3, 0.2, 1.5, var_7c06ccff26c8744e.origin, 400, 600, 800);
  level thread function_cd8911ed82fa49c(var_7c06ccff26c8744e.origin, 800, "ground_pound_land");

  if(isDefined(level.var_6ad5ce6098db9099.var_36c78645f0c2e9bb)) {
    level.var_6ad5ce6098db9099.var_36c78645f0c2e9bb freescriptable();
  }

  wait 0.5;
  level thread function_821fc42d473d0b40();
  wait 2;
  var_ede3b496af27e4ba.var_2b0c20cebe23ba0b delete();
  var_ede3b496af27e4ba freescriptable();
  var_4aba4433db85554b freescriptable();
}

function function_821fc42d473d0b40() {
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("power_on");
  waitframe();

  if(isDefined(level.var_6ad5ce6098db9099.var_871e06c56fc8ad07)) {
    level.var_6ad5ce6098db9099.var_871e06c56fc8ad07 utility::function_7c10ea82c1e305b8("visual", "pedestal_seal");
    level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9 = spawnscriptable(%"zm_sat_hornet_pap_fx", level.var_6ad5ce6098db9099.var_871e06c56fc8ad07.origin);
    wait 2;
  }

  if(isDefined(level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9)) {
    level.var_6ad5ce6098db9099.var_bed2c78d40b3dea9 utility::function_32b24db3127bff40("visual", "seed_hair");
  }
}

function function_bd544d318f33f816() {
  level utility::flag_wait("power_on");
  var_be17fae8e83d6e7b = utility::getStruct("embed", "script_noteworthy");
  level.var_6ad5ce6098db9099.var_9625ace7853a8286 = utility::spawn_model(%"sat_wm_me_elnath", var_be17fae8e83d6e7b.origin, var_be17fae8e83d6e7b.angles);
}

function function_564b22a62efd6c4f() {
  level endon(#"game_ended");
  level utility::flag_wait("completed_pap_step_7");

  foreach(player in level.players) {
    if(isalive(player) && player zm_vo::function_91b0f0914eff4e9d()) {
      player thread function_c4f3a51a7aeb05ba();
    }
  }
}

function function_c4f3a51a7aeb05ba() {
  self endon(#"death");
  earthquakeadvanced(0.3, 0.2, 0.1, 1.5, self.origin, 60, 70, 80);
  level thread function_cd8911ed82fa49c(self.origin, 40, "ground_pound_land");
  thread function_6943561c0d8f3b73(undefined, 2.5);
  self.var_ede3b496af27e4ba = spawnscriptable(%"zm_sat_hornet_pap_fx", self.origin, self.angles);
  self.var_ede3b496af27e4ba utility::function_32b24db3127bff40("visual", "katana_spawn");
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", self.var_ede3b496af27e4ba.origin, self.var_ede3b496af27e4ba.angles);
  self.var_ede3b496af27e4ba utility::scriptable_setparententity(self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b);
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b linkTo(self, "tag_origin", (16, 0, 48), (0, 0, 0));
  wait 0.5;
  self.var_ede3b496af27e4ba utility::function_32b24db3127bff40("visual", "katana_trail");
  wait 1.5;
  self hidepart("TAG_STOWED_BACKPACK_HIDE");
  v_forward = vectorNormalize(anglesToForward(self.angles)) * 200 + self.origin;
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b unlink();
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b moveTo(v_forward, 0.5);
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b waittill(#"movedone");
  thread function_a4c454ed237a6c5f();
  var_be17fae8e83d6e7b = utility::getStruct("k_start");
  n_speed = 1500;
  var_b6081b1b6ba5e8b5 = distance(var_be17fae8e83d6e7b.origin, self.origin);
  n_time = var_b6081b1b6ba5e8b5 / n_speed;

  if(n_time > 5) {
    n_time = 5;
  }

  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b moveTo(var_be17fae8e83d6e7b.origin, n_time);
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b waittill(#"movedone");
  self.var_ede3b496af27e4ba.var_2b0c20cebe23ba0b delete();
  self.var_ede3b496af27e4ba freescriptable();
}

function function_6943561c0d8f3b73(gestureref, duration) {
  self endon(#"death_or_disconnect");

  if(!isDefined(gestureref)) {
    gestureref = "vm_ges_shockstick_react";
  }

  curweapon = self getcurrentweapon();

  if(!isDefined(curweapon) || curweapon.basename === "none") {
    return;
  }

  if(weapon::isfistweapon(curweapon)) {
    gestureref = "vm_ges_shockstick_react_fists_t10";
  }

  while(!self isgestureplaying(gestureref)) {
    self forceplaygestureviewmodel(gestureref);
    waitframe();
  }

  wait duration;
  self stopgestureviewmodel(gestureref, 0.5);
}

function function_60376dd3f8070351() {
  level endon(#"open_sesame");
  level.var_6ad5ce6098db9099.a_s_waypoints = [];
  var_cc72eae32bbc2e16 = utility::getStruct("path_west_0", "script_noteworthy");
  var_961653937f914a24 = utility::getStruct("path_east_0", "script_noteworthy");
  level.var_6ad5ce6098db9099.a_s_waypoints[level.var_6ad5ce6098db9099.a_s_waypoints.size] = var_cc72eae32bbc2e16;
  level.var_6ad5ce6098db9099.a_s_waypoints[level.var_6ad5ce6098db9099.a_s_waypoints.size] = var_961653937f914a24;
  level.var_6ad5ce6098db9099.var_88b166dd74006c6d = var_cc72eae32bbc2e16;
  level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617 = var_961653937f914a24;
  function_ecc91637c2a6fbb1();
  level utility::flag_wait("path_chosen");
  var_cc72eae32bbc2e16 thread function_9768ead11e8a9c43();
  var_961653937f914a24 thread function_a7d5501b1dd83b41();
  function_ecc91637c2a6fbb1();
  level utility::flag_wait_any("door_lava_garden_to_second_bailey", "door_west_bailey_to_broken_turrets");
  function_ecc91637c2a6fbb1();
}

function function_9768ead11e8a9c43() {
  level endon(#"door_lava_garden_to_second_bailey", #"door_west_bailey_to_broken_turrets");
  level utility::flag_wait("door_start_to_third_bailey_west");
  level.var_6ad5ce6098db9099.var_88b166dd74006c6d = utility::getStruct(self.target);
  function_ecc91637c2a6fbb1();
  level utility::flag_wait("door_third_bailey_to_west_bailey");
  level.var_6ad5ce6098db9099.var_88b166dd74006c6d = utility::getStruct(level.var_6ad5ce6098db9099.var_88b166dd74006c6d.target);
  function_ecc91637c2a6fbb1();
}

function function_a7d5501b1dd83b41() {
  level endon(#"door_lava_garden_to_second_bailey", #"door_west_bailey_to_broken_turrets");
  level utility::flag_wait("door_start_to_third_bailey_east");
  level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617 = utility::getStruct(self.target);
  function_ecc91637c2a6fbb1();
  level utility::flag_wait("door_third_bailey_to_lava_garden");
  level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617 = utility::getStruct(level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617.target);
  function_ecc91637c2a6fbb1();
}

function function_d45316e66f064e7e(params) {
  if(!level utility::flag("path_chosen")) {
    level utility::flag_set("path_chosen");
  }
}

function function_277e591e97d5d692() {
  level endon(#"power_on");
  level utility::flag_wait("open_sesame");

  foreach(step in level.var_6ad5ce6098db9099.steps) {
    zm_quest::function_e65609834444650c(step);
  }

  foreach(var_631fe594d8d7fd66 in utility::getStructArray("ar_bnr")) {
    if(var_631fe594d8d7fd66.interact) {
      var_631fe594d8d7fd66.interact delete();
    }
  }

  wait 1;
  callback::remove("on_zombie_ai_spawned", &function_97be7f92252977f9);
  callback::remove(#"on_ai_killed", &function_6fb37d0c47c1efd0);
  level utility::flag_clear("pause_ambient_ash");
  level utility::flag_set("hornet_pap_quest_open_sesame_complete");
  zm_quest::function_4eefe6de31f5ddab(#"hash_83cebfb153a856aa", #"hanko_acquired", 1);

  if(!isDefined(level.hornet_mq.var_bf79654b8635e648)) {
    level.hornet_mq.var_bf79654b8635e648 = 0;
  }

  level.hornet_mq.var_bf79654b8635e648 = utility::function_5362640c80ccf9c5(level.hornet_mq.var_bf79654b8635e648, 13);
  level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_5674ab884e5e790a", level.hornet_mq.var_bf79654b8635e648);
  var_1717f2f0352ec3d5 = zm_quest::function_23669314446ef229(#"mq");
  level zm_quest::function_b57dfe9625966b0b(#"mq", var_1717f2f0352ec3d5, #"hash_81e5e87b58751475", 3);
}

function function_fc0c2c427f30b96a() {
  wait 5;
  level.player thread utility::function_72b6372d2d8c997("cer_zm_vm_ges_author_organism");
  wait 5;
  level.player stopgestureviewmodel();
}

function function_dbba969b8138dd8f() {
  foreach(var_631fe594d8d7fd66 in utility::getStructArray("ar_bnr")) {
    if(isDefined(var_631fe594d8d7fd66.var_4c3cc58c658fdb2b)) {
      var_631fe594d8d7fd66.var_4c3cc58c658fdb2b utility::function_32b24db3127bff40("model", "player");
    }
  }
}

function function_c18bdbf334f8dca0() {
  foreach(zone in level.var_6ad5ce6098db9099.var_60f10a48d7117b2e) {
    zm_utility::function_81ecff068420355d([zone], level.var_6f89b56853b0e818);
  }
}

function function_d84af0d2d9f5ad30() {
  foreach(var_253790f77e125d34 in level.var_6ad5ce6098db9099.var_da0a79ef903d0ac0) {
    if(isDefined(var_253790f77e125d34)) {
      var_253790f77e125d34 freescriptable();

      if(isDefined(var_253790f77e125d34.interact)) {
        var_253790f77e125d34.interact delete();
      }
    }
  }
}

function private function_fbb7d4c98261e273(zone_name) {
  var_93d84a67723d6fe6 = strtok(zone_name, "_");

  if(var_93d84a67723d6fe6.size > 3) {
    var_ed0268456daaf2df = var_93d84a67723d6fe6[0] + "_" + var_93d84a67723d6fe6[1] + "_" + var_93d84a67723d6fe6[2];
    return var_ed0268456daaf2df;
  }

  return zone_name;
}

function function_cd8911ed82fa49c(v_pos, n_radius, var_2c9997925f5b83e7) {
  a_players = getplayersinradius(v_pos, n_radius);

  foreach(player in a_players) {
    if(isalive(player)) {
      player playRumbleOnEntity(var_2c9997925f5b83e7);
    }
  }
}

function function_543179c3a70a24ee() {
  var_57c7ea84a67ec326 = ["door_start_to_third_bailey_west", "door_start_to_third_bailey_east", "door_third_bailey_to_lava_garden", "door_lava_garden_to_second_bailey", "door_second_bailey_to_main_bailey", "door_third_bailey_to_west_bailey", "door_west_bailey_to_broken_turrets", "door_broken_turrets_to_main_bailey"];
  var_b0f5ca579d03b5c = getEntArray("zombie_door", "targetname");

  foreach(door in var_b0f5ca579d03b5c) {
    if(arraycontains(var_57c7ea84a67ec326, door.script_flag_set)) {
      foreach(door in door.doors) {
        door doorbuy::function_f3160e450543b4f1();
      }
    }
  }
}

function function_116362c59412bd67() {
  var_b0f5ca579d03b5c = getEntArray("zombie_door", "targetname");

  foreach(door in var_b0f5ca579d03b5c) {
    if(door.script_flag_set === "door_main_bailey_to_main_keep") {
      foreach(door in door.doors) {
        door doorbuy::function_f3160e450543b4f1();
      }

      level utility::flag_set("completed_pap_step_2");
    }
  }
}

function function_a0565bbc8222f23f(ent) {
  if(!isDefined(ent)) {
    return;
  }

  if(isent(ent)) {
    ent delete();
    return;
  }

  ent freescriptable();
}

function function_78e3df30184e468a() {
  var_57c7ea84a67ec326 = ["door_main_bailey_to_main_keep_east_path", "door_main_bailey_to_main_keep_west_path", "door_main_keep_left_path_to_main_keep2", "door_main_bailey_to_main_keep_east_path", "door_main_keep_right_path_to_main_keep2"];
  var_b0f5ca579d03b5c = getEntArray("zombie_door", "targetname");

  foreach(door in var_b0f5ca579d03b5c) {
    if(arraycontains(var_57c7ea84a67ec326, door.script_flag_set)) {
      foreach(door in door.doors) {
        door doorbuy::function_f3160e450543b4f1();
      }
    }
  }
}

function function_c6a892557d67a731() {
  level endon(#"game_ended");

  while(!isDefined(level.var_9c55e091eafbda5b)) {
    wait 0.1;
  }

  wait 1;
  level.var_9c55e091eafbda5b kill();
}

function function_11e7549c11b7a2c() {
  if(isDefined(level.var_6ad5ce6098db9099.var_fe42e209379e582f)) {
    level.var_6ad5ce6098db9099.var_fe42e209379e582f freescriptable();
  }

  level.var_c3b4a2bc5c985294 = 1;
  level utility::flag_set("hanko_acquired");
}

function function_ecc91637c2a6fbb1() {
  if(level utility::flag("open_sesame") || level utility::flag("power_on")) {
    return;
  }

  if(!level utility::flag("path_chosen")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_88b166dd74006c6d], [level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617]], #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    } else {
      level thread update_guidance([[level.var_6ad5ce6098db9099.var_88b166dd74006c6d], [level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617]], #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    }

    return;
  }

  if(!level utility::flag("door_third_bailey_to_west_bailey") && !level utility::flag("door_third_bailey_to_lava_garden")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_88b166dd74006c6d], [level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617]], #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    } else {
      level thread update_guidance([[level.var_6ad5ce6098db9099.var_88b166dd74006c6d], [level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617]], #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    }

    return;
  }

  if(!level utility::flag("door_lava_garden_to_second_bailey") && !level utility::flag("door_west_bailey_to_broken_turrets")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_88b166dd74006c6d], [level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617]], #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    } else {
      level thread update_guidance([[level.var_6ad5ce6098db9099.var_88b166dd74006c6d], [level.var_6ad5ce6098db9099.var_e8cc899b1cdc8617]], #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    }

    return;
  }

  if(!level utility::flag("recaptured")) {
    level zm_quest::function_9f49b2a045ece8ae(level.var_6ad5ce6098db9099.var_4dccbd0938637832, 1, #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
    level utility::flag_wait("pap_banners_setup");

    if(level.var_6ad5ce6098db9099.var_3f91639de338c383.size == 2) {
      if(zm_quest::function_b0a5181ebe7bb905()) {
        level thread zm_quest::update_guidance(undefined, #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
      } else {
        level thread update_guidance(undefined, #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
      }

      namespace_132acff499720d13::function_1fa5bfd36bb20e8(level.var_6ad5ce6098db9099.var_3f91639de338c383[0]);
      namespace_132acff499720d13::function_1fa5bfd36bb20e8(level.var_6ad5ce6098db9099.var_3f91639de338c383[1]);
    } else if(level.var_6ad5ce6098db9099.var_3f91639de338c383.size == 1) {
      if(zm_quest::function_b0a5181ebe7bb905()) {
        level thread zm_quest::update_guidance(undefined, #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
      } else {
        level thread update_guidance(undefined, #"hash_83cebfb153a856aa", #"hash_8850ead8943f3e12");
      }

      namespace_132acff499720d13::function_1fa5bfd36bb20e8(level.var_6ad5ce6098db9099.var_3f91639de338c383[0]);
    }

    return;
  }

  if(!level utility::flag("open_gate")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[utility::getStruct("gate_entrance")]], #"hash_83cebfb153a856aa", #"hash_9ecf3b97fef2ab12");
    } else {
      level thread update_guidance([[utility::getStruct("gate_entrance")]], #"hash_83cebfb153a856aa", #"hash_9ecf3b97fef2ab12");
    }

    return;
  }

  if(!level utility::flag("door_main_bailey_to_main_keep_west_path") && !level utility::flag("door_main_bailey_to_main_keep_east_path")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_8cf3575a3d723376[0]], [level.var_6ad5ce6098db9099.var_8cf3575a3d723376[1]]], #"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49");
    } else {
      level thread update_guidance([[level.var_6ad5ce6098db9099.var_8cf3575a3d723376[0]], [level.var_6ad5ce6098db9099.var_8cf3575a3d723376[1]]], #"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49");
    }

    return;
  }

  if(!level utility::flag("door_main_keep_left_path_to_main_keep2") && !level utility::flag("door_main_keep_right_path_to_main_keep2")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_595dfc9210307963]], #"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49");
    } else {
      level thread update_guidance([[level.var_6ad5ce6098db9099.var_595dfc9210307963]], #"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49");
    }

    return;
  }

  if(!level utility::flag("pap_door_found")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[utility::getStruct("pap_entrance")]], #"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49");
    } else {
      level thread update_guidance([[utility::getStruct("pap_entrance")]], #"hash_83cebfb153a856aa", #"hash_ab68e3780f85ef49");
    }

    return;
  }

  if(!level utility::flag("pap_special_dead")) {
    zm_quest::function_935902a323ff8f4a(level.var_73fb6215ee18ec22.objindex);

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_9c55e091eafbda5b, 90]], #"hash_83cebfb153a856aa", #"hash_99282540551970a5");
    } else {
      level thread update_guidance([[level.var_9c55e091eafbda5b, 90]], #"hash_83cebfb153a856aa", #"hash_99282540551970a5");
    }

    return;
  }

  if(!level utility::flag("hanko_acquired")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[level.var_6ad5ce6098db9099.var_fe42e209379e582f, 16]], #"hash_83cebfb153a856aa", #"hash_18b6a75593d833b5");
    } else {
      level thread update_guidance([[level.var_6ad5ce6098db9099.var_fe42e209379e582f, 16]], #"hash_83cebfb153a856aa", #"hash_18b6a75593d833b5");
    }

    return;
  }

  if(!level utility::flag("pap_open")) {
    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[utility::getStruct("pap_entrance"), 16]], #"hash_83cebfb153a856aa", #"open_pap");
    } else {
      level thread update_guidance([[utility::getStruct("pap_entrance"), 16]], #"hash_83cebfb153a856aa", #"open_pap");
    }

    return;
  }

  if(!level utility::flag("seed_charged")) {
    var_1aa42e0234c5d37d = utility::getStruct("seed");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      level thread zm_quest::update_guidance([[var_1aa42e0234c5d37d, 28], [var_1aa42e0234c5d37d, 0, 250]], #"hash_83cebfb153a856aa", #"hash_12c330ca1f698c0b");
      return;
    }

    level thread update_guidance([[var_1aa42e0234c5d37d, 28], [var_1aa42e0234c5d37d, 0, 250]], #"hash_83cebfb153a856aa", #"hash_12c330ca1f698c0b");
  }
}

function update_guidance(var_f876db4a720ad76b, quest_ref, var_fe0e62bba060478e, var_ea6cb90f36a2e7bf = 0) {
  level endon(#"game_ended");
  function_c092b3e6ec3d0346();

  if(!var_ea6cb90f36a2e7bf) {
    if(isDefined(level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1)) {
      if(level.var_7cdd031e33789da7[level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1][level.var_1d8bcf5a19244e0e.var_fcdcd383b4f959ed] === utility::function_f1933af772476229(level.var_7cdd031e33789da7[level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1]) && !level.var_1d8bcf5a19244e0e.var_b75d36ea70a4ebc9) {
        zm_quest::function_fb3af5600f6a9441(4, 1, level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1, level.var_1d8bcf5a19244e0e.var_fcdcd383b4f959ed);
        waitframe();
        zm_quest::function_a81dd416b9036f0e(1, level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1);
        level.var_1d8bcf5a19244e0e.var_b75d36ea70a4ebc9 = 1;
        wait 10;

        if(!level.var_1d8bcf5a19244e0e.var_b75d36ea70a4ebc9 || level.var_7cdd031e33789da7[level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1][level.var_1d8bcf5a19244e0e.var_fcdcd383b4f959ed] != utility::function_f1933af772476229(level.var_7cdd031e33789da7[level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1])) {
          level.var_1d8bcf5a19244e0e.var_b75d36ea70a4ebc9 = 0;
          return;
        }

        level.var_1d8bcf5a19244e0e.var_b75d36ea70a4ebc9 = 0;
      }
    }
  }

  if(isDefined(var_f876db4a720ad76b)) {
    foreach(var_12112c5cb5d8d638 in var_f876db4a720ad76b) {
      if(isDefined(var_12112c5cb5d8d638[0])) {
        var_73fb6215ee18ec22 = spawnStruct();
        var_73fb6215ee18ec22.index = level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3.size;
        var_73fb6215ee18ec22.offset = var_12112c5cb5d8d638[1];
        var_73fb6215ee18ec22.radius = var_12112c5cb5d8d638[2];
        var_73fb6215ee18ec22.var_7658622ac37ea4e5 = var_12112c5cb5d8d638[4];
        var_73fb6215ee18ec22.var_895bdd0db4c4515 = (isDefined(var_12112c5cb5d8d638[5]) && !isarray(var_12112c5cb5d8d638[5]) ? [var_12112c5cb5d8d638[5]] : var_12112c5cb5d8d638[5]) ?? [];
        var_73fb6215ee18ec22.origin = isvector(var_12112c5cb5d8d638[0]) ? var_12112c5cb5d8d638[0] : var_12112c5cb5d8d638[0].origin;
        level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3[level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3.size] = var_73fb6215ee18ec22;

        if(isDefined(var_12112c5cb5d8d638[0]) && !isDefined(var_73fb6215ee18ec22.radius)) {
          if(!isDefined(var_73fb6215ee18ec22.offset)) {
            var_73fb6215ee18ec22.offset = 20;
          }

          if(isent(var_12112c5cb5d8d638[0])) {
            var_73fb6215ee18ec22.objindex = zm_quest::function_dc297429579c6e7f(string(var_73fb6215ee18ec22.index), 0, "ui_icon_zm_objective", undefined, "current", var_12112c5cb5d8d638[0], var_73fb6215ee18ec22.offset, var_12112c5cb5d8d638[3], undefined, 1, 0, undefined, var_73fb6215ee18ec22.var_895bdd0db4c4515);
          } else {
            var_73fb6215ee18ec22.objindex = zm_quest::function_b98d4144845ffc13(string(var_73fb6215ee18ec22.index), 0, "ui_icon_zm_objective", undefined, "current", var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.offset, var_12112c5cb5d8d638[3], undefined, 1, 0, var_73fb6215ee18ec22.var_895bdd0db4c4515);
          }

          continue;
        }

        if(isDefined(var_73fb6215ee18ec22.radius)) {
          if(var_73fb6215ee18ec22.offset > 0) {
            level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3[level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3.size - 1] game_utility::questcircle_create("testCircle_Orange", utility::getrandompointincircle(var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.offset), var_73fb6215ee18ec22.radius);
          } else {
            level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3[level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3.size - 1] game_utility::questcircle_create("testCircle_Orange", var_73fb6215ee18ec22.origin, var_73fb6215ee18ec22.radius);
          }

          if(var_73fb6215ee18ec22.var_7658622ac37ea4e5) {
            level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3[level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3.size - 1] thread game_utility::function_de7fe184eb0e834c();
            continue;
          }

          level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3[level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3.size - 1] game_utility::questcircle_showtoall();
        }
      }
    }
  }

  if(isDefined(quest_ref) && isDefined(var_fe0e62bba060478e)) {
    var_f1fda4194b5323db = zm_quest::function_878e500f7d327f32(quest_ref, var_fe0e62bba060478e);

    if(level.var_1d8bcf5a19244e0e.var_fcdcd383b4f959ed != var_fe0e62bba060478e || level.var_1d8bcf5a19244e0e.var_ec54378cf831e7c1 != quest_ref) {
      zm_quest::function_fba942a1cfd85f5d(1, 1, quest_ref, var_fe0e62bba060478e);

      if(level.var_7cdd031e33789da7[quest_ref][var_fe0e62bba060478e] == utility::array_get_first_item(level.var_7cdd031e33789da7[quest_ref])) {
        zm_quest::function_fb3af5600f6a9441(1, 1, quest_ref, var_fe0e62bba060478e);
        return;
      }

      zm_quest::function_fb3af5600f6a9441(2, 1, quest_ref, var_fe0e62bba060478e);
    }
  }
}

function function_c092b3e6ec3d0346() {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    zm_quest::function_317ab028e5aff982();
    return;
  }

  if(!isDefined(level.var_1d8bcf5a19244e0e)) {
    return;
  }

  if(!isDefined(level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3)) {
    return;
  }

  foreach(var_12112c5cb5d8d638 in level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3) {
    if(isDefined(var_12112c5cb5d8d638.radius) == 0) {
      zm_quest::function_935902a323ff8f4a(string(var_12112c5cb5d8d638.index));
      continue;
    }

    var_12112c5cb5d8d638 game_utility::questcircle_delete();
  }

  level.var_1d8bcf5a19244e0e.var_f1879f50f4eeaca3 = [];
}

function function_5bf510005480ab04(start, dot = 0.8, ignore_ent) {
  end = self getEye();
  angles = vectortoangles(start - end);
  forward = anglesToForward(angles);
  player_angles = self getplayerangles();
  player_forward = anglesToForward(player_angles);
  new_dot = vectordot(forward, player_forward);

  if(new_dot < dot) {
    return 0;
  }

  return trace::ray_trace_detail_passed(start, end, ignore_ent, trace::create_default_contents(1));
}

function function_7d21ff99616b2601(var_80ce893c79d1d533, n_delay, var_bdc867d656f2b4ca, player) {
  if(isDefined(n_delay)) {
    wait n_delay;
  }

  if(!isDefined(player)) {
    return;
  }

  if(player zm_vo::function_c8eac744bb525580()) {
    player_banter::function_3b5ae9db63bad39(var_80ce893c79d1d533, [player]);
    return;
  }

  if(!isDefined(var_bdc867d656f2b4ca)) {
    return;
  }

  if(var_bdc867d656f2b4ca == "notsure") {
    str_vo = #"hash_5212ed7ec42f115a";
  } else if(var_bdc867d656f2b4ca == "positive") {
    str_vo = #"bc_flavor_player_positive";
  } else if(var_bdc867d656f2b4ca == "negative") {
    str_vo = #"bc_flavor_player_negative";
  }

  battlechatter_mp::trysaylocalsound(player, str_vo);
}

function function_82a68906e225a996() {
  var_475fc14b3bb0b987 = [];

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      var_475fc14b3bb0b987[var_475fc14b3bb0b987.size] = player;
    }
  }

  if(var_475fc14b3bb0b987.size) {
    return var_475fc14b3bb0b987;
  }
}

function function_5fc0a5718bf2f262() {
  level endon(#"game_ended", #"open_sesame", self.str_flag);

  while(true) {
    occupants = zone_manager::function_91bf10cdf9f58492(self.zone.script_zone_name);

    if(occupants.size) {
      break;
    }

    wait 1;
  }

  if(!isDefined(level.var_5fc0a5718bf2f262)) {
    if(isalive(occupants[0]) && occupants[0] zm_vo::function_c8eac744bb525580()) {
      player = occupants[0];
    }

    level.var_5fc0a5718bf2f262 = 1;

    if(isDefined(player)) {
      function_7d21ff99616b2601("banner_zone_arrival", 0.1, "notsure", player);
    }
  }
}

function function_6031aaec15538482(player, str_state) {
  n_index = randomint(2);

  if(str_state == "start") {
    var_80ce893c79d1d533 = "start_banner_recapture_" + n_index;
  } else {
    var_80ce893c79d1d533 = "banner_recapture_fail_" + n_index;
  }

  level utility::flag_set("twins_dialogue_playing");
  overlord::playconversation(var_80ce893c79d1d533, level.players, 1, 1);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_80f345218cf87f1b(player) {
  n_index = randomint(2);
  var_80ce893c79d1d533 = "glyph_removed_" + n_index;
  level utility::flag_set("twins_dialogue_playing");
  overlord::playconversation(var_80ce893c79d1d533, level.players, 0.5, 1);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_a6d57ecdc2e2f223() {
  level endon(#"game_ended", #"open_sesame");
  n_index = 0;
  var_80ce893c79d1d533 = "pap_room_" + n_index;

  while(true) {
    occupants = zone_manager::function_91bf10cdf9f58492(level.var_6ad5ce6098db9099.zone.script_zone_name);

    if(occupants.size) {
      break;
    }

    wait 1;
  }

  level utility::flag_set("twins_dialogue_playing");
  overlord::playconversation(var_80ce893c79d1d533, occupants, 0.25, 1);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_da6db72a7d1745e0() {
  n_index = randomint(2);
  var_80ce893c79d1d533 = "seed_charge_" + n_index;
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  level utility::flag_set("twins_dialogue_playing");
  overlord::playconversation(var_80ce893c79d1d533, level.players, 0.5, 1);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_a4c454ed237a6c5f() {
  occupants = zone_manager::function_91bf10cdf9f58492(level.var_6ad5ce6098db9099.zone.script_zone_name);

  if(isDefined(self) && zm_vo::function_91b0f0914eff4e9d() && !arraycontains(occupants, self)) {
    player_banter::function_3b5ae9db63bad39("seed_charge", [self]);
  }
}

function function_e6a06431eb7d8dea() {
  wait 4;
  level utility::flag_set("twins_dialogue_playing");
  dialogue::say("dx_zm_hpwp_hpp2_psor_hpp2oroulsh", 1);
  level utility::flag_clear("twins_dialogue_playing");
}

function function_85cdcf47b98ca3c0() {
  wait 6.5;
  n_index = randomint(2);
  var_80ce893c79d1d533 = "power_destruction_" + n_index;
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  level utility::flag_set("twins_dialogue_playing");
  overlord::playconversation(var_80ce893c79d1d533, level.players, 0.1, 1);
  wait 4;
  occupants = zone_manager::function_91bf10cdf9f58492(level.var_6ad5ce6098db9099.zone.script_zone_name);

  if(occupants.size) {
    player_banter::function_3b5ae9db63bad39("power_destruction", occupants);
  }

  level utility::flag_clear("twins_dialogue_playing");
}