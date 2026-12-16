/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_boss_fight.gsc
*************************************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_21453148428dc2c0;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_26df541bce0105e;
#using scripts\mp\augments\zombie_augments.gsc;
#using script_28f8e299bbcf2c00;
#using script_2de83d6261680959;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_weather_ash.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\aitypes\zm_zombie_diana.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_assault_rounds.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using script_4fb7a9021a570c8a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_wiley_fox.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_mq_quest.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_falling_rocks.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_talisman.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_necrotic_fan_create_script.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_69318f8d1ba7f072;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\items\zm_item_ammo.gsc;
#using script_6d4c5bf7d72d6d4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_726b7f033a90911c;
#using script_75753577a55139f3;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using script_79edb4ed1f52fb62;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7f0fdfedd9ca7570;
#using script_9b5f893c39bde3a;
#using script_aa3bac81ad4fc8e;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\mp\armor;
#using scripts\mp\common\powerups\full_ammo;
#using scripts\mp\common\powerups\powerups;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerachievements;
#using scripts\mp\playerlogic;
#using scripts\mp\weapons;

#namespace namespace_81501eb340cfbb7e;

function private autoexec __init__system__() {
  system::register(#"hornet_boss_fight", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  level.var_703ffbe28e244b74 = {
    #var_1c20af01180087e0: [], #pause_add_spawning: 0, #var_d3cb692a83b72d98: 30, #var_d85a011a39aea0f1: 902500, #var_7143f13768f05e8e: 60, #var_120adf3ec39843eb: 55, #var_3a7c5451c5ba016f: [], #var_be82617e5e8087bd: []
  };
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7d1b4b7b23fd890d", &function_e83b11eb8fabc062);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"play_outro_igc", &function_10c5dca7fd606dfa);

  if(getdvarint(@ "hash_29d31b60035f04e8", 0)) {
    utility::delaythread(1, &start_boss_fight);
  }

  thread function_e7e946f3039f4a38();
  function_5945adbb022532ef();
  powerups::register_powerup("hornet_firefly_boss", &function_e414f20fd70c259a, &function_6ee60d5cadd9a4e6);
  powerups::register_powerup("hornet_ruby_boss", &function_bac94abddc2388ed, &function_6ee60d5cadd9a4e6);
  powerups::register_powerup("hornet_locust_boss", &function_baf213ed02ae7e83, &function_6ee60d5cadd9a4e6);
  scene::add_scene_func("sat_cin_zm_vig_death_diana", &function_993650b33e5f246e, "callback_play");
  scene::add_scene_func("sat_cin_zm_hornet_outro", &function_865300eb5cab0d91, "callback_play");
  scene::add_scene_func("sat_cin_zm_vig_plr_dth_diana", &function_7aa72deea6086933, "callback_play");
  utility::registersharedfunc(#"hornet_boss_fight", #"start_boss_fight", &start_boss_fight);

  level thread function_c86dafebefe9130e();
}

function function_993650b33e5f246e() {
  function_7bd644985a4684e8();
  function_b9b7016133517be(1, self.origin, 3000);
  zm_quest::function_2850bf8c7015dc92(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]);
}

function function_865300eb5cab0d91() {
  function_7bd644985a4684e8();

  foreach(var_c1431bb87d1ae18f in level.var_6c83d1b7ba6fafa5.var_ea07e36d8fd28578) {
    ammo_cache = var_c1431bb87d1ae18f.var_38ab0335efaa5fa5.var_a3338cc37b82b7b3;

    if(zone_manager::function_427ae6b3bc10b5ac(ammo_cache.origin, "zone_boss_arena_sw") || zone_manager::function_427ae6b3bc10b5ac(ammo_cache.origin, "zone_boss_arena_ne")) {
      ammo_cache setscriptablepartstate("base", "hidden");
      ammo_cache setscriptablepartstate("light", "hidden");
    }
  }

  function_b9b7016133517be(1, self.origin, 3000);
  zm_quest::function_2850bf8c7015dc92(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]);
}

function function_7aa72deea6086933() {
  function_7bd644985a4684e8();
  function_b9b7016133517be(1, self.origin, 3000);
  zm_quest::function_2850bf8c7015dc92(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]);
}

function function_7bd644985a4684e8() {
  deactivateworldevent("we_vfx_volcano_boss_erupt", 1);
  deactivateworldevent("we_vfx_volcano_boss_erupt_loop", 1);
  deactivateworldevent("we_vfx_volcano_boss_start", 1);
  deactivateworldevent("we_vfx_volcano_vista", 1);

  if(level.var_852213e2b06e3f79) {
    level.var_852213e2b06e3f79 freescriptable();
  }

  if(level.var_703ffbe28e244b74.entity.var_c435bf1af09a0686) {
    deactivateworldevent(level.var_703ffbe28e244b74.entity.var_c435bf1af09a0686, 1);
    level.var_703ffbe28e244b74.entity.var_c435bf1af09a0686 = undefined;
  }

  if(isarray(level.var_703ffbe28e244b74.entity.var_7209b234b5b93b6f)) {
    foreach(world_event in level.var_703ffbe28e244b74.entity.var_7209b234b5b93b6f) {
      deactivateworldevent(world_event, 1);
    }

    level.var_703ffbe28e244b74.entity.var_7209b234b5b93b6f = [];
  }
}

function function_b9b7016133517be(var_23aaedb4d3ed1411, origin, radius) {
  zombies = getaispeciesarray("all", "zombie");

  foreach(zombie in zombies) {
    if(!isalive(zombie) || zombie.magic_bullet_shield || zombie val::get("damageshield")) {
      continue;
    }

    zombie.nocorpse = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie kill();
  }

  if(var_23aaedb4d3ed1411) {
    var_847d084dec62c9ef = function_955f614470e71cb2(origin, radius, 1);
    utility::array_delete(var_847d084dec62c9ef);
  }
}

function private function_88ace301d085483f() {
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.aicategory == "boss") {
      continue;
    }

    if(zombie.aicategory != "elite" && zombie.aicategory != "special") {
      continue;
    }

    if(zombie.magic_bullet_shield || zombie.damageshield) {
      zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    zombie.nocorpse = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie kill();
    waitframe();
  }
}

function private post_main() {
  namespace_37a8ecd63200bbba::main();
}

function private function_5945adbb022532ef() {
  level.var_703ffbe28e244b74.var_ce153cff43b2fb6 = utility::getStruct("tag_align_hornet_boss_arena_north", "targetname");

  if(!isDefined(level.var_703ffbe28e244b74.var_ce153cff43b2fb6)) {
    level.var_703ffbe28e244b74.var_ce153cff43b2fb6 = {
      #angles: (0, 45, 0), #origin: (31165.9, 40160.2, 16570), #targetname: "tag_align_hornet_boss_arena_north"};
    utility::addstruct(level.var_703ffbe28e244b74.var_ce153cff43b2fb6);
  }

  level.var_703ffbe28e244b74.var_ce152cff43b2d83 = utility::getStruct("tag_align_hornet_boss_arena_east", "targetname");

  if(!isDefined(level.var_703ffbe28e244b74.var_ce152cff43b2d83)) {
    level.var_703ffbe28e244b74.var_ce152cff43b2d83 = {
      #angles: (0, 315, 0), #origin: (31303.8, 44286.2, 16570), #targetname: "tag_align_hornet_boss_arena_east"};
    utility::addstruct(level.var_703ffbe28e244b74.var_ce152cff43b2d83);
  }

  level.var_703ffbe28e244b74.var_ce151cff43b2b50 = utility::getStruct("tag_align_hornet_boss_arena_south", "targetname");

  if(!isDefined(level.var_703ffbe28e244b74.var_ce151cff43b2b50)) {
    level.var_703ffbe28e244b74.var_ce151cff43b2b50 = {
      #angles: (0, 225, 0), #origin: (35408.5, 44402.8, 16570), #targetname: "tag_align_hornet_boss_arena_south"};
    utility::addstruct(level.var_703ffbe28e244b74.var_ce151cff43b2b50);
  }

  level.var_703ffbe28e244b74.var_ce158cff43b3ab5 = utility::getStruct("tag_align_hornet_boss_arena_west", "targetname");

  if(!isDefined(level.var_703ffbe28e244b74.var_ce158cff43b3ab5)) {
    level.var_703ffbe28e244b74.var_ce158cff43b3ab5 = {
      #angles: (0, 135, 0), #origin: (35546.4, 40043.5, 16570), #targetname: "tag_align_hornet_boss_arena_west"};
    utility::addstruct(level.var_703ffbe28e244b74.var_ce158cff43b3ab5);
  }
}

function start_boss_fight(var_93fec5f95fe6e89f) {
  self notify(#"hash_b249d315bdb36eb8");
  self endon(#"hash_b249d315bdb36eb8");
  level endon(#"game_ended");
  function_9ed41066e44473e(level.var_5b30c08562022091);
  function_7609962a351a5650();
  level.var_e9bce67d0022b869 = 40000;
  level.var_dc81f03d76612023 = 1;
  level utility::flag_clear("rbz_allow_exfil");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_c86325bc7f9024b0");
  level.var_852213e2b06e3f79 = spawnscriptable("zm_sat_hornet_boss_fight_volcano_vista_audio", (31772, 39275, 17575));
  level musicbank_utility::function_683e33ddcb824d18(#"round_start");
  level musicbank_utility::function_683e33ddcb824d18(#"round_end");
  n_round = var_93fec5f95fe6e89f ?? zm_utility::get_round_number();

  foreach(var_6a4d3339a3b2819c in ["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]) {
    zone_manager::function_b59ce32b3b1a7b17(var_6a4d3339a3b2819c, 1);
  }

  level.var_1599a55445d3259f = level.cratedropdata.heliheight;
  level.cratedropdata.heliheight = (33370, 42192, 16626)[2] + 1000;
  utility::callsharedfunc(#"zombie", #"hash_d4fd1ac4daa061c6");
  function_2c3568bb8ce4bf7();

  if(getdvarint(@ "hash_29d31b60035f04e8", 0) || level.var_8bd966e8e0c1bbaa) {
    if(!level utility::flag("open_sesame")) {
      zm_utility::open_sesame();
    }

    level notify(#"restart_round");
    n_round = level.var_5b30c08562022091 ?? function_b80976b7930587b4();

    if(zm_utility::get_round_number() != n_round) {
      zm_round_logic::function_68bdb49c82c0f892(n_round);
      zm_round_logic::function_895fdc21ab019efe();
    }

    zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);

    if(getdvarint(@ "hash_29d31b60035f04e8", 0) && !level.var_8bd966e8e0c1bbaa) {
      level thread function_5f0a50b61f3da74c();
    }

    foreach(player in level.players) {
      player thread function_a52a3295de3df985(0);
    }

    wait 1;
    level thread function_8ef95d5d6219b790();
    level.var_8bd966e8e0c1bbaa = undefined;
  } else {
    foreach(player in level.players) {
      player thread function_a52a3295de3df985(1);
    }
  }

  if(level.var_65cedb384457695e) {
    wait 1;
    level thread function_8ef95d5d6219b790();
    level.var_8bd966e8e0c1bbaa = undefined;
  }

  level callback::callback("zm_mq_final_fight_start", {
    #timestamp: gettime()
  });
  current_round = zm_utility::get_round_number();

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    zm_round_logic::function_895fdc21ab019efe();
    level thread function_543c6d34df8938b8();
  } else if(level.var_d24f252481caf90d.var_f5ccb123516bb648 == current_round) {
    var_e66d49f15baf88a7 = current_round + 2;
    namespace_132acff499720d13::function_52f7e142e34bc386(var_e66d49f15baf88a7);
    zm_round_spawning::function_9fd9e12523021d1d(level.var_d24f252481caf90d.var_f5ccb123516bb648, var_e66d49f15baf88a7);
  }

  zm_round_spawning::function_b1aacaee86092345(1, "honet_boss_fight_pause_spawning");
  level val::set("tasks_hornet_boss_fight", "task_logic_activate", 0);
  spawn_boss(n_round);
  function_c7257c02bbf0b1eb();
  level.var_9c0d12c8f8edeb3d = "sat_cin_zm_vig_plr_dth_diana";
  level.var_528647642745abab = utility::getStruct("sat_cin_zm_vig_plr_dth_diana", "targetname");
  level.var_654073823a58b613 = &function_8ee476f4ad76c216;
  level.var_9075568a1189c7c9 = 1;
  level thread function_2a2dc4458e023072();
  function_187778d499d053eb();
  thread function_7df9252ff1c5d440();
  level utility::flag_wait("hornet_boss_fight_intro_complete");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_set("directed_damage_boss");
    function_ecc91637c2a6fbb1();
  }

  level thread function_7b3a45c4fdbfc566();
  level thread function_f9d693fe94b1c1c();
  utility::array_thread(level.players, &val::reset_all, "hornet_boss_fight");
  utility::flag_set("hornet_boss_fight_start");
  activateworldevent("we_vfx_volcano_vista", 1);
  activateworldevent("we_vfx_volcano_boss_start", 1);
  level.var_703ffbe28e244b74.entity thread function_8744ea5df5117a61();
  level.var_703ffbe28e244b74.entity utility::waittill_any_in_array(["diana_fade_in_to_death_igc_complete", "death"]);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_set("directed_end_boss");
    function_ecc91637c2a6fbb1();
  }

  level.var_2d7f360a931545ed = !utility::flag_exist("playing_game_over_scene");
  level thread function_efbf0a45c4ba7936();
}

function private function_543c6d34df8938b8() {
  level endon(#"hash_269834394b0cb506");
  wait 10;

  if(level utility::flag("ar_active")) {
    zm_round_logic::function_895fdc21ab019efe();
  }
}

function private function_a52a3295de3df985(var_c8d308fc8378e610) {
  if(var_c8d308fc8378e610) {
    utility::waittill_notify_or_timeout("fasttravel_start", 10);
    wait 4;
  }

  if(self) {
    self function_d88e8eab88c50c13(1);
  }
}

function private function_8744ea5df5117a61() {
  msg = level.var_703ffbe28e244b74.entity utility::waittill_any_in_array_return(["diana_death_igc_transition", "death"]);
  level notify(#"hash_a35f3533da3f5d81");
  level namespace_c885ed79305d37ad::function_91ad74da91af1982(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]);

  if(msg == "diana_death_igc_transition") {
    function_4f521f13ffb9a9d6();
  }
}

function private function_efbf0a45c4ba7936() {
  level notify(#"hash_768127cac878630f");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_7e42683f59c52032");

  foreach(player in level.players) {
    if(!player) {
      continue;
    }

    if(player.var_4fd5ac47a9bd8c18) {
      player.var_4fd5ac47a9bd8c18 utility::callsharedfunc(#"w_mod", #"hash_a187578a9a957570", player);
    }

    allequip = player weapons::getallequip();

    foreach(equip in allequip) {
      if(equip && equip.equipmentref == "equip_blackhole_bomb") {
        equip weapons::deleteexplosive();
      }
    }

    player.var_7ab4c9acb317c405 = undefined;

    if(level.var_2d7f360a931545ed) {
      player setclienttriggeraudiozone("zm_sat_hornet_death_igc");
    }

    player val::set_array("hornet_boss_ending_igcs", ["ignoreme", "damage"], 1);
    player val::set("hornet_boss_ending_igcs", "show_hud", 0);
  }

  function_1a46a56a1b1a3eea((33370, 42192, 16626), 1500);
  level thread function_ced36fcacbb1cc1f();
  function_ff1c14eb2cd91691();
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level.var_654073823a58b613 = undefined;
  level.var_9075568a1189c7c9 = undefined;
  level.cratedropdata.heliheight = level.var_1599a55445d3259f;
  level.var_1599a55445d3259f = undefined;
  level thread function_11d1867a975c9a73();
  namespace_4443aa7f6059f249::function_34532b42a097d6b5();
  namespace_eda35935b3eb9374::function_98a988d689bf0e8b(1);
  level.var_703ffbe28e244b74.entity namespace_3333f15122a725d8::function_4084db6a60bfeb55();
  level.var_703ffbe28e244b74.entity namespace_e32f30a543f3334::function_95d3b9d0dd153b31();
  level.var_703ffbe28e244b74.entity namespace_a8526bd2e01c9b3e::function_c40d8c7dad9b7976();
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie) || zombie == level.var_703ffbe28e244b74.entity) {
      continue;
    }

    zombie.nocorpse = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie kill();
  }

  zm_quest::function_2850bf8c7015dc92(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]);

  if(level.var_2d7f360a931545ed) {
    utility::flag_wait_or_timeout("diana_death_igc_complete", 15);
    level musicbank_utility::function_e146ca500a84f52f(#"round_start");
    level musicbank_utility::function_e146ca500a84f52f(#"round_end");

    foreach(player in level.players) {
      player clearsoundsubmix("sat_zm_hornet_boss");
    }

    var_181bfe57b6b9d727 = level zm_quest::function_73720cdf21c3cfd7(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899") ?? 0;
    var_181bfe57b6b9d727 = utility::function_5362640c80ccf9c5(var_181bfe57b6b9d727, 21);
    level zm_quest::function_4eefe6de31f5ddab(#"hash_bdb609e170f7f8b1", #"hash_6fa8cda7b6053899", var_181bfe57b6b9d727);
    function_af128c8a75662591();
    utility::flag_set("hornet_boss_fight_complete");
    utility::flag_clear("hornet_boss_fight_start");
    var_968e3a0a2071cb3d = !level.var_65cedb384457695e;

    if(var_968e3a0a2071cb3d) {
      level thread function_1b0b03050cb7f8f7();
      level waittill(#"hash_269834394b0cb506");
    }

    utility::array_thread(level.players, &val::reset, "hornet_boss_ending_igcs", "show_hud");
    function_c32ea4de009cc0d4();
  }
}

function private function_6d904a7e37f8dc1f(origin, radius) {
  var_5c9532a0379ab36a = [];
  root = powerups::function_8ee77fc699f9d8c3();
  active_powerups = root.active_powerups;

  if(!isarray(active_powerups) || active_powerups.size <= 0) {
    return var_5c9532a0379ab36a;
  }

  radius_sq = radius * radius;

  foreach(powerup in active_powerups) {
    if(!isDefined(powerup)) {
      continue;
    }

    if(distancesquared(powerup.origin, origin) <= radius_sq) {
      var_5c9532a0379ab36a[var_5c9532a0379ab36a.size] = powerup;
    }
  }

  return var_5c9532a0379ab36a;
}

function private function_1a46a56a1b1a3eea(origin, radius) {
  var_ce607c804a2b8215 = function_6d904a7e37f8dc1f(origin, radius);

  foreach(powerup in var_ce607c804a2b8215) {
    if(isDefined(powerup)) {
      powerup powerups::powerup_delete();
    }
  }
}

function private function_ced36fcacbb1cc1f() {
  level endon(#"game_ended");
  level utility::waittill_notify_or_timeout("hornet_boss_reset_gameplay_after_exfil_vote_complete", 120);

  foreach(player in level.players) {
    player val::reset_all("hornet_boss_ending_igcs");
  }
}

function private function_2a2dc4458e023072() {
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_d938ff4d7f6235da = 300;
  var_21b394ead72bc0b = level.var_703ffbe28e244b74.var_4b68c903144fea03 ? 3 : 0;
  namespace_4443aa7f6059f249::function_f0665edb8caafe15((33370, 42192, 16626));
  namespace_4443aa7f6059f249::function_d2691457fcb21c95((33370, 42192, 16626), 1200);
  namespace_4443aa7f6059f249::function_96dd573261cf2dc6(50);
  namespace_4443aa7f6059f249::function_c367c0ea85e3b628((level.var_703ffbe28e244b74.var_3bc8868c04316fb3 ?? 20) + var_21b394ead72bc0b);

  level notify(#"hash_c73c4893c7c997b1");

  level thread function_a5622c9de63238b1();
  level.var_c50a6791b09e24ba = 0;
  level childthread function_8688509a4ab44508();

  if(level.var_940a4ec67a9e7d5d) {
    function_88ace301d085483f();
    namespace_4443aa7f6059f249::function_49e891a53cce9a02(level.var_dd5901c8d0def54b.var_85405602b5bed610, "destroyed", level.var_703ffbe28e244b74.entity);
    level.var_703ffbe28e244b74.entity notify(#"hash_4ad5af914cce06a3");
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_1ad4a8059dfebbbc");

    foreach(player in level.players) {
      player setsoundsubmix("sat_zm_hornet_boss");
    }

    level.var_703ffbe28e244b74.entity function_786bb6aa1b76c7ee("in_intro_sequence", 0);
    level.var_703ffbe28e244b74.entity asm::function_7256f5ba459c840b("idle_in");
    level.var_703ffbe28e244b74.entity forceteleport(level.var_703ffbe28e244b74.var_ce153cff43b2fb6.origin, level.var_703ffbe28e244b74.var_ce153cff43b2fb6.angles, 8000);
    level.var_940a4ec67a9e7d5d = undefined;
    level.var_703ffbe28e244b74.entity.var_382b3e1f72536e3c = undefined;

    foreach(player in level.players) {
      player thread namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_diana_healthbar", level.var_703ffbe28e244b74.entity);
    }

    level thread function_e4e3ee7973fee3af();
    wait 0.1;
    level.var_703ffbe28e244b74.entity namespace_146a55a1d6991dbf::function_18dadfe96dbc0e42();
    level notify(#"hash_d69e9ba70f5bf07c");
  } else {
    level thread function_43e19a47d8a68e6a();
    level waittill(#"hash_4f8663a9389008fd");
    level.var_852213e2b06e3f79 setscriptablepartstate("eruption", "erupt");
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_1ad4a8059dfebbbc");

    foreach(player in level.players) {
      player setsoundsubmix("sat_zm_hornet_boss");
    }

    level.var_703ffbe28e244b74.entity notify(#"hash_4ad5af914cce06a3");
    level.var_703ffbe28e244b74.entity thread function_bf61c4bbd337fa21();
    level.var_703ffbe28e244b74.entity asm::asm_fireevent(level.var_703ffbe28e244b74.entity.asmname, "intro_start");
    level.var_703ffbe28e244b74.entity utility::waittill_notify_or_timeout("intro_start_end", 9.6);
    wait 1;
    var_515c41c5c6d82d34 = anglesToForward(level.var_703ffbe28e244b74.var_ce153cff43b2fb6.angles) * -2000;
    var_515c41c5c6d82d34 = level.var_703ffbe28e244b74.var_ce153cff43b2fb6.origin + var_515c41c5c6d82d34 + (0, 0, -2000);
    level.var_703ffbe28e244b74.entity forceteleport(var_515c41c5c6d82d34, level.var_703ffbe28e244b74.var_ce153cff43b2fb6.angles, 40000);
    level.var_703ffbe28e244b74.entity function_1e56472b6212eed1();
    level.var_703ffbe28e244b74.entity thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("intro_finish", "intro_finish", var_515c41c5c6d82d34, level.var_703ffbe28e244b74.var_ce153cff43b2fb6.angles, "entering_arena");
    level.var_703ffbe28e244b74.entity.var_382b3e1f72536e3c = undefined;
    level.var_703ffbe28e244b74.entity namespace_146a55a1d6991dbf::function_18dadfe96dbc0e42();

    foreach(player in level.players) {
      player thread namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_diana_healthbar", level.var_703ffbe28e244b74.entity);
    }

    level thread function_e4e3ee7973fee3af();
    level.var_703ffbe28e244b74.entity utility::waittill_notify_or_timeout("intro_finished", 4.5);
    var_7db363ec026d6bd = level.var_703ffbe28e244b74.entity.vantagepoints["south"].origin;
    var_245bcb148477cfd5 = level.var_703ffbe28e244b74.entity.vantagepoints["south"].angles;
    level.var_703ffbe28e244b74.entity forceteleport(var_7db363ec026d6bd, var_245bcb148477cfd5, var_d938ff4d7f6235da);
    thread function_c0770da56d534c29();

    if(level.var_e89ede0f3821c2aa == "talisman_charged") {
      level.var_703ffbe28e244b74.entity namespace_c88bf786cf91c1f0::function_bf6cf9f8510c6816(level.var_dd5901c8d0def54b.var_85405602b5bed610.scriptable);
      level.var_703ffbe28e244b74.entity notify(#"hash_24f5ea93fa5d2833", 0, 0, 1);
      level.var_703ffbe28e244b74.entity utility::waittill_notify_or_timeout("necrotic_projectile_end", 5);
      wait 0.2;
      namespace_4443aa7f6059f249::function_49e891a53cce9a02(level.var_dd5901c8d0def54b.var_85405602b5bed610, "destroyed", level.var_703ffbe28e244b74.entity);
    }

    level.var_703ffbe28e244b74.entity function_925c4af01cebb500();
    level.var_703ffbe28e244b74.entity function_786bb6aa1b76c7ee("in_intro_sequence", 0);
    level.var_e89ede0f3821c2aa = undefined;
  }

  level utility::flag_set("hornet_boss_fight_intro_complete");

  if(level.var_703ffbe28e244b74.var_4b68c903144fea03) {
    var_280510f9a6d6a305 = utility::array_random(level.var_dd5901c8d0def54b.var_7cab38f1d61bfe5);
    namespace_4443aa7f6059f249::function_49e891a53cce9a02(var_280510f9a6d6a305, "destroyed", level.var_703ffbe28e244b74.entity);
  }

  level.var_703ffbe28e244b74.var_e8d02e948d71bafe thread function_5c4b00f35ff82f3a();

  if(!callback::exists("on_zombie_ai_damaged", &function_263a6b7ab8df6028)) {
    level.var_703ffbe28e244b74.entity callback::add("on_zombie_ai_damaged", &function_263a6b7ab8df6028);
  }

  level utility::flag_wait("boss_second_stage");

  if(!getdvarint(@ "hash_ec4f031582b94425", 0) || getdvarint(@ "hash_85a66692f812170f", 0)) {
    function_60902db3e5b28ef3(2);
    level.var_703ffbe28e244b74.entity thread function_5cd2f27ba9782226();
    level.var_703ffbe28e244b74.entity utility::waittill_notify_or_timeout("hibernation_phase_complete", 57.1);
    level thread function_a09bf37439e1d3f();

    if(level.var_703ffbe28e244b74.var_b637cf356e0e8ff5 && !getdvarint(@ "hash_169846c664077bf", 0)) {
      level thread function_b903b13776f583e1();
    }
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_1ad4ab059dfec0d5");
  level.var_703ffbe28e244b74.entity namespace_e32f30a543f3334::function_e633291064c1db36(7);
  level.var_703ffbe28e244b74.entity namespace_e32f30a543f3334::function_d43db4f022d36e9c(70);
  level.var_703ffbe28e244b74.entity namespace_3333f15122a725d8::function_a9e1d8f1b636a60e(40);

  if(level.var_703ffbe28e244b74.var_a3c1ec18fc553adc != 0) {
    level.var_703ffbe28e244b74.entity namespace_3333f15122a725d8::function_f68f7d07e46fbb70(level.var_703ffbe28e244b74.var_a3c1ec18fc553adc);
  }

  level.var_703ffbe28e244b74.entity namespace_6e1c7271a6752420::function_610c28a74c4ef2ce(55);
  level.var_703ffbe28e244b74.entity namespace_a7c748ddbd44977e::function_63f502026e69ed0c(40);
  level.var_703ffbe28e244b74.entity namespace_146a55a1d6991dbf::function_324024ba7d02c81c(1);

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(PEDESTAL.var_ba25765f079cc7f9 == "ruby") {
      thread function_a31324f2d98e1126(PEDESTAL);
    }
  }

  level utility::flag_wait("boss_third_stage");

  if(!getdvarint(@ "hash_ec4f021582b941f2", 0) || getdvarint(@ "hash_1e077c52817a6ac0", 0)) {
    function_60902db3e5b28ef3(3);
    level.var_703ffbe28e244b74.entity thread function_5cd2f27ba9782226();
    level.var_703ffbe28e244b74.entity utility::waittill_notify_or_timeout("hibernation_phase_complete", 57.1);
    level thread function_a09be37439e1b0c();
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_1ad4aa059dfebf22");
  level.var_703ffbe28e244b74.entity namespace_e32f30a543f3334::function_e633291064c1db36(7);
  level.var_703ffbe28e244b74.entity namespace_e32f30a543f3334::function_d43db4f022d36e9c(100);
  level.var_703ffbe28e244b74.entity namespace_3333f15122a725d8::function_a9e1d8f1b636a60e(40);

  if(level.var_703ffbe28e244b74.var_a3c1ec18fc553adc != 0) {
    level.var_703ffbe28e244b74.entity namespace_3333f15122a725d8::function_f68f7d07e46fbb70(level.var_703ffbe28e244b74.var_a3c1ec18fc553adc);
  }

  level.var_703ffbe28e244b74.entity namespace_6e1c7271a6752420::function_610c28a74c4ef2ce(50);
  level.var_703ffbe28e244b74.entity namespace_a7c748ddbd44977e::function_63f502026e69ed0c(15);
  level.var_703ffbe28e244b74.entity namespace_a8526bd2e01c9b3e::function_e9b9e11cee8c27bc(25);
}

function private function_a5622c9de63238b1() {
  self notify(#"hash_bf441e9047716de3");
  self endon(#"hash_bf441e9047716de3");
  level waittill(#"hash_d69e9ba70f5bf07c");

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(PEDESTAL.var_ba25765f079cc7f9 == "firefly") {
      thread function_a31324f2d98e1126(PEDESTAL);
    }
  }
}

function private function_8688509a4ab44508() {
  self notify(#"hash_f0142320e6f8899c");
  self endon(#"hash_f0142320e6f8899c");
  level waittill(#"hash_c765e7a3c3acfaa9");

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(PEDESTAL.var_ba25765f079cc7f9 == "locust") {
      thread function_a31324f2d98e1126(PEDESTAL);
    }
  }
}

function private function_bf61c4bbd337fa21() {
  self notify(#"hash_714eafb827557275");
  self endon(#"hash_714eafb827557275");
  self endon(#"death");
  var_c6b28cb1ed1420f9 = 10000;
  self waittill(#"hash_ae768239069cce56");
  playrumbleonposition("zombie_diana_impact_rumble", (33370, 42192, 16626));
  earthquakeadvanced(0.4, 0.363636, 0.333333, 5, (33370, 42192, 16626), 4166.67, 4545.45, 5000);
  var_c2d140635f85f767 = self gettagorigin("tag_mouth_fx", 1);
  upvec = anglestoup(self.angles);
  var_2c4791a7cb56e579 = function_767584b2d3ddf986(utility::getfx("diana_necrotic_beam_attack_vfx"), var_c2d140635f85f767, vectortoangles(upvec), var_c2d140635f85f767 + upvec * var_c6b28cb1ed1420f9);
  var_2c4791a7cb56e579 namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
  thread utility::function_9a9165839779317f(var_2c4791a7cb56e579, "intro_beam_end");
  thread utility::delete_on_death(var_2c4791a7cb56e579);

  if(zm_utility::get_round_number() >= 100) {
    overlord::playevent("zm_special_round_start_vo", level.players, undefined, 1);
  }
}

function private function_b903b13776f583e1() {
  level endon(#"game_ended");
  level endon(#"hash_a35f3533da3f5d81");

  while(true) {
    level namespace_c885ed79305d37ad::function_d8678c685a005f29(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"], 1);
    wait randomfloatrange(30, 45);
    level namespace_c885ed79305d37ad::function_91ad74da91af1982(["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]);
    wait randomfloatrange(25, 40);
  }
}

function private function_1e56472b6212eed1() {
  traversalattributes = {};
  traversalattributes.startpos = self.origin;
  traversalattributes.endpos = level.var_703ffbe28e244b74.var_ce153cff43b2fb6.origin;
  traversalattributes.angles = level.var_703ffbe28e244b74.var_ce153cff43b2fb6.angles;

  if(traversalattributes.startpos && traversalattributes.endpos && traversalattributes.angles) {
    self settraversalattributes(traversalattributes.startpos, traversalattributes.endpos, traversalattributes.angles, traversalattributes.endpos);
  }
}

function private function_263a6b7ab8df6028(params) {
  var_c42125d6acb30443 = asm::asm_getcurrentstate(self.asmname) == "special_pain";

  if(var_c42125d6acb30443 || !self.var_f8115155adde44d[self.var_aaa137c3d26e323e]) {
    return;
  }

  var_bddcd5de72042f4b = self.var_f8115155adde44d[self.var_aaa137c3d26e323e] * self.maxhealth;

  if(self.health <= var_bddcd5de72042f4b && !level utility::flag("boss_second_stage")) {
    self.var_aaa137c3d26e323e = 2;
    callback::callback("new_diana_phase");
    level utility::flag_set("boss_second_stage");
    return;
  }

  if(self.health <= var_bddcd5de72042f4b && !level utility::flag("boss_third_stage")) {
    self.var_aaa137c3d26e323e = 3;
    callback::callback("new_diana_phase");
    level utility::flag_set("boss_third_stage");
    callback::remove("on_zombie_ai_damaged", &function_263a6b7ab8df6028);
  }
}

function private function_5cd2f27ba9782226() {
  self endon(#"death");
  var_f884160fb1f3fd42 = 50;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ea3c18c62ff7bad7");
  namespace_791e802f0a7cff48::hibernation_start();
  level.var_703ffbe28e244b74.entity utility::waittill_notify_or_timeout("hibernation_start_complete", 32.5);

  foreach(var_2e766ac2e3d5391e in level.var_dd5901c8d0def54b.var_af34bc9458b6a4ce) {
    if(var_2e766ac2e3d5391e.state == "destroyed") {
      namespace_4443aa7f6059f249::function_4a11d946b66c1758(var_2e766ac2e3d5391e);
    }

    namespace_4443aa7f6059f249::function_49e891a53cce9a02(var_2e766ac2e3d5391e, "destroyed", level.var_703ffbe28e244b74.entity);
  }

  if(!isDefined(level.var_92119e3c88eb426c)) {
    level.var_92119e3c88eb426c = randomint(1);
  }

  if(level.var_92119e3c88eb426c) {
    var_f06472d1768af74f = arrayrandomize(level.var_dd5901c8d0def54b.var_231315f075770bbd);

    foreach(var_4ecbd95081b44419 in var_f06472d1768af74f) {
      if(var_4ecbd95081b44419.state == "hidden") {
        namespace_4443aa7f6059f249::function_49e891a53cce9a02(var_4ecbd95081b44419, "destroyed", level.var_703ffbe28e244b74.entity);
        break;
      }
    }

    level.var_92119e3c88eb426c = 0;
  } else {
    var_a02f3bf1416a7778 = arrayrandomize(level.var_dd5901c8d0def54b.var_cacba977da4516c);

    foreach(var_90a795df9238489c in var_a02f3bf1416a7778) {
      if(var_90a795df9238489c.state == "hidden") {
        namespace_4443aa7f6059f249::function_49e891a53cce9a02(var_90a795df9238489c, "destroyed", level.var_703ffbe28e244b74.entity);
        break;
      }
    }

    level.var_92119e3c88eb426c = 1;
  }

  var_21b394ead72bc0b = level.var_703ffbe28e244b74.var_4b68c903144fea03 ? 3 : 0;

  switch (level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e) {
    case 2:
      namespace_4443aa7f6059f249::function_96dd573261cf2dc6(35);
      namespace_4443aa7f6059f249::function_c367c0ea85e3b628((level.var_703ffbe28e244b74.var_2a0d1547118ddc25 ?? 23) + var_21b394ead72bc0b);
      break;
    case 3:
      namespace_4443aa7f6059f249::function_96dd573261cf2dc6(25);
      namespace_4443aa7f6059f249::function_c367c0ea85e3b628((level.var_703ffbe28e244b74.var_eb822575c28a2007 ?? 26) + var_21b394ead72bc0b);
      break;
  }

  namespace_eda35935b3eb9374::function_ac8e615291a0a023(1);
  level notify(#"hash_768127cac878630f");
  level.var_703ffbe28e244b74.var_ab62d4ac6c7ef73a thread function_5c4b00f35ff82f3a();
  level utility::waittill_any_in_array_or_timeout(["all_talismans_charged", "dev_skip_hibernation"], 45);
  namespace_791e802f0a7cff48::function_fe583a3009a67df7();

  if(level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e >= level.var_703ffbe28e244b74.var_8a51c7aa42fd7382) {
    namespace_eda35935b3eb9374::function_9a22faf44c3f0c78([0.7, 1]);
  } else {
    namespace_eda35935b3eb9374::function_98a988d689bf0e8b();
  }

  level notify(#"hash_6222cdcd958a1f6b");
  level.var_703ffbe28e244b74.var_e8d02e948d71bafe thread function_5c4b00f35ff82f3a();
  wait 4.5;
  namespace_791e802f0a7cff48::function_a158e8b272958836();
  self.var_fbd2b9707b5bd16f = 0;
  var_e4eb48abb2477776 = vectornormalize2(level.var_703ffbe28e244b74.var_ce153cff43b2fb6.origin - (33370, 42192, 16626));
  var_e4eb48abb2477776 = vectorcross((0, 0, 1), var_e4eb48abb2477776) * var_f884160fb1f3fd42;
  powerups::powerup_drop("full_ammo", utility::drop_to_ground((33370, 42192, 16626) + var_e4eb48abb2477776) + (0, 0, 60), 60, undefined, "quest");
  powerups::powerup_drop("full_armor", utility::drop_to_ground((33370, 42192, 16626) - var_e4eb48abb2477776) + (0, 0, 60), 60, undefined, "quest");
  level.var_703ffbe28e244b74.entity notify(#"hibernation_phase_complete");
}

function function_b80976b7930587b4() {
  num_players = level.players.size;

  if(num_players <= 1) {
    return level.var_703ffbe28e244b74.var_6b7fb2da3cdf5121;
  }

  if(num_players <= 2) {
    return level.var_703ffbe28e244b74.var_6b83b8da3ce3542a;
  }

  if(num_players <= 3) {
    return level.var_703ffbe28e244b74.var_6b889eda3ce943d3;
  }

  return level.var_703ffbe28e244b74.var_6b8ca4da3ced46dc;
}

function private spawn_boss(n_round) {
  if(isalive(level.var_703ffbe28e244b74.entity)) {
    level.var_703ffbe28e244b74.entity.origin = (25388, 27166, 27680);
  }

  while(!isalive(level.var_703ffbe28e244b74.entity) || level.var_703ffbe28e244b74.entity.aicategory != "boss") {
    level.var_703ffbe28e244b74.entity = agent_manager::spawn_agent("zombie_diana", (25388, 27166, 27680), (0, 62, 0), zm_utility::function_bd2c15d9f0354e97());

    if(!isDefined(level.var_703ffbe28e244b74.entity)) {
      waitframe();
      continue;
    }

    level.var_703ffbe28e244b74.entity function_90b65a36a6c1814a();
    level.var_703ffbe28e244b74.entity.var_2fc3a5fb762afb6e = 0;
    level.var_703ffbe28e244b74.entity.var_521099eccef67894 = 1;
    visibility_mode::function_3afc3bc470c80e61(level.var_703ffbe28e244b74.entity, level.var_703ffbe28e244b74.entity.team);
    level.var_703ffbe28e244b74.entity.var_382b3e1f72536e3c = 1;
    level.var_703ffbe28e244b74.entity asm::function_7256f5ba459c840b("intro_in");
    level.var_703ffbe28e244b74.entity function_786bb6aa1b76c7ee("in_intro_sequence", 1);
    level.var_703ffbe28e244b74.entity.targetname = "HORNET_BOSS";
    level.var_703ffbe28e244b74.entity.var_1f6335e27ced5dca = 1;
    n_round = max(n_round, function_b80976b7930587b4());

    if(level.var_703ffbe28e244b74.entity zombie_utils::function_4bf8f8029470b1a() < n_round) {
      level.var_703ffbe28e244b74.entity zombie_utils::function_b9f07a39b299f9d6(n_round, 0, 1);
    }

    foreach(player in level.players) {
      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
      player utility::player_prestream_assets("hornet_boss", "entity", level.var_703ffbe28e244b74.entity, 2000);
    }

    level.var_703ffbe28e244b74.entity namespace_ad1e70308dadf7a4::function_bb84a2a1a383f923({
      #angles: level.var_703ffbe28e244b74.var_ce153cff43b2fb6.angles, #origin: level.var_703ffbe28e244b74.var_ce153cff43b2fb6.origin
    }, {
      #angles: level.var_703ffbe28e244b74.var_ce152cff43b2d83.angles, #origin: level.var_703ffbe28e244b74.var_ce152cff43b2d83.origin
    }, {
      #angles: level.var_703ffbe28e244b74.var_ce151cff43b2b50.angles, #origin: level.var_703ffbe28e244b74.var_ce151cff43b2b50.origin
    }, {
      #angles: level.var_703ffbe28e244b74.var_ce158cff43b3ab5.angles, #origin: level.var_703ffbe28e244b74.var_ce158cff43b3ab5.origin
    });

    if(level.var_703ffbe28e244b74.var_754b9305e6d92db9 != level.var_703ffbe28e244b74.entity.var_f8115155adde44d[1] || level.var_703ffbe28e244b74.var_2a9625e4994e3b70 != level.var_703ffbe28e244b74.entity.var_f8115155adde44d[2]) {
      level.var_703ffbe28e244b74.entity zombie_diana::function_2c054e2c3e95b33e(level.var_703ffbe28e244b74.var_754b9305e6d92db9, level.var_703ffbe28e244b74.var_2a9625e4994e3b70);
    }

    level.var_703ffbe28e244b74.entity zombie_diana::function_33cdc9a78e1b872b((33370, 42192, 16626), 1500);
    level.var_703ffbe28e244b74.entity namespace_3333f15122a725d8::function_d6a6dc868f2c4e06(level.var_703ffbe28e244b74.var_6b1405438bf971d);
    level.var_703ffbe28e244b74.entity namespace_6e1c7271a6752420::function_676c7ba89e8ccdef((33370, 42192, 16626));
    level.var_703ffbe28e244b74.entity namespace_a8526bd2e01c9b3e::function_5bcf086a3ac09f6c((33370, 42192, 16626));
    level.var_703ffbe28e244b74.entity namespace_a8526bd2e01c9b3e::function_eb67cab25bd84134(level.var_703ffbe28e244b74.var_10cee2dd281613f0);
    level.var_703ffbe28e244b74.entity namespace_a8526bd2e01c9b3e::function_487be135af565351(level.var_703ffbe28e244b74.var_689aac61e0378208);
    level.var_703ffbe28e244b74.entity namespace_ad1e70308dadf7a4::function_9bd74d854992fd6c(level.var_703ffbe28e244b74.var_811a1d3d27b1c649);

    if(level.var_703ffbe28e244b74.var_11acdfdbbfadf4b9 != 0) {
      level.var_703ffbe28e244b74.entity namespace_11bfef4f5e98b9a1::function_2add19745029c412(level.var_703ffbe28e244b74.var_11acdfdbbfadf4b9);
    }

    if(level.var_703ffbe28e244b74.var_c4dd99c9fb22b0b4 != 0) {
      level.var_703ffbe28e244b74.entity namespace_a7c748ddbd44977e::function_8b9e1d59323dcf9e(level.var_703ffbe28e244b74.var_c4dd99c9fb22b0b4);
    }

    if(level.var_703ffbe28e244b74.var_5622075a17b9e84 != 0) {
      level.var_703ffbe28e244b74.entity namespace_a7c748ddbd44977e::function_b15050bc8a54fed1(level.var_703ffbe28e244b74.var_5622075a17b9e84);
    }

    if(level.var_703ffbe28e244b74.var_48401477c1fa0414 != -1) {
      level.var_703ffbe28e244b74.entity namespace_1e557b23be78f7ba::function_66524aff88e1f47e(level.var_703ffbe28e244b74.var_48401477c1fa0414);
    }

    if(level.var_703ffbe28e244b74.var_1d344e7d3e199ee1 != -1) {
      level.var_703ffbe28e244b74.entity namespace_1e557b23be78f7ba::function_5550daad88f85dfb(level.var_703ffbe28e244b74.var_1d344e7d3e199ee1);
    }
  }
}

function private function_90b65a36a6c1814a() {
  self.var_f8115155adde44d = [1, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_754b9305e6d92db9, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2a9625e4994e3b70];
  ai::function_38dbe69f03da5207(int(self.maxhealth * level.var_703ffbe28e244b74.var_6a3ab214a35da1d5));
  self.var_9dd11279d5e371c7 *= level.var_703ffbe28e244b74.var_6a3ab214a35da1d5;
  self.health = self.maxhealth;
}

function private function_43e19a47d8a68e6a() {
  self notify(#"hash_3b4ec8651b7bc4ca");
  self endon(#"hash_3b4ec8651b7bc4ca");
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity function_786bb6aa1b76c7ee("in_intro_sequence", 1);
  namespace_4443aa7f6059f249::function_49e891a53cce9a02(level.var_dd5901c8d0def54b.var_85405602b5bed610, "active", level.var_703ffbe28e244b74.entity, 1);

  if(level.var_7a0e1cc5121e500d) {
    level utility::waittill_notify_or_timeout("fast_travel_into_boss_arena_complete", 24);
    level.var_7a0e1cc5121e500d = undefined;
    level thread zm_quest::update_guidance(undefined, #"hash_9b93f734e06df935", #"hash_64764973552723ac");
  }

  level notify(#"hash_d69e9ba70f5bf07c");
  function_88ace301d085483f();
  level.var_e89ede0f3821c2aa = level.var_dd5901c8d0def54b.var_85405602b5bed610.scriptable utility::waittill_any_timeout(60, "talisman_charged");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread zm_quest::update_guidance(undefined, #"hash_9b93f734e06df935", #"hash_2566d59ca728d71d");
  }

  level notify(#"hash_4f8663a9389008fd");
}

function private function_e4e3ee7973fee3af() {
  self notify(#"hash_5a5bc176eb708de6");
  self endon(#"hash_5a5bc176eb708de6");
  level.var_703ffbe28e244b74.entity endon(#"death");
  utility::flag_wait("playing_game_over_scene");
  wait 0.5;
  utility::array_thread(level.players, &namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69);
}

function private on_player_spawned(params) {
  if(!utility::flag("hornet_boss_fight_complete") && !self.var_2d6ce24b1278055a) {
    self function_d88e8eab88c50c13(1);
    namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b("zone_boss_arena");
    thread function_cd96995d9a559038(utility::array_random(var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a));
    wait 1;
    function_9cc2b48802345520();
  }
}

function private on_player_connect(params) {
  if(!utility::flag("hornet_boss_fight_complete")) {
    self function_d88e8eab88c50c13(1);
  }
}

function private function_2ed0e66395a9201a(params) {
  self.no_powerups = 1;
  self.var_825b17c932865df = 1;
  self.var_772c1d46c61305f8 = 1;
  self.var_825b17c932865df = 1;
  self.var_15598d8e493afe88 = 1;
  self.ignore_enemy_count = 1;
  val::set("boss_zombie", "ignore_cleanup", 1);
  self function_ec04263fa4f47f78(1);

  if(self.aicategory == "normal") {
    self.var_50c96a5c56dab386 = &function_acf02770d0dc43ac;
  }
}

function private function_acf02770d0dc43ac() {
  var_6e30eb840c024a84 = "zm_sat_hornet_boss_fight_normal_item_list";
  attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
  var_55f94a869dd7e4d5 = isPlayer(attacker) && attacker armor::function_22290101992e4874() <= 1;
  var_476fe576f05a4c8f = isPlayer(attacker) && attacker currency::get_currency_amount(#"salvage") < 1000;

  if(isstartstr(self.subclass, "zombie_base_armored") && var_55f94a869dd7e4d5) {
    var_6e30eb840c024a84 = level.var_703ffbe28e244b74.var_f1e8ce0d92289759 ?? "zm_sat_hornet_boss_fight_normal_armored_item_list";
  } else if(var_476fe576f05a4c8f) {
    var_6e30eb840c024a84 = "zm_sat_hornet_boss_fight_normal_low_salvage_item_list";
  }

  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function private function_9cc2b48802345520() {
  foreach(player in level.players) {
    if(isalive(level.var_703ffbe28e244b74.entity)) {
      player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_diana_healthbar", level.var_703ffbe28e244b74.entity);
      continue;
    }

    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function private function_8ee476f4ad76c216(var_be866219ba036c6, var_77fc4ed806f5cac9, var_51c533560222849c, var_9e41dd30435985b7) {
  var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b("zone_boss_arena");
  return var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a[self getentitynumber()];
}

function private function_1b0b03050cb7f8f7() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setclienttriggeraudiozone("zm_sat_hornet_outro_igc");
  }

  s_scene = utility::getStruct("sat_cin_zm_hornet_outro", "targetname");
  s_scene thread scene::pre_stream();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"endigc");
  s_scene scene::play();
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"endigc");
  level notify(#"hash_269834394b0cb506");
}

function private function_c32ea4de009cc0d4() {
  level endon(#"game_ended");
  level.var_2d7f360a931545ed = undefined;
  level.var_e9bce67d0022b869 = undefined;
  level.var_dc81f03d76612023 = undefined;
  utility::callsharedfunc(#"zombie", #"hash_edafec158d8c1bdc");
  teleport_pos = utility::getStruct("boss_exfil_loc", "targetname");

  if(level.var_65cedb384457695e) {
    level function_86248267cad4d9c4(teleport_pos);
    return;
  }

  if(!level.var_7a0e1cc5121e500d) {
    utility::array_thread(level.players, &val::set, "final_vote", "ignoreme", 1);
    var_f8a710a43590c8b1 = zm_quest::function_3477750f338de598(teleport_pos, &"ZM_SAT_HORNET/MISSION_COMPLETE_EXFIL", undefined, 0);
    utility::array_thread(level.players, &val::reset, "final_vote", "ignoreme");
  } else {
    foreach(player in level.players) {
      level thread zm_fasttravel::function_cbb08198e7c84adf(teleport_pos, player, undefined, undefined, 0);
    }
  }

  if(!var_f8a710a43590c8b1) {
    level thread function_78f9d6116fa25d95(teleport_pos);
  }

  level val::reset("tasks_hornet_boss_fight", "task_logic_activate");

  foreach(var_6a4d3339a3b2819c in ["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]) {
    zone_manager::function_b59ce32b3b1a7b17(var_6a4d3339a3b2819c, 0);
  }
}

function private function_86248267cad4d9c4(teleport_pos) {
  level thread function_78f9d6116fa25d95(teleport_pos);
  level val::reset("tasks_hornet_boss_fight", "task_logic_activate");
  utility::callsharedfunc(#"relics", #"hash_fa38053c35d06488", undefined, 1, teleport_pos);
  wait 5;

  foreach(var_6a4d3339a3b2819c in ["zone_boss_arena", "zone_boss_arena_n", "zone_boss_arena_e", "zone_boss_arena_s", "zone_boss_arena_w", "zone_boss_arena_nw", "zone_boss_arena_sw", "zone_boss_arena_ne", "zone_boss_arena_se"]) {
    zone_manager::function_b59ce32b3b1a7b17(var_6a4d3339a3b2819c, 0);
  }
}

function private function_78f9d6116fa25d95(teleport_pos) {
  foreach(player in level.players) {
    player function_d88e8eab88c50c13(0);
  }

  wait 3;
  level thread zm_quest::function_2e003fa13e881f92(teleport_pos);
  wait 15;
  zm_exfil::function_f26901c860968ae9(0);
  zm_round_spawning::function_b1aacaee86092345(0, "honet_boss_fight_pause_spawning");
  level utility::flag_set("rbz_allow_exfil");
  level notify(#"hornet_boss_reset_gameplay_after_exfil_vote_complete");
}

function function_ecc91637c2a6fbb1() {
  if(level utility::flag("directed_end_boss")) {
    level thread zm_quest::function_317ab028e5aff982();
    return;
  }

  if(level utility::flag("directed_damage_boss")) {
    level thread zm_quest::update_guidance(undefined, #"hash_9b93f734e06df935", #"directed_damage_boss");
  }
}

function private function_af128c8a75662591() {
  level utility::callsharedfunc(#"zombie_challenges", #"hash_9d1f38c29e4aa24a", #"hash_affe19b75ae41ebb", level.players);
}

function private function_7609962a351a5650() {
  var_18e665d90717fef3 = getentitylessscriptablearray(undefined, undefined, (33370, 42192, 16626), 3000);

  foreach(scriptable in var_18e665d90717fef3) {
    if(scriptable && scriptable.type == "sat_zm_ammo_cache") {
      scriptable utility::function_32b24db3127bff40("icon", "active_force_top");
    }
  }
}

function private function_8ef95d5d6219b790() {
  level notify(#"hash_8d599488361bba0b");
  var_64eedefd196f941b = (33936, 42559, 16761);
  var_c577fd45b822d99f = (0, 241, 0);
  var_ee99619d549e58c7 = anglestoright(var_c577fd45b822d99f) * 80;

  for(i = 0; i < level.players.size; i++) {
    level.players[i] setOrigin(var_64eedefd196f941b + var_ee99619d549e58c7 * i);
    level.players[i] setplayerangles(var_c577fd45b822d99f);
    waitframe();
  }
}

function private function_1e2e0a55b313622f() {
  level notify(#"hash_8d599488361bba0b");
  var_64eedefd196f941b = (323, -16743, 1410);
  var_c577fd45b822d99f = (0, 10, 0);
  var_ee99619d549e58c7 = anglestoright(var_c577fd45b822d99f) * 80;

  for(i = 0; i < level.players.size; i++) {
    level.players[i] setOrigin(var_64eedefd196f941b + var_ee99619d549e58c7 * i);
    level.players[i] setplayerangles(var_c577fd45b822d99f);
    waitframe();
  }
}

function private function_cd96995d9a559038(var_e94b45e0030d64e4, var_415fcbcfd1b4ef03) {
  self endon(#"disconnect");

  if(!isalive(self) || self.sessionstate == "spectator") {
    thread playerlogic::spawnclient();

    if(!isalive(self) || self.sessionstate == "spectator") {
      utility::waittill_any_timeout(5, "spawned_player");
    }
  }

  if(player::isinlaststand(self)) {
    laststand::exit("last_stand_revived", self);
  }

  if(!isalive(self) || self.sessionstate == "spectator") {
    thread playerlogic::spawnclient();

    if(!isalive(self) || self.sessionstate == "spectator") {
      utility::waittill_any_timeout(5, "spawned_player");
    }
  }

  self setadditionalstreamposuntilcleared(var_e94b45e0030d64e4.origin);

  if(var_415fcbcfd1b4ef03) {
    thread zm_fasttravel::function_8649f9a98d2d9ce3();
    thread zm_fasttravel::function_4f89a22055949335(1);
    thread zm_fasttravel::function_82590e8b31179537(var_e94b45e0030d64e4, 1, undefined, 1, 0);
  } else if(isalive(self) && self.sessionstate != "spectator") {
    self dontinterpolate();
    self setOrigin(var_e94b45e0030d64e4.origin);
    angles = var_e94b45e0030d64e4.angles ?? (0, 0, 0);
    self setplayerangles(angles);
  }

  wait 0.5;
  self.var_7ab4c9acb317c405 = utility::drop_to_ground((33370, 42192, 16626));
  level.var_703ffbe28e244b74.var_be82617e5e8087bd = arraycombineunique(level.var_703ffbe28e244b74.var_be82617e5e8087bd, [self]);
  wait 4.55;

  if(var_415fcbcfd1b4ef03) {
    waitframe();
    thread zm_fasttravel::function_4f89a22055949335(0);
  }

  self clearadditionalstreampos();
}

function private function_c7257c02bbf0b1eb() {
  level.var_703ffbe28e244b74.var_e8d02e948d71bafe = {
    #var_783c4a7b18561ebe: [], #var_ba64f5a1601ce042: 0, #var_cd510aa21ac99288: [], #var_fc3a7cc0ec4c2d1: 0, #var_acdf804d5a6fed94: 1, #speeds: ["sprint"], #var_239b65f9b1709ecc: 4, #var_2637d564b270bd8e: 0.5, #var_8fc52f361f5ac082: 3, #var_cfad8c7db8e390ba: 15, #var_f250c4df13fe7fa1: [18, 35], #var_f960b3f8e7bd82ad: [55, 20, 25], #var_d3f5f0cc01094984: ["zombie_base", "zombie_base_armored_heavy", "zombie_base_armored_light"]
  };
  level.var_703ffbe28e244b74.var_ab62d4ac6c7ef73a = {
    #var_783c4a7b18561ebe: [], #var_ba64f5a1601ce042: 0, #var_cd510aa21ac99288: [], #var_fc3a7cc0ec4c2d1: 0, #var_acdf804d5a6fed94: 1, #speeds: ["sprint"], #var_239b65f9b1709ecc: 3, #var_2637d564b270bd8e: 0.3, #var_8fc52f361f5ac082: 2, #var_cfad8c7db8e390ba: 10, #var_f250c4df13fe7fa1: [25, 50], #var_f960b3f8e7bd82ad: [40, 35, 25], #var_d3f5f0cc01094984: ["zombie_base", "zombie_base_armored_heavy", "zombie_base_armored_light"]
  };
}

function private function_5c4b00f35ff82f3a() {
  self notify(#"hash_4e262cd9d7cefee3");
  self endon(#"hash_4e262cd9d7cefee3");
  level endon(#"game_ended", #"hash_768127cac878630f");
  level endon(#"game_ended", #"hash_6222cdcd958a1f6b");
  level.var_703ffbe28e244b74.entity endon(#"death");
  var_986826d6baa0e2c9 = self;
  var_745cbacbe67f8337 = gettime();

  if(isarray(var_986826d6baa0e2c9.var_f250c4df13fe7fa1)) {
    player_count = level.players.size;
    var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
    var_120adf3ec39843eb = int(math::lerp(var_986826d6baa0e2c9.var_f250c4df13fe7fa1[0], var_986826d6baa0e2c9.var_f250c4df13fe7fa1[1], var_578c44e2bcc038d5));
  } else {
    var_120adf3ec39843eb = level.var_703ffbe28e244b74.var_120adf3ec39843eb;
  }

  if(var_986826d6baa0e2c9.var_239b65f9b1709ecc) {
    wait var_986826d6baa0e2c9.var_239b65f9b1709ecc;
  }

  var_ffffa3b031ee47b9 = var_986826d6baa0e2c9.var_cfad8c7db8e390ba ? utility::function_4b74c15943231980(var_986826d6baa0e2c9.var_cfad8c7db8e390ba) : 0;

  while(true) {
    if(level.var_703ffbe28e244b74.pause_add_spawning) {
      waitframe();
      continue;
    }

    var_1e193eb0ea750f13 = var_986826d6baa0e2c9.var_ba64f5a1601ce042 ? 0 : zm_utility::function_cf67225ad7a03071();

    if(level.var_703ffbe28e244b74.var_3a7c5451c5ba016f.size >= level.var_703ffbe28e244b74.var_120adf3ec39843eb) {
      waitframe();
      continue;
    }

    var_bd285724ca688389 = var_120adf3ec39843eb;
    var_8fbaacb67de4cb0b = gettime() - var_745cbacbe67f8337;

    if(var_ffffa3b031ee47b9 && var_8fbaacb67de4cb0b < var_ffffa3b031ee47b9) {
      var_d56e05ab97ac91c1 = math::lerp_fraction(0, var_ffffa3b031ee47b9, var_8fbaacb67de4cb0b);
      var_bd285724ca688389 = clampint(int(math::lerp(0, var_120adf3ec39843eb, var_d56e05ab97ac91c1)), 0, var_120adf3ec39843eb);
    } else {
      var_bd285724ca688389 = var_120adf3ec39843eb;
    }

    var_93aa0d163f5afaea = var_bd285724ca688389 - var_1e193eb0ea750f13;

    for(i = 0; i < var_93aa0d163f5afaea; i++) {
      if(level.var_703ffbe28e244b74.pause_add_spawning) {
        break;
      }

      var_32c4e1b52e9ec477 = utility::random_weighted(var_986826d6baa0e2c9.var_d3f5f0cc01094984, var_986826d6baa0e2c9.var_f960b3f8e7bd82ad);
      function_9c060aeaa8fae1e0(var_986826d6baa0e2c9, var_32c4e1b52e9ec477);

      if(!var_986826d6baa0e2c9.var_2637d564b270bd8e || var_986826d6baa0e2c9.var_2637d564b270bd8e == 0) {
        waitframe();
        continue;
      }

      wait var_986826d6baa0e2c9.var_2637d564b270bd8e;
    }

    if(var_986826d6baa0e2c9.var_ba64f5a1601ce042 && level.var_703ffbe28e244b74.var_3a7c5451c5ba016f.size >= var_120adf3ec39843eb) {
      return;
    }

    wait var_986826d6baa0e2c9.var_8fc52f361f5ac082;
  }
}

function private function_9c060aeaa8fae1e0(var_f067bc712bd84043, subclass) {
  var_395649a1ecde9e39 = var_f067bc712bd84043.var_783c4a7b18561ebe[subclass] ?? level.var_703ffbe28e244b74.var_1c20af01180087e0[subclass];
  var_c0b50f6020ef7a86 = var_f067bc712bd84043.var_acdf804d5a6fed94 && randomint(100) < level.var_703ffbe28e244b74.var_d3cb692a83b72d98 || var_f067bc712bd84043.var_fc3a7cc0ec4c2d1;
  spawn_loc = undefined;

  if(!var_c0b50f6020ef7a86 && var_395649a1ecde9e39.size > 0) {
    spawn_loc = utility::array_random(var_395649a1ecde9e39);
  } else {
    spawn_loc = zone_spawner::function_6776c0f9111aaf8f(subclass, undefined, 0);
  }

  if(!spawn_loc) {
    return;
  }

  var_342976f572f635d7 = function_b3988325430ce242(subclass);

  if(!isDefined(var_f067bc712bd84043.var_cd510aa21ac99288[subclass])) {
    var_f067bc712bd84043.var_cd510aa21ac99288[subclass] = 0;
  }

  if(isvector(spawn_loc.origin)) {
    zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_342976f572f635d7, spawn_loc.origin, spawn_loc.angles, zm_utility::function_bd2c15d9f0354e97());
  }

  if(zombie) {
    var_f067bc712bd84043.var_cd510aa21ac99288[subclass]++;
    level.var_703ffbe28e244b74.var_3a7c5451c5ba016f[level.var_703ffbe28e244b74.var_3a7c5451c5ba016f.size] = zombie;
    zombie.var_f067bc712bd84043 = var_f067bc712bd84043;
    zombie.var_334b92d8a51f2d1c = gettime();
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawn_loc);
    round_difficulty = function_b80976b7930587b4();

    if(zm_utility::get_round_number() > round_difficulty) {
      round_difficulty = zm_utility::get_round_number();
    }

    zombie zombie_utils::function_b9f07a39b299f9d6(round_difficulty, 1, 1);
    zombie function_7f8988ce63c1623d(0);
    zombie utility::delaycallendon(3, "death", &function_7f8988ce63c1623d, 1);
    var_5c005c1cbe763ef0 = function_64e64f7de078405f(subclass, var_f067bc712bd84043.speeds);
    zombie zombie_utils::function_a8ce00e0448cb6f0(var_5c005c1cbe763ef0, "hornet_boss", 5);
  }

  return zombie;
}

function private function_64e64f7de078405f(subclass, var_c8f9e48ed359a02e) {
  var_19c281157ac50f3d = 85;

  if(subclass == "zombie_base" && level.var_703ffbe28e244b74.var_eb5d30136560fd73 && randomfloat(100) <= var_19c281157ac50f3d) {
    return "super_sprint";
  }

  if(!isarray(var_c8f9e48ed359a02e) || var_c8f9e48ed359a02e.size == 0) {
    return "run";
  }

  return utility::array_random(var_c8f9e48ed359a02e);
}

function private function_7b3a45c4fdbfc566() {
  self notify(#"hash_2732d3303a9f62b1");
  self endon(#"hash_2732d3303a9f62b1");
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death");
  var_781d5a2b2ddd795e = 0;

  while(true) {
    var_783c4a7b18561ebe = [];

    foreach(subclass in ["zombie_base", "zombie_base_armored_heavy", "zombie_base_armored_light"]) {
      var_783c4a7b18561ebe[subclass] = [];
      var_45d95d0792074cbd = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], subclass);

      foreach(spawn_loc in var_45d95d0792074cbd) {
        foreach(player in level.players) {
          if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 1, 0)) {
            continue;
          }

          if(distancesquared(spawn_loc.origin, player.origin) <= level.var_703ffbe28e244b74.var_d85a011a39aea0f1) {
            var_783c4a7b18561ebe[subclass][var_783c4a7b18561ebe[subclass].size] = spawn_loc;
          }
        }

        var_781d5a2b2ddd795e++;

        if(var_781d5a2b2ddd795e >= 10) {
          waitframe();
          var_781d5a2b2ddd795e = 0;
        }
      }
    }

    level.var_703ffbe28e244b74.var_1c20af01180087e0 = var_783c4a7b18561ebe;
    waitframe();
  }
}

function private function_f9d693fe94b1c1c() {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_26a8765c67e4c2c5 = utility::function_4b74c15943231980(level.var_703ffbe28e244b74.var_7143f13768f05e8e);

  while(true) {
    foreach(zombie in level.var_703ffbe28e244b74.var_3a7c5451c5ba016f) {
      if(isalive(zombie)) {
        if(gettime() - zombie.var_334b92d8a51f2d1c >= var_26a8765c67e4c2c5) {
          zombie zombie_utils::function_46ea1b3f9d0c30e9(0);
        }
      }
    }

    wait 5;
  }
}

function private function_187778d499d053eb() {
  if(!callback::exists("on_hornet_boss_talisman_charged", &function_aa51e33623984e71)) {
    level callback::add("on_hornet_boss_talisman_charged", &function_aa51e33623984e71);
  }
}

function private function_2c3568bb8ce4bf7() {
  if(!callback::exists(#"player_spawned", &on_player_spawned)) {
    level callback::add(#"player_spawned", &on_player_spawned);
  }

  if(!callback::exists(#"player_connect", &on_player_connect)) {
    level callback::add(#"player_connect", &on_player_connect);
  }

  if(!callback::exists("on_zombie_ai_spawned", &function_2ed0e66395a9201a)) {
    level callback::add("on_zombie_ai_spawned", &function_2ed0e66395a9201a);
  }

  if(!callback::exists("on_zombie_ai_killed", &function_6d534ed61e82d61e)) {
    level callback::add("on_zombie_ai_killed", &function_6d534ed61e82d61e);
  }

  if(!level.var_47dd1e352c4e1070) {
    level callback::add(#"player_connect", &function_fd1311d9927fce85);
    level callback::add(#"player_disconnect", &on_player_disconnected);
    level callback::add(#"player_laststand", &function_869d41ee7c28335);
    level callback::add(#"hash_8a9074faaf7b732f", &function_73b30e38adc8e7b1);
    level.var_47dd1e352c4e1070 = 1;
  }

  foreach(player in level.players) {
    player callback::add(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
    player callback::add(#"hash_d558db2dac47d5f7", &function_783833e71587ca6d);
    player callback::add(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
    player callback::add(#"hash_54b7233ef268e3a7", &function_71f90aea39ea8fde);
  }

  if(!callback::exists("on_hornet_boss_banner_picked_up", &function_5b30f1c3121ebd3d)) {
    level callback::add("on_hornet_boss_banner_picked_up", &function_5b30f1c3121ebd3d);
  }

  if(!callback::exists("on_hornet_boss_talisman_repaired", &function_ca1dd86df715131e)) {
    level callback::add("on_hornet_boss_talisman_repaired", &function_ca1dd86df715131e);
  }

  if(!callback::exists("on_hornet_boss_weakpoint_damaged", &function_204df2ffbabdf66c)) {
    level callback::add("on_hornet_boss_weakpoint_damaged", &function_204df2ffbabdf66c);
  }

  if(!callback::exists("on_hornet_boss_fan_out_vo", &function_f34180c393ded962)) {
    level callback::add("on_hornet_boss_fan_out_vo", &function_f34180c393ded962);
  }

  if(!callback::exists("on_hornet_boss_summon_scorched_zombies_vo", &function_f71b7a5d14f1937b)) {
    level callback::add("on_hornet_boss_summon_scorched_zombies_vo", &function_f71b7a5d14f1937b);
  }

  if(!callback::exists(#"player_laststand", &function_aefa58643dd2fbe3)) {
    level callback::add(#"player_laststand", &function_aefa58643dd2fbe3);
  }

  if(!callback::exists("on_hornet_boss_falling_rock_damage_vo", &function_1d17d9de32b04fdd)) {
    level callback::add("on_hornet_boss_falling_rock_damage_vo", &function_1d17d9de32b04fdd);
  }

  if(!callback::exists("on_hornet_boss_tornado_damage_vo", &function_8213cb4b60c86c7d)) {
    level callback::add("on_hornet_boss_tornado_damage_vo", &function_8213cb4b60c86c7d);
  }
}

function private function_ff1c14eb2cd91691() {
  if(callback::exists(#"player_spawned", &on_player_spawned)) {
    level callback::remove(#"player_spawned", &on_player_spawned);
  }

  if(callback::exists(#"player_connect", &on_player_connect)) {
    level callback::remove(#"player_connect", &on_player_connect);
  }

  if(callback::exists("on_zombie_ai_spawned", &function_2ed0e66395a9201a)) {
    level callback::remove("on_zombie_ai_spawned", &function_2ed0e66395a9201a);
  }

  if(callback::exists("on_zombie_ai_killed", &function_6d534ed61e82d61e)) {
    level callback::remove("on_zombie_ai_killed", &function_6d534ed61e82d61e);
  }

  if(level.var_47dd1e352c4e1070) {
    level callback::remove(#"player_connect", &function_fd1311d9927fce85);
    level callback::remove(#"player_disconnect", &on_player_disconnected);
    level callback::remove(#"player_laststand", &function_869d41ee7c28335);
    level callback::remove(#"hash_8a9074faaf7b732f", &function_73b30e38adc8e7b1);
    level.var_47dd1e352c4e1070 = undefined;
  }

  foreach(player in level.players) {
    if(callback::exists(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac)) {
      player callback::remove(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
      player callback::remove(#"hash_d558db2dac47d5f7", &function_783833e71587ca6d);
    }

    if(callback::exists(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb)) {
      player callback::remove(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
      player callback::remove(#"hash_54b7233ef268e3a7", &function_71f90aea39ea8fde);
    }
  }

  if(callback::exists("on_hornet_boss_banner_picked_up", &function_5b30f1c3121ebd3d)) {
    level callback::remove("on_hornet_boss_banner_picked_up", &function_5b30f1c3121ebd3d);
  }

  if(callback::exists("on_hornet_boss_talisman_repaired", &function_ca1dd86df715131e)) {
    level callback::remove("on_hornet_boss_talisman_repaired", &function_ca1dd86df715131e);
  }

  if(callback::exists("on_hornet_boss_talisman_charged", &function_aa51e33623984e71)) {
    level callback::remove("on_hornet_boss_talisman_charged", &function_aa51e33623984e71);
  }

  if(callback::exists("on_hornet_boss_weakpoint_damaged", &function_204df2ffbabdf66c)) {
    level callback::remove("on_hornet_boss_weakpoint_damaged", &function_204df2ffbabdf66c);
  }

  if(callback::exists("on_hornet_boss_fan_out_vo", &function_f34180c393ded962)) {
    level callback::remove("on_hornet_boss_fan_out_vo", &function_f34180c393ded962);
  }

  if(callback::exists("on_hornet_boss_summon_scorched_zombies_vo", &function_f71b7a5d14f1937b)) {
    level callback::remove("on_hornet_boss_summon_scorched_zombies_vo", &function_f71b7a5d14f1937b);
  }

  if(callback::exists(#"player_laststand", &function_aefa58643dd2fbe3)) {
    level callback::remove(#"player_laststand", &function_aefa58643dd2fbe3);
  }

  if(callback::exists("on_hornet_boss_falling_rock_damage_vo", &function_1d17d9de32b04fdd)) {
    level callback::remove("on_hornet_boss_falling_rock_damage_vo", &function_1d17d9de32b04fdd);
  }

  if(callback::exists("on_hornet_boss_tornado_damage_vo", &function_8213cb4b60c86c7d)) {
    level callback::remove("on_hornet_boss_tornado_damage_vo", &function_8213cb4b60c86c7d);
  }
}

function private function_6d534ed61e82d61e(params) {
  if(!isDefined(self.var_f067bc712bd84043)) {
    return;
  }

  if(self.var_f067bc712bd84043.var_cd510aa21ac99288) {
    if(!isDefined(self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass])) {
      self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass] = 0;
    }

    self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass] = maxint(self.var_f067bc712bd84043.var_cd510aa21ac99288[self.subclass] - 1, 0);
  }

  level.var_703ffbe28e244b74.var_3a7c5451c5ba016f = arrayremove(level.var_703ffbe28e244b74.var_3a7c5451c5ba016f, self);
}

function private function_fd1311d9927fce85(params) {
  if(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f) {
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f++;
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f = minint(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f, 4);
  }

  callback::add(#"hash_5b8b82c2527d7aa2", &function_15d45e40acfbebac);
  callback::add(#"hash_d558db2dac47d5f7", &function_783833e71587ca6d);
  callback::add(#"hash_21d7e4119185d412", &function_ae5b33fac9103bfb);
  callback::add(#"hash_54b7233ef268e3a7", &function_71f90aea39ea8fde);
}

function private on_player_disconnected(params) {
  if(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f) {
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f--;
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f = maxint(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f, level.var_703ffbe28e244b74.entity.var_7900bbbb6dec0637 ?? 2);
  }
}

function private function_869d41ee7c28335(params) {
  if(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f) {
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f--;
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f = maxint(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f, level.var_703ffbe28e244b74.entity.var_7900bbbb6dec0637 ?? 2);
  }
}

function private function_73b30e38adc8e7b1(params) {
  if(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f) {
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f++;
    level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f = minint(level.var_703ffbe28e244b74.entity.var_d07937101f7ccc9f, 4);
  }
}

function private function_15d45e40acfbebac(params) {
  if(params.streakname == "zm_dinj") {
    self.var_9dabcc4edb9438f = 1;
  }
}

function private function_783833e71587ca6d(params) {
  if(params.streakname == "zm_dinj" && self.var_9dabcc4edb9438f) {
    self.var_9dabcc4edb9438f = undefined;
  }
}

function private function_ae5b33fac9103bfb(params) {
  self.var_9dabcc4edb9438f = 1;
}

function private function_71f90aea39ea8fde(params) {
  self.var_9dabcc4edb9438f = undefined;
}

function function_e83b11eb8fabc062(params = []) {
  if(arraycontains(params, "weapons")) {
    level thread function_5f0a50b61f3da74c();
    params = arrayremove(params, "weapons");
  }

  if(arraycontains(params, "force_pedestals")) {
    setDvar(@ "hash_25e9bd8e4586dc95", 1);
    params = arrayremove(params, "force_pedestals");
  }

  foreach(param in params) {
    if(issubstr(param, "round")) {
      n_round = int(removesubstr(param, "round"));
    }
  }

  function_9ed41066e44473e(n_round);

  if(!n_round) {
    n_round = function_b80976b7930587b4();
  }

  zm_round_logic::function_68bdb49c82c0f892(n_round);
  level.var_5b30c08562022091 = n_round;

  if(arraycontains(params, "natural")) {
    zm_utility::open_sesame();

    foreach(step in level.var_afc41a2d6e357a98.steps) {
      zm_quest::function_e65609834444650c(step);
    }

    zm_quest::function_11b75e2232ce3d4(["release_pearl", 1]);
    level namespace_349d4fd47e0f84fd::function_af6027f41da042e3(1);
    wait 1;
    level utility::flag_set("start_boss_fight");
    level thread function_1e2e0a55b313622f();
    return;
  } else if(arraycontains(params, "skip_intro")) {
    level.var_940a4ec67a9e7d5d = 1;
  }

  level.var_8bd966e8e0c1bbaa = 1;
  level thread start_boss_fight();
}

function private function_5f0a50b61f3da74c() {
  foreach(player in level.players) {
    player thread function_e5292169f3b94171();
  }
}

function private function_e5292169f3b94171() {
  self notify(#"hash_14608f8c47acbb38");
  self endon(#"hash_14608f8c47acbb38");
  player = self;
  player zombie_augments::function_eae5368ab01aaa9f();
  player zombie_augments::function_6dec499dd490fc54();
  player zombie_augments::function_ae34f860566cce0b(3, 1);
  player equipment_mp::giveequipment("equip_blackhole_bomb", "secondary");

  if(getdvarint(@ "hash_348d280a97829389", 0) || getdvarint(@ "hash_858fa933221afe65", 0)) {
    weapon_rarity = 3;
    var_86f6be54bad92b97 = 2;
  } else {
    weapon_rarity = 4;
    var_86f6be54bad92b97 = 3;
  }

  ammo_mods = ["brainrot", "deadwire", "napalmburst", "cryofreeze", "shadowvortex", "lightray"];
  killstreaks = ["dawg"];
  var_30d4e33cc4e1705f = utility::array_random(["super_aether_shroud"]);
  thread perkpackage::perkpackage_givedebug(var_30d4e33cc4e1705f);

  if(laststand::function_7072b516e6cffb7c() == 0) {
    player laststand::function_a2e03a85015b1897();
  }

  player zombie_perks::function_89001bef9994a3cb();
  player zombie_perks::give_perk("specialty_juggernog");
  player zombie_perks::give_perk("specialty_quickrevive");
  player zombie_perks::give_perk("specialty_speedcola");
  player zombie_perks::give_perk("specialty_staminup");
  player zombie_perks::give_perk("specialty_elemental_pop");
  player zombie_perks::give_perk("specialty_phd_flopper");
  player zombie_perks::give_perk("specialty_death_perception");
  player zombie_perks::give_perk("specialty_deadshot");
  player zombie_perks::give_perk("specialty_m_mod");
  player zombie_perks::give_perk("specialty_d_mod");
  player zombie_perks::give_perk("specialty_w_mod");
  player zombie_perks::give_perk("specialty_y_mod");
  player zombie_perks::give_perk("specialty_z_mod");
  player zombie_perks::give_perk("specialty_vulture_aid");
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
  player armor::setarmorhealth(player.maxarmorhealth);
  player armor::function_164c824617d7e8d7(armor::function_db9ebf086f67fe92());
  player currency::add_currency_amount(#"essence", 50000);
  player killstreaks::awardkillstreak(utility::array_random(killstreaks), "other", undefined, undefined, undefined, 1);
  player thread zm::function_42d384ca3c76eee3();
  weapon = player function_cb38c050042391c5();
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player function_692765e1fece04ba(weapon, ammo_mods);

  if(isarray(weapon) && isweapon(weapon[1])) {
    weapon = weapon[1];
  } else {
    weapon = player function_cb38c050042391c5();
  }

  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));

  foreach(player in level.players) {
    player bgb::function_c068e36660508e7c("perkaholic");
    player bgb::function_c068e36660508e7c("near_death_experience");
    player bgb::function_c068e36660508e7c("idle_eyes");
  }

  player = self;
  player function_692765e1fece04ba(weapon, ammo_mods);
  wait 5;
  player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
  player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
}

function private function_e861b49a69c3f4f3() {
  iprintlnbold("Removing all players' gobblegums");

  foreach(player in level.players) {
    player bgb::take(1);
    player bgb::take(2);
    player bgb::take(3);
  }
}

function private function_cb38c050042391c5() {
  self endon(#"disconnect");
  currentweapon = self getcurrentweapon();

  while(isnullweapon(currentweapon)) {
    currentweapon = self getcurrentweapon();
    waitframe();
  }

  return currentweapon;
}

function private function_692765e1fece04ba(weapon, ammo_mods) {
  ammomodname = utility::array_random(ammo_mods);
  var_ace202d0c6b9306a = 0;

  while(!isDefined(level.ammo_mods[ammomodname])) {
    ammomodname = utility::array_random(ammo_mods);
    var_ace202d0c6b9306a++;

    if(var_ace202d0c6b9306a > 10) {
      ammomodname = undefined;
    }
  }

  ammo_mod::add_ammo_mod_to_weapon(weapon, ammomodname);
}

function function_e7e946f3039f4a38() {
  level utility::flag_wait("zm_quest_initialized");
  callback::add(#"player_connect", &function_dd45775ae0ef0a7b);
  callback::add(#"hash_22fdd0c3eb081084", &function_f2a5f8f940f14e5e);
}

function private function_dd45775ae0ef0a7b(params) {
  if(!level.var_c899e35460b47f8c) {
    playerachievements::getstate(self, 54420);
    playerachievements::getstate(self, 63431);
  }

  if(!level.var_7cc426dec43081df) {
    playerachievements::getstate(self, 64034);
    playerachievements::getstate(self, 64041);
  }

  if(!level.var_f1a1a99e8f880d1d) {
    playerachievements::getstate(self, 69556);
    playerachievements::getstate(self, 69558);
  }
}

function private function_f2a5f8f940f14e5e(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!level.var_c899e35460b47f8c) {
    if(params.achievementid == 54420) {
      if(playerachievements::function_ce48098d17912e1f(self, 54420, "progress", 0)) {
        level.var_c899e35460b47f8c = 1;
      }
    } else if(params.achievementid == 63431) {
      if(playerachievements::function_ce48098d17912e1f(self, 63431, "progress", 0)) {
        level.var_c899e35460b47f8c = 1;
      }
    }
  }

  if(!level.var_7cc426dec43081df) {
    if(params.achievementid == 64034) {
      if(playerachievements::function_ce48098d17912e1f(self, 64034, "progress", 0)) {
        level.var_7cc426dec43081df = 1;
      }
    } else if(params.achievementid == 64041) {
      if(playerachievements::function_ce48098d17912e1f(self, 64041, "progress", 0)) {
        level.var_7cc426dec43081df = 1;
      }
    }
  }

  if(!level.var_f1a1a99e8f880d1d) {
    if(params.achievementid == 69556) {
      if(playerachievements::function_ce48098d17912e1f(self, 69556, "progress", 0)) {
        level.var_f1a1a99e8f880d1d = 1;
      }

      return;
    }

    if(params.achievementid == 69558) {
      if(playerachievements::function_ce48098d17912e1f(self, 69558, "progress", 0)) {
        level.var_f1a1a99e8f880d1d = 1;
      }
    }
  }
}

function private function_7df9252ff1c5d440() {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.var_df60c7228cf5a2dd = [];
  var_a680013867e5badc = getdvarint(@ "hash_25e9bd8e4586dc95", 0);

  if(var_a680013867e5badc) {
    level.var_c899e35460b47f8c = 1;
    level.var_7cc426dec43081df = 1;
    level.var_f1a1a99e8f880d1d = 1;
  }

  if(level.var_c899e35460b47f8c) {
    var_7e2cd8efb19edebe = utility::drop_to_ground((33878, 41706, 16653)) - (0, 0, 100);
    var_40e461ee21e0fdd4 = utility::spawn_model("tag_origin", var_7e2cd8efb19edebe, (0, 135, 0));
    var_416257c6ce1047fa = spawnscriptable("zm_sat_hornet_boss_fight_firefly_pedestal", var_7e2cd8efb19edebe, (0, 135, 0));
    var_416257c6ce1047fa scriptablesetparententity(var_40e461ee21e0fdd4);
    var_76f7a0fb52f9a5b9 = {
      #var_ba25765f079cc7f9: "firefly", #var_f30795d3e0c08a46: 0, #spawnorigin: var_7e2cd8efb19edebe, #targetorigin: (33878, 41706, 16653), #scriptable: var_416257c6ce1047fa, #mover: var_40e461ee21e0fdd4
    };
    level.var_703ffbe28e244b74.var_df60c7228cf5a2dd[level.var_703ffbe28e244b74.var_df60c7228cf5a2dd.size] = var_76f7a0fb52f9a5b9;
  }

  if(level.var_7cc426dec43081df) {
    var_ef80f2c5712d0cd5 = utility::drop_to_ground((32992, 42844, 16657)) - (0, 0, 100);
    var_afc1f865ef40c117 = utility::spawn_model("tag_origin", var_ef80f2c5712d0cd5, (0, 135, 0));
    var_e71d5ebb9dd8b9b = spawnscriptable("zm_sat_hornet_boss_fight_ruby_pedestal", var_ef80f2c5712d0cd5, (0, 135, 0));
    var_e71d5ebb9dd8b9b scriptablesetparententity(var_afc1f865ef40c117);
    var_d68dd1c3e1797894 = {
      #var_ba25765f079cc7f9: "ruby", #var_f30795d3e0c08a46: 0, #spawnorigin: var_ef80f2c5712d0cd5, #targetorigin: (32992, 42844, 16657), #scriptable: var_e71d5ebb9dd8b9b, #mover: var_afc1f865ef40c117
    };
    level.var_703ffbe28e244b74.var_df60c7228cf5a2dd[level.var_703ffbe28e244b74.var_df60c7228cf5a2dd.size] = var_d68dd1c3e1797894;
  }

  if(level.var_f1a1a99e8f880d1d) {
    var_2ab96ae8f986c267 = utility::drop_to_ground((32816, 41780, 16637)) - (0, 0, 100);
    var_197c7e37c4ae3e35 = utility::spawn_model("tag_origin", var_2ab96ae8f986c267, (0, 135, 0));
    var_e0cf2ded89c9bf2d = spawnscriptable("zm_sat_hornet_boss_fight_locust_pedestal", var_2ab96ae8f986c267, (0, 135, 0));
    var_e0cf2ded89c9bf2d scriptablesetparententity(var_197c7e37c4ae3e35);
    var_ecfa5a655f0f57e = {
      #var_ba25765f079cc7f9: "locust", #var_f30795d3e0c08a46: 0, #spawnorigin: var_2ab96ae8f986c267, #targetorigin: (32816, 41780, 16637), #scriptable: var_e0cf2ded89c9bf2d, #mover: var_197c7e37c4ae3e35
    };
    level.var_703ffbe28e244b74.var_df60c7228cf5a2dd[level.var_703ffbe28e244b74.var_df60c7228cf5a2dd.size] = var_ecfa5a655f0f57e;
  }

  if(var_a680013867e5badc && getdvarint(@ "hash_180bf2ccc08fe150", 0)) {
    level utility::flag_wait("hornet_boss_fight_intro_complete");
    level notify(#"hash_c765e7a3c3acfaa9");
    level thread function_a31324f2d98e1126(var_d68dd1c3e1797894);
  }
}

function private function_a31324f2d98e1126(PEDESTAL) {
  level endon(#"game_ended");

  if(!PEDESTAL.var_f30795d3e0c08a46 && PEDESTAL.mover) {
    PEDESTAL.scriptable utility::function_32b24db3127bff40("vfx", "spawn");
    PEDESTAL.mover moveTo(PEDESTAL.targetorigin, 1);
  }

  wait 1;
  PEDESTAL.var_f30795d3e0c08a46 = 1;
  thread function_c331f67f8d47263(PEDESTAL);
}

function private function_4e101f45ae34c0f7() {
  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(!istrue(PEDESTAL.var_f30795d3e0c08a46)) {
      thread function_a31324f2d98e1126(PEDESTAL);
    }
  }
}

function private function_c331f67f8d47263(PEDESTAL) {
  level endon(#"game_ended");

  switch (PEDESTAL.var_ba25765f079cc7f9) {
    case #"hash_4a893e97eed6857e":
      var_3b2f682b78da37ea = "hornet_firefly_boss";
      break;
    case #"hash_8e7d808fb46da1ad":
      var_3b2f682b78da37ea = "hornet_ruby_boss";
      break;
    case #"hash_a53322a24b88d15f":
      var_3b2f682b78da37ea = "hornet_locust_boss";
      break;
    default:
      return;
  }

  spawnpos = PEDESTAL.targetorigin + (0, 0, 200);
  var_dc4d224f4b7684d2 = PEDESTAL.targetorigin + (0, 0, 60);
  earthquake(0.5, 1, PEDESTAL.targetorigin, 2000);
  wait 2;
  powerup = powerups::powerup_drop(var_3b2f682b78da37ea, spawnpos, -1);
  powerup.angles = (0, 135, 0);
  powerup moveTo(var_dc4d224f4b7684d2, 1.8, 0, 1.8);
  PEDESTAL.powerup = powerup;
  level thread function_8f2f326f9495df17(PEDESTAL);
}

function private function_8f2f326f9495df17(PEDESTAL) {
  level endon(#"game_ended");

  if(!PEDESTAL.powerup) {
    return;
  }

  PEDESTAL.powerup waittill(#"death");
  function_ccd899d3b7069002(PEDESTAL);
}

function private function_ccd899d3b7069002(PEDESTAL) {
  level endon(#"game_ended");
  PEDESTAL.mover moveTo(PEDESTAL.spawnorigin, 1);
  PEDESTAL.mover waittill(#"movedone");
  PEDESTAL.scriptable utility::function_32b24db3127bff40("vfx", "despawn");
  PEDESTAL.var_f30795d3e0c08a46 = 0;
  PEDESTAL.powerup = undefined;

  switch (PEDESTAL.var_ba25765f079cc7f9) {
    case #"hash_4a893e97eed6857e":
    case #"hash_8e7d808fb46da1ad":
      level.var_703ffbe28e244b74.var_df60c7228cf5a2dd = arrayremove(level.var_703ffbe28e244b74.var_df60c7228cf5a2dd, PEDESTAL);

      if(PEDESTAL.mover && PEDESTAL.scriptable) {
        PEDESTAL.mover delete();
        PEDESTAL.scriptable freescriptable();
        PEDESTAL = undefined;
      }

      break;
    case #"hash_a53322a24b88d15f":
      thread function_d14b8454c84a421a(PEDESTAL);
      break;
  }
}

function private function_d14b8454c84a421a(PEDESTAL) {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death");
  wait 450;
  PEDESTAL.mover moveTo(PEDESTAL.targetorigin, 1);
  PEDESTAL.mover waittill(#"movedone");
  PEDESTAL.var_f30795d3e0c08a46 = 1;
  PEDESTAL.scriptable utility::function_32b24db3127bff40("vfx", "spawn");
  thread function_c331f67f8d47263(PEDESTAL);
}

function private function_11d1867a975c9a73() {
  if(!level.var_703ffbe28e244b74.var_df60c7228cf5a2dd || level.var_703ffbe28e244b74.var_df60c7228cf5a2dd.size == 0) {
    return;
  }

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(PEDESTAL.powerup) {
      PEDESTAL.powerup delete();
      PEDESTAL.powerup = undefined;
    }

    if(PEDESTAL.var_f30795d3e0c08a46 && PEDESTAL.mover) {
      PEDESTAL.mover moveTo(PEDESTAL.spawnorigin, 1);
    }
  }

  wait 1;

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    PEDESTAL.scriptable utility::function_32b24db3127bff40("vfx", "despawn");
    PEDESTAL.var_f30795d3e0c08a46 = 0;

    if(PEDESTAL.mover && PEDESTAL.scriptable) {
      PEDESTAL.mover delete();
      PEDESTAL.scriptable freescriptable();
      PEDESTAL.scriptable = undefined;
      PEDESTAL = undefined;
    }
  }

  level.var_703ffbe28e244b74.var_df60c7228cf5a2dd = undefined;
  namespace_7f8334b5f4a2e36::function_331d2418b6cdd643();
}

function private function_6ee60d5cadd9a4e6() {
  return false;
}

function private function_e414f20fd70c259a(str_powerup, ent_powerup) {
  level endon(#"game_ended");
  level thread function_edc3e626a957baf7(ent_powerup);
  function_a1bb921a5a7ca552();
}

function private function_edc3e626a957baf7(ent_powerup) {
  var_991810aa0c65d38b = 0;

  foreach(player in level.players) {
    player thread namespace_567218689409ed7a::function_52318afc13635e7c("hornet_firefly_boss", 0);

    if(player laststand::function_7072b516e6cffb7c() == 0) {
      var_991810aa0c65d38b = 1;
    }
  }

  spawncount = 4;
  spawnoptions = common_item::function_65c7b093a7001815(ent_powerup.origin);

  if(var_991810aa0c65d38b) {
    spawncount--;
    common_item::function_61c2c0251e742ffd(%"hash_428e5b0816d1da5f", 1, spawnoptions);
  }

  spawnlist = "zm_sat_hornet_boss_firefly_blessing_item_list";

  if(level.gametype == "zm_rb_r_mod") {
    switch (level.var_7b4a8d359bf67f40) {
      case 2:
        spawnlist = "zm_sat_hornet_boss_firefly_blessing_cursed_tier2_item_list";
        break;
      case 3:
        spawnlist = "zm_sat_hornet_boss_firefly_blessing_cursed_tier3_item_list";
        break;
    }
  }

  common_item::function_38cde6a6acb68ea6(spawnlist, spawncount, spawnoptions);
}

function private function_bac94abddc2388ed(str_powerup, ent_powerup) {
  level endon(#"game_ended");

  foreach(player in level.players) {
    player thread namespace_567218689409ed7a::function_52318afc13635e7c("hornet_ruby_boss", 45);
    player thread full_ammo::function_cf46f312587658ee();
    var_f759220853744346 = gettime() + utility::function_4b74c15943231980(45);
    player thread function_77a0827507149aae(var_f759220853744346);
  }

  function_9267566f36e93731();
}

function function_77a0827507149aae(var_f759220853744346) {
  self endon(#"death_or_disconnect");

  if(utility::ent_flag("wiley_fox_active")) {
    duration = utility::function_6f5d2e1f1ff70482(var_f759220853744346 - gettime());

    if(duration < 0) {
      return;
    }

    utility::ent_flag_waitopen_or_timeout("wiley_fox_active", duration);
  }

  duration = utility::function_6f5d2e1f1ff70482(var_f759220853744346 - gettime());

  if(isalive(self) && duration > 0) {
    if(!isDefined(self.var_8276a20b2d5e847e)) {
      self.var_8276a20b2d5e847e = spawnStruct();
    }

    self.var_8276a20b2d5e847e.active = 1;
    self.var_8276a20b2d5e847e.var_8ba032eda7c0ca98 = level.zombie_augments[#"wiley_fox_fireball"].var_64f4cfdade7b61ff ?? 1;
    self.var_8276a20b2d5e847e.var_a45f31c890e87fd3 = level.zombie_augments[#"wiley_fox_fireball"].var_2156771241445406 ?? 0.5;
    self.var_8276a20b2d5e847e.var_c2ab0dabfa281aab = level.zombie_augments[#"wiley_fox_fireball"].var_de1de3409eb1b39e ?? 0.5;
    self.var_8276a20b2d5e847e.var_3b420d727c88bd3d = level.zombie_augments[#"wiley_fox_fireball"].var_ed968622dc45b2ad ?? 2000;
    self.var_8276a20b2d5e847e.var_b7935f50fe74633e = level.zombie_augments[#"wiley_fox_fireball"].var_87d11b3b87126b4e ?? 5;
    self.var_8276a20b2d5e847e.var_56b6c4678abac269 = level.zombie_augments[#"wiley_fox_fireball"].var_435fe595d1117a3f ?? 0.5;
    self.var_8276a20b2d5e847e.var_c2025becb5e2262a = level.zombie_augments[#"wiley_fox_fireball"].var_61b66704783b8482 ?? 0.5;
    self.var_8276a20b2d5e847e.var_d8ab7b3f6eb71829 = level.zombie_augments[#"wiley_fox_fireball"].var_34753bf4907a539 ?? 0.5;
    thread namespace_b32960bc5245468d::function_70253ab895f9a659();
    utility::delaycall(duration, &function_2af00d37d55c0f2f);
  }
}

function private function_2af00d37d55c0f2f() {
  if(self.var_8276a20b2d5e847e) {
    self.var_8276a20b2d5e847e.active = undefined;
  }
}

function private function_baf213ed02ae7e83(str_powerup, ent_powerup) {
  level endon(#"game_ended");

  foreach(TALISMAN in level.var_dd5901c8d0def54b.var_fc6581781f302d0e) {
    switch (TALISMAN.state) {
      case #"hash_61f1a95d6bf95699":
        continue;
      case #"hash_bee8aefcdf5a9a8f":
        TALISMAN.scriptable notify(#"hash_bb2f3cec581da587");
        TALISMAN.var_833fa5c081e5e9e5 = 1;
        break;
      case #"hash_174d75faff6dcf22":
      case #"hash_2c6dd295e7428eef":
      case #"hash_f2b431c975ba652c":
      case #"hash_feb6a1f938941775":
        namespace_4443aa7f6059f249::function_4a11d946b66c1758(TALISMAN);
        break;
    }

    namespace_4443aa7f6059f249::function_49e891a53cce9a02(TALISMAN, "active", level.var_703ffbe28e244b74.entity);
  }

  foreach(player in level.players) {
    player thread namespace_567218689409ed7a::function_52318afc13635e7c("hornet_locust_boss", 0);
  }

  function_6cbc2ac04f3ad56b();
}

function function_925c4af01cebb500() {
  self.var_51a3642a860acf96 = gettime();
  self.var_6b5d4239a4e96045 = gettime();
  self.var_8ad388b7caa4eff9 = gettime();
  self.var_fc5df94b84690417 = gettime();
  self.var_8fad37f51430ed9d = gettime();
}

function private function_5597c1d89e08301e(var_e78bdb075ae542da) {
  var_fd21a16c6daf573f = [];

  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_858fa933221afe65", 0)) {
    var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_guided";
  } else if(level.var_8a98c33a6b47db4a) {
    switch (level.var_7b4a8d359bf67f40) {
      case 0:
        if((var_e78bdb075ae542da ?? zm_utility::get_round_number()) >= 100) {
          var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_rb_r_mod_tier0_round100";
        } else {
          var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_rb_r_mod_tier0";
        }

        break;
      case 1:
      case 2:
      case 3:
        if((var_e78bdb075ae542da ?? zm_utility::get_round_number()) >= 100) {
          var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_rb_r_mod_tier1_round100";
        } else {
          var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "zm_rb_r_mod_tier1";
        }

        break;
    }
  } else if((var_e78bdb075ae542da ?? zm_utility::get_round_number()) >= 100) {
    var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "round100";
  }

  var_fd21a16c6daf573f[var_fd21a16c6daf573f.size] = "default";
  var_86976c7090853462 = getscriptbundlenames("hornetbossfightsetting");

  for(var_e6e766418633897a = 0; var_e6e766418633897a < var_fd21a16c6daf573f.size; var_e6e766418633897a++) {
    var_1f839ab22d85993e = var_fd21a16c6daf573f[var_e6e766418633897a];

    if(isDefined(var_1f839ab22d85993e)) {
      foreach(bundle_name in var_86976c7090853462) {
        selectorid = getscriptbundlefieldvalue(bundle_name, "selectorID");

        if(var_1f839ab22d85993e == selectorid) {
          return getscriptbundle(bundle_name);
        }
      }
    }
  }
}

function private function_9ed41066e44473e(var_e78bdb075ae542da) {
  var_713e58edbcfc94fd = function_5597c1d89e08301e(var_e78bdb075ae542da);

  if(!isDefined(var_713e58edbcfc94fd)) {
    return;
  }

  level.var_703ffbe28e244b74.var_6a3ab214a35da1d5 = var_713e58edbcfc94fd.var_6a3ab214a35da1d5;
  level.var_703ffbe28e244b74.var_6b7fb2da3cdf5121 = var_713e58edbcfc94fd.var_6b7fb2da3cdf5121;
  level.var_703ffbe28e244b74.var_6b83b8da3ce3542a = var_713e58edbcfc94fd.var_6b83b8da3ce3542a;
  level.var_703ffbe28e244b74.var_6b889eda3ce943d3 = var_713e58edbcfc94fd.var_6b889eda3ce943d3;
  level.var_703ffbe28e244b74.var_6b8ca4da3ced46dc = var_713e58edbcfc94fd.var_6b8ca4da3ced46dc;
  level.var_703ffbe28e244b74.var_f1e8ce0d92289759 = var_713e58edbcfc94fd.var_f1e8ce0d92289759;

  if(level.var_703ffbe28e244b74.var_f1e8ce0d92289759 == "itemspawnlist:" || level.var_703ffbe28e244b74.var_f1e8ce0d92289759 == "") {
    level.var_703ffbe28e244b74.var_f1e8ce0d92289759 = undefined;
  }

  level.var_703ffbe28e244b74.var_754b9305e6d92db9 = var_713e58edbcfc94fd.var_754b9305e6d92db9;
  level.var_703ffbe28e244b74.var_2a9625e4994e3b70 = var_713e58edbcfc94fd.var_2a9625e4994e3b70;
  level.var_703ffbe28e244b74.var_eb5d30136560fd73 = var_713e58edbcfc94fd.var_eb5d30136560fd73;
  level.var_703ffbe28e244b74.var_b637cf356e0e8ff5 = var_713e58edbcfc94fd.var_b637cf356e0e8ff5;
  level.var_703ffbe28e244b74.var_48401477c1fa0414 = var_713e58edbcfc94fd.var_48401477c1fa0414;
  level.var_703ffbe28e244b74.var_1d344e7d3e199ee1 = var_713e58edbcfc94fd.var_1d344e7d3e199ee1;
  level.var_703ffbe28e244b74.var_3bc8868c04316fb3 = var_713e58edbcfc94fd.var_3bc8868c04316fb3;
  level.var_703ffbe28e244b74.var_2a0d1547118ddc25 = var_713e58edbcfc94fd.var_2a0d1547118ddc25;
  level.var_703ffbe28e244b74.var_eb822575c28a2007 = var_713e58edbcfc94fd.var_eb822575c28a2007;
  level.var_703ffbe28e244b74.var_4b68c903144fea03 = var_713e58edbcfc94fd.var_4b68c903144fea03;
  level.var_703ffbe28e244b74.var_8a51c7aa42fd7382 = var_713e58edbcfc94fd.var_8a51c7aa42fd7382;
  level.var_703ffbe28e244b74.var_11acdfdbbfadf4b9 = var_713e58edbcfc94fd.var_11acdfdbbfadf4b9;
  level.var_703ffbe28e244b74.var_c4dd99c9fb22b0b4 = var_713e58edbcfc94fd.var_c4dd99c9fb22b0b4;
  level.var_703ffbe28e244b74.var_5622075a17b9e84 = var_713e58edbcfc94fd.var_5622075a17b9e84;
  level.var_703ffbe28e244b74.var_10cee2dd281613f0 = var_713e58edbcfc94fd.var_10cee2dd281613f0;
  level.var_703ffbe28e244b74.var_689aac61e0378208 = var_713e58edbcfc94fd.var_689aac61e0378208;
  level.var_703ffbe28e244b74.var_a3c1ec18fc553adc = var_713e58edbcfc94fd.var_a3c1ec18fc553adc;
  level.var_703ffbe28e244b74.var_6b1405438bf971d = var_713e58edbcfc94fd.var_6b1405438bf971d;
  level.var_703ffbe28e244b74.var_811a1d3d27b1c649 = var_713e58edbcfc94fd.var_811a1d3d27b1c649;
}

function private function_1b9aca015902dbdf() {
  var_52a111264f33ff56 = [];

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580() && zm_utility::function_de1e44f3eebff7d(player) && !player::isinlaststand(player)) {
      var_52a111264f33ff56[var_52a111264f33ff56.size] = player;
    }
  }

  if(var_52a111264f33ff56.size > 0) {
    var_4efaf33c51758bd7 = utility::array_random(var_52a111264f33ff56);
    return var_4efaf33c51758bd7;
  }
}

function private function_5b30f1c3121ebd3d(params) {
  level endon(#"game_ended");
  var_818a3d5fe05d1387 = params.player;

  if(var_818a3d5fe05d1387 zm_vo::function_c8eac744bb525580() && !var_818a3d5fe05d1387.var_140e32d400278fc8) {
    var_818a3d5fe05d1387.var_140e32d400278fc8 = 1;
    var_818a3d5fe05d1387 thread zm_vo::function_8c1a12974bd11f01(#"hash_7f7cef7e13a01d0b");
  }
}

function private function_ca1dd86df715131e(params) {
  level endon(#"game_ended");
  player = params.player;

  if(player zm_vo::function_c8eac744bb525580() && !player.var_2e728534ef6515) {
    player.var_2e728534ef6515 = 1;
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_2b0d169a48917c66");
  }
}

function private function_aa51e33623984e71(params) {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_821c34bf76309984 = params.TALISMAN.scriptable.origin;
  var_f43eb6e734c44585 = arraycopy(level.players);
  var_f43eb6e734c44585 = function_1465e47b0eb098c0(var_f43eb6e734c44585);

  if(var_f43eb6e734c44585.size < 1) {
    return;
  }

  var_b2d3fdd84b0be01c = sortbydistance(var_f43eb6e734c44585, var_821c34bf76309984);

  foreach(var_1e808b59bbcd9f74 in var_b2d3fdd84b0be01c) {
    if(var_1e808b59bbcd9f74.var_93c75f0c78400168 != 1) {
      var_1e808b59bbcd9f74.var_93c75f0c78400168 = 1;
      level thread function_e02c2d4bd07aeec9(var_1e808b59bbcd9f74);
      return;
    }
  }
}

function private function_1465e47b0eb098c0(var_7db480c215b37745) {
  var_f43eb6e734c44585 = var_7db480c215b37745;

  foreach(player in var_7db480c215b37745) {
    if(!zm_utility::function_de1e44f3eebff7d(player) || player::isinlaststand(player) || player.var_93c75f0c78400168) {
      var_f43eb6e734c44585 = arrayremove(var_f43eb6e734c44585, player);
    }
  }

  return var_f43eb6e734c44585;
}

function private function_e02c2d4bd07aeec9(player) {
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_ab5b5e70e99e5b55 = 0.5;
  level endon(#"game_ended");
  wait var_ab5b5e70e99e5b55;

  if(!zm_utility::function_de1e44f3eebff7d(player) || player::isinlaststand(player)) {
    return;
  }

  player thread zm_vo::function_8c1a12974bd11f01(#"hash_a8c67069e10078a9", #"bc_flavor_player_positive");
}

function private function_a1bb921a5a7ca552() {
  level endon(#"game_ended");

  if(level utility::flag("vo_pedestal_firefly_played")) {
    return;
  }

  level utility::flag_set("vo_pedestal_firefly_played");
  level thread dialogue::say("dx_zm_hobf_hbf1_ssfh_hbf1usevtnped");
}

function private function_9267566f36e93731() {
  level endon(#"game_ended");

  if(level utility::flag("vo_pedestal_ruby_played")) {
    return;
  }

  level utility::flag_set("vo_pedestal_ruby_played");
  level thread dialogue::say("dx_zm_hobf_hbf1_ssrh_hbf1usecalped");
}

function private function_6cbc2ac04f3ad56b() {
  level endon(#"game_ended");

  if(level utility::flag("vo_pedestal_locust_played")) {
    return;
  }

  level utility::flag_set("vo_pedestal_locust_played");
  level thread dialogue::say("dx_zm_hobf_hbf1_sslh_hbf1usedvkped");
}

function private function_c0770da56d534c29(params) {
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_920959344a3f774b = 0.5;
  level endon(#"game_ended");

  if(level utility::flag("vo_boss_arrival_played")) {
    return;
  }

  level utility::flag_set("vo_boss_arrival_played");
  wait var_920959344a3f774b;
  level.var_703ffbe28e244b74.entity dialogue::say("dx_zm_hobf_hbf1_ssho_hbf1nyaarr");
  player = function_1b9aca015902dbdf();

  if(isPlayer(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_d39001c4b59875f0");
  }
}

function private function_204df2ffbabdf66c(params) {
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  level endon(#"game_ended");
  player = function_1b9aca015902dbdf();

  if(!isPlayer(player) || player.var_dac2388cfeaff7a3) {
    return;
  }

  player.var_dac2388cfeaff7a3 = 1;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_83cfba74c07f3c2f");
}

function private function_f34180c393ded962(params) {
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_9991104ac90e37df = 500;
  level endon(#"game_ended");
  var_52a111264f33ff56 = [];

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580() && zm_utility::function_de1e44f3eebff7d(player) && !player::isinlaststand(player) && !player.var_de3952b3f92f4236) {
      var_52a111264f33ff56[var_52a111264f33ff56.size] = player;
    }
  }

  if(var_52a111264f33ff56.size > 0) {
    player = utility::array_random(var_52a111264f33ff56);
  }

  if(!isPlayer(player) || player.var_de3952b3f92f4236) {
    return;
  }

  current_time = gettime();

  if(isDefined(level.var_14f159f75be615c2) && current_time - level.var_14f159f75be615c2 < var_9991104ac90e37df) {
    return;
  }

  level.var_14f159f75be615c2 = current_time;
  player.var_de3952b3f92f4236 = 1;
  player.var_de3952b3f92f4236 = player zm_vo::function_8c1a12974bd11f01(#"hash_c46164c975bcef6b");
}

function private function_60902db3e5b28ef3(phase) {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");

  if(phase == 2) {
    level thread dialogue::say("dx_zm_hobf_hbf1_ssho_hbf1ssmet1");
    return;
  }

  if(phase == 3) {
    player = function_1b9aca015902dbdf();

    if(isPlayer(player) && !player.var_4f358159f4fb0139) {
      player.var_4f358159f4fb0139 = 1;
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_eeb77b35a5c746e3");
    }
  }
}

function private function_f71b7a5d14f1937b(params) {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");

  if(level utility::flag("vo_summon_scorched_zombies_played")) {
    return;
  }

  level utility::flag_set("vo_summon_scorched_zombies_played");
  player = function_1b9aca015902dbdf();

  if(!isPlayer(player)) {
    return;
  }

  player thread zm_vo::function_8c1a12974bd11f01(#"hash_a4194d29e8e35ae5");
}

function private function_aefa58643dd2fbe3(params) {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");

  if(level utility::flag("vo_player_death_played")) {
    return;
  }

  level utility::flag_set("vo_player_death_played");
  level.var_703ffbe28e244b74.entity thread dialogue::say("dx_zm_hobf_hbf2_ssho_hbf2plydth");
}

function private function_1d17d9de32b04fdd(params) {
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  player = params.player;

  if(!isPlayer(player) || player.var_d2bcde0c4b22efc0 || !player zm_vo::function_c8eac744bb525580() || player::isinlaststand(player)) {
    return;
  }

  player.var_d2bcde0c4b22efc0 = 1;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_c1dd6301007de7f8");
}

function private function_8213cb4b60c86c7d(params) {
  var_5b7f98b8cfce3af = 30000;
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  var_52a111264f33ff56 = [];

  foreach(player in level.players) {
    if(player zm_vo::function_c8eac744bb525580() && zm_utility::function_de1e44f3eebff7d(player) && !player::isinlaststand(player) && !player.var_5f71f42450b45e7a) {
      var_52a111264f33ff56[var_52a111264f33ff56.size] = player;
    }
  }

  if(var_52a111264f33ff56.size > 0) {
    player = utility::array_random(var_52a111264f33ff56);
  }

  if(!isPlayer(player) || player.var_5f71f42450b45e7a) {
    return;
  }

  current_time = gettime();

  if(level.var_9528db0c714c78ae && current_time - level.var_9528db0c714c78ae < var_5b7f98b8cfce3af) {
    return;
  }

  level.var_9528db0c714c78ae = current_time;
  player.var_5f71f42450b45e7a = 1;
  player.var_5f71f42450b45e7a = player zm_vo::function_8c1a12974bd11f01(#"hash_e3fee86450b79f22");
}

function private function_a09bf37439e1d3f() {
  var_fe4d3ac477fa435a = 0.5;
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  wait var_fe4d3ac477fa435a;
  level.var_703ffbe28e244b74.entity dialogue::say("dx_zm_hobf_hbf2_ssho_hbf2nyrtn1");
  player = function_1b9aca015902dbdf();

  if(isPlayer(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_9159d74b6a7e835a");
  }
}

function private function_a09be37439e1b0c() {
  var_fe4d3ac477fa435a = 0.5;
  level endon(#"game_ended");
  level.var_703ffbe28e244b74.entity endon(#"death", #"diana_death_igc_transition");
  wait var_fe4d3ac477fa435a;
  level.var_703ffbe28e244b74.entity dialogue::say("dx_zm_hobf_hbf2_ssho_hbf2nyrtn2");
  player = function_1b9aca015902dbdf();

  if(isPlayer(player)) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_9159d84b6a7e850d");
  }
}

function private function_4f521f13ffb9a9d6() {
  level endon(#"game_ended");
  player = function_1b9aca015902dbdf();

  if(!isDefined(player) && level.players.size > 0) {
    player = utility::array_random(level.players);
  }

  if(isDefined(player)) {
    player zm_vo::function_8c1a12974bd11f01(#"boss_defeated", #"bc_flavor_player_positive");
  }

  utility::flag_set("diana_defeated_vo_played");
}

function private function_10c5dca7fd606dfa(params) {
  if(isalive(level.var_703ffbe28e244b74.entity)) {
    if(!utility::flag("hornet_boss_fight_intro_complete")) {
      level utility::flag_set("hornet_boss_fight_intro_complete");
      wait 2;
    }

    level.var_703ffbe28e244b74.entity.var_382b3e1f72536e3c = undefined;
    level.var_703ffbe28e244b74.entity.health = 1;
    function_9cc2b48802345520();
    level.var_703ffbe28e244b74.entity utility::delaycall(1, &dodamage, 999, level.var_703ffbe28e244b74.entity.origin, level.players[0]);
    return;
  }

  level thread function_1b0b03050cb7f8f7();
}

function function_c86dafebefe9130e() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c>", "<dev string:x4e>", &function_8ef95d5d6219b790);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x64>", "<dev string:x75>", &function_e83b11eb8fabc062);
  devgui::function_cd4e263c1f3018ae("<dev string:x86>", "<dev string:xa1>", &function_e83b11eb8fabc062);
  devgui::function_cd4e263c1f3018ae("<dev string:xba>", "<dev string:xd8>", &function_e83b11eb8fabc062);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf4>", "<dev string:x119>", &function_55316b255d7c446b, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x135>", "<dev string:x155>", &function_ffeed757c6391a5, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x172>", "<dev string:x183>", &function_849aae25b3745793);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x193>", "<dev string:x1a6>", &function_5c262a3d612b4d66);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1b8>", "<dev string:x1c8>", &function_358d6056fe05320a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d8>", "<dev string:x1f6>", &function_5f8649add82ddc53);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x212>", "<dev string:x222>", &function_358d6156fe05343d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x232>", "<dev string:x250>", &function_3b0cbe4dfcb78222);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26c>", "<dev string:x27d>", &dev_skip_hibernation);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x28e>", "<dev string:x29d>", &function_10c5dca7fd606dfa);
  devgui::function_77df7fe7dd273e10();
}

function private function_849aae25b3745793() {
  level endon(#"death");
  function_ab1080bcd2b3a1c4();

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(!PEDESTAL.var_f30795d3e0c08a46 && PEDESTAL.mover) {
      PEDESTAL.scriptable utility::function_32b24db3127bff40("<dev string:x2b2>", "<dev string:x2b6>");
      PEDESTAL.mover moveTo(PEDESTAL.targetorigin, 1);
      PEDESTAL.var_f30795d3e0c08a46 = 1;
    }
  }

  wait 1;

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(!PEDESTAL.powerup) {
      thread function_c331f67f8d47263(PEDESTAL);
    }
  }
}

function private function_ab1080bcd2b3a1c4() {
  var_c30a85159c9cfe55 = [];

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    var_c30a85159c9cfe55[var_c30a85159c9cfe55.size] = PEDESTAL.var_ba25765f079cc7f9;
  }

  if(!arraycontains(var_c30a85159c9cfe55, "<dev string:x2bc>")) {
    var_2ec98d17c4f42e54 = (33878, 41706, 16653) - (0, 0, 100);
    var_40e461ee21e0fdd4 = utility::spawn_model("<dev string:x2c4>", var_2ec98d17c4f42e54, (0, 135, 0));
    var_73de5d895911f5b8 = spawnscriptable("<dev string:x2cf>", var_2ec98d17c4f42e54, (0, 135, 0));
    var_73de5d895911f5b8 scriptablesetparententity(var_40e461ee21e0fdd4);
    var_76f7a0fb52f9a5b9 = {
      #var_ba25765f079cc7f9: "<dev string:x2bc>", #var_f30795d3e0c08a46: 0, #spawnorigin: var_2ec98d17c4f42e54, #targetorigin: (33878, 41706, 16653), #scriptable: var_73de5d895911f5b8, #mover: var_40e461ee21e0fdd4
    };
    level.var_703ffbe28e244b74.var_df60c7228cf5a2dd[level.var_703ffbe28e244b74.var_df60c7228cf5a2dd.size] = var_76f7a0fb52f9a5b9;
  }

  if(!arraycontains(var_c30a85159c9cfe55, "<dev string:x2f9>")) {
    var_9b01ba245770b1fb = (32992, 42844, 16657) - (0, 0, 100);
    var_afc1f865ef40c117 = utility::spawn_model("<dev string:x2c4>", var_9b01ba245770b1fb, (0, 135, 0));
    var_6686ba288e10e79 = spawnscriptable("<dev string:x2fe>", var_9b01ba245770b1fb, (0, 135, 0));
    var_6686ba288e10e79 scriptablesetparententity(var_afc1f865ef40c117);
    var_d68dd1c3e1797894 = {
      #var_ba25765f079cc7f9: "<dev string:x2f9>", #var_f30795d3e0c08a46: 0, #spawnorigin: var_9b01ba245770b1fb, #targetorigin: (32992, 42844, 16657), #scriptable: var_6686ba288e10e79, #mover: var_afc1f865ef40c117
    };
    level.var_703ffbe28e244b74.var_df60c7228cf5a2dd[level.var_703ffbe28e244b74.var_df60c7228cf5a2dd.size] = var_d68dd1c3e1797894;
  }
}

function private function_5c262a3d612b4d66() {
  level endon(#"death");

  foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
    if(PEDESTAL.var_f30795d3e0c08a46 && PEDESTAL.mover) {
      PEDESTAL.scriptable utility::function_32b24db3127bff40("<dev string:x2b2>", "<dev string:x325>");
      PEDESTAL.mover moveTo(PEDESTAL.spawnorigin, 1);
      PEDESTAL.var_f30795d3e0c08a46 = 0;
    }
  }
}

function private function_ffeed757c6391a5() {
  level endon(#"death");

  while(true) {
    foreach(PEDESTAL in level.var_703ffbe28e244b74.var_df60c7228cf5a2dd) {
      sphere(PEDESTAL.mover.origin, 50, (1, 0, 0), 0, 1);
    }

    waitframe();
  }
}

function private function_358d6056fe05320a() {
  if(!level.var_8bd966e8e0c1bbaa) {
    function_e83b11eb8fabc062();
    level waittill(#"hash_c73c4893c7c997b1");
  }

  if(!isalive(level.var_703ffbe28e244b74.entity) || level utility::flag("<dev string:x329>")) {
    return;
  }

  level.var_940a4ec67a9e7d5d = 1;
  function_3c456501ed652cc1();
  setDvar(@ "hash_ec4f031582b94425", 1);
  setDvar(@ "hash_85a66692f812170f", 0);
  var_bddcd5de72042f4b = level.var_703ffbe28e244b74.entity.var_f8115155adde44d[level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e] * level.var_703ffbe28e244b74.entity.maxhealth;
  level.var_703ffbe28e244b74.entity.health = int(var_bddcd5de72042f4b - 1);
  level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e = 2;
  level.var_703ffbe28e244b74.entity callback::callback("<dev string:x33b>");
  level utility::flag_set("<dev string:x329>");
}

function private function_358d6156fe05343d() {
  if(!level.var_8bd966e8e0c1bbaa) {
    function_e83b11eb8fabc062();
    level waittill(#"hash_c73c4893c7c997b1");
  }

  if(!isalive(level.var_703ffbe28e244b74.entity) || level utility::flag("<dev string:x34b>")) {
    return;
  }

  if(!level utility::flag("<dev string:x329>")) {
    function_358d6056fe05320a();
  }

  setDvar(@ "hash_ec4f021582b941f2", 1);
  setDvar(@ "hash_85a66692f812170f", 0);
  var_bddcd5de72042f4b = level.var_703ffbe28e244b74.entity.var_f8115155adde44d[level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e] * level.var_703ffbe28e244b74.entity.maxhealth;
  level.var_703ffbe28e244b74.entity.health = int(var_bddcd5de72042f4b - 1);
  level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e = 3;
  level.var_703ffbe28e244b74.entity callback::callback("<dev string:x33b>");
  level utility::flag_set("<dev string:x34b>");
  level.var_703ffbe28e244b74.entity callback::remove("<dev string:x35c>", &function_263a6b7ab8df6028);
}

function private dev_skip_hibernation() {
  if(!isalive(level.var_703ffbe28e244b74.entity)) {
    return;
  }

  level notify(#"dev_skip_hibernation");
}

function private function_5f8649add82ddc53() {
  if(!level.var_8bd966e8e0c1bbaa) {
    function_e83b11eb8fabc062();
    level waittill(#"hash_c73c4893c7c997b1");
  }

  if(!isalive(level.var_703ffbe28e244b74.entity) || level utility::flag("<dev string:x329>")) {
    return;
  }

  function_3c456501ed652cc1();
  setDvar(@ "hash_ec4f031582b94425", 1);
  setDvar(@ "hash_85a66692f812170f", 1);
  var_bddcd5de72042f4b = level.var_703ffbe28e244b74.entity.var_f8115155adde44d[level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e] * level.var_703ffbe28e244b74.entity.maxhealth;
  level.var_703ffbe28e244b74.entity.health = int(var_bddcd5de72042f4b - 1);
  level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e = 2;
  level.var_703ffbe28e244b74.entity callback::callback("<dev string:x33b>");
  level utility::flag_set("<dev string:x329>");
}

function private function_3b0cbe4dfcb78222() {
  if(!level.var_8bd966e8e0c1bbaa) {
    function_e83b11eb8fabc062();
    level waittill(#"hash_c73c4893c7c997b1");
  }

  if(!isalive(level.var_703ffbe28e244b74.entity) || level utility::flag("<dev string:x34b>")) {
    return;
  }

  if(!level utility::flag("<dev string:x329>")) {
    function_358d6056fe05320a();
  }

  setDvar(@ "hash_ec4f021582b941f2", 1);
  setDvar(@ "hash_1e077c52817a6ac0", 1);
  var_bddcd5de72042f4b = level.var_703ffbe28e244b74.entity.var_f8115155adde44d[level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e] * level.var_703ffbe28e244b74.entity.maxhealth;
  level.var_703ffbe28e244b74.entity.health = int(var_bddcd5de72042f4b - 1);
  level.var_703ffbe28e244b74.entity.var_aaa137c3d26e323e = 3;
  level.var_703ffbe28e244b74.entity callback::callback("<dev string:x33b>");
  level utility::flag_set("<dev string:x34b>");
  level.var_703ffbe28e244b74.entity callback::remove("<dev string:x35c>", &function_263a6b7ab8df6028);
}

function private function_3c456501ed652cc1() {
  if(!utility::flag("<dev string:x371>")) {
    level notify(#"hash_4f8663a9389008fd");
  }
}

function private function_55316b255d7c446b() {
  level endon(#"death");

  while(true) {
    sphere(level.var_703ffbe28e244b74.var_ce153cff43b2fb6.origin, 50, (1, 0, 0), 0, 1);
    sphere(level.var_703ffbe28e244b74.var_ce152cff43b2d83.origin, 50, (0, 1, 0), 0, 1);
    sphere(level.var_703ffbe28e244b74.var_ce151cff43b2b50.origin, 50, (0, 0, 1), 0, 1);
    sphere(level.var_703ffbe28e244b74.var_ce158cff43b3ab5.origin, 50, (1, 1, 0), 0, 1);
    waitframe();
  }
}

# /