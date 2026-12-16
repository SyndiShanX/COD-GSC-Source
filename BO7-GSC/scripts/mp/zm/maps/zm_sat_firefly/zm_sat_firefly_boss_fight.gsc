/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_boss_fight.gsc
***************************************************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using script_2bf5529af94c9a0;
#using script_2ed27b7aecded97e;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_move.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_mq.gsc;
#using script_54d7585f0a1791e6;
#using scripts\mp\zm\systems\zm_urchin.gsc;
#using scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_aetheric_energy.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_barnacle.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using script_790c61e9438e5f33;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_9b5f893c39bde3a;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_boss_fight_urchin_cs.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\mp\zm\systems\zm_lighting_visionset.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\armor;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerlogic;

#namespace namespace_6433565dc899915b;

function private autoexec __init__system__() {
  system::register(#"firefly_boss_fight", #"zm_quest", &pre_main, undefined);
}

function private pre_main() {
  level.var_302bd0b94da202e7 = spawnStruct();
  level.var_302bd0b94da202e7.var_be82617e5e8087bd = [];
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_7d1b4b7b23fd890d", &function_e83b11eb8fabc062);

  if(getdvarint(@ "hash_bf9422c47629ad53", 0)) {
    utility::delaythread(1, &start_boss_fight);
  }

  var_c9d90f989290bdc2 = utility::getStruct("firefly_boss_spawn_pos", "targetname");

  if(!isDefined(var_c9d90f989290bdc2)) {
    var_c9d90f989290bdc2 = {
      #angles: (0, 0, 0), #origin: (7682, -6057, 397), #targetname: "firefly_boss_spawn_pos"};
    utility::addstruct(var_c9d90f989290bdc2);
  }

  var_e4d291ff6e8515af = utility::getStructArray("boss_arena_start_pos", "targetname");

  if(var_e4d291ff6e8515af.size <= 0) {
    var_1fb47294b02afae6 = {
      #angles: (0, 283, 0), #origin: (7506, -4728, 319), #targetname: "boss_arena_start_pos"};
    utility::addstruct(var_1fb47294b02afae6);
    utility::addstruct(var_1fb47294b02afae6);
    utility::addstruct(var_1fb47294b02afae6);
    utility::addstruct(var_1fb47294b02afae6);
  }

  level callback::add("hermes_vehicle_modified", &function_9c88dce09ac687e9);

  if(!isDefined(level.var_a417b33646ddb4b3)) {
    level namespace_67fa68935c3d36e3::function_fe184eca11e17f3(150, 5000, "boss");
  }

  level thread function_c86dafebefe9130e();
}

function start_boss_fight(var_61718866e365d0f9) {
  self notify(#"hash_20283439f2072f08");
  self endon(#"hash_20283439f2072f08");
  FIREFLY_BOSS = undefined;
  deactivateworldevent("we_sat_firefly_boss_light");
  level.var_81dc9de2fda86a3f = level.var_8a98c33a6b47db4a && getdvarint(@ "hash_29d6c9bed7b8174e", 1) > 0;
  level utility::flag_clear("rbz_allow_exfil");
  level musicbank_utility::function_683e33ddcb824d18(#"round_start");
  level musicbank_utility::function_683e33ddcb824d18(#"round_end");
  n_round = zm_utility::get_round_number();

  if(getdvarint(@ "hash_bf9422c47629ad53", 0) || level.var_8bd966e8e0c1bbaa) {
    if(!level utility::flag("open_sesame")) {
      zm_utility::open_sesame();
      wait 2;
    }

    level notify(#"restart_round");
    n_round = level.var_5b30c08562022091 ?? function_b80976b7930587b4();

    if(zm_utility::get_round_number() != n_round) {
      zm_round_logic::function_68bdb49c82c0f892(n_round);
      zm_round_logic::function_895fdc21ab019efe();
    }

    zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);
    var_f342a872dffd84b0 = utility::getStructArray("boss_arena_start_pos", "targetname");
    var_f342a872dffd84b0 = arrayrandomize(var_f342a872dffd84b0);
    zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena", 1);

    if(getdvarint(@ "hash_bf9422c47629ad53", 0) && !level.var_8bd966e8e0c1bbaa) {
      level thread function_5f0a50b61f3da74c();
    }

    wait 1;
    namespace_f116bc597953e7ce::main();
    utility::flag_set("firefly_boss_fight_start");
    level.var_8bd966e8e0c1bbaa = undefined;
  }

  level callback::callback("zm_mq_final_fight_start", {
    #timestamp: gettime()
  });
  zm_round_spawning::function_b1aacaee86092345(1, "firefly_boss_fight_pause_spawning");
  level val::set("tasks_firefly_boss_fight", "task_logic_activate", 0);

  foreach(s_magic_box in level.var_1bbb5557537e2c0c) {
    if(s_magic_box.var_f14b2b4820b635e7) {
      s_magic_box thread magicbox::hide_magicbox();
      break;
    }
  }

  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena", 1);

  foreach(player in level.players) {
    player val::set("firefly_boss_fight", "ignoreme", 1);
    player val::set("firefly_boss_fight", "damage", 0);
    player.var_14db25ae7cde1c15 = 1;
    player function_d88e8eab88c50c13(1);
  }

  function_64cb8a12554ad435(n_round);
  function_82d79b414f7830b0(var_61718866e365d0f9);

  if(isDefined(level.wonder_veh)) {
    level utility::flag_set("firefly_boss_fight_start_teleport_veh");
    respawn_points = utility::getStructArray("vehicle_respawn_point", "targetname");
    var_825b64f3676b9589 = undefined;
    var_e8379228f3b0cac9 = undefined;

    foreach(point in respawn_points) {
      if(point.target == "starting_vehicle_point") {
        var_825b64f3676b9589 = point.origin;
        var_e8379228f3b0cac9 = point.angles;
        break;
      }
    }

    if(!(isDefined(var_825b64f3676b9589) && isDefined(var_e8379228f3b0cac9))) {
      iprintlnbold("No valid vehicle respawn points found for wonder vehicle in Boss Arena.");
      var_825b64f3676b9589 = (45051.5, -1690, -192);
      var_e8379228f3b0cac9 = (0, 14.9871, 0);
    }

    level utility::flag_clear("firefly_boss_fight_start_teleport_veh");
  }

  wait 1;

  foreach(player in level.players) {
    player setsoundsubmix("sat_zm_firefly_boss", -1, 1);
  }

  if(!utility::flag("firefly_boss_callbacks_added")) {
    level callback::add("vo_shadow_energy_attack_launched", &function_50d136e458aa9204);
    level callback::add("vo_shadow_soul_beam_attack", &vo_shadow_soul_beam_attack);
    level callback::add("vo_boss_aetheric_energy_pickup", &vo_boss_aetheric_energy_pickup);
    level callback::add("vo_boss_aetheric_energy_attack", &vo_boss_aetheric_energy_attack);
    level callback::add("vo_ufo_attack", &vo_ufo_attack);
    level callback::add("vo_launch_zombie_attack", &vo_launch_zombie_attack);
    level callback::add("vo_hermes_invulnerable", &function_87a73669d70840cb);
    level callback::add("vo_hermes_invulnerable", &function_8479d2166a01c315);
    level.var_302bd0b94da202e7.entity callback::add("on_hermes_gamera_spin_immune", &function_bd284f5a9c74806f);
    level.var_302bd0b94da202e7.entity callback::add("on_hermes_stunned", &function_bd284f5a9c74806f);
    level callback::add("hermes_aetheric_energy_spawned", &function_a70f201acfecb1f1);
    level callback::add("phase_heal_tessie", &function_1aa6798c6e512797);
    level callback::add(#"player_laststand", &function_3bb3c775850bff59);
  }

  utility::flag_set("firefly_boss_callbacks_added");
  level thread function_50b049f619e75385();
  level.var_9c0d12c8f8edeb3d = "sat_cin_zm_vig_plr_dth_hermes_01";
  level.var_528647642745abab = utility::getStruct("zombie_game_over_scene_hermes", "targetname");
  level.var_302bd0b94da202e7.entity setbtgoalstationary(0);
  var_1ec5d72cc51fde0f = 0;

  if(getdvarint(@ "hash_d7808a252138594e", 1) > 0) {
    level thread function_2c58a723a8e8471b(var_825b64f3676b9589, var_e8379228f3b0cac9);
  } else {
    activateworldevent("we_sat_firefly_boss_light");

    foreach(player in level.players) {
      player thread namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_hermes_healthbar", level.var_302bd0b94da202e7.entity);
    }

    level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_start");
    level.wonder_veh vehicle_teleport(var_825b64f3676b9589, var_e8379228f3b0cac9);
    function_6b01801b08f66717();
    var_1ec5d72cc51fde0f = 1;
  }

  level thread function_e4e3ee7973fee3af();
  utility::array_thread(level.players, &val::reset_all, "firefly_boss_fight");
  level.var_654073823a58b613 = &function_54e8f68865420985;

  if(!callback::exists(#"player_spawned", &on_player_spawned)) {
    level callback::add(#"player_spawned", &on_player_spawned);
  }

  if(!callback::exists("on_zombie_ai_spawned", &function_2ed0e66395a9201a)) {
    level callback::add("on_zombie_ai_spawned", &function_2ed0e66395a9201a);
  }

  if(!callback::exists("new_hermes_phase", &function_d5879e1df2334ba4)) {
    level callback::add("new_hermes_phase", &function_d5879e1df2334ba4);
  }

  if(!callback::exists("vehicle_aetheric_energy_imbued", &function_aaec2365e8641e0b)) {
    level callback::add("vehicle_aetheric_energy_imbued", &function_aaec2365e8641e0b);
  }

  if(!callback::exists("new_hermes_phase", &function_600355b07b6e6b32)) {
    level callback::add("new_hermes_phase", &function_600355b07b6e6b32);
  }

  level thread function_3333966761f3426();
  namespace_c810dd0b16e03366::function_e0a7c25e7e61ac5d();

  if(n_round >= 100) {
    if(!level callback::exists("spawn_boss_death_urchins", &spawn_boss_death_urchins)) {
      level callback::add("spawn_boss_death_urchins", &spawn_boss_death_urchins);
    }

    level thread spawn_boss_death_urchins({
      #var_f7585bfe318bec1: 1
    });
  }

  if(!level callback::exists("spawn_boss_barnacles", &spawn_boss_barnacles)) {
    level callback::add("spawn_boss_barnacles", &spawn_boss_barnacles);
  }

  level thread spawn_boss_barnacles({
    #var_f7585bfe318bec1: 1
  });
  level thread function_3543005423f59062();

  if(var_1ec5d72cc51fde0f) {
    level notify(#"firefly_boss_intro_done");
  } else {
    level waittill(#"firefly_boss_intro_done");
  }

  level.wonder_veh.var_e1230b4b12571ca0 = 5;
  level thread function_17fc4da24b13ff20(level.wonder_veh);
  scene::function_85b13b837056bc8b(&function_211a1f0a0f5ca4fd);
  level utility::flag_set("disable_pluto_repair_delay");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_set("directed_damage_boss");
    function_ecc91637c2a6fbb1();
  }

  result = level.var_302bd0b94da202e7.entity utility::waittill_any_return_no_endon_death("death", "fake_death");

  foreach(player in level.players) {
    player clearsoundsubmix("sat_zm_firefly_boss");
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_complete");
  function_af128c8a75662591();
  function_768d3a0b57154613();
  function_9504b8fbe743abec();
  level utility::flag_clear("disable_pluto_repair_delay");
  zm_round_spawning::function_b1aacaee86092345(0, "firefly_boss_fight_pause_spawning");
  level.wonder_veh.var_e1230b4b12571ca0 = 4;

  if(callback::exists("on_zombie_ai_spawned", &function_2ed0e66395a9201a)) {
    level callback::remove("on_zombie_ai_spawned", &function_2ed0e66395a9201a);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_set("directed_end_boss");
    function_ecc91637c2a6fbb1();
  }

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();

    if(player::isinlaststand(player)) {
      player laststand::exit("last_stand_revived", player);
    }

    player.var_14db25ae7cde1c15 = 0;
  }

  if(callback::exists("phase_heal_tessie", &function_1aa6798c6e512797)) {
    level callback::remove("phase_heal_tessie", &function_1aa6798c6e512797);
  }

  utility::flag_clear("firefly_boss_callbacks_added");
  level callback::remove("vo_shadow_energy_attack_launched", &function_50d136e458aa9204);
  level callback::remove("vo_shadow_soul_beam_attack", &vo_shadow_soul_beam_attack);
  level callback::remove("vo_ufo_attack", &vo_ufo_attack);
  level callback::remove("vo_boss_aetheric_energy_pickup", &vo_boss_aetheric_energy_pickup);
  level callback::remove("vo_boss_aetheric_energy_attack", &vo_boss_aetheric_energy_attack);
  level callback::remove("vo_launch_zombie_attack", &vo_launch_zombie_attack);
  level callback::remove("vo_hermes_invulnerable", &function_87a73669d70840cb);
  level callback::remove("vo_hermes_invulnerable", &function_8479d2166a01c315);
  level callback::remove("hermes_aetheric_energy_spawned", &function_a70f201acfecb1f1);
  level callback::remove(#"player_laststand", &function_3bb3c775850bff59);
  level musicbank_utility::function_e146ca500a84f52f(#"round_start");
  level musicbank_utility::function_e146ca500a84f52f(#"round_end");
  zm_quest::function_2850bf8c7015dc92(["zone_boss_arena"]);
  level.var_328791597304e46b = undefined;
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  zm_round_spawning::function_b1aacaee86092345(0, "firefly_boss_fight_pause_spawning");
  zm_round_spawning::function_b1aacaee86092345(1, "final_scene");
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie) || zombie utility::ent_flag("scene_active") || !zombie val::get("death")) {
      continue;
    }

    if(zombie.aicategory === "boss") {
      continue;
    }

    zombie.var_b6fba264632f0984 = "firefly_boss_all_kill";
    zombie kill();
    waitframe();
  }

  if(level callback::exists("spawn_boss_death_urchins", &spawn_boss_death_urchins)) {
    level callback::remove("spawn_boss_death_urchins", &spawn_boss_death_urchins);
    zm_urchin::function_f5d3679bd21a64b();
  }

  level callback::remove("spawn_boss_barnacles", &spawn_boss_barnacles);
  namespace_c810dd0b16e03366::function_6fed9da0baa0a24();
  removeallcorpses();
  utility::flag_set("firefly_boss_fight_complete");
  utility::flag_clear("firefly_boss_fight_start");
  function_aa17fa7583dcf3bd(var_61718866e365d0f9, result != "death");
}

function private function_211a1f0a0f5ca4fd() {
  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }

  if(self.script_scenescriptbundle != "sat_cin_zm_vig_plr_dth_hermes_01" && self.script_scenescriptbundle != "sat_cin_zm_fly_outro") {
    return;
  }

  if(isDefined(level.wonder_veh)) {
    level.wonder_veh thread utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_c662103c9de1c046");
  }

  if(isalive(level.var_302bd0b94da202e7.entity)) {
    level thread namespace_d1e0088068405af1::function_5308069777f513f1(level.var_302bd0b94da202e7.entity);
  }

  foreach(player in level.players) {
    player thread utility::callsharedfunc(#"hash_b8f3a058212b4f34", #"hash_dd255803bfe21f65", 1);
  }
}

function private function_2c58a723a8e8471b(start_pos, start_angles) {
  level.var_302bd0b94da202e7.entity endon(#"death");
  wait 1;
  var_de36bb737872a2f7 = 0;
  end_time = gettime() + utility::function_4b74c15943231980(30);

  while(gettime() < end_time) {
    var_54f6bc129bf800ff = 0;
    var_71ad1fcaa45ff309 = undefined;

    foreach(player in level.players) {
      if(function_1f8c884cb54b7fd0(player, 10)) {
        var_54f6bc129bf800ff = 1;
        var_71ad1fcaa45ff309 = player;
        break;
      }

      if(function_1f8c884cb54b7fd0(player)) {
        var_de36bb737872a2f7 += level.framedurationseconds;

        if(var_de36bb737872a2f7 > 1) {
          var_71ad1fcaa45ff309 = player;
          break;
        }
      }

      if(start_pos && distance2d(player.origin, start_pos) > 750) {
        var_71ad1fcaa45ff309 = player;
        break;
      }
    }

    if(utility::flag("firefly_boss_found_boss")) {
      break;
    }

    if(var_71ad1fcaa45ff309) {
      break;
    }

    waitframe();
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"boss_start");
  level.var_302bd0b94da202e7.entity thread utility::thread_on_notify("start_screenshake", &function_2065a9feccf730e, level.var_302bd0b94da202e7.entity, "firefly_boss_intro_done");
  level thread function_7ac58316c5eb3fe5(var_71ad1fcaa45ff309);
  wait 2;
  level thread function_f7334642ca9d7262();
  level thread utility::delaythread(4, &function_9cc2b48802345520);
  level.wonder_veh thread utility::delaythread(1, &namespace_9154afce9aa785d8::function_934c783b411fa6cc, start_pos, start_angles ?? (0, 0, 0));
  level.var_302bd0b94da202e7.entity utility::function_7c10ea82c1e305b8("idle_intro", "off");
  level.var_302bd0b94da202e7 scene::play(level.var_302bd0b94da202e7.entity, "intro", "sat_cin_zm_fly_boss_intro");
  level notify(#"firefly_boss_intro_done");
  level.var_302bd0b94da202e7.entity notify(#"firefly_boss_intro_done");

  foreach(player in level.players) {
    if(player.var_383ec89462929311) {
      player inventory_utility::takegunlessweapon(player.var_383ec89462929311);
    }

    player val::reset_all("firefly_boss_intro_cinematic");
  }

  function_6b01801b08f66717();
}

function private function_9cc2b48802345520() {
  foreach(player in level.players) {
    if(isalive(level.var_302bd0b94da202e7.entity)) {
      var_339d6cc1cd302213 = !namespace_899cc3c11244cf86::is_stunned(level.var_302bd0b94da202e7.entity) || namespace_899cc3c11244cf86::function_b28a26005b660b6b(level.var_302bd0b94da202e7.entity);
      var_60c99a09945a608e = namespace_899cc3c11244cf86::function_798e83d6bf762949(level.var_302bd0b94da202e7.entity) && var_339d6cc1cd302213 || level.var_302bd0b94da202e7.entity utility::ent_flag("hermes_gamera_spin_immune");

      if(!var_60c99a09945a608e) {
        player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_hermes_healthbar", level.var_302bd0b94da202e7.entity);
      } else {
        player namespace_83b3fe93c7a4b9b4::function_e5a4de300c61a650();
      }

      continue;
    }

    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function private function_bd284f5a9c74806f(params) {
  utility::function_adae3a467e19ce3("hermes_stunned_recently");
  function_9cc2b48802345520();
}

function private function_1f8c884cb54b7fd0(player, fov = 30) {
  return withinfov(player.origin, player getplayerangles(), level.var_302bd0b94da202e7.entity.origin, cos(fov));
}

function private function_2065a9feccf730e() {
  foreach(player in level.players) {
    player earthquakeforplayer(0.2, 2, player.origin, 500);
    player playRumbleOnEntity("heavy_2s");
  }
}

function private function_7ac58316c5eb3fe5(var_71ad1fcaa45ff309) {
  if(getdvarint(@ "hash_567219ee7397ea4b", 1) <= 0) {
    return;
  }

  var_2f07db258f716d8f = isDefined(var_71ad1fcaa45ff309.vehicle);

  foreach(player in level.players) {
    player.var_ecdded035c957180 = 0;
    player playsoundtoplayer("evt_ai_hermes_intro_whoosh", player);
    player val::set("firefly_boss_intro_cinematic", "allow_movement", 0);

    if(player.vehicle) {
      player.var_6fc6affda1468970 = player.vehicle;
      player.var_67b809caa1dbc218 = vehicle_occupancy::function_338f50d73ebf6fe4(player.vehicle, player);
      thread vehicle_occupancy::exit(player.vehicle, undefined, player, undefined, 1);
    }
  }

  foreach(player in level.players) {
    if(!player.var_6fc6affda1468970) {
      player.var_383ec89462929311 = player getcurrentweapon();
      player inventory_utility::givegunlessweapon();
    }
  }

  foreach(player in level.players) {
    while(player && player inventory_utility::isanymonitoredweaponswitchinprogress()) {
      waitframe();
    }
  }

  foreach(player in level.players) {
    if(player.var_ecdded035c957180) {
      player.var_20c3081a04201e3b = var_71ad1fcaa45ff309;
      player startcameratween(1, 1);
    } else {
      player.var_20c3081a04201e3b = level.var_302bd0b94da202e7.entity;
      player startcameratween(2, 1);
    }

    var_7e5c210112685ff0 = player getEye();
    var_ba474bc1a76e1caa = vectortoangles(player.var_20c3081a04201e3b.origin - var_7e5c210112685ff0);
    var_7e5c210112685ff0 += (0, 0, 60);
    player.var_6c6313fb25dcbede = utility::spawn_model("tag_origin", var_7e5c210112685ff0, var_ba474bc1a76e1caa);
    player.var_6c6313fb25dcbede thread function_4c9b4aed64deaa7f(player, player.var_6c6313fb25dcbede);
    player thread utility::delete_on_death(player.var_6c6313fb25dcbede);
    player cameralinkTo(player.var_6c6313fb25dcbede, "tag_origin", 1, 1);
    var_e118ae68fe707461 = 20;
    var_808746315c162c95 = 300;
    var_84e9de3fe674dc3c = 2;
    var_f660c6a7f16bbd5f = 4;
    player enablephysicaldepthoffieldscripting();
    player setphysicaldepthoffield(var_e118ae68fe707461, var_808746315c162c95, var_84e9de3fe674dc3c, var_f660c6a7f16bbd5f);
  }

  foreach(player in level.players) {
    if(getdvarint(@ "hash_c48a78165b89d882", 1) > 0) {
      if(player.var_20c3081a04201e3b != level.var_302bd0b94da202e7.entity) {
        player modifybasefov(30, 1);
        player lerpfovscalefactor(0, 0.5);
      } else {
        player modifybasefov(20, 0.5);
        player lerpfovscalefactor(0, 0.5);
      }

      player function_f3f05a362d4b7712(1);
    }

    player playerhide();
  }

  waitframe();

  foreach(player in level.players) {
    player playershow();
  }

  wait 1.5;

  foreach(player in level.players) {
    if(player.var_20c3081a04201e3b != level.var_302bd0b94da202e7.entity) {
      player startcameratween(2, 1);
      player.var_20c3081a04201e3b = level.var_302bd0b94da202e7.entity;
    }
  }

  wait 2;
  wait 1;

  foreach(player in level.players) {
    player modifybasefov(65, 0.5);
    player lerpfovscalefactor(1, 0.5);
    player function_f3f05a362d4b7712(0);
  }

  wait 2.5;

  foreach(player in level.players) {
    player startcameratween(0.5, 1);
    player cameraunlink();

    if(player.var_6c6313fb25dcbede) {
      player.var_6c6313fb25dcbede delete();
    }

    player disablephysicaldepthoffieldscripting();
  }

  foreach(player in level.players) {
    if(!player.var_6fc6affda1468970) {
      continue;
    }

    player thread vehicle_occupancy::enter(player.var_6fc6affda1468970, player.var_67b809caa1dbc218, player, undefined, 1);
    player.var_6fc6affda1468970 = undefined;
  }

  foreach(player in level.players) {
    if(player.var_383ec89462929311) {
      player inventory_utility::takegunlessweapon(player.var_383ec89462929311);
    }

    player val::reset_all("firefly_boss_intro_cinematic");
  }
}

function private function_f7334642ca9d7262() {
  deactivateworldevent("we_sat_firefly_boss_light");
  wait 2;
  activateworldevent("we_sat_firefly_boss_light");
}

function private function_4c9b4aed64deaa7f(player, camera) {
  player endon(#"death");
  camera endon(#"death");

  while(isalive(player.var_20c3081a04201e3b)) {
    target_pos = player.var_20c3081a04201e3b.origin;

    if(isPlayer(player.var_20c3081a04201e3b)) {
      target_pos = player.var_20c3081a04201e3b.origin;
    }

    camera.angles = vectortoangles(target_pos - camera.origin);
    player setplayerangles(camera.angles);
    waitframe();
  }
}

function private function_54e8f68865420985(var_be866219ba036c6, var_77fc4ed806f5cac9, var_51c533560222849c, var_9e41dd30435985b7) {
  var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b("zone_boss_arena");
  return var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a[self getentitynumber()];
}

function private function_64e64f7de078405f() {
  if(self.aicategory != "normal") {
    return;
  }

  speeds = ["walk", "run", "sprint", "super_sprint"];
  var_fd5b08ae85a26dbd = 2;

  if(level.var_302bd0b94da202e7.entity zombie_utils::function_4bf8f8029470b1a() >= 50) {
    var_fd5b08ae85a26dbd += 0;
  }

  if(level.var_302bd0b94da202e7.entity zombie_utils::function_4bf8f8029470b1a() >= 100) {
    var_fd5b08ae85a26dbd += 1;
  }

  var_dacbcfeee3f52eff = 3;

  if(self.subclass == "zombie_base_armored_light" || self.subclass == "zombie_base_armored_heavy") {
    var_dacbcfeee3f52eff = 2;
  }

  speed = utility::cointoss() ? speeds[int(min(var_fd5b08ae85a26dbd, var_dacbcfeee3f52eff))] : speeds[int(min(var_fd5b08ae85a26dbd + 1, var_dacbcfeee3f52eff))];
  return speed;
}

function private on_player_spawned(params) {
  if(!utility::flag("firefly_boss_fight_complete")) {
    namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
    var_f342a872dffd84b0 = utility::getStructArray("boss_arena_start_pos", "targetname");
    var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b("zone_boss_arena");
    thread function_cd96995d9a559038(var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a[self getentitynumber()]);
    wait 1;
    function_9cc2b48802345520();
  }
}

function private spawn_boss_death_urchins(params) {
  if(params.var_f7585bfe318bec1) {
    level waittill(#"firefly_boss_intro_done");
  }

  zm_urchin::function_9dcc3820f6db0b(10);
}

function private spawn_boss_barnacles(params) {
  if(params.var_f7585bfe318bec1) {
    level waittill(#"firefly_boss_intro_done");
  }

  namespace_c810dd0b16e03366::function_b2c54b98dc238f9(7);
}

function private function_17fc4da24b13ff20(vehicle) {
  vehicle endon(#"death");
  level utility::flag_waitopen("warping_pluto");
  waitframe();
  end_time = gettime() + 500;

  while(gettime() < end_time) {
    nearby_players = function_d63fe6a4c08ba6f5(vehicle.origin, 1000, 400, 1);
    remaining_players = arraycopy(nearby_players);

    foreach(player in nearby_players) {
      if(player.var_941ebfa7d3fd44b6) {
        function_c8f569b219566cbb(player, player.var_941ebfa7d3fd44b6);
        arrayremove(remaining_players, player);
      }
    }

    foreach(player in remaining_players) {
      seat_id = vehicle_occupancy::function_79f80964bb18e6c6(level.wonder_veh, player, "back_right");
      function_c8f569b219566cbb(player, seat_id);
    }

    waitframe();
  }
}

function private function_c8f569b219566cbb(player, seat_id) {
  player endon(#"death");
  player endon(#"disconnect");

  if(player.var_e39ecdb6e8092826 || player.vehicle) {
    return;
  }

  if(!isDefined(seat_id)) {
    seat_id = "driver";
  }

  player function_b14dead5d492aa48(1);
  thread vehicle_occupancy::enter(level.wonder_veh, seat_id, player);

  while(!player vehicle::is_in_vehicle()) {
    wait 0.1;
  }

  player function_b14dead5d492aa48(0);
}

function private function_3333966761f3426() {
  level waittill(#"firefly_boss_intro_done");

  if(!isDefined(level.var_b8321e0cfe7eb9ca)) {
    level.var_b8321e0cfe7eb9ca = [];
  }

  level.var_b8321e0cfe7eb9ca = function_5713d46873b29625(level.var_b8321e0cfe7eb9ca);
  structs = utility::getStructArray("boss_powerup_loc_OutPlayspace", "script_noteworthy");

  if(structs.size <= 0) {
    return;
  }

  var_38b7db984cd651c1 = powerups::powerup_drop("full_ammo", structs[0].origin, -1, undefined, "quest");
  var_38b7d8984cd64b28 = powerups::powerup_drop("full_armor", structs[1].origin, -1, undefined, "quest");
  level.var_302bd0b94da202e7.entity waittill(#"death");

  if(var_38b7db984cd651c1) {
    var_38b7db984cd651c1 delete();
  }

  if(var_38b7d8984cd64b28) {
    var_38b7d8984cd64b28 delete();
  }
}

function private function_600355b07b6e6b32(params) {
  if(isDefined(params.phase)) {
    musicevent = hashcat(#"hash_9d1a261b27d25139", params.phase);
    level musicbank_utility::function_5aca66c390aa347d(level.players, musicevent);
  }
}

function private function_8479d2166a01c315(params) {
  currentphase = namespace_899cc3c11244cf86::function_1421ccc41884851d(level.var_302bd0b94da202e7.entity);

  if(isDefined(currentphase)) {
    musicevent = hashcat(#"hash_6e64e53dcf12940d", currentphase);
    level musicbank_utility::function_5aca66c390aa347d(level.players, musicevent);
  }
}

function private function_d5879e1df2334ba4(params) {
  structs = utility::getStructArray("boss_powerup_loc_InPlayspace", "script_noteworthy");

  if(structs.size <= 0) {
    return;
  }

  if(!isDefined(level.var_3d88ac59ad6e00ef)) {
    level.var_3d88ac59ad6e00ef = [];
  }

  level.var_3d88ac59ad6e00ef = function_5713d46873b29625(level.var_3d88ac59ad6e00ef);

  if(level.var_3d88ac59ad6e00ef.size <= 0) {
    var_38b7db984cd651c1 = powerups::powerup_drop("full_ammo", structs[0].origin, 45, undefined, "quest");
    var_38b7d8984cd64b28 = powerups::powerup_drop("full_armor", structs[1].origin, 45, undefined, "quest");

    if(var_38b7db984cd651c1) {
      level.var_3d88ac59ad6e00ef[level.var_3d88ac59ad6e00ef.size] = var_38b7db984cd651c1;
    }

    if(var_38b7d8984cd64b28) {
      level.var_3d88ac59ad6e00ef[level.var_3d88ac59ad6e00ef.size] = var_38b7d8984cd64b28;
    }
  }
}

function private function_aaec2365e8641e0b(params) {
  vehicle = params.vehicle;
  namespace_9154afce9aa785d8::function_43afee96b40257ac(vehicle, 1);

  if(isDefined(vehicle.var_b59ff7c648465b45)) {
    [[vehicle.var_b59ff7c648465b45]](vehicle, 1);
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_set("directed_use_ae");
    function_ecc91637c2a6fbb1();
  }

  while(vehicle utility::ent_flag("aetheric_energy_imbued")) {
    playFXOnTag(level._effect["wonder_energy_pulse"], level.wonder_veh, "tag_origin");
    params.vehicle playSound(#"hash_b8c4ec4aa73e90d4");
    vehicle = params.vehicle;
    nearby_ai = getaiarrayinradius(vehicle.origin, 350, zm_utility::function_bd2c15d9f0354e97());
    damage = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zm_utility::get_round_number());

    foreach(zombie in nearby_ai) {
      if(!isalive(zombie)) {
        continue;
      }

      var_e4f16a5e1bf3498a = 1;

      if(zombie.aicategory != "normal") {
        var_e4f16a5e1bf3498a = 0.25;
      }

      zombie dodamage(int(damage * var_e4f16a5e1bf3498a), zombie.origin, self.mdl, self.mdl, "MOD_UNKNOWN", level.weaponnone, "none", undefined, 65536);
      waitframe();
    }

    wait 5;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level utility::flag_clear("directed_pickup_ae");
    level utility::flag_clear("directed_use_ae");
    function_ecc91637c2a6fbb1();
  }
}

function private function_b80976b7930587b4() {
  if(isDefined(level.var_1e1564f4cf6aa674) || getdvarint(@ "hash_6dc3ee14c4a05c36", 0)) {
    return 15;
  }

  if(level.players.size == 1) {
    return 25;
  }

  return 30;
}

function private function_82d79b414f7830b0(var_415fcbcfd1b4ef03 = 1) {
  level notify(#"hash_8d599488361bba0b");
  var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b("zone_boss_arena");

  foreach(i, player in level.players) {
    player thread function_cd96995d9a559038(var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a[i], var_415fcbcfd1b4ef03);
  }

  waitframe();

  if(var_415fcbcfd1b4ef03) {
    wait 5;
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

  if(self.vehicle) {
    thread vehicle_occupancy::exit(self.vehicle, undefined, self, undefined, 1);
  }

  self.var_7ab4c9acb317c405 = var_e94b45e0030d64e4.origin;
  level.var_302bd0b94da202e7.var_be82617e5e8087bd = arraycombineunique(level.var_302bd0b94da202e7.var_be82617e5e8087bd, [self]);
  wait 4.55;

  if(var_415fcbcfd1b4ef03) {
    thread zm_utility::function_9cf333522f114129(level.framedurationseconds, level.framedurationseconds, 1, 0.5);
    waitframe();
    thread zm_fasttravel::function_4f89a22055949335(0);
  }

  self clearadditionalstreampos();
}

function private function_64cb8a12554ad435(n_round) {
  if(!isDefined(level.var_302bd0b94da202e7.var_2c96049ed5c05228)) {
    level.var_302bd0b94da202e7.var_2c96049ed5c05228 = utility::getStruct("firefly_boss_spawn_pos", "targetname");
  }

  if(isalive(level.var_302bd0b94da202e7.entity)) {
    level.var_302bd0b94da202e7.entity.origin = level.var_302bd0b94da202e7.var_2c96049ed5c05228.origin;
  }

  while(!isalive(level.var_302bd0b94da202e7.entity) || level.var_302bd0b94da202e7.entity.aicategory != "boss") {
    level.var_302bd0b94da202e7.entity = agent_manager::spawn_agent("zombie_hermes", level.var_302bd0b94da202e7.var_2c96049ed5c05228.origin, level.var_302bd0b94da202e7.var_2c96049ed5c05228.angles, zm_utility::function_bd2c15d9f0354e97());

    if(!isDefined(level.var_302bd0b94da202e7.entity)) {
      waitframe();
      continue;
    }

    level.var_302bd0b94da202e7.entity.targetname = "FIREFLY_BOSS";
    level.var_302bd0b94da202e7.entity.var_1f6335e27ced5dca = 1;
    n_round = max(n_round, function_b80976b7930587b4());

    if(level.var_302bd0b94da202e7.entity zombie_utils::function_4bf8f8029470b1a() < n_round) {
      level.var_302bd0b94da202e7.entity zombie_utils::function_b9f07a39b299f9d6(n_round, 0, 1);
    }

    level.var_302bd0b94da202e7.entity.var_7b6457a80abc9e9c = &function_acf02770d0dc43ac;
    level.var_302bd0b94da202e7.entity.var_32ea6ebf8381db91 = &function_64e64f7de078405f;
    level thread function_e9df79d010cc022f(level.var_302bd0b94da202e7.entity);

    if(getdvarint(@ "hash_d7808a252138594e", 1) > 0) {
      level thread scene::play(level.var_302bd0b94da202e7.entity, undefined, "sat_cin_zm_fly_boss_intro");
      level.var_302bd0b94da202e7.entity utility::function_7c10ea82c1e305b8("idle_intro", "on");
    }

    foreach(player in level.players) {
      player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
      player utility::player_prestream_assets("firefly_boss", "entity", level.var_302bd0b94da202e7.entity, 2000);
    }
  }
}

function private function_af128c8a75662591() {
  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"zm_sat_firefly_mq";
  params.var_b109f2cfa7459e97 = 1;

  if(isDefined(level.var_302bd0b94da202e7.var_be82617e5e8087bd)) {
    level.var_302bd0b94da202e7.var_be82617e5e8087bd = function_5713d46873b29625(level.var_302bd0b94da202e7.var_be82617e5e8087bd);
    params.var_be82617e5e8087bd = level.var_302bd0b94da202e7.var_be82617e5e8087bd;
    level callback::callback(#"zm_mq_quest_complete", params);
    params.event = #"zm_mq_quest_complete";
    level callback::callback(#"hash_6c71d319dc089c27", params);
  }
}

function function_aa17fa7583dcf3bd(var_61718866e365d0f9 = 0, var_de762017d6a9cac6 = 1) {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player::isinlaststand(player)) {
      player laststand::exit("last_stand_revived", player);
    }
  }

  if(var_61718866e365d0f9) {
    level namespace_c01227ee606ca6fb::function_e4ec6c7611abdf7d();
    var_8c1bb51515a07831 = 15;
    level namespace_c01227ee606ca6fb::function_8fefc14e7445427d(var_8c1bb51515a07831);
  }

  if(var_de762017d6a9cac6) {
    var_200db2f4cdd3316 = 3;
    var_9951f0ae0474327d = 2;
    wait var_200db2f4cdd3316;

    foreach(player in level.players) {
      level thread utility::fadetoblackforplayer(player, 1, var_9951f0ae0474327d);
    }

    wait var_9951f0ae0474327d;
    wait 1;

    foreach(player in level.players) {
      level thread utility::fadetoblackforplayer(player, 0, 1);

      if(var_61718866e365d0f9) {
        player utility::hidehudenable();
      }
    }
  }

  level val::reset("task_firefly_final_boss", "task_logic_activate");
  level.var_654073823a58b613 = undefined;
  utility::flag_set("firefly_final_cutscene_done");
  utility::flag_clear("firefly_boss_fight_start");
  level.var_9075568a1189c7c9 = undefined;

  foreach(player in level.players) {
    player function_d88e8eab88c50c13(0);

    if(player.vehicle) {
      thread vehicle_occupancy::exit(player.vehicle, undefined, player, undefined, 1);
    }
  }

  if(isalive(level.var_302bd0b94da202e7.entity)) {
    level.var_302bd0b94da202e7.entity notify(#"end_fake_death");
  }

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player.var_7ab4c9acb317c405 = undefined;
  }
}

function function_ecc91637c2a6fbb1(var_65c5b62458775c5) {
  if(level utility::flag("directed_end_boss")) {
    level thread zm_quest::update_guidance(undefined, #"hash_73382fd3b77b496e", #"directed_end_boss");
  }

  if(level utility::flag("directed_use_ae")) {
    level thread zm_quest::update_guidance(undefined, #"hash_73382fd3b77b496e", #"directed_use_ae");
    return;
  }

  if(level utility::flag("directed_pickup_ae")) {
    level thread zm_quest::update_guidance([[var_65c5b62458775c5]], #"hash_73382fd3b77b496e", #"directed_pickup_ae");
    return;
  }

  if(level utility::flag("directed_damage_boss")) {
    level thread zm_quest::update_guidance(undefined, #"hash_73382fd3b77b496e", #"directed_damage_boss");
  }
}

function private function_a70f201acfecb1f1(sparams) {
  if(!zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(sparams.var_e3b7316c4c6ad3f9) {
    level utility::flag_clear("directed_use_ae");
    function_ecc91637c2a6fbb1();
    return;
  }

  var_65c5b62458775c5 = sparams.var_6c4133ecc3596450;
  level utility::flag_set("directed_pickup_ae");
  function_ecc91637c2a6fbb1(var_65c5b62458775c5);
}

function function_e83b11eb8fabc062(params = []) {
  if(arraycontains(params, "weapons")) {
    level thread function_5f0a50b61f3da74c();
    params = arrayremove(params, "weapons");
  }

  n_round = function_b80976b7930587b4();

  foreach(param in params) {
    if(issubstr(param, "round")) {
      n_round = int(removesubstr(param, "round"));
    }
  }

  zm_round_logic::function_68bdb49c82c0f892(n_round);
  level.var_5b30c08562022091 = n_round;
  level.var_8bd966e8e0c1bbaa = 1;

  if(arraycontains(params, "natural")) {
    zm_utility::open_sesame();
    level.wonder_veh.var_e1230b4b12571ca0 = 4;
    zm_quest::function_11b75e2232ce3d4(["TME_collection", 1]);
    return;
  }

  level thread start_boss_fight();
}

function private function_5f0a50b61f3da74c() {
  foreach(player in level.players) {
    player thread function_e5292169f3b94171();
  }
}

function private function_e5292169f3b94171() {
  self notify(#"hash_6849729ac4fbddec");
  self endon(#"hash_6849729ac4fbddec");
  player = self;
  player zombie_augments::function_eae5368ab01aaa9f();
  player zombie_augments::function_6dec499dd490fc54();
  player zombie_augments::function_ae34f860566cce0b(1, 1);
  player equipment_mp::giveequipment("equip_blackhole_bomb", "secondary");

  if(getdvarint(@ "hash_348d280a97829389", 0) || getdvarint(@ "hash_6dc3ee14c4a05c36", 0)) {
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
  player zombie_perks::give_perk("specialty_vulture_aid");
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
  player armor::setarmorhealth(player.maxarmorhealth);
  player armor::function_164c824617d7e8d7(armor::function_db9ebf086f67fe92());
  player currency::add_currency_amount(#"essence", 50000);
  player killstreaks::awardkillstreak(utility::array_random(killstreaks), "other", undefined, undefined, undefined, 1);
  player thread zm::function_53cd25a30a3920a();
  weapon = player function_cb38c050042391c5();
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player function_692765e1fece04ba(weapon, ammo_mods);

  if(isarray(weapon) && isweapon(weapon[1])) {
    weapon = weapon[1];
  } else {
    weapon = player function_cb38c050042391c5();
  }

  weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_86f6be54bad92b97 - 1, 0)));
  player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
  player function_692765e1fece04ba(weapon, ammo_mods);
  wait 10;
  player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
  player thread zm::function_1693f9e934b707ea(undefined, var_86f6be54bad92b97);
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

function private function_cb38c050042391c5() {
  self endon(#"disconnect");
  currentweapon = self getcurrentweapon();

  while(isnullweapon(currentweapon)) {
    currentweapon = self getcurrentweapon();
    waitframe();
  }

  return currentweapon;
}

function private function_3543005423f59062() {
  level.var_302bd0b94da202e7.entity endon(#"death");
  level.var_302bd0b94da202e7.entity endon(#"fake_death");
  level waittill(#"firefly_boss_intro_done");
  wait 10;

  while(true) {
    if(level.var_302bd0b94da202e7.entity utility::ent_flag("pause_add_spawning")) {
      waitframe();
      continue;
    }

    if(getdvarint(@ "hash_b1f22d7a8d4eb2df", 0) > 0) {
      waitframe();
      continue;
    }

    player_count = 0;

    foreach(player in level.players) {
      if(zm_utility::function_de1e44f3eebff7d(player)) {
        player_count += 1;
      }
    }

    var_b69f7d778f1653dd = ["zombie_base", "zombie_base_armored_heavy", "zombie_shade"];
    var_ec74c3bcdf361692 = [35, 30, 30];
    var_f9d44338a0e43a86 = var_b69f7d778f1653dd.size;
    var_d4e9f9731be0a456 = 3;
    var_7389b8cab3df9017 = 1;
    var_168bd69c9b3b657a = 0;
    nearby_ai = getaiarrayinradius(level.var_302bd0b94da202e7.entity.origin, 3000);

    foreach(ai in nearby_ai) {
      if(ai.aicategory === "elite") {
        var_168bd69c9b3b657a += 1;
      }
    }

    var_b0cc9d6d5434968 = "zombie_callisto";

    if(zm_utility::get_round_number() < 50 && level.players.size == 1 && !level.var_81dc9de2fda86a3f) {
      var_7389b8cab3df9017 = 0;
    }

    if(zm_utility::get_round_number() >= 50 && zm_utility::get_round_number() < 100) {
      var_7389b8cab3df9017 = 1;
      var_d4e9f9731be0a456 = 2;

      if(level.players.size == 1 && !level.var_81dc9de2fda86a3f) {
        var_7389b8cab3df9017 = 0;
      }
    } else if(zm_utility::get_round_number() >= 100 && zm_utility::get_round_number() < 115) {
      if(level.players.size <= 1) {
        var_7389b8cab3df9017 = 1;
      } else {
        var_7389b8cab3df9017 = 2;
      }

      var_d4e9f9731be0a456 = 2;
    } else if(zm_utility::get_round_number() >= 115) {
      if(level.players.size <= 1) {
        var_7389b8cab3df9017 = 1;
      } else {
        var_7389b8cab3df9017 = 2;
      }

      var_d4e9f9731be0a456 = 2;
      var_b0cc9d6d5434968 = "zombie_callisto_hvt";
    }

    if(var_168bd69c9b3b657a < var_7389b8cab3df9017 && namespace_899cc3c11244cf86::function_1421ccc41884851d(level.var_302bd0b94da202e7.entity) >= var_d4e9f9731be0a456) {
      var_b69f7d778f1653dd[var_b69f7d778f1653dd.size] = var_b0cc9d6d5434968;
      var_ec74c3bcdf361692[var_ec74c3bcdf361692.size] = 5;
    }

    var_f9ba21168ef176ec = [getdvarint(@ "hash_4a09dfe82ba48e6a", 8), getdvarint(@ "hash_4a09dee82ba48c37", 8), getdvarint(@ "hash_4a09dde82ba48a04", 10), getdvarint(@ "hash_4a09dce82ba487d1", 10)];
    var_71d09aa122ad036a = var_f9ba21168ef176ec[int(clamp(level.players.size - 1, 0, 3))];
    var_ac9ed585e934e589 = [30, 15, 15, 15];
    var_cd419efa35900d63 = var_ac9ed585e934e589[int(clamp(level.players.size - 1, 0, 3))];
    var_120adf3ec39843eb = 35;
    var_859fc6b850499c89 = 0;

    while(var_859fc6b850499c89 < var_71d09aa122ad036a) {
      var_32c4e1b52e9ec477 = utility::random_weighted(var_b69f7d778f1653dd, var_ec74c3bcdf361692);
      var_c51e533095764327 = var_32c4e1b52e9ec477;

      if(var_c51e533095764327 == "zombie_callisto_hvt") {
        var_c51e533095764327 = "zombie_callisto";
      }

      var_395649a1ecde9e39 = zone_spawner::function_20c574a6ba7cc5c6(["zone_boss_arena"], var_c51e533095764327);
      assert(var_395649a1ecde9e39);
      spawn_loc = utility::array_random(var_395649a1ecde9e39);

      for(var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071(); var_1e193eb0ea750f13 >= var_120adf3ec39843eb; var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071()) {
        waitframe();
      }

      var_342976f572f635d7 = function_b3988325430ce242(var_32c4e1b52e9ec477);
      zombie = undefined;

      if(isvector(spawn_loc.origin)) {
        zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_342976f572f635d7, spawn_loc.origin, spawn_loc.angles, level.var_302bd0b94da202e7.entity.team);
      }

      if(isDefined(zombie)) {
        zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawn_loc);
        zombie zombie_utils::function_b9f07a39b299f9d6(level.var_302bd0b94da202e7.entity zombie_utils::function_4bf8f8029470b1a(), 1, 1);
        zombie function_7f8988ce63c1623d(0);
        zombie utility::delaycallendon(5, "death", &function_7f8988ce63c1623d, 1);
        zombie.no_powerups = 1;

        if(isDefined(level.var_302bd0b94da202e7.entity.var_7b6457a80abc9e9c)) {
          zombie.var_50c96a5c56dab386 = level.var_302bd0b94da202e7.entity.var_7b6457a80abc9e9c;
        }

        speed = zombie function_64e64f7de078405f();
        zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (speed == "super_sprint" || speed == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && speed == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && speed == "sprint" ? "run" : speed, "topaz_boss", 6);

        if(var_32c4e1b52e9ec477 == var_b0cc9d6d5434968) {
          var_b69f7d778f1653dd[var_f9d44338a0e43a86] = undefined;

          if(isint(var_f9d44338a0e43a86)) {
            function_cdc669dbc8ea2101(var_b69f7d778f1653dd);
          }

          var_ec74c3bcdf361692[var_f9d44338a0e43a86] = undefined;

          if(isint(var_f9d44338a0e43a86)) {
            function_cdc669dbc8ea2101(var_ec74c3bcdf361692);
          }
        }

        sphere(spawn_loc.origin, 10, (1, 0, 0), 2, 10);
      }

      waitframe();
      var_859fc6b850499c89 += 1;
    }

    wait var_cd419efa35900d63;
  }
}

function private function_6b01801b08f66717() {
  if(zm_utility::get_round_number() >= 100) {
    zm_lighting_visionset::function_f053ebab73d5907e();
    overlord::playevent("zm_special_round_start_vo", level.players, undefined, 1);
  }
}

function private function_9504b8fbe743abec() {
  if(zm_utility::get_round_number() >= 100) {
    zm_lighting_visionset::function_48532c8b58f4b0b3();
  }
}

function private function_acf02770d0dc43ac() {
  var_6e30eb840c024a84 = "zm_sat_firefly_boss_fight_normal_item_list";

  if(self.aicategory == "normal") {
    attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
    var_55f94a869dd7e4d5 = isPlayer(attacker) && attacker armor::function_22290101992e4874() <= 1;
    var_476fe576f05a4c8f = isPlayer(attacker) && attacker currency::get_currency_amount(#"salvage") < 1000;

    if(isstartstr(self.subclass, "zombie_base_armored") && var_55f94a869dd7e4d5) {
      var_6e30eb840c024a84 = "zm_sat_firefly_boss_fight_normal_armored_item_list";
    } else if(var_476fe576f05a4c8f && function_1674ad84bafdd078()) {
      var_6e30eb840c024a84 = "zm_sat_firefly_boss_fight_normal_low_salvage_item_list";
    }
  } else if(self.aicategory == "special") {} else if(self.aicategory == "elite") {}

  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81, #droplist: var_6e30eb840c024a84
  };
  return var_16bbbc8e16421337;
}

function private function_1674ad84bafdd078() {
  var_d244414fcb33ce3 = 0;
  var_4a0533dc220b1c97 = vehicle_getarrayinradius(self.origin, 3000);

  foreach(vehicle in var_4a0533dc220b1c97) {
    if(vehicle utility::function_9f2c41c1dcc8c94("single", "vehicle_unusable")) {
      var_d244414fcb33ce3 = 1;
      continue;
    }

    var_d244414fcb33ce3 = 0;
    break;
  }

  return var_d244414fcb33ce3;
}

function private function_1aa6798c6e512797(params) {
  if(isDefined(level.wonder_veh)) {
    level.wonder_veh vehicle_damage::set_health(clamp(level.wonder_veh.health + 0.4 * level.wonder_veh.maxhealth, 0, level.wonder_veh.maxhealth));

    if(isDefined(level.wonder_veh.var_b59ff7c648465b45)) {
      [[level.wonder_veh.var_b59ff7c648465b45]](level.wonder_veh, 1);
    }
  }
}

function private function_2ed0e66395a9201a(params) {
  self.no_powerups = 1;
  self.var_50c96a5c56dab386 = &function_acf02770d0dc43ac;
}

function private function_e9df79d010cc022f(boss) {
  boss endon(#"death");
  var_f342a872dffd84b0 = utility::getStructArray("boss_arena_start_pos", "targetname");
  start_pos = var_f342a872dffd84b0[0].origin;

  while(true) {
    if(boss.origin[2] < start_pos[2] - 500) {
      boss forceteleport(start_pos, self.angles);
    }

    wait 2;
  }
}

function private function_e4e3ee7973fee3af() {
  self notify(#"hash_ae98b084ca511aca");
  self endon(#"hash_ae98b084ca511aca");
  level.var_302bd0b94da202e7.entity endon(#"death");
  utility::flag_wait("playing_game_over_scene");
  level.var_302bd0b94da202e7.entity utility::function_32b24db3127bff40("head_back_ri", "attached");
  wait 0.5;
  utility::array_thread(level.players, &namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69);
  wait 0.5;
  utility::array_thread(level.players, &namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69);
  wait 0.5;
  utility::array_thread(level.players, &namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69);
  wait 0.5;
  utility::array_thread(level.players, &namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69);
  utility::flag_waitopen("playing_game_over_scene");
}

function private function_9c88dce09ac687e9(params) {
  if(getdvarint(@ "hash_20117777223356d5", 1) > 0) {
    return;
  }

  driver = vehicle_occupancy::get_driver(params.vehicle, 1);

  if(driver) {
    pbgpostfxbundlestart(driver, "sat_zm_firefly_boss_pluto_speed_effect");
    params.vehicle waittill(#"hash_7e2220d729fcacbd");
    pbgpostfxbundleend(driver, "sat_zm_firefly_boss_pluto_speed_effect");
  }
}

function function_50b049f619e75385() {
  level waittill(#"firefly_boss_intro_done");
  level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8s");
  wait 1.2;
  var_379f0fd057ff9fde = function_1b9aca015902dbdf();
  var_23678b38e8a299c4 = zm_vo::function_32e56f0c4eda487d(1);
  var_9926de9dbc4d8b63 = utility::array_random(var_23678b38e8a299c4);

  if(isDefined(var_379f0fd057ff9fde)) {
    var_379f0fd057ff9fde zm_vo::function_8c1a12974bd11f01(#"hash_d1ed33ab52220eab");
    return;
  }

  if(isDefined(var_9926de9dbc4d8b63)) {
    var_9926de9dbc4d8b63 zm_vo::function_8c1a12974bd11f01(#"hash_881b02ac889fcbfa");
    return;
  }

  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_fb14862dddae3c59");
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

function function_3bb3c775850bff59(params) {
  if(utility::percent_chance(100)) {
    level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8pd");
  }
}

function function_87a73669d70840cb(sparams) {
  self notify(#"hash_90a58eaa1935bc48");
  self endon(#"hash_90a58eaa1935bc48");
  self endon(#"death");
  var_abbebdb114e4f57f = sparams.phase;
  level utility::flag_set("vo_invulnerable_state_playing");
  wait 3;
  var_379f0fd057ff9fde = function_1b9aca015902dbdf();
  var_23678b38e8a299c4 = zm_vo::function_32e56f0c4eda487d(1);
  var_9926de9dbc4d8b63 = utility::array_random(var_23678b38e8a299c4);

  if(var_abbebdb114e4f57f == 1) {
    if(isDefined(var_379f0fd057ff9fde)) {
      var_379f0fd057ff9fde zm_vo::function_8c1a12974bd11f01(#"hash_3f45acb1585401ba");
    } else if(isDefined(var_9926de9dbc4d8b63)) {
      var_9926de9dbc4d8b63 zm_vo::function_8c1a12974bd11f01(#"hash_28a386ad87a8fb13");
    } else {
      level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_84bdcdefcb5c9433");
    }
  } else if(isDefined(var_379f0fd057ff9fde)) {
    var_379f0fd057ff9fde zm_vo::function_8c1a12974bd11f01(#"hash_3f45abb158540007");
  } else if(isDefined(var_9926de9dbc4d8b63)) {
    var_9926de9dbc4d8b63 zm_vo::function_8c1a12974bd11f01(#"hash_28a387ad87a8fcc6");
  } else {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_84bdceefcb5c95e6");
  }

  level utility::flag_clear("vo_invulnerable_state_playing");
}

function function_50d136e458aa9204(params) {
  if(isDefined(level.var_302bd0b94da202e7.entity)) {
    if(utility::percent_chance(100) && !level.var_e6cea7326a2579cc) {
      level thread function_6eaabbafc0677a7a();
      level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8sel");
    }
  }
}

function vo_launch_zombie_attack(params) {
  wait 1;

  if(isDefined(level.var_302bd0b94da202e7.entity)) {
    if(utility::percent_chance(100) && !level.var_14e2a0b03915aee7) {
      level thread function_8c4400db94b9a7ef();
      level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8sz");
    }
  }
}

function vo_ufo_attack(params) {
  if(isDefined(level.var_302bd0b94da202e7.entity)) {
    level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8vt");
  }
}

function vo_shadow_soul_beam_attack(params) {
  if(isDefined(level.var_302bd0b94da202e7.entity)) {
    if(utility::percent_chance(100) && !level.var_69d51e629d79676b) {
      level thread function_df06479aecfab669();
      level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8ssb");
    }
  }
}

function private function_8c4400db94b9a7ef() {
  level.var_302bd0b94da202e7.entity endon(#"death");
  level endon(#"playing_game_over_scene");
  level endon(#"firefly_boss_fight_complete");
  level.var_14e2a0b03915aee7 = 1;
  wait 10;
  level.var_14e2a0b03915aee7 = 0;
}

function private function_df06479aecfab669() {
  level.var_302bd0b94da202e7.entity endon(#"death");
  level endon(#"playing_game_over_scene");
  level endon(#"firefly_boss_fight_complete");
  level.var_69d51e629d79676b = 1;
  wait 10;
  level.var_69d51e629d79676b = 0;
}

function private function_6eaabbafc0677a7a() {
  level.var_302bd0b94da202e7.entity endon(#"death");
  level endon(#"playing_game_over_scene");
  level endon(#"firefly_boss_fight_complete");
  level.var_e6cea7326a2579cc = 1;
  wait 10;
  level.var_e6cea7326a2579cc = 0;
}

function function_768d3a0b57154613() {
  if(!isalive(level.var_302bd0b94da202e7.entity)) {
    var_79846b060bba737 = utility::spawn_model("tag_origin", level.var_302bd0b94da202e7.entity.origin, level.var_302bd0b94da202e7.entity.angles);
    var_79846b060bba737 dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8sd");
    var_79846b060bba737 delete();
    return;
  }

  level.var_302bd0b94da202e7.entity dialogue::say("dx_zm_ffmn_8fbf_ssff_ffm8sd");
}

function vo_boss_aetheric_energy_pickup(params) {
  if(!utility::flag("vo_invulnerable_state_playing") && !utility::flag("aetheric_energy_vo_played")) {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_c9e768eff27f3b7e");
    utility::flag_set("aetheric_energy_vo_played");
  }
}

function vo_boss_aetheric_energy_attack(params) {
  if(utility::percent_chance(20)) {
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_c9e776eff27f5348");
  }
}

function function_b967f2f55dce6301() {}

function private function_c86dafebefe9130e() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43>", "<dev string:x60>", &function_822c0448839cca3c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7a>", "<dev string:x8b>", &function_2545ca0f8453be1b);
  devgui::function_cd4e263c1f3018ae("<dev string:xa4>", "<dev string:xb8>", &function_c72cb6137e866d01);
  devgui::function_cd4e263c1f3018ae("<dev string:xd0>", "<dev string:xe6>", &function_c72cb6137e866d01);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x100>", "<dev string:x11b>", &function_f2374597596880c1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13e>", "<dev string:x157>", &function_930f7366d8f5306d);
  devgui::function_77df7fe7dd273e10();
}

function private function_822c0448839cca3c(params) {
  level thread function_5f0a50b61f3da74c();
  n_round = zm_utility::get_round_number();
  level.var_5b30c08562022091 = n_round;
  level.var_8bd966e8e0c1bbaa = 1;
  level thread start_boss_fight();
}

function function_2545ca0f8453be1b() {
  self notify(#"hash_c4171042fec2dc72");
  self endon(#"hash_c4171042fec2dc72");

  if(!isDefined(level.var_302bd0b94da202e7.entity)) {
    return;
  }

  level.var_302bd0b94da202e7.entity.health = 2;
  level.var_302bd0b94da202e7.entity dodamage(1, level.var_302bd0b94da202e7.entity.origin, level.players[0]);
}

function private function_c72cb6137e866d01(params) {
  if(!isDefined(level.var_302bd0b94da202e7.entity)) {
    return;
  }

  n_damage = int(params[0]);
  level.var_302bd0b94da202e7.entity dodamage(n_damage, level.var_302bd0b94da202e7.entity.origin, level.players[0]);
}

function private function_f2374597596880c1() {
  bot = undefined;

  foreach(player in level.players) {
    if(isbot(player)) {
      bot = player;
      break;
    }
  }

  if(!bot) {
    iprintlnbold("<dev string:x178>");
    return;
  }

  var_a3bed33e22cdc5aa = vectortoangles(level.var_302bd0b94da202e7.entity.origin - bot getEye());
  bot setplayerangles(var_a3bed33e22cdc5aa);
}

function private function_930f7366d8f5306d() {
  utility::flag_set("<dev string:x185>");
  wait 1;
  utility::flag_clear("<dev string:x185>");
}

# /