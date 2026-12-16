/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c1f17f235760ccc.gsc
**********************************************/

#using script_12c13822ade2c7b7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_boss_fight.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\crafting_table.gsc;
#using scripts\mp\interaction.gsc;
#using script_290c63919fb4afde;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_boss_fight_oubliette.gsc;
#using script_2bf5529af94c9a0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using script_359c9cda9983c8fc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_quest_fork_ee.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_44cd18225e55c2ac;
#using scripts\mp\arsenal.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\perk_machines.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rh_coffin.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_ww_quest.gsc;
#using script_54d7585f0a1791e6;
#using scripts\mp\zm\systems\zm_urchin.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6549c4611bbb9960;
#using script_657e27b4628aaf50;
#using scripts\mp\zm\systems\zm_barnacle.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_aether_shroud.gsc;
#using scripts\mp\common\equipment\blackhole_bomb.gsc;
#using scripts\mp\anim_scene.gsc;
#using script_69e82e1f2f6d8101;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_roar.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using script_fd54ba823d404ad;
#using scripts\asm\asm;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune;
#using scripts\common\ai\aitypes\zombie_neptune\zombie_neptune_metabones;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\hud_util;
#using scripts\common\metabone;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerlogic;

#namespace namespace_b3d6c82c7e157fb0;

function private autoexec __init__system__() {
  system::register(#"hash_37319ea15a27aaac", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  level.var_337c966e1e2f1525 = spawnStruct();
  level callback::add("doorbuy_opened", &function_39ab8067272e37cd);
}

function private post_main() {
  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  scene::add_scene_func("t10_cin_zm_vig_plr_dth_phobos_01", &function_8ffd4d1801274cd3, "callback_play");
  scene::add_scene_func("cin_t10_zm_vig_player_dth_keep_boss", &function_8ffd4d1801274cd3, "callback_play");
  scene::add_scene_func("sat_cin_zm_vig_player_dth_neptune", &function_8ffd4d1801274cd3, "callback_play");
  scene::add_scene_func("sat_cin_zm_vig_player_dth_neptune", &function_8854f7023073f1db, "callback_play");
  level utility::flag_wait("zm_sat_scarab_br_cs_completed");
  level.var_337c966e1e2f1525.s_pap = utility::getStruct("br_pap");
  level.var_337c966e1e2f1525.boss_spawn = utility::getStruct("br_boss_spawn");
  level.var_337c966e1e2f1525.settings = getscriptbundle("zombiebraisettings:settings_zombie_br");
  level.var_337c966e1e2f1525.var_4def85738bdd9da6 = throttle::throttle_initialize("br_zombies", 1, level.framedurationseconds ?? 0.1);
  level.var_337c966e1e2f1525.bosses = [];
  level.var_337c966e1e2f1525.var_be82617e5e8087bd = [];
  level.var_337c966e1e2f1525.var_904c2867d6cac222 = utility::spawn_model("tag_origin", level.var_337c966e1e2f1525.boss_spawn.origin);
  level._effect["firefly_vehicle_teleport_in"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_show");
  level._effect["firefly_vehicle_teleport_out"] = loadfxasset("vfx_sat_levels_zm_firefly_vehicle_teleport_out");
  level._effect["spawn_smoke"] = loadfxasset("vfx_iw9_equip_smoke_bomb_explo");
  level._effect["red_smoke"] = loadfxasset("vfx_sat_zm_firefly_mq_chem_smoke_red_loop");
  level._effect["black_hole"] = loadfxasset("vfx_t10_gameplay_zm_zmb_blackhole_looping");
  level._effect["toy_trail"] = loadfxasset("vfx_sat_levels_zm_scarab_super_ee_phobos_tiny_glow");
  level.var_337c966e1e2f1525.fog = spawnscriptable("sat_zm_scarab_rh_fog", level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, -100));
  function_186493ff4d104600();

  function_5725ba6fcdad11e9();
}

function private function_39ab8067272e37cd(params) {
  if(params.door.targetname == "doorbuy_safehouse_bedroom_1") {
    level callback::remove("doorbuy_opened", &function_39ab8067272e37cd);
    level thread function_63f59beeff9da1f3();
  }
}

function function_63f59beeff9da1f3() {
  var_209ed49971299121 = utility::getStruct("scarab_br_box", "targetname");
  level.var_337c966e1e2f1525.var_73c2de41283f9f09 = interaction::register_interact(var_209ed49971299121.origin, 70, &function_9f4ec4231c0a7ffc);
  level.var_337c966e1e2f1525.var_73c2de41283f9f09 setusepriority(-5);
  level.var_337c966e1e2f1525.var_73c2de41283f9f09 setusefov(100);
  level.var_337c966e1e2f1525.var_73c2de41283f9f09 sethintonobstruction("show");
}

function private function_ec66bfee20ad9a0c(interact, player) {
  if(!player.interactions_disabled && !utility::flag("start_br_vote") && player.var_a10da01c9aea8bf2) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_RH/BOX_INTERACT", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_9f4ec4231c0a7ffc(player) {
  if(!player.var_3815d538690d2f23 && !level utility::flag("rh_to_pic") && (player.var_fcb89b0f4082ab.size < 6 || !isDefined(player.var_fcb89b0f4082ab))) {
    if(player.var_fcb89b0f4082ab.size == 0 || !isDefined(player.var_fcb89b0f4082ab) && !player utility::ent_flag("vo_0_toys")) {
      player utility::ent_flag_set("vo_0_toys");
      level thread overlord::playconversation(#"hash_8e48e026baa17249", [player]);
      return;
    }

    if(player.var_fcb89b0f4082ab.size > 0 && player.var_fcb89b0f4082ab.size <= 2 && !player utility::ent_flag("vo_12_toys")) {
      player utility::ent_flag_set("vo_12_toys");
      level thread overlord::playconversation(#"hash_23c625735b2d706e", [player]);
      return;
    }

    if(player.var_fcb89b0f4082ab.size > 2 && player.var_fcb89b0f4082ab.size <= 4 && !player utility::ent_flag("vo_34_toys")) {
      player utility::ent_flag_set("vo_34_toys");
      level thread overlord::playconversation(#"hash_6695edf45aaa8ec6", [player]);
      return;
    }

    if(player.var_fcb89b0f4082ab.size == 5 && !player utility::ent_flag("vo_5_toys")) {
      player utility::ent_flag_set("vo_5_toys");
      level thread overlord::playconversation(#"hash_e08584b919ae31b4", [player]);
    }

    return;
  } else if(level utility::flag("rh_to_pic") && !player utility::ent_flag("rh_toy_placed") && !player.var_3815d538690d2f23 && !level utility::flag("rh_toy_placed_all_players")) {
    level utility::flag_set("rh_toy_placed_all_players");

    foreach(player in level.players) {
      if(level utility::flag("rh_to_pic") && !player utility::ent_flag("rh_toy_placed") && !player.var_3815d538690d2f23) {
        s_loc = namespace_6fdd3441d03510fe::function_1a46198dffca67a3("6");
        var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
        var_955933aa93471359 = spawnscriptable(%"hash_477b41eb17a3aa26", s_loc.origin, s_loc.angles, undefined, var_7c170ceae0649b57);

        if(player.var_fcb89b0f4082ab) {
          player.var_fcb89b0f4082ab[player.var_fcb89b0f4082ab.size] = var_955933aa93471359;
        }

        player utility::ent_flag_set("rh_toy_placed");
        event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);

        if(isDefined(player.var_fcb89b0f4082ab) && player.var_fcb89b0f4082ab.size >= 6) {
          level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_8f4de46115e0d713", [player]);
          player.var_a10da01c9aea8bf2 = 1;
          level thread overlord::playconversation(#"hash_4705a9a4f9148998", [player]);

          foreach(toy in player.var_fcb89b0f4082ab) {
            toy utility::function_7c10ea82c1e305b8("glow", "on");
          }

          player.var_3815d538690d2f23 = 1;
        }
      }
    }

    return;
  }

  if(level utility::flag("rh_trial_active") || level utility::flag("black_room_in_use")) {
    return;
  }

  if(level utility::flag("start_br_vote")) {
    return;
  }

  if(!player.var_a10da01c9aea8bf2) {
    iprintlnbold("see achievement failed");
    return;
  }

  iprintlnbold("br initiated. Boss loading");
  level utility::flag_set("start_br_vote");
  playworldsound(self.origin, #"hash_554587d46f1d7446");

  if(!istrue(level.var_337c966e1e2f1525.var_2a0dfb2aabbd663a)) {
    level.var_337c966e1e2f1525.var_2a0dfb2aabbd663a = 1;
    level overlord::playconversation(#"hash_a3653736c2b3108e");
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
  var_3faf858e79cd17bb.description = &"zm_hud/start_final_encounter";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

  if(!b_passed) {
    level utility::flag_clear("start_br_vote");
    return;
  }

  level utility::flag_clear("start_br_vote");

  if(b_passed) {
    level val::set("boss_fight", "task_logic_activate", 0);
    assert(!isDefined(level.var_23378cc637cedbd7));
    level.var_23378cc637cedbd7 = &function_cc6aa300dcc2336f;
    level.var_865fa84b8f7cc220 = 1;
    level notify(#"perk_purchased");
    level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 1, 1, undefined, 1, undefined, 1);
    level overlord::function_e155a19c69aed191();

    if(game_utility::function_d68874417f3eea5c()) {
      foreach(player in level.players) {
        if(player.var_3c6c5d22d924de00) {
          player namespace_4c64e8bb2b1438de::function_72a8e3b2588248bb();
        }
      }

      level thread function_aac703de235c8c67();
    }

    function_e5abdd9a2b17158b();
    function_32938106712e2b72(1);
    function_7609962a351a5650(function_d8c6376f8e6f1914(0), 1);
    zm_vo::function_c0b0828d1107c141();
    level callback::add(#"player_spawned", &function_e760a10876977e59);
    function_73d177a0b42c3418();
  }
}

function function_cc6aa300dcc2336f(bgb) {
  if(bgb == "round_off") {
    return false;
  }

  return true;
}

function function_aac703de235c8c67() {
  level namespace_c4ffb30e278ebec8::function_8603fa8bc8d11175();
  level utility::waittill_any_timeout(3, "relics_deactivated");
}

function private function_e760a10876977e59(params) {
  var_43747d0d59c49190 = utility::getStructArray("br_warp_loc");
  start_struct = var_43747d0d59c49190[self getentitynumber()];

  if(isalive(self) && self.sessionstate != "spectator") {
    self dontinterpolate();
    self setOrigin(start_struct.origin);
    self setplayerangles(start_struct.angles);
  }

  if(isalive(level.var_337c966e1e2f1525.bosses["phobos"])) {
    namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_phobos_healthbar", level.var_337c966e1e2f1525.bosses["phobos"]);
    return;
  }

  if(isalive(level.var_337c966e1e2f1525.bosses["triton"])) {
    namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_triton_healthbar", level.var_337c966e1e2f1525.bosses["triton"]);
    return;
  }

  if(isalive(level.var_337c966e1e2f1525.bosses["neptune"])) {
    namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_neptune_healthbar_3", level.var_337c966e1e2f1525.bosses["neptune"]);
  }
}

function private function_e5abdd9a2b17158b(param) {
  level utility::flag_set("scarab_br_started");

  if(level.var_337c966e1e2f1525.var_73c2de41283f9f09) {
    level.var_337c966e1e2f1525.var_73c2de41283f9f09 delete();
  }

  zm_utility::open_sesame();
  zm_quest::quit_quest(#"hash_fbb52a4fe83b2f5c");
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena_ff", 1);

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    zm_round_logic::function_895fdc21ab019efe();
  }

  zm_round_spawning::function_b1aacaee86092345(1, "scarab_br_pause_spawning");

  if(isDefined(level.var_337c966e1e2f1525.s_pap.var_370acb837a3a86c3)) {
    level.var_337c966e1e2f1525.s_pap.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("collision", "on");
  }

  level.var_654073823a58b613 = &function_cde1a241e03f804c;
  level.var_9075568a1189c7c9 = 1;
  var_7ca6202a92bb2679 = utility::getStructArray("br_warp_loc");

  if(isDefined(param[0])) {
    foreach(i, player in level.players) {
      if(isalive(player) && player.sessionstate != "spectator") {
        player dontinterpolate();
        player setOrigin(var_7ca6202a92bb2679[i].origin);
        player setplayerangles(var_7ca6202a92bb2679[i].angles);
      }
    }

    wait 1;

    switch (param[0]) {
      case #"hash_e98f347639715156":
        function_d6d3d30b71e42adc();
        break;
      case #"hash_8a217742296d8fd7":
        function_7a9d37c103097d49();
        break;
      case #"hash_498e81a4e20295dd":
        function_6a2d2281ff899d0f();
        break;
      case #"hash_18f5abac5fab9592":
        function_752b99c3bd86b36c();
        break;
      case #"hash_e3be83eb7c4af0da":
        function_e132eb62769ba7d8();
        break;
    }

    return;
  }

  for(i = 0; i < level.players.size; i++) {
    var_7ca6202a92bb2679[i].target = "br_warp_loc";

    if(level.players[i] utility::ent_flag("consume_fruit_scene_in_prog") || level.players[i] utility::ent_flag("WW_PLAYER_IN_A_P_SPACE")) {
      level.players[i] utility::function_adae3a467e19ce3("consume_fruit_scene_in_prog");
      level namespace_8f94bbbfcba5eeaf::function_d5ddbca43097a0ff(utility::getStructArray("sh_tp_spec")[i]);
    }

    level thread zm_fasttravel::function_cbb08198e7c84adf(var_7ca6202a92bb2679[i], level.players[i]);
    level.players[i] thread revive_player();
  }
}

function private function_cde1a241e03f804c(var_be866219ba036c6, var_77fc4ed806f5cac9, var_51c533560222849c, var_9e41dd30435985b7) {
  if(self.oubliette.var_c858d5cbff6ce7a) {
    return {
      #angles: self.angles, #origin: self.var_7ab4c9acb317c405
    };
  }

  zone_name = isalive(level.var_337c966e1e2f1525.bosses["weyward"]) ? "zone_boss_arena" : "zone_boss_arena_ff";
  var_8b3e3d4082f46120 = zone_manager::function_9dd25e9fb0ecd45b(zone_name);
  return var_8b3e3d4082f46120[0].var_f448a26cf56f4a2a[self getentitynumber()];
}

function private function_73d177a0b42c3418() {
  function_5a405106c413a407();
  function_d6d3d30b71e42adc();
  utility::flag_wait("phobos_killed");
  function_b55900a1d64fdc0e();
  function_7a9d37c103097d49();
  utility::flag_wait("triton_killed");
  function_25b97b4fb017d49();
  function_6a2d2281ff899d0f();
  utility::flag_wait("derby_complete");
  function_d28a0c86c187a0a0();
  function_752b99c3bd86b36c();
  utility::flag_wait("neptune_killed");
  function_382e2512b36f219b();
  function_e132eb62769ba7d8();
  utility::flag_wait("weyward_killed");
  function_7d318be4d3c5922f();
}

function private function_32938106712e2b72(var_789050cb1e1278b) {
  foreach(player in level.players) {
    if(player) {
      player function_d88e8eab88c50c13(var_789050cb1e1278b);
    }
  }
}

function private function_5a405106c413a407() {
  foreach(player in level.players) {
    player setsoundsubmix("sat_zm_scarab_boss");
    level.var_337c966e1e2f1525.var_be82617e5e8087bd = arraycombineunique(level.var_337c966e1e2f1525.var_be82617e5e8087bd, [player]);
  }

  level musicbank_utility::function_683e33ddcb824d18(#"round_start");
  level musicbank_utility::function_683e33ddcb824d18(#"round_end");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_403503ba08cd26d8");
  wait 7;
  level overlord::playconversation(#"hash_403503ba08cd26d8");
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_80c3cd2db6e7cf63");
  wait 5;
  level thread overlord::playconversation(#"hash_bdf7966695cebfb7");
  function_2825d0df42c30f36("sat_zm_phobos_tiny", utility::getfx("spawn_smoke"), 3);
  function_c017a0f260399745(0);
}

function private function_d8c6376f8e6f1914(var_ce598cde49da358) {
  if(var_ce598cde49da358) {
    return utility::getStruct("scarab_boss_spawn_pos").origin;
  }

  return level.var_337c966e1e2f1525.boss_spawn.origin;
}

function private function_7609962a351a5650(origin, DRAW) {
  var_18e665d90717fef3 = getentitylessscriptablearray(undefined, undefined, origin, 3000);
  state = DRAW ? "active_force_top" : "idle";

  foreach(scriptable in var_18e665d90717fef3) {
    if(scriptable && scriptable.type == "sat_zm_ammo_cache") {
      scriptable utility::function_32b24db3127bff40("icon", state);
    }
  }
}

function private function_d6d3d30b71e42adc() {
  if(isalive(level.var_337c966e1e2f1525.bosses["phobos"])) {
    return;
  }

  setDvar(@ "hash_24afcfc731250b7c", 0);
  level.var_9c0d12c8f8edeb3d = "t10_cin_zm_vig_plr_dth_phobos_01";
  level.var_528647642745abab = utility::getStruct("phobos_game_over_scene");
  level.var_18f5b73acb7c11b8 = level.var_337c966e1e2f1525.boss_spawn.origin;
  level.var_337c966e1e2f1525.bosses["phobos"] = agent_manager::spawn_agent("sat_spawner_zombie_phobos_zm", level.var_337c966e1e2f1525.boss_spawn.origin, level.var_337c966e1e2f1525.boss_spawn.angles, zm_utility::function_bd2c15d9f0354e97());
  level.var_337c966e1e2f1525.bosses["phobos"] namespace_2823e49aa0908abb::function_9f1707d1a108b8e4((27840, -27411, 2162), 900);
  level.var_337c966e1e2f1525.bosses["phobos"] callback::add("on_zombie_ai_killed", &function_319113490768e031);
  level.var_337c966e1e2f1525.bosses["phobos"] namespace_ca9978cebbb3215f::function_4e28392984a29ec();
  level.var_337c966e1e2f1525.bosses["phobos"].var_6cd3687f6622091c = "j_spine2";
  level.var_337c966e1e2f1525.bosses["phobos"].var_3ba3e94c66925be3 = 1;
  level.var_337c966e1e2f1525.bosses["phobos"].var_f1071446c95d413b = 76.5;
  level.var_337c966e1e2f1525.bosses["phobos"].targetname = "topaz_boss";
  level.var_337c966e1e2f1525.bosses["phobos"].var_1f6335e27ced5dca = 1;
  level.var_405b4ed476bec54e = 1;
  level callback::add("phobos_enraged_start_vo", &function_dc6b3310eff3140d);
  level callback::add(#"hash_3f722221fa539420", &function_70b60360aa6b07e1);
  level callback::add("phobos_puke_vo", &function_983cfedb6e16ea6b);
  level.var_337c966e1e2f1525.bosses["phobos"].maxhealth = level.var_337c966e1e2f1525.bosses["phobos"].maxhealth * 0.7;
  thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_572dd901748bc6e3, level.var_337c966e1e2f1525.bosses["phobos"]);
  level.var_337c966e1e2f1525.bosses["phobos"] thread function_4f82b2657e6799af(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, -80), 1500, 0.5);
  level.var_337c966e1e2f1525.bosses["phobos"] thread function_25ab54d73644285a();
  level.var_337c966e1e2f1525.bosses["phobos"] zombie_utils::function_dfae6a5bd222c586(&function_bba281ef7db07f20);
  level.var_337c966e1e2f1525.bosses["phobos"]._blackboard.var_a0ac2be830791eca = 0;
  level.var_337c966e1e2f1525.bosses["phobos"].var_2700f357dda9c693 = [ &function_86dd5087d65fac3a];
  level.var_337c966e1e2f1525.bosses["phobos"] thread function_d796cd735f489bc6();
  level.var_337c966e1e2f1525.bosses["phobos"] thread function_ebed624ed16f1dbe();
  level.var_337c966e1e2f1525.bosses["phobos"] thread function_9fe0a4916e2055af();
  level.var_337c966e1e2f1525.bosses["phobos"] thread function_4b88f1b817e7413b();

  foreach(player in level.players) {
    player thread function_2c304a70062bd0d6();
    player thread function_a2245f58e9c33324();
  }
}

function private function_2c304a70062bd0d6() {
  self endon(#"disconnect");
  level endon(#"phobos_killed");

  while(true) {
    self waittill(#"missile_fire", missile, objweapon);

    if(!objweapon hasattachment("sat_ammo_crossbow_bolt_explode")) {
      continue;
    }

    missile childthread function_7dca0036c388f1a1(objweapon);
  }
}

function private function_7dca0036c388f1a1(objweapon) {
  self waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(stuckto != level.var_337c966e1e2f1525.bosses["phobos"]) {
    return;
  }

  var_1022800c259a6dca = "sat_sl_crossbow_explosive_bolt_mp";

  if(objweapon hasattachment("sat_zm_sl_crossbow_pack")) {
    var_1022800c259a6dca = "sat_sl_crossbow_explosive_bolt_pap";
  } else if(objweapon hasattachment("sat_zm_sl_crossbow_pack4")) {
    var_1022800c259a6dca = "sat_sl_crossbow_explosive_bolt_pap4";
  }

  explosionradius = getgrenadedamageradius(var_1022800c259a6dca);
  explosionposition = position + normal;
  attacker = getmissileowner(self);
  wait getgrenadefusetime(var_1022800c259a6dca) / 1000;
  phobos = level.var_337c966e1e2f1525.bosses["phobos"];

  if(isalive(phobos) && distancesquared(explosionposition, phobos.origin) > squared(explosionradius)) {
    phobos dodamage(weapongetdamagemax(objweapon, 0), explosionposition, attacker, attacker, "MOD_EXPLOSIVE", objweapon.basename);
  }
}

function private function_a2245f58e9c33324() {
  self endon(#"disconnect");
  level endon(#"phobos_killed");

  while(true) {
    self waittill(#"grenade_fire", grenade, objweapon);

    if(!issubstr(weapon::getweaponrootname(objweapon), "semtex")) {
      continue;
    }

    grenade childthread function_90d19309f62704b3(self, objweapon);
  }
}

function private function_90d19309f62704b3(player, objweapon) {
  level endon(#"phobos_killed");
  self waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(stuckto != level.var_337c966e1e2f1525.bosses["phobos"]) {
    return;
  }

  explosionradius = getgrenadedamageradius(objweapon);
  attacker = getmissileowner(self);
  self waittill(#"explode", explosionposition);
  phobos = level.var_337c966e1e2f1525.bosses["phobos"];

  if(isalive(phobos) && distancesquared(explosionposition, phobos.origin) > squared(explosionradius)) {
    phobos dodamage(weapongetdamagemax(objweapon, 0), explosionposition, attacker, self, "MOD_EXPLOSIVE", objweapon.basename);
  }
}

function private function_4b88f1b817e7413b() {
  self endon(#"death");

  while(true) {
    self waittill(#"phobos_step");
    self playsoundonmovingent("fly_ai_phobos_step_walk_default");
  }
}

function private function_86dd5087d65fac3a(params) {
  var_28dc1e2b877264a3 = 800;
  var_7e7092c99f8aa9ba = -12000;
  var_aab4f023f549dee7 = 0.95;
  var_3e64cf06c401fc45 = utility::drop_to_ground(self.origin, var_28dc1e2b877264a3, var_7e7092c99f8aa9ba, undefined, trace::create_solid_ai_contents(1), [self], 1);
  var_84dd7b9785298b67 = var_3e64cf06c401fc45[1];
  var_3d21eec29b566ffb = (0, 0, 1);

  if(var_84dd7b9785298b67 && vectordot(var_84dd7b9785298b67, var_3d21eec29b566ffb) < var_aab4f023f549dee7) {
    return false;
  } else {
    var_3e64cf06c401fc45 = utility::drop_to_ground(params.var_ed4f9e6b5701c53f, var_28dc1e2b877264a3, var_7e7092c99f8aa9ba, undefined, trace::create_solid_ai_contents(1), [self], 1);
    var_11920dd640b95ea8 = var_3e64cf06c401fc45[1];

    if(var_11920dd640b95ea8 && vectordot(var_11920dd640b95ea8, var_3d21eec29b566ffb) < var_aab4f023f549dee7) {
      return false;
    }
  }

  return true;
}

function private function_d796cd735f489bc6() {
  self endon(#"death");
  var_d43f99bb0a1adaa0 = 90;
  var_d78183d185e367ae = 0.1;
  var_e832a954070d6d6d = 1;

  while(true) {
    self waittill(#"leap_attack_end");
    wait var_d78183d185e367ae;
    var_bca699d7edd0aa69 = gettime();

    while(!utility::time_has_passed(var_bca699d7edd0aa69, var_e832a954070d6d6d)) {
      var_c1d267c4624f01e6 = getclosestpointonnavmesh(self.origin);

      if(var_c1d267c4624f01e6 && (abs(var_c1d267c4624f01e6[2] - self.origin[2]) > var_d43f99bb0a1adaa0 || !ispointonnavmesh(self.origin))) {
        ground_pos = utility::drop_to_ground(var_c1d267c4624f01e6, 500);
        self forceteleport(ground_pos);
        return;
      }

      waitframe();
    }
  }
}

function private function_ebed624ed16f1dbe() {
  self endon(#"death");
  level endon(#"game_ended");
  var_25b9324b5d419aee = 1;
  var_20c318139ace7244 = 1024;
  var_d341fcd6f0b1d556 = 150;

  while(true) {
    utility::waittill_any("bmeleeended", "leap_attack_end");
    var_90561ac11998236b = self.origin;
    var_ae711f66de9a0dad = gettime();

    while(!utility::time_has_passed(var_ae711f66de9a0dad, var_25b9324b5d419aee)) {
      if(!function_a7dd84791ae7a451(var_90561ac11998236b, var_20c318139ace7244)) {
        break;
      }

      waitframe();
    }

    if(!function_a7dd84791ae7a451(var_90561ac11998236b, var_20c318139ace7244)) {
      continue;
    }

    var_b718a4324486dcc = self.origin - anglesToForward(self.angles) * var_d341fcd6f0b1d556;
    var_acefecea26e4c38d = getclosestpointonnavmesh(var_b718a4324486dcc, self, 0, 1, 1);

    if(var_acefecea26e4c38d && distancesquared(var_acefecea26e4c38d, self.origin) > 0) {
      self forceteleport(var_acefecea26e4c38d, self.angles, 3000);
    }
  }
}

function private function_9fe0a4916e2055af() {
  self endon(#"death");
  level endon(#"game_ended");
  var_11206bbc4de6b70b = 1;
  var_17b1fabfe503b562 = 2;
  var_2fc546e680b1fba7 = squared(50);
  var_f2dbce8992a82b43 = squared(128);
  var_343e63feb587740b = 12;

  while(true) {
    if(self.var_698903750734c086 && (distancesquared(self.origin, level.var_18f5b73acb7c11b8) <= var_f2dbce8992a82b43 || utility::time_has_passed(self.var_850bc9951dcb1792, var_343e63feb587740b))) {
      self clearpath();
      self clearbtgoal(2);
      self.var_698903750734c086 = 0;
      self.var_850bc9951dcb1792 = undefined;
      continue;
    }

    while(!self.var_698903750734c086 && (asm::asm_getcurrentstatename(self.asmname) != "idle" || distancesquared(self.origin, level.var_18f5b73acb7c11b8) <= var_f2dbce8992a82b43)) {
      wait var_11206bbc4de6b70b;
    }

    var_90561ac11998236b = self.origin;
    var_ae711f66de9a0dad = gettime();

    while(asm::asm_getcurrentstatename(self.asmname) == "idle" && distancesquared(self.origin, var_90561ac11998236b) <= var_2fc546e680b1fba7) {
      if(utility::time_has_passed(var_ae711f66de9a0dad, var_17b1fabfe503b562)) {
        self clearpath();
        self clearbtgoal(2);
        waitframe();
        self setbtgoalpos(2, level.var_18f5b73acb7c11b8);
        self.var_2888d9b4e47619e8 = 0;
        self.var_698903750734c086 = 1;
        self.var_850bc9951dcb1792 = gettime();
        break;
      }

      waitframe();
    }

    waitframe();
  }
}

function private function_a7dd84791ae7a451(var_90561ac11998236b, var_2a11758efa62fc07) {
  return self.var_c78b2c94679211a5 && self pathdisttogoal() <= 0 && asm::asm_getcurrentstatename(self.asmname) == "idle" && distancesquared(self.origin, var_90561ac11998236b) <= var_2a11758efa62fc07;
}

function private function_4f82b2657e6799af(center_point, radius, var_803ea8d304e3f41e) {
  level endon(#"game_ended");
  wait 10;
  level.var_337c966e1e2f1525.fog setscriptablepartstate("vfx", "phobos_fade_in");
  wait 5;

  while(isalive(self)) {
    foreach(player in level.players) {
      if(distance2dsquared(player.origin, center_point) > radius * radius) {
        player dodamage(10, player.origin, self);
      }
    }

    wait var_803ea8d304e3f41e;
  }

  level.var_337c966e1e2f1525.fog setscriptablepartstate("vfx", "phobos_fade_out");
}

function private function_dc6b3310eff3140d(params) {
  level callback::remove("phobos_enraged_start_vo", &function_dc6b3310eff3140d);
  level overlord::playconversation(hashcat(#"hash_88be9c813f21efa5", randomintrange(1, 4)));
}

function private function_70b60360aa6b07e1(params) {
  if(params.var_348c69fddae40dc6 == #"hash_d34e1eadd49e5a21") {
    level callback::remove(#"hash_3f722221fa539420", &function_70b60360aa6b07e1);
    level overlord::playconversation(#"hash_2439a0262bb82809");
  }
}

function private function_983cfedb6e16ea6b(params) {
  if(!level callback::exists(#"player_damaged", &function_f0064ae19ddf86b2)) {
    level callback::add(#"player_damaged", &function_f0064ae19ddf86b2);
  }

  wait 2;

  if(level callback::exists(#"player_damaged", &function_f0064ae19ddf86b2)) {
    level callback::remove(#"player_damaged", &function_f0064ae19ddf86b2);
  }
}

function private function_f0064ae19ddf86b2(params) {
  if(params.objweapon.basename == "sat_zombie_phobos_spit_mp" && !level zm_vo::function_3bfffce632543338("phobos_puke_vo_cooldown")) {
    level callback::remove(#"player_damaged", &function_f0064ae19ddf86b2);
    level overlord::playconversation(hashcat(#"hash_77bdbc665cedbf1a", randomintrange(1, 4)));
    level zm_vo::function_444fab735389cd10("phobos_puke_vo_cooldown", 45000);
  }
}

function private function_319113490768e031(params) {
  level.var_337c966e1e2f1525.bosses["phobos"] callback::remove("on_zombie_ai_killed", &function_319113490768e031);
  level callback::remove("phobos_enraged_start_vo", &function_dc6b3310eff3140d);
  level callback::remove(#"hash_3f722221fa539420", &function_70b60360aa6b07e1);
  level callback::remove("phobos_puke_vo", &function_983cfedb6e16ea6b);
  self.var_f744e8be8b657e6e = function_5713d46873b29625(self.var_f744e8be8b657e6e);

  foreach(Gas in self.var_f744e8be8b657e6e) {
    Gas freescriptable();
  }

  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");
  function_b9322c9b70c37b0c();
  wait 5;
  level overlord::playconversation(#"hash_9d38c059c49c79cb", undefined, undefined, 1);
  utility::flag_set("phobos_killed");
}

function private function_b55900a1d64fdc0e() {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");

  foreach(player in level.players) {
    player thread revive_player();
  }

  function_1786f8f2f7e852f3();
  function_c017a0f260399745(1);
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 1);
  setomnvarforallclients("ui_zm_echo_portal_time", gettime() + 61000);
  setomnvarforallclients("ui_zm_echo_portal_timer_string_index", getlocstringindex(&"ZM_SAT_RH/INTERMISSION"));
  wait 51;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_80c3ce2db6e7d116");
  wait 10;
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 0);
  level thread overlord::playconversation(#"hash_8f2023caf2b1981a");
  function_2825d0df42c30f36("sat_zm_triton_gtoy", utility::getfx("spawn_smoke"), 4);
  function_c017a0f260399745(0);
}

function private function_7a9d37c103097d49() {
  if(isalive(level.var_337c966e1e2f1525.bosses["triton"])) {
    return;
  }

  level.var_9c0d12c8f8edeb3d = "cin_t10_zm_vig_player_dth_keep_boss";
  level.var_528647642745abab = utility::getStruct("triton_game_over_scene");
  level.var_337c966e1e2f1525.bosses["triton"] = agent_manager::spawn_agent("t10_spawner_zombie_triton", level.var_337c966e1e2f1525.boss_spawn.origin, level.var_337c966e1e2f1525.boss_spawn.angles, zm_utility::function_bd2c15d9f0354e97());
  level.var_337c966e1e2f1525.bosses["triton"].targetname = "triton_boss";
  level.var_337c966e1e2f1525.bosses["triton"].var_1f6335e27ced5dca = 1;
  level.var_337c966e1e2f1525.bosses["triton"].var_13518fb33ec73cc = 30;
  level.var_337c966e1e2f1525.bosses["triton"]._blackboard.var_6a8c50efac75caa1 = 550;
  level.var_337c966e1e2f1525.bosses["triton"] function_786bb6aa1b76c7ee("minDistToLeapSlam", 200);
  level.var_337c966e1e2f1525.bosses["triton"] function_786bb6aa1b76c7ee("triton_do_patrol", 1);
  level.var_337c966e1e2f1525.bosses["triton"] namespace_f0563419ebc8af00::function_ff06e192a26019b5(200);
  level.var_337c966e1e2f1525.bosses["triton"] namespace_f0563419ebc8af00::function_3f0c524db0f497b7(500);
  level.var_337c966e1e2f1525.bosses["triton"] namespace_f0563419ebc8af00::function_7916ffd3fae5d8f(300);
  level.var_337c966e1e2f1525.bosses["triton"] namespace_f0563419ebc8af00::function_a10b3f1036dd7569();
  level.var_337c966e1e2f1525.bosses["triton"] setnavlayer("zombie_xlarge_wide");
  level.var_337c966e1e2f1525.bosses["triton"] callback::add("on_zombie_ai_killed", &function_7c5834affbfbd73e);
  metabone::function_cd947f1a3391c065("zombie_triton", &function_c6b5edfa664d8da0);

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_triton_healthbar", level.var_337c966e1e2f1525.bosses["triton"]);
  }

  level.var_337c966e1e2f1525.var_614b799eefbe7c74 = [];

  for(i = 0; i < 10; i++) {
    level.var_337c966e1e2f1525.var_c8b27330f942268[i] = i;
  }

  arrayrandomize(level.var_337c966e1e2f1525.var_c8b27330f942268);
  thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_71b7c2a0006848a, level.var_337c966e1e2f1525.bosses["triton"]);

  if(getdvarint(@ "hash_c85f27db6ee0d95e", 0)) {
    level.var_337c966e1e2f1525.bosses["triton"] thread function_4f82b2657e6799af(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, -80), 1500, 0.5);
  }

  level.var_337c966e1e2f1525.bosses["triton"] val::set("zombie_triton_br", "death", 0);
  level.var_337c966e1e2f1525.bosses["triton"] zombie_utils::function_dfae6a5bd222c586(&function_398ddf52ff57ea23);
  level.var_337c966e1e2f1525.bosses["triton"].var_e30ba852102cf5a0 = 1;
  level.var_337c966e1e2f1525.bosses["triton"].var_ff2326171cc4c2d = &function_12f4b45f101b4bda;
  level.var_337c966e1e2f1525.bosses["triton"] function_956e68058316fde2();
  level.var_337c966e1e2f1525.bosses["triton"] callback::add("on_zombie_ai_killed", &function_996601bc1aaabe85);
}

function private function_996601bc1aaabe85(params) {
  var_f5b36fc50a58a5bf = getarraykeys(self.var_d609e53af6fe370f);

  foreach(var_1b23e8e2cb45ba36 in var_f5b36fc50a58a5bf) {
    if(self.var_d609e53af6fe370f[var_1b23e8e2cb45ba36]) {
      self.var_d609e53af6fe370f[var_1b23e8e2cb45ba36] delete();
    }
  }

  self.var_d609e53af6fe370f = undefined;
}

function private function_956e68058316fde2() {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "triton_movement_speed", 1000);
  namespace_3f0963034c4f6bb2::function_3ece4fadd14643a9(9);
  namespace_542b7811a2d11014::function_c27e62fd83d783a0(7);
}

function private function_12f4b45f101b4bda(var_b1d6b55ebe9b5978) {
  var_b1d6b55ebe9b5978 endon(#"hash_f9b16b9a03ce09cd");
  var_b1d6b55ebe9b5978 childthread delay_endon("death");
  wait 0.5;
  var_530c5f529d36fbbb = getdvarfloat(@ "hash_be163b21db15ac7f", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a4b9402108e1bf0b ?? 160);
  var_cc682460b6c05565 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c95d2bb263e931f5;
  var_c3c9f29969d5d817 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f8f70a51a69e2cf4;

  if(isDefined(var_b1d6b55ebe9b5978)) {
    var_4eff8aa729ab67c0 = anglestoright(var_b1d6b55ebe9b5978.angles);

    while(true) {
      var_cc776669e934c5c1 = var_b1d6b55ebe9b5978 getcentroid();
      trace_result = trace::capsule_get_closest_point(var_cc776669e934c5c1, 30, 60, undefined, 0, [self, var_b1d6b55ebe9b5978], trace::create_solid_ai_contents());

      if(trace_result["hittype"] == "hittype_world") {
        var_cdd779c976c1cffb = var_b1d6b55ebe9b5978.origin;
        var_b1d6b55ebe9b5978 function_9478b01de03f42c5();
        var_b1d6b55ebe9b5978 delete();
        var_1a919f72f736d773 = utility::drop_to_ground(var_cc776669e934c5c1, 100);

        if(distancesquared(var_cc776669e934c5c1, var_1a919f72f736d773) < squared(60)) {
          impactorigin = var_1a919f72f736d773;
          impactangles = (0, 0, 1);
        } else {
          impactorigin = var_cdd779c976c1cffb;
          var_70e80b53e1b1f756 = vectorcross((0, 0, 1), trace_result["normal"] * -1);
          var_b4dbbe29267fdf4d = vectorcross(trace_result["normal"] * -1, var_70e80b53e1b1f756);
          impactangles = axistoangles(var_b4dbbe29267fdf4d, var_70e80b53e1b1f756, trace_result["normal"] * -1);
        }

        break;
      } else if(isPlayer(trace_result["entity"]) || isai(trace_result["entity"])) {
        var_cdd779c976c1cffb = var_b1d6b55ebe9b5978.origin;
        var_b1d6b55ebe9b5978 function_9478b01de03f42c5();
        var_b1d6b55ebe9b5978 delete();
        var_1a919f72f736d773 = utility::drop_to_ground(var_cc776669e934c5c1, 0);
        hitent = trace_result["entity"];

        if(hitent isonground() || distancesquared(hitent.origin, var_1a919f72f736d773) <= squared(60)) {
          impactorigin = var_1a919f72f736d773;
          impactangles = (0, 0, 1);
        } else {
          impactorigin = trace_result["position"];
        }

        break;
      }

      waitframe();
    }

    normal = (0, 0, 1);
    var_2ca52b9507adc6a5 = undefined;
    impactangles = undefined;
    var_2ca52b9507adc6a5 = vectorcross(normal, var_4eff8aa729ab67c0);
    impactangles = axistoangles(var_2ca52b9507adc6a5, var_4eff8aa729ab67c0, normal);

    if(!hitent) {
      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(impactorigin, impactangles, var_530c5f529d36fbbb, var_cc682460b6c05565, var_c3c9f29969d5d817);
      self.var_cee5b607fe94f869 = undefined;
      self.var_2ddadacccfbca872 = undefined;
      return;
    }

    if(hitent && isDefined(self.var_cee5b607fe94f869)) {
      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(self.var_cee5b607fe94f869, impactangles, var_530c5f529d36fbbb, var_cc682460b6c05565, var_c3c9f29969d5d817);
      self.var_cee5b607fe94f869 = undefined;
      self.var_2ddadacccfbca872 = undefined;
      return;
    }

    playsoundatpos(var_cdd779c976c1cffb + (0, 0, 50), #"exp_ai_triton_fireball_main");
  }
}

function private function_9478b01de03f42c5() {
  var_652452c8cd362661 = self;
  Triton = getmissileowner(var_652452c8cd362661);
  nearbyenemies = getplayersandaiarrayinradius(var_652452c8cd362661.origin, 70, Triton.enemy.team);

  if(nearbyenemies.size > 0 && isalive(nearbyenemies[0])) {
    hitent = nearbyenemies[0];

    if(isPlayer(hitent)) {
      hitent thread damage_effects::enableburnfxfortime(1.5);
    }

    var_19f299b8d961af85 = 100;
    groundtrace = trace::ray_trace(hitent.origin + (0, 0, var_19f299b8d961af85 * 2), hitent.origin + (0, 0, var_19f299b8d961af85 * -2), [Triton], trace::create_solid_ai_contents(1));

    if(groundtrace["hittype"] != "hittype_none") {
      groundpos = groundtrace["position"];
      groundnormal = groundtrace["normal"];
    }

    if(Triton && (hitent isonground() || isDefined(groundpos) && distancesquared(hitent.origin, groundpos) <= squared(var_19f299b8d961af85))) {
      Triton.var_cee5b607fe94f869 = groundpos;
      Triton.var_2ddadacccfbca872 = groundnormal;
    }

    var_33d5d0fc10470612 = 0.6;
    var_35ec7ff62640ead = Triton.var_4f2a7d74389f9eec ?? var_33d5d0fc10470612;
    var_fc3e8295da03323c = hitent.maxhealth * getdvarfloat(@ "hash_37c06828ee562344", var_35ec7ff62640ead);
    var_55bc4979ee147531 = hitent.origin ?? var_652452c8cd362661.origin;

    if(isDefined(hitent) && isDefined(var_fc3e8295da03323c) && isDefined(var_55bc4979ee147531) && isDefined(Triton.grenadeweapon)) {
      hitent dodamage(var_fc3e8295da03323c, var_55bc4979ee147531, self, self, "MOD_PROJECTILE", Triton.grenadeweapon, "none", undefined, 65536);
    }
  }
}

function private delay_endon(string) {
  self waittill(string);
  wait 4;
  self notify("delay_" + string);
}

function private function_c6b5edfa664d8da0(params) {
  self endon(#"death");

  if(arraycontains(level.var_337c966e1e2f1525.var_614b799eefbe7c74, params.metabone_name)) {
    return;
  }

  level.var_337c966e1e2f1525.var_614b799eefbe7c74[level.var_337c966e1e2f1525.var_614b799eefbe7c74.size] = params.metabone_name;
  var_d87915476c50d139 = utility::array_random(level.var_337c966e1e2f1525.var_c8b27330f942268);
  level.var_337c966e1e2f1525.var_c8b27330f942268 = arrayremove(level.var_337c966e1e2f1525.var_c8b27330f942268, var_d87915476c50d139);
  var_d905b83e828e8828 = function_b4728f4099b1951b(params.metabone_name);
  var_1ef7953037d01dd8 = self gettagorigin(var_d905b83e828e8828);

  switch (var_d87915476c50d139) {
    case 0:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        level thread overlord::playconversation(#"hash_ce6aaba1a0c9106e");
      }

      for(i = 0; i < 4 + level.players.size; i++) {
        var_904ee913f7d90487 = agent_manager::spawn_agent("sat_spawner_zombie_loom_minion_zm", getrandomnavpoint(var_1ef7953037d01dd8, 150));
        var_904ee913f7d90487 zombie_utils::function_b9f07a39b299f9d6(30);
      }

      break;
    case 1:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        level thread overlord::playconversation(hashcat(#"hash_9e3f7440aeb3c436", randomintrange(1, 4)));
      }

      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(self.origin, undefined, 160, 7, 9);
      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(getclosestpointonnavmesh(self.origin + (100, 100, 0)), undefined, 160, 7, 9);
      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(getclosestpointonnavmesh(self.origin + (-100, 100, 0)), undefined, 160, 7, 9);
      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(getclosestpointonnavmesh(self.origin + (100, -100, 0)), undefined, 160, 7, 9);
      thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(getclosestpointonnavmesh(self.origin + (-100, -100, 0)), undefined, 160, 7, 9);
      break;
    case 2:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        level thread overlord::playconversation(#"hash_1bee487fb6f5ccef");
      }

      for(i = 0; i < level.players.size * 3; i++) {
        target = level.players[int(i / 3)].origin + (randomfloatrange(-200, 200), randomfloatrange(-200, 200), 0);
        namespace_9d8e359c3b1041e5::launchgrenadesharedfunc(level.equipment.table["equip_frag"].weaponname, var_1ef7953037d01dd8, target - var_1ef7953037d01dd8, 3, 0);
      }

      break;
    case 3:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        function_5ecc975a80c661b8();
      }

      common_item::function_47324f290423b2d1(%"hash_4218a12fc404cad4", var_1ef7953037d01dd8, getrandomnavpoint(var_1ef7953037d01dd8, 100) ?? self.origin, undefined, 1);
      break;
    case 4:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        function_5ecc975a80c661b8();
      }

      powerup = powerups::powerup_drop("full_power", var_1ef7953037d01dd8);
      powerup moveTo(getclosestpointonnavmesh(var_1ef7953037d01dd8) + (0, 0, 50), 0.5);
      break;
    case 5:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        function_5ecc975a80c661b8();
      }

      for(i = 0; i < 3 * level.players.size; i++) {
        common_item::function_47324f290423b2d1(%"hash_7211ee48fe72c9e9", var_1ef7953037d01dd8, getrandomnavpoint(var_1ef7953037d01dd8, 100) ?? self.origin, undefined, 1);
        common_item::function_47324f290423b2d1(%"itemspawnentry:zm_t10_item_salvage_green", var_1ef7953037d01dd8, getrandomnavpoint(var_1ef7953037d01dd8, 100) ?? self.origin, undefined, 1);
      }

      break;
    case 6:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        level thread overlord::playconversation(hashcat(#"hash_7e8b1b91d18cc4cc", randomintrange(1, 4)));
      }

      foreach(player in level.players) {
        if(!isDefined(player.shockname)) {
          player thread shellshock_utility_cpmp::_shellshock(%"concussion_grenade_mp", #"stun", 5, 1);
        }
      }

      break;
    case 7:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        level thread overlord::playconversation(#"hash_7a41cba74e2d5161");
        level zm_vo::function_444fab735389cd10("triton_vo_cooldown", 8000);
      }

      attractor = zombie_attractor_manager::add_attractor(self, 1, 2000, 1, undefined, &function_cc6605aa869c9c71);
      attractor.skipteamcheck = 1;
      playFXOnTag(utility::getfx("red_smoke"), self, var_d905b83e828e8828);
      wait 15;
      zombie_attractor_manager::remove_attractor(attractor);
      stopFXOnTag(utility::getfx("red_smoke"), self, var_d905b83e828e8828);
      break;
    case 8:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        level thread overlord::playconversation(#"hash_d8a1aca8a453a8de");
      }

      vortex = utility::spawn_tag_origin();
      vortex.origin = var_1ef7953037d01dd8 + (0, 0, -100);
      vortex blackhole_bomb::function_259eadb8cbb1422f(var_1ef7953037d01dd8, 0, 1000, 275, 10, 32, 0);
      break;
    default:
      if(!level zm_vo::function_3bfffce632543338("triton_vo_cooldown")) {
        wait 1.5;
        level thread overlord::playconversation(#"hash_2c21792d82e84a35");
      }

      break;
  }

  level zm_vo::function_444fab735389cd10("triton_vo_cooldown", 8000);
}

function private function_cc6605aa869c9c71(attractor, zombie) {
  return zombie != attractor.source;
}

function private function_b4728f4099b1951b(metabone_name) {
  switch (metabone_name) {
    case #"hash_923596e6d1867e5f":
      return "j_spine4";
    case #"hash_72814e58eb274a6":
      return "j_shoulder_armor_le";
    case #"hash_7620dfd1871963a4":
      return "j_elbow_le";
    case #"hash_b0bda7853e3d4f76":
      return "j_knee_le";
    case #"hash_1aa53d4d43e15db":
      return "j_shoulder_armor_ri";
    case #"hash_b9c30dbd52677711":
      return "j_elbow_ri";
    case #"hash_8ed83fd9e6dcb5ab":
      return "j_knee_ri";
    default:
      return;
  }
}

function private function_5ecc975a80c661b8() {
  if(!istrue(self.var_9315dec8e6cf80a1)) {
    self.var_9315dec8e6cf80a1 = 1;
    level thread overlord::playconversation(#"hash_66b85319dc197b4");
  }
}

function private function_7c5834affbfbd73e(params) {
  level.var_337c966e1e2f1525.bosses["triton"] callback::remove("on_zombie_ai_killed", &function_7c5834affbfbd73e);
  metabone::function_1024597ed2932aba("zombie_triton", &function_c6b5edfa664d8da0);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");
  function_b9322c9b70c37b0c();
  wait 10;
  level overlord::playconversation(#"hash_bcdd89488a21efb8");
  utility::flag_set("triton_killed");
}

function private function_25b97b4fb017d49() {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");

  foreach(player in level.players) {
    player thread revive_player();
  }

  function_1786f8f2f7e852f3();
  function_c017a0f260399745(1);
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 1);
  setomnvarforallclients("ui_zm_echo_portal_time", gettime() + 61000);
  wait 51;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_80c3cf2db6e7d2c9");
  wait 10;
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 0);
  level thread overlord::playconversation(#"hash_a077dee13b712b00");
  var_57de497f9a0b6c1d = utility::spawn_model("veh_sat_wc_truck_pluto_turret_small", level.var_337c966e1e2f1525.boss_spawn.origin + (150, 0, 1000), level.var_337c966e1e2f1525.boss_spawn.angles);
  var_57de467f9a0b6584 = utility::spawn_model("sat_zm_npc_sister_full", level.var_337c966e1e2f1525.boss_spawn.origin + (-150, 0, 1000), level.var_337c966e1e2f1525.boss_spawn.angles);
  playFXOnTag(utility::getfx("toy_trail"), var_57de497f9a0b6c1d, "tag_origin");
  playFXOnTag(utility::getfx("toy_trail"), var_57de467f9a0b6584, "tag_origin");
  var_57de497f9a0b6c1d playsoundonmovingent(#"hash_e09d7ba217076d26");
  var_57de497f9a0b6c1d playLoopSound(#"hash_2ff0cf9678d66ed7");
  var_57de497f9a0b6c1d moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (150, 0, 100), 2, 1, 1);
  var_57de467f9a0b6584 moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (-150, 0, 100), 2, 1, 1);
  var_57de497f9a0b6c1d rotateYaw(360, 12);
  var_57de467f9a0b6584 rotateYaw(-360, 12);
  wait 2;
  var_57de497f9a0b6c1d bobbing((0, 0, -1), 5, 2);
  var_57de467f9a0b6584 bobbing((0, 0, -1), 5, 2);
  wait 4;
  var_57de497f9a0b6c1d playsoundonmovingent(#"hash_1a6c6e424b397db0");
  var_57de497f9a0b6c1d moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (150, 0, 150), 0.5, 0.2, 0.2);
  var_57de467f9a0b6584 moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (-150, 0, 150), 0.5, 0.2, 0.2);
  wait 0.5;
  var_57de497f9a0b6c1d moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (300 * minint(level.players.size - 1, 1), 0, -50), 0.3, 0.1);
  var_57de467f9a0b6584 moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (-300 * minint(level.players.size - 1, 1), 0, -50), 0.3, 0.1);
  wait 0.2;
  var_57de497f9a0b6c1d playsoundonmovingent(#"hash_4b52d6ce6d6bd419");
  var_57de497f9a0b6c1d delete();
  var_57de467f9a0b6584 delete();
  function_c017a0f260399745(0);
}

function private function_6a2d2281ff899d0f() {
  level.var_9c0d12c8f8edeb3d = undefined;
  level.var_528647642745abab = undefined;
  level utility::flag_set("disable_pluto_beam");
  setDvar(@ "hash_2b4c8822dd1d39d8", 0.33);
  setDvar(@ "hash_7782e26f82a4502b", 15);
  setdvarifuninitialized(@ "hash_6a2220e497e2e651", 1);
  level.var_337c966e1e2f1525.var_1bc86e9d6588909e = 0;
  level.var_337c966e1e2f1525.var_9f3bddc1ec56f4a = 0;

  if(level.players.size > 1) {
    level.var_337c966e1e2f1525.var_822bf56d675740b2[0] = vehicle::spawn(%"hash_62a07b56f29782f5", utility::getStruct("center_east"));
    level.var_337c966e1e2f1525.var_822bf56d675740b2[1] = vehicle::spawn(%"hash_62a07b56f29782f5", utility::getStruct("center_west"));
  } else {
    level.var_337c966e1e2f1525.var_822bf56d675740b2[0] = vehicle::spawn(%"hash_62a07b56f29782f5", level.var_337c966e1e2f1525.boss_spawn);
  }

  waitframe();

  foreach(Tessie in level.var_337c966e1e2f1525.var_822bf56d675740b2) {
    playworldsound(Tessie.origin + (0, 0, 75), #"evt_vehicle_teleport_out");
    Tessie.var_e1230b4b12571ca0 = 5;
  }

  level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 = 1;
  level.var_337c966e1e2f1525.var_96abe85e1ab9284 = 1;
  level.var_337c966e1e2f1525.var_6d453312db09b27b = [];
  level.var_337c966e1e2f1525.var_6d453312db09b27b[1] = [100, 200, 300];
  level.var_337c966e1e2f1525.var_6d453312db09b27b[2] = [170, 350, 530];
  level.var_337c966e1e2f1525.var_6d453312db09b27b[3] = [210, 415, 620];
  level.var_337c966e1e2f1525.var_6d453312db09b27b[4] = [240, 470, 700];
  numplayers = clampint(level.players.size, 1, 4);
  level.var_337c966e1e2f1525.var_54d559a90871e9c5 = level.var_337c966e1e2f1525.var_6d453312db09b27b[numplayers][0] + randomintrange(-10, 10);
  level.var_337c966e1e2f1525.var_f0faf2b18b5603a0 = level.var_337c966e1e2f1525.var_6d453312db09b27b[numplayers][1] + randomintrange(-10, 10);
  level.var_337c966e1e2f1525.var_1e81ea293f08567f = level.var_337c966e1e2f1525.var_6d453312db09b27b[numplayers][2] + randomintrange(-10, 10);
  zm_quest::function_cd1f2fee4749fb0a(1, #"hash_37319ea15a27aaac", #"hash_4a3e1c6215db2d7e");
  zm_quest::function_c2af37f835cd840b(round(level.var_337c966e1e2f1525.var_54d559a90871e9c5 * 2, 100), 1, #"hash_37319ea15a27aaac", #"hash_4a3e1c6215db2d7e");
  level callback::add("on_zombie_ai_killed", &function_68a1d1c1368b569f);
  thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_631170b87a9aa16);
  namespace_c810dd0b16e03366::function_e0a7c25e7e61ac5d();
  namespace_c810dd0b16e03366::function_9e12daed54bc6f53();
  thread function_24fb63a350a723a7();
}

function private function_c76f83ce313c6d20() {
  self notify(#"hash_bc23c5c8d5cd5e4b");
  self endon(#"hash_bc23c5c8d5cd5e4b");
  level endon(#"game_ended");
  level endon(#"hash_5e71886779d3a7e2");

  while(level.var_337c966e1e2f1525.var_1bc86e9d6588909e < level.var_337c966e1e2f1525.var_1e81ea293f08567f) {
    zm_urchin::function_9dcc3820f6db0b(2 + level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 * 2);
    wait 30;
  }
}

function private function_24fb63a350a723a7() {
  self notify(#"hash_60cd3a8d2a9d8df3");
  self endon(#"hash_60cd3a8d2a9d8df3");
  level endon(#"game_ended");
  level endon(#"hash_5e71886779d3a7e2");
  wait 25;

  while(level.var_337c966e1e2f1525.var_1bc86e9d6588909e < level.var_337c966e1e2f1525.var_1e81ea293f08567f) {
    namespace_c810dd0b16e03366::function_b2c54b98dc238f9(2 * level.var_337c966e1e2f1525.var_822bf56d675740b2.size);
    wait 25;
  }
}

function private function_68a1d1c1368b569f(params) {
  level.var_337c966e1e2f1525.var_1bc86e9d6588909e++;
  level zm_quest::function_9f49b2a045ece8ae(level.var_337c966e1e2f1525.var_1bc86e9d6588909e, 1, #"hash_37319ea15a27aaac", hashcat(#"hash_1d166461eadd31bb", level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8));

  if(level.var_337c966e1e2f1525.var_1bc86e9d6588909e >= level.var_337c966e1e2f1525.var_54d559a90871e9c5 && level.var_337c966e1e2f1525.var_96abe85e1ab9284 < 2) {
    level.var_337c966e1e2f1525.var_96abe85e1ab9284 = 2;
    level overlord::playconversation(#"hash_46f103656f750c6d");
    level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 = 2;
    zm_quest::function_cd1f2fee4749fb0a(1, #"hash_37319ea15a27aaac", #"hash_4a3e1b6215db2bcb");
    zm_quest::function_c2af37f835cd840b(round(level.var_337c966e1e2f1525.var_f0faf2b18b5603a0 * 1.5, 100), 1, #"hash_37319ea15a27aaac", #"hash_4a3e1b6215db2bcb");
    zm_quest::function_9f49b2a045ece8ae(level.var_337c966e1e2f1525.var_1bc86e9d6588909e, 1, #"hash_37319ea15a27aaac", hashcat(#"hash_1d166461eadd31bb", level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8));
    function_b9322c9b70c37b0c(0);
    thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_631170b87a9aa16, undefined, 1);
    thread function_c76f83ce313c6d20();
    return;
  }

  if(level.var_337c966e1e2f1525.var_1bc86e9d6588909e >= level.var_337c966e1e2f1525.var_f0faf2b18b5603a0 && level.var_337c966e1e2f1525.var_96abe85e1ab9284 < 3) {
    level.var_337c966e1e2f1525.var_96abe85e1ab9284 = 3;
    level overlord::playconversation(#"hash_46f102656f750aba");
    level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 = 3;
    zm_quest::function_cd1f2fee4749fb0a(1, #"hash_37319ea15a27aaac", #"hash_4a3e1a6215db2a18");
    zm_quest::function_c2af37f835cd840b(round(level.var_337c966e1e2f1525.var_1e81ea293f08567f * 1.3, 100), 1, #"hash_37319ea15a27aaac", #"hash_4a3e1a6215db2a18");
    zm_quest::function_9f49b2a045ece8ae(level.var_337c966e1e2f1525.var_1bc86e9d6588909e, 1, #"hash_37319ea15a27aaac", hashcat(#"hash_1d166461eadd31bb", level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8));
    function_b9322c9b70c37b0c(0);
    thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_631170b87a9aa16, undefined, 2);
    return;
  }

  if(level.var_337c966e1e2f1525.var_1bc86e9d6588909e >= level.var_337c966e1e2f1525.var_1e81ea293f08567f && level.var_337c966e1e2f1525.var_96abe85e1ab9284 < 4) {
    level.var_337c966e1e2f1525.var_96abe85e1ab9284 = 4;
    function_b9322c9b70c37b0c(0);
    thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_631170b87a9aa16, undefined, 3);
    level overlord::playconversation(#"hash_46f0fd656f75023b");
    level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 = 4;
    zm_quest::function_cd1f2fee4749fb0a(1, #"hash_37319ea15a27aaac", #"hash_4a3e216215db35fd");
    zm_quest::function_c2af37f835cd840b(randomintrange(2001, 9999), 1, #"hash_37319ea15a27aaac", #"hash_4a3e216215db35fd");
    zm_quest::function_9f49b2a045ece8ae(level.var_337c966e1e2f1525.var_1bc86e9d6588909e, 1, #"hash_37319ea15a27aaac", hashcat(#"hash_1d166461eadd31bb", level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8));
    thread function_88315fa40c992d80(15);
    return;
  }

  thread function_fb5114d5b283d885(params);
}

function private function_fb5114d5b283d885(params) {
  if(params.smeansofdeath == "MOD_CRUSH" && params.eattacker.vehiclename == "veh_sat_firefly_pluto") {
    if(level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 > level.var_337c966e1e2f1525.var_9f3bddc1ec56f4a) {
      if(level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 == 1 && level.var_337c966e1e2f1525.var_1bc86e9d6588909e > level.var_337c966e1e2f1525.var_54d559a90871e9c5 * 0.5 || level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 == 2 && level.var_337c966e1e2f1525.var_1bc86e9d6588909e > level.var_337c966e1e2f1525.var_f0faf2b18b5603a0 * 0.75 || level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 == 3 && level.var_337c966e1e2f1525.var_1bc86e9d6588909e > level.var_337c966e1e2f1525.var_1e81ea293f08567f * 0.83) {
        level.var_337c966e1e2f1525.var_9f3bddc1ec56f4a++;
        level thread overlord::playconversation(hashcat(#"hash_22e554e6a3d48c3b", level.var_337c966e1e2f1525.var_eb4dc112b5e0d1b8 * 4 - randomint(4)));
      }
    }
  }
}

function private function_88315fa40c992d80(var_298414e5e3b9052e = 0) {
  level endon(#"game_ended");
  wait var_298414e5e3b9052e;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");
  level thread overlord::playconversation(#"derby_complete");
  level notify(#"hash_5e71886779d3a7e2");
  level callback::remove("on_zombie_ai_killed", &function_68a1d1c1368b569f);
  level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_37319ea15a27aaac", #"hash_4a3e216215db35fd");
  wait 1;
  function_b9322c9b70c37b0c();
  zm_urchin::function_f5d3679bd21a64b();
  namespace_c810dd0b16e03366::function_6fed9da0baa0a24();

  foreach(Tessie in level.var_337c966e1e2f1525.var_822bf56d675740b2) {
    if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8")) {
      Tessie utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_ee3a6dc51896d3d8");
    }

    level namespace_9154afce9aa785d8::function_43afee96b40257ac(Tessie, 0);
  }

  wait 1;

  foreach(Tessie in level.var_337c966e1e2f1525.var_822bf56d675740b2) {
    playsoundatpos(Tessie.origin, #"evt_vehicle_teleport_out");
    wait 0.5;
    playFX(level._effect["firefly_vehicle_teleport_out"], Tessie.origin);
    Tessie.tedd delete();
    Tessie delete();
  }

  wait 5;
  utility::flag_set("derby_complete");
}

function private function_d28a0c86c187a0a0() {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");

  foreach(player in level.players) {
    player thread revive_player();
  }

  function_1786f8f2f7e852f3();
  function_c017a0f260399745(1);
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 1);
  setomnvarforallclients("ui_zm_echo_portal_time", gettime() + 61000);
  wait 51;
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_80c3d02db6e7d47c");
  wait 10;
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 0);
  level thread overlord::playconversation(#"hash_124fa235060e5a03");
  function_2825d0df42c30f36("sat_zm_neptune_1_tiny", utility::getfx("spawn_smoke"), 4);
  function_c017a0f260399745(0);
}

function private function_752b99c3bd86b36c() {
  if(isalive(level.var_337c966e1e2f1525.bosses["neptune"])) {
    return;
  }

  NEPTUNE = agent_manager::spawn_agent("sat_spawner_zombie_neptune_zm", level.var_337c966e1e2f1525.boss_spawn.origin, level.var_337c966e1e2f1525.boss_spawn.angles, zm_utility::function_bd2c15d9f0354e97());
  level.var_337c966e1e2f1525.bosses["neptune"] = NEPTUNE;
  NEPTUNE.var_c1a14ef3b76e22c5 = 3;
  NEPTUNE function_48ac8bc5919df917();
  NEPTUNE zombie_neptune::function_2f461442ab5ed82a(3);
  level.var_9c0d12c8f8edeb3d = "sat_cin_zm_vig_player_dth_neptune";
  level.var_528647642745abab = utility::getStruct("neptune_game_over_scene");
  NEPTUNE.maxhealth /= 3;
  var_6833040cba056ca6 = NEPTUNE.maxhealth;
  NEPTUNE.var_474e63113b850e5d = 1;
  NEPTUNE.health = int(var_6833040cba056ca6);
  NEPTUNE.var_e0207904c8bca4eb = undefined;

  if(getdvarint(@ "hash_c736754792ee5c0f", 0)) {
    NEPTUNE thread function_4f82b2657e6799af(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, -80), 1500, 0.5);
  }

  NEPTUNE thread function_8546b5aec00e8cc();
  NEPTUNE callback::add("on_zombie_ai_killed", &function_c0bc06730c05e207);

  foreach(player in level.players) {
    player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("zombie_neptune_healthbar_3", NEPTUNE);
    player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_6833040cba056ca6, var_6833040cba056ca6);
  }

  thread function_88050c8bb750a496();
  thread function_d61a90397b033244(level.var_337c966e1e2f1525.settings.var_8393376376645d8d, level.var_337c966e1e2f1525.bosses["neptune"]);
  NEPTUNE zombie_utils::function_dfae6a5bd222c586(&function_3ed3221152f54b0a);
  NEPTUNE namespace_b56942b1feb81bda::function_1ec96503c85b8721();
}

function private function_48ac8bc5919df917() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self setModel(settings.var_8dd4e61c890f6cf6);
  utility::function_32b24db3127bff40("eye", "on_" + self.var_c1a14ef3b76e22c5);
  utility::function_32b24db3127bff40("movement", "on_" + self.var_c1a14ef3b76e22c5);
  zombie_neptune_metabones::function_2d3088008b607d2e();
  self setnavlayer("zombie_large_wide");
}

function private function_88050c8bb750a496() {
  level endon(#"game_ended");
  level endon(#"hash_514ad791dbbba24f");
  level.var_337c966e1e2f1525.var_58f5a4ac79b8280f = function_bddc4b01d91e703e(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, -400), 3000, 2000);
  level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_76a9233685c24f79(1);
  level.var_337c966e1e2f1525.fog setscriptablepartstate("vfx", "neptune_fade_in");
  wait 20;
  level overlord::playconversation(#"hash_5de3204bcfafb92f");
  thread zm_utility::function_1d82e63812f9640a(level.var_337c966e1e2f1525.boss_spawn.origin, 3000);

  foreach(player in level.players) {
    player thread function_9cf333522f114129();
    player playlocalsound(#"hash_6361fb4c486389e8");
  }

  wait 0.3;
  level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_9e6dce8f55a09ff0(1, 0.037);

  foreach(player in level.players) {
    player knockback((0, 0, 1), 170, 1);
  }

  wait 10;
  level thread overlord::playconversation(hashcat(#"hash_ad6f4cb27e3886bc", randomintrange(1, 5)));

  while(isalive(level.var_337c966e1e2f1525.bosses["neptune"])) {
    level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_9e6dce8f55a09ff0(1, 1);

    foreach(player in level.players) {
      player thread function_9cf333522f114129();
      player playlocalsound(#"hash_42eca09f010c0fc2");
    }

    wait 0.3;
    thread zm_utility::function_1d82e63812f9640a(level.var_337c966e1e2f1525.boss_spawn.origin, 3000);
    wait 0.3;
    level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_9e6dce8f55a09ff0(1, 0.25);
    wait 45 + randomintrange(-5, 5);

    if(level.var_337c966e1e2f1525.bosses["neptune"].health < level.var_337c966e1e2f1525.bosses["neptune"].maxhealth * 0.7) {
      function_3d160f0e095e6d04();
    }

    level thread overlord::playconversation(hashcat(#"hash_2171cf047fa6c8e6", randomintrange(1, 5)));
    level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_9e6dce8f55a09ff0(1, 1);
    thread zm_utility::function_1d82e63812f9640a(level.var_337c966e1e2f1525.boss_spawn.origin, 3000);

    foreach(player in level.players) {
      player thread function_9cf333522f114129();
      player playlocalsound(#"hash_6361fb4c486389e8");
    }

    wait 0.3;
    level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_9e6dce8f55a09ff0(1, 0.037);
    wait 10;
    level thread overlord::playconversation(hashcat(#"hash_ad6f4cb27e3886bc", randomintrange(1, 5)));
  }
}

function private function_3d160f0e095e6d04() {
  powerup_index = randomint(3);

  switch (powerup_index) {
    case 0:
      powerup_type = "full_armor";
      break;
    case 1:
      powerup_type = "full_power";
      break;
    default:
      powerup_type = "full_ammo";
      break;
  }

  if(!level.var_337c966e1e2f1525.var_df348f04cae0b452) {
    function_787a7f08c8e2c465();
    level overlord::playconversation(#"hash_aca27df3b2abf415");
    level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f = powerups::powerup_drop("full_armor", level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, 80), -1);
    level.var_337c966e1e2f1525.var_df348f04cae0b452 = 1;
    level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f zm_quest::function_124b24d6d500ae55(250, 1, 0.25);
    waitframe();

    if(isDefined(level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f)) {
      level thread overlord::playconversation(#"hash_1d4d820215911817");
      level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, 1000), 2);
    }

    wait 2;
    return;
  }

  if(!isDefined(level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f)) {
    powerups::powerup_drop(powerup_type, utility::getrandompointincircle(level.var_337c966e1e2f1525.boss_spawn.origin, 1800) + (0, 0, 1100));
  }
}

function private function_8546b5aec00e8cc() {
  level endon(#"game_ended");
  self waittill(#"hash_7b331537b02c28cd", var_43ff4e66eade0a81);
  waitframe();
  self function_786bb6aa1b76c7ee("immune", 0);
  utility::ent_flag_set("kill_neptune");
  self dodamage(self.health + 1, self.origin);
}

function private function_c0bc06730c05e207(params) {
  level.var_337c966e1e2f1525.bosses["neptune"] callback::remove("on_zombie_ai_killed", &function_c0bc06730c05e207);
  function_b9322c9b70c37b0c();
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");

  if(isDefined(level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f)) {
    level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f notify(#"cancel_player_distance_and_look_at_looping_check");
    level.var_337c966e1e2f1525.var_16dbce6fb9d2bd1f powerups::powerup_delete();
  }

  level notify(#"hash_514ad791dbbba24f");
  level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_9e6dce8f55a09ff0(1, 0.25);
  wait 7.5;

  foreach(player in level.players) {
    player thread function_9cf333522f114129(0.2, 0.4, 0);
  }

  level.var_337c966e1e2f1525.var_58f5a4ac79b8280f function_76a9233685c24f79(0);
  level.var_337c966e1e2f1525.fog setscriptablepartstate("vfx", "neptune_fade_out");
  wait 1.3;
  level overlord::playconversation(#"hash_b7ed7b4b1a9b7c87");
  utility::flag_set("neptune_killed");
}

function private function_382e2512b36f219b() {
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_ed341d61c2601505");

  foreach(player in level.players) {
    player thread revive_player();
  }

  function_1786f8f2f7e852f3();
  function_c017a0f260399745(1);
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 1);
  setomnvarforallclients("ui_zm_echo_portal_time", gettime() + 61000);
  wait 61;
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 0);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_80c3d12db6e7d62f");

  foreach(player in level.players) {
    player val::set("weyward_warp", "killstreaks", 0);
    player notify(#"cancel_all_killstreak_deployments");
    player notify(#"equip_deploy_cancel");
  }

  function_2825d0df42c30f36("sat_zm_npc_obsidian_tiny", utility::getfx("black_hole"), 4, 0);
  level thread overlord::playconversation(#"hash_69055b54c5218c0b");
  function_e0fb713d80fae962(level.var_337c966e1e2f1525.boss_spawn);
  wait 3;
}

function private function_e0fb713d80fae962(var_94b8c9a0d2534939) {
  level endon(#"game_ended");
  zm_quest::function_d7216beb89a22329();
  utility::callsharedfunc(#"mutant_injection", #"hash_fb0506fe08879737", 1);
  zm_fasttravel::function_8649f9a98d2d9ce3();

  foreach(player in level.players) {
    if(player && isalive(player)) {
      player childthread function_3a7076f5c015e04b(var_94b8c9a0d2534939);
    }
  }
}

function private function_3a7076f5c015e04b(var_94b8c9a0d2534939) {
  self endon(#"death_or_disconnect");

  if(utility::ent_flag("field_upgrade_in_use")) {
    namespace_990f4bbf2f40eb8a::function_63c791098b816b7();
  }

  utility::ent_flag_set("interrupt_dark_flare");
  val::group_set("SCARAB_BR_PORTAL", 0);
  self canceloffhands();
  self releaseoffhand();
  self stopanimscriptsceneevent();
  self stopgestureviewmodel();

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }

  waitframe();
  utility::ent_flag_set("SCARAB_BR_PORTAL");
  self.var_a0a7c59ebb4a786 = utility::spawn_tag_origin(self.origin, self getplayerangles());
  childthread inventory_utility::givegunlessweapon();

  while(inventory_utility::isanymonitoredweaponswitchinprogress()) {
    waitframe();
  }

  actor = anim_scene::anim_scene_create_actor(self, "player", 1, 0);
  actor.angles = self.angles;
  create_player_rig(actor);
  childthread function_bb989d2829a59d38(actor);
  self playrumblelooponentity("low_highfreq");
  childthread function_7b50295d939afab2(var_94b8c9a0d2534939, 3);
  utility::function_adae3a467e19ce3("SCARAB_BR_PORTAL");
  val::group_reset("SCARAB_BR_PORTAL");
  thread inventory_utility::takegunlessweapon();
  self stoprumble("low_highfreq");
  utility::ent_flag_clear("interrupt_dark_flare");
  waitframe();
  self unlink(1);

  if(self.var_a0a7c59ebb4a786) {
    self.var_a0a7c59ebb4a786 delete();
    self.var_a0a7c59ebb4a786 = undefined;
  }
}

function private function_7b50295d939afab2(var_94b8c9a0d2534939, var_9cbbf01ccc87f55f) {
  level endon(#"game_ended");
  self endon(#"teleporting");

  if(!isvector(var_94b8c9a0d2534939.origin)) {
    return;
  }

  var_bd05d7d9e27b5654 = gettime();
  t = 0;
  start_pos = self.origin;
  var_82691593f4d096e0 = var_94b8c9a0d2534939.origin;
  var_932d61b99cf3af2e = var_9cbbf01ccc87f55f * 0.55;

  do {
    if(!self.var_a0a7c59ebb4a786) {
      break;
    }

    var_a7a07fd68c40069f = utility::function_6f5d2e1f1ff70482(gettime() - var_bd05d7d9e27b5654);

    if(t <= var_932d61b99cf3af2e) {
      t = var_a7a07fd68c40069f / var_9cbbf01ccc87f55f;
      op1 = pow(1 - t, 2);
      op2 = 2 * (1 - t) * t;
      op3 = pow(t, 2);
      var_2fb471fdf223d6f2 = vectorNormalize(var_82691593f4d096e0 - start_pos);
      var_bc4e9b5be352ce87 = (start_pos + var_82691593f4d096e0) / 2;
      control_point = var_bc4e9b5be352ce87 - var_2fb471fdf223d6f2 * 100;
      xdest = op1 * start_pos[0] + op2 * control_point[0] + op3 * var_82691593f4d096e0[0];
      ydest = op1 * start_pos[1] + op2 * control_point[1] + op3 * var_82691593f4d096e0[1];
      zdest = op1 * start_pos[2] + op2 * control_point[2] + op3 * var_82691593f4d096e0[2];
      var_3ae8592280b43fb6 = (xdest, ydest, zdest);
      self.var_a0a7c59ebb4a786 moveTo(var_3ae8592280b43fb6, t + 0.01);
      self.var_a0a7c59ebb4a786 rotateTo(vectortoangles(vectorNormalize(var_82691593f4d096e0 - self.var_a0a7c59ebb4a786.origin)), var_9cbbf01ccc87f55f);
    }

    waitframe();
  }
  while(self.var_a0a7c59ebb4a786 && var_a7a07fd68c40069f < var_932d61b99cf3af2e);

  var_349629e35e235ebc = var_9cbbf01ccc87f55f - var_932d61b99cf3af2e;

  if(isDefined(self.var_a0a7c59ebb4a786)) {
    self.var_a0a7c59ebb4a786 moveTo(var_82691593f4d096e0, var_349629e35e235ebc);
  }

  wait var_349629e35e235ebc;
}

#using_animtree("zm_sat_scarab_scriptables");

function create_player_rig(actorplayer) {
  if(!utility::ent_flag_exist("animating")) {
    utility::ent_flag_init("animating");
  }

  utility::ent_flag_set("animating");
  dir = vectorNormalize(anglesToForward(self.angles));
  var_d18e0fe9b1b35071 = dir * -5 + self.origin;
  actorplayer.player_rig = spawn("script_arms", var_d18e0fe9b1b35071 + (0, 0, -5), 0, 0, self);
  actorplayer.player_rig.animname = actorplayer.animname;
  actorplayer.player_rig useanimtree(#animtree);
  actorplayer.player_rig.entity = self;
  actorplayer.player_rig.updatedversion = 1;
  var_505d6af32dcb35f8 = self getplayerangles();
  self setplayerangles((0, var_505d6af32dcb35f8[1], var_505d6af32dcb35f8[2]));
  actorplayer.player_rig.angles = self getplayerangles();
  self.var_a0a7c59ebb4a786.angles = self getplayerangles();
  self setstance(isDefined(actorplayer.entity.anim_scene_stance_override) ? actorplayer.entity.anim_scene_stance_override : "stand");
  self playerlinktodelta(actorplayer.player_rig, "tag_player", 1, 35, 35, 20, 20, 1, 1);
  actorplayer.player_rig linkTo(self.var_a0a7c59ebb4a786);
  actorplayer.player_rig hide();
  actorplayer.player_rig showonlytoplayer(self);
}

function function_bb989d2829a59d38(actorplayer) {
  self endon(#"death_or_disconnect");
  self.var_a0a7c59ebb4a786 thread anim_scene::anim_scene_loop([actorplayer], "player_sucked_in", 0, 0, undefined, 0.2);
  utility::function_adae3a467e19ce3("SCARAB_BR_PORTAL");
  self.var_a0a7c59ebb4a786 anim_scene::anim_scene_stop();
  self stopanimscriptsceneevent();
  utility::ent_flag_clear("animating");
  val::reset_all("anim_scene");
  actorplayer.player_rig delete();
  actorplayer.player_rig = undefined;
}

function private function_186493ff4d104600() {
  level.scr_animtree["player"] = #animtree;
  level.scr_anim["player"]["player_sucked_in"][0] = % sat_mp_strafe_fast_jump_air_8;
  level.scr_eventanim["player"]["player_sucked_in"][0] = % "sat_mp_strafe_fast_jump_air_8";
  level val::group_register("SCARAB_BR_PORTAL", ["usability", "weapon_switch", "supers", "gesture", "offhand_weapons", "offhand_primary_weapons", "offhand_secondary_weapons", "allow_movement", "allow_jump", "crouch", "prone", "damage", "fire", "show_hud", "melee"]);
}

function private function_e132eb62769ba7d8() {
  zone_manager::function_b59ce32b3b1a7b17("zone_boss_arena", 1);
  level callback::remove(#"player_spawned", &function_e760a10876977e59);

  if(isalive(level.var_337c966e1e2f1525.bosses["weyward"])) {
    return;
  }

  var_296736e7b84fb018 = utility::getStructArray("weyward_warp_pos");

  for(i = 0; i < level.players.size; i++) {
    var_296736e7b84fb018[i].target = "weyward_warp_pos";
    level thread zm_fasttravel::function_cbb08198e7c84adf(var_296736e7b84fb018[i], level.players[i]);
    level.players[i] thread utility::ent_flag_clear_delayed("SCARAB_BR_PORTAL", 0.5);
    level.players[i] val::set("weyward_warp", "killstreaks", 1);
  }

  wait 4.5;
  killfxontag(utility::getfx("black_hole"), level.var_337c966e1e2f1525.var_904c2867d6cac222, "tag_origin");
  level.var_337c966e1e2f1525.var_904c2867d6cac222 stoploopsound();
  utility::flag_clear("scarab_boss_intro_done");
  zm_quest::function_d04a18ed4295a8cd();
  level thread namespace_50046896a05321c0::start_boss_fight(1, 1);
  utility::flag_wait("scarab_boss_callbacks_added");
  level.var_337c966e1e2f1525.bosses["weyward"] = level.var_4630353ece991c26.entity;
  level.var_337c966e1e2f1525.bosses["weyward"] callback::add("on_zombie_ai_killed", &function_43b8cea6f727f4f);
  level.var_337c966e1e2f1525.bosses["weyward"] thread function_3ff25bd7822d5c2e();
  level.var_337c966e1e2f1525.bosses["weyward"] function_786bb6aa1b76c7ee("is_in_br", 1);
  level.var_337c966e1e2f1525.bosses["weyward"] callback::add("weyward_real_death_start", &function_83572cfafd70a37a);
}

function private function_bba281ef7db07f20(params) {
  var_bbb7a6d50d6904d1 = getdvarfloat(@ "hash_b01cb49fe8995bd", 1);
  var_28ed9c2f9f6aeb71 = getdvarfloat(@ "hash_72124b712c2afb07", 0.2);
  var_52eec01ca61dbf15 = getdvarint(@ "hash_53bbc8372af1add3", 6000);
  var_3f2e80330371bcc1 = getdvarint(@ "hash_65471026cfbd484a", 7500);
  var_66f4771e76a64f91 = 0.6;
  var_c5e0225cba147a92 = 0.8;
  var_d572e4d281047f87 = getdvarfloat(@ "hash_f947e9e81633b5e2", 2);
  var_91cfcc98a64c39a2 = getdvarfloat(@ "hash_e8bb3782659e8989", 0.09);
  var_b631402aa8a16af1 = getdvarfloat(@ "hash_fc1928e535f98d2a", 1);
  var_f8365038e8bfe78a = getdvarfloat(@ "hash_a8dfa12d1e1f7461", 1);
  var_a49aaaef48e2de2b = getdvarfloat(@ "hash_2a4013c08877cc27", 1);
  var_f0edd71928ca1b53 = getdvarfloat(@ "hash_7a757b0315c1635b", 0.5);
  var_ed407dcb475395c = getdvarfloat(@ "hash_cf177b4a67adf7ba", 0.4);
  var_e6b3918506ea5e30 = getdvarfloat(@ "hash_41153fa28e69174", 0.6);
  var_4a0cd941a5b615d1 = getdvarfloat(@ "hash_bc38f8dec38e638", 1);
  var_23861e4bdfd87d52 = getdvarfloat(@ "hash_64187a3adf56d82f", 1);
  var_5ed48d2a95f6cd41 = getdvarfloat(@ "hash_2a15d5efd35e8638", 1);
  var_a3793f5fff89354d = getdvarfloat(@ "hash_ac2c9782d7bcb654", 1);
  var_31ff27f24504c5c6 = getdvarfloat(@ "hash_6c3fd49255c86723", 1);
  var_aae5e4d2b6570d56 = getdvarfloat(@ "hash_e9f0f2570bbfd913", 1);
  var_3f56cee67435a21e = getdvarfloat(@ "hash_590c5bcf73db4083", 1);
  var_1b8b28636737013e = getdvarfloat(@ "hash_ed2d30f2b81f5707", 1);
  var_4f79672e8ec957ce = getdvarfloat(@ "hash_f8f0ff4f1cb3b4cf", 1);
  var_cef89d00885df997 = getdvarfloat(@ "hash_3f421b468980c3ad", 1);
  var_d48cf9ae0101f824 = getdvarfloat(@ "hash_c974ee55897ff576", 1);
  var_d38e60852f9d06ed = getdvarfloat(@ "hash_b8181c36d0175e85", 13);
  var_2735afaab8d7322e = getdvarfloat(@ "hash_8b05a722e1e6b45c", 1);
  var_30e23d6f68aeab2f = getdvarfloat(@ "hash_f8ac92d67d5de3ab", 1);
  var_cbe1b29ad713515f = getdvarfloat(@ "hash_e4652f38826deffb", 1);
  var_11ffd83c4978f00a = getdvarfloat(@ "hash_c7df3d4e77b1e3a4", 1);
  var_27290881d032efef = getdvarfloat(@ "hash_6c5f655a7c6c6b39", 1);
  var_20ad41a7190f3038 = getdvarfloat(@ "hash_f3aaca7f4ed21ab2", 1);
  var_44534fdcf7bf3e3e = getdvarfloat(@ "hash_d80550b95f7ff24", 1);
  var_908e47d7962b0ec7 = getdvarfloat(@ "hash_6444d87cc1ddd79b", 1);
  var_87adbecba0c9b50b = getdvarfloat(@ "hash_d549ca620c8e9bb3", 1);
  var_e53b66a0bc564ac7 = getdvarfloat(@ "hash_3a6dcb47124768d7", 1);
  var_1ee624ee6ce0fe17 = getdvarfloat(@ "hash_953508bf1635b3b", 1);
  var_9a63c8107d8fe6bc = getdvarfloat(@ "hash_a6640d85b1255e0e", 1);
  var_f68435a7c71028a9 = getdvarfloat(@ "hash_a1a9875f9488de21", 1);
  var_db0d136f8ce8451e = getdvarfloat(@ "hash_5fc9bb1136022584", 1);
  var_fa6ae129f40e640d = getdvarfloat(@ "hash_4d45ad00a2afb523", 0.75);
  var_3a0dd038443396ba = getdvarfloat(@ "hash_8f76029547af8626", 0.75);
  var_83d37edf201b2cfd = getdvarfloat(@ "hash_9acb0f7ee665cf5d", 1);
  var_95511d95a93958e7 = getdvarfloat(@ "hash_f004fc78d2554e7b", 1);
  var_e5ee15bc1309375a = getdvarfloat(@ "hash_f6b4ed173f42359e", 1);
  var_77b8b7d739653ade = getdvarfloat(@ "hash_532659e405f3f862", 0.6);
  var_66b304267f9502e = getdvarfloat(@ "hash_696a731f4a0a4aea", 0.75);
  var_741aaacb780e3fcb = getdvarfloat(@ "hash_89ebebf15fe727d", 0.65);
  var_d425946c0ecce92b = getdvarfloat(@ "hash_1c0f3c65c4e0f853", 1);
  var_7de7ff1e14998598 = getdvarfloat(@ "hash_a4e8aa281e8802ae", 1);
  var_e8ac91a5ef2b0fd1 = getdvarfloat(@ "hash_d00c21bc693e7dc9", 1);
  var_f835858b1b1cbcca = getdvarfloat(@ "hash_ea75797ac6991a3c", 0.8);
  var_ca16f864fec9a903 = getdvarfloat(@ "hash_6bb2f290d886056b", 1);
  var_18e2266ff0e121f5 = getdvarfloat(@ "hash_bb8229a170c1b40f", 1);
  var_64021406c1e284a4 = getdvarfloat(@ "hash_c34a0c05a077e57a", 1);
  var_dcb0e656c9c82522 = getdvarfloat(@ "hash_12f5504fe49a1698", 1);
  var_822e9de3dfba30c0 = getdvarfloat(@ "hash_fcd2ef2d2e37a278", 1);
  var_d60770d185f48ebf = getdvarfloat(@ "hash_3ecd6a7b8135632d", 1);
  var_5ad4058fe42539a = getdvarfloat(@ "hash_c9e3a22638fd1c86", 1);
  var_41d6ed60e93466cc = getdvarfloat(@ "hash_354e1da0e27ef884", 1);
  var_4902ecca444e0a0a = getdvarfloat(@ "hash_365af667cff486ce", 1);
  var_954e3c92eeaffe8a = getdvarfloat(@ "hash_1785a96219a0d3e8", 1);
  var_1db18fb14b819f46 = getdvarfloat(@ "hash_b1547df6ba884c1a", 1);
  var_bbeff31a90e06ee5 = getdvarfloat(@ "hash_bf11d776497067ef", 1);
  var_a3ca9f131d6300f9 = getdvarfloat(@ "hash_6370b86d94f485ad", 1);
  var_8519d2664696609c = getdvarfloat(@ "hash_88706086ec4859d6", 1);
  var_b3b83a5ab245b7ec = getdvarfloat(@ "hash_b8e0ceabf479d37a", 1);
  var_171f46ae7095831b = getdvarfloat(@ "hash_7510e979c61f557b", 1);
  var_f5cdb22b4777022d = getdvarfloat(@ "hash_f18cf1bdf683cb31", 1);
  var_4b7fa7312581b7d3 = getdvarfloat(@ "hash_bcbfc82a6401049f", 0.7);
  var_16ae1125a6a7d307 = getdvarfloat(@ "hash_5e9c9d097a85986d", 0.6);
  var_bcf3b1b24a202f81 = getdvarfloat(@ "hash_e1c824c66817ff75", 0.55);
  var_9a4640a410338ccc = getdvarfloat(@ "hash_c633bf86f59c45fa", 1);
  var_db3bf1b6cee753a3 = getdvarfloat(@ "hash_db060fb28d726b2f", 0.8);
  var_40dcccd28b9da5b3 = getdvarfloat(@ "hash_8b531308c78f4231", 0.25);
  var_77ef519a48ec9faf = getdvarfloat(@ "hash_a45abd60592586a7", 1);
  var_5224d35948c59281 = getdvarfloat(@ "hash_9d2217d2eca22901", 1);
  var_f53f8a2bd0180b20 = getdvarfloat(@ "hash_61193e42d62adaa", 0.8);
  var_c33aa7ef17cfe845 = getdvarfloat(@ "hash_2ee14d47f4fe1945", 0.8);
  var_4c06ef375c13ea1e = getdvarfloat(@ "hash_8e83ce37c82e6e00", 1);
  var_b32d5c9566b620f9 = getdvarfloat(@ "hash_b547fc415dffc371", 1);
  var_a78294aeffce90c4 = getdvarfloat(@ "hash_c68ea964e3e54610", 1);
  var_59faf3eff2f9ce2c = getdvarfloat(@ "hash_9d4c7a8c3f74578e", 1);
  var_b614da05a3be6674 = getdvarfloat(@ "hash_e306589d25dcba76", 1);
  var_34c2c73f8deec447 = getdvarfloat(@ "hash_184beb347dcdf4e7", 1);
  var_3eb6b6a42968b839 = getdvarfloat(@ "hash_7bdf885ca30c72cf", 1);
  var_807588323e023bd7 = getdvarfloat(@ "hash_36b59da5c94a1787", 0.6);
  var_522a1d4abc62ce0f = getdvarfloat(@ "hash_56c0628bde43d7f", 0.125);
  var_eea9c218978c30f4 = getdvarfloat(@ "hash_d8b8adc8c6967cb0", 0.1);
  var_b82b77be4fcfee13 = getdvarfloat(@ "hash_dece6adc287d9887", 0.4);
  var_9e7bf7adf451bc2d = getdvarfloat(@ "hash_cd29fdb5255f9af3", 0.8);
  var_2557bd56e76450f8 = getdvarfloat(@ "hash_80f82b27a5c0fdd0", 0.7);
  var_68e86b21c8631912 = getdvarfloat(@ "hash_cbac31adfd3689fc", 0.32);
  var_29e58edec3b15252 = getdvarfloat(@ "hash_f7a2ad12b0e7852c", 0.25);
  var_566f0c1cb686681a = getdvarfloat(@ "hash_d12467cde2e10e70", 0.2);
  var_7156e77b2b8e5cd4 = getdvarfloat(@ "hash_bc612cc65e4e8f0e", 0.4);
  var_a431e097af9691a3 = getdvarfloat(@ "hash_20ad83538a8d6c7b", 1);
  var_c17444b1160dee5e = getdvarfloat(@ "hash_e0c40870109c0460", 1);
  var_ca89c2ac79d513bd = getdvarfloat(@ "hash_5c68d98455e7186b", 1);
  var_54d187cadce293b3 = getdvarfloat(@ "hash_b41d1f68fd8b7409", 1);
  var_83e7914eb22dcac7 = getdvarfloat(@ "hash_3617a00d0bd7aa8f", 1);
  var_2067935b2ea13ba = getdvarfloat(@ "hash_d22b5cf27e13b0", 1);
  var_3b1f952caa88011e = getdvarfloat(@ "hash_e3816bde1cb27fd2", 1);
  damage = params.idamage;
  params.var_d3006097a8584457 = 1;

  if(params.shitloc == "head") {
    damage *= var_28ed9c2f9f6aeb71;
  }

  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");
  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);
  var_2428aee138922248 = arraycontains(["sniper"], params.sweapon.classname);

  if(var_b7efce88c325c6ee) {
    damage *= var_bbb7a6d50d6904d1;
  }

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= 4) {
      damage *= var_66f4771e76a64f91;
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= var_c5e0225cba147a92;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= var_d572e4d281047f87;
    var_b2d0da2695d9094c = issubstr(params.sweapon.basename, "sat_ww_scarab");

    if(var_b2d0da2695d9094c) {
      damage *= var_91cfcc98a64c39a2;

      if(var_a403464d6a6ce941) {
        damage *= var_b631402aa8a16af1;
      } else if(var_b7efce88c325c6ee) {
        damage *= var_f8365038e8bfe78a;
      }
    }

    var_4e091729df7acf5d = issubstr(params.sweapon.basename, "raygun") && !issubstr(params.sweapon.basename, "raygunmark2");

    if(var_4e091729df7acf5d) {
      damage *= var_a49aaaef48e2de2b;
    }

    var_6afa0b0478dd143c = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "raygunmark2");

    if(var_6afa0b0478dd143c) {
      damage *= var_f0edd71928ca1b53;

      if(var_b7efce88c325c6ee) {
        damage *= var_ed407dcb475395c;
      }
    }

    var_908d98d2915e12af = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "sat_ww_firefly");

    if(var_908d98d2915e12af) {
      damage *= var_e6b3918506ea5e30;
    }
  }

  if(arraycontains(["mg"], params.sweapon.classname)) {
    damage *= var_a3793f5fff89354d;
    var_97497870082defe6 = issubstr(params.sweapon.basename, "lm_hades");

    if(var_97497870082defe6) {
      damage *= var_e8ac91a5ef2b0fd1;
    }

    var_a95df4abd89a0a73 = issubstr(params.sweapon.basename, "lm_typhon");

    if(var_a95df4abd89a0a73) {
      damage *= var_f835858b1b1cbcca;
    }

    var_928626a121064218 = issubstr(params.sweapon.basename, "lm_zeus");

    if(var_928626a121064218) {
      damage *= var_18e2266ff0e121f5;
    }

    var_a9a126b53752ab54 = issubstr(params.sweapon.basename, "lm_hildr");

    if(var_a9a126b53752ab54) {
      damage *= var_ca16f864fec9a903;
    }
  } else if(arraycontains(["pistol"], params.sweapon.classname)) {
    damage *= 1;
  } else if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= var_23861e4bdfd87d52;
    var_29858f9ff29b100a = issubstr(params.sweapon.basename, "akita");
    var_b29cbfb7043bdd43 = issubstr(params.sweapon.basename, "vulture");
    var_d8ca509d3d7f4be8 = issubstr(params.sweapon.basename, "sh_corso");
    var_340c80c7a971a19 = issubstr(params.sweapon.basename, "sh_shepherd");
    var_582f9da02f8dae0f = issubstr(params.sweapon.basename, "sh_terrier");

    if(var_b29cbfb7043bdd43) {
      damage *= var_5224d35948c59281;
    } else if(var_29858f9ff29b100a) {
      damage *= var_20ad41a7190f3038;
    } else if(var_d8ca509d3d7f4be8) {
      damage *= var_44534fdcf7bf3e3e;
    } else if(var_340c80c7a971a19) {
      damage *= var_908e47d7962b0ec7;
    } else if(var_582f9da02f8dae0f) {
      damage *= var_c33aa7ef17cfe845;
    }

    var_60aa7bde8e31bcd0 = issubstr(params.sweapon.attachments, "akimbo_pi");

    if(var_60aa7bde8e31bcd0) {
      damage *= var_4f79672e8ec957ce;
    }
  } else if(arraycontains(["rifle"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    var_a0df86d8bc58209c = issubstr(params.sweapon.basename, "remote_robot_arm_gun");

    if(var_a0df86d8bc58209c) {
      damage *= var_29e58edec3b15252;
    } else {
      damage *= var_5ed48d2a95f6cd41;
    }

    var_b564b55a357ad0a = issubstr(params.sweapon.basename, "ar_albatross");

    if(var_b564b55a357ad0a) {
      damage *= var_83d37edf201b2cfd;
    }

    var_e21b89a1a48eda24 = issubstr(params.sweapon.basename, "ar_egret");

    if(var_e21b89a1a48eda24) {
      damage *= var_95511d95a93958e7;
    }

    var_9b71ed22ad8b7a11 = issubstr(params.sweapon.basename, "ar_finch");

    if(var_9b71ed22ad8b7a11) {
      damage *= var_e5ee15bc1309375a;
    }

    var_2a51c3aa6c24cbdd = issubstr(params.sweapon.basename, "ar_heron");

    if(var_2a51c3aa6c24cbdd) {
      damage *= var_66b304267f9502e;

      if(var_b7efce88c325c6ee) {
        damage *= var_741aaacb780e3fcb;
      }
    }

    var_d2f5e7854e17e59c = issubstr(params.sweapon.basename, "ar_macaw");

    if(var_d2f5e7854e17e59c) {
      damage *= var_d425946c0ecce92b;
    }

    var_c6591c705a2d6871 = issubstr(params.sweapon.basename, "ar_kiwi");

    if(var_c6591c705a2d6871) {
      damage *= var_7de7ff1e14998598;
    }

    var_bcac5e82fe0848e = issubstr(params.sweapon.basename, "ar_emu");

    if(var_bcac5e82fe0848e) {
      damage *= var_b32d5c9566b620f9;
    }

    var_22804e07a2a1c56c = issubstr(params.sweapon.basename, "dm_kara");

    if(var_22804e07a2a1c56c) {
      damage *= var_fa6ae129f40e640d;

      if(var_b7efce88c325c6ee) {
        damage *= var_3a0dd038443396ba;
      }
    }
  } else if(arraycontains(["sniper"], params.sweapon.classname)) {
    damage *= var_aae5e4d2b6570d56;
    var_8a43871038dc6168 = issubstr(params.sweapon.basename, "sn_drake");
    var_69693f78dd52645d = issubstr(params.sweapon.basename, "sn_aden");
    var_53b88c53bcb5a948 = issubstr(params.sweapon.basename, "sn_caspian");
    var_f8ce92563efe07d0 = issubstr(params.sweapon.basename, "sn_coral");

    if(var_8a43871038dc6168) {
      damage *= var_4b7fa7312581b7d3;
    } else if(var_69693f78dd52645d) {
      damage *= var_9a4640a410338ccc;
    } else if(var_53b88c53bcb5a948) {
      damage *= var_db3bf1b6cee753a3;
    } else if(var_f8ce92563efe07d0) {
      damage *= var_77ef519a48ec9faf;
    }
  } else if(arraycontains(["smg"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_3f56cee67435a21e;
    var_a0793264c690be57 = issubstr(params.sweapon.attachments, "akimbo_sm");

    if(var_a0793264c690be57) {
      damage *= var_1b8b28636737013e;
    }

    var_8ac364248fe9da03 = issubstr(params.sweapon.basename, "sm_orca");
    var_2c4d0ef07c7b125f = issubstr(params.sweapon.basename, "sm_cobra");
    var_6be2efa37f2d3915 = issubstr(params.sweapon.basename, "sm_hyena");
    var_4ed004c75b6bb987 = issubstr(params.sweapon.basename, "sm_stoat");
    var_6f864e32448705a1 = issubstr(params.sweapon.basename, "sm_komodo");
    var_a460b22a1a51592f = issubstr(params.sweapon.basename, "sm_mammoth");
    var_99614ccf137caca2 = issubstr(params.sweapon.basename, "sm_marmot");
    var_781e96facb01fe60 = issubstr(params.sweapon.basename, "sm_otter");
    var_892ec3c5e970e683 = issubstr(params.sweapon.basename, "sm_puma");
    var_39f282945ecff933 = issubstr(params.sweapon.basename, "sm_serval");
    var_958786a6a63535e0 = issubstr(params.sweapon.basename, "sm_zebraexotic");
    var_22b6f1891552563e = issubstr(params.sweapon.basename, "sm_zebra") && !var_958786a6a63535e0;
    var_ea535479834326a5 = issubstr(params.sweapon.basename, "sm_civet");
    var_bef4a086c89f2d8d = issubstr(params.sweapon.basename, "sm_bengal");
    var_85cc380f1fded69d = issubstr(params.sweapon.basename, "sm_gecko");
    var_28bdf7213142e18c = issubstr(params.sweapon.basename, "sm_bear");

    if(var_8ac364248fe9da03) {
      damage *= var_64021406c1e284a4;
    } else if(var_2c4d0ef07c7b125f) {
      damage *= var_5ad4058fe42539a;
    } else if(var_6be2efa37f2d3915) {
      damage *= var_41d6ed60e93466cc;
    } else if(var_4ed004c75b6bb987) {
      damage *= var_4902ecca444e0a0a;
    } else if(var_6f864e32448705a1) {
      damage *= var_954e3c92eeaffe8a;
    } else if(var_a460b22a1a51592f) {
      damage *= var_1db18fb14b819f46;
    } else if(var_99614ccf137caca2) {
      damage *= var_bbeff31a90e06ee5;
    } else if(var_781e96facb01fe60) {
      damage *= var_a3ca9f131d6300f9;
    } else if(var_892ec3c5e970e683) {
      damage *= var_8519d2664696609c;
    } else if(var_39f282945ecff933) {
      damage *= var_b3b83a5ab245b7ec;
    } else if(var_958786a6a63535e0) {
      damage *= var_f5cdb22b4777022d;
    } else if(var_22b6f1891552563e) {
      damage *= var_171f46ae7095831b;
    } else if(var_ea535479834326a5) {
      damage *= var_a78294aeffce90c4;
    } else if(var_bef4a086c89f2d8d) {
      damage *= var_dcb0e656c9c82522;
    } else if(var_85cc380f1fded69d) {
      damage *= var_822e9de3dfba30c0;
    } else if(var_28bdf7213142e18c) {
      damage *= var_d60770d185f48ebf;
    }
  } else if(arraycontains(["dm"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_31ff27f24504c5c6;
    var_4f65840482bf7ff6 = issubstr(params.sweapon.basename, "tasman");

    if(var_4f65840482bf7ff6) {
      damage *= var_f53f8a2bd0180b20;
    }
  } else if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    iscrossbow = issubstr(params.sweapon.basename, "sl_crossbow");
    var_ba45de6833daade9 = issubstr(params.sweapon.basename, "ks_compound");
    var_7fdedb034882a3ec = issubstr(params.sweapon.basename, "zm_dinj");
    ismanglercannon = issubstr(params.sweapon.basename, "mangler_cannon");
    var_7a37c47ccd17a049 = issubstr(params.sweapon.basename, "ks_m202");

    if(iscrossbow) {
      damage *= var_d48cf9ae0101f824;

      if(var_b7efce88c325c6ee) {
        damage *= var_d38e60852f9d06ed;
      }
    } else if(var_ba45de6833daade9) {
      damage *= var_2735afaab8d7322e;

      if(var_b7efce88c325c6ee) {
        damage *= var_30e23d6f68aeab2f;
      }
    } else if(var_7fdedb034882a3ec) {
      damage *= var_9e7bf7adf451bc2d;
    } else if(ismanglercannon) {
      damage *= var_2557bd56e76450f8;
    } else if(var_7a37c47ccd17a049) {
      damage *= var_68e86b21c8631912;
    } else {
      damage *= var_4a0cd941a5b615d1;
    }

    var_562c41674ddeba29 = issubstr(params.sweapon.basename, "polis");

    if(var_562c41674ddeba29) {
      damage *= var_cef89d00885df997;
    }

    var_d9ed8920044cc488 = issubstr(params.sweapon.basename, "la_fang");

    if(var_d9ed8920044cc488) {
      damage *= var_4c06ef375c13ea1e;
    }

    var_48aa10609c585b05 = issubstr(params.sweapon.basename, "sl_atria");

    if(var_48aa10609c585b05) {
      damage *= var_cbe1b29ad713515f;
    }

    var_5d9f151ea0658f9a = issubstr(params.sweapon.basename, "sl_carina");

    if(var_5d9f151ea0658f9a) {
      damage *= var_59faf3eff2f9ce2c;
    }

    var_a276758289082bfd = issubstr(params.sweapon.basename, "sl_sargas");

    if(var_a276758289082bfd) {
      damage *= var_27290881d032efef;
    }
  } else if(arraycontains(["grenade"], params.sweapon.classname)) {
    var_d9e7bcfde8e48be5 = issubstr(params.sweapon.basename, "ground_drone_unit");

    if(var_d9e7bcfde8e48be5) {
      damage *= var_7156e77b2b8e5cd4;
    } else {
      damage *= var_2067935b2ea13ba;
    }

    var_8eecef15770573f8 = issubstr(params.sweapon.basename, "sl_nembus");

    if(var_8eecef15770573f8) {
      damage *= var_11ffd83c4978f00a;
    }

    if(issubstr(params.sweapon.basename, "blackhole_bomb")) {
      damage *= var_3b1f952caa88011e;
    }
  } else if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= var_b82b77be4fcfee13;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_a1cf6dbe0fdca896", 1);
    }
  } else if(arraycontains(["throwingknife"], params.sweapon.classname)) {
    damage *= 0.1;
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_3ebada185eff20f5", 1);
  }

  if(arraycontains(params.sweapon.attachments, "sat_ammo_50cal_ar_hawk") && var_b7efce88c325c6ee) {
    damage *= var_77b8b7d739653ade;
  }

  if(arraycontains(params.sweapon.attachments, "sat_underbarrel_shotgun_sn_caspian")) {
    damage *= var_40dcccd28b9da5b3;
  }

  if(issubstr(params.sweapon.basename, "oman")) {
    damage *= var_87adbecba0c9b50b;
  }

  if(issubstr(params.sweapon.basename, "sn_baltic")) {
    damage *= var_16ae1125a6a7d307;

    if(arraycontains(params.sweapon.attachments, "sat_ub_crossbar_sn_baltic")) {
      damage *= var_bcf3b1b24a202f81;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_atlas")) {
    damage *= var_e53b66a0bc564ac7;
  }

  if(issubstr(params.sweapon.basename, "pi_alcor")) {
    damage *= var_1ee624ee6ce0fe17;

    if(var_b7efce88c325c6ee) {
      damage *= var_9a63c8107d8fe6bc;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_orion")) {
    damage *= var_f68435a7c71028a9;

    if(var_b7efce88c325c6ee) {
      damage *= var_db0d136f8ce8451e;
    }
  }

  if(issubstr(params.sweapon.basename, "ks_smartgun")) {
    damage *= var_566f0c1cb686681a;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= var_807588323e023bd7;
  }

  if(issubstr(params.sweapon.basename, "deathmachine")) {
    damage *= var_522a1d4abc62ce0f;
  }

  if(issubstr(params.sweapon.basename, "handcannon")) {
    damage *= var_eea9c218978c30f4;
  }

  if(issubstr(params.sweapon.basename, "rcxd")) {
    damage *= var_34c2c73f8deec447;
  }

  if(issubstr(params.sweapon.basename, "remote_turret")) {
    damage *= var_3eb6b6a42968b839;
  }

  if(issubstr(params.sweapon.basename, "dark_flare")) {
    damage *= var_a431e097af9691a3;
  }

  if(issubstr(params.sweapon.basename, "energy_mine")) {
    damage *= var_c17444b1160dee5e;
  }

  if(issubstr(params.sweapon.basename, "tesla_storm")) {
    damage *= var_ca89c2ac79d513bd;
  }

  if(issubstr(params.sweapon.basename, "frost_blast")) {
    damage *= var_54d187cadce293b3;
  }

  if(issubstr(params.sweapon.basename, "wiley_fox_zm")) {
    damage *= var_83e7914eb22dcac7;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= var_b614da05a3be6674;
  }

  if(var_b7efce88c325c6ee && params.biscritical) {
    damage = min(damage, var_3f2e80330371bcc1);
  }

  if(!var_b7efce88c325c6ee && !var_a403464d6a6ce941 && !var_2428aee138922248 && !var_463a0a075d25ab80) {
    damage = min(damage, var_52eec01ca61dbf15);
  }

  return int(damage);
}

function private function_398ddf52ff57ea23(params) {
  var_fa73e4e06a81b041 = 0.8;
  var_cee395575559ddb9 = 3;
  var_bbb7a6d50d6904d1 = getdvarfloat(@ "hash_1ab5310a539fcea8", 1);
  var_28ed9c2f9f6aeb71 = getdvarfloat(@ "hash_2e6b735218c39c12", 0.2);
  var_52eec01ca61dbf15 = getdvarint(@ "hash_6f8b4871bc824e98", 6000);
  var_3f2e80330371bcc1 = getdvarint(@ "hash_895cee9ff490055d", 7500);
  var_66f4771e76a64f91 = 0.6;
  var_c5e0225cba147a92 = 0.8;
  var_d572e4d281047f87 = getdvarfloat(@ "hash_91b4e1cf870a034f", 2);
  var_91cfcc98a64c39a2 = getdvarfloat(@ "hash_ec69c4b450fd744", 0.09);
  var_b631402aa8a16af1 = getdvarfloat(@ "hash_f0e088ddc667978b", 1);
  var_f8365038e8bfe78a = getdvarfloat(@ "hash_d28a405e2e4ad52e", 1);
  var_a49aaaef48e2de2b = getdvarfloat(@ "hash_55663d428213efde", 1);
  var_f0edd71928ca1b53 = getdvarfloat(@ "hash_de0a743350c79bee", 0.5);
  var_ed407dcb475395c = getdvarfloat(@ "hash_baccbde4c018f2fd", 0.4);
  var_e6b3918506ea5e30 = getdvarfloat(@ "hash_3a45c4f26d9d3831", 0.6);
  var_aab51b6f81857f99 = getdvarfloat(@ "hash_24a037eab1116df0", 1.5);
  var_4a0cd941a5b615d1 = getdvarfloat(@ "hash_d2cbfe1effb88bd9", 1);
  var_23861e4bdfd87d52 = getdvarfloat(@ "hash_8f498fa9bb73f016", 1);
  var_5ed48d2a95f6cd41 = getdvarfloat(@ "hash_42b986a24518c733", 1);
  var_a3793f5fff89354d = getdvarfloat(@ "hash_b295df5863557b31", 1);
  var_31ff27f24504c5c6 = getdvarfloat(@ "hash_b47421d8c940c4da", 1);
  var_aae5e4d2b6570d56 = getdvarfloat(@ "hash_b081b6c9798ff636", 1);
  var_3f56cee67435a21e = getdvarfloat(@ "hash_9cff6f3b7ff76710", 1);
  var_1b8b28636737013e = getdvarfloat(@ "hash_d7087b298e6a7fa", 1);
  var_4f79672e8ec957ce = getdvarfloat(@ "hash_9ef7ffbead04d8d8", 1);
  var_cef89d00885df997 = getdvarfloat(@ "hash_37e00999983d3e52", 1);
  var_d48cf9ae0101f824 = getdvarfloat(@ "hash_9e16de243654871d", 1);
  var_2735afaab8d7322e = getdvarfloat(@ "hash_1d5c6e278d5c5203", 1);
  var_30e23d6f68aeab2f = getdvarfloat(@ "hash_c8b5d4daf718a942", 1);
  var_cbe1b29ad713515f = getdvarfloat(@ "hash_6b868917d898bf5a", 1);
  var_11ffd83c4978f00a = getdvarfloat(@ "hash_799eceef44465987", 1);
  var_27290881d032efef = getdvarfloat(@ "hash_3da914434c413f62", 1);
  var_20ad41a7190f3038 = getdvarfloat(@ "hash_3e8b7cfd7d58f671", 1);
  var_44534fdcf7bf3e3e = getdvarfloat(@ "hash_4e99d5ca9d097f1b", 1);
  var_908e47d7962b0ec7 = getdvarfloat(@ "hash_aba52f1f4cb6f602", 1);
  var_87adbecba0c9b50b = getdvarfloat(@ "hash_62c2116a0d46e026", 1);
  var_e53b66a0bc564ac7 = getdvarfloat(@ "hash_61fb69459cf6a632", 1);
  var_1ee624ee6ce0fe17 = getdvarfloat(@ "hash_c4b3706943221742", 1);
  var_9a63c8107d8fe6bc = getdvarfloat(@ "hash_f91e63bae010d8a5", 1);
  var_f68435a7c71028a9 = getdvarfloat(@ "hash_63d5d56aac4b8428", 1);
  var_db0d136f8ce8451e = getdvarfloat(@ "hash_90f8dfc284fabe5b", 1);
  var_fa6ae129f40e640d = getdvarfloat(@ "hash_acb4ceb7bd8cc37c", 0.75);
  var_3a0dd038443396ba = getdvarfloat(@ "hash_15e8b9383529ba07", 0.75);
  var_83d37edf201b2cfd = getdvarfloat(@ "hash_7bdba9bf34bc423c", 1);
  var_95511d95a93958e7 = getdvarfloat(@ "hash_970c2eeb1455a292", 1);
  var_e5ee15bc1309375a = getdvarfloat(@ "hash_aa07746b753bb7", 1);
  var_77b8b7d739653ade = getdvarfloat(@ "hash_4af3de52ee9f0b6b", 0.6);
  var_66b304267f9502e = getdvarfloat(@ "hash_b422fbf02fb63f03", 0.75);
  var_741aaacb780e3fcb = getdvarfloat(@ "hash_4d9a0d2bbde80d46", 0.65);
  var_d425946c0ecce92b = getdvarfloat(@ "hash_baf8495dedca6166", 1);
  var_7de7ff1e14998598 = getdvarfloat(@ "hash_34cefd9dc7ce7e69", 1);
  var_e8ac91a5ef2b0fd1 = getdvarfloat(@ "hash_6a2994a6361329a8", 1);
  var_f835858b1b1cbcca = getdvarfloat(@ "hash_a5d85ae6e405dc17", 0.8);
  var_ca16f864fec9a903 = getdvarfloat(@ "hash_b59a9c94a2fe1a3e", 1);
  var_18e2266ff0e121f5 = getdvarfloat(@ "hash_5e65af570b058a44", 1);
  var_64021406c1e284a4 = getdvarfloat(@ "hash_5cc57c8658b237dd", 1);
  var_dcb0e656c9c82522 = getdvarfloat(@ "hash_83bfd42da9241e1f", 1);
  var_822e9de3dfba30c0 = getdvarfloat(@ "hash_b4e2c18342a806b1", 1);
  var_d60770d185f48ebf = getdvarfloat(@ "hash_6fc9a6502c57f5e2", 1);
  var_5ad4058fe42539a = getdvarfloat(@ "hash_d18d4eeb287581c7", 1);
  var_41d6ed60e93466cc = getdvarfloat(@ "hash_32983dd2669ba455", 1);
  var_4902ecca444e0a0a = getdvarfloat(@ "hash_aef56c13a4b65f27", 1);
  var_954e3c92eeaffe8a = getdvarfloat(@ "hash_a9e19c15046d76ef", 1);
  var_1db18fb14b819f46 = getdvarfloat(@ "hash_40aab45df8ec3853", 1);
  var_bbeff31a90e06ee5 = getdvarfloat(@ "hash_704098c7b1367b4c", 1);
  var_a3ca9f131d6300f9 = getdvarfloat(@ "hash_23791e9a6f5d0ae8", 1);
  var_8519d2664696609c = getdvarfloat(@ "hash_4c48389a5f77ddcd", 1);
  var_b3b83a5ab245b7ec = getdvarfloat(@ "hash_1d2d63d74a85af35", 1);
  var_171f46ae7095831b = getdvarfloat(@ "hash_47361e7efdd6f1a6", 1);
  var_f5cdb22b4777022d = getdvarfloat(@ "hash_f78701f61ee5e00c", 1);
  var_4b7fa7312581b7d3 = getdvarfloat(@ "hash_933928a40d8cd396", 0.7);
  var_16ae1125a6a7d307 = getdvarfloat(@ "hash_60d4a941ab0f4e32", 0.6);
  var_bcf3b1b24a202f81 = getdvarfloat(@ "hash_76bebbc8f98b0f30", 0.55);
  var_9a4640a410338ccc = getdvarfloat(@ "hash_9e1027efd1365965", 1);
  var_db3bf1b6cee753a3 = getdvarfloat(@ "hash_8cc0e6da8dd5d2be", 0.8);
  var_40dcccd28b9da5b3 = getdvarfloat(@ "hash_c00c8eb8d832debe", 0.25);
  var_77ef519a48ec9faf = getdvarfloat(@ "hash_3861108ff66f8292", 1);
  var_5224d35948c59281 = getdvarfloat(@ "hash_7e0214a5adc9dc18", 1);
  var_f53f8a2bd0180b20 = getdvarfloat(@ "hash_e23c7039b29e3371", 0.8);
  var_c33aa7ef17cfe845 = getdvarfloat(@ "hash_cfed6aac55a9904", 0.8);
  var_4c06ef375c13ea1e = getdvarfloat(@ "hash_83513fb79a558733", 1);
  var_b32d5c9566b620f9 = getdvarfloat(@ "hash_76ca71baf64a7d08", 1);
  var_a78294aeffce90c4 = getdvarfloat(@ "hash_c37c900faf874215", 1);
  var_59faf3eff2f9ce2c = getdvarfloat(@ "hash_f398bfbb8ebf5955", 1);
  var_b614da05a3be6674 = getdvarfloat(@ "hash_dfd5d83745c5788d", 1);
  var_34c2c73f8deec447 = getdvarfloat(@ "hash_a9615c749144fde2", 1);
  var_3eb6b6a42968b839 = getdvarfloat(@ "hash_61206ecef798b130", 1);
  var_807588323e023bd7 = getdvarfloat(@ "hash_bfcbc3c41d5bc9ba", 0.6);
  var_522a1d4abc62ce0f = getdvarfloat(@ "hash_aca7ba221ab79c12", 0.125);
  var_eea9c218978c30f4 = getdvarfloat(@ "hash_4343328d5af6cadd", 0.1);
  var_b82b77be4fcfee13 = getdvarfloat(@ "hash_e181451faf427e76", 0.4);
  var_9e7bf7adf451bc2d = getdvarfloat(@ "hash_69a5e54e4f49e074", 0.8);
  var_2557bd56e76450f8 = getdvarfloat(@ "hash_36f1dce731c124a1", 0.7);
  var_68e86b21c8631912 = getdvarfloat(@ "hash_176a4b88ba3c513f", 0.32);
  var_29e58edec3b15252 = getdvarfloat(@ "hash_1f83966c66c99a4f", 0.25);
  var_566f0c1cb686681a = getdvarfloat(@ "hash_b51a9293a8ce2e97", 0.2);
  var_7156e77b2b8e5cd4 = getdvarfloat(@ "hash_40374038241c7d8d", 0.4);
  var_a431e097af9691a3 = getdvarfloat(@ "hash_25d743414471c1be", 1);
  var_c17444b1160dee5e = getdvarfloat(@ "hash_3e1c9aca20fd076b", 1);
  var_ca89c2ac79d513bd = getdvarfloat(@ "hash_16521cadbf31812c", 1);
  var_54d187cadce293b3 = getdvarfloat(@ "hash_902eddee801b6dde", 1);
  var_83e7914eb22dcac7 = getdvarfloat(@ "hash_208f6591c5057222", 1);
  var_2067935b2ea13ba = getdvarfloat(@ "hash_dac13dae406e738f", 1);
  var_3b1f952caa88011e = getdvarfloat(@ "hash_8fd9bd6cbe73d0bb", 1);
  damage = params.idamage;
  params.var_d3006097a8584457 = 1;

  if(params.shitloc == "head") {
    damage *= var_28ed9c2f9f6aeb71;
  }

  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");
  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);
  var_2428aee138922248 = arraycontains(["sniper"], params.sweapon.classname);

  if(var_b7efce88c325c6ee) {
    damage *= var_bbb7a6d50d6904d1;
  }

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= var_cee395575559ddb9) {
      damage *= var_fa73e4e06a81b041;
    }

    if(paplevel >= 4) {
      damage *= var_66f4771e76a64f91;
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"getplayerweaponrarity") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    rarity = params.eattacker namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.sweapon);

    if(rarity == 5 && !var_463a0a075d25ab80) {
      damage *= var_c5e0225cba147a92;
    }
  }

  if(var_463a0a075d25ab80) {
    damage *= var_d572e4d281047f87;
    var_b2d0da2695d9094c = issubstr(params.sweapon.basename, "sat_ww_scarab");

    if(var_b2d0da2695d9094c) {
      damage *= var_91cfcc98a64c39a2;

      if(var_a403464d6a6ce941) {
        damage *= var_b631402aa8a16af1;
      } else if(var_b7efce88c325c6ee) {
        damage *= var_f8365038e8bfe78a;
      }
    }

    var_4e091729df7acf5d = issubstr(params.sweapon.basename, "raygun") && !issubstr(params.sweapon.basename, "raygunmark2");

    if(var_4e091729df7acf5d) {
      damage *= var_a49aaaef48e2de2b;
    }

    var_6afa0b0478dd143c = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "raygunmark2");

    if(var_6afa0b0478dd143c) {
      damage *= var_f0edd71928ca1b53;

      if(var_b7efce88c325c6ee) {
        damage *= var_ed407dcb475395c;
      }
    }

    var_908d98d2915e12af = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "sat_ww_firefly");

    if(var_908d98d2915e12af) {
      damage *= var_e6b3918506ea5e30;

      if(var_b7efce88c325c6ee) {
        damage *= var_aab51b6f81857f99;
      }
    }
  }

  if(arraycontains(["mg"], params.sweapon.classname)) {
    damage *= var_a3793f5fff89354d;
    var_97497870082defe6 = issubstr(params.sweapon.basename, "lm_hades");

    if(var_97497870082defe6) {
      damage *= var_e8ac91a5ef2b0fd1;
    }

    var_a95df4abd89a0a73 = issubstr(params.sweapon.basename, "lm_typhon");

    if(var_a95df4abd89a0a73) {
      damage *= var_f835858b1b1cbcca;
    }

    var_928626a121064218 = issubstr(params.sweapon.basename, "lm_zeus");

    if(var_928626a121064218) {
      damage *= var_18e2266ff0e121f5;
    }

    var_a9a126b53752ab54 = issubstr(params.sweapon.basename, "lm_hildr");

    if(var_a9a126b53752ab54) {
      damage *= var_ca16f864fec9a903;
    }
  } else if(arraycontains(["pistol"], params.sweapon.classname)) {
    damage *= 1;
  } else if(arraycontains(["spread"], params.sweapon.classname)) {
    damage *= var_23861e4bdfd87d52;
    var_29858f9ff29b100a = issubstr(params.sweapon.basename, "akita");
    var_b29cbfb7043bdd43 = issubstr(params.sweapon.basename, "vulture");
    var_d8ca509d3d7f4be8 = issubstr(params.sweapon.basename, "sh_corso");
    var_340c80c7a971a19 = issubstr(params.sweapon.basename, "sh_shepherd");
    var_582f9da02f8dae0f = issubstr(params.sweapon.basename, "sh_terrier");

    if(var_b29cbfb7043bdd43) {
      damage *= var_5224d35948c59281;
    } else if(var_29858f9ff29b100a) {
      damage *= var_20ad41a7190f3038;
    } else if(var_d8ca509d3d7f4be8) {
      damage *= var_44534fdcf7bf3e3e;
    } else if(var_340c80c7a971a19) {
      damage *= var_908e47d7962b0ec7;
    } else if(var_582f9da02f8dae0f) {
      damage *= var_c33aa7ef17cfe845;
    }

    var_60aa7bde8e31bcd0 = issubstr(params.sweapon.attachments, "akimbo_pi");

    if(var_60aa7bde8e31bcd0) {
      damage *= var_4f79672e8ec957ce;
    }
  } else if(arraycontains(["rifle"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    var_a0df86d8bc58209c = issubstr(params.sweapon.basename, "remote_robot_arm_gun");

    if(var_a0df86d8bc58209c) {
      damage *= var_29e58edec3b15252;
    } else {
      damage *= var_5ed48d2a95f6cd41;
    }

    var_b564b55a357ad0a = issubstr(params.sweapon.basename, "ar_albatross");

    if(var_b564b55a357ad0a) {
      damage *= var_83d37edf201b2cfd;
    }

    var_e21b89a1a48eda24 = issubstr(params.sweapon.basename, "ar_egret");

    if(var_e21b89a1a48eda24) {
      damage *= var_95511d95a93958e7;
    }

    var_9b71ed22ad8b7a11 = issubstr(params.sweapon.basename, "ar_finch");

    if(var_9b71ed22ad8b7a11) {
      damage *= var_e5ee15bc1309375a;
    }

    var_2a51c3aa6c24cbdd = issubstr(params.sweapon.basename, "ar_heron");

    if(var_2a51c3aa6c24cbdd) {
      damage *= var_66b304267f9502e;

      if(var_b7efce88c325c6ee) {
        damage *= var_741aaacb780e3fcb;
      }
    }

    var_d2f5e7854e17e59c = issubstr(params.sweapon.basename, "ar_macaw");

    if(var_d2f5e7854e17e59c) {
      damage *= var_d425946c0ecce92b;
    }

    var_c6591c705a2d6871 = issubstr(params.sweapon.basename, "ar_kiwi");

    if(var_c6591c705a2d6871) {
      damage *= var_7de7ff1e14998598;
    }

    var_bcac5e82fe0848e = issubstr(params.sweapon.basename, "ar_emu");

    if(var_bcac5e82fe0848e) {
      damage *= var_b32d5c9566b620f9;
    }

    var_22804e07a2a1c56c = issubstr(params.sweapon.basename, "dm_kara");

    if(var_22804e07a2a1c56c) {
      damage *= var_fa6ae129f40e640d;

      if(var_b7efce88c325c6ee) {
        damage *= var_3a0dd038443396ba;
      }
    }
  } else if(arraycontains(["sniper"], params.sweapon.classname)) {
    damage *= var_aae5e4d2b6570d56;
    var_8a43871038dc6168 = issubstr(params.sweapon.basename, "sn_drake");
    var_69693f78dd52645d = issubstr(params.sweapon.basename, "sn_aden");
    var_53b88c53bcb5a948 = issubstr(params.sweapon.basename, "sn_caspian");
    var_f8ce92563efe07d0 = issubstr(params.sweapon.basename, "sn_coral");

    if(var_8a43871038dc6168) {
      damage *= var_4b7fa7312581b7d3;
    } else if(var_69693f78dd52645d) {
      damage *= var_9a4640a410338ccc;
    } else if(var_53b88c53bcb5a948) {
      damage *= var_db3bf1b6cee753a3;
    } else if(var_f8ce92563efe07d0) {
      damage *= var_77ef519a48ec9faf;
    }
  } else if(arraycontains(["smg"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_3f56cee67435a21e;
    var_a0793264c690be57 = issubstr(params.sweapon.attachments, "akimbo_sm");

    if(var_a0793264c690be57) {
      damage *= var_1b8b28636737013e;
    }

    var_8ac364248fe9da03 = issubstr(params.sweapon.basename, "sm_orca");
    var_2c4d0ef07c7b125f = issubstr(params.sweapon.basename, "sm_cobra");
    var_6be2efa37f2d3915 = issubstr(params.sweapon.basename, "sm_hyena");
    var_4ed004c75b6bb987 = issubstr(params.sweapon.basename, "sm_stoat");
    var_6f864e32448705a1 = issubstr(params.sweapon.basename, "sm_komodo");
    var_a460b22a1a51592f = issubstr(params.sweapon.basename, "sm_mammoth");
    var_99614ccf137caca2 = issubstr(params.sweapon.basename, "sm_marmot");
    var_781e96facb01fe60 = issubstr(params.sweapon.basename, "sm_otter");
    var_892ec3c5e970e683 = issubstr(params.sweapon.basename, "sm_puma");
    var_39f282945ecff933 = issubstr(params.sweapon.basename, "sm_serval");
    var_958786a6a63535e0 = issubstr(params.sweapon.basename, "sm_zebraexotic");
    var_22b6f1891552563e = issubstr(params.sweapon.basename, "sm_zebra") && !var_958786a6a63535e0;
    var_ea535479834326a5 = issubstr(params.sweapon.basename, "sm_civet");
    var_bef4a086c89f2d8d = issubstr(params.sweapon.basename, "sm_bengal");
    var_85cc380f1fded69d = issubstr(params.sweapon.basename, "sm_gecko");
    var_28bdf7213142e18c = issubstr(params.sweapon.basename, "sm_bear");

    if(var_8ac364248fe9da03) {
      damage *= var_64021406c1e284a4;
    } else if(var_2c4d0ef07c7b125f) {
      damage *= var_5ad4058fe42539a;
    } else if(var_6be2efa37f2d3915) {
      damage *= var_41d6ed60e93466cc;
    } else if(var_4ed004c75b6bb987) {
      damage *= var_4902ecca444e0a0a;
    } else if(var_6f864e32448705a1) {
      damage *= var_954e3c92eeaffe8a;
    } else if(var_a460b22a1a51592f) {
      damage *= var_1db18fb14b819f46;
    } else if(var_99614ccf137caca2) {
      damage *= var_bbeff31a90e06ee5;
    } else if(var_781e96facb01fe60) {
      damage *= var_a3ca9f131d6300f9;
    } else if(var_892ec3c5e970e683) {
      damage *= var_8519d2664696609c;
    } else if(var_39f282945ecff933) {
      damage *= var_b3b83a5ab245b7ec;
    } else if(var_958786a6a63535e0) {
      damage *= var_f5cdb22b4777022d;
    } else if(var_22b6f1891552563e) {
      damage *= var_171f46ae7095831b;
    } else if(var_ea535479834326a5) {
      damage *= var_a78294aeffce90c4;
    } else if(var_bef4a086c89f2d8d) {
      damage *= var_dcb0e656c9c82522;
    } else if(var_85cc380f1fded69d) {
      damage *= var_822e9de3dfba30c0;
    } else if(var_28bdf7213142e18c) {
      damage *= var_d60770d185f48ebf;
    }
  } else if(arraycontains(["dm"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_31ff27f24504c5c6;
    var_4f65840482bf7ff6 = issubstr(params.sweapon.basename, "tasman");

    if(var_4f65840482bf7ff6) {
      damage *= var_f53f8a2bd0180b20;
    }
  } else if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    iscrossbow = issubstr(params.sweapon.basename, "sl_crossbow");
    var_ba45de6833daade9 = issubstr(params.sweapon.basename, "ks_compound");
    var_7fdedb034882a3ec = issubstr(params.sweapon.basename, "zm_dinj");
    ismanglercannon = issubstr(params.sweapon.basename, "mangler_cannon");
    var_7a37c47ccd17a049 = issubstr(params.sweapon.basename, "ks_m202");

    if(iscrossbow) {
      damage *= var_d48cf9ae0101f824;
    } else if(var_ba45de6833daade9) {
      damage *= var_2735afaab8d7322e;

      if(var_b7efce88c325c6ee) {
        damage *= var_30e23d6f68aeab2f;
      }
    } else if(var_7fdedb034882a3ec) {
      damage *= var_9e7bf7adf451bc2d;
    } else if(ismanglercannon) {
      damage *= var_2557bd56e76450f8;
    } else if(var_7a37c47ccd17a049) {
      damage *= var_68e86b21c8631912;
    } else {
      damage *= var_4a0cd941a5b615d1;
    }

    var_562c41674ddeba29 = issubstr(params.sweapon.basename, "polis");

    if(var_562c41674ddeba29) {
      damage *= var_cef89d00885df997;
    }

    var_d9ed8920044cc488 = issubstr(params.sweapon.basename, "la_fang");

    if(var_d9ed8920044cc488) {
      damage *= var_4c06ef375c13ea1e;
    }

    var_48aa10609c585b05 = issubstr(params.sweapon.basename, "sl_atria");

    if(var_48aa10609c585b05) {
      damage *= var_cbe1b29ad713515f;
    }

    var_5d9f151ea0658f9a = issubstr(params.sweapon.basename, "sl_carina");

    if(var_5d9f151ea0658f9a) {
      damage *= var_59faf3eff2f9ce2c;
    }

    var_a276758289082bfd = issubstr(params.sweapon.basename, "sl_sargas");

    if(var_a276758289082bfd) {
      damage *= var_27290881d032efef;
    }
  } else if(arraycontains(["grenade"], params.sweapon.classname)) {
    var_d9e7bcfde8e48be5 = issubstr(params.sweapon.basename, "ground_drone_unit");

    if(var_d9e7bcfde8e48be5) {
      damage *= var_7156e77b2b8e5cd4;
    } else {
      damage *= var_2067935b2ea13ba;
    }

    var_8eecef15770573f8 = issubstr(params.sweapon.basename, "sl_nembus");

    if(var_8eecef15770573f8) {
      damage *= var_11ffd83c4978f00a;
    }

    if(issubstr(params.sweapon.basename, "blackhole_bomb")) {
      damage *= var_3b1f952caa88011e;
    }
  } else if(arraycontains(["turret"], params.sweapon.classname)) {
    damage *= var_b82b77be4fcfee13;

    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_dae0079006669d3f", 1);
    }
  } else if(arraycontains(["throwingknife"], params.sweapon.classname)) {
    damage *= 0.1;
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_4fe2648cf3326332", 1);
  }

  if(arraycontains(params.sweapon.attachments, "sat_ammo_50cal_ar_hawk") && var_b7efce88c325c6ee) {
    damage *= var_77b8b7d739653ade;
  }

  if(arraycontains(params.sweapon.attachments, "sat_underbarrel_shotgun_sn_caspian")) {
    damage *= var_40dcccd28b9da5b3;
  }

  if(issubstr(params.sweapon.basename, "oman")) {
    damage *= var_87adbecba0c9b50b;
  }

  if(issubstr(params.sweapon.basename, "sn_baltic")) {
    damage *= var_16ae1125a6a7d307;

    if(arraycontains(params.sweapon.attachments, "sat_ub_crossbar_sn_baltic")) {
      damage *= var_bcf3b1b24a202f81;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_atlas")) {
    damage *= var_e53b66a0bc564ac7;
  }

  if(issubstr(params.sweapon.basename, "pi_alcor")) {
    damage *= var_1ee624ee6ce0fe17;

    if(var_b7efce88c325c6ee) {
      damage *= var_9a63c8107d8fe6bc;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_orion")) {
    damage *= var_f68435a7c71028a9;

    if(var_b7efce88c325c6ee) {
      damage *= var_db0d136f8ce8451e;
    }
  }

  if(issubstr(params.sweapon.basename, "ks_smartgun")) {
    damage *= var_566f0c1cb686681a;
  }

  if(issubstr(params.sweapon.basename, "warmachine")) {
    damage *= var_807588323e023bd7;
  }

  if(issubstr(params.sweapon.basename, "deathmachine")) {
    damage *= var_522a1d4abc62ce0f;
  }

  if(issubstr(params.sweapon.basename, "handcannon")) {
    damage *= var_eea9c218978c30f4;
  }

  if(issubstr(params.sweapon.basename, "rcxd")) {
    damage *= var_34c2c73f8deec447;
  }

  if(issubstr(params.sweapon.basename, "remote_turret")) {
    damage *= var_3eb6b6a42968b839;
  }

  if(issubstr(params.sweapon.basename, "dark_flare")) {
    damage *= var_a431e097af9691a3;
  }

  if(issubstr(params.sweapon.basename, "energy_mine")) {
    damage *= var_c17444b1160dee5e;
  }

  if(issubstr(params.sweapon.basename, "tesla_storm")) {
    damage *= var_ca89c2ac79d513bd;
  }

  if(issubstr(params.sweapon.basename, "frost_blast")) {
    damage *= var_54d187cadce293b3;
  }

  if(issubstr(params.sweapon.basename, "wiley_fox_zm")) {
    damage *= var_83e7914eb22dcac7;
  }

  if(params.smeansofdeath == "MOD_MELEE" || params.sweapon.ismelee) {
    damage *= var_b614da05a3be6674;
  }

  if(var_b7efce88c325c6ee && params.biscritical) {
    damage = min(damage, var_3f2e80330371bcc1);
  }

  if(!var_b7efce88c325c6ee && !var_a403464d6a6ce941 && !var_2428aee138922248 && !var_463a0a075d25ab80) {
    damage = min(damage, var_52eec01ca61dbf15);
  }

  if(damage >= self.health) {
    if(namespace_f0563419ebc8af00::function_ca93a70756d80278()) {
      self.health = int(self.maxhealth * 0.005);
    } else {
      val::reset_all("zombie_triton_br");
      self kill(self.origin, params.eattacker, params.einflictor, params.smeansofdeath, params.objweapon);
    }
  }

  return int(damage);
}

function private function_3ed3221152f54b0a(params) {
  var_bbb7a6d50d6904d1 = getdvarfloat(@ "hash_d678f415ce745807", 1);
  var_28ed9c2f9f6aeb71 = getdvarfloat(@ "hash_f0e52493b7530ff1", 0.25);
  var_52eec01ca61dbf15 = getdvarint(@ "hash_936e45f69aa55311", 6000);
  var_3f2e80330371bcc1 = getdvarint(@ "hash_635f3cd834cd3fb4", 7500);
  var_66f4771e76a64f91 = 0.6;
  var_91cfcc98a64c39a2 = getdvarfloat(@ "hash_f0dc5239cde524b", 0.09);
  var_b631402aa8a16af1 = getdvarfloat(@ "hash_c01c32d595480574", 1);
  var_f8365038e8bfe78a = getdvarfloat(@ "hash_33f500266e8848c3", 1);
  var_e6b3918506ea5e30 = getdvarfloat(@ "hash_37aa6082214d5c16", 0.6);
  var_31ff27f24504c5c6 = getdvarfloat(@ "hash_e8e6f9566e5251a5", 1);
  var_aae5e4d2b6570d56 = getdvarfloat(@ "hash_464c9a4dd674d5d1", 1);
  var_3f56cee67435a21e = getdvarfloat(@ "hash_8aef143f14a14079", 1);
  var_1b8b28636737013e = getdvarfloat(@ "hash_ae359ffa426963b9", 1);
  var_4f79672e8ec957ce = getdvarfloat(@ "hash_8a93cd09d459534d", 1);
  var_d48cf9ae0101f824 = getdvarfloat(@ "hash_7fef81d8b5bc0ef4", 1);
  var_2735afaab8d7322e = getdvarfloat(@ "hash_a9da4879ca161d6e", 1);
  var_30e23d6f68aeab2f = getdvarfloat(@ "hash_cea47206a27c4f7d", 1);
  var_cbe1b29ad713515f = getdvarfloat(@ "hash_93f2efbde5dbd161", 1);
  var_11ffd83c4978f00a = getdvarfloat(@ "hash_f3a3748492da13b6", 1);
  var_27290881d032efef = getdvarfloat(@ "hash_d60898dfd9a73c4f", 1);
  var_44534fdcf7bf3e3e = getdvarfloat(@ "hash_a143c92acfe83cd6", 1);
  var_908e47d7962b0ec7 = getdvarfloat(@ "hash_a794410d1f1782d5", 1);
  var_e53b66a0bc564ac7 = getdvarfloat(@ "hash_ec670bc497a73341", 1);
  var_1ee624ee6ce0fe17 = getdvarfloat(@ "hash_e2b16313728cf45", 1);
  var_9a63c8107d8fe6bc = getdvarfloat(@ "hash_ab0e78179665d120", 1);
  var_f68435a7c71028a9 = getdvarfloat(@ "hash_68aff0cd190e883f", 1);
  var_db0d136f8ce8451e = getdvarfloat(@ "hash_e5dc5b3021297dfa", 1);
  var_fa6ae129f40e640d = getdvarfloat(@ "hash_6313b557baa90e35", 0.75);
  var_3a0dd038443396ba = getdvarfloat(@ "hash_297d477d289889c0", 0.75);
  var_83d37edf201b2cfd = getdvarfloat(@ "hash_a0a116824193631b", 1);
  var_95511d95a93958e7 = getdvarfloat(@ "hash_622feb871db9e095", 1);
  var_e5ee15bc1309375a = getdvarfloat(@ "hash_47ddb1d9a5eeb6ec", 1);
  var_77b8b7d739653ade = getdvarfloat(@ "hash_6a0c46864f0da8", 0.6);
  var_66b304267f9502e = getdvarfloat(@ "hash_abe10cd71bf64b80", 0.75);
  var_741aaacb780e3fcb = getdvarfloat(@ "hash_ef2b1621dba286a3", 0.65);
  var_d425946c0ecce92b = getdvarfloat(@ "hash_603af0ea30b03955", 1);
  var_7de7ff1e14998598 = getdvarfloat(@ "hash_644b7dee7070abf4", 1);
  var_e8ac91a5ef2b0fd1 = getdvarfloat(@ "hash_ca9ccbb62fa016b3", 1);
  var_f835858b1b1cbcca = getdvarfloat(@ "hash_63335c8683948366", 0.8);
  var_ca16f864fec9a903 = getdvarfloat(@ "hash_37adb8d3e1b96725", 1);
  var_18e2266ff0e121f5 = getdvarfloat(@ "hash_ba5f2aef25c3949", 1);
  var_64021406c1e284a4 = getdvarfloat(@ "hash_e0ab27a543dec35c", 1);
  var_dcb0e656c9c82522 = getdvarfloat(@ "hash_b82c639f395ec28a", 1);
  var_822e9de3dfba30c0 = getdvarfloat(@ "hash_7d8edc104060376a", 1);
  var_d60770d185f48ebf = getdvarfloat(@ "hash_2ee3bd199cafe013", 1);
  var_5ad4058fe42539a = getdvarfloat(@ "hash_57a3608001107288", 1);
  var_41d6ed60e93466cc = getdvarfloat(@ "hash_a08fefda21d5e0a2", 1);
  var_4902ecca444e0a0a = getdvarfloat(@ "hash_ff1090d5059e2f80", 1);
  var_954e3c92eeaffe8a = getdvarfloat(@ "hash_198cba720fa17b6e", 1);
  var_1db18fb14b819f46 = getdvarfloat(@ "hash_85e7a206b1f9c2b8", 1);
  var_bbeff31a90e06ee5 = getdvarfloat(@ "hash_91740631f6032595", 1);
  var_a3ca9f131d6300f9 = getdvarfloat(@ "hash_e0e0d017d15ffeb7", 1);
  var_8519d2664696609c = getdvarfloat(@ "hash_f820994432eb081c", 1);
  var_b3b83a5ab245b7ec = getdvarfloat(@ "hash_5c4bfd725a35170c", 1);
  var_171f46ae7095831b = getdvarfloat(@ "hash_3a7c0679ffe88751", 1);
  var_f5cdb22b4777022d = getdvarfloat(@ "hash_f848c6a45ef64e7", 1);
  var_4b7fa7312581b7d3 = getdvarfloat(@ "hash_b20aa58eede04855", 0.7);
  var_16ae1125a6a7d307 = getdvarfloat(@ "hash_567e34d98a97bc7f", 0.6);
  var_bcf3b1b24a202f81 = getdvarfloat(@ "hash_15261d9ecdd39ebb", 0.55);
  var_9a4640a410338ccc = getdvarfloat(@ "hash_5aba7a7158a3ff80", 1);
  var_db3bf1b6cee753a3 = getdvarfloat(@ "hash_505fccc8f652cc49", 0.8);
  var_40dcccd28b9da5b3 = getdvarfloat(@ "hash_2c26c90258370073", 0.25);
  var_77ef519a48ec9faf = getdvarfloat(@ "hash_d46d59d25621d6a1", 1);
  var_5224d35948c59281 = getdvarfloat(@ "hash_a8a9772cb139d9eb", 1);
  var_f53f8a2bd0180b20 = getdvarfloat(@ "hash_480efff407d5d5dc", 0.8);
  var_c33aa7ef17cfe845 = getdvarfloat(@ "hash_e468ae9ed047b063", 0.8);
  var_4c06ef375c13ea1e = getdvarfloat(@ "hash_53acbd5117631566", 1);
  var_b32d5c9566b620f9 = getdvarfloat(@ "hash_61a26f4bbaddfad3", 1);
  var_a78294aeffce90c4 = getdvarfloat(@ "hash_63e7a3bcaf2a13f2", 1);
  var_59faf3eff2f9ce2c = getdvarfloat(@ "hash_d04318ffbdc5c9b8", 1);
  var_2557bd56e76450f8 = getdvarfloat(@ "hash_157e09739927fc9e", 1);
  var_68e86b21c8631912 = getdvarfloat(@ "hash_d1dfdf564fb9b466", 1);
  var_29e58edec3b15252 = getdvarfloat(@ "hash_6c4bbc72431dc2de", 1);
  var_566f0c1cb686681a = getdvarfloat(@ "hash_ae95d2bb89fcefca", 1);
  var_7156e77b2b8e5cd4 = getdvarfloat(@ "hash_b774e280e348a73c", 1);
  var_54d187cadce293b3 = getdvarfloat(@ "hash_457dca395aa6200b", 1);
  var_83e7914eb22dcac7 = getdvarfloat(@ "hash_776f13fe98d48be1", 1);
  var_2067935b2ea13ba = getdvarfloat(@ "hash_38552617dc8ef652", 1);
  var_3b1f952caa88011e = getdvarfloat(@ "hash_558da599e99e91d4", 1);
  damage = params.idamage;
  params.var_d3006097a8584457 = 1;

  if(params.shitloc == "head") {
    damage *= var_28ed9c2f9f6aeb71;
  }

  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");
  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_463a0a075d25ab80 = weapon::iswonderweapon(params.sweapon);
  var_2428aee138922248 = arraycontains(["sniper"], params.sweapon.classname);

  if(var_b7efce88c325c6ee) {
    damage *= var_bbb7a6d50d6904d1;
  }

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= 4) {
      damage *= var_66f4771e76a64f91;
    }
  }

  if(var_463a0a075d25ab80) {
    var_b2d0da2695d9094c = issubstr(params.sweapon.basename, "sat_ww_scarab");

    if(var_b2d0da2695d9094c) {
      damage *= var_91cfcc98a64c39a2;

      if(var_a403464d6a6ce941) {
        damage *= var_b631402aa8a16af1;
      } else if(var_b7efce88c325c6ee) {
        damage *= var_f8365038e8bfe78a;
      }
    }

    var_908d98d2915e12af = isDefined(params.sweapon.basename) && issubstr(params.sweapon.basename, "sat_ww_firefly");

    if(var_908d98d2915e12af) {
      damage *= var_e6b3918506ea5e30;
    }
  }

  if(arraycontains(["mg"], params.sweapon.classname)) {
    var_97497870082defe6 = issubstr(params.sweapon.basename, "lm_hades");

    if(var_97497870082defe6) {
      damage *= var_e8ac91a5ef2b0fd1;
    }

    var_a95df4abd89a0a73 = issubstr(params.sweapon.basename, "lm_typhon");

    if(var_a95df4abd89a0a73) {
      damage *= var_f835858b1b1cbcca;
    }

    var_928626a121064218 = issubstr(params.sweapon.basename, "lm_zeus");

    if(var_928626a121064218) {
      damage *= var_18e2266ff0e121f5;
    }

    var_a9a126b53752ab54 = issubstr(params.sweapon.basename, "lm_hildr");

    if(var_a9a126b53752ab54) {
      damage *= var_ca16f864fec9a903;
    }
  } else if(arraycontains(["pistol"], params.sweapon.classname)) {
    damage *= 1;
  } else if(arraycontains(["spread"], params.sweapon.classname)) {
    var_b29cbfb7043bdd43 = issubstr(params.sweapon.basename, "vulture");
    var_d8ca509d3d7f4be8 = issubstr(params.sweapon.basename, "sh_corso");
    var_340c80c7a971a19 = issubstr(params.sweapon.basename, "sh_shepherd");
    var_582f9da02f8dae0f = issubstr(params.sweapon.basename, "sh_terrier");

    if(var_b29cbfb7043bdd43) {
      damage *= var_5224d35948c59281;
    } else if(var_d8ca509d3d7f4be8) {
      damage *= var_44534fdcf7bf3e3e;
    } else if(var_340c80c7a971a19) {
      damage *= var_908e47d7962b0ec7;
    } else if(var_582f9da02f8dae0f) {
      damage *= var_c33aa7ef17cfe845;
    }

    var_60aa7bde8e31bcd0 = issubstr(params.sweapon.attachments, "akimbo_pi");

    if(var_60aa7bde8e31bcd0) {
      damage *= var_4f79672e8ec957ce;
    }
  } else if(arraycontains(["rifle"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    var_a0df86d8bc58209c = issubstr(params.sweapon.basename, "remote_robot_arm_gun");

    if(var_a0df86d8bc58209c) {
      damage *= var_29e58edec3b15252;
    }

    var_b564b55a357ad0a = issubstr(params.sweapon.basename, "ar_albatross");

    if(var_b564b55a357ad0a) {
      damage *= var_83d37edf201b2cfd;
    }

    var_e21b89a1a48eda24 = issubstr(params.sweapon.basename, "ar_egret");

    if(var_e21b89a1a48eda24) {
      damage *= var_95511d95a93958e7;
    }

    var_9b71ed22ad8b7a11 = issubstr(params.sweapon.basename, "ar_finch");

    if(var_9b71ed22ad8b7a11) {
      damage *= var_e5ee15bc1309375a;
    }

    var_2a51c3aa6c24cbdd = issubstr(params.sweapon.basename, "ar_heron");

    if(var_2a51c3aa6c24cbdd) {
      damage *= var_66b304267f9502e;

      if(var_b7efce88c325c6ee) {
        damage *= var_741aaacb780e3fcb;
      }
    }

    var_d2f5e7854e17e59c = issubstr(params.sweapon.basename, "ar_macaw");

    if(var_d2f5e7854e17e59c) {
      damage *= var_d425946c0ecce92b;
    }

    var_c6591c705a2d6871 = issubstr(params.sweapon.basename, "ar_kiwi");

    if(var_c6591c705a2d6871) {
      damage *= var_7de7ff1e14998598;
    }

    var_bcac5e82fe0848e = issubstr(params.sweapon.basename, "ar_emu");

    if(var_bcac5e82fe0848e) {
      damage *= var_b32d5c9566b620f9;
    }

    var_22804e07a2a1c56c = issubstr(params.sweapon.basename, "dm_kara");

    if(var_22804e07a2a1c56c) {
      damage *= var_fa6ae129f40e640d;

      if(var_b7efce88c325c6ee) {
        damage *= var_3a0dd038443396ba;
      }
    }
  } else if(arraycontains(["sniper"], params.sweapon.classname)) {
    damage *= var_aae5e4d2b6570d56;
    var_8a43871038dc6168 = issubstr(params.sweapon.basename, "sn_drake");
    var_69693f78dd52645d = issubstr(params.sweapon.basename, "sn_aden");
    var_53b88c53bcb5a948 = issubstr(params.sweapon.basename, "sn_caspian");
    var_f8ce92563efe07d0 = issubstr(params.sweapon.basename, "sn_coral");

    if(var_8a43871038dc6168) {
      damage *= var_4b7fa7312581b7d3;
    } else if(var_69693f78dd52645d) {
      damage *= var_9a4640a410338ccc;
    } else if(var_53b88c53bcb5a948) {
      damage *= var_db3bf1b6cee753a3;
    } else if(var_f8ce92563efe07d0) {
      damage *= var_77ef519a48ec9faf;
    }
  } else if(arraycontains(["smg"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_3f56cee67435a21e;
    var_a0793264c690be57 = issubstr(params.sweapon.attachments, "akimbo_sm");

    if(var_a0793264c690be57) {
      damage *= var_1b8b28636737013e;
    }

    var_8ac364248fe9da03 = issubstr(params.sweapon.basename, "sm_orca");
    var_2c4d0ef07c7b125f = issubstr(params.sweapon.basename, "sm_cobra");
    var_6be2efa37f2d3915 = issubstr(params.sweapon.basename, "sm_hyena");
    var_4ed004c75b6bb987 = issubstr(params.sweapon.basename, "sm_stoat");
    var_6f864e32448705a1 = issubstr(params.sweapon.basename, "sm_komodo");
    var_a460b22a1a51592f = issubstr(params.sweapon.basename, "sm_mammoth");
    var_99614ccf137caca2 = issubstr(params.sweapon.basename, "sm_marmot");
    var_781e96facb01fe60 = issubstr(params.sweapon.basename, "sm_otter");
    var_892ec3c5e970e683 = issubstr(params.sweapon.basename, "sm_puma");
    var_39f282945ecff933 = issubstr(params.sweapon.basename, "sm_serval");
    var_958786a6a63535e0 = issubstr(params.sweapon.basename, "sm_zebraexotic");
    var_22b6f1891552563e = issubstr(params.sweapon.basename, "sm_zebra") && !var_958786a6a63535e0;
    var_ea535479834326a5 = issubstr(params.sweapon.basename, "sm_civet");
    var_bef4a086c89f2d8d = issubstr(params.sweapon.basename, "sm_bengal");
    var_85cc380f1fded69d = issubstr(params.sweapon.basename, "sm_gecko");
    var_28bdf7213142e18c = issubstr(params.sweapon.basename, "sm_bear");

    if(var_8ac364248fe9da03) {
      damage *= var_64021406c1e284a4;
    } else if(var_2c4d0ef07c7b125f) {
      damage *= var_5ad4058fe42539a;
    } else if(var_6be2efa37f2d3915) {
      damage *= var_41d6ed60e93466cc;
    } else if(var_4ed004c75b6bb987) {
      damage *= var_4902ecca444e0a0a;
    } else if(var_6f864e32448705a1) {
      damage *= var_954e3c92eeaffe8a;
    } else if(var_a460b22a1a51592f) {
      damage *= var_1db18fb14b819f46;
    } else if(var_99614ccf137caca2) {
      damage *= var_bbeff31a90e06ee5;
    } else if(var_781e96facb01fe60) {
      damage *= var_a3ca9f131d6300f9;
    } else if(var_892ec3c5e970e683) {
      damage *= var_8519d2664696609c;
    } else if(var_39f282945ecff933) {
      damage *= var_b3b83a5ab245b7ec;
    } else if(var_958786a6a63535e0) {
      damage *= var_f5cdb22b4777022d;
    } else if(var_22b6f1891552563e) {
      damage *= var_171f46ae7095831b;
    } else if(var_ea535479834326a5) {
      damage *= var_a78294aeffce90c4;
    } else if(var_bef4a086c89f2d8d) {
      damage *= var_dcb0e656c9c82522;
    } else if(var_85cc380f1fded69d) {
      damage *= var_822e9de3dfba30c0;
    } else if(var_28bdf7213142e18c) {
      damage *= var_d60770d185f48ebf;
    }
  } else if(arraycontains(["dm"], params.sweapon.classname) && !var_463a0a075d25ab80) {
    damage *= var_31ff27f24504c5c6;
    var_4f65840482bf7ff6 = issubstr(params.sweapon.basename, "tasman");

    if(var_4f65840482bf7ff6) {
      damage *= var_f53f8a2bd0180b20;
    }
  } else if(arraycontains(["rocketlauncher"], params.sweapon.classname)) {
    iscrossbow = issubstr(params.sweapon.basename, "sl_crossbow");
    var_ba45de6833daade9 = issubstr(params.sweapon.basename, "ks_compound");
    ismanglercannon = issubstr(params.sweapon.basename, "mangler_cannon");
    var_7a37c47ccd17a049 = issubstr(params.sweapon.basename, "ks_m202");

    if(iscrossbow) {
      damage *= var_d48cf9ae0101f824;
    } else if(var_ba45de6833daade9) {
      damage *= var_2735afaab8d7322e;

      if(var_b7efce88c325c6ee) {
        damage *= var_30e23d6f68aeab2f;
      }
    } else if(ismanglercannon) {
      damage *= var_2557bd56e76450f8;
    } else if(var_7a37c47ccd17a049) {
      damage *= var_68e86b21c8631912;
    }

    var_d9ed8920044cc488 = issubstr(params.sweapon.basename, "la_fang");

    if(var_d9ed8920044cc488) {
      damage *= var_4c06ef375c13ea1e;
    }

    var_48aa10609c585b05 = issubstr(params.sweapon.basename, "sl_atria");

    if(var_48aa10609c585b05) {
      damage *= var_cbe1b29ad713515f;
    }

    var_5d9f151ea0658f9a = issubstr(params.sweapon.basename, "sl_carina");

    if(var_5d9f151ea0658f9a) {
      damage *= var_59faf3eff2f9ce2c;
    }

    var_a276758289082bfd = issubstr(params.sweapon.basename, "sl_sargas");

    if(var_a276758289082bfd) {
      damage *= var_27290881d032efef;
    }
  } else if(arraycontains(["grenade"], params.sweapon.classname)) {
    var_d9e7bcfde8e48be5 = issubstr(params.sweapon.basename, "ground_drone_unit");

    if(var_d9e7bcfde8e48be5) {
      damage *= var_7156e77b2b8e5cd4;
    } else {
      damage *= var_2067935b2ea13ba;
    }

    var_8eecef15770573f8 = issubstr(params.sweapon.basename, "sl_nembus");

    if(var_8eecef15770573f8) {
      damage *= var_11ffd83c4978f00a;
    }

    if(issubstr(params.sweapon.basename, "blackhole_bomb")) {
      damage *= var_3b1f952caa88011e;
    }
  } else if(arraycontains(["turret"], params.sweapon.classname)) {
    if(params.biscritical && isexplosivedamagemod(params.smeansofdeath)) {
      damage *= getdvarfloat(@ "hash_3900cc4eb499f5c8", 1);
    }
  } else if(arraycontains(["throwingknife"], params.sweapon.classname)) {
    damage *= 0.1;
  } else if(params.biscritical && isexplosivedamagemod(params.smeansofdeath) && params.sweapon.damagemodcategory != #"lethal") {
    damage *= getdvarfloat(@ "hash_489c401145711d27", 1);
  }

  if(arraycontains(params.sweapon.attachments, "sat_ammo_50cal_ar_hawk") && var_b7efce88c325c6ee) {
    damage *= var_77b8b7d739653ade;
  }

  if(arraycontains(params.sweapon.attachments, "sat_underbarrel_shotgun_sn_caspian")) {
    damage *= var_40dcccd28b9da5b3;
  }

  if(issubstr(params.sweapon.basename, "sn_baltic")) {
    damage *= var_16ae1125a6a7d307;

    if(arraycontains(params.sweapon.attachments, "sat_ub_crossbar_sn_baltic")) {
      damage *= var_bcf3b1b24a202f81;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_atlas")) {
    damage *= var_e53b66a0bc564ac7;
  }

  if(issubstr(params.sweapon.basename, "pi_alcor")) {
    damage *= var_1ee624ee6ce0fe17;

    if(var_b7efce88c325c6ee) {
      damage *= var_9a63c8107d8fe6bc;
    }
  }

  if(issubstr(params.sweapon.basename, "pi_orion")) {
    damage *= var_f68435a7c71028a9;

    if(var_b7efce88c325c6ee) {
      damage *= var_db0d136f8ce8451e;
    }
  }

  if(issubstr(params.sweapon.basename, "ks_smartgun")) {
    damage *= var_566f0c1cb686681a;
  }

  if(issubstr(params.sweapon.basename, "frost_blast")) {
    damage *= var_54d187cadce293b3;
  }

  if(issubstr(params.sweapon.basename, "wiley_fox_zm")) {
    damage *= var_83e7914eb22dcac7;
  }

  if(var_b7efce88c325c6ee && params.biscritical) {
    damage = min(damage, var_3f2e80330371bcc1);
  }

  if(!var_b7efce88c325c6ee && !var_a403464d6a6ce941 && !var_2428aee138922248 && !var_463a0a075d25ab80) {
    damage = min(damage, var_52eec01ca61dbf15);
  }

  return int(damage);
}

function private function_83572cfafd70a37a(params) {
  var_2544d9dd0c043c95 = 2.4;
  wait 7;
  level thread overlord::playconversation(#"hash_dab9541b568b3a8f");
  self waittill(#"fade_out_begin");
  wait var_2544d9dd0c043c95;
  level.var_8eb019fd327a4643 = 1;
  val::reset_all("weyward_init");
  self kill(self.origin, params.eattacker, params.einflictor, params.smeansofdeath, params.objweapon);
  level.var_8eb019fd327a4643 = undefined;

  foreach(player in level.players) {
    player val::set("weyward_real_death", "show_hud", 1);
  }
}

function private function_3ff25bd7822d5c2e() {
  level endon(#"game_ended");
  var_5b7879934db976a3 = 0;

  while(isalive(self)) {
    if(self.health < self.maxhealth * 0.8 && var_5b7879934db976a3 < 1) {
      iprintlnbold("TIME OUT!!");
      logstring("====OUBLIETTE TIME OUT");
      level thread overlord::playconversation(#"hash_1d4d820215911817");
      level thread function_9cf333522f114129(0.3, 0, 0, 0.6);
      wait 1.2;
      namespace_911351c804930358::function_1cd83c2053a3b99c();
      var_5b7879934db976a3 = 1;
    } else if(self.health < self.maxhealth * 0.5 && var_5b7879934db976a3 < 2) {
      iprintlnbold("TIME OUT!!");
      logstring("====OUBLIETTE TIME OUT");
      level thread overlord::playconversation(#"hash_ce4d5f4378150acf");
      level thread function_9cf333522f114129(0.3, 0, 0, 0.6);
      wait 1.2;
      namespace_911351c804930358::function_1cd83c2053a3b99c();
      var_5b7879934db976a3 = 2;
    } else if(self.health < self.maxhealth * 0.15 && var_5b7879934db976a3 < 4) {
      iprintlnbold("TIME OUT!!");
      logstring("====OUBLIETTE TIME OUT");
      level thread overlord::playconversation(#"hash_1d4d820215911817");
      level thread function_9cf333522f114129(0.3, 0, 0, 0.6);
      wait 1.2;
      namespace_911351c804930358::function_1cd83c2053a3b99c();
      var_5b7879934db976a3++;
      self waittill(#"fake_death_end");
    }

    wait 1;
  }
}

function private function_43b8cea6f727f4f(params) {
  level.var_337c966e1e2f1525.bosses["weyward"] callback::remove("on_zombie_ai_killed", &function_43b8cea6f727f4f);
  function_b9322c9b70c37b0c();
  utility::flag_set("weyward_killed");
}

function private function_7d318be4d3c5922f() {
  level thread function_9a13da1a95a6869();
  level musicbank_utility::function_4f253fd35ec68cbc(level.players);

  foreach(player in level.players) {
    player clearsoundsubmix("sat_zm_scarab_boss");
  }

  level musicbank_utility::function_e146ca500a84f52f(#"round_start");
  level musicbank_utility::function_e146ca500a84f52f(#"round_end");
  wait 5;
  level overlord::playconversation(#"hash_97dfb4e322a61c6d");
  function_1f0a503034a2c1f8();
}

function function_1f0a503034a2c1f8() {
  videoname = "sat_zm_see_mv";
  var_33f5b5f4851b6009 = 242;

  foreach(player in level.players) {
    if(player::isinlaststand(player)) {
      player laststand::exit("last_stand_revived", player);
    }

    if(!isalive(player) || player.sessionstate == "spectator") {
      player thread playerlogic::spawnclient();
    }

    player val::set("end_igc", "show_hud", 0);
    player val::set("end_igc", "allow_movement", 0);
    player val::set("end_igc", "freezecontrols", 1);
    player val::set("end_igc", "damage", 0);
    player val::set("end_igc", "death", 0);
    player val::set("end_igc", "ignoreme", 1);
    player val::set("end_igc", "ignore_playable_area_check", 1);
    player val::set("end_igc", "crouch", 0);
    player val::set("end_igc", "prone", 0);
    player val::set("end_igc", "melee", 0);
    player val::set("end_igc", "offhand_primary_weapons", 0);
    player val::set("end_igc", "offhand_secondary_weapons", 0);
    player val::set("end_igc", "weapon", 0);
    player val::set("end_igc", "killstreaks", 0);
    player val::set("end_igc", "ads", 0);
    player val::set("end_igc", "weapon_switch", 0);
    player val::set("end_igc", "action_slot_weapon", 0);
    player val::set("end_igc", "armor", 0);
    player val::set("end_igc", "supers", 0);
    player utility::ent_flag_set("scene_active");
    level thread utility::fadetoblackforplayer(player, 1, 3);
  }

  wait 3;
  setDvar(@ "bg_cinematicfullscreen", 1);
  playcinematicforall(videoname, 1);

  foreach(player in level.players) {
    level thread utility::fadetoblackforplayer(player, 0, 2);
  }

  wait var_33f5b5f4851b6009 - 2;

  foreach(player in level.players) {
    level thread utility::fadetoblackforplayer(player, 1, 1);
  }

  wait 1.5;
  stopcinematicforall(0, 1);
  zm_exfil::function_8f261015e4f861ae(1);

  foreach(player in level.players) {
    player utility::ent_flag_clear("scene_active");
    level thread utility::fadetoblackforplayer(player, 0, 1.5);
  }

  level.var_41e82ca9c2b4c55a = 1;
  level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
}

function function_9a13da1a95a6869() {
  foreach(player in level.var_337c966e1e2f1525.var_be82617e5e8087bd) {
    if(player.var_a10da01c9aea8bf2) {
      level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_560db69c562e574c", [player]);
    }
  }
}

function private function_1786f8f2f7e852f3() {
  var_fd7fb87ff8991af2 = (0, 0, 50);
  thread powerups::powerup_drop("full_armor", utility::getStruct("center_east").origin + var_fd7fb87ff8991af2, 58);
  thread powerups::powerup_drop("full_ammo", utility::getStruct("center_north").origin + var_fd7fb87ff8991af2, 58);
  thread powerups::powerup_drop("full_power", utility::getStruct("center_west").origin + var_fd7fb87ff8991af2, 58);
  thread powerups::powerup_drop("free_perk", utility::getStruct("center_south").origin + var_fd7fb87ff8991af2, 58);
  waitframe();

  foreach(player in level.players) {
    player currency::add_currency_amount(#"essence", 10000);
  }
}

function private revive_player() {
  if(!isalive(self) || self.sessionstate == "spectator") {
    thread playerlogic::spawnplayer();

    if(!isalive(self) || self.sessionstate == "spectator") {
      utility::waittill_any_timeout(5, "spawned_player");
      thread playerlogic::removespawnmessageshortly(0.1);
    }
  }

  if(player::isinlaststand(self)) {
    laststand::exit("last_stand_revived", self);
  }

  self function_d88e8eab88c50c13(1);
}

function function_2825d0df42c30f36(var_73b9b91d9bebc170, var_ef54e87942464759, var_9769b080e778b4c7, var_6fdb08b7dc1d0fc6 = 1) {
  toy = utility::spawn_model(var_73b9b91d9bebc170, level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, 1000), level.var_337c966e1e2f1525.boss_spawn.angles);
  playFXOnTag(utility::getfx("toy_trail"), toy, "tag_origin");
  toy playsoundonmovingent(#"hash_e09d7ba217076d26");
  toy playLoopSound(#"hash_2ff0cf9678d66ed7");
  toy moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, 100), 2, 1, 1);
  toy rotateYaw(360, 12);
  wait 2;
  toy bobbing((0, 0, -1), 5, 2);
  wait var_9769b080e778b4c7;
  toy playsoundonmovingent(#"hash_1a6c6e424b397db0");
  toy moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, 150), 0.5, 0.2, 0.2);
  wait 0.5;
  toy moveTo(level.var_337c966e1e2f1525.boss_spawn.origin + (0, 0, -100), 0.3, 0.1);
  wait 0.2;
  playworldsound(toy.origin, #"hash_4b52d6ce6d6bd419");
  playFXOnTag(var_ef54e87942464759, level.var_337c966e1e2f1525.var_904c2867d6cac222, "tag_origin");
  wait 0.1;
  thread zm_utility::function_1d82e63812f9640a(level.var_337c966e1e2f1525.boss_spawn.origin, 3000);

  if(var_6fdb08b7dc1d0fc6) {
    foreach(player in level.players) {
      player thread function_9cf333522f114129(0.7, 0.3);
    }

    wait 1;
  } else {
    level.var_337c966e1e2f1525.var_904c2867d6cac222 playLoopSound(#"hash_ec57328593b4e8b0");
  }

  toy delete();
}

function private function_9cf333522f114129(var_748d21f0ae3805f1 = 0.3, var_abf2095e89573a16 = 0, var_57d088e429435d7b = 1, alpha) {
  level endon(#"game_ended");

  if(var_57d088e429435d7b) {
    self playsoundevent(%"sndevent_powerup_nuke");
  }

  hud_util::fade_out(var_748d21f0ae3805f1, "white", alpha);
  wait var_abf2095e89573a16;
  hud_util::fade_in(var_748d21f0ae3805f1, "white");
}

function function_c017a0f260399745(var_711e3c9a288e87ff) {
  if(var_711e3c9a288e87ff) {
    activateworldevent("we_sat_zm_pap_clean_fxanim");

    foreach(player in level.players) {
      player.var_73e2de392faa52c6 = 0;
    }

    foreach(s_perk_machine in level.var_2ad433898c7f6057) {
      if(s_perk_machine.content_key == "perk_machine_choice_spawn" && isDefined(s_perk_machine.var_b69810c6c14b1634)) {
        s_perk_machine.var_b69810c6c14b1634 thread namespace_34fc1661493f2405::function_ebf0534612bd6968();
      }
    }

    foreach(var_43d4a4c59415de2c in level.var_52e94a468e66d601) {
      var_43d4a4c59415de2c ARSENAL::function_d4fbd08eea07ad38();
    }

    foreach(var_4476cce099ed5a9d in level.var_fa3dd255ec3da526) {
      var_4476cce099ed5a9d.var_7fac639c5e7fd54 crafting_table::function_58fc3eb14c27dd61("static");
    }

    foreach(player in level.players) {
      player.var_ffc5a77e036ba0f8 = 0;
    }

    return;
  }

  level.var_337c966e1e2f1525.s_pap.var_370acb837a3a86c3.interact.var_ac57fe7fccb8aaf6 = &"ZM_SAT_RH/BR_PERK_MACHINE";

  foreach(player in level.players) {
    player.var_73e2de392faa52c6 = 1;
    player.var_56d43599c6ebfc4e = 1;
  }

  deactivateworldevent("we_sat_zm_pap_clean_fxanim");

  foreach(s_perk_machine in level.var_2ad433898c7f6057) {
    if(s_perk_machine.content_key == "perk_machine_choice_spawn" && isDefined(s_perk_machine.var_b69810c6c14b1634)) {
      s_perk_machine.var_b69810c6c14b1634 namespace_34fc1661493f2405::function_9ecd411b3667e542();
      s_perk_machine.var_b69810c6c14b1634.interact.var_4256b14b47d5e763 = &"ZM_SAT_RH/BR_PERK_MACHINE";
    }
  }

  foreach(var_43d4a4c59415de2c in level.var_52e94a468e66d601) {
    var_43d4a4c59415de2c ARSENAL::function_182ec13cd5fecb87(1, 1);
    var_43d4a4c59415de2c.var_ed56d91af64d44bc.interact.var_24bf1c43b9cd2254 = &"ZM_SAT_RH/BR_PERK_MACHINE";
  }

  foreach(var_4476cce099ed5a9d in level.var_fa3dd255ec3da526) {
    var_4476cce099ed5a9d.var_7fac639c5e7fd54 crafting_table::function_58fc3eb14c27dd61("disabled");
    var_4476cce099ed5a9d.var_7fac639c5e7fd54.interact.var_5523ddf0718b94ed = &"ZM_SAT_RH/BR_PERK_MACHINE";
  }

  foreach(player in level.players) {
    player.var_ffc5a77e036ba0f8 = 1;
    player.var_fa38187d52ae7d76 = 1;
  }
}

function private function_25ab54d73644285a() {
  self endon(#"death");
  level endon(#"game_ended");
  var_4650302076d421f0 = 1833.85;
  var_806d66690e224033 = 0.25;

  while(true) {
    if(!namespace_f0563419ebc8af00::function_ca93a70756d80278() && (self.origin[2] < var_4650302076d421f0 || !ispointonnavmesh(self.origin))) {
      var_25346c448bb89a37 = getclosestpointonnavmesh(self.origin, self, 0, 1, 1);

      if(var_25346c448bb89a37) {
        self forceteleport(var_25346c448bb89a37, self.angles, 3000);
      }
    }

    wait var_806d66690e224033;
  }
}

function function_787a7f08c8e2c465() {
  level endon(#"game_ended");

  while(true) {
    var_c71d8315ec5185fd = 1;

    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      if(distancesquared(player.origin, level.var_337c966e1e2f1525.boss_spawn.origin) < 250000) {
        var_c71d8315ec5185fd = 0;
        break;
      }
    }

    if(var_c71d8315ec5185fd) {
      break;
    }

    wait 1;
  }
}

function private function_d61a90397b033244(var_f067bc712bd84043, var_54955d39ffc63279, var_3a60891911097ca1 = 0, move_speed = "sprint") {
  self notify(#"hash_bde3db6e5801e87a");
  self endon(#"hash_bde3db6e5801e87a");
  level endon(#"game_ended");
  level endon(#"hash_4a5b036b01c86092");
  level.var_337c966e1e2f1525.var_5d44f181b76a010a = 1;
  zone = zone_manager::function_90e5c3e2272b0130(level.var_337c966e1e2f1525.boss_spawn.origin);

  while(level.var_337c966e1e2f1525.var_5d44f181b76a010a) {
    phaseindex = int(isalive(var_54955d39ffc63279) ? (1 - var_54955d39ffc63279.health / var_54955d39ffc63279.maxhealth) * var_f067bc712bd84043.size : var_3a60891911097ca1);

    if(getaiarrayinradius(level.var_337c966e1e2f1525.boss_spawn.origin, 3000, "team_two_hundred").size < var_f067bc712bd84043[phaseindex].var_e9fe33047720af8f[level.players.size - 1].var_8e490e61485c47af) {
      do {
        spawn = utility::random_weighted_struct(var_f067bc712bd84043[phaseindex].spawnlist);
        zombie_type = function_b3988325430ce242(spawn.aitype);
        var_4334651de06549c8 = spawn.var_cfc65e53ab17d30f ? level.players.size - 1 : spawn.typemax;
      }
      while(zm_utility::function_205b7482cb035d0e(spawn.aitype).size >= var_4334651de06549c8);

      zombie = zone_spawner::spawn_agent(zombie_type, {
        #zones: [zone]
      });

      if(isDefined(zombie)) {
        zombie.no_powerups = 1;
        zombie.var_a13bed1ac47e1b2c = !isalive(var_54955d39ffc63279);
        n_round = zm_utility::get_round_number();
        n_round = max(n_round, 30);
        zombie zombie_utils::function_b9f07a39b299f9d6(n_round);
        zombie.var_13518fb33ec73cc = n_round;
        zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (move_speed == "super_sprint" || move_speed == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && move_speed == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && move_speed == "sprint" ? "run" : move_speed, "default", 6);

        if(level.players.size > 1 && randomint(100) < spawn.var_a3e0cd2a59d3fd71) {
          zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("super_sprint" == "super_sprint" || "super_sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "super_sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "super_sprint" == "sprint" ? "run" : "super_sprint", "default", 6);
        }
      }
    }

    wait var_f067bc712bd84043[phaseindex].var_e9fe33047720af8f[clampint(level.players.size - 1, 0, 3)].var_8f17fcdb8088a8c6;
  }
}

function private function_b9322c9b70c37b0c(var_544986a6dd458b8e = 1) {
  level.var_337c966e1e2f1525.var_5d44f181b76a010a = 0;
  level notify(#"hash_4a5b036b01c86092");

  if(var_544986a6dd458b8e) {
    foreach(zombie in getaiarrayinradius(level.var_337c966e1e2f1525.boss_spawn.origin, 3000, "team_two_hundred")) {
      if(isDefined(level.var_337c966e1e2f1525.var_4def85738bdd9da6)) {
        throttle::throttle_wait_in_queue(level.var_337c966e1e2f1525.var_4def85738bdd9da6, zombie);
      }

      zombie kill();
    }
  }
}

function private function_8ffd4d1801274cd3() {
  zm_quest::function_2850bf8c7015dc92("zone_boss_arena_ff");
}

function function_8854f7023073f1db() {
  level endon(#"game_ended");
  boss = scene::get_entity("neptune");
  settings = level.zombie_neptune.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  model = settings.var_8dd4e61c890f6cf6 ?? "c_sat_zmb_neptune_3";
  boss setModel(model);
  boss utility::function_32b24db3127bff40("eye", "on_3");
  boss utility::function_32b24db3127bff40("movement", "on_3");
  zombie_neptune_metabones::function_bc9300a17f3a6e6e(level.zombie_neptune, boss, 3);

  if(isai(boss)) {
    boss function_786bb6aa1b76c7ee("disable_think", 1);
  }

  var_ec5239099646d099 = getdvarint(@ "hash_e6194c46ef879958", 1);

  if(var_ec5239099646d099) {
    player = scene::get_entity("Player 1");

    if(player) {
      wait 5;

      if(player) {
        player playerhide();
      }

      wait 2.7;

      if(player) {
        player playershow();
      }
    }
  }
}

function function_5725ba6fcdad11e9() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x41>", "<dev string:x53>", &function_e5abdd9a2b17158b);
  devgui::function_cd4e263c1f3018ae("<dev string:x6a>", "<dev string:x8d>", &function_e5abdd9a2b17158b);
  devgui::function_cd4e263c1f3018ae("<dev string:xa3>", "<dev string:xc6>", &function_e5abdd9a2b17158b);
  devgui::function_cd4e263c1f3018ae("<dev string:xdc>", "<dev string:xfe>", &function_e5abdd9a2b17158b);
  devgui::function_cd4e263c1f3018ae("<dev string:x113>", "<dev string:x137>", &function_e5abdd9a2b17158b);
  devgui::function_cd4e263c1f3018ae("<dev string:x14e>", "<dev string:x172>", &function_e5abdd9a2b17158b);
  devgui::function_cd4e263c1f3018ae("<dev string:x189>", "<dev string:x1a4>", &function_27ff2ba244eaa8e5);
  devgui::function_cd4e263c1f3018ae("<dev string:x1b7>", "<dev string:x1d2>", &function_27ff2ba244eaa8e5);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e5>", "<dev string:x200>", &function_27ff2ba244eaa8e5);
  devgui::function_cd4e263c1f3018ae("<dev string:x213>", "<dev string:x22d>", &function_27ff2ba244eaa8e5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23f>", "<dev string:x24a>", &function_d130e4ec8dcac5d2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x255>", "<dev string:x261>", &function_2f1b1e3c1361fe8b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26d>", "<dev string:x27c>", &function_b63d224759464884, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_27ff2ba244eaa8e5(params) {
  foreach(boss in level.var_337c966e1e2f1525.bosses) {
    if(isalive(boss)) {
      boss.health = int(boss.maxhealth * int(params[0]) / 100);
      boss dodamage(1, boss.origin);
    }
  }
}

function private function_b63d224759464884(params) {
  zm_quest::function_cd1f2fee4749fb0a(1, #"hash_37319ea15a27aaac", #"hash_4a3e216215db35fd");
  function_88315fa40c992d80();
}

function function_d130e4ec8dcac5d2() {
  level.var_337c966e1e2f1525.fog setscriptablepartstate("<dev string:x28b>", "<dev string:x28f>");
}

function function_2f1b1e3c1361fe8b() {
  level.var_337c966e1e2f1525.fog setscriptablepartstate("<dev string:x28b>", "<dev string:x297>");
}

# /