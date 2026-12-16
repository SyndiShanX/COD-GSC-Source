/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_pap_quest.gsc
************************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_usurped_power.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using script_38234c6dc0321d2a;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using script_61b40095fd0502f0;
#using scripts\mp\common\equipment\smart_seeker.gsc;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_71028291285363d;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\common\powerups\nuke;
#using scripts\mp\damagefeedback;
#using scripts\mp\gametypes\common;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\weapons;

#namespace namespace_1eb5f9e2f2c67288;

function private autoexec __init__system__() {
  system::register(#"hash_c885f1abb850cc09", undefined, undefined, &init);
}

function init() {
  level utility::registersharedfunc(#"zm_quest", #"hash_9b839bc2ba7777ff", &function_374f7d357f13d4ed);
  level.var_790317d5e6e353b3 = zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c");

  if(!(isusingmatchrulesdata() && getmatchrulesdata("zmData", "papQuest"))) {
    if(utility::issharedfuncdefined(#"hash_fbb52a4fe83b2f5c", #"hash_c87b411e7826157c")) {
      level thread utility::callsharedfunc(#"hash_fbb52a4fe83b2f5c", #"hash_c87b411e7826157c");
      return;
    }

    level utility::flag_wait_all("zm_sat_scarab_script_quest_pap_cs_completed", "scriptables_ready");
    level thread function_9479a9a0f1764405(1);
    return;
  }

  level utility::flag_wait_all("zm_sat_scarab_script_quest_pap_cs_completed", "scriptables_ready");
  level thread function_c561c0c29a089a62();
  level thread function_9479a9a0f1764405();
  level namespace_e9c7b42a427c6c3a::init();

  if(level.var_790317d5e6e353b3.completed == 0) {
    level val::set("task_scarab_pap", "task_logic_activate", 0);
  }

  level thread function_fbcd0e33e7b97bd2();
}

function function_374f7d357f13d4ed() {
  return zm_quest::function_99235977fdf12feb(#"hash_fbb52a4fe83b2f5c");
}

function private function_9479a9a0f1764405(var_2b1f499eda0e2529 = 0) {
  level endon(#"game_ended");
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"hash_a5afd8882680f6b1", 1);
  level.var_790317d5e6e353b3.var_3beeb295fe09e9bf = [];
  level.var_790317d5e6e353b3.var_fce0c3e197569778 = [];
  level.var_790317d5e6e353b3.var_bde645934ace0323 = [#"hash_452b8909c2523f20": {
    #fallback: #"hash_5212ed7ec42f115a", #bantername: "scarab_pap_s_f_b"}, #"hash_2049f009accbf065": {
    #bantername: "scarab_pap_s_f_k"}, #"hash_30048b153d63c135": {
    #fallback: #"bc_flavor_player_positive", #bantername: "scarab_pap_p_u_u_p"}, #"hash_7355ed11646a36a1": {
    #fallback: #"hash_5212ed7ec42f115a", #bantername: "scarab_pap_p_u_b_f"}, #"hash_88369e0d8765096f": {
    #fallback: #"bc_flavor_player_positive", #bantername: "scarab_pap_s_d"}, #"hash_88369d0d876507bc": {
    #fallback: #"bc_flavor_player_negative", #bantername: "scarab_pap_w_t_r"}, #"hash_dc4ed84b0148d33a": {
    #bantername: "scarab_pap_p_w_s"}];
  var_a05d089d117bf075 = utility::getStruct("pq_forge_end", "targetname");
  level.var_790317d5e6e353b3.var_9d15330b141fe52f = spawnscriptable(%"sat_zm_quest_scarab_pap", var_a05d089d117bf075.origin, var_a05d089d117bf075.angles);
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.clip = getEnt("pq_forge_end_clip", #targetname);
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.clip connectpaths();
  var_53df066b0a79e869 = utility::getStruct("papq_forge_audio", "targetname");
  level.var_c57f2e874f4ba092 = spawnscriptable("sat_zm_quest_scarab_pap_ring_audio", var_53df066b0a79e869.origin);
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3 = level.var_790317d5e6e353b3.var_9d15330b141fe52f;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.s_pap = level.var_790317d5e6e353b3.var_9d15330b141fe52f;
  level.var_db52bcfd04d45a7a = arraycombineunique(level.var_db52bcfd04d45a7a, [level.var_790317d5e6e353b3.var_9d15330b141fe52f]);
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.interact = interaction::function_2558ae94964fd952(level.var_790317d5e6e353b3.var_9d15330b141fe52f, &function_8ff137553260336f, undefined, undefined, &function_12c315c07c36db97);
  e_mover = utility::spawn_model("tag_origin", level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, level.var_790317d5e6e353b3.var_9d15330b141fe52f.angles);
  level.var_790317d5e6e353b3.var_9d15330b141fe52f utility::scriptable_setparententity(e_mover);
  level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 = utility::spawn_model("tag_origin", level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, level.var_790317d5e6e353b3.var_9d15330b141fe52f.angles);
  e_mover.var_655d9f2b1e97f0a8 = -287;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.clip.var_655d9f2b1e97f0a8 = -287;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3.interact = level.var_790317d5e6e353b3.var_9d15330b141fe52f.interact;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3.var_e7d3b195989ad581 = 128;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_2b2422344b2c733d = pack_a_punch::function_870d519a9b809a9c(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin);

  if(!var_2b1f499eda0e2529) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3 pack_a_punch::function_eea1c9b4c32efea0(1);
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3.var_d29eb957aaffcbbd = {
      #var_370acb837a3a86c3: level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3, #script_power: "power_on"};
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3.var_d29eb957aaffcbbd thread pack_a_punch::function_6bef4f03bfe01f85();
  }

  level.var_790317d5e6e353b3.var_9d15330b141fe52f thread pack_a_punch::function_d9ce48cca2ff225b();
  level.var_790317d5e6e353b3.var_9d15330b141fe52f thread function_4aa2592711d45598();
  level thread function_c992397f20685522();
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d = utility::function_30dbabe3200518b("pq_seed", #targetname);
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.interact = interaction::function_2558ae94964fd952(level.var_790317d5e6e353b3.var_1aa42e0234c5d37d, &function_2af656c4985a7ed5);
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.interact.var_1aa42e0234c5d37d = level.var_790317d5e6e353b3.var_1aa42e0234c5d37d;
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.fx_tag = utility::spawn_model("tag_origin", level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.origin + (0, 0, 8), level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.angles);
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::function_7c10ea82c1e305b8("usable", "usable");
  level.var_790317d5e6e353b3.var_e3a9db40e8599c1 = utility::getStruct("pq_skull_1", "targetname");
  level.var_790317d5e6e353b3.var_e3a9ab40e859328 = utility::getStruct("pq_skull_2", "targetname");
  level.var_790317d5e6e353b3.var_b1428d1c2e2f00b2 = [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328];
  level utility::add_fx("skull_power_beam_fx", "vfx_sat_zm_scarab_pap_world_seed_siphon_beam");
  level utility::add_fx("skull_siphon_beam_fx", "vfx_sat_zm_scarab_pap_world_seed_siphon_beam");
  level utility::add_fx("cage_boom_fx", "vfx_sat_zm_scarab_skull_cage_explosion");
  level utility::add_fx("skull_boom_fx", "vfx_sat_zm_scarab_skull_fiery_explosion");
  level utility::add_fx("skull_phase_fx", "vfx_sat_zm_scarab_skull_door_transition");
  level utility::add_fx("skull_ball_fx", "vfx_sat_zm_scarab_skull_fire_ball");
  level utility::add_fx("pap_fx", "vfx_sat_zm_levels_scarab_fog_cover_loop");
  level utility::add_fx("pap_fx_end", "vfx_sat_zm_levels_scarab_fog_cover_end");
  level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6 = utility::getStruct("pq_fx", "targetname");

  if(level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6) {
    level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6.tag = utility::spawn_model("tag_origin", level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6.origin, level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6.angles);
    playFXOnTag(utility::getfx("pap_fx"), level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6.tag, "tag_origin");
  }

  var_7fbd5e78649bc07f = 0;

  for(i = 0; i < level.var_790317d5e6e353b3.var_b1428d1c2e2f00b2.size; i++) {
    var_1be5586316eb3191 = i == 0 ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;

    while(!var_1be5586316eb3191.agent) {
      var_1be5586316eb3191.agent = agent_manager::spawn_agent("sat_spawner_zombie_wither_zm_scpq", var_1be5586316eb3191.origin, var_1be5586316eb3191.angles);
      waitframe();
    }

    var_1be5586316eb3191.agent.e_mover = utility::spawn_model("tag_origin", var_1be5586316eb3191.agent.origin, var_1be5586316eb3191.agent.angles);
    var_1be5586316eb3191.agent linktoblendtotag(var_1be5586316eb3191.agent.e_mover, "tag_origin");
    var_1be5586316eb3191.agent thread utility::delete_on_death(var_1be5586316eb3191.agent.e_mover);
    var_1be5586316eb3191.agent thread function_7744537f7ff86215();

    if(!isDefined(var_1be5586316eb3191.agent.var_f3f3b4d926db02c7)) {
      var_1be5586316eb3191.agent.var_f3f3b4d926db02c7 = [];
    }

    var_1be5586316eb3191.agent.var_f3f3b4d926db02c7[var_1be5586316eb3191.agent.var_f3f3b4d926db02c7.size] = &function_711becfe47313a11;
    var_1be5586316eb3191.agent.var_be089c77e1eaac30 = &function_8190555003c82e70;
    var_1be5586316eb3191.agent.var_11af7ad9ab49375a = 1;
    var_1be5586316eb3191.agent.nocorpse = 1;
    var_1be5586316eb3191.agent.forceannihilate = 1;
    var_1be5586316eb3191.agent.var_772c1d46c61305f8 = 1;
    var_1be5586316eb3191.agent.ignore_enemy_count = 1;
    var_1be5586316eb3191.agent.var_a13bed1ac47e1b2c = 1;
    var_1be5586316eb3191.agent.no_powerups = 1;
    var_1be5586316eb3191.agent.var_15598d8e493afe88 = 1;
    var_1be5586316eb3191.agent.var_7ee152b43c7188e1 = 1;
    var_1be5586316eb3191.agent.var_bfbdd882fff3fed0 = 1;
    var_1be5586316eb3191.agent.var_25f933db0db285ad = 1;
    var_1be5586316eb3191.agent.var_2fc3a5fb762afb6e = 1;
    var_1be5586316eb3191.agent.var_825b17c932865df = 1;
    level notify(#"hash_323ddea58a826636", undefined, [var_1be5586316eb3191.agent]);
    var_1be5586316eb3191.agent val::set_array("pq_skull", ["ignore_cleanup", "ignoreme"], 1);
    var_1be5586316eb3191.agent val::set_array("pq_skull", ["damage", "death"], 0);
    var_1be5586316eb3191.agent function_66dc8b6ae969f66d(1);
    var_1be5586316eb3191.agent.animname = "Actor 1";
    var_1be5586316eb3191.agent utility::animscripted_clear();
    var_1be5586316eb3191.animstruct = utility::getStruct(var_1be5586316eb3191.target2, "targetname");
    var_1be5586316eb3191.animstruct thread scene::play(var_1be5586316eb3191.agent, ["cage_idle"], "zm_sat_skull_cage_scene");
    ents = var_1be5586316eb3191.animstruct scene::get_entities();

    foreach(ent in ents) {
      if(!isai(ent)) {
        var_1be5586316eb3191.agent.var_8c496e6decf0bae = ent;
        ent.animname = "Prop 1";
        break;
      }
    }

    var_1be5586316eb3191.agent.var_1be5586316eb3191 = var_1be5586316eb3191;
    var_1be5586316eb3191.var_4462511ec56a8052 = 0;
    var_1be5586316eb3191.num = var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? 1 : 2;

    if(!zm_save::function_fcccc3d2a616b1c7()) {
      var_e0b9f6dbbb03c840 = undefined;

      if(!var_7fbd5e78649bc07f) {
        var_e0b9f6dbbb03c840 = i == level.var_790317d5e6e353b3.var_b1428d1c2e2f00b2.size - 1 ? 1 : utility::percent_chance(50);

        if(var_e0b9f6dbbb03c840) {
          var_7fbd5e78649bc07f = 1;
        }
      }
    }

    level function_b682da092f333992(var_1be5586316eb3191, var_e0b9f6dbbb03c840);
    waitframe();
    var_1be5586316eb3191.var_16f82d5f13eaeea0 = [];
    var_5ccacd35d304f693 = var_1be5586316eb3191.agent.maxhealth;
    var_484844943496d334 = 0.75 * var_1be5586316eb3191.agent.maxhealth;
    var_1cf9795be7f13f5a = var_1be5586316eb3191.path_array.size - 1;
    var_d648d1dbc51f0b0f = int(var_484844943496d334 / var_1cf9795be7f13f5a);

    for(var_c6abefbeb73cbea3 = 1; var_c6abefbeb73cbea3 < var_1cf9795be7f13f5a + 1; var_c6abefbeb73cbea3++) {
      var_1be5586316eb3191.var_16f82d5f13eaeea0[var_c6abefbeb73cbea3] = var_5ccacd35d304f693 - var_d648d1dbc51f0b0f;
      var_5ccacd35d304f693 = var_1be5586316eb3191.var_16f82d5f13eaeea0[var_c6abefbeb73cbea3];
    }

    var_1be5586316eb3191.var_64bc501c93ac9b83 = var_d648d1dbc51f0b0f / 10;
  }

  level scriptable::scriptable_adddamagedcallback(&function_86f4d375df09a65a);
  level scriptable::scriptable_addnotifycallback("pap_brz_lit", &function_59952a45413dbb99);
  var_c6b9e23aac03b4d0 = utility::getStructArray("pq_forge_brazier", "targetname");
  level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0 = [];

  for(i = 1; i <= var_c6b9e23aac03b4d0.size; i++) {
    var_4d376276647607c7 = var_c6b9e23aac03b4d0[i - 1];
    var_bc0e33be954008a1 = spawnscriptable(%"hash_7b61dbbdc8216b39", var_4d376276647607c7.origin, var_4d376276647607c7.angles);
    var_bc0e33be954008a1.var_f0b5da46a7827255 = var_4d376276647607c7;
    level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0.size] = var_bc0e33be954008a1;
    var_bc0e33be954008a1.interact = interaction::function_2558ae94964fd952(var_bc0e33be954008a1, &function_10f75cf5ef72a3fd, undefined, undefined, &function_f306401e80062fef);
    var_bc0e33be954008a1.interact.var_4d376276647607c7 = var_bc0e33be954008a1;
    var_bc0e33be954008a1.interact.var_87f8c6598b0699af = var_bc0e33be954008a1;
    var_bc0e33be954008a1.var_9922b410586809d5 = createnavbadplacebybounds(var_bc0e33be954008a1.origin, (48, 48, 4), (0, 0, 0));
  }

  var_e7675332b610d916 = getentitylessscriptablearray("pq_brazier", "targetname");
  level.var_790317d5e6e353b3.var_f0218d7a43516520 = [];

  for(i = 1; i <= var_e7675332b610d916.size; i++) {
    var_b1972b88268e4995 = var_e7675332b610d916[i - 1];
    var_b1972b88268e4995.var_f0b5da46a7827255 = var_b1972b88268e4995;
    level.var_790317d5e6e353b3.var_f0218d7a43516520[level.var_790317d5e6e353b3.var_f0218d7a43516520.size] = var_b1972b88268e4995;
    var_b1972b88268e4995.interact = interaction::function_2558ae94964fd952(var_b1972b88268e4995, &function_10f75cf5ef72a3fd, undefined, undefined, &function_f306401e80062fef);
    var_b1972b88268e4995.interact.var_87f8c6598b0699af = var_b1972b88268e4995;
    var_b1972b88268e4995.interact.var_8af4bb0185feb88 = var_b1972b88268e4995.script_noteworthy;
  }

  level.var_790317d5e6e353b3.var_c6070e16c81619f1 = 0;
  level.var_790317d5e6e353b3.var_869784d65d81d184 = utility::getStructArray("pq_crank", "targetname");
  var_25c622217b6eca42 = utility::getStructArray("pq_crank_base", "targetname");
  var_ed94c880ec9dc431 = getnoentvolumearray("pq_crank_trigger", #targetname) ?? [];

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    foreach(var_316bbdc1e92171 in var_25c622217b6eca42) {
      if(int(var_2e2441e747b19673.script_noteworthy) == int(var_316bbdc1e92171.script_noteworthy)) {
        var_2e2441e747b19673.base = var_316bbdc1e92171;
        break;
      }
    }

    var_2e2441e747b19673.base.mdl = utility::spawn_model(%"hash_150013ff8ce3bad8", var_2e2441e747b19673.base.origin, var_2e2441e747b19673.base.angles);
    var_2e2441e747b19673.mdl = utility::spawn_model(%"hash_745da9bdc49f3fbd", var_2e2441e747b19673.origin, var_2e2441e747b19673.angles);
    var_2e2441e747b19673.interact = interaction::function_2558ae94964fd952(var_2e2441e747b19673.mdl getlinkedscriptableinstance(), &function_f4c63e969c1c8aab, undefined, undefined, &function_4131a58843d26a9b);
    var_2e2441e747b19673.mdl.var_2e2441e747b19673 = var_2e2441e747b19673;
    var_2e2441e747b19673.interact.var_2e2441e747b19673 = var_2e2441e747b19673;
    var_2e2441e747b19673.var_1a9307fb8f52601b = int(var_2e2441e747b19673.script_noteworthy);
    var_2e2441e747b19673.mdl.var_655d9f2b1e97f0a8 = -287;
    var_2e2441e747b19673.base.mdl.var_655d9f2b1e97f0a8 = -287;
    var_2e2441e747b19673.interact.animstruct = {
      #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_2e2441e747b19673.interact.original_angles = var_2e2441e747b19673.interact.angles;
    var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa = 0;
    var_2e2441e747b19673.base.mdl.anim_length = 0.9;
    var_2e2441e747b19673.base.mdl.anim_rate = 0.25;
    var_2e2441e747b19673.base.mdl.var_ee795077e5dab0f0 = var_2e2441e747b19673.base.mdl.anim_length / var_2e2441e747b19673.base.mdl.anim_rate;

    foreach(var_7296bdc41f0d2010 in var_ed94c880ec9dc431) {
      if(int(var_7296bdc41f0d2010.struct.script_int) == int(var_2e2441e747b19673.script_noteworthy)) {
        var_2e2441e747b19673.trigger = var_7296bdc41f0d2010;
        break;
      }
    }
  }

  level val::group_register("cranking", ["allow_jump", "gesture", "melee", "mantle", "offhand_weapons", "allow_movement", "sprint", "fire", "reload", "weapon_pickup", "weapon_switch", "execution_victim", "supers", "allow_scripted_bgb_use", "weapon_inspect", "allow_toggle_third_person"]);
  level.var_790317d5e6e353b3.var_387620b5f8c8e07 = getEnt("pq_forge_lid", #targetname);
  level.var_790317d5e6e353b3.var_387620b5f8c8e07.var_655d9f2b1e97f0a8 = -287;
  calloutmarkerping::function_6052d1ed5729bcfc(level.var_790317d5e6e353b3.var_387620b5f8c8e07);
  calloutmarkerping::function_9bd4bf4f8fe74b16(level.var_790317d5e6e353b3.var_387620b5f8c8e07, level.var_790317d5e6e353b3.var_9d15330b141fe52f, 9);
  level.var_790317d5e6e353b3.var_bc83b6a5157bf046 = getEnt("pq_forge_center_stairs", #targetname);
  level.var_790317d5e6e353b3.var_bc83b6a5157bf046.var_655d9f2b1e97f0a8 = -287;
  level.var_790317d5e6e353b3.var_adf372aea1405d38 = getEnt("pq_forge_ring_base", #targetname);
  level.var_790317d5e6e353b3.var_adf372aea1405d38.var_655d9f2b1e97f0a8 = -287;
  level.var_790317d5e6e353b3.var_405ba86a0a3065d9 = utility::function_30dbabe3200518b("pq_forge_platform", #targetname);

  if(level.var_790317d5e6e353b3.var_405ba86a0a3065d9) {
    level.var_790317d5e6e353b3.var_405ba86a0a3065d9.clip = getEnt("pq_forge_platform_clip", #targetname);
  }

  level.var_790317d5e6e353b3.var_36689e18b47d20cd = getEnt("pq_forge_platform_ai_obstacle", #targetname);
  level.var_790317d5e6e353b3.var_36689e18b47d20cd.origin += (0, 0, -725);
  level.var_790317d5e6e353b3.var_4879f13476e06b5a = getEnt("pq_forge_platform_ai_nav", #targetname);
  level.var_790317d5e6e353b3.var_cdb6b8216216dafd = getEnt("pq_forge_obstacle", #targetname);
  level.var_790317d5e6e353b3.var_cdb6b8216216dafd.var_7e43d93181543ab3 = getEnt("pq_forge_obstacle_end", #targetname);
  var_c39290a87f707bc1 = utility::getStruct("pq_forge_ring1", "targetname");
  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b = utility::spawn_model("sat_zm_energy_ring_glow_01", var_c39290a87f707bc1.origin, var_c39290a87f707bc1.angles);
  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.script_noteworthy = var_c39290a87f707bc1.script_noteworthy;
  var_c3928da87f707528 = utility::getStruct("pq_forge_ring2", "targetname");
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e = utility::spawn_model("sat_zm_energy_ring_glow_02", var_c3928da87f707528.origin, var_c3928da87f707528.angles);
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e.script_noteworthy = var_c3928da87f707528.script_noteworthy;
  level.var_790317d5e6e353b3.var_59f2066b542a115d = getEnt("forge_dmg", #targetname);
  level.var_790317d5e6e353b3 thread function_86b23a35ab3696d6();
  level.var_790317d5e6e353b3.var_809f73b42a6602e0 = getnodearray("traversals_nexus_top", #script_noteworthy);

  if(!isDefined(level.var_790317d5e6e353b3.var_809f73b42a6602e0)) {
    level.var_790317d5e6e353b3.var_809f73b42a6602e0 = [];
  }

  level.var_790317d5e6e353b3.var_f94fc2341de8afbe = getnodearray("traversals_nexus_bot", #script_noteworthy);

  if(!isDefined(level.var_790317d5e6e353b3.var_f94fc2341de8afbe)) {
    level.var_790317d5e6e353b3.var_f94fc2341de8afbe = [];
  }

  level thread function_f4d74c3d8464f51d();
  level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = [];
  level.var_790317d5e6e353b3.var_59bc9f460dcca5f3 = utility::getStructArray("pq_skull_path_temple_door", "targetname");
  level.var_790317d5e6e353b3.var_a7b66b69733c6d12 = getentitylessscriptablearray("pq_forge_glow_structures", #targetname);
  level.var_790317d5e6e353b3.var_713c5655813be1c1["usurped_power_switch_fail"] = &function_24800776007b2216;
  level.var_790317d5e6e353b3.var_713c5655813be1c1["usurped_power_finished"] = &function_65c67f99e310d390;
  level.var_790317d5e6e353b3.var_713c5655813be1c1["usurped_power_land"] = &function_b00975f421635a2e;
  level function_7f31da56d66646f5();
  level.var_790317d5e6e353b3 utility::ent_flag_set("is_initialized");
}

function private function_7744537f7ff86215() {
  self endon(#"death");
  self.var_e59e24fbb46d7d5e = 1;

  do {
    self orientmode("face angle 3d", self.e_mover.angles);
    waitframe();
  }
  while(true);
}

function private function_f4d74c3d8464f51d() {
  level.var_790317d5e6e353b3.var_405ba86a0a3065d9.clip connectpaths();
  level.var_790317d5e6e353b3.var_405ba86a0a3065d9.clip solid();
  wait 0.1;
  level.var_790317d5e6e353b3.var_36689e18b47d20cd notsolid();
  level.var_790317d5e6e353b3.var_36689e18b47d20cd.var_9922b410586809d5 = createnavbadplacebyent(level.var_790317d5e6e353b3.var_36689e18b47d20cd);
  wait 0.1;
  level.var_790317d5e6e353b3.var_cdb6b8216216dafd disconnectPaths();
  wait 0.1;
  level.var_790317d5e6e353b3.var_cdb6b8216216dafd solid();
  wait 0.1;

  foreach(var_8a74101fb8506d87 in level.var_790317d5e6e353b3.var_809f73b42a6602e0) {
    function_30dc1efdafe7681e(var_8a74101fb8506d87, 1);
  }

  wait 0.1;

  foreach(var_1c998cfdc83d8cfd in level.var_790317d5e6e353b3.var_f94fc2341de8afbe) {
    function_30dc1efdafe7681e(var_1c998cfdc83d8cfd, 0);
  }
}

function private function_8ff137553260336f(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_10f50841c4b80477 = player.origin[2];
  var_53bf338caf0d088e = level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[2] + -30;

  if(var_10f50841c4b80477 < var_53bf338caf0d088e) {
    return;
  }

  thread pack_a_punch::function_8ff137553260336f(player);
}

function private function_12c315c07c36db97(usable, player) {
  if(!isPlayer(player)) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  var_10f50841c4b80477 = player.origin[2];
  var_53bf338caf0d088e = level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin[2] + -30;

  if(var_10f50841c4b80477 < var_53bf338caf0d088e) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  return pack_a_punch::function_12c315c07c36db97(usable, player);
}

function private function_c992397f20685522() {
  level utility::flag_wait("pluto_functions_registered");
  level utility::clearsharedfunc(#"pack_a_punch", #"hash_4cbf5a5340fbfe6e");
}

function function_4aa2592711d45598() {
  do {
    self waittill(#"damage", einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, spartname);

    if(!isPlayer(eattacker)) {
      continue;
    }

    if(smeansofdeath != "MOD_MELEE") {
      continue;
    }

    if(eattacker.var_2bbc37a986db6306) {
      continue;
    }

    if(!eattacker.var_d909f15e3a11bfc6) {
      eattacker.var_d909f15e3a11bfc6 = 1;
    } else {
      eattacker.var_d909f15e3a11bfc6 = 0;
    }

    eattacker thread pack_a_punch::function_522079656ebee100();
  }
  while(true);
}

function private function_b682da092f333992(var_1be5586316eb3191, var_7ec51dc914830dd1) {
  var_1be5586316eb3191.path_array = [];
  var_ed92d3edd3eded9 = utility::getStruct(var_1be5586316eb3191.target, "targetname");

  if(!isDefined(var_7ec51dc914830dd1)) {
    var_7ec51dc914830dd1 = undefined;
  }

  for(i = 0;; i++) {
    if(!var_ed92d3edd3eded9.target) {
      var_1be5586316eb3191.var_e9ae7534e6c19291 = var_ed92d3edd3eded9;
      break;
    }

    if(!isDefined(var_1be5586316eb3191.path_array)) {
      var_1be5586316eb3191.path_array = [];
    }

    var_1be5586316eb3191.path_array[var_1be5586316eb3191.path_array.size] = var_ed92d3edd3eded9;

    if(i == 1) {
      var_e67d2b409143afde = utility::getStructArray(var_ed92d3edd3eded9.target, "targetname");

      if(!isDefined(var_7ec51dc914830dd1)) {
        var_7ec51dc914830dd1 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_42c9db6058af9535" : #"hash_da16147f5bd2d8aa");
      }

      if(!isDefined(var_7ec51dc914830dd1)) {
        var_7ec51dc914830dd1 = randomintrange(0, var_e67d2b409143afde.size);
      }

      var_ed92d3edd3eded9 = var_e67d2b409143afde[var_7ec51dc914830dd1];
      continue;
    }

    var_ed92d3edd3eded9 = utility::getStruct(var_ed92d3edd3eded9.target, "targetname");
  }

  var_1be5586316eb3191.var_7ec51dc914830dd1 = var_7ec51dc914830dd1;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_42c9db6058af9535" : #"hash_da16147f5bd2d8aa", var_7ec51dc914830dd1);
}

function private function_c561c0c29a089a62() {
  level endon(#"game_ended");
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_625bf8714fd7e8dc", &function_aa691d098166bae3, &function_fef6c068974690a6);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_c7048185893edbef", &function_29f54b3274e25bb4, &function_34d9cdfcc3b631e5);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_c7044385893e7295", &function_34d2a3b178084055, &function_bd78ba8efdb51574);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_402e0d074cc6f251", &function_fdba62bd6315bdb5);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_7f81077fb695e7e2", &function_64e4a1681bedc6c6);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_94fb431c2711f3e7");
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_c7044085893e6d7c", &function_34d2a3b178084055, &function_bd78ba8efdb51574);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_402e0a074cc6ed38", &function_fdba62bd6315bdb5);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_7f81067fb695e62f", &function_64e4a1681bedc6c6);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_94fb441c2711f59a");
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_cfa08dfb84e110b", &function_5313a9f4256e61e4, &function_ecb043d3a7a40b55);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_cf9cadfb84da7b1", &function_a931d5e7295444c1, &function_ae4797aa4b15f5b8);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"hash_cf9c7dfb84da298", &function_a931d5e7295444c1, &function_ae4797aa4b15f5b8);
  level zm_quest::register_quest_step(#"hash_fbb52a4fe83b2f5c", #"complete", &function_9b874a2c1e46bd64);
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");

  if(zm_save::function_fcccc3d2a616b1c7()) {
    level utility::flag_wait("load_phone_finished");
  }

  if(level.var_f20e30393c1c5f9f && !level.var_f20e30393c1c5f9f.var_aa3febe5f666b58f) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_94c5b7d04e0c2501 = 1;
    level zm_quest::function_fb3af5600f6a9441(1, 1, #"hash_fbb52a4fe83b2f5c", #"hash_625bf8714fd7e8dc");
  }

  level thread function_46386c1a6b24011a();
  level thread zm_quest::start_quest(#"hash_fbb52a4fe83b2f5c");
}

function private function_46386c1a6b24011a() {
  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    return;
  }

  if(!level.var_f20e30393c1c5f9f.var_b249c3f5faace516) {
    level thread zm_quest::function_ad7936cf139a7fd7(3);
    return;
  }

  if(!level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_625bf8714fd7e8dc").completed) {
    level thread zm_quest::function_ad7936cf139a7fd7(3);
    return;
  }

  if(!level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_cfa08dfb84e110b").completed) {
    level thread zm_quest::function_ad7936cf139a7fd7(5);
    return;
  }

  level thread zm_quest::function_ad7936cf139a7fd7(7);
}

function private function_e2fc8115f872162d(var_1be5586316eb3191, var_4462511ec56a8052) {
  var_1be5586316eb3191.var_4462511ec56a8052 = var_4462511ec56a8052;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_db1d1fe1fed0d0fa" : #"hash_c040c10873125dd9", int(var_4462511ec56a8052));
}

function private function_7f31da56d66646f5() {
  foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
    var_e18c746f2e75ecaa = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", #"hash_e52c959120746a10");

    if(var_e18c746f2e75ecaa == var_1be5586316eb3191.num) {
      level.var_790317d5e6e353b3.var_12ed98e1341a26ab = var_1be5586316eb3191;
    }

    var_1be5586316eb3191.var_348491563c879773 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2");
    var_bc3053e9cb924a06 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_db1d1fe1fed0d0fa" : #"hash_c040c10873125dd9");

    if(isDefined(var_bc3053e9cb924a06)) {
      if(var_bc3053e9cb924a06 >= 6) {
        level function_3625296eb35e1458(var_1be5586316eb3191);
        continue;
      }

      var_1be5586316eb3191.var_4462511ec56a8052 = int(var_bc3053e9cb924a06);

      if(var_bc3053e9cb924a06 >= 5) {
        var_1be5586316eb3191.var_ae8733439bf340f4 = 1;
      }
    }

    iscircling = var_1be5586316eb3191.var_4462511ec56a8052 >= var_1be5586316eb3191.path_array.size;

    if(iscircling) {
      var_1be5586316eb3191 utility::ent_flag_set("is_circling");
      continue;
    }

    var_1be5586316eb3191 utility::ent_flag_clear("is_circling");
  }

  foreach(var_e8696492fd8b4e43 in level.var_790317d5e6e353b3.var_f0218d7a43516520) {
    var_c1b139245a518a8c = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_ff2398a72f6caaa7", var_e8696492fd8b4e43.var_f0b5da46a7827255.script_noteworthy));

    if(!isDefined(var_c1b139245a518a8c)) {
      continue;
    }

    var_b872757e3c89c2b2 = int(var_e8696492fd8b4e43.var_f0b5da46a7827255.script_noteworthy);

    if(var_b872757e3c89c2b2 == 1 || var_b872757e3c89c2b2 == 2) {
      level.var_790317d5e6e353b3.var_e3a9ab40e859328.var_87f8c6598b0699af = var_e8696492fd8b4e43;
      var_1be5586316eb3191 = level.var_790317d5e6e353b3.var_e3a9ab40e859328;
      var_c36b4a7a32dd885d = #"hash_c7044085893e6d7c";
    } else {
      level.var_790317d5e6e353b3.var_e3a9db40e8599c1.var_87f8c6598b0699af = var_e8696492fd8b4e43;
      var_1be5586316eb3191 = level.var_790317d5e6e353b3.var_e3a9db40e8599c1;
      var_c36b4a7a32dd885d = #"hash_c7044385893e7295";
    }

    var_e8696492fd8b4e43.var_1be5586316eb3191 = var_1be5586316eb3191;
    var_fb30f3b84d922147 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b");

    if(var_fb30f3b84d922147 == 2) {
      continue;
    }

    var_7a1a6eb20f923230 = level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_c36b4a7a32dd885d).completed;

    if(var_7a1a6eb20f923230) {
      continue;
    }

    var_e8696492fd8b4e43 function_760e6888e3e99e1d(var_c1b139245a518a8c);
  }

  foreach(var_bc0e33be954008a1 in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
    var_c1b139245a518a8c = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_43da8c2d828a79d3", var_bc0e33be954008a1.var_f0b5da46a7827255.script_noteworthy));

    if(!isDefined(var_c1b139245a518a8c)) {
      continue;
    }

    var_bc0e33be954008a1 function_760e6888e3e99e1d(var_c1b139245a518a8c);
  }

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    var_ca9378733eb14a5f = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_79e1a644b523b61b", var_2e2441e747b19673.script_noteworthy));

    if(!var_ca9378733eb14a5f) {
      continue;
    }

    var_2e2441e747b19673 utility::ent_flag_set("is_first_rotated");
    var_2e2441e747b19673 utility::ent_flag_set("is_finish_rotated");
    var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "off");
    level.var_790317d5e6e353b3.var_c6070e16c81619f1++;
  }
}

function private function_aa691d098166bae3(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level endon(#"hash_39da9feeb1e54eb9");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");

  if(b_skipped || var_97787b06ac7d7c0f || self.var_340e733ebf2ff06d && self.completed || level utility::flag("open_sesame")) {
    level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag_set("is_placed");
    return;
  }

  level thread function_51f12524c830dd09();
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag_wait("is_placed");
}

function private function_2af656c4985a7ed5(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag("is_placed")) {
    return;
  }

  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag_set("is_placed");
  level thread zm_quest::function_ad7936cf139a7fd7(5);
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::function_7c10ea82c1e305b8("body", "on");
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::function_7c10ea82c1e305b8("usable", "off");
  earthquake(0.12, 3, level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.origin, 1200);
  playrumbleonposition("heavy_1s", level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.origin);
  level.var_790317d5e6e353b3 utility::delaythread(1, &function_f03330a037a88f47, #"hash_dc4ed84b0148d33a", -1, player);
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_107cd2ba016ea8b2");
  wait 4;

  foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
    if(var_1be5586316eb3191.agent) {
      var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("fx", "siphon");
    }

    var_1be5586316eb3191.var_180eb370d406426b = playfxontagsbetweenclients(utility::getfx("skull_siphon_beam_fx"), var_1be5586316eb3191.agent, "j_head", level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.fx_tag, "tag_origin");

    if(var_1be5586316eb3191.var_180eb370d406426b) {
      var_1be5586316eb3191.var_180eb370d406426b thread namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
    }
  }

  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::function_7c10ea82c1e305b8("body", "off");
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent thread zm_quest::function_537ffe28010f5e83(0.25, 1200, "damage_light", 600);
  wait 2;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent thread utility::delay_notify(2.4, "stop_camera_shake_rumber");

  foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
    var_41b0ca109e0fc40d = var_1be5586316eb3191.num == 1 ? ["cage_raise1", "cage_break1"] : ["cage_raise2", "cage_break2"];
    var_1be5586316eb3191.animstruct thread scene::play([var_1be5586316eb3191.agent, var_1be5586316eb3191.agent.var_8c496e6decf0bae], var_41b0ca109e0fc40d, "zm_sat_skull_cage_scene");
    var_66b590519cfbdd4d = var_1be5586316eb3191.agent.var_8c496e6decf0bae.origin;
    var_56eb6de5565c2193 = var_66b590519cfbdd4d ?? var_1be5586316eb3191.agent.origin;
    level utility::noself_delaycall(2.6, &earthquake, 0.4, 1, var_56eb6de5565c2193, 800);
    level utility::noself_delaycall(2.6, &playrumbleonposition, "heavy_1s", var_56eb6de5565c2193);
    level utility::delaythread(2.6, &utility::play_sound_in_space, "evt_papq_skull_cage_explosion", var_56eb6de5565c2193);
  }

  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d.fx_tag thread utility::function_439f7faeb95d2028(3.5);
  level thread zm_quest::function_d5ef98341fd6a057([#"hash_6d093f7d7f632f29"], undefined, 1);
}

function private function_fef6c068974690a6(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag_set("is_placed");
  level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::function_7c10ea82c1e305b8("usable", "off");
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_c7048185893edbef").var_94c5b7d04e0c2501 = 1;
  level zm_quest::function_b57dfe9625966b0b(#"hash_eddef57694149fc8", 0, #"hash_a5afd8882680f6b1", 1, 0);
}

function private function_29f54b3274e25bb4(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"open_sesame");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");

  if(level utility::flag("open_sesame")) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_6f7921a1289e081d = 1;
  }

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    return;
  }

  self.var_94c5b7d04e0c2501 = undefined;
  level thread function_51f12524c830dd09();
  var_1e7e3306a4cf4b26 = level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_625bf8714fd7e8dc");

  if(!var_1e7e3306a4cf4b26.b_skipped && !var_1e7e3306a4cf4b26.var_97787b06ac7d7c0f && !var_1e7e3306a4cf4b26.var_d36be2d73e12f4fe) {
    wait 8.5;
  }

  foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
    if(!isalive(var_1be5586316eb3191.agent) || !var_1be5586316eb3191.agent) {
      continue;
    }

    if(var_1be5586316eb3191.var_180eb370d406426b) {
      var_1be5586316eb3191.var_180eb370d406426b delete();
    }

    var_1be5586316eb3191.agent val::reset("pq_skull", "ignoreme");
    var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("fx", "alive");
    var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("health", "ignore_damage");
    playFX(utility::getfx("cage_boom_fx"), var_1be5586316eb3191.agent.origin + (0, 0, 28), anglesToForward(var_1be5586316eb3191.agent.angles), anglestoup(var_1be5586316eb3191.agent.angles));
    var_1be5586316eb3191.animstruct scene::stop_object("Prop 1");
    var_1be5586316eb3191.animstruct utility::delaythread(0.25, &scene::stop);
    var_1be5586316eb3191.agent.e_mover utility::delaycall(0.26, &moveto, var_1be5586316eb3191.agent.origin + (0, 0, 28), 0.1);
  }

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    if(!var_2e2441e747b19673.mdl || var_2e2441e747b19673 utility::ent_flag("is_finish_rotated")) {
      continue;
    }

    var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "usable");
  }

  foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
    if(!isalive(var_1be5586316eb3191.agent) || !var_1be5586316eb3191.agent) {
      continue;
    }

    var_1be5586316eb3191.agent.var_bfbdd882fff3fed0 = 0;
    var_1be5586316eb3191.agent.var_2fc3a5fb762afb6e = 0;
    level notify(#"hash_323ddea58a826636", undefined, [var_1be5586316eb3191.agent]);
    var_1be5586316eb3191.agent function_66dc8b6ae969f66d(0);
    var_1be5586316eb3191 utility::delaythread(0.5, &function_b95bddad3b8a4f1);

    if(var_1be5586316eb3191.var_4462511ec56a8052 >= var_1be5586316eb3191.path_array.size) {
      continue;
    }

    if(var_1be5586316eb3191.var_4462511ec56a8052 >= 1) {
      var_1be5586316eb3191 utility::delaythread(0.5, &function_bb7d1abe300ec126, var_1be5586316eb3191.path_array[var_1be5586316eb3191.var_4462511ec56a8052].origin, undefined, undefined, 1);
      continue;
    }

    var_1be5586316eb3191 utility::delaythread(0.5, &function_bb7d1abe300ec126, var_1be5586316eb3191.path_array[1].origin, var_1be5586316eb3191.path_array[0].origin);
  }

  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_c7044385893e7295").var_94c5b7d04e0c2501 = 1;
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_c7044085893e6d7c").var_94c5b7d04e0c2501 = 1;
}

function private function_34d9cdfcc3b631e5(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level scriptable::function_dc174fecebb79952(&function_86f4d375df09a65a);

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");

    foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
      var_1be5586316eb3191.animstruct scene::stop_object("Prop 1");
      var_1be5586316eb3191.animstruct scene::stop();
      level function_3625296eb35e1458(var_1be5586316eb3191);
      var_1be5586316eb3191 utility::ent_flag_set("is_torch_delivered");
      var_1be5586316eb3191.animstruct scene::stop();
    }

    for(i = 0; i < level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0.size; i++) {
      var_4d376276647607c7 = level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[i];
      var_4d376276647607c7 function_760e6888e3e99e1d(1);
    }

    foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
      if(var_2e2441e747b19673 utility::ent_flag("is_finish_rotated")) {
        continue;
      }

      var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "usable");
    }
  }
}

function private function_34d2a3b178084055(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  var_1be5586316eb3191 = self.ref == #"hash_c7044385893e7295" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;
  level endon("cancel_hunt_each_skull" + var_1be5586316eb3191.num);
  var_482ec38e12e036dd = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2");

  if(!var_482ec38e12e036dd || var_482ec38e12e036dd == 0) {
    var_1be5586316eb3191.var_348491563c879773 = 0;
    level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2", 0);
  }

  if(level utility::flag("open_sesame")) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_6f7921a1289e081d = 1;
  }

  if(!isalive(var_1be5586316eb3191.agent)) {
    var_fb30f3b84d922147 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b");

    if(var_fb30f3b84d922147) {
      level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_402e0d074cc6f251" : #"hash_402e0a074cc6ed38").var_6f7921a1289e081d = 1;
      level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_402e0d074cc6f251" : #"hash_402e0a074cc6ed38").var_94c5b7d04e0c2501 = 1;
    }

    return;
  }

  if(b_skipped || var_97787b06ac7d7c0f || self.completed || level utility::flag("open_sesame")) {
    return;
  }

  while(var_1be5586316eb3191.var_4462511ec56a8052 < 1) {
    waitframe();
  }

  foreach(player in level.players) {
    player utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_scarab_artifact_1");
  }

  if(var_1be5586316eb3191.var_4462511ec56a8052 < var_1be5586316eb3191.path_array.size) {
    if(var_1be5586316eb3191.var_4462511ec56a8052 == 1) {
      results = var_1be5586316eb3191.agent utility::waittill_any_return_params("damage", "skip_to");
      isskipping = results["message"] == "skip_to";
    }

    self.var_94c5b7d04e0c2501 = 0;
    var_1be5586316eb3191 function_96d06a6ebdf6d263();
    var_6f978d6e06f99094 = isskipping ? results[0] : var_1be5586316eb3191.var_4462511ec56a8052;
    var_57128c33337aeaef = var_1be5586316eb3191 function_447d07e229236a98(var_6f978d6e06f99094);

    for(i = var_6f978d6e06f99094; i < var_1be5586316eb3191.path_array.size; i++) {
      if(i != var_6f978d6e06f99094 || isskipping) {
        var_1be5586316eb3191 function_bb7d1abe300ec126(var_1be5586316eb3191.path_array[i].origin);
      }

      var_492729916603c7c0 = i / var_1be5586316eb3191.path_array.size * 100;
      var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("cracks", var_492729916603c7c0 + "_damage");
      var_1f7e6ff49ed186ea = 0;
      var_57128c33337aeaef = var_1be5586316eb3191.var_16f82d5f13eaeea0[i - 1] ?? var_1be5586316eb3191.agent.maxhealth;
      var_f9e25bf667ccd796 = undefined;

      do {
        results = var_1be5586316eb3191.agent utility::waittill_any_return_params("damage", "skip_to");
        idamage = results["message"] == "damage" ? results[0] : -1;

        if(idamage < 0 && results[0] > var_1be5586316eb3191.var_4462511ec56a8052) {
          var_57128c33337aeaef = var_1be5586316eb3191 function_447d07e229236a98(results[0]);

          break;
        }

        if(level.var_790317d5e6e353b3.var_12ed98e1341a26ab != var_1be5586316eb3191) {
          var_1be5586316eb3191 function_96d06a6ebdf6d263();
        }

        level utility::play_sound_in_space("evt_papq_skull_damage_hit", var_1be5586316eb3191.agent.origin, var_1be5586316eb3191.agent);
        var_dd4e6b80d55fa6b3 = var_1be5586316eb3191.agent.health - idamage;
        damagetaken = var_57128c33337aeaef - var_1be5586316eb3191.agent.health;
        var_64bc501c93ac9b83 = int(damagetaken / var_1be5586316eb3191.var_64bc501c93ac9b83);

        if(var_64bc501c93ac9b83 > var_1f7e6ff49ed186ea) {
          var_c99e2dd45847a0db = var_64bc501c93ac9b83 - var_1f7e6ff49ed186ea;

          for(var_86732fe7e6ea3d2f = 0; var_86732fe7e6ea3d2f < var_c99e2dd45847a0db; var_86732fe7e6ea3d2f++) {
            var_1be5586316eb3191 thread function_bddb5cd64c663497(var_86732fe7e6ea3d2f * 0.075);
          }

          var_1f7e6ff49ed186ea = var_64bc501c93ac9b83;
        }

        var_1be5586316eb3191.agent.health = var_dd4e6b80d55fa6b3 < var_1be5586316eb3191.var_16f82d5f13eaeea0[i] ? var_1be5586316eb3191.var_16f82d5f13eaeea0[i] : var_dd4e6b80d55fa6b3;

        if(!isDefined(var_f9e25bf667ccd796)) {
          var_f9e25bf667ccd796 = results[1];
        }
      }
      while(var_1be5586316eb3191.agent.health > var_1be5586316eb3191.var_16f82d5f13eaeea0[i]);

      if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(var_f9e25bf667ccd796) && (!level.var_790317d5e6e353b3.var_2da12b930758856a || randomfloat(1) > 0.5)) {
        level.var_790317d5e6e353b3 thread function_c7e06474a927134f(var_f9e25bf667ccd796);
      }
    }

    var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("health", "ignore_damage_ghost");
    center = var_1be5586316eb3191.var_e9ae7534e6c19291.origin;
    var_34ff01d270745d15 = vectorNormalize(var_1be5586316eb3191.agent.e_mover.origin - center);
    theta = math::anglebetweenvectorssigned((1, 0, 0), var_34ff01d270745d15, (0, 0, 1));
    xdest = center[0] + cos(theta) * var_1be5586316eb3191.var_e9ae7534e6c19291.radius;
    ydest = center[1] + sin(theta) * var_1be5586316eb3191.var_e9ae7534e6c19291.radius;
    var_1be5586316eb3191 function_bb7d1abe300ec126((xdest, ydest, center[2]), undefined, 1);

    if(var_1be5586316eb3191.var_7f2eb0a6d3eaed2e) {
      level thread utility::draw_angles(var_1be5586316eb3191.agent.e_mover.angles, var_1be5586316eb3191.agent.e_mover.origin, (0, 1, 0), 10000, 1.5);
    }
  }

  var_1be5586316eb3191 utility::ent_flag_set("is_circling");
  var_1be5586316eb3191.agent.health = int(var_1be5586316eb3191.agent.maxhealth * 0.25);
  var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("cracks", "80_damage");
  var_1be5586316eb3191 thread function_2602f4ee6a678353();
  var_c798acade2b0d74a = getgroundposition(var_1be5586316eb3191.var_e9ae7534e6c19291.origin, 1);
  var_b3c889daa506785e = getclosestpointonnavmesh(var_c798acade2b0d74a);
  var_365221307520b549 = zone_manager::function_90e5c3e2272b0130(var_b3c889daa506785e);
  var_1be5586316eb3191 thread function_d02f207fbace53ba(1000, var_365221307520b549, "pq_skull_circle", 2000, 1500, "is_circling", 2, 4, 12, var_1be5586316eb3191.var_ae8733439bf340f4, var_1be5586316eb3191.var_e9ae7534e6c19291.origin);
  var_1be5586316eb3191.agent thread function_5c306f89da6592bf(var_1be5586316eb3191.var_e9ae7534e6c19291.origin);
  var_20cbbe41ae0129c8 = var_1be5586316eb3191.num == 1 ? [3, 4] : [1, 2];
  var_8af4bb0185feb88 = var_20cbbe41ae0129c8[var_1be5586316eb3191.var_7ec51dc914830dd1];
  var_1be5586316eb3191.agent thread namespace_b390d82c7dc91370::function_dba55b5c7bdfb0ed(var_8af4bb0185feb88, &function_a389dc321c1795e8, self.ref == #"hash_c7044385893e7295" ? "papq_sk1_done" : "papq_sk2_done");
  level namespace_3a4065374e79757b::function_c2dc5fbb02fcae3a("skull_battle_" + var_8af4bb0185feb88, [undefined, ["zone_sw_temple_entrance", "zone_sw_temple_mainhall", "zone_sw_temple_sideroom_landing"], ["zone_nw_temple_entrance", "zone_nw_temple_interior_steps"], ["zone_ne_temple_exterior_steps", "zone_ne_temple_courtyard", "zone_ne_temple_westwing_exterior", "zone_ne_temple_eastwing_exterior"], ["zone_se_temple_entrance", "zone_se_temple_finalroom", "zone_se_temple_mainhall_north", "zone_se_temple_mainhall_south"]][var_8af4bb0185feb88], #"hash_dd081789917f8d9d");
  var_1be5586316eb3191.agent utility::function_7c10ea82c1e305b8("health", "damage_detect");
  var_1be5586316eb3191.agent val::reset("pq_skull", "damage");
  var_1be5586316eb3191.agent waittill(#"death");
  deathorigin = var_1be5586316eb3191.agent.origin;
  deathangles = var_1be5586316eb3191.agent.angles;
  playFX(utility::getfx("skull_boom_fx"), deathorigin, anglesToForward(deathangles), anglestoup(deathangles));
  level.var_790317d5e6e353b3 thread function_f03330a037a88f47(#"hash_88369e0d8765096f", -1, undefined);
  level utility::play_sound_in_space("evt_papq_skull_explode", deathorigin);
  level namespace_3a4065374e79757b::function_e9fd14ede793ef0d("skull_battle_" + var_8af4bb0185feb88);
  var_1be5586316eb3191 utility::ent_flag_clear("is_circling");
  var_c6457b9450c88863 = getplayersinradius(deathorigin, 1250);

  foreach(player in var_c6457b9450c88863) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    if(!isDefined(player.shockname)) {
      player thread shellshock_utility_cpmp::_shellshock(%"sat_concussion_grenade_mp", #"stun", 2, 1);
    }

    player val::set("pq_skull_explode", "show_hud", 0);
    player thread utility::delaythread(1.8, &val::set, "pq_skull_explode", "show_hud", 1);
  }

  level function_3625296eb35e1458(var_1be5586316eb3191);
  var_1be5586316eb3191.var_8242e1e7ed6da21a = utility::spawn_model("tag_origin", deathorigin, deathangles);
  playFXOnTag(utility::getfx("skull_ball_fx"), var_1be5586316eb3191.var_8242e1e7ed6da21a, "tag_origin");

  if(!isDefined(var_1be5586316eb3191.var_87f8c6598b0699af)) {
    var_1be5586316eb3191.var_87f8c6598b0699af = function_47c86977a18df38b(level.var_790317d5e6e353b3.var_f0218d7a43516520, var_1be5586316eb3191.var_e9ae7534e6c19291.origin);
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_ff2398a72f6caaa7", var_1be5586316eb3191.var_87f8c6598b0699af.script_noteworthy), 1);
  var_123b7ddd1442cef7 = var_1be5586316eb3191.var_87f8c6598b0699af.origin + (0, 0, 24);
  var_57b263f3fd0a3e14 = (deathorigin + var_123b7ddd1442cef7) / 2;
  handle = (var_57b263f3fd0a3e14[0], var_57b263f3fd0a3e14[1], var_57b263f3fd0a3e14[2] + 84);
  var_1be5586316eb3191.var_8242e1e7ed6da21a utility::function_8001268940441423(deathorigin, var_123b7ddd1442cef7, handle, 2);

  if(var_1be5586316eb3191.var_8242e1e7ed6da21a) {
    var_1be5586316eb3191.var_8242e1e7ed6da21a delete();
  }
}

function private function_447d07e229236a98(var_7ec51dc914830dd1) {
  function_e2fc8115f872162d(self, var_7ec51dc914830dd1);
  healthtoset = self.var_16f82d5f13eaeea0[var_7ec51dc914830dd1 - 1] ?? self.agent.health;
  self.agent.health = healthtoset <= 0 ? 1 : healthtoset;
  return self.var_16f82d5f13eaeea0[var_7ec51dc914830dd1 - 2] ?? self.agent.maxhealth;
}

function private function_a389dc321c1795e8(var_8af4bb0185feb88) {
  return isalive(self) && self.agent_type == "sat_spawner_zombie_wither_zm_scpq";
}

function private function_5c306f89da6592bf(var_d39b3b01b149048d) {
  self endon(#"death");

  while(isalive(self)) {
    var_58ce97f82627f845 = getaiarrayinradius(var_d39b3b01b149048d, 1000);

    foreach(zombie in var_58ce97f82627f845) {
      if(!isalive(zombie)) {
        continue;
      }

      if(!zombie.var_3f41062a98e768c) {
        continue;
      }

      if(zombie.var_fafecd2eda47fc8c) {
        continue;
      }

      if(zombie.var_66f3cbed3259b86f) {
        continue;
      }

      if(!utility::time_has_passed(zombie.var_86afe1f742ee1973, 6)) {
        continue;
      }

      var_e3d7c56f21e0093a = zombie gettagorigin("j_head", 1);

      if(!var_e3d7c56f21e0093a || !sighttracepassed(var_e3d7c56f21e0093a, self.origin, 1, zombie, self)) {
        continue;
      }

      var_180eb370d406426b = undefined;
      var_180eb370d406426b = playfxontagsbetweenclients(utility::getfx("skull_power_beam_fx"), self, "j_head", zombie, "j_head");

      if(var_180eb370d406426b) {
        self.var_45b50570f735e635 = utility::play_sound_in_space("evt_papq_skull_siphon_beam_start", self.origin, self);
        var_180eb370d406426b thread namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
        zombie thread utility::delete_on_death(var_180eb370d406426b);
        var_180eb370d406426b thread utility::function_439f7faeb95d2028(0.75);
      }

      zombie.var_fafecd2eda47fc8c = 1;
      zombie utility::function_7c10ea82c1e305b8("base", "red_glow_eyes");
      zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", "pq_skull_circle", 6);
      wait 0.8;
    }

    waitframe();
  }
}

function private function_711becfe47313a11(dmg_struct) {
  var_c5541bc107fc443b = self.var_1be5586316eb3191.var_16f82d5f13eaeea0[self.var_1be5586316eb3191.var_4462511ec56a8052] ?? self.maxhealth;
  var_c5541bc107fc443b = self.var_1be5586316eb3191.var_4462511ec56a8052 > self.var_1be5586316eb3191.var_16f82d5f13eaeea0.size ? 0 : var_c5541bc107fc443b;
  var_dd4e6b80d55fa6b3 = self.health - dmg_struct.idamage;

  if(self.var_1be5586316eb3191 utility::ent_flag("is_circling")) {
    dmg_struct.var_d20799805edf0194 = utility::ent_flag("is_doing_jitter");

    if(utility::ent_flag("is_doing_jitter")) {
      self.health = int(dmg_struct.idamage) + 1000;
      var_dd4e6b80d55fa6b3 = self.health - dmg_struct.idamage;
    }

    if(var_dd4e6b80d55fa6b3 > 0) {
      return dmg_struct.idamage;
    }

    if(utility::ent_flag("is_doing_jitter")) {
      return 0;
    }

    self.e_mover notify(#"hash_85eaafb1a4703057");
    self notify(#"hash_2bbf1ddeb55ebe02");
    utility::function_7c10ea82c1e305b8("cracks", "100_damage");
    utility::ent_flag_set("is_doing_jitter");
    self.e_mover utility::do_jitter(7, 0.8, 0.8);
    val::reset("pq_skull", "death");
    self kill(self.origin, dmg_struct.eattacker, dmg_struct.einflictor);
    return dmg_struct.idamage;
  }

  if(var_dd4e6b80d55fa6b3 > var_c5541bc107fc443b) {
    return dmg_struct.idamage;
  }

  adjusteddamage = self.health - var_c5541bc107fc443b + 1;

  if(!isDefined(adjusteddamage) || adjusteddamage < 0) {
    return 0;
  }

  self notify(#"damage", adjusteddamage);
  return adjusteddamage;
}

function private function_8190555003c82e70(eattacker, smeansofdeath, shitloc) {
  return true;
}

function private function_bddb5cd64c663497(delay) {
  self.agent endon(#"death");

  if(delay > 0) {
    wait delay;
  }

  var_1be5586316eb3191 = self;
  spawnoptions = common_item::function_bc5ff2958b71a708(var_1be5586316eb3191.agent.origin, var_1be5586316eb3191.agent.angles);
  var_1ce91503250f410d = common_item::items_spawnitemfromscriptable(%"hash_1eee0e52bf4c061c", randomintrange(2, 3), spawnoptions);

  if(!isDefined(var_1ce91503250f410d)) {
    return;
  }

  e_mover = utility::spawn_model("tag_origin", var_1ce91503250f410d.origin, var_1ce91503250f410d.angles);
  var_1ce91503250f410d.e_mover = e_mover;
  var_1ce91503250f410d.e_mover endon(#"death");
  var_1ce91503250f410d endon(#"hash_3b5f54b955c0c6ec");
  waitframe();

  if(var_1ce91503250f410d) {
    if(var_1ce91503250f410d.linkedparent) {
      var_1ce91503250f410d utility::scriptable_clearparententity();
    }

    var_1ce91503250f410d utility::scriptable_setparententity(var_1ce91503250f410d.e_mover);
    xoffset = randomintrange(-64, 64);
    yoffset = randomintrange(-64, 64);
    v_landing = getgroundposition(var_1be5586316eb3191.agent.origin, 1) + (xoffset, yoffset, 0);
    v_landing = getclosestpointonnavmesh(v_landing) + (0, 0, 4);
    gravity = getdvarfloat(@ "bg_gravity", 0) * -1;
    dist = distance(var_1be5586316eb3191.agent.origin, v_landing);
    time = max(dist / 250, 0.5);
    delta = v_landing - var_1be5586316eb3191.agent.origin;
    drop = 0.5 * gravity * time * time;
    velocity = (delta[0] / time, delta[1] / time, (delta[2] - drop) / time);
    var_1ce91503250f410d.e_mover movegravity(velocity, time);
    wait time;

    if(var_1ce91503250f410d) {
      var_1ce91503250f410d.e_mover moveTo(v_landing, 0.25);

      if(!isDefined(level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3)) {
        level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3 = [];
      }

      level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3[level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3.size] = var_1ce91503250f410d;
      level utility::callsharedfunc(#"jetgun", #"hash_f5c28d458e95c1fc", var_1ce91503250f410d.e_mover);
    }
  }

  var_d59cd2c32ab310c5 = undefined;

  while(isDefined(var_1ce91503250f410d)) {
    a_players = var_d59cd2c32ab310c5 ? level.players : getplayersinradius(var_1ce91503250f410d.origin, 256, undefined, 1);
    var_a973697b8fe90e80 = utility::get_array_of_closest(var_1ce91503250f410d.origin, a_players);
    var_2f8f8419c9ba51d3 = 0;

    foreach(player in var_a973697b8fe90e80) {
      if(isDefined(var_1ce91503250f410d.e_mover) && (player function_14da84d716fa9b63(var_1ce91503250f410d) || isDefined(var_d59cd2c32ab310c5))) {
        v_destination = var_d59cd2c32ab310c5 ?? player getcentroid();
        var_d59cd2c32ab310c5 = undefined;
        move_vector = 350 * level.framedurationseconds * vectorNormalize(v_destination - var_1ce91503250f410d.e_mover.origin);
        var_2f8f8419c9ba51d3 = 1;
        var_1ce91503250f410d.e_mover moveTo(var_1ce91503250f410d.e_mover.origin + move_vector, level.framedurationseconds);
        break;
      }
    }

    if(!var_2f8f8419c9ba51d3 && (level utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba") && !utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_1ce91503250f410d.e_mover.origin) || !ispointonnavmesh(var_1ce91503250f410d.e_mover.origin))) {
      a_alive_players = utility::get_alive_players();
      closest_player = utility::get_array_of_closest(var_1ce91503250f410d.e_mover.origin, a_alive_players)[0];

      if(isDefined(closest_player.origin) && closest_player function_14da84d716fa9b63(var_1ce91503250f410d)) {
        var_d59cd2c32ab310c5 = closest_player.origin + (0, 0, 30);
      }
    }

    wait level.framedurationseconds;
  }

  if(!isDefined(level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3)) {
    level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3 = [];
  }

  if(var_1ce91503250f410d) {
    level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3 = arrayremove(level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3, var_1ce91503250f410d);
  } else {
    level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3 = function_5713d46873b29625(level.var_790317d5e6e353b3.var_b127d1ef4a2d06c3);
  }

  e_mover thread utility::function_439f7faeb95d2028(1);
  e_mover utility::function_51a662d7927dccc7(var_1ce91503250f410d);
}

function private function_14da84d716fa9b63(orb) {
  if(distance(self getcentroid(), orb.origin) > 164) {
    return false;
  }

  if(!isalive(self) || player::isinlaststand(self)) {
    return false;
  }

  return true;
}

function private function_2602f4ee6a678353() {
  level endon(#"game_ended");
  self endon(#"death");
  self.agent endon(#"death", #"hash_2bbf1ddeb55ebe02");
  self.var_e9ae7534e6c19291.link = utility::spawn_model("tag_origin", self.var_e9ae7534e6c19291.origin, self.var_e9ae7534e6c19291.angles);
  self.agent.e_mover thread utility::follow_circle(self.var_e9ae7534e6c19291.radius, 10, self.var_e9ae7534e6c19291.link, 1);
  self.var_e9ae7534e6c19291.link bobbing((0, 0, 1), 24, 3);
  self.agent.e_mover waittill(#"hash_178b30eec613e765");

  while(self.agent.health > 0) {
    self.agent.e_mover thread utility::follow_circle(self.var_e9ae7534e6c19291.radius, 10, self.var_e9ae7534e6c19291.link, 1);
    waitframe();
    self.agent.e_mover waittill(#"hash_178b30eec613e765");
  }

  self.var_e9ae7534e6c19291.link delete();
}

function private function_bb7d1abe300ec126(endpos, var_5d861183a36f94d3, var_4545f531d62eb660, var_eebcce8e08dc108a = 0) {
  level endon(#"game_ended");
  self endon(#"death");
  self.agent endon(#"death", #"hash_cca7d4b2926fc69a");

  if(!self.agent utility::ent_flag("is_laughing")) {
    self.animstruct scene::stop();
    self.agent utility::ent_flag_set("is_laughing");
    self.agent thread utility::animscripted_loop("laugh");
  }

  if(!self.agent utility::function_9f2c41c1dcc8c94("health", "ignore_damage")) {
    self.agent utility::function_7c10ea82c1e305b8("health", "ignore_damage_ghost");
  }

  self.agent val::set("pq_skull", "damage", 0);
  self.agent notify(#"hash_7cb487854903bb15");
  lastpos = self.agent.e_mover.origin;
  startpos = self.agent.e_mover.origin;
  var_e16f272d8e313f8a = endpos - startpos;
  var_484987054d287200 = distance(endpos, startpos);
  var_b8ab41d078a21300 = vectorNormalize(var_e16f272d8e313f8a);
  var_a09c5040fab635e3 = mapfloat(150, 1750, 24, 36, var_484987054d287200);
  velocity = mapfloat(150, 1500, 100, 225, var_484987054d287200);
  velocity = var_5d861183a36f94d3 ? velocity * 0.75 : velocity;
  moveintervaltime = 0.1;
  var_ab37e61e5b18a09 = velocity * moveintervaltime;
  x = int(mapfloat(150, 1500, 2, 6, var_484987054d287200));
  var_2554c51c9e7c75fb = math::radians_to_degrees(x * 2 * 3.14159 - 1.5708);
  var_2d6c72e58535776b = 0;
  var_b6c0447bace3586c = 0;

  while(!var_eebcce8e08dc108a) {
    var_4860c6e042607dd3 = clamp(var_b6c0447bace3586c / var_484987054d287200, 0, 1);

    if(var_5d861183a36f94d3) {
      var_5f8bc94d517962e4 = utility::function_6600b8c9962021e(var_4860c6e042607dd3, startpos, endpos, var_5d861183a36f94d3);
      var_becd52aec83a4887 = 2 * (1 - var_4860c6e042607dd3) * (var_5d861183a36f94d3 - startpos) + 2 * var_4860c6e042607dd3 * (endpos - var_5d861183a36f94d3);

      if(length(var_becd52aec83a4887) <= 0.001) {
        var_becd52aec83a4887 = var_b8ab41d078a21300;
      }

      var_becd52aec83a4887 = vectorNormalize(var_becd52aec83a4887);
    } else {
      var_5f8bc94d517962e4 = startpos + var_e16f272d8e313f8a * var_4860c6e042607dd3;
      var_becd52aec83a4887 = var_b8ab41d078a21300;
    }

    var_a00f5158c7af1808 = (0, 0, var_a09c5040fab635e3 * sin(var_2554c51c9e7c75fb * (var_4860c6e042607dd3 + var_2d6c72e58535776b)));
    movetopoint = var_5f8bc94d517962e4 + var_a00f5158c7af1808;
    totarget = movetopoint - self.agent.e_mover.origin;

    if(length(totarget) <= 0.001) {
      var_3036022de69e7462 = var_becd52aec83a4887;
    } else {
      var_3036022de69e7462 = vectorNormalize(totarget);
    }

    self.agent.e_mover moveTo(movetopoint, moveintervaltime);

    if(var_4860c6e042607dd3 < 1 && (var_4860c6e042607dd3 < 0.25 || var_4860c6e042607dd3 > 0.8)) {
      self.var_40041eb298806395 = var_3036022de69e7462 * 24 + endpos;
      self.var_4b03e79ae816beee = 1;
      self.var_c8f23fb3965a475e = undefined;
    } else {
      self.var_40041eb298806395 = undefined;
      self.var_4b03e79ae816beee = 0;
      self.var_c8f23fb3965a475e = 0;
    }

    thread function_7dff009c19e77de6();
    wait moveintervaltime;
    var_b6c0447bace3586c += var_ab37e61e5b18a09;

    if(var_b6c0447bace3586c >= var_484987054d287200) {
      break;
    }

    line(lastpos, self.agent.e_mover.origin, (1, 0, 0), 1, 0, 1000);
    lastpos = self.agent.e_mover.origin;
  }

  if(var_eebcce8e08dc108a) {
    self.agent.e_mover.origin = endpos;
    self.agent.e_mover.angles = (0, self.agent.e_mover.angles[1], self.agent.e_mover.angles[2]);
    var_78577e2edef1517d = self.var_4462511ec56a8052;
  } else {
    self.var_40041eb298806395 = undefined;
    self.agent.e_mover rotateTo((0, self.agent.e_mover.angles[1], self.agent.e_mover.angles[2]), 0.1);
    var_78577e2edef1517d = self.var_4462511ec56a8052 + 1;
  }

  function_e2fc8115f872162d(self, var_78577e2edef1517d);

  if(!var_4545f531d62eb660) {
    var_1f3f8862a9b3c272 = var_3036022de69e7462 ? vectorcross((0, 0, 1), var_3036022de69e7462) : var_b8ab41d078a21300;
    thread function_8a70a409414e99bb(var_1f3f8862a9b3c272, 1, 60, 0, 30);
  }

  self.var_c8f23fb3965a475e = 1;
  self.var_4b03e79ae816beee = 0;
  self.agent utility::function_7c10ea82c1e305b8("health", "damage_detect");
  self.agent val::reset("pq_skull", "damage");
}

function private function_8a70a409414e99bb(var_b8ab41d078a21300 = (1, 0, 0), var_d777601be7287ee7 = 1, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b) {
  self.agent endon(#"death", #"hash_7cb487854903bb15");
  var_4316f5d39d585595 = self.agent.e_mover.origin;
  var_d777601be7287ee7 = var_d777601be7287ee7;
  var_edfa19e75eb7e3e1 = var_d777601be7287ee7 ? var_edfa19e75eb7e3e1 * -1 : var_edfa19e75eb7e3e1;
  var_edfa18e75eb7e1ae = var_d777601be7287ee7 ? var_edfa18e75eb7e1ae * -1 : var_edfa18e75eb7e1ae;
  var_edfa17e75eb7df7b = var_d777601be7287ee7 ? var_edfa17e75eb7df7b * -1 : var_edfa17e75eb7df7b;
  worldup = (0, 0, 1);
  var_716c10236e9a3ea9 = vectorNormalize(vectorcross(var_b8ab41d078a21300, worldup));
  var_52ce807d6d593c26 = vectorNormalize(vectorcross(var_716c10236e9a3ea9, var_b8ab41d078a21300));
  velocity = 110;
  moveintervaltime = 0.08;
  var_ab37e61e5b18a09 = velocity * moveintervaltime;
  var_b7a83c120c2a977b = 1.3;
  var_a2be2bf3eca86d10 = 0.75;
  var_c83f8754d9a38950 = 0.5;
  var_14eb833a28b4357a = 1;

  if(var_edfa17e75eb7df7b >= 0) {
    var_de22377a794b43c = function_9fb3989280ff645(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, 45, 135);
    var_fc28b0deec62917c = function_9fb3989280ff645(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, 135, 225);
  } else {
    var_de22377a794b43c = function_9fb3989280ff645(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, 135, 225);
    var_fc28b0deec62917c = function_9fb3989280ff645(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, 45, 135);
  }

  var_da87357e609b2c8f = 180;
  var_51bb5f8788144c55 = var_da87357e609b2c8f + 1;
  startpoint = function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, 1);
  var_5f7e954fef5f7dd1 = function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, var_51bb5f8788144c55);
  var_3b36b63dbb87b3c = distance(startpoint, var_5f7e954fef5f7dd1);
  var_da87357e609b2c8f += var_ab37e61e5b18a09 / max(var_3b36b63dbb87b3c, 0.001);
  var_40c6fbcff3780891 = 0;
  var_bb1c24cf988f60e9 = 0;
  var_7bbf9d2f36f06e0a = 0;
  var_9d85241c95a6c94a = 0;
  currentspeedscale = 1;
  var_ae007d03d938d588 = 1;
  var_be7c344476f9fb5d = 1;
  lastpos = self.agent.e_mover.origin;

  do {
    movetopoint = function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, var_da87357e609b2c8f);
    var_e81d5935ec5b77e0 = distance(lastpos, movetopoint);
    upoffset = sin(var_da87357e609b2c8f * 2) * var_edfa17e75eb7df7b;
    var_fd57c9695177f68c = upoffset < var_40c6fbcff3780891;

    if(var_fd57c9695177f68c != var_bb1c24cf988f60e9) {
      var_7bbf9d2f36f06e0a = 0;
      var_9d85241c95a6c94a = 0;
      var_ae007d03d938d588 = currentspeedscale;
      var_be7c344476f9fb5d = var_fd57c9695177f68c ? var_b7a83c120c2a977b : 1;
    }

    if(var_fd57c9695177f68c) {
      var_7bbf9d2f36f06e0a += var_e81d5935ec5b77e0;
      var_1b8fd6c3b8f885a8 = clamp(var_7bbf9d2f36f06e0a / max(var_de22377a794b43c * var_a2be2bf3eca86d10, 0.001), 0, 1);
      var_a11e7865545aeb70 = lerp(var_ae007d03d938d588, var_be7c344476f9fb5d, var_1b8fd6c3b8f885a8);
    } else {
      var_9d85241c95a6c94a += var_e81d5935ec5b77e0;
      var_a230cef720a2dfe8 = clamp(var_9d85241c95a6c94a / max(var_fc28b0deec62917c * var_c83f8754d9a38950, 0.001), 0, 1);
      var_a11e7865545aeb70 = lerp(var_ae007d03d938d588, var_be7c344476f9fb5d, var_a230cef720a2dfe8);
    }

    speedscale = lerp(currentspeedscale, var_a11e7865545aeb70, var_14eb833a28b4357a);
    currentspeedscale = speedscale;
    var_bb1c24cf988f60e9 = var_fd57c9695177f68c;
    var_40c6fbcff3780891 = upoffset;
    self.agent.e_mover moveTo(movetopoint, moveintervaltime);
    wait moveintervaltime;
    var_51bb5f8788144c55 = var_da87357e609b2c8f + 1;
    var_76292ac89bc037c5 = function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, var_51bb5f8788144c55);
    var_a2bea4b7ff543195 = distance(movetopoint, var_76292ac89bc037c5);
    var_7d565fee6c2f9d1 = var_ab37e61e5b18a09 * speedscale / max(var_a2bea4b7ff543195, 0.001);
    var_da87357e609b2c8f += var_7d565fee6c2f9d1;
    lastpos = self.agent.e_mover.origin;
  }
  while(true);
}

function private function_9fb3989280ff645(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, var_6af6d6647c72141f = 0, var_11530950ea14ee1e = 180, var_d4c980a85b7bde52 = 1) {
  if(var_d4c980a85b7bde52 <= 0) {
    var_d4c980a85b7bde52 = 1;
  }

  totaldistance = 0;
  prevpoint = function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, var_6af6d6647c72141f);
  phase = var_6af6d6647c72141f + var_d4c980a85b7bde52;

  while(phase <= var_11530950ea14ee1e) {
    nextpoint = function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, phase);
    totaldistance += distance(prevpoint, nextpoint);
    prevpoint = nextpoint;
    phase += var_d4c980a85b7bde52;
  }

  return totaldistance;
}

function private function_f432d0a80e4fc236(var_4316f5d39d585595, var_716c10236e9a3ea9, var_b8ab41d078a21300, var_52ce807d6d593c26, var_edfa19e75eb7e3e1, var_edfa18e75eb7e1ae, var_edfa17e75eb7df7b, var_da87357e609b2c8f) {
  rightoffset = sin(var_da87357e609b2c8f) * var_edfa19e75eb7e3e1;
  fwdoffset = sin(var_da87357e609b2c8f * 2) * var_edfa18e75eb7e1ae;
  upoffset = sin(var_da87357e609b2c8f * 2) * var_edfa17e75eb7df7b;
  return var_4316f5d39d585595 + var_716c10236e9a3ea9 * rightoffset + var_b8ab41d078a21300 * fwdoffset + var_52ce807d6d593c26 * upoffset;
}

function private function_7dff009c19e77de6() {
  self.agent endon(#"death", #"hash_cca7d4b2926fc69a");

  if(self.agent.var_97745da8b76ccf48) {
    return;
  }

  var_2e5bc2b05f3dbe94 = function_47c86977a18df38b(level.var_790317d5e6e353b3.var_59bc9f460dcca5f3, self.agent.e_mover.origin);

  if(!isDefined(var_2e5bc2b05f3dbe94)) {
    return;
  }

  if(distancesquared(self.agent.e_mover.origin, var_2e5bc2b05f3dbe94.origin) > squared(64)) {
    return;
  }

  if(level utility::flag(var_2e5bc2b05f3dbe94.script_flag_set)) {
    return;
  }

  self.agent.var_97745da8b76ccf48 = var_2e5bc2b05f3dbe94;
  playFXOnTag(utility::getfx("skull_phase_fx"), self.agent, "j_skull_jaw");

  do {
    waitframe();
  }
  while(distancesquared(self.agent.e_mover.origin, self.agent.var_97745da8b76ccf48.origin) <= squared(64));

  self.agent.var_97745da8b76ccf48 = undefined;
}

function private function_b95bddad3b8a4f1() {
  self notify(#"hash_9f4a547b5eee80b4");
  self endon(#"hash_9f4a547b5eee80b4");
  self endon(#"death");
  self.agent endon(#"death");
  self.agent callback::add("on_zombie_ai_damaged", &function_961d3eae1c87e316);
  var_acfa7617de64218 = int(level.frameduration * 1.5);
  var_79b6d5a76ca49c0f = var_acfa7617de64218;
  var_88a16b6613fa2583 = undefined;
  var_353d5314e0e289a8 = undefined;
  var_4ef597a052690b39 = undefined;

  do {
    if(self.var_7375786dc498b042 || !self.agent.e_mover) {
      waitframe();
      continue;
    }

    if(!self.var_40041eb298806395) {
      if(self.var_4b03e79ae816beee) {
        waitframe();
        continue;
      }

      var_915bb1a64d88fe6f = self.agent.e_mover.origin + anglesToForward((0, 0, 0)) * 56;
      closest_player = function_65279b9a6f7b8052();
      var_b989d260623bdfb5 = !isDefined(closest_player);

      if(closest_player) {
        distsq = distancesquared(self.agent.e_mover.origin, closest_player.origin);
        var_b989d260623bdfb5 = distsq > squared(1200);
      }

      if(var_b989d260623bdfb5) {
        var_5bbcb415badb8b51 = undefined;
        v_pos = var_915bb1a64d88fe6f;
        var_353d5314e0e289a8 = 0.3;
        var_4ef597a052690b39 = 0.08;
      } else {
        var_353d5314e0e289a8 = 0.2;
        var_4ef597a052690b39 = 0.05;

        if(!level utility::time_has_passed(var_5bbcb415badb8b51, 2) && self.var_c8f23fb3965a475e) {
          var_353d5314e0e289a8 = 0.1;
          var_4ef597a052690b39 = 0.02;
        }

        v_pos = closest_player.origin;

        switch (closest_player getstance()) {
          case #"hash_c6775c88e38f7803":
            v_pos += (0, 0, 60);
            break;
          case #"hash_3fed0cbd303639eb":
            v_pos += (0, 0, 40);
            break;
          case #"hash_d91940431ed7c605":
            v_pos += (0, 0, 11);
            break;
        }

        if(!isDefined(var_5bbcb415badb8b51)) {
          var_5bbcb415badb8b51 = gettime();
        }
      }
    } else {
      var_353d5314e0e289a8 = 0.08;
      var_4ef597a052690b39 = 0.01;
      v_pos = self.var_40041eb298806395;
      var_5bbcb415badb8b51 = undefined;
    }

    multiplier = var_79b6d5a76ca49c0f ? mapfloat(0, var_acfa7617de64218, var_353d5314e0e289a8, var_4ef597a052690b39, var_79b6d5a76ca49c0f) : var_353d5314e0e289a8;

    if(!isDefined(v_pos)) {
      waitframe();
      continue;
    }

    goalangles = vectortoangles(v_pos - self.agent.e_mover.origin);

    if(!isDefined(goalangles)) {
      waitframe();
      continue;
    }

    var_bd2358a7a102fd09 = function_da0487dd086b6da9(goalangles - self.agent.e_mover.angles);
    newangles = var_bd2358a7a102fd09 * multiplier;
    newangles = function_da0487dd086b6da9(self.agent.e_mover.angles + newangles);
    self.agent.e_mover.angles = newangles;

    if(var_79b6d5a76ca49c0f > 0) {
      var_79b6d5a76ca49c0f--;
    }

    if(!isDefined(var_88a16b6613fa2583) && vectordot(anglesToForward(self.agent.e_mover.angles), vectorNormalize(v_pos - self.agent.e_mover.origin)) > 0.99) {
      var_88a16b6613fa2583 = gettime();
    }

    waitframe();
  }
  while(true);
}

function private function_961d3eae1c87e316(dmg_struct) {
  self.var_1be5586316eb3191 endon(#"death");
  self endon(#"death");
  self.e_mover endon(#"death");

  if(!isalive(self) || !self.e_mover) {
    return;
  }

  if(!dmg_struct.vpoint || !dmg_struct.vdir || !dmg_struct.idamage) {
    return;
  }

  if(self.var_1be5586316eb3191.var_7375786dc498b042) {
    return;
  }

  if(dmg_struct.smeansofdeath == "MOD_EXPLOSIVE" || dmg_struct.smeansofdeath == "MOD_GRENADE_SPLASH" || dmg_struct.smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    return dmg_struct.idamage;
  }

  var_1be5586316eb3191 = self.var_1be5586316eb3191;
  vpoint = dmg_struct.vpoint;
  vdir = dmg_struct.vdir;
  idamage = dmg_struct.idamage;
  var_1be5586316eb3191.var_7375786dc498b042 = 1;
  var_8acddcc653508613 = 35;
  var_8c4ba9ce3068a1d9 = 60;
  var_c5d50247d95c3f67 = int(mapfloat(30, 100, var_8acddcc653508613, var_8c4ba9ce3068a1d9, idamage));
  var_6a96e7d5a9589d5f = anglestoaxis(self.e_mover.angles);
  var_c8e1c9f5bd16db95 = self gettagorigin("j_head", 1) ?? self.e_mover.origin;
  var_665922a655a404a0 = vpoint - var_c8e1c9f5bd16db95;
  var_b4d9de79d0d10d09 = vectorcross(var_665922a655a404a0, vdir);

  if(lengthsquared(var_b4d9de79d0d10d09) < 0.001) {
    var_b4d9de79d0d10d09 = var_6a96e7d5a9589d5f["right"];
  }

  var_b4d9de79d0d10d09 = vectorNormalize(var_b4d9de79d0d10d09);
  var_99efa26eb24d9253 = rotatepointaroundvector(var_b4d9de79d0d10d09, var_6a96e7d5a9589d5f["forward"], var_c5d50247d95c3f67);
  var_5e29ecf6789f8344 = rotatepointaroundvector(var_b4d9de79d0d10d09, var_6a96e7d5a9589d5f["right"], var_c5d50247d95c3f67);
  var_e8a13c977351e83 = rotatepointaroundvector(var_b4d9de79d0d10d09, var_6a96e7d5a9589d5f["up"], var_c5d50247d95c3f67);
  v_dest = axistoangles(var_99efa26eb24d9253, var_5e29ecf6789f8344, var_e8a13c977351e83);
  self.e_mover rotateTo(v_dest, 0.2, 0.2);
  self.e_mover waittill(#"rotatedone");
  var_1be5586316eb3191.var_7375786dc498b042 = 0;
}

function private function_da0487dd086b6da9(angles) {
  return (angleclamp180(angles[0]), angleclamp180(angles[1]), angleclamp180(angles[2]));
}

function private function_65279b9a6f7b8052() {
  level endon(#"game_ended");
  closestplayer = undefined;
  closestdistsq = undefined;
  var_c6457b9450c88863 = getplayersinradius(self.agent.e_mover.origin, 1200);

  foreach(player in var_c6457b9450c88863) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    distsq = distancesquared(self.agent.e_mover.origin, player.origin);

    if(!isDefined(closestdistsq) || distsq < closestdistsq) {
      closestdistsq = distsq;
      closestplayer = player;
    }
  }

  return closestplayer;
}

function private function_bd78ba8efdb51574(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(self.ref == #"hash_c7044385893e7295") {
    level utility::flag_set("papq_sk1_done");
  } else {
    level utility::flag_set("papq_sk2_done");
  }

  var_1be5586316eb3191 = self.ref == #"hash_c7044385893e7295" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
    level function_3625296eb35e1458(var_1be5586316eb3191);
    var_1be5586316eb3191 utility::ent_flag_set("is_torch_delivered");

    if(b_skipped || level utility::flag("open_sesame")) {
      if(!var_97787b06ac7d7c0f) {
        if(!level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0] utility::ent_flag("is_lit")) {
          level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0] function_760e6888e3e99e1d(1);
        } else {
          level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[1] function_760e6888e3e99e1d(1);
        }
      }

      if(!isDefined(var_1be5586316eb3191.var_87f8c6598b0699af)) {
        var_1be5586316eb3191.var_87f8c6598b0699af = function_47c86977a18df38b(level.var_790317d5e6e353b3.var_f0218d7a43516520, var_1be5586316eb3191.var_e9ae7534e6c19291.origin);
      }

      var_1be5586316eb3191.var_87f8c6598b0699af function_760e6888e3e99e1d(0);
      var_1be5586316eb3191.var_87f8c6598b0699af utility::ent_flag_set("is_usurped_power_first_grabbed");
      var_1be5586316eb3191.var_87f8c6598b0699af utility::function_7c10ea82c1e305b8("usable", "off");
      level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_ff2398a72f6caaa7", var_1be5586316eb3191.var_87f8c6598b0699af.script_noteworthy), 1);
    }
  }

  foreach(event, callback_func in level.var_790317d5e6e353b3.var_713c5655813be1c1) {
    if(!level callback::exists(event, callback_func, var_1be5586316eb3191.var_87f8c6598b0699af)) {
      continue;
    }

    level callback::remove(event, callback_func, var_1be5586316eb3191.var_87f8c6598b0699af);
  }
}

function private function_3625296eb35e1458(var_1be5586316eb3191) {
  var_1be5586316eb3191 utility::ent_flag_set("is_destroyed");

  if(var_1be5586316eb3191.animstruct) {
    var_1be5586316eb3191.animstruct scene::stop();
  }

  if(var_1be5586316eb3191.var_180eb370d406426b) {
    var_1be5586316eb3191.var_180eb370d406426b delete();
  }

  if(var_1be5586316eb3191.agent) {
    var_1be5586316eb3191.agent kill();
  }

  if(var_1be5586316eb3191.var_8242e1e7ed6da21a) {
    var_1be5586316eb3191.var_8242e1e7ed6da21a delete();
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_db1d1fe1fed0d0fa" : #"hash_c040c10873125dd9", 6);
}

function private function_fdba62bd6315bdb5(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  var_1be5586316eb3191 = self.ref == #"hash_402e0d074cc6f251" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;
  var_482ec38e12e036dd = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2");

  if(!var_482ec38e12e036dd || var_482ec38e12e036dd == 2) {
    var_1be5586316eb3191.var_348491563c879773 = 2;
    level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2", 2);
  }

  if(level utility::flag("open_sesame")) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_6f7921a1289e081d = 1;
  }

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    return;
  }

  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  level function_3625296eb35e1458(var_1be5586316eb3191);

  if(!isDefined(var_1be5586316eb3191.var_87f8c6598b0699af)) {
    var_1be5586316eb3191.var_87f8c6598b0699af = function_47c86977a18df38b(level.var_790317d5e6e353b3.var_f0218d7a43516520, var_1be5586316eb3191.var_e9ae7534e6c19291.origin);
  }

  var_1be5586316eb3191.var_87f8c6598b0699af.var_1be5586316eb3191 = var_1be5586316eb3191;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_ff2398a72f6caaa7", var_1be5586316eb3191.var_87f8c6598b0699af.script_noteworthy), 1);

  foreach(event, callback_func in level.var_790317d5e6e353b3.var_713c5655813be1c1) {
    if(level callback::exists(event, callback_func, var_1be5586316eb3191.var_87f8c6598b0699af)) {
      continue;
    }

    level callback::add(event, callback_func, var_1be5586316eb3191.var_87f8c6598b0699af);
  }

  var_fb30f3b84d922147 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b");
  var_1be5586316eb3191.var_87f8c6598b0699af.var_3a45536cff3b28ac = var_fb30f3b84d922147 == 2 || var_fb30f3b84d922147 == 3 ? 3 : 0;

  if(!var_fb30f3b84d922147 || var_fb30f3b84d922147 != 2) {
    var_1be5586316eb3191.var_87f8c6598b0699af function_760e6888e3e99e1d(1);
    var_1be5586316eb3191.var_87f8c6598b0699af utility::function_7c10ea82c1e305b8("usable", "usable");
    var_1be5586316eb3191 function_96d06a6ebdf6d263();
  }

  if(var_fb30f3b84d922147) {
    var_1be5586316eb3191.var_87f8c6598b0699af utility::ent_flag_set("is_usurped_power_first_grabbed");
    return;
  }

  var_1be5586316eb3191.var_87f8c6598b0699af utility::ent_flag_wait("is_usurped_power_first_grabbed");
}

function private function_10f75cf5ef72a3fd(player) {
  level endon(#"game_ended");

  if(player.interactions_disabled || level utility::flag("disallow_usurped_power") || player utility::function_9f2c41c1dcc8c94("corrupted_fx", "unstable_on")) {
    return;
  }

  if(self.item) {
    return;
  }

  if(level utility::issharedfuncdefined(#"quest", #"hash_cd5baec2a82d6549") && self.var_8af4bb0185feb88) {
    var_2e25c90c129ceb3a = level utility::callsharedfunc(#"quest", #"hash_cd5baec2a82d6549", player, self);

    if(var_2e25c90c129ceb3a) {
      return;
    }
  }

  var_c1c24ffc02cba7ab = {
    #var_3dfb48cd2da760ed: self.var_87f8c6598b0699af.var_3dfb48cd2da760ed
  };

  if(!player callback::exists("usurped_power_deploying", &function_22c69cd5983a09d, self.var_87f8c6598b0699af)) {
    player callback::add("usurped_power_deploying", &function_22c69cd5983a09d, self.var_87f8c6598b0699af);
  }

  if(self.var_87f8c6598b0699af.var_3dfb48cd2da760ed) {
    level zm_quest::function_6265be8d0549e1b1(#"hash_9f1bb06f19fe2521", hashcat(#"hash_d093261ec76a4ecb", self.var_f0b5da46a7827255.script_noteworthy));
  }

  var_997d4b6005a845d1 = self.var_87f8c6598b0699af utility::ent_flag("has_cosmic_power");
  equipinfo = namespace_e9c7b42a427c6c3a::function_aa41c31517f84e7e(player, var_997d4b6005a845d1, var_c1c24ffc02cba7ab);

  if(player callback::exists("usurped_power_deploying", &function_22c69cd5983a09d, self.var_87f8c6598b0699af)) {
    player callback::remove("usurped_power_deploying", &function_22c69cd5983a09d, self.var_87f8c6598b0699af);
  }
}

function private function_f306401e80062fef(interact, player) {
  var_42555a5e56e33403 = !player isonground() && !player isswimming() || player isonladder() || player utility::ent_flag("is_usurped_power_grabbed") || player utility::function_9f2c41c1dcc8c94("corrupted_fx", "unstable_on");

  if(level utility::flag("disallow_usurped_power") || player.interactions_disabled || var_42555a5e56e33403 || interact.item) {
    return {
      #interactable: 0, #string: &"", #type: "HINT_NOBUTTON"};
  } else if(interact utility::function_9f2c41c1dcc8c94("usable", "cooldown")) {
    return {
      #interactable: 0, #string: &"shared_hintstrings/trap_cooldown_hint", #type: "HINT_NOBUTTON"};
  } else if(interact utility::function_9f2c41c1dcc8c94("usable", "usable") && interact.var_87f8c6598b0699af utility::ent_flag("is_lit")) {
    string = interact.var_87f8c6598b0699af utility::ent_flag("has_cosmic_power") ? &"ZM_SAT_SCARAB/TAKE_APWR" : &"ZM_SAT_SCARAB/TAKE_UPWR";
    return {
      #string: string, #type: "HINT_NOICON"};
  } else if(level zm_quest::function_b0a5181ebe7bb905() && isDefined(level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982) && interact.script_noteworthy && level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982 == int(interact.script_noteworthy) && !interact.item && level utility::flag("totes_check_check" + level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982) && !level utility::flag("totes_plop_hop" + level.var_26112dbbdc1ccb65.var_a1b2e808da2bc982)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_SCARAB_POST/PLACE_TOTEM", #type: "HINT_BUTTON"};
  }

  return {
    #interactable: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_22c69cd5983a09d(sparams, var_87f8c6598b0699af) {
  player = sparams.player;
  equipinfo = sparams.equipinfo;
  deployweapon = equipinfo.deployweapon;
  var_87f8c6598b0699af utility::ent_flag_set("is_usurped_power_first_grabbed");

  if(!isDefined(var_87f8c6598b0699af.var_3a45536cff3b28ac)) {
    var_87f8c6598b0699af.var_3a45536cff3b28ac = 0;
  }

  var_87f8c6598b0699af.var_3a45536cff3b28ac++;
  var_87f8c6598b0699af.var_5e2221840c5be55d = player;
  var_87f8c6598b0699af function_760e6888e3e99e1d(0);
  equipinfo.var_87f8c6598b0699af = var_87f8c6598b0699af;

  if(!var_87f8c6598b0699af.interact utility::ent_flag("enabled_for_totem")) {
    var_87f8c6598b0699af utility::function_7c10ea82c1e305b8("usable", "off");
  }

  if(var_87f8c6598b0699af.var_1be5586316eb3191) {
    var_1be5586316eb3191 = var_87f8c6598b0699af.var_1be5586316eb3191;
    equipinfo.var_1be5586316eb3191 = var_1be5586316eb3191;
    var_1be5586316eb3191 function_96d06a6ebdf6d263({
      #firstpickup: var_87f8c6598b0699af.var_3a45536cff3b28ac == 1
    });
    var_f4ee6227e4cd2e2f = var_87f8c6598b0699af.var_3a45536cff3b28ac >= 3 ? 2 : 1;
    level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b", var_f4ee6227e4cd2e2f);
  }

  var_5e1c75975eb34ec4 = var_87f8c6598b0699af.var_3dfb48cd2da760ed ? #"hash_30048b153d63c135" : #"hash_7355ed11646a36a1";
  level.var_790317d5e6e353b3 thread function_f03330a037a88f47(var_5e1c75975eb34ec4, 15, player, undefined, 1);
}

function private function_24800776007b2216(sparams, var_87f8c6598b0699af) {
  player = sparams.player;
  equipinfo = sparams.equipinfo;
  switchresult = sparams.switchresult;
  var_87f8c6598b0699af thread function_7f042c187671e6ab(equipinfo, 1);
}

function private function_65c67f99e310d390(sparams, var_87f8c6598b0699af) {
  player = sparams.player;
  equipinfo = sparams.equipinfo;
  switchresult = sparams.switchresult;
  equipinfo.var_536abf4c39ed58fc = function_5713d46873b29625(equipinfo.var_536abf4c39ed58fc);

  if(equipinfo.var_536abf4c39ed58fc.size > 0) {
    return;
  }

  var_87f8c6598b0699af thread function_7f042c187671e6ab(equipinfo);
}

function private function_b00975f421635a2e(sparams, var_87f8c6598b0699af) {
  player = sparams.player;
  equipinfo = sparams.equipinfo;
  Fireball = sparams.Fireball;
  stuckto = sparams.stuckto;
  var_55bc4979ee147531 = sparams.var_55bc4979ee147531;
  wait 2;
  var_87f8c6598b0699af thread function_7f042c187671e6ab(equipinfo);
}

function private function_7f042c187671e6ab(equipinfo, var_15e41ffe0e2d037 = 0, var_1fbad0c50e0f39fa = 0) {
  level endon(#"game_ended");

  if(self.var_1f10fcc8425f5d4 || self.isresetting) {
    return;
  }

  if(self.var_1be5586316eb3191 utility::ent_flag("is_torch_delivered")) {
    return;
  }

  if(!var_15e41ffe0e2d037 && utility::ent_flag("is_lit")) {
    return;
  }

  self.isresetting = 1;
  var_7a4474e071a50b0b = var_1fbad0c50e0f39fa || !self.var_3dfb48cd2da760ed && self.var_3a45536cff3b28ac >= 3;
  self.var_7a4474e071a50b0b = 1;
  self.var_1be5586316eb3191 function_96d06a6ebdf6d263({
    #var_1fbad0c50e0f39fa: var_1fbad0c50e0f39fa, #var_7a4474e071a50b0b: var_7a4474e071a50b0b, #var_87ffcf90a18b7bee: 1
  });

  if(var_7a4474e071a50b0b) {
    level waittill(#"on_round_end");
  }

  var_cb7b0720edaa11a0 = var_7a4474e071a50b0b ? 2 : 5;
  wait var_cb7b0720edaa11a0;
  var_f4ee6227e4cd2e2f = var_7a4474e071a50b0b ? 3 : 1;
  var_1be5586316eb3191 = self.var_1be5586316eb3191;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b", var_f4ee6227e4cd2e2f);
  utility::function_7c10ea82c1e305b8("usable", "usable");
  function_760e6888e3e99e1d(1);
  self.isresetting = 0;
  self.var_7a4474e071a50b0b = 0;
}

function private function_64e4a1681bedc6c6(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  var_1be5586316eb3191 = self.ref == #"hash_7f81077fb695e7e2" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;
  var_482ec38e12e036dd = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2");

  if(!var_482ec38e12e036dd || var_482ec38e12e036dd == 3) {
    var_1be5586316eb3191.var_348491563c879773 = 3;
    level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_b1efd54170d7cdb9" : #"hash_f96e5211a125fba2", 3);
  }

  var_1dcb26d0174b87c4 = self.ref == #"hash_7f81077fb695e7e2" ? #"hash_402e0d074cc6f251" : #"hash_402e0a074cc6ed38";
  var_1e7e3306a4cf4b26 = level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_1dcb26d0174b87c4);
  var_1e7e3306a4cf4b26.var_6f7921a1289e081d = 0;
  var_1e7e3306a4cf4b26.var_94c5b7d04e0c2501 = 0;

  if(level utility::flag("open_sesame")) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_6f7921a1289e081d = 1;
  }

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    return;
  } else if(var_1e7e3306a4cf4b26.b_skipped) {
    closestplayer = undefined;
    closestdistsq = undefined;
    var_c6457b9450c88863 = getplayersinradius(var_1be5586316eb3191.var_87f8c6598b0699af.origin, 1200);

    foreach(player in var_c6457b9450c88863) {
      if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
        continue;
      }

      distsq = distancesquared(var_1be5586316eb3191.var_87f8c6598b0699af.origin, player.origin);

      if(!isDefined(closestdistsq) || distsq < closestdistsq) {
        closestdistsq = distsq;
        closestplayer = player;
        break;
      }
    }

    var_1be5586316eb3191.var_87f8c6598b0699af.interact thread function_10f75cf5ef72a3fd(closestplayer);
  }

  var_fb30f3b84d922147 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", var_1be5586316eb3191 == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b");

  if(var_fb30f3b84d922147 == 2) {
    var_1be5586316eb3191.var_87f8c6598b0699af.var_3a45536cff3b28ac = 3;
    var_1be5586316eb3191.var_87f8c6598b0699af thread function_7f042c187671e6ab(undefined, 1, 1);
  } else {
    var_1be5586316eb3191 function_96d06a6ebdf6d263({
      #firstpickup: 1
    });
  }

  for(i = 0; i < level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0.size; i++) {
    var_4d376276647607c7 = level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[i];

    if(!var_4d376276647607c7.var_35e8c29dafef15e8 && !var_4d376276647607c7 utility::ent_flag("is_lit")) {
      var_4d376276647607c7 thread function_8be482bb47601f45(i);
    }
  }

  var_1be5586316eb3191 utility::ent_flag_wait("is_torch_delivered");
  var_9b3cbd7a350ebacf = self.ref == #"hash_7f81077fb695e7e2" ? #"hash_94fb431c2711f3e7" : #"hash_94fb441c2711f59a";
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_9b3cbd7a350ebacf).var_6f7921a1289e081d = 1;
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_9b3cbd7a350ebacf).var_94c5b7d04e0c2501 = 1;
}

function private function_8be482bb47601f45(var_58d40ad2448147f1) {
  level endon(#"game_ended");
  self.var_35e8c29dafef15e8 = 1;
  utility::function_7c10ea82c1e305b8("health", "damage_detect");
  Fireball = undefined;
  eattacker = undefined;

  do {
    self waittill(#"damage", einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, spartname);

    if(isPlayer(eattacker) && einflictor.weapon_name == "t10_inc_fire_zm_scarab_torch" && einflictor.equipinfo) {
      Fireball = einflictor;
      break;
    }
  }
  while(true);

  if(isPlayer(eattacker)) {
    eattacker thread damagefeedback::updatehitmarker("standard", undefined, undefined, 0, undefined);
  }

  function_760e6888e3e99e1d(1);
  Fireball.equipinfo.var_8734182cd0379cd7 = 1;
  Fireball.equipinfo.var_5990ce3727e634d1 = self;
  Fireball.equipinfo.var_1be5586316eb3191 utility::ent_flag_set("is_torch_delivered");
  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_43da8c2d828a79d3", self.var_f0b5da46a7827255.script_noteworthy), 1);

  if(Fireball.equipinfo.var_87f8c6598b0699af && Fireball.equipinfo.var_87f8c6598b0699af utility::ent_flag("is_lit")) {
    Fireball.equipinfo.var_87f8c6598b0699af utility::function_7c10ea82c1e305b8("usable", "off");
    Fireball.equipinfo.var_87f8c6598b0699af function_760e6888e3e99e1d(0);
  }

  if(!isDefined(level.var_790317d5e6e353b3.var_4223862ee4b6fa8b)) {
    level.var_790317d5e6e353b3.var_4223862ee4b6fa8b = 0;
  }

  level.var_790317d5e6e353b3.var_4223862ee4b6fa8b++;

  if(level.var_790317d5e6e353b3.var_4223862ee4b6fa8b < 2) {
    level.var_790317d5e6e353b3 thread function_42cdb7bef87fe61(#"hash_1f04fdccd00bc01c");
    musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_598fa2c4e968bb5");
  } else {
    level.var_790317d5e6e353b3 thread function_f03330a037a88f47(#"hash_452b8909c2523f20", 10, eattacker);
    musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_f54c2fa5ac3b3c63");
    level utility::delaythread(120, &musicbank_utility::function_4f253fd35ec68cbc, level.players, #"hash_f54c2fa5ac3b3c63");
  }

  level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_402e0d074cc6f251" : #"hash_402e0a074cc6ed38"]);
  level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_7f81077fb695e7e2" : #"hash_7f81067fb695e62f"]);
  var_b457abaa9dbbda0c = level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? level.var_790317d5e6e353b3.var_e3a9ab40e859328 : level.var_790317d5e6e353b3.var_e3a9db40e8599c1;
  var_10b2fdfd65ac0f70 = var_b457abaa9dbbda0c.var_87f8c6598b0699af.var_7a4474e071a50b0b;
  var_b457abaa9dbbda0c function_96d06a6ebdf6d263({
    #var_7a4474e071a50b0b: var_10b2fdfd65ac0f70, #var_87ffcf90a18b7bee: var_10b2fdfd65ac0f70, #var_ce32f3d53521f58c: 1
  });
}

function function_760e6888e3e99e1d(var_af902c28e1657ddf) {
  if(var_af902c28e1657ddf) {
    if(utility::ent_flag("is_lit")) {
      return;
    }

    if(utility::ent_flag("has_cosmic_power")) {
      self setscriptablepartstate("fx", "cosmic_fire");
    } else {
      utility::function_7c10ea82c1e305b8("fx", "on");
    }

    utility::ent_flag_set("is_lit");
    return;
  }

  utility::function_7c10ea82c1e305b8("fx", "off");
  self.var_3dfb48cd2da760ed = 0;
  utility::ent_flag_clear("is_lit");
  utility::ent_flag_clear("has_cosmic_power");
  self notify(#"hash_3380cc3d7b4fadec");
}

function private function_5313a9f4256e61e4(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");

  if(level utility::flag("open_sesame")) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_6f7921a1289e081d = 1;
  }

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    return;
  }

  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  level thread function_51f12524c830dd09();

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    if(var_2e2441e747b19673 utility::ent_flag("is_finish_rotated")) {
      continue;
    }

    var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "usable");
  }

  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_cf9cadfb84da7b1").var_94c5b7d04e0c2501 = 1;
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"hash_cf9c7dfb84da298").var_94c5b7d04e0c2501 = 1;
}

function private function_a931d5e7295444c1(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level endon(#"open_sesame");
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");

  if(level utility::flag("open_sesame")) {
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_6f7921a1289e081d = 1;
  }

  var_2e2441e747b19673 = self.ref == #"hash_cf9cadfb84da7b1" ? level.var_790317d5e6e353b3.var_869784d65d81d184[0] : level.var_790317d5e6e353b3.var_869784d65d81d184[1];

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame") || var_2e2441e747b19673 utility::ent_flag("is_first_rotated")) {
    if(!var_97787b06ac7d7c0f) {
      var_2e2441e747b19673 utility::ent_flag_set("is_first_rotated");
      var_2e2441e747b19673 utility::ent_flag_set("is_finish_rotated");
      var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "off");

      if(!var_2e2441e747b19673 utility::ent_flag("is_first_rotated")) {
        level.var_790317d5e6e353b3.var_c6070e16c81619f1++;
      }
    }

    return;
  }

  var_2e2441e747b19673 utility::ent_flag_wait("is_finish_rotated");
}

function private function_f4c63e969c1c8aab(player) {
  level endon(#"game_ended");

  if(level utility::flag("disallow_power_surge")) {
    return;
  }

  var_2e2441e747b19673 = self.var_2e2441e747b19673;

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(player.var_58be13e689a8f0bf || var_2e2441e747b19673.var_58be13e689a8f0bf || player.var_565c66c298fdbf99) {
    return;
  }

  if(var_2e2441e747b19673.trigger && !ispointinvolume(player.origin, var_2e2441e747b19673.trigger, 1)) {
    return;
  }

  var_8984ae1d02cf303b = level.var_790317d5e6e353b3.completed;
  var_9747a7468c84a18b = var_8984ae1d02cf303b ? "usable_surge" : "usable";
  var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "off");
  var_2e2441e747b19673 utility::ent_flag_clear("is_finish_rotated");
  var_2e2441e747b19673.var_234e290c63d5d935 = 0;

  if(!var_8984ae1d02cf303b) {
    var_747a8ec67dda34ae = level.var_790317d5e6e353b3.var_61396eee26689ea1 == var_2e2441e747b19673;

    if(!isDefined(level.var_790317d5e6e353b3.var_61396eee26689ea1)) {
      level.var_790317d5e6e353b3.var_61396eee26689ea1 = var_2e2441e747b19673;
    }

    var_f06c2039e9b0dee1 = level.var_790317d5e6e353b3.steps[level.var_790317d5e6e353b3.var_7be076c9078045aa].ref == #"hash_cfa08dfb84e110b";

    if(var_f06c2039e9b0dee1 && level.var_790317d5e6e353b3.var_61396eee26689ea1 == var_2e2441e747b19673 && !var_747a8ec67dda34ae) {
      self.var_94c5b7d04e0c2501 = 0;
      level thread function_51f12524c830dd09();
    }
  }

  if(!var_8984ae1d02cf303b) {
    level.var_790317d5e6e353b3 thread function_42cdb7bef87fe61(#"hash_17d7b851834cc56e");
  }

  thread function_e0aaddd95137dcb8(player);
  self notify(#"hash_8680d9e90ced5412");
  var_4d47c773ffd373fe = 0.8;
  var_420dc839b081741b = var_4d47c773ffd373fe / 0.1;

  for(i = 0; i < var_420dc839b081741b; i++) {
    if(player useButtonPressed() && player::isreallyalive(player) && !player::isinlaststand(player)) {
      var_2e2441e747b19673.var_256f95131b1f73d0 = 1;
      wait 0.1;
      continue;
    }

    var_2e2441e747b19673.var_256f95131b1f73d0 = 0;
    player.var_58be13e689a8f0bf = 0;
    var_2e2441e747b19673.var_58be13e689a8f0bf = 0;
    self notify(#"rotation released");
    break;
  }

  var_d7033314d209c83c = gettime();
  result = 0;

  if(var_2e2441e747b19673.var_256f95131b1f73d0) {
    var_b1ce3be36c1c144c = var_8984ae1d02cf303b ? &"ZM_SAT_SCARAB/ROTATING_CRANK_POWER_SURGE" : &"ZM_SAT_SCARAB/ROTATING_CRANK";
    result = var_2e2441e747b19673 function_52e6cfe50e6862cd(var_b1ce3be36c1c144c, undefined, player, var_8984ae1d02cf303b);
    time_elapsed = gettime() - var_d7033314d209c83c;
    var_df7ad6e3495b329a = time_elapsed / 1000;
    var_b657aa64eb3488a2 = var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa;
    var_69ec1b782aba5083 = mod(var_b657aa64eb3488a2 + 1 * var_df7ad6e3495b329a * var_2e2441e747b19673.base.mdl.anim_rate, var_2e2441e747b19673.base.mdl.anim_length);

    if(var_69ec1b782aba5083 < 0) {
      var_69ec1b782aba5083 = var_2e2441e747b19673.base.mdl.anim_length + var_69ec1b782aba5083;
    }

    var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa = var_69ec1b782aba5083;
  }

  var_2e2441e747b19673.mdl setscriptablepartstate("body", "static");
  var_2e2441e747b19673.var_256f95131b1f73d0 = 0;

  if(!function_3344b28acfb69e9c()) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f utility::ent_flag_clear("is_rotating_crank_event");
  }

  if(result) {
    self notify(#"rotation complete");
    var_2e2441e747b19673.base.mdl scriptmodelplayanim(var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "sat_fxanim_zm_cannon_switch_forward" : "sat_fxanim_zm_cannon_switch_forward_left", undefined, var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa, 0.001);
    level.var_790317d5e6e353b3.var_61396eee26689ea1 = undefined;
    level.var_790317d5e6e353b3.var_c6070e16c81619f1++;
    var_2e2441e747b19673 utility::ent_flag_set("is_first_rotated");
    var_2e2441e747b19673 utility::ent_flag_set("is_finish_rotated");

    if(!var_8984ae1d02cf303b) {
      level utility::play_sound_in_space_with_angles("evt_forge_gear_interval_end", level.var_790317d5e6e353b3.var_c4ad3a2712e761d6.origin, level.var_790317d5e6e353b3.var_c4ad3a2712e761d6.angles, level.var_790317d5e6e353b3.var_c4ad3a2712e761d6);
      level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_79e1a644b523b61b", var_2e2441e747b19673.script_noteworthy), 1);
    }

    level.var_790317d5e6e353b3.var_f617745c014e4efd = player;

    if(player && var_8984ae1d02cf303b) {
      player thread function_321b410897bb432d();
    }

    return;
  }

  self notify(#"rotation released");
  thread function_6df3c47f6abb81be(var_8984ae1d02cf303b);
  wait 1.5;
  var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", var_9747a7468c84a18b);
}

function private function_6df3c47f6abb81be(var_8984ae1d02cf303b) {
  level endon(#"game_ended");
  self endon(#"hash_8680d9e90ced5412", #"rotation complete");
  var_2e2441e747b19673 = self.var_2e2441e747b19673;
  var_2e2441e747b19673.base.mdl scriptmodelplayanim(var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "sat_fxanim_zm_cannon_switch_forward" : "sat_fxanim_zm_cannon_switch_forward_left", undefined, var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa, 0.001);
  wait 4;
  thread function_2a5442b9e089d045(undefined, var_2e2441e747b19673.base.mdl, var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "sat_fxanim_zm_cannon_switch_backward" : "sat_fxanim_zm_cannon_switch_backward_left", -1);
  var_d7033314d209c83c = gettime();
  var_9a27ef35fa3f22ad = utility::function_6f5d2e1f1ff70482(var_2e2441e747b19673.var_83cebc8cbb76e120 ?? 0);
  var_9eae75512754340c = var_9a27ef35fa3f22ad / 0.3;

  if(var_9eae75512754340c > 0) {
    var_2e2441e747b19673.var_234e290c63d5d935 = 1;
    var_2e2441e747b19673.mdl function_9d07f59a7bb06e84(var_8984ae1d02cf303b, var_9eae75512754340c, -1, 0.3);
    var_2e2441e747b19673.var_234e290c63d5d935 = 0;
  }

  self notify(#"hash_7bbea7c377e6a7d8");
  var_df7ad6e3495b329a = (gettime() - var_d7033314d209c83c) / 1000;
  var_b657aa64eb3488a2 = var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa;
  var_69ec1b782aba5083 = var_b657aa64eb3488a2 - var_df7ad6e3495b329a * 0.08;
  var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa = min(var_2e2441e747b19673.base.mdl.anim_length, max(0, var_69ec1b782aba5083));
  var_9a4d224771bde88e = var_2e2441e747b19673.base.mdl.anim_length - var_2e2441e747b19673.base.mdl.var_a003cd5773f462aa;

  if(var_9a4d224771bde88e >= var_2e2441e747b19673.base.mdl.anim_length) {
    var_9a4d224771bde88e = var_2e2441e747b19673.base.mdl.anim_length - 0.001;
  }

  var_2e2441e747b19673.base.mdl scriptmodelplayanim(var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "sat_fxanim_zm_cannon_switch_backward" : "sat_fxanim_zm_cannon_switch_backward_left", undefined, var_9a4d224771bde88e, 0.001);
}

function private function_e0aaddd95137dcb8(player) {
  player endon(#"death_or_disconnect", #"last_stand_enter", #"enter_live_ragdoll");
  player.var_565c66c298fdbf99 = 1;
  thread watchplayerdeathordisconnect(player);
  thread function_ce98cd34c0ed4269(player);
  function_835cff85a12c9294(player);
  function_58d5b512c62f6d38(player);
  player notify(#"interact_finished");
  player val::group_reset("cranking");
  player.var_565c66c298fdbf99 = 0;
}

function private function_77ef56bb1480f769(player) {
  player setplayerangles(player.var_ba7dff4ba7e77132);
  player.var_6c6313fb25dcbede moveTo(player.var_93ec5c7b3db61018, 0.5, 0.15, 0.15);
  player.var_6c6313fb25dcbede rotateTo(player.var_ba7dff4ba7e77132, 0.5, 0.15, 0.15);
  wait 0.5;

  if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1) && isDefined(player.var_6c6313fb25dcbede)) {
    player startcameratween(0.5, 0);
    player cameraunlink();
    player.var_6c6313fb25dcbede delete();
  }
}

function private function_835cff85a12c9294(player) {
  player endon(#"death_or_disconnect", #"last_stand_enter", #"enter_live_ragdoll");
  player val::group_set("cranking", 0);
  anglesrotated = self.original_angles + (0, 90, 0);
  forward = (0, 0, 0) - anglesToForward(anglesrotated);
  up = (0, 0, 1);
  var_727a3efac8519ddb = (0, 0, -37.25) + forward * -15;
  goalpos = self.origin + var_727a3efac8519ddb;
  right = vectorcross(forward, up);
  goalangles = axistoangles(forward, right, up);
  movetotime = 0.3;
  player.linktoent = player utility::spawn_tag_origin(goalpos, goalangles);
  player playerlinktoblend(player.linktoent, "tag_origin", 0.25);
  wait movetotime;
  player unlink();
  player.linktoent delete();
  player.linktoent = undefined;
  player setOrigin(goalpos);
  player setplayerangles(goalangles);

  if(player getcamerathirdperson()) {
    player.var_93ec5c7b3db61018 = player getcamerathirdpersonorigin();
    player.var_ba7dff4ba7e77132 = player getplayerangles();
    var_55d2b327417bc911 = self.var_2e2441e747b19673.mdl.origin + (0, 0, 64) + anglestoleft(self.var_2e2441e747b19673.mdl.angles) * 48;
    var_ba474bc1a76e1caa = vectortoangles(vectorNormalize(self.var_2e2441e747b19673.mdl.origin - var_55d2b327417bc911));
    var_55d2b327417bc911 += anglestoright(var_ba474bc1a76e1caa) * 24;
    var_ba474bc1a76e1caa = vectortoangles(vectorNormalize(self.var_2e2441e747b19673.mdl.origin - var_55d2b327417bc911));
    player.var_6c6313fb25dcbede = utility::spawn_model("tag_origin", var_55d2b327417bc911, var_ba474bc1a76e1caa);

    player.var_6c6313fb25dcbede thread utility::draw_angles(var_ba474bc1a76e1caa, var_55d2b327417bc911, (1, 0, 0), 1000, 3);

    player startcameratween(0.5, 0);
    player cameralinkTo(player.var_6c6313fb25dcbede, "tag_origin", 1, 1);
  } else {
    player.var_93ec5c7b3db61018 = player getorigin();
    player.var_ba7dff4ba7e77132 = player getplayerangles();
    player.var_6c6313fb25dcbede = undefined;
  }

  player callback::remove(#"player_laststand", &function_c45defd64abf5652);
  player callback::add(#"player_laststand", &function_c45defd64abf5652, self);
  scene::add_scene_func("zm_sat_scarab_crank_switch_scene", &function_84a798b6b2458582, "callback_play");
  scene::add_scene_func("zm_sat_scarab_crank_switch_scene", &function_84a798b6b2458582, "callback_stop");
  self.animstruct scene::play(player, [self.var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "forward_in" : "forward_in_left"], "zm_sat_scarab_crank_switch_scene");
  self.animstruct thread scene::play(player, [self.var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "forward_loop" : "forward_loop_left"], "zm_sat_scarab_crank_switch_scene");

  if(self.var_2e2441e747b19673.var_256f95131b1f73d0) {
    utility::waittill_any("rotation released", "rotation complete");
  }
}

function private function_84a798b6b2458582() {
  var_79a1b4c592a0d24d = scene::function_5fe163f439457bd0();

  foreach(player in var_79a1b4c592a0d24d) {
    if(isPlayer(player)) {
      player thread function_847016a69f0fe2fd();
    }
  }
}

function private function_847016a69f0fe2fd() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();

  if(level utility::flag("its_raining")) {
    if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
      utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
    }
  }
}

function private function_c45defd64abf5652(sparams, var_82e46185007c65ea) {
  var_82e46185007c65ea.animstruct scene::stop();
  thread function_847016a69f0fe2fd();
  callback::remove(#"player_laststand", &function_c45defd64abf5652);

  if(isDefined(self.var_6c6313fb25dcbede)) {
    function_77ef56bb1480f769(self);
  }
}

function private function_ce98cd34c0ed4269(player) {
  player endon(#"death_or_disconnect", #"interact_interrupt");
  waitframe();

  if(!isbot(player)) {
    player notifyonplayercommand("interact_cancelled", "+weapnext");
  }

  timeout = 15;
  msg = utility::waittill_any_timeout(timeout, "rotation complete", "rotation released", "interact_cancelled");

  if(!isbot(player)) {
    player notifyonplayercommandremove("interact_cancelled", "+weapnext");
  }
}

function private watchplayerdeathordisconnect(player) {
  player endon(#"interact_cancelled", #"interact_finished");
  player utility::waittill_any("death_or_disconnect", "enter_live_ragdoll", "last_stand_enter", "player_downed");
  self.animstruct scene::stop();

  if(!isDefined(player)) {
    return;
  }

  player thread function_847016a69f0fe2fd();
  player notify(#"interact_interrupt");
  player stopanimscriptsceneevent();
  player stopviewmodelanim();

  if(isDefined(player.linktoent)) {
    player unlink();
    player.linktoent delete();
    player.linktoent = undefined;
  }

  if(isDefined(player.var_6c6313fb25dcbede)) {
    function_77ef56bb1480f769(player);
  }

  player val::group_reset("cranking");
  player.var_565c66c298fdbf99 = 0;
}

function private function_58d5b512c62f6d38(player) {
  player endon(#"death_or_disconnect", #"last_stand_enter", #"enter_live_ragdoll", #"interact_interrupt");

  if(isalive(player) && !player::isinlaststand(player)) {
    player val::set("crank_detach", "damage", 0);
    self.animstruct scene::play(player, [self.var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "forward_out" : "forward_out_left"], "zm_sat_scarab_crank_switch_scene");
    player thread function_847016a69f0fe2fd();
    player callback::remove(#"player_laststand", &function_c45defd64abf5652);

    if(player isviewmodelanimplaying()) {
      player stopanimscriptsceneevent();
      player stopviewmodelanim();
    }

    if(isDefined(player.var_6c6313fb25dcbede)) {
      wait 0.5;
      function_77ef56bb1480f769(player);
    } else if(player.var_93ec5c7b3db61018 && player.var_ba7dff4ba7e77132) {
      player setOrigin(player.var_93ec5c7b3db61018);
      player setplayerangles(player.var_ba7dff4ba7e77132);
    }

    player utility::delaythread(1, &val::reset, "crank_detach", "damage");
    player setstance("stand");
  }
}

function private function_2a5442b9e089d045(player, model, animation, direction = 1) {
  if(isDefined(player)) {
    player endon(#"death_or_disconnect", #"last_stand_enter", #"enter_live_ragdoll", #"interact_cancelled");
  }

  self endon(#"hash_7bbea7c377e6a7d8", #"hash_8680d9e90ced5412", #"rotation released", #"rotation complete");

  if(direction == 1) {
    var_b73eb2fbd0967c54 = min(model.anim_length, max(0, model.var_a003cd5773f462aa));
    anim_rate = model.anim_rate;
    var_ee795077e5dab0f0 = model.var_ee795077e5dab0f0;
  } else {
    var_b73eb2fbd0967c54 = min(model.anim_length, max(0, model.anim_length - model.var_a003cd5773f462aa));
    anim_rate = 0.08;
    var_ee795077e5dab0f0 = model.anim_length / 0.08;
  }

  while(true) {
    model scriptmodelplayanim(animation, undefined, var_b73eb2fbd0967c54, anim_rate);
    time_remaining = max(0, var_ee795077e5dab0f0 - var_b73eb2fbd0967c54 / anim_rate);
    wait time_remaining;
    var_b73eb2fbd0967c54 = 0;
  }
}

function private function_4131a58843d26a9b(interact, player) {
  if(level utility::flag("disallow_power_surge") || player utility::ent_flag("is_usurped_power_grabbed") || interact.var_2e2441e747b19673.trigger && !ispointinvolume(player.origin, interact.var_2e2441e747b19673.trigger, 1)) {
    return {
      #interactable: 0, #string: &"", #type: "HINT_NOBUTTON"};
  } else if(interact utility::function_9f2c41c1dcc8c94("usable", "cooldown")) {
    return {
      #params: [interact.cooldowntime], #interactable: 0, #string: &"ZM_SAT_SCARAB/ROTATE_CRANK_COOLDOWN", #type: "HINT_NOBUTTON"};
  } else if(interact utility::function_9f2c41c1dcc8c94("usable", "usable_surge")) {
    return {
      #string: &"ZM_SAT_SCARAB/ROTATING_CRANK_POWER_SURGE", #type: "HINT_NOICON"};
  } else if(interact utility::function_9f2c41c1dcc8c94("usable", "usable")) {
    return {
      #string: &"ZM_SAT_SCARAB/ROTATE_CRANK", #type: "HINT_NOICON"};
  }

  return {
    #interactable: 0, #string: &"", #type: "HINT_NOBUTTON"};
}

function function_3344b28acfb69e9c() {
  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    if(var_2e2441e747b19673.var_58be13e689a8f0bf) {
      return true;
    }
  }

  return false;
}

function private function_52e6cfe50e6862cd(var_3f77d5fa92c1edbb, var_cd4667836c1fcc24, player, var_8984ae1d02cf303b) {
  var_2e2441e747b19673 = self;
  player.var_58be13e689a8f0bf = 1;
  var_7baf17561b0934fe = var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b : level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e;
  var_7baf17561b0934fe.var_2e2441e747b19673 = var_2e2441e747b19673;
  var_2e2441e747b19673.var_58be13e689a8f0bf = 1;
  waitframe();

  if(!var_8984ae1d02cf303b) {
    if(var_7baf17561b0934fe utility::ent_flag("is_ring_rotating")) {
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = undefined;
      var_7baf17561b0934fe notify(#"hash_4988b7bc41d672ad");
      var_7baf17561b0934fe rotatevelocity((0, 0, 0), 0.05, 0, 0);
      wait 0.05;
      var_7baf17561b0934fe utility::ent_flag_clear("is_ring_rotating");
      var_7baf17561b0934fe utility::ent_flag_clear("stop_rotating_ring_natural");
      nearby_players = getplayersinradius(self.origin, 600);

      foreach(nearby_player in nearby_players) {
        if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(nearby_player)) {
          continue;
        }

        nearby_player playRumbleOnEntity("low_highfreq");
      }

      var_7baf17561b0934fe.var_5b09b54c5605be78 = undefined;
      waitframe();
    }

    hold_time = 5;
    var_1be25189848d8567 = var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? 180 : -180;
    var_7baf17561b0934fe.var_1488d5b0b0d8e0ea = 0.18;
    var_7baf17561b0934fe.var_729454fe9e5036be = 1200;
    var_7baf17561b0934fe.var_42f4561b3067cd42 = "zm_scarab_forge_heavy";
    var_7baf17561b0934fe thread function_33cf59821e8c556c((0, var_1be25189848d8567, 0), 5, 0, undefined, undefined, 1);
  } else {
    hold_time = 3;
  }

  self.interact thread function_2a5442b9e089d045(player, var_2e2441e747b19673.base.mdl, var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? "sat_fxanim_zm_cannon_switch_forward" : "sat_fxanim_zm_cannon_switch_forward_left");
  var_2e2441e747b19673.var_63ba224512e6948f = hold_time;
  var_2e2441e747b19673.var_234e290c63d5d935 = 1;
  var_2e2441e747b19673.mdl thread function_9d07f59a7bb06e84(var_8984ae1d02cf303b, hold_time);

  if(player) {
    result = player function_4b07233a4390fbe4(hold_time, var_2e2441e747b19673);
  }

  if(var_8984ae1d02cf303b && player) {
    if(player weapons::function_67041fa03f87323c("power_surge")) {
      player weapons::removeextramovespeed("power_surge");
    }

    if(player common::function_8ff835bf23198a0("power_surge")) {
      player common::function_d85a92c557ea5a52("power_surge");
    }

    player weapons::updatemovespeedscale();
  }

  if(player) {
    player.var_58be13e689a8f0bf = 0;
  }

  var_2e2441e747b19673.var_58be13e689a8f0bf = 0;
  var_2e2441e747b19673.var_234e290c63d5d935 = 0;
  var_7baf17561b0934fe.var_2e2441e747b19673 = undefined;
  return result;
}

function function_4b07233a4390fbe4(hold_time, var_2e2441e747b19673) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect", #"last_stand_enter", #"hash_38101be0adc9a0bf", #"blackhole_teleporting");

  if(self.inlaststand) {
    return;
  }

  var_a3c70e58097d3ffb = 0;
  start_time = gettime();
  result = 0;
  waitframe();

  if(!isDefined(var_2e2441e747b19673.var_83cebc8cbb76e120)) {
    var_2e2441e747b19673.var_83cebc8cbb76e120 = 0;
  }

  var_e77a198cfc7d5451 = var_2e2441e747b19673.var_83cebc8cbb76e120;

  iprintlnbold("<dev string:x24>" + utility::function_6f5d2e1f1ff70482(var_2e2441e747b19673.var_83cebc8cbb76e120));

  while(true) {
    time_elapsed = gettime() - start_time;
    var_2e2441e747b19673.var_83cebc8cbb76e120 = var_e77a198cfc7d5451 + time_elapsed;

    if(!self useButtonPressed() || distance2d(self.origin, var_2e2441e747b19673.origin) > 128) {
      return 0;
    }

    var_a3c70e58097d3ffb = utility::function_6f5d2e1f1ff70482(time_elapsed + var_e77a198cfc7d5451) / hold_time;

    if(var_a3c70e58097d3ffb > 1) {
      return 1;
    }

    waitframe();
  }

  return result;
}

function private function_5f7accfcf7404be(var_2e2441e747b19673) {
  return utility::function_6f5d2e1f1ff70482(var_2e2441e747b19673.var_83cebc8cbb76e120 ?? 0) / var_2e2441e747b19673.var_63ba224512e6948f;
}

function function_9d07f59a7bb06e84(var_8984ae1d02cf303b, total_time, direction = 1, slowdown = 1) {
  var_9a27ef35fa3f22ad = utility::function_6f5d2e1f1ff70482(self.var_2e2441e747b19673.var_83cebc8cbb76e120 ?? 0);
  var_62a44dd66a6ff3ff = self.var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b : level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e;
  level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 unlink();
  level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 linkTo(var_62a44dd66a6ff3ff);

  if(direction == -1) {
    var_d49865256502c0c9 = var_9a27ef35fa3f22ad / total_time * 0.1;

    if(!var_8984ae1d02cf303b) {
      var_4d78bd182bd59abe = function_5f7accfcf7404be(self.var_2e2441e747b19673);
      var_9b16f0a825269a4d = (self.var_2e2441e747b19673.var_1a9307fb8f52601b == 1 ? -180 : 180) * var_4d78bd182bd59abe;
      var_62a44dd66a6ff3ff thread function_33cf59821e8c556c((0, var_9b16f0a825269a4d, 0), total_time, 0, 0, 0, 1);
    }
  }

  self.var_2e2441e747b19673.mdl utility::function_32b24db3127bff40("body", "turning");
  starttime = gettime();

  if(!var_8984ae1d02cf303b) {
    thread function_c4ebc69796fbf643();
  }

  while(!utility::time_has_passed(starttime, total_time)) {
    if(var_8984ae1d02cf303b) {
      if(!self.var_2e2441e747b19673.var_234e290c63d5d935) {
        iprintlnbold("<dev string:x3c>");

        break;
      }
    } else if(!var_62a44dd66a6ff3ff utility::ent_flag("is_ring_rotating")) {
      iprintlnbold("<dev string:x75>");

      break;
    }

    angle_step = 1440 / total_time / 0.1 * slowdown;
    var_ca932a5269e3563 = slowdown == 1 ? -1 : direction * -1;
    self rotateby((var_ca932a5269e3563 * angle_step, 0, 0), 0.1);
    var_9a27ef35fa3f22ad = utility::function_6f5d2e1f1ff70482(self.var_2e2441e747b19673.var_83cebc8cbb76e120 ?? 0);

    if(direction == -1) {
      var_7f18302397fa6d96 = max(0, var_9a27ef35fa3f22ad - var_d49865256502c0c9);
      self.var_2e2441e747b19673.var_83cebc8cbb76e120 = utility::function_4b74c15943231980(var_7f18302397fa6d96);
    }

    var_f06c2039e9b0dee1 = level.var_790317d5e6e353b3.steps[level.var_790317d5e6e353b3.var_7be076c9078045aa].ref == #"hash_cfa08dfb84e110b" && level.var_790317d5e6e353b3.var_61396eee26689ea1 == self.var_2e2441e747b19673;

    if(var_f06c2039e9b0dee1 && self.var_2e2441e747b19673.var_63ba224512e6948f) {
      var_c6d68ade6259ef97 = self.var_2e2441e747b19673 == level.var_790317d5e6e353b3.var_869784d65d81d184[0] ? #"hash_cf9cadfb84da7b1" : #"hash_cf9c7dfb84da298";
      progress = min(100, function_5f7accfcf7404be(self.var_2e2441e747b19673) * 100);

      if(progress >= 0 && self.var_2e2441e747b19673 utility::ent_flag("guidance_active")) {
        level thread zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_fbb52a4fe83b2f5c", var_c6d68ade6259ef97);
      }
    }

    wait 0.1;
  }

  self.var_2e2441e747b19673.mdl utility::function_32b24db3127bff40("body", "static");
  self notify(#"hash_65d378ab57a6c2df");
}

function private function_c4ebc69796fbf643() {
  self endon(#"hash_65d378ab57a6c2df");
  self.var_2e2441e747b19673.interact endon(#"hash_8680d9e90ced5412", #"rotation complete");
  level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 utility::ent_flag_clear("is_crank_start_sound_played");

  while(true) {
    var_9e76f46f7540b82b = min(100, function_5f7accfcf7404be(self.var_2e2441e747b19673) * 100);
    var_9e76f46f7540b82b = int(var_9e76f46f7540b82b);
    var_ea869665e46948fd = level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 utility::ent_flag("is_crank_start_sound_played");

    if(!var_ea869665e46948fd) {
      iprintlnbold("<dev string:xaf>" + var_9e76f46f7540b82b);

      if(var_9e76f46f7540b82b < 1) {
        level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 utility::ent_flag_set("is_crank_start_sound_played");
        level thread utility::play_sound_in_space_with_angles("evt_forge_gear_interval_start", level.var_790317d5e6e353b3.var_c4ad3a2712e761d6.origin, level.var_790317d5e6e353b3.var_c4ad3a2712e761d6.angles, level.var_790317d5e6e353b3.var_c4ad3a2712e761d6);
        level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 utility::delaythread(0.75, &utility::ent_flag_clear, "is_crank_start_sound_played");
      } else if(var_9e76f46f7540b82b % 20 == 0) {
        level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 utility::ent_flag_set("is_crank_start_sound_played");
        level thread utility::play_sound_in_space_with_angles("evt_forge_gear_interval", level.var_790317d5e6e353b3.var_c4ad3a2712e761d6.origin, level.var_790317d5e6e353b3.var_c4ad3a2712e761d6.angles, level.var_790317d5e6e353b3.var_c4ad3a2712e761d6);
        level.var_790317d5e6e353b3.var_c4ad3a2712e761d6 utility::delaythread(0.12, &utility::ent_flag_clear, "is_crank_start_sound_played");
      }
    }

    wait 0.05;
  }
}

function private function_ae4797aa4b15f5b8(b_skipped, var_97787b06ac7d7c0f) {
  var_2e2441e747b19673 = self.ref == #"hash_cf9cadfb84da7b1" ? level.var_790317d5e6e353b3.var_869784d65d81d184[0] : level.var_790317d5e6e353b3.var_869784d65d81d184[1];

  if(b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame")) {
    if(!var_97787b06ac7d7c0f && !var_2e2441e747b19673 utility::ent_flag("is_first_rotated")) {
      level.var_790317d5e6e353b3.var_c6070e16c81619f1++;
      var_2e2441e747b19673 utility::delaythread(0.1, &utility::ent_flag_set, "is_first_rotated");
    }
  }

  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", hashcat(#"hash_79e1a644b523b61b", var_2e2441e747b19673.script_noteworthy), 1);
  level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [self.ref]);
  level thread function_51f12524c830dd09();
}

function private function_ecb043d3a7a40b55(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  is_skipped = b_skipped || var_97787b06ac7d7c0f || level utility::flag("open_sesame");

  if(is_skipped) {
    level utility::array_ent_flag_wait(level.var_790317d5e6e353b3.var_869784d65d81d184, "is_first_rotated");
    level zm_round_spawning::function_b1aacaee86092345(1, "scarab_pap_quest_complete");
    level thread function_92c8f38b26454764(1);
  } else {
    level zm_round_spawning::function_b1aacaee86092345(1, "scarab_pap_quest_complete");
    level thread function_92c8f38b26454764();
  }

  level.var_c57f2e874f4ba092 setscriptablepartstate("drone_audio", "on");

  foreach(var_7baf17561b0934fe in [level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b, level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e]) {
    var_7baf17561b0934fe.var_655d9f2b1e97f0a8 = -289;
    var_1be25189848d8567 = int(var_7baf17561b0934fe.script_noteworthy) == 1 ? 60 : -60;
    var_7baf17561b0934fe thread function_33cf59821e8c556c((0, var_1be25189848d8567, 0), 0.1, 0, 0, 0, 1);
    wait 0.1;
  }

  if(!isDefined(level.var_790317d5e6e353b3.var_f617745c014e4efd)) {
    level.var_790317d5e6e353b3.var_f617745c014e4efd = level.players[0];
  }

  level function_45b00b1b3a595819();

  if(level.var_790317d5e6e353b3.var_4879f13476e06b5a) {
    level.var_790317d5e6e353b3.var_4879f13476e06b5a delete();
  }

  level.var_790317d5e6e353b3.var_36689e18b47d20cd.origin += (0, 0, 275);

  if(level.var_790317d5e6e353b3.var_36689e18b47d20cd.var_9922b410586809d5) {
    destroynavobstacle(level.var_790317d5e6e353b3.var_36689e18b47d20cd.var_9922b410586809d5);
  }

  level.var_790317d5e6e353b3.var_36689e18b47d20cd.var_9922b410586809d5 = createnavbadplacebyent(level.var_790317d5e6e353b3.var_36689e18b47d20cd);

  foreach(var_1c998cfdc83d8cfd in level.var_790317d5e6e353b3.var_f94fc2341de8afbe) {
    function_30dc1efdafe7681e(var_1c998cfdc83d8cfd, 1);
  }

  foreach(var_8a74101fb8506d87 in level.var_790317d5e6e353b3.var_809f73b42a6602e0) {
    destroynavlink(var_8a74101fb8506d87);
  }

  foreach(var_cee8788f6ff31df4 in [#"hash_cfa08dfb84e110b", #"hash_cf9cadfb84da7b1", #"hash_cf9c7dfb84da298"]) {
    level utility::delaythread(2.5, &zm_quest::function_fb3af5600f6a9441, 0, 1, #"hash_fbb52a4fe83b2f5c", var_cee8788f6ff31df4);
    level utility::delaythread(2.5, &zm_quest::function_fba942a1cfd85f5d, 0, 1, #"hash_fbb52a4fe83b2f5c", var_cee8788f6ff31df4);
  }

  var_7fe2b7b59f1603f5 = [level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent, level.var_790317d5e6e353b3.var_9d15330b141fe52f.clip, level.var_790317d5e6e353b3.var_405ba86a0a3065d9.clip, level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b, level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e, level.var_790317d5e6e353b3.var_bc83b6a5157bf046, level.var_790317d5e6e353b3.var_adf372aea1405d38, level.var_790317d5e6e353b3.var_387620b5f8c8e07];

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    var_7fe2b7b59f1603f5[var_7fe2b7b59f1603f5.size] = var_2e2441e747b19673.mdl;
    var_7fe2b7b59f1603f5[var_7fe2b7b59f1603f5.size] = var_2e2441e747b19673.base.mdl;
  }

  foreach(var_4d376276647607c7 in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
    var_4d376276647607c7.e_mover = utility::spawn_model("tag_origin", var_4d376276647607c7.origin, var_4d376276647607c7.angles);
    var_4d376276647607c7.e_mover.var_655d9f2b1e97f0a8 = -127;
    var_4d376276647607c7 utility::scriptable_setparententity(var_4d376276647607c7.e_mover);
    var_7fe2b7b59f1603f5[var_7fe2b7b59f1603f5.size] = var_4d376276647607c7.e_mover;
    var_4d376276647607c7 function_760e6888e3e99e1d(0);
    var_4d376276647607c7 utility::function_7c10ea82c1e305b8("collision", "off");
  }

  level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::function_7c10ea82c1e305b8("collision", "off");
  currentround = zm_round_logic::function_c00961f92fc28240();

  if(level.var_a009ab14ee0d3223.specialroundspawns[currentround + 1]) {
    level zm_round_spawning::function_9fd9e12523021d1d(currentround + 1, currentround + 2);
  }

  foreach(var_e452975569fc645a in var_7fe2b7b59f1603f5) {
    if(!var_e452975569fc645a.targetname) {
      continue;
    }

    if(!isDefined(var_336aeb5d5caeec58)) {
      var_336aeb5d5caeec58 = [];
    }

    var_336aeb5d5caeec58[var_336aeb5d5caeec58.size] = var_e452975569fc645a.targetname + "_lowered";
  }

  foreach(player in level.players) {
    player utility::player_prestream_assets("scarab_forge", "model", ["sat_zm_circular_stair_platform_static"], [2000], 30);
  }

  level thread function_1ef8ee0706921d17(var_7fe2b7b59f1603f5, is_skipped);
  level thread function_90b87f94d3bad632(var_336aeb5d5caeec58, is_skipped, var_97787b06ac7d7c0f);
  musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_a94d38e07fadbac");
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"complete").var_94c5b7d04e0c2501 = 1;
}

function private function_1ef8ee0706921d17(var_7fe2b7b59f1603f5, is_skipped) {
  level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::ent_flag_set("is_in_lowering_sequence");
  level utility::flag_set("has_forge_lowering_sequence_started");
  delay = is_skipped ? 0.05 : 3;
  fxdelay = is_skipped ? 0.05 : 6;

  if(level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b && level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e) {
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::delaythread(delay, &utility::function_7c10ea82c1e305b8, "glow", "on");
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::delaythread(fxdelay, &utility::function_7c10ea82c1e305b8, "ambient_fx", "ring1_on");
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::delaythread(delay, &utility::function_7c10ea82c1e305b8, "glow", "on");
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::delaythread(fxdelay, &utility::function_7c10ea82c1e305b8, "ambient_fx", "ring2_on");
    level.var_790317d5e6e353b3.var_adf372aea1405d38 utility::delaythread(delay, &utility::function_7c10ea82c1e305b8, "glow", "on");
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::function_adae3a467e19ce3("is_ring_rotating");
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::function_adae3a467e19ce3("is_ring_rotating");
    waitframe();
    var_1893d0bddf221db3 = {
      #var_42f4561b3067cd42: "zm_scarab_forge_light", #var_729454fe9e5036be: 1200, #var_1488d5b0b0d8e0ea: 0.18
    };
    level function_45d093f55c15da8c(undefined, 10, 1, 6, 3, var_1893d0bddf221db3);
  }

  level thread function_e2a8e83afdcdaaa2(is_skipped);

  foreach(var_e452975569fc645a in var_7fe2b7b59f1603f5) {
    zoffset = var_e452975569fc645a.var_655d9f2b1e97f0a8 ?? -276;
    var_e452975569fc645a thread function_12944abf5a167a56(10, var_e452975569fc645a.origin + (0, 0, zoffset), is_skipped);
  }

  if(!level.var_790317d5e6e353b3.var_405ba86a0a3065d9) {
    return;
  }

  if(is_skipped) {
    level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::function_7c10ea82c1e305b8("anim", "lowering_instant");
    level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::delaythread(1, &utility::function_7c10ea82c1e305b8, "tags", "hide");
  } else {
    level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::delaythread(10, &utility::function_7c10ea82c1e305b8, "anim", "lowering");
    level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::delaythread(25.5, &utility::function_7c10ea82c1e305b8, "tags", "hide");
  }

  level.var_c57f2e874f4ba092 setscriptablepartstate("forge_lowered", "on");
}

function private function_e2a8e83afdcdaaa2(b_skipped) {
  if(b_skipped) {
    activateworldevent("we_lgt_gimbals_slow");
    return;
  }

  level utility::noself_delaycall(6, &activateworldevent, "we_lgt_gimbals_ext_3");
  var_a229869cd9b362df = 5.16667;
  level utility::noself_delaycall(var_a229869cd9b362df * 1, &deactivateworldevent, "we_lgt_gimbals_ext_3");
  level utility::noself_delaycall(var_a229869cd9b362df * 1, &activateworldevent, "we_lgt_gimbals_ext_2");
  level utility::noself_delaycall(var_a229869cd9b362df * 2, &deactivateworldevent, "we_lgt_gimbals_ext_2");
  level utility::noself_delaycall(var_a229869cd9b362df * 2, &activateworldevent, "we_lgt_gimbals_ext_1");
  level utility::noself_delaycall(var_a229869cd9b362df * 3, &deactivateworldevent, "we_lgt_gimbals_ext_1");
  level utility::noself_delaycall(var_a229869cd9b362df * 3, &activateworldevent, "we_lgt_gimbals_slow");
}

function private function_12944abf5a167a56(delay, endpos, b_skipped) {
  self endon(#"death");

  if(self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b || self == level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e) {
    self notsolid();
  }

  if(!b_skipped) {
    if(!self.var_c10884d905539b5a && (self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b || self == level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e)) {
      self.var_c10884d905539b5a = 1;
      self.var_1488d5b0b0d8e0ea = 0.25;
      self.var_729454fe9e5036be = 1200;
      self.var_42f4561b3067cd42 = "zm_scarab_forge_heavy";
    }

    wait delay;
    var_e16f272d8e313f8a = endpos - self.origin;
    var_bdc72945c435c1a2 = gettime();
    moveintervaltime = 0.1;

    do {
      velocity = gettime() - var_bdc72945c435c1a2 < 7500 ? 22.7 : 28;

      iprintlnbold(velocity);

      var_814ea86a99749753 = velocity * moveintervaltime;
      var_269dc941204467cc = var_814ea86a99749753 * (0, 0, -1);
      movetopoint = self.origin + var_269dc941204467cc;
      self moveTo(movetopoint, moveintervaltime);
      wait moveintervaltime;
      var_1f4c5666d756234c = endpos - self.origin;
      currentdot = vectordot(var_e16f272d8e313f8a, var_1f4c5666d756234c);

      if(currentdot < 0) {
        break;
      }
    }
    while(true);
  } else {
    self.origin = endpos;
  }

  if(self == level.var_790317d5e6e353b3.var_bc83b6a5157bf046) {
    self dontinterpolate();
  }

  if(self.targetname) {
    level utility::flag_set(self.targetname + "_lowered");
  }
}

function private function_92c8f38b26454764(var_41ebd3ce0b2f6629) {
  if(!var_41ebd3ce0b2f6629) {
    playsoundatpos(level.var_c57f2e874f4ba092.origin, #"hash_aeb2a6c63d3fd322");

    foreach(player in level.players) {
      if(isDefined(player)) {
        player thread zm_utility::function_9cf333522f114129(1.5, 0.3, undefined, 0.5, 1);
      }
    }

    wait 0.5;
  }

  zombies = zm_utility::function_90d4623569c6a861();
  zombies = utility::array_removedead_or_dying(zombies);

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.marked_for_death) {
      continue;
    }

    if(zombie.magic_bullet_shield || zombie.damageshield) {
      if(!zombie val::get("damageshield_allow_delete")) {
        continue;
      }

      zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    zombie.nocorpse = 1;
    zombie.no_powerups = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.nogib = 1;
    zombie zm_cleanup_manager::function_dd62e2042418b7e5();
    zombie kill();
  }

  removeallcorpses();
}

function private function_90b87f94d3bad632(var_336aeb5d5caeec58, b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level thread zm_quest::function_ad7936cf139a7fd7(7);
  level utility::flag_wait_all_array(var_336aeb5d5caeec58);
  level notify(#"hash_2d5a983efeb04648");
  level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::ent_flag_clear("is_in_lowering_sequence");
  level zm_round_spawning::function_b1aacaee86092345(0, "scarab_pap_quest_complete");
  level utility::flag_set("power_on");
  level val::set("task_scarab_pap", "task_logic_activate");
  level thread function_3dcd857bd322e457(0, (0, 0, 0), 1);

  if(level.var_790317d5e6e353b3.var_405ba86a0a3065d9) {
    level.var_790317d5e6e353b3.var_405ba86a0a3065d9.clip delete();
  }

  level.var_790317d5e6e353b3.var_9d15330b141fe52f.interact utility::function_7c10ea82c1e305b8("usable", "usable");
  var_ffdeb2a49c9210c2 = getentitylessscriptablearray("forge_arch_mayhem", #script_noteworthy) ?? [];

  foreach(scriptable in var_ffdeb2a49c9210c2) {
    if(scriptable utility::function_9f2c41c1dcc8c94("base", "explode") || scriptable utility::function_9f2c41c1dcc8c94("base", "remove") || scriptable utility::function_9f2c41c1dcc8c94("base", "hide")) {
      continue;
    }

    scriptable utility::function_7c10ea82c1e305b8("glow", "on");
  }

  foreach(var_3786a83c4cf463f1 in level.var_790317d5e6e353b3.var_a7b66b69733c6d12) {
    var_3786a83c4cf463f1 utility::function_7c10ea82c1e305b8("glow", "on");
  }

  foreach(var_4d376276647607c7 in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
    var_4d376276647607c7 utility::function_7c10ea82c1e305b8("collision", "on");
  }

  level thread function_b23f9e865af725e9(b_skipped);
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = undefined;

  if(level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6) {
    stopFXOnTag(utility::getfx("pap_fx"), level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6.tag, "tag_origin");
    playFXOnTag(utility::getfx("pap_fx_end"), level.var_790317d5e6e353b3.var_2a4fab2f4ebf62f6.tag, "tag_origin");
  }

  if(!b_skipped) {
    earthquake(0.3, 1, level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, 1200);
    players = getplayersinradius(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, 1000);

    foreach(player in players) {
      if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
        continue;
      }

      player playRumbleOnEntity("damage_heavy");
    }
  }

  level.var_790317d5e6e353b3.var_cdb6b8216216dafd connectpaths();
  level.var_790317d5e6e353b3.var_cdb6b8216216dafd notsolid();

  if(level.var_790317d5e6e353b3.var_cdb6b8216216dafd.var_7e43d93181543ab3) {
    level.var_790317d5e6e353b3.var_cdb6b8216216dafd.var_7e43d93181543ab3 disconnectPaths();
  }

  wait 1;

  foreach(var_4d376276647607c7 in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
    if(var_4d376276647607c7.e_mover) {
      var_4d376276647607c7 utility::scriptable_clearparententity();
      var_4d376276647607c7.e_mover delete();
    }

    if(!var_97787b06ac7d7c0f) {
      continue;
    }

    var_9ebbb61a324335d2 = hashcat(#"hash_d093261ec76a4ecb", var_4d376276647607c7.var_f0b5da46a7827255.script_noteworthy);
    var_c1b139245a518a8c = level zm_quest::function_73720cdf21c3cfd7(#"hash_9f1bb06f19fe2521", var_9ebbb61a324335d2);

    if(!isDefined(var_c1b139245a518a8c)) {
      continue;
    }

    if(var_c1b139245a518a8c >= 2) {
      var_4d376276647607c7 utility::ent_flag_set("has_cosmic_power");
    }

    var_4d376276647607c7.var_3dfb48cd2da760ed = 1;
    var_4d376276647607c7.var_1f10fcc8425f5d4 = 1;
    var_4d376276647607c7 utility::function_7c10ea82c1e305b8("usable", "usable");
    var_4d376276647607c7 function_760e6888e3e99e1d(1);
  }

  level callback::add("on_pap_machine_purchase", &function_321b410897bb432d, {
    #var_dd6994e9edf31d6b: 1
  });

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    var_2e2441e747b19673.interact.animstruct.origin += (0, 0, var_2e2441e747b19673.mdl.var_655d9f2b1e97f0a8);
    var_2e2441e747b19673.trigger.origin += (0, 0, var_2e2441e747b19673.mdl.var_655d9f2b1e97f0a8);
    delay = b_skipped ? 0 : 90;
    var_2e2441e747b19673.mdl notify(#"hash_52decec28fb9334e");
    var_2e2441e747b19673.var_83cebc8cbb76e120 = 0;

    if(b_skipped) {
      var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "usable_surge");
    } else {
      var_2e2441e747b19673 thread function_4c29d31c0e1122a4();
    }

    var_2e2441e747b19673 utility::ent_flag_clear("is_finish_rotated");
  }

  if(level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b && level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e) {
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::function_adae3a467e19ce3("is_ring_rotating");
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::function_adae3a467e19ce3("is_ring_rotating");
    waitframe();
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.var_f69849d5a547cb4a = level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b.origin;
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e.var_f69849d5a547cb4a = level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e.origin;
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = undefined;
    var_b529af860e6b880e = b_skipped ? 0.15 : undefined;
    level.var_c57f2e874f4ba092 setscriptablepartstate("ring_audio", "on");
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b thread function_33cf59821e8c556c((0, 0, 360), 12, 1, undefined, 2, undefined, 1, var_b529af860e6b880e);
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e thread function_33cf59821e8c556c((0, 0, 360), 6, 1, undefined, 2, undefined, 1, var_b529af860e6b880e);
  }

  activateworldevent("we_vfx_zm_sat_scarab_forege_lava_1");
  level utility::flag_set("papq_final_state_set");
}

function private function_b23f9e865af725e9(b_skipped) {
  level.var_790317d5e6e353b3.var_387620b5f8c8e07 utility::function_7c10ea82c1e305b8("fade_out", "on");
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3 utility::function_7c10ea82c1e305b8("fx_ambient", "on_first_time");
  playsoundatpos(level.var_790317d5e6e353b3.var_387620b5f8c8e07.origin, #"hash_266cdc9d714deedf");
  wait 2;

  if(level.var_790317d5e6e353b3.var_387620b5f8c8e07) {
    level.var_790317d5e6e353b3.var_387620b5f8c8e07 delete();
  }

  if(b_skipped) {
    return;
  }

  level.var_790317d5e6e353b3 thread function_3fd8acb758c48db6();
  wait 2;

  if(isalive(level.var_790317d5e6e353b3.var_f617745c014e4efd)) {
    var_2cf7c60d344a2c2 = level.var_790317d5e6e353b3.var_f617745c014e4efd;
    var_5ea5579f09400c6c = var_2cf7c60d344a2c2 calloutmarkerping::function_920a63c06abdefe8(level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3.index);
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_370acb837a3a86c3 utility::delaythread(12, &calloutmarkerping::function_608710c894185549, var_2cf7c60d344a2c2);
  }
}

function private function_9b874a2c1e46bd64(b_skipped, var_97787b06ac7d7c0f) {
  level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"complete").var_94c5b7d04e0c2501 = 0;
}

function function_321b410897bb432d(var_691cf213909b0526, var_650afee77554228c) {
  level utility::flag_waitopen_all_array(["disallow_power_surge", "gimbals_are_moving"]);

  if(level utility::flag("power_surge_active")) {
    return;
  }

  level utility::flag_set("power_surge_active");
  level.var_c57f2e874f4ba092 setscriptablepartstate("power_surge", "enabled");
  var_af0d2a90c128693d = level.var_790317d5e6e353b3.var_869784d65d81d184[0].mdl utility::function_9f2c41c1dcc8c94("usable", "usable_surge");
  var_495d032fc228b833 = level.var_790317d5e6e353b3.var_b335801a86aa60af ? gettime() - level.var_790317d5e6e353b3.var_b335801a86aa60af : undefined;
  var_495d032fc228b833 = var_495d032fc228b833 ? utility::function_6f5d2e1f1ff70482(var_495d032fc228b833) : undefined;

  if(!var_af0d2a90c128693d && var_495d032fc228b833 < 90) {
    var_1c8134374a4e7c40 = max(0, 90 - var_495d032fc228b833);
    var_af0d2a90c128693d = var_1c8134374a4e7c40 <= 10;
    level.var_790317d5e6e353b3.var_b335801a86aa60af = undefined;
  }

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "off");

    if(var_af0d2a90c128693d) {
      var_2e2441e747b19673.mdl notify(#"hash_52decec28fb9334e");
    }

    var_2e2441e747b19673.var_83cebc8cbb76e120 = 0;
  }

  var_7310ab5ed2bc2339 = [level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b, level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e];

  if(level utility::flag("gimbals_are_up")) {
    foreach(var_6b188b2a9854e5d8 in var_7310ab5ed2bc2339) {
      var_6b188b2a9854e5d8 thread function_92773fb518bb06ad(0.5);
    }

    level utility::array_wait(var_7310ab5ed2bc2339, "rotateToDefaultStart_complete");
  }

  foreach(var_6b188b2a9854e5d8 in var_7310ab5ed2bc2339) {
    var_3c9d7fe0d5ce8228 = var_650afee77554228c.end_angles ?? (0, 0, 1800);
    var_2b3c387f3209217b = var_650afee77554228c.var_2b3c387f3209217b ?? 10;
    var_6b188b2a9854e5d8.var_3dfb48cd2da760ed = 1;
    var_6b188b2a9854e5d8.var_2bda94460d5b5cae = self;
    var_1893d0bddf221db3 = {
      #var_42f4561b3067cd42: "zm_scarab_forge_heavy", #var_729454fe9e5036be: 1200, #var_1488d5b0b0d8e0ea: 0.15
    };
    var_6b188b2a9854e5d8 function_2c37ee728fe60eb4(var_3c9d7fe0d5ce8228, var_2b3c387f3209217b, 2, 1, undefined, var_1893d0bddf221db3);
  }

  if(level utility::flag("astral_mote_in_forge_area")) {
    level utility::flag_clear("astral_mote_in_forge_area");
    level namespace_5d17a4414aff63f6::function_9061591a110584b5();
    level utility::waittill_notify_or_timeout("motes_in_forge_charged_braziers", 5);
    level utility::flag_clear("overcharge_motes_active");

    foreach(Brazier in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
      Brazier.var_3dfb48cd2da760ed = 1;
      Brazier utility::function_7c10ea82c1e305b8("usable", "usable");
      Brazier.var_1f10fcc8425f5d4 = 1;
      Brazier utility::ent_flag_set("has_cosmic_power");

      if(!Brazier utility::ent_flag("is_lit")) {
        Brazier function_760e6888e3e99e1d(1);
      } else {
        Brazier setscriptablepartstate("fx", "cosmic_fire");
      }

      level zm_quest::function_4eefe6de31f5ddab(#"hash_9f1bb06f19fe2521", hashcat(#"hash_d093261ec76a4ecb", Brazier.var_f0b5da46a7827255.script_noteworthy), 2);
    }
  } else {
    var_e50a4e84ffa06c2a = arrayrandomize(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0);

    foreach(var_4d376276647607c7 in var_e50a4e84ffa06c2a) {
      if(var_4d376276647607c7 utility::ent_flag("is_lit")) {
        continue;
      }

      var_4d376276647607c7.var_3dfb48cd2da760ed = 1;
      var_4d376276647607c7 function_760e6888e3e99e1d(1);
      var_4d376276647607c7 utility::function_7c10ea82c1e305b8("usable", "usable");
      var_4d376276647607c7.var_1f10fcc8425f5d4 = 1;
      level zm_quest::function_4eefe6de31f5ddab(#"hash_9f1bb06f19fe2521", hashcat(#"hash_d093261ec76a4ecb", var_4d376276647607c7.var_f0b5da46a7827255.script_noteworthy), 1);
      break;
    }
  }

  level callback::callback("power_surge_happened");
  activateworldevent("we_lgt_gimbals_fast");
  deactivateworldevent("we_lgt_gimbals_slow");
  wait 10;
  deactivateworldevent("we_lgt_gimbals_fast");
  activateworldevent("we_lgt_gimbals_slow");

  foreach(var_6b188b2a9854e5d8 in var_7310ab5ed2bc2339) {
    var_6b188b2a9854e5d8.var_3dfb48cd2da760ed = 0;
    var_6b188b2a9854e5d8.var_2bda94460d5b5cae = undefined;
  }

  level.var_790317d5e6e353b3.var_3beeb295fe09e9bf = [];

  if(level utility::flag("gimbals_are_up")) {
    function_45d093f55c15da8c();
  }

  foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
    if(!var_650afee77554228c.var_dd6994e9edf31d6b) {
      var_2e2441e747b19673 thread function_4c29d31c0e1122a4();
    } else if(var_af0d2a90c128693d) {
      var_2e2441e747b19673.interact.cooldowntime = 0;
      var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "usable_surge");
    } else {
      var_2e2441e747b19673.mdl utility::function_7c10ea82c1e305b8("usable", "cooldown");
      var_2e2441e747b19673 thread function_4c29d31c0e1122a4();
    }

    var_2e2441e747b19673 utility::ent_flag_clear("is_finish_rotated");
  }

  level.var_c57f2e874f4ba092 setscriptablepartstate("power_surge", "disabled");
  level utility::flag_clear("power_surge_active");
}

function private function_4c29d31c0e1122a4() {
  self.mdl notify(#"hash_52decec28fb9334e");
  self.mdl endon(#"hash_52decec28fb9334e", #"power_surge_active");
  self.mdl utility::function_7c10ea82c1e305b8("usable", "cooldown");
  self.interact.cooldowntime = 90;
  level.var_790317d5e6e353b3.var_b335801a86aa60af = gettime();

  do {
    wait 1;
    self.interact.cooldowntime--;
  }
  while(self.interact.cooldowntime > 0);

  self.mdl utility::function_7c10ea82c1e305b8("usable", "usable_surge");
}

function function_45d093f55c15da8c(var_99019d9003b7a53b = 1, var_a6079b0c3d9a4cfd = 2, var_924ad8579216d213, var_368b8b433b945fc5 = 3, var_7f22d8b8f8904ea4 = 2, var_1893d0bddf221db3) {
  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  function_3dcd857bd322e457(0, (0, 0, 0), var_99019d9003b7a53b);
  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::function_adae3a467e19ce3("is_ring_rotating");
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::function_adae3a467e19ce3("is_ring_rotating");

  foreach(var_6b188b2a9854e5d8 in [level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b, level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e]) {
    var_6b188b2a9854e5d8.var_1488d5b0b0d8e0ea = var_1893d0bddf221db3.var_1488d5b0b0d8e0ea;
    var_6b188b2a9854e5d8.var_729454fe9e5036be = var_1893d0bddf221db3.var_729454fe9e5036be;
    var_6b188b2a9854e5d8.var_42f4561b3067cd42 = var_1893d0bddf221db3.var_42f4561b3067cd42;
  }

  level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b thread function_33cf59821e8c556c((0, 360, 0), var_368b8b433b945fc5, 1, 0, var_a6079b0c3d9a4cfd, var_924ad8579216d213);
  level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e thread function_33cf59821e8c556c((0, 360, 0), var_7f22d8b8f8904ea4, 1, 0, var_a6079b0c3d9a4cfd, var_924ad8579216d213);
}

function function_51f12524c830dd09(var_650afee77554228c) {
  self notify(#"hash_e4b4b11de1d4d5c5");
  self endon(#"hash_e4b4b11de1d4d5c5");
  level endon(#"game_ended");

  if(level utility::flag("open_sesame")) {
    level function_45b00b1b3a595819();
    return;
  }

  var_dd925b6b224c9541 = level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", #"complete");

  if(var_dd925b6b224c9541.var_97787b06ac7d7c0f && var_dd925b6b224c9541.completed) {
    return;
  }

  if(!var_650afee77554228c) {
    var_650afee77554228c = {};
  }

  level.var_790317d5e6e353b3 utility::ent_flag_wait("is_initialized");
  var_56596c3b6373faad = level.var_790317d5e6e353b3.steps[level.var_790317d5e6e353b3.var_7be076c9078045aa];

  if(var_56596c3b6373faad.ref == #"hash_625bf8714fd7e8dc" && !level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag("is_placed")) {
    var_6573b2bbd219d66 = 1;
    level function_38448ec66340d598(level.var_790317d5e6e353b3.var_1aa42e0234c5d37d, var_56596c3b6373faad.ref, 1, &"shared_hintstrings/place", undefined, var_6573b2bbd219d66);
    return;
  }

  level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [#"hash_625bf8714fd7e8dc"]);

  if(var_56596c3b6373faad.ref == #"hash_c7048185893edbef" || var_56596c3b6373faad.ref == #"hash_625bf8714fd7e8dc" && level.var_790317d5e6e353b3.var_1aa42e0234c5d37d utility::ent_flag("is_placed")) {
    if(!level.var_790317d5e6e353b3.var_12ed98e1341a26ab.agent) {
      var_b1428d1c2e2f00b2 = [];

      foreach(var_1be5586316eb3191 in [level.var_790317d5e6e353b3.var_e3a9db40e8599c1, level.var_790317d5e6e353b3.var_e3a9ab40e859328]) {
        if(!isalive(var_1be5586316eb3191.agent)) {
          continue;
        }

        if(!isDefined(var_b1428d1c2e2f00b2)) {
          var_b1428d1c2e2f00b2 = [];
        }

        var_b1428d1c2e2f00b2[var_b1428d1c2e2f00b2.size] = var_1be5586316eb3191.agent;
      }

      level thread function_38448ec66340d598(var_b1428d1c2e2f00b2, #"hash_c7048185893edbef", 1, &"ZM_SAT_SCARAB/HUNT", 88, 2, 13, 1);
      return;
    }

    level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [#"hash_c7048185893edbef"]);
    var_f81ce681ddb3cc8a = level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_c7044385893e7295" : #"hash_c7044085893e6d7c";

    if(!level.var_790317d5e6e353b3.var_12ed98e1341a26ab utility::ent_flag("is_destroyed")) {
      if(var_650afee77554228c.var_ce32f3d53521f58c) {
        level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_f81ce681ddb3cc8a).var_6f7921a1289e081d = 0;
        level zm_quest::function_878e500f7d327f32(#"hash_fbb52a4fe83b2f5c", var_f81ce681ddb3cc8a).var_94c5b7d04e0c2501 = 0;
      }

      level function_38448ec66340d598(level.var_790317d5e6e353b3.var_12ed98e1341a26ab.agent, var_f81ce681ddb3cc8a, 1, &"ZM_SAT_SCARAB/HUNT", 88, 2, undefined, 1);
      return;
    }

    level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [var_f81ce681ddb3cc8a]);

    if(level.var_790317d5e6e353b3.var_12ed98e1341a26ab.var_87f8c6598b0699af utility::ent_flag("is_lit") || var_650afee77554228c.var_87ffcf90a18b7bee) {
      if(var_650afee77554228c.var_87ffcf90a18b7bee && (var_650afee77554228c.var_1fbad0c50e0f39fa || level.var_790317d5e6e353b3.var_48e543bcd57e9d83)) {
        if(!var_650afee77554228c.var_1fbad0c50e0f39fa) {
          level zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_fbb52a4fe83b2f5c", level.var_790317d5e6e353b3.var_48e543bcd57e9d83);
          level function_45b00b1b3a595819();
          wait 2;
        }

        if(var_650afee77554228c.var_7a4474e071a50b0b) {
          level thread function_38448ec66340d598(level.var_790317d5e6e353b3.var_12ed98e1341a26ab.var_87f8c6598b0699af, level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_94fb431c2711f3e7" : #"hash_94fb441c2711f59a", 1, undefined, 24, 2);
          level waittill(#"on_round_end");
        }
      }

      level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, [level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_94fb431c2711f3e7" : #"hash_94fb441c2711f59a"]);
      level function_38448ec66340d598(level.var_790317d5e6e353b3.var_12ed98e1341a26ab.var_87f8c6598b0699af, level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_402e0d074cc6f251" : #"hash_402e0a074cc6ed38", 1, undefined, 24, 2);
      return;
    }

    var_fb30f3b84d922147 = level zm_quest::function_73720cdf21c3cfd7(#"hash_fbb52a4fe83b2f5c", level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_cce5cbb8c9e0117a" : #"hash_b79f2a6fc4be996b");
    var_8795a6f35701eef3 = var_fb30f3b84d922147 == 2;

    if(level.var_790317d5e6e353b3.var_12ed98e1341a26ab && !var_8795a6f35701eef3 && !level.var_790317d5e6e353b3.var_12ed98e1341a26ab utility::ent_flag("is_torch_delivered")) {
      var_c3fba2902dc6713e = [];

      foreach(var_4d376276647607c7 in level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0) {
        if(var_4d376276647607c7 utility::ent_flag("is_lit")) {
          continue;
        }

        if(!isDefined(var_c3fba2902dc6713e)) {
          var_c3fba2902dc6713e = [];
        }

        var_c3fba2902dc6713e[var_c3fba2902dc6713e.size] = var_4d376276647607c7;
      }

      var_6573b2bbd219d66 = var_650afee77554228c.firstpickup ? undefined : 2;
      level thread function_38448ec66340d598(var_c3fba2902dc6713e, level.var_790317d5e6e353b3.var_12ed98e1341a26ab == level.var_790317d5e6e353b3.var_e3a9db40e8599c1 ? #"hash_7f81077fb695e7e2" : #"hash_7f81067fb695e62f", 1, undefined, 24, var_6573b2bbd219d66);
      return;
    }

    return;
  }

  var_ec29123f1701106e = [#"hash_c7048185893edbef", #"hash_c7044385893e7295", #"hash_c7044085893e6d7c", #"hash_402e0d074cc6f251", #"hash_402e0a074cc6ed38", #"hash_7f81077fb695e7e2", #"hash_7f81067fb695e62f", #"hash_94fb431c2711f3e7", #"hash_94fb441c2711f59a"];
  level.var_790317d5e6e353b3.var_b3ad13b33f68da50 = arraycombineunique(level.var_790317d5e6e353b3.var_b3ad13b33f68da50, var_ec29123f1701106e);

  if(var_56596c3b6373faad.ref == #"hash_cfa08dfb84e110b") {
    if(!level.var_790317d5e6e353b3.var_61396eee26689ea1) {
      var_869784d65d81d184 = [];

      foreach(var_2e2441e747b19673 in level.var_790317d5e6e353b3.var_869784d65d81d184) {
        if(var_2e2441e747b19673 utility::ent_flag("is_first_rotated")) {
          continue;
        }

        if(!isDefined(var_869784d65d81d184)) {
          var_869784d65d81d184 = [];
        }

        var_869784d65d81d184[var_869784d65d81d184.size] = var_2e2441e747b19673.mdl;
      }

      level thread function_38448ec66340d598(var_869784d65d81d184, #"hash_cfa08dfb84e110b", 1, &"SHARED_HINTSTRINGS/HINT_ROTATE", 16);
      level zm_quest::function_9f49b2a045ece8ae(level.var_790317d5e6e353b3.var_c6070e16c81619f1, 1, #"hash_fbb52a4fe83b2f5c", #"hash_cfa08dfb84e110b");
      return;
    }

    var_bfe9939a3fbd75ba = level.var_790317d5e6e353b3.var_61396eee26689ea1 == level.var_790317d5e6e353b3.var_869784d65d81d184[0] ? #"hash_cf9cadfb84da7b1" : #"hash_cf9c7dfb84da298";
    level function_38448ec66340d598(level.var_790317d5e6e353b3.var_61396eee26689ea1.mdl, var_bfe9939a3fbd75ba, 1, &"SHARED_HINTSTRINGS/HINT_ROTATE", 24, 2);

    if(level.var_790317d5e6e353b3.var_61396eee26689ea1.var_83cebc8cbb76e120 && level.var_790317d5e6e353b3.var_61396eee26689ea1.var_63ba224512e6948f) {
      progress = min(100, function_5f7accfcf7404be(level.var_790317d5e6e353b3.var_61396eee26689ea1) * 100);

      if(progress >= 0 && level.var_790317d5e6e353b3.var_61396eee26689ea1 utility::ent_flag("guidance_active")) {
        iprintlnbold(progress);

        level thread zm_quest::function_9f49b2a045ece8ae(progress, 1, #"hash_fbb52a4fe83b2f5c", var_bfe9939a3fbd75ba);
      }
    }

    level.var_790317d5e6e353b3.var_61396eee26689ea1 utility::ent_flag_set("guidance_active");
    return;
  }
}

function private function_96d06a6ebdf6d263(var_650afee77554228c) {
  level endon(#"game_ended");

  if(!isDefined(var_650afee77554228c)) {
    var_650afee77554228c = {};
  }

  var_7d79ab034e15da68 = self;
  var_12ed98e1341a26ab = level.var_790317d5e6e353b3.var_12ed98e1341a26ab;

  if(var_12ed98e1341a26ab == var_7d79ab034e15da68) {
    level thread function_51f12524c830dd09(var_650afee77554228c);
    return;
  }

  if(!var_650afee77554228c.var_ce32f3d53521f58c && var_12ed98e1341a26ab.var_4462511ec56a8052 > var_7d79ab034e15da68.var_4462511ec56a8052) {
    return;
  }

  if(!var_650afee77554228c.var_ce32f3d53521f58c) {
    if(var_12ed98e1341a26ab.var_348491563c879773 > var_7d79ab034e15da68.var_348491563c879773) {
      if(var_7d79ab034e15da68.var_348491563c879773 != 2 || !var_12ed98e1341a26ab.var_87f8c6598b0699af.var_7a4474e071a50b0b) {
        return;
      }
    } else if(var_12ed98e1341a26ab.var_348491563c879773 == var_7d79ab034e15da68.var_348491563c879773 && var_12ed98e1341a26ab.var_348491563c879773 == 2) {
      if(var_7d79ab034e15da68.var_87f8c6598b0699af.var_7a4474e071a50b0b) {
        return;
      }
    }
  }

  level.var_790317d5e6e353b3.var_12ed98e1341a26ab = var_7d79ab034e15da68;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_fbb52a4fe83b2f5c", #"hash_e52c959120746a10", var_7d79ab034e15da68.num);
  level thread function_51f12524c830dd09(var_650afee77554228c);
}

function private function_38448ec66340d598(var_fe501b744cefa6fa, var_fe0e62bba060478e, var_8f93fe2f61b27c56 = 1, str_label, zoffset = 20, var_6573b2bbd219d66, var_850df567b37f5e37, var_22c227ff9b447dd0 = 0) {
  level endon(#"game_ended");
  level utility::flag_wait("load_phone_finished");

  if(level.var_f20e30393c1c5f9f && !level.var_f20e30393c1c5f9f.var_aa3febe5f666b58f) {
    if(!level.var_f20e30393c1c5f9f.var_ff2e50a04a5d549a && (!level.var_f20e30393c1c5f9f.var_b249c3f5faace516 || level.var_71af9b4e3751cbbf)) {
      return;
    }

    var_267d728e35e0b3 = 1;
    var_6573b2bbd219d66 = 1;
  }

  var_fe501b744cefa6fa = isarray(var_fe501b744cefa6fa) ? var_fe501b744cefa6fa : [var_fe501b744cefa6fa];

  foreach(var_e397b30e7ef49596 in var_fe501b744cefa6fa) {
    level.var_790317d5e6e353b3 notify(#"hash_d9e74ada1ea3da69", var_e397b30e7ef49596, var_fe0e62bba060478e);
  }

  if(!isDefined(level.var_790317d5e6e353b3.var_bc7aa238089fc3c4)) {
    level.var_790317d5e6e353b3.var_bc7aa238089fc3c4 = [];
  }

  if(level.var_790317d5e6e353b3.var_48e543bcd57e9d83 == var_fe0e62bba060478e) {
    foreach(current_objectives in level.var_790317d5e6e353b3.var_bc7aa238089fc3c4) {
      foreach(var_e397b30e7ef49596 in var_fe501b744cefa6fa) {
        if(current_objectives == var_e397b30e7ef49596) {
          return;
        }
      }
    }
  }

  foreach(var_cee8788f6ff31df4 in level.var_790317d5e6e353b3.var_b3ad13b33f68da50) {
    level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_fbb52a4fe83b2f5c", var_cee8788f6ff31df4);
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_fbb52a4fe83b2f5c", var_cee8788f6ff31df4);
  }

  var_c5ee73ae8f8ca28a = 0;

  if(var_267d728e35e0b3 || !level.var_790317d5e6e353b3.var_48e543bcd57e9d83 || level.var_790317d5e6e353b3.var_48e543bcd57e9d83 && level.var_790317d5e6e353b3.var_48e543bcd57e9d83 != var_fe0e62bba060478e) {
    level function_45b00b1b3a595819();
    waitframe();
    var_c5ee73ae8f8ca28a = 1;

    foreach(var_e397b30e7ef49596 in var_fe501b744cefa6fa) {
      if(arraycontains(level.var_790317d5e6e353b3.var_bc7aa238089fc3c4, var_e397b30e7ef49596)) {
        return;
      }

      if(!isDefined(level.var_790317d5e6e353b3.var_bc7aa238089fc3c4)) {
        level.var_790317d5e6e353b3.var_bc7aa238089fc3c4 = [];
      }

      level.var_790317d5e6e353b3.var_bc7aa238089fc3c4[level.var_790317d5e6e353b3.var_bc7aa238089fc3c4.size] = var_e397b30e7ef49596;
    }

    level.var_790317d5e6e353b3.var_48e543bcd57e9d83 = var_fe0e62bba060478e;

    if(var_850df567b37f5e37) {
      wait var_850df567b37f5e37;
    }

    level zm_quest::function_fba942a1cfd85f5d(1, 1, #"hash_fbb52a4fe83b2f5c", var_fe0e62bba060478e);

    if(var_6573b2bbd219d66) {
      level zm_quest::function_fb3af5600f6a9441(var_6573b2bbd219d66, 1, #"hash_fbb52a4fe83b2f5c", var_fe0e62bba060478e);
      splashdelay = var_267d728e35e0b3 ? 2 : 1;
      wait splashdelay;
    }
  }

  if(!var_c5ee73ae8f8ca28a) {
    foreach(var_e397b30e7ef49596 in var_fe501b744cefa6fa) {
      if(arraycontains(level.var_790317d5e6e353b3.var_bc7aa238089fc3c4, var_e397b30e7ef49596)) {
        return;
      }

      if(!isDefined(level.var_790317d5e6e353b3.var_bc7aa238089fc3c4)) {
        level.var_790317d5e6e353b3.var_bc7aa238089fc3c4 = [];
      }

      level.var_790317d5e6e353b3.var_bc7aa238089fc3c4[level.var_790317d5e6e353b3.var_bc7aa238089fc3c4.size] = var_e397b30e7ef49596;
    }

    level.var_790317d5e6e353b3.var_48e543bcd57e9d83 = var_fe0e62bba060478e;
  }

  var_56596c3b6373faad = level.var_790317d5e6e353b3.steps[level.var_790317d5e6e353b3.var_7be076c9078045aa];

  if(level utility::flag("open_sesame") || level.var_790317d5e6e353b3.completed || var_56596c3b6373faad.completed) {
    return;
  }

  foreach(var_e397b30e7ef49596 in var_fe501b744cefa6fa) {
    if(!var_e397b30e7ef49596) {
      continue;
    }

    var_895bdd0db4c4515 = [];
    objectiveid = undefined;
    var_d77a77b2a496a842 = arraycontains([level.var_790317d5e6e353b3.var_e3a9db40e8599c1.agent, level.var_790317d5e6e353b3.var_e3a9ab40e859328.agent], var_e397b30e7ef49596);

    if(isent(var_e397b30e7ef49596)) {
      if(!var_d77a77b2a496a842) {
        var_895bdd0db4c4515 = arraycombineunique(var_895bdd0db4c4515, [var_e397b30e7ef49596]);
      }

      objectiveid = zm_quest::function_dc297429579c6e7f(var_fe0e62bba060478e, 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_e397b30e7ef49596, zoffset, str_label, undefined, 0, var_8f93fe2f61b27c56, 0);
    } else if(var_e397b30e7ef49596) {
      var_e397b30e7ef49596 = isvector(var_e397b30e7ef49596) ? var_e397b30e7ef49596 : var_e397b30e7ef49596.origin;
      objectiveid = zm_quest::function_b98d4144845ffc13(var_fe0e62bba060478e, 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_e397b30e7ef49596, zoffset, str_label, undefined, 0, var_8f93fe2f61b27c56);
    }

    if(var_22c227ff9b447dd0 && isDefined(objectiveid)) {
      level objidpoolmanager::objective_showdistance(objectiveid, 0);
      level objidpoolmanager::function_de3fb937d4f45f38(objectiveid, 800, 400);
    }

    foreach(target in var_895bdd0db4c4515) {
      if(isDefined(objectiveid)) {
        calloutmarkerping::function_9bd4bf4f8fe74b16(target, objectiveid, 6);

        if(!isDefined(level.var_790317d5e6e353b3.var_a3e31c6af9c21d0c)) {
          level.var_790317d5e6e353b3.var_a3e31c6af9c21d0c = [];
        }

        level.var_790317d5e6e353b3.var_a3e31c6af9c21d0c[level.var_790317d5e6e353b3.var_a3e31c6af9c21d0c.size] = target;
      }
    }

    if(!isDefined(level.var_790317d5e6e353b3.var_fce0c3e197569778)) {
      level.var_790317d5e6e353b3.var_fce0c3e197569778 = [];
    }

    level.var_790317d5e6e353b3.var_fce0c3e197569778[level.var_790317d5e6e353b3.var_fce0c3e197569778.size] = objectiveid;
    level.var_790317d5e6e353b3 notify(#"hash_b18c3696d16f534c", objectiveid, var_e397b30e7ef49596, var_fe0e62bba060478e);
  }
}

function private function_45b00b1b3a595819() {
  foreach(id in level.var_790317d5e6e353b3.var_fce0c3e197569778) {
    level zm_quest::function_935902a323ff8f4a(id);
  }

  level.var_790317d5e6e353b3.var_fce0c3e197569778 = [];

  foreach(target in level.var_790317d5e6e353b3.var_a3e31c6af9c21d0c) {
    calloutmarkerping::function_ab4e5514677fba94(target);
  }

  level.var_790317d5e6e353b3.var_a3e31c6af9c21d0c = [];
  level.var_790317d5e6e353b3.var_bc7aa238089fc3c4 = [];
}

function private function_86f4d375df09a65a(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, spartname) {
  level endon(#"game_ended");

  if(!instance || !instance getscriptablehaspart("health")) {
    return;
  }

  if(getxhashasset(instance.type) == % "hash_77a162c14e8deb93") {
    eattacker thread damagefeedback::updatedamagefeedback("standard");
    level mp_agent_damage::function_eb8ba16055d6da7c(eattacker, self, undefined, smeansofdeath, objweapon, 0, vpoint, 1, undefined, undefined, undefined, undefined, undefined, einflictor);
  }

  instance notify(#"damage", einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, spartname);
}

function private function_59952a45413dbb99(instance, note, param, var_64ffacba090c91be) {
  if(!isDefined(instance)) {
    return;
  }

  if(arraycontains(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0, instance)) {
    instance utility::function_7c10ea82c1e305b8("sfx", "forge_on");
    return;
  }

  if(arraycontains(level.var_790317d5e6e353b3.var_f0218d7a43516520, instance)) {
    instance utility::function_7c10ea82c1e305b8("sfx", "temple_on");
  }
}

function private function_86b23a35ab3696d6() {
  if(!isDefined(self.var_59f2066b542a115d)) {
    return;
  }

  do {
    self.var_59f2066b542a115d waittill(#"trigger", player);

    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player, 0, 1)) {
      continue;
    }

    vdir = vectorNormalize(player.origin - self.var_59f2066b542a115d.origin);
    player utility::delaycall(0, &knockback, vdir, 400, 1);
  }
  while(true);
}

function function_f03330a037a88f47(var_5e1c75975eb34ec4, banterPlayCooldownTime = 0, player, var_1c360473c4174a43, var_e4a07fbc14e00c4d = 0) {
  if(overlord::function_dce0a14273dfa0a8() || level utility::flag("overlord_paused")) {
    return;
  }

  var_9286728f45ef1ccf = self.var_bde645934ace0323[var_5e1c75975eb34ec4];

  if(level utility::flag("player_banter_playing") || var_9286728f45ef1ccf.isBanterCoolingDown) {
    return;
  }

  var_8984c1f1eeea88ec = var_9286728f45ef1ccf.bantername;

  if(!var_8984c1f1eeea88ec) {
    return;
  }

  if(!isDefined(var_9286728f45ef1ccf.var_d8307d326bfd34b7)) {
    var_9286728f45ef1ccf.var_d8307d326bfd34b7 = [];
  }

  if(var_e4a07fbc14e00c4d && arraycontains(var_9286728f45ef1ccf.var_d8307d326bfd34b7, player)) {
    return;
  }

  if(!isDefined(var_1c360473c4174a43)) {
    var_1c360473c4174a43 = var_9286728f45ef1ccf.fallback;
  }

  level overlord::function_724ca7b94bf1fb66(1);

  if(banterPlayCooldownTime == -1) {
    var_9286728f45ef1ccf.bantername = undefined;
  }

  if(var_e4a07fbc14e00c4d && isalive(player)) {
    var_9286728f45ef1ccf.var_d8307d326bfd34b7 = arraycombineunique(var_9286728f45ef1ccf.var_d8307d326bfd34b7, [player]);
  }

  players = isalive(player) ? [player] : level.players;
  var_db75d3de862ce072 = level player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec, players);

  if(!var_db75d3de862ce072 && isalive(player) && var_1c360473c4174a43) {
    level battlechatter_mp::trysaylocalsound(player, var_1c360473c4174a43);
  }

  level utility::delaythread(1, &overlord::function_724ca7b94bf1fb66, 0);
  thread function_e928ce898e77ddd1(var_5e1c75975eb34ec4, var_db75d3de862ce072, banterPlayCooldownTime);
  return var_db75d3de862ce072;
}

function private function_e928ce898e77ddd1(var_5e1c75975eb34ec4, var_db75d3de862ce072, banterPlayCooldownTime) {
  var_9286728f45ef1ccf = self.var_bde645934ace0323[var_5e1c75975eb34ec4];

  if(var_db75d3de862ce072 && banterPlayCooldownTime > 0) {
    var_9286728f45ef1ccf.isBanterCoolingDown = 1;
    wait banterPlayCooldownTime;
    var_9286728f45ef1ccf.isBanterCoolingDown = 0;
  }
}

function private function_42cdb7bef87fe61(var_e6825e5508ff8094) {
  if(!isDefined(self.var_fb04a2e4e1770aa9)) {
    self.var_fb04a2e4e1770aa9 = [];
  }

  if(self.var_fb04a2e4e1770aa9[var_e6825e5508ff8094]) {
    return;
  }

  utility::flag_set("skip_powerup_vo");
  self.var_fb04a2e4e1770aa9[var_e6825e5508ff8094] = 1;
  level overlord::playevent(var_e6825e5508ff8094, level.players, undefined, undefined, 1);
  utility::flag_clear("skip_powerup_vo");
}

function private function_c7e06474a927134f(player) {
  var_dfcc2aad0b563514 = self.var_2da12b930758856a ?? 0;
  self.var_2da12b930758856a = 1;
  utility::flag_set("skip_powerup_vo");
  var_3c44be5a22341b9f = level overlord::playevent(#"hash_b676d2514b8d349c", level.players, undefined, undefined, 1);
  utility::flag_clear("skip_powerup_vo");

  if(istrue(var_3c44be5a22341b9f) && !var_dfcc2aad0b563514) {
    level overlord::function_29d8b7aaf2aa133a(level.players);
    function_f03330a037a88f47(#"hash_88369d0d876507bc", -1, player);
  }
}

function private function_3fd8acb758c48db6() {
  if(self.var_1b24eb09051d9369) {
    return;
  }

  self.var_1b24eb09051d9369 = 1;
  var_cbb9de3ce21516de = [];

  for(i = 1; i <= 4; i++) {
    var_cbb9de3ce21516de[var_cbb9de3ce21516de.size] = "scarab_pap_h_e_a" + i;
  }

  level thread zm_quest::function_d5ef98341fd6a057(var_cbb9de3ce21516de);
}

function private function_d02f207fbace53ba(radius, var_2a28f8c6e8b63140, event_name, var_392d8b2be6a2351b = 1750, var_433229a73fc98ea5 = 1200, var_f87d760f10a73375, var_df125048d0e44125 = 0, var_cf16460c5f637668, var_ef9c3997f9bd7592, var_ae8733439bf340f4, var_d39b3b01b149048d = self.origin, eye_glow) {
  self notify(#"hash_de8b9145cb26c925");
  self endon(#"hash_de8b9145cb26c925");
  level endon(#"game_ended");

  if(var_ae8733439bf340f4) {
    wait 5;
  }

  if(isPlayer(var_2a28f8c6e8b63140)) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(var_2a28f8c6e8b63140)) {
      return;
    }

    var_2a28f8c6e8b63140 endon(#"death_or_disconnect");
  }

  if(level.firefly_ww_quest.var_4734fc996f874eff.var_3c53e6bf591666f3 == 0) {
    return;
  }

  var_ffbf0943ef41f5cd = zm_round_logic::function_c00961f92fc28240() + var_df125048d0e44125;
  self.var_89948a2f26214de8 = [];
  callback::remove(#"on_ai_killed", &function_a8219108040d8468, self);
  callback::add(#"on_ai_killed", &function_a8219108040d8468, self);
  var_29155e0ed4821acf = level.var_1fcdd8ed8f961e97.var_90fad1f7b6fa1ff0;
  powerups::function_b3ef1ccbc3c4bbbb(0);
  var_1669aec371992be8 = 0;
  var_5818b14097fe1399 = undefined;
  var_e145557eae07e615 = undefined;
  var_44616bdd60b56f83 = 0;

  while(utility::ent_flag(var_f87d760f10a73375)) {
    if(var_44616bdd60b56f83 >= 40) {
      logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:xd8>");

      waitframe();
      continue;
    }

    if(isPlayer(var_2a28f8c6e8b63140)) {
      if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(var_2a28f8c6e8b63140)) {
        zone = zone_manager::function_90e5c3e2272b0130(var_2a28f8c6e8b63140.origin);
        var_d39b3b01b149048d = var_2a28f8c6e8b63140.origin;
      } else {
        return;
      }
    }

    var_c6457b9450c88863 = getplayersinradius(var_d39b3b01b149048d, var_433229a73fc98ea5);

    if(var_c6457b9450c88863.size > 0 && (!isDefined(var_e145557eae07e615) || var_e145557eae07e615.size != var_c6457b9450c88863.size)) {
      var_e145557eae07e615 = var_c6457b9450c88863;
      var_55b4820aa585b4f0 = var_e145557eae07e615.size * 5 + 10;
      var_a958b2f1050461c1 = var_cf16460c5f637668;
      var_a958b2f1050461c1 -= var_e145557eae07e615.size == 1 ? 2 : 0;
      var_a958b2f1050461c1 /= var_e145557eae07e615.size >= 4 ? 3.75 : var_e145557eae07e615.size;
    }

    if(var_c6457b9450c88863.size <= 0) {
      logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:x100>");

      waitframe();
      continue;
    }

    if(isDefined(var_5818b14097fe1399)) {
      var_4e76d2ef0334cb0e = utility::function_6f5d2e1f1ff70482(gettime()) - var_5818b14097fe1399;

      if(var_4e76d2ef0334cb0e < var_a958b2f1050461c1) {
        waitframe();
        continue;
      }
    }

    var_eef41c87cb0f84b1 = zm_utility::function_cf67225ad7a03071();
    var_9e5ef79d94efc7eb = getaiarrayinradius(var_d39b3b01b149048d, radius, zm_utility::function_bd2c15d9f0354e97());

    if(var_eef41c87cb0f84b1 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
      var_cd0544ba55121106 = arraycombineunique(var_9e5ef79d94efc7eb, self.var_89948a2f26214de8);
      var_29155e0ed4821acf = arraycombineunique(var_cd0544ba55121106, var_29155e0ed4821acf);
      var_5da531956c557870 = round(level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 / 8) + 1;
      var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(int(var_5da531956c557870), ["normal"], var_29155e0ed4821acf, undefined, 1, undefined, 1, 600);

      if(!var_d7b3a1f33b95bf77) {
        logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:x12c>");

        waitframe();
        continue;
      }
    }

    var_fa6ce69c0e6a4a22 = arrayintersection(var_9e5ef79d94efc7eb, self.var_89948a2f26214de8);

    if(var_9e5ef79d94efc7eb.size >= var_55b4820aa585b4f0 && var_fa6ce69c0e6a4a22.size >= var_ef9c3997f9bd7592) {
      logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:x165>" + var_55b4820aa585b4f0 + "<dev string:x1a1>" + var_ef9c3997f9bd7592 + "<dev string:x1a3>");

      waitframe();
      continue;
    }

    var_17701b6cda5a0d3a = function_b3988325430ce242("zombie_base");

    if(!isDefined(var_17701b6cda5a0d3a)) {
      logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:x1a6>" + var_17701b6cda5a0d3a + "<dev string:x1a3>");

      waitframe();
      continue;
    }

    if(!isDefined(zone)) {
      zone = var_2a28f8c6e8b63140;
    }

    if(!zone.zone_name || !zone.var_c96b1c3cfbbd6aac) {
      logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:x1ce>");

      waitframe();
      continue;
    }

    var_33e3fae68ea718e3 = zone_spawner::function_20c574a6ba7cc5c6(zone.zone_name, var_17701b6cda5a0d3a);
    var_33e3fae68ea718e3 = utility::get_array_of_closest(var_d39b3b01b149048d, var_33e3fae68ea718e3, undefined, undefined, var_392d8b2be6a2351b);
    var_a650a0c6e936d32e = [];

    if(getarraykeys(zone.var_c96b1c3cfbbd6aac)) {
      var_657090c09a4ba939 = [];

      foreach(var_f1d3ca407df86e3b in getarraykeys(zone.var_c96b1c3cfbbd6aac)) {
        var_81e11197aaa4a631 = zone_manager::function_14488b22d0abde53(var_f1d3ca407df86e3b);

        if(!var_81e11197aaa4a631.is_enabled) {
          continue;
        }

        var_657090c09a4ba939[var_657090c09a4ba939.size] = var_f1d3ca407df86e3b;
      }

      var_a650a0c6e936d32e = zone_spawner::function_20c574a6ba7cc5c6(var_657090c09a4ba939, var_17701b6cda5a0d3a);
      var_a650a0c6e936d32e = utility::get_array_of_closest(var_d39b3b01b149048d, var_a650a0c6e936d32e, undefined, undefined, var_392d8b2be6a2351b);
    }

    if(!var_1669aec371992be8) {
      var_1669aec371992be8 = 1;
      spawners = var_33e3fae68ea718e3.size > 0 ? var_33e3fae68ea718e3 : var_a650a0c6e936d32e;
    } else {
      spawners = utility::percent_chance(80) ? var_33e3fae68ea718e3 : var_a650a0c6e936d32e;
    }

    if(!isDefined(spawners) || spawners.size <= 0) {
      logstring("<dev string:xba>" + var_f87d760f10a73375 + "<dev string:x1df>");

      waitframe();
      continue;
    }

    var_de48a45b1c40e0e4 = utility::array_random(spawners);
    thread function_fcc576ce75ae207c(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, event_name, var_ffbf0943ef41f5cd, eye_glow);
    var_44616bdd60b56f83++;
    var_5818b14097fe1399 = utility::function_6f5d2e1f1ff70482(gettime());
  }

  callback::remove(#"on_ai_killed", &function_a8219108040d8468, self);

  if(!level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    powerups::function_b3ef1ccbc3c4bbbb(1);
  }

  points::function_2b4273c6ce33f6eb();
  nearby_ai = getaiarrayinradius(var_d39b3b01b149048d, 650, zm_utility::function_bd2c15d9f0354e97());

  foreach(var_a8ed9dcd9413dc0a in nearby_ai) {
    if(!zm_utility::function_b93288512cab9b8c(var_a8ed9dcd9413dc0a) || var_a8ed9dcd9413dc0a.aicategory == "special" || var_a8ed9dcd9413dc0a.aicategory == "elite" || var_a8ed9dcd9413dc0a.aicategory == "hvt" || var_a8ed9dcd9413dc0a.type != "zombie") {
      nearby_ai = arrayremove(nearby_ai, var_a8ed9dcd9413dc0a);
      continue;
    }

    if(!arraycontains(self.var_89948a2f26214de8, var_a8ed9dcd9413dc0a)) {
      var_a8ed9dcd9413dc0a zm_cleanup_manager::function_dd62e2042418b7e5();
    }
  }

  ais = arraycombineunique(nearby_ai, self.var_89948a2f26214de8);
  var_aee5aab8da1e9285 = [];

  foreach(ai in ais) {
    if(!zm_utility::function_b93288512cab9b8c(ai)) {
      continue;
    }

    var_aee5aab8da1e9285[var_aee5aab8da1e9285.size] = ai;
    ai utility::function_7c10ea82c1e305b8("base", "base_off");
  }

  level nuke::function_6c5906115e825d8f(var_d39b3b01b149048d, var_aee5aab8da1e9285);
  self.var_89948a2f26214de8 = undefined;
}

function private function_fcc576ce75ae207c(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, event_name, var_ffbf0943ef41f5cd, eye_glow = "base_purple_eyes") {
  level endon(#"game_ended");
  zombie = agent_manager::spawn_agent(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4.origin, (0, 0, 0), "team_two_hundred");

  if(isDefined(zombie)) {
    zombie.var_8986d0eef2b93060 = zombie.kiastring;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie utility::function_7c10ea82c1e305b8("base", eye_glow);
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("run" == "super_sprint" || "run" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "run" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "run" == "sprint" ? "run" : "run", event_name, 6);
    zombie zombie_utils::function_b9f07a39b299f9d6(var_ffbf0943ef41f5cd);
    zombie val::set(event_name, "ignore_cleanup", 1);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.no_powerups = 1;
    zombie.var_15598d8e493afe88 = 1;
    zombie.var_3f41062a98e768c = 1;
    zombie.var_50c96a5c56dab386 = &function_acf02770d0dc43ac;
    zombie.var_86afe1f742ee1973 = gettime();
    self.var_89948a2f26214de8[self.var_89948a2f26214de8.size] = zombie;
    zombie zone_spawner::function_ce10e453e7f7bb8e(var_de48a45b1c40e0e4);
    zombie thread zone_spawner::function_f9d3af30e993a949();
  }
}

function private function_acf02770d0dc43ac() {
  return {
    #droppos: self.origin, #dropquantity: 1, #droplist: "zm_sat_scarab_papq_zombie_item_list"};
}

function private function_a8219108040d8468(sparams, var_cd6fe84ede3ba4ae) {
  var_cd6fe84ede3ba4ae.var_89948a2f26214de8 = utility::array_removedead_or_dying(var_cd6fe84ede3ba4ae.var_89948a2f26214de8);
}

function function_33cf59821e8c556c(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8 = self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b ? 12 : 6, var_c9f3cc25b9f1c6b1 = 1, var_ad43382b4c4ea305 = 1, var_26f563b3b61de737 = 0, var_924ad8579216d213, var_987c41569c44e3bf, var_b529af860e6b880e) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_4988b7bc41d672ad");

  if(!isDefined(self.var_65610b2f215ff340)) {
    self.var_65610b2f215ff340 = 0;
  }

  self.var_65610b2f215ff340++;
  var_a8ba7f06d73f3d97 = self.var_65610b2f215ff340;
  utility::ent_flag_set("is_ring_rotating");

  if(!var_924ad8579216d213) {
    thread function_670d5dff684f3a88();
  }

  var_f55f3eec398a4cd9 = 0;

  if(self.var_2e2441e747b19673) {
    var_c6d68ade6259ef97 = self.var_2e2441e747b19673 == level.var_790317d5e6e353b3.var_869784d65d81d184[0] ? #"hash_cf9cadfb84da7b1" : #"hash_cf9c7dfb84da298";
    var_f55f3eec398a4cd9 = self.var_2e2441e747b19673.var_83cebc8cbb76e120 ?? 0;
  }

  if(var_987c41569c44e3bf) {
    function_92773fb518bb06ad(var_b529af860e6b880e);
    function_81b808b9378f39c6(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8, var_26f563b3b61de737);
  }

  var_9807bcafaebddccf = function_4f23ae97a36eb534(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8);
  var_50188fbd084eed50 = {
    #var_cb1c180e2300b93: self.angles, #var_9b24221d187bbae1: self.var_5b09b54c5605be78 ?? var_9807bcafaebddccf, #var_5d16a8dff156656e: var_9807bcafaebddccf, #var_b5f2f4784a819a40: var_9807bcafaebddccf, #var_c9f3cc25b9f1c6b1: var_c9f3cc25b9f1c6b1, #timepassed: 0, #starttimems: gettime(), #var_26f563b3b61de737: var_26f563b3b61de737, #var_4e081574071fd0d8: var_4e081574071fd0d8, #var_3c9d7fe0d5ce8228: var_3c9d7fe0d5ce8228, #var_b8ee7b73eae0d9f8: 1, #var_b6adabcd2c81f80: var_4e081574071fd0d8, #var_bb3b62ecc73c5620: var_3c9d7fe0d5ce8228
  };

  while(true) {
    var_50188fbd084eed50 = function_67cb66d8c9877245(var_50188fbd084eed50);

    if(!var_50188fbd084eed50.var_c9f3cc25b9f1c6b1 && var_50188fbd084eed50.timepassed >= var_50188fbd084eed50.var_4e081574071fd0d8) {
      break;
    }

    if(var_c6d68ade6259ef97 && (!self.var_2e2441e747b19673 || !self.var_2e2441e747b19673.var_58be13e689a8f0bf)) {
      break;
    }

    if(utility::ent_flag("stop_rotating_ring_natural") && !(isDefined(self.var_b469b6a3bd1533fa) && isDefined(self.var_cc0850c9fe11691d))) {
      break;
    }

    if(level.var_790317d5e6e353b3.var_4734fc996f874eff.var_7791633f076a1eb) {
      thread utility::draw_ent_axis((0, 0, 0), int(0.1 * getframeduration()), 5);
    }

    var_326d16e084dd3fb2 = var_50188fbd084eed50.var_24bdd52827dcb82d != 0;

    if(var_326d16e084dd3fb2) {
      var_839437918b467365 = utility::function_6f5d2e1f1ff70482(gettime() - var_50188fbd084eed50.starttimems);
      var_2054dfd26253c96 = var_839437918b467365 / var_50188fbd084eed50.var_26f563b3b61de737;
      var_130cd8ac8a60f78f = squared(var_2054dfd26253c96) * (3 - 2 * var_2054dfd26253c96);

      if(var_50188fbd084eed50.var_24bdd52827dcb82d == 3) {
        if(var_2054dfd26253c96 >= 1) {
          var_963849c05482fbc6 = var_50188fbd084eed50.var_419751d3bcb66d1f;
        } else {
          var_963849c05482fbc6 = anglelerpquatfrac(var_50188fbd084eed50.var_5fcb1c9586d1e7a0, var_50188fbd084eed50.var_419751d3bcb66d1f, var_130cd8ac8a60f78f);
        }

        var_50188fbd084eed50.var_b5f2f4784a819a40 = (absangleclamp180(var_963849c05482fbc6[0] - var_50188fbd084eed50.var_518579d90f2a2deb[0]), absangleclamp180(var_963849c05482fbc6[1] - var_50188fbd084eed50.var_518579d90f2a2deb[1]), absangleclamp180(var_963849c05482fbc6[2] - var_50188fbd084eed50.var_518579d90f2a2deb[2]));
        var_50188fbd084eed50.var_518579d90f2a2deb = var_963849c05482fbc6;
      } else if(var_2054dfd26253c96 >= 1) {
        var_50188fbd084eed50.var_b5f2f4784a819a40 = var_50188fbd084eed50.var_5d16a8dff156656e;

        if(var_50188fbd084eed50.var_24bdd52827dcb82d == 2) {
          var_50188fbd084eed50.var_a0c8e4d1ee06f053 = 0;
        }

        if(var_50188fbd084eed50.var_b8ee7b73eae0d9f8) {
          var_50188fbd084eed50.var_bb3b62ecc73c5620 = undefined;
          var_50188fbd084eed50.var_b6adabcd2c81f80 = undefined;
          var_50188fbd084eed50.var_b8ee7b73eae0d9f8 = undefined;
        }

        var_50188fbd084eed50.var_26f563b3b61de737 = undefined;
      } else {
        var_50188fbd084eed50.var_b5f2f4784a819a40 = vectorlerp(var_50188fbd084eed50.var_9b24221d187bbae1, var_50188fbd084eed50.var_5d16a8dff156656e, var_130cd8ac8a60f78f);
      }

      var_50188fbd084eed50.var_24bdd52827dcb82d = var_2054dfd26253c96 >= 1 ? 0 : var_50188fbd084eed50.var_24bdd52827dcb82d;
    }

    self.var_5b09b54c5605be78 = var_50188fbd084eed50.var_b5f2f4784a819a40;
    function_398bc9ee922d91fd("forge_pap_ring_speed_sound", self.var_5b09b54c5605be78[2]);

    if(var_326d16e084dd3fb2) {
      if(var_963849c05482fbc6 && (var_2054dfd26253c96 >= 1 || var_50188fbd084eed50.var_24bdd52827dcb82d == 3)) {
        var_50188fbd084eed50.var_cb1c180e2300b93 = var_963849c05482fbc6;
      } else {
        var_50188fbd084eed50.var_cb1c180e2300b93 += var_50188fbd084eed50.var_b5f2f4784a819a40;
      }

      self rotateTo(var_50188fbd084eed50.var_cb1c180e2300b93, 0.1);
      var_dc077e96fe91d86e = undefined;
    } else if(!var_dc077e96fe91d86e || utility::time_has_passed(var_dc077e96fe91d86e, var_50188fbd084eed50.var_4e081574071fd0d8)) {
      var_a0cecc9a38ab1aca = (var_50188fbd084eed50.var_b5f2f4784a819a40[0] * 10, var_50188fbd084eed50.var_b5f2f4784a819a40[1] * 10, var_50188fbd084eed50.var_b5f2f4784a819a40[2] * 10);
      self rotatevelocity(var_a0cecc9a38ab1aca, var_50188fbd084eed50.var_4e081574071fd0d8, 0, 0);
      var_dc077e96fe91d86e = gettime();
    }

    if(function_6bee0776a9b2f31b(self.var_1488d5b0b0d8e0ea, self.var_729454fe9e5036be, self.var_42f4561b3067cd42)) {
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
      var_1488d5b0b0d8e0ea = self.var_1488d5b0b0d8e0ea ?? 0.1;
      var_729454fe9e5036be = self.var_729454fe9e5036be ?? 800;
      var_42f4561b3067cd42 = self.var_42f4561b3067cd42;
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = {
        #var_42f4561b3067cd42: var_42f4561b3067cd42, #var_729454fe9e5036be: var_729454fe9e5036be, #var_1488d5b0b0d8e0ea: var_1488d5b0b0d8e0ea
      };

      if(!isDefined(var_42f4561b3067cd42)) {
        level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
        level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent thread zm_quest::function_640be494549054c8(var_1488d5b0b0d8e0ea, var_729454fe9e5036be);
      } else {
        level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 1;
        level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent thread zm_quest::function_6c4de661b29fc88c(var_1488d5b0b0d8e0ea, var_729454fe9e5036be, var_42f4561b3067cd42);
      }
    }

    wait 0.1;
    var_50188fbd084eed50.timepassed = utility::function_6f5d2e1f1ff70482(gettime() - var_50188fbd084eed50.starttimems + var_f55f3eec398a4cd9);
  }

  if(!var_326d16e084dd3fb2 || var_dc077e96fe91d86e) {
    var_a0cecc9a38ab1aca = (var_50188fbd084eed50.var_b5f2f4784a819a40[0] * 10, var_50188fbd084eed50.var_b5f2f4784a819a40[1] * 10, var_50188fbd084eed50.var_b5f2f4784a819a40[2] * 10);
    self rotatevelocity(var_a0cecc9a38ab1aca, 0.05, 0, 0);
  } else {
    var_834aeafffde162ba = var_50188fbd084eed50.var_419751d3bcb66d1f ?? var_50188fbd084eed50.var_cb1c180e2300b93;
    var_834aeafffde162ba = (function_63a2ef74ebcc6413(var_834aeafffde162ba[0]), function_63a2ef74ebcc6413(var_834aeafffde162ba[1]), function_63a2ef74ebcc6413(var_834aeafffde162ba[2]));
    self rotateTo(var_834aeafffde162ba, 0.05);
  }

  wait 0.05;

  if(self.var_65610b2f215ff340 != var_a8ba7f06d73f3d97) {
    return;
  }

  function_2c37ee728fe60eb4();
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
  level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = undefined;

  if(var_ad43382b4c4ea305) {
    earthquake(0.2, 1, level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, 1200);
    players = getplayersinradius(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin, 1000);

    foreach(player in players) {
      if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
        continue;
      }

      player playRumbleOnEntity("damage_heavy");
    }
  }

  self.var_5b09b54c5605be78 = undefined;
  utility::ent_flag_clear("is_ring_rotating");
  utility::ent_flag_clear("stop_rotating_ring_natural");
  self notify(#"hash_a756f9bf6c6f6058");
}

function private function_92773fb518bb06ad(n_time = 2) {
  var_30dfe583b3d61fc6 = self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b ? 60 : -60;
  targetangles = (function_63a2ef74ebcc6413(var_30dfe583b3d61fc6 - self.angles[1]), 0, 0);
  self rotateTo(targetangles, n_time);
  wait n_time;
  self notify(#"rotateToDefaultStart_complete");
}

function private function_81b808b9378f39c6(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8, var_26f563b3b61de737) {
  if(!var_26f563b3b61de737 || var_26f563b3b61de737 <= 0) {
    return;
  }

  var_27c258f2df5fbada = function_4f23ae97a36eb534(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8);

  if(!isDefined(var_27c258f2df5fbada)) {
    self.var_5b09b54c5605be78 = (0, 0, 0);
    return;
  }

  var_e20f2977a3ea2cab = 0.25;
  var_f7b16b4bb1f5c0b6 = 0.16;
  var_3b5450247e8716c7 = (var_27c258f2df5fbada[0] * -1 * var_e20f2977a3ea2cab, var_27c258f2df5fbada[1] * -1 * var_e20f2977a3ea2cab, var_27c258f2df5fbada[2] * -1 * var_e20f2977a3ea2cab);
  self rotateTo(self.angles + var_3b5450247e8716c7, var_f7b16b4bb1f5c0b6);
  wait var_f7b16b4bb1f5c0b6;
  self.var_5b09b54c5605be78 = var_3b5450247e8716c7;
}

function function_2c37ee728fe60eb4(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8, var_26f563b3b61de737 = 0, var_a0c8e4d1ee06f053, var_343d5244dc31aede, var_1893d0bddf221db3) {
  if(!utility::ent_flag("is_ring_rotating")) {
    return;
  }

  if(var_3c9d7fe0d5ce8228 && var_4e081574071fd0d8) {
    self.var_3c9d7fe0d5ce8228 = var_3c9d7fe0d5ce8228;
    self.var_4e081574071fd0d8 = var_4e081574071fd0d8;
    self.var_26f563b3b61de737 = var_26f563b3b61de737;
    self.var_a0c8e4d1ee06f053 = var_a0c8e4d1ee06f053;
    self.var_343d5244dc31aede = var_343d5244dc31aede;
    self.var_1488d5b0b0d8e0ea = var_1893d0bddf221db3.var_1488d5b0b0d8e0ea;
    self.var_729454fe9e5036be = var_1893d0bddf221db3.var_729454fe9e5036be;
    self.var_42f4561b3067cd42 = var_1893d0bddf221db3.var_42f4561b3067cd42;
    return;
  }

  self.var_46b01c34f2f3d98c = undefined;
  self.var_b469b6a3bd1533fa = undefined;
  self.var_cc0850c9fe11691d = undefined;
  self.var_3c9d7fe0d5ce8228 = undefined;
  self.var_4e081574071fd0d8 = undefined;
  self.var_26f563b3b61de737 = undefined;
  self.var_a0c8e4d1ee06f053 = undefined;
  self.var_343d5244dc31aede = undefined;
  self.var_1488d5b0b0d8e0ea = undefined;
  self.var_729454fe9e5036be = undefined;
  self.var_42f4561b3067cd42 = undefined;
}

function function_3dcd857bd322e457(b_immediate = 0, var_4c534208d49e5d2e, var_cc0850c9fe11691d) {
  var_7310ab5ed2bc2339 = [level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b, level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e];

  foreach(var_6b188b2a9854e5d8 in var_7310ab5ed2bc2339) {
    if(!var_6b188b2a9854e5d8 utility::ent_flag("is_ring_rotating")) {
      continue;
    }

    var_6b188b2a9854e5d8.var_46b01c34f2f3d98c = undefined;
    var_6b188b2a9854e5d8.var_b469b6a3bd1533fa = undefined;
    var_6b188b2a9854e5d8.var_cc0850c9fe11691d = undefined;

    if(b_immediate) {
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
      level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = undefined;
      var_6b188b2a9854e5d8 notify(#"hash_4988b7bc41d672ad");
      var_6b188b2a9854e5d8 rotatevelocity((0, 0, 0), 0.05, 0, 0);
      wait 0.05;
      var_6b188b2a9854e5d8 utility::ent_flag_clear("is_ring_rotating");
      var_6b188b2a9854e5d8 utility::ent_flag_clear("stop_rotating_ring_natural");
      var_6b188b2a9854e5d8.var_5b09b54c5605be78 = undefined;
      continue;
    }

    if(isDefined(var_4c534208d49e5d2e) && isDefined(var_cc0850c9fe11691d)) {
      var_6b188b2a9854e5d8.var_46b01c34f2f3d98c = function_63a2ef74ebcc6413(var_4c534208d49e5d2e - var_6b188b2a9854e5d8.angles);
      var_6b188b2a9854e5d8.var_b469b6a3bd1533fa = (function_63a2ef74ebcc6413(var_4c534208d49e5d2e[0]), function_63a2ef74ebcc6413(var_4c534208d49e5d2e[1]), function_63a2ef74ebcc6413(var_4c534208d49e5d2e[2]));
      var_6b188b2a9854e5d8.var_cc0850c9fe11691d = var_cc0850c9fe11691d;
    }

    var_6b188b2a9854e5d8 utility::ent_flag_set("stop_rotating_ring_natural");
  }
}

function private function_67cb66d8c9877245(var_50188fbd084eed50) {
  if(utility::ent_flag("stop_rotating_ring_natural") && isDefined(self.var_b469b6a3bd1533fa) && isDefined(self.var_cc0850c9fe11691d)) {
    if(var_50188fbd084eed50.var_24bdd52827dcb82d == 3) {
      var_50188fbd084eed50.var_9b24221d187bbae1 = self.var_5b09b54c5605be78 ?? var_50188fbd084eed50.var_b5f2f4784a819a40;
      return var_50188fbd084eed50;
    }

    var_24bdd52827dcb82d = 3;
  } else if(var_50188fbd084eed50.var_a0c8e4d1ee06f053) {
    if(var_50188fbd084eed50.timepassed < var_50188fbd084eed50.var_4e081574071fd0d8) {
      return var_50188fbd084eed50;
    }

    var_70b1fb30a8a3e2eb = (0, 0, 360 / (self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b ? 12 : 6) * 0.1);

    if(var_50188fbd084eed50.var_5d16a8dff156656e == var_70b1fb30a8a3e2eb) {
      return var_50188fbd084eed50;
    }

    var_24bdd52827dcb82d = 2;
  } else if(var_50188fbd084eed50.var_26f563b3b61de737 || self.var_3c9d7fe0d5ce8228 && self.var_4e081574071fd0d8) {
    var_eca36b13cc113156 = function_4f23ae97a36eb534(self.var_3c9d7fe0d5ce8228, self.var_4e081574071fd0d8);
    var_aacdeaf8b9773cd6 = function_4f23ae97a36eb534(var_50188fbd084eed50.var_bb3b62ecc73c5620, var_50188fbd084eed50.var_b6adabcd2c81f80);

    if(var_50188fbd084eed50.var_5d16a8dff156656e == var_eca36b13cc113156 || var_50188fbd084eed50.var_5d16a8dff156656e == var_aacdeaf8b9773cd6) {
      return var_50188fbd084eed50;
    }

    if(var_50188fbd084eed50.var_b8ee7b73eae0d9f8) {
      var_ce7225f184718a0d = var_50188fbd084eed50;
    }

    var_24bdd52827dcb82d = 1;
  } else {
    var_50188fbd084eed50.var_24bdd52827dcb82d = 0;
    var_50188fbd084eed50.var_9b24221d187bbae1 = self.var_5b09b54c5605be78 ?? var_50188fbd084eed50.var_b5f2f4784a819a40;
    return var_50188fbd084eed50;
  }

  var_50188fbd084eed50 = var_ce7225f184718a0d ?? {};
  var_50188fbd084eed50.var_24bdd52827dcb82d = var_24bdd52827dcb82d;
  var_50188fbd084eed50.starttimems = gettime();
  var_50188fbd084eed50.timepassed = 0;

  switch (var_50188fbd084eed50.var_24bdd52827dcb82d) {
    case 3:
      var_50188fbd084eed50.var_4e081574071fd0d8 = self.var_cc0850c9fe11691d;
      var_50188fbd084eed50.var_26f563b3b61de737 = self.var_cc0850c9fe11691d;
      var_50188fbd084eed50.var_5fcb1c9586d1e7a0 = self.angles;
      var_50188fbd084eed50.var_cb1c180e2300b93 = self.angles;
      var_50188fbd084eed50.var_419751d3bcb66d1f = anglelerpquatfrac(self.angles, self.var_b469b6a3bd1533fa, 1);
      var_50188fbd084eed50.var_518579d90f2a2deb = self.angles;
      var_50188fbd084eed50.var_b5f2f4784a819a40 = (0, 0, 0);
      var_50188fbd084eed50.var_5d16a8dff156656e = (0, 0, 0);
      var_50188fbd084eed50.var_c9f3cc25b9f1c6b1 = 0;
      break;
    case 2:
      var_50188fbd084eed50.var_4e081574071fd0d8 = self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b ? 12 : 6;
      var_50188fbd084eed50.var_26f563b3b61de737 = self.var_343d5244dc31aede ?? 3;
      var_50188fbd084eed50.var_cb1c180e2300b93 = self.angles;
      var_50188fbd084eed50.var_b5f2f4784a819a40 = (0, 0, 360 / (self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b ? 12 : 6) * 0.1);
      var_50188fbd084eed50.var_5d16a8dff156656e = (0, 0, 360 / (self == level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b ? 12 : 6) * 0.1);
      var_50188fbd084eed50.var_c9f3cc25b9f1c6b1 = 1;
      var_50188fbd084eed50.var_a0c8e4d1ee06f053 = 1;
      function_2c37ee728fe60eb4();
      break;
    case 1:
      var_1d1637deea619655 = var_50188fbd084eed50.var_bb3b62ecc73c5620 ?? self.var_3c9d7fe0d5ce8228 ?? (0, 0, 0);
      var_9a9183a0a195f031 = var_50188fbd084eed50.var_b6adabcd2c81f80 ?? self.var_4e081574071fd0d8 ?? 0.5;
      var_97b8381e291e1707 = function_4f23ae97a36eb534(var_1d1637deea619655, var_9a9183a0a195f031);
      var_50188fbd084eed50.var_4e081574071fd0d8 = var_9a9183a0a195f031;

      if(!isDefined(var_50188fbd084eed50.var_26f563b3b61de737)) {
        var_50188fbd084eed50.var_26f563b3b61de737 = self.var_26f563b3b61de737 ?? 3;
      }

      var_50188fbd084eed50.var_cb1c180e2300b93 = self.angles;
      var_50188fbd084eed50.var_b5f2f4784a819a40 = var_97b8381e291e1707;
      var_50188fbd084eed50.var_5d16a8dff156656e = var_97b8381e291e1707;
      var_50188fbd084eed50.var_c9f3cc25b9f1c6b1 = !self.var_a0c8e4d1ee06f053;
      var_50188fbd084eed50.var_a0c8e4d1ee06f053 = self.var_a0c8e4d1ee06f053;
      break;
    default:
      break;
  }

  var_50188fbd084eed50.var_9b24221d187bbae1 = self.var_5b09b54c5605be78 ?? var_50188fbd084eed50.var_b5f2f4784a819a40;
  return var_50188fbd084eed50;
}

function private function_6bee0776a9b2f31b(var_1488d5b0b0d8e0ea = 0.1, var_729454fe9e5036be = 800, var_42f4561b3067cd42) {
  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_c0cc1d9de7a44496) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3 = undefined;
    return false;
  }

  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3.var_1488d5b0b0d8e0ea == var_1488d5b0b0d8e0ea && level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3.var_729454fe9e5036be == var_729454fe9e5036be && level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_1893d0bddf221db3.var_42f4561b3067cd42 == var_42f4561b3067cd42) {
    return false;
  }

  if(level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5) {
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.linkedparent notify(#"stop_camera_shake_rumber");
    level.var_790317d5e6e353b3.var_9d15330b141fe52f.var_dee86a2ab4bb62b5 = 0;
  }

  return true;
}

function private function_4f23ae97a36eb534(var_3c9d7fe0d5ce8228, var_4e081574071fd0d8) {
  if(!var_3c9d7fe0d5ce8228 || !var_4e081574071fd0d8) {
    return;
  }

  return (var_3c9d7fe0d5ce8228[0] / var_4e081574071fd0d8 * 0.1, var_3c9d7fe0d5ce8228[1] / var_4e081574071fd0d8 * 0.1, var_3c9d7fe0d5ce8228[2] / var_4e081574071fd0d8 * 0.1);
}

function private function_670d5dff684f3a88() {
  self notify(#"hash_49417bc7d122f41b");
  self endon(#"hash_49417bc7d122f41b");
  level endon(#"game_ended");
  self endon(#"death", #"hash_4988b7bc41d672ad", #"hash_a756f9bf6c6f6058");

  while(true) {
    var_4d9e62025d53284e = getplayersandaiarrayinradius(self.origin, 600);

    foreach(var_c00d6d974cf57fc0 in var_4d9e62025d53284e) {
      if(!var_c00d6d974cf57fc0 istouching(self)) {
        continue;
      }

      if(!isalive(var_c00d6d974cf57fc0)) {
        continue;
      }

      if(isPlayer(var_c00d6d974cf57fc0)) {
        if(var_c00d6d974cf57fc0 isnoclip()) {
          continue;
        }

        if(var_c00d6d974cf57fc0.var_e39ecdb6e8092826) {
          continue;
        }

        if(var_c00d6d974cf57fc0.var_54f5b0babe253b59 && !utility::time_has_passed(var_c00d6d974cf57fc0.var_54f5b0babe253b59, 1.5)) {
          continue;
        }

        idamage = 0.25 * var_c00d6d974cf57fc0.maxhealth;
        var_c00d6d974cf57fc0 dodamage(idamage, var_c00d6d974cf57fc0.origin, var_c00d6d974cf57fc0, self, "MOD_UNKNOWN", undefined, undefined, undefined, 536936448);
        var_c00d6d974cf57fc0 playsoundtoplayer(#"hash_243177545366ba48", var_c00d6d974cf57fc0);

        if(!isDefined(var_c00d6d974cf57fc0.shockname)) {
          var_c00d6d974cf57fc0 thread shellshock_utility_cpmp::_shellshock(%"sat_concussion_grenade_mp", #"stun", 2, 1);
        }

        var_c00d6d974cf57fc0 val::set("forge_ring_struck", "show_hud", 0);
        var_c00d6d974cf57fc0 thread utility::delaythread(1.8, &val::set, "forge_ring_struck", "show_hud", 1);
        var_c00d6d974cf57fc0.var_54f5b0babe253b59 = gettime();
        continue;
      }

      if(var_c00d6d974cf57fc0 zombie_utils::function_bf1464d09f4e4b40()) {
        continue;
      }

      if(var_c00d6d974cf57fc0.aicategory == "hvt" || var_c00d6d974cf57fc0.aicategory == "special" || var_c00d6d974cf57fc0.aicategory == "elite") {
        if(var_c00d6d974cf57fc0.var_54f5b0babe253b59 && var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74 && !utility::time_has_passed(var_c00d6d974cf57fc0.var_54f5b0babe253b59, var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74)) {
          continue;
        }

        level.var_790317d5e6e353b3.var_3beeb295fe09e9bf = function_46f9072493651dc9(level.var_790317d5e6e353b3.var_3beeb295fe09e9bf);
        level.var_790317d5e6e353b3.var_3beeb295fe09e9bf = function_5713d46873b29625(level.var_790317d5e6e353b3.var_3beeb295fe09e9bf);
        var_c00d6d974cf57fc0.var_54f5b0babe253b59 = gettime();
        var_bf0297981c567ea7 = self.var_3dfb48cd2da760ed && !arraycontains(level.var_790317d5e6e353b3.var_3beeb295fe09e9bf, var_c00d6d974cf57fc0);

        if(var_c00d6d974cf57fc0.aicategory == "hvt" || var_c00d6d974cf57fc0.aicategory == "elite" && !var_bf0297981c567ea7) {
          var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74 = 3;
          idamage = 0.1 * var_c00d6d974cf57fc0.maxhealth;
        } else if(var_c00d6d974cf57fc0.aicategory == "special" && var_c00d6d974cf57fc0 zombie_knockdown::function_99b2020a564d9c7e(var_c00d6d974cf57fc0.origin)) {
          var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74 = 3;

          if(var_c00d6d974cf57fc0 zombie_knockdown::function_19d6107cb6bdff5c()) {
            continue;
          }

          vdir = vectorNormalize(level.var_790317d5e6e353b3.var_9d15330b141fe52f.origin - var_c00d6d974cf57fc0.origin);
          var_c00d6d974cf57fc0 thread zombie_knockdown::function_6fc167d4a3590991(var_c00d6d974cf57fc0.origin - vdir, 300);
        } else {
          var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74 = 3;

          if(var_c00d6d974cf57fc0 asmgetcurrentstate(var_c00d6d974cf57fc0.asmname) == "stun_in" || var_c00d6d974cf57fc0 asmgetcurrentstate(var_c00d6d974cf57fc0.asmname) == "stun_prep") {
            continue;
          }

          var_c00d6d974cf57fc0 zombie_stun::stun_ai(0.3);

          if(var_c00d6d974cf57fc0.aicategory == "elite") {
            level.var_790317d5e6e353b3.var_3beeb295fe09e9bf = arraycombineunique(level.var_790317d5e6e353b3.var_3beeb295fe09e9bf, [var_c00d6d974cf57fc0]);
          }
        }

        if(!isDefined(var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74)) {
          var_c00d6d974cf57fc0.var_f4fd3c591fbc2d74 = 3;
        }

        var_d63b971eb6a312eb = var_c00d6d974cf57fc0.aicategory == "special" ? 0.2 : 0.1;
        idamage = var_d63b971eb6a312eb * var_c00d6d974cf57fc0.maxhealth;
      } else {
        idamage = var_c00d6d974cf57fc0.health + 1;
      }

      if(var_c00d6d974cf57fc0.health - idamage <= 0) {
        var_c00d6d974cf57fc0.forceannihilate = 1;
        var_c00d6d974cf57fc0.var_a13bed1ac47e1b2c = 1;
        var_c00d6d974cf57fc0.no_powerups = 1;
        var_c00d6d974cf57fc0 utility::ent_flag_set("forge_ring_struck");

        if(self.var_3dfb48cd2da760ed) {
          var_c00d6d974cf57fc0.kiastring = #"zombie_kia_mission_kill";

          foreach(player in var_c00d6d974cf57fc0.var_57700436ec65d38c) {
            if(player == self.var_2bda94460d5b5cae) {
              var_c00d6d974cf57fc0.var_57700436ec65d38c = arrayremove(var_c00d6d974cf57fc0.var_57700436ec65d38c, player);
            }
          }

          var_c00d6d974cf57fc0.var_772c1d46c61305f8 = 1;
          var_c00d6d974cf57fc0.var_15598d8e493afe88 = 1;
        } else {
          var_c00d6d974cf57fc0 zm_cleanup_manager::function_dd62e2042418b7e5();
        }
      }

      eattacker = namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self.var_2bda94460d5b5cae) ? self.var_2bda94460d5b5cae : self;
      var_c00d6d974cf57fc0 dodamage(idamage, var_c00d6d974cf57fc0.origin, eattacker, self, "MOD_UNKNOWN", undefined, undefined, undefined, 536936448);
      var_c00d6d974cf57fc0 playSound(#"hash_5241922ed983763d");
      waitframe();
    }

    var_f089e9fea8462fc5 = function_b6d5afaddcac8de2(self);
    function_d7f112c494a55aee(var_f089e9fea8462fc5);
    waitframe();
  }
}

function function_b6d5afaddcac8de2(var_6b188b2a9854e5d8) {
  var_f089e9fea8462fc5 = sentientpoolmanager::function_ad3d873516899a0e();
  var_f089e9fea8462fc5 = arraycombineunique(var_f089e9fea8462fc5, level.grenades, level.missiles, weapon::function_3aafcaf7ff6dea9e(), level.activekillstreaks, level.vehicle.all, level.cratedata.crates);
  var_f089e9fea8462fc5 = function_5713d46873b29625(var_f089e9fea8462fc5);
  var_f089e9fea8462fc5 = function_6a293b884c444a20(var_f089e9fea8462fc5, var_6b188b2a9854e5d8.origin, 600);

  foreach(sentient in var_f089e9fea8462fc5) {
    if(sentient istouching(self)) {
      continue;
    }

    if(self istouching(sentient)) {
      continue;
    }

    var_f089e9fea8462fc5 = arrayremove(var_f089e9fea8462fc5, sentient);
  }

  return var_f089e9fea8462fc5;
}

function private function_d7f112c494a55aee(var_f089e9fea8462fc5) {
  profilestart();

  foreach(sentient in var_f089e9fea8462fc5) {
    if(sentient.equipmentref == "equip_mini_sentry") {
      sentient thread mini_sentry::function_ec8447ff35a8ead4();
      continue;
    }

    if(sentient.streakname == "dawg") {
      sentient.owner notify(#"killstreak_cancel");
      sentient thread dawg::function_f98e1e6151761c09();
      continue;
    }

    if(sentient.streakname == "remote_turret") {
      sentient.owner notify(#"killstreak_cancel");
      sentient notify(#"kill_turret", 1, 1, 0, 1);
      continue;
    }

    if(sentient.streakname == "rcxd") {
      sentient.owner notify(#"killstreak_cancel");
      sentient thread rcxd_shared::rcxd_explode();
      continue;
    }

    if(sentient.equipmentref == "equip_smart_seeker") {
      sentient thread smart_seeker::function_16e1c3f278107106();
      continue;
    }

    if(sentient.equipmentref == "equip_combataxe") {
      sentient[[sentient.var_57f1223343e5e9dd]]();
      continue;
    }

    if(sentient.equipmentref == "equip_molotov") {
      sentient molotov::function_884f345c3db7df55(1);
      continue;
    }

    if(sentient.equipmentref == "equip_shockstick") {
      sentient shock_stick::function_5ea9a3b277397a1b();
      continue;
    }

    if(sentient.health > 0) {
      sentient notify(#"damage", sentient.health, level.players[0], (0, 0, 0), sentient.origin, "MOD_EXPLOSIVE_BULLET");
      continue;
    }

    sentient delete();
    assert(!sentient, "<dev string:x1f5>" + sentient.code_classname + "<dev string:x206>" + (sentient.equipmentref ?? sentient.streakname ?? "<dev string:x208>"));
  }

  profilestop();
}

function private function_fbcd0e33e7b97bd2() {
  level.var_790317d5e6e353b3 utility::ent_flag_wait("<dev string:x20f>");
  level.var_790317d5e6e353b3.var_4734fc996f874eff = spawnStruct();
  level.var_790317d5e6e353b3.var_4734fc996f874eff.var_7791633f076a1eb = 0;
  zm_quest::function_bc99f123a684344f(#"hash_fbb52a4fe83b2f5c");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x21e>", "<dev string:x235>", &function_82e6d91f80e896f6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24d>", "<dev string:x266>", &function_1e4aeecee09bfd77);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x280>", "<dev string:x29e>", &function_6299786dca1ae929);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2bd>", "<dev string:x2e1>", &function_3a7a2cf1ca3c0b5e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x306>", "<dev string:x320>", &function_519908993c0df2dd);
  devgui::function_cd4e263c1f3018ae("<dev string:x33b>", "<dev string:x359>", &function_a8b12cbff923961);
  devgui::function_cd4e263c1f3018ae("<dev string:x36f>", "<dev string:x38b>", &function_a8b12cbff923961);
  devgui::function_cd4e263c1f3018ae("<dev string:x3a1>", "<dev string:x3c0>", &function_a8b12cbff923961);
  devgui::function_cd4e263c1f3018ae("<dev string:x3dc>", "<dev string:x3fc>", &function_a8b12cbff923961);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x419>", "<dev string:x42e>", &function_5af8ca85e62c844d);
  zm_quest::function_c1400a2f4670c23f();
  zm_quest::function_1b5b11caffa04d9a(#"hash_fbb52a4fe83b2f5c", #"hash_c7044385893e7295");
  devgui::function_cd4e263c1f3018ae("<dev string:x444>", "<dev string:x459>", &function_13259d65955f7872);
  devgui::function_cd4e263c1f3018ae("<dev string:x473>", "<dev string:x489>", &function_13259d65955f7872);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a3>", "<dev string:x4bc>", &function_3e8121850657ad15);

  for(i = 2; i < level.var_790317d5e6e353b3.var_e3a9db40e8599c1.path_array.size; i++) {
    devgui::function_cd4e263c1f3018ae("<dev string:x4e1>" + i, "<dev string:x4f3>" + i, &function_628a915b0cf329f7);
  }

  devgui::function_cd4e263c1f3018ae("<dev string:x519>", "<dev string:x533>", &function_628a915b0cf329f7);
  zm_quest::function_394bdba74beda0aa();
  zm_quest::function_1b5b11caffa04d9a(#"hash_fbb52a4fe83b2f5c", #"hash_c7044085893e6d7c");
  devgui::function_cd4e263c1f3018ae("<dev string:x55a>", "<dev string:x56d>", &function_13259d65955f7872);
  devgui::function_cd4e263c1f3018ae("<dev string:x587>", "<dev string:x59e>", &function_13259d65955f7872);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a3>", "<dev string:x5b8>", &function_3e8121850657ad15);

  for(i = 2; i < level.var_790317d5e6e353b3.var_e3a9ab40e859328.path_array.size; i++) {
    devgui::function_cd4e263c1f3018ae("<dev string:x4e1>" + i, "<dev string:x5dd>" + i, &function_628a915b0cf329f7);
  }

  devgui::function_cd4e263c1f3018ae("<dev string:x519>", "<dev string:x603>", &function_628a915b0cf329f7);
  zm_quest::function_394bdba74beda0aa();
  zm_quest::function_1b5b11caffa04d9a(#"hash_fbb52a4fe83b2f5c", #"hash_402e0d074cc6f251");
  devgui::function_cd4e263c1f3018ae("<dev string:x62a>", "<dev string:x63e>", &function_e2f42544ec64bc98);
  zm_quest::function_394bdba74beda0aa();
  zm_quest::function_1b5b11caffa04d9a(#"hash_fbb52a4fe83b2f5c", #"hash_402e0a074cc6ed38");
  devgui::function_cd4e263c1f3018ae("<dev string:x62a>", "<dev string:x656>", &function_e2f42544ec64bc98);
  zm_quest::function_394bdba74beda0aa();
}

function private function_5af8ca85e62c844d(sparams) {
  if(!level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b utility::ent_flag("<dev string:x66e>")) {
    level.var_790317d5e6e353b3.var_dbdff7ad02b59f6b thread function_33cf59821e8c556c((0, 0, 360), 12, 1, 2, undefined, 1);
  }

  if(!level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e utility::ent_flag("<dev string:x66e>")) {
    level.var_790317d5e6e353b3.var_dbdff8ad02b5a19e thread function_33cf59821e8c556c((0, 0, 360), 6, 1, 2, undefined, 1);
  }
}

function private function_a8b12cbff923961(sparams) {
  level endon(#"game_ended");
  b_immediate = int(sparams[0]);

  if(sparams[1] && sparams[2] && sparams[3]) {
    var_4c534208d49e5d2e = (int(sparams[1]), int(sparams[2]), int(sparams[3]));
    var_cc0850c9fe11691d = 5;
  }

  level function_3dcd857bd322e457(b_immediate, var_4c534208d49e5d2e, var_cc0850c9fe11691d);
}

function private function_3e8121850657ad15(sparams) {
  level endon(#"game_ended");
  var_1be5586316eb3191 = sparams[0] == #"hash_c7044385893e7295" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;
  var_1be5586316eb3191 endon(#"hash_f9ff13038bbb13d4");

  if(!isDefined(var_1be5586316eb3191.var_7f2eb0a6d3eaed2e)) {
    var_1be5586316eb3191.var_7f2eb0a6d3eaed2e = 0;
  }

  var_1be5586316eb3191.var_7f2eb0a6d3eaed2e = !var_1be5586316eb3191.var_7f2eb0a6d3eaed2e;

  while(var_1be5586316eb3191.var_7f2eb0a6d3eaed2e && var_1be5586316eb3191.agent.e_mover) {
    var_1be5586316eb3191.agent.e_mover thread utility::draw_ent_axis((0, 0, 0), getframeduration(), 2);
    waitframe();
  }

  var_1be5586316eb3191 notify(#"hash_f9ff13038bbb13d4");
}

function private function_13259d65955f7872(sparams) {
  var_1be5586316eb3191 = sparams[0] == #"hash_c7044385893e7295" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;
  level function_b682da092f333992(var_1be5586316eb3191, int(sparams[1]));
}

function private function_628a915b0cf329f7(sparams) {
  var_1be5586316eb3191 = sparams[0] == #"hash_c7044385893e7295" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;
  var_7ec51dc914830dd1 = int(sparams[1]);

  if(!isalive(var_1be5586316eb3191.agent)) {
    iprintlnbold("<dev string:x67f>");
    return;
  }

  if(var_7ec51dc914830dd1 <= var_1be5586316eb3191.var_4462511ec56a8052) {
    iprintlnbold("<dev string:x695>");
    return;
  }

  if(var_1be5586316eb3191.var_4462511ec56a8052 < 1) {
    iprintlnbold("<dev string:x6dc>");
    return;
  }

  var_1be5586316eb3191.agent notify(#"skip_to", var_7ec51dc914830dd1);
}

function private function_e2f42544ec64bc98(sparams) {
  var_4ac035ac829f9a13 = sparams[0];
  var_56596c3b6373faad = level.var_790317d5e6e353b3.steps[level.var_790317d5e6e353b3.var_7be076c9078045aa];

  if(var_56596c3b6373faad.ref == #"hash_625bf8714fd7e8dc") {
    var_56596c3b6373faad.var_d36be2d73e12f4fe = 1;
    level notify(#"hash_39da9feeb1e54eb9");
    wait 0.5;
  }

  var_1be5586316eb3191 = var_4ac035ac829f9a13 == "<dev string:x708>" ? level.var_790317d5e6e353b3.var_e3a9db40e8599c1 : level.var_790317d5e6e353b3.var_e3a9ab40e859328;

  while(!var_1be5586316eb3191.var_87f8c6598b0699af) {
    level notify("<dev string:x715>" + var_1be5586316eb3191.num);
    wait 1;
  }

  if(!var_1be5586316eb3191.var_87f8c6598b0699af utility::ent_flag("<dev string:x72c>")) {
    return;
  }

  closestplayer = undefined;
  closestdistsq = undefined;

  foreach(player in level.players) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    distsq = distancesquared(var_1be5586316eb3191.var_87f8c6598b0699af.origin, player.origin);

    if(!isDefined(closestdistsq) || distsq < closestdistsq) {
      closestdistsq = distsq;
      closestplayer = player;
      break;
    }
  }

  level function_45b00b1b3a595819();
  var_1be5586316eb3191.var_87f8c6598b0699af.interact thread function_10f75cf5ef72a3fd(closestplayer);
}

function private function_82e6d91f80e896f6() {
  level endon(#"game_ended");
  level.var_790317d5e6e353b3.var_4734fc996f874eff.var_7791633f076a1eb = !level.var_790317d5e6e353b3.var_4734fc996f874eff.var_7791633f076a1eb;
  iprintlnbold("<dev string:x733>" + level.var_790317d5e6e353b3.var_4734fc996f874eff.var_7791633f076a1eb);
}

function private function_1e4aeecee09bfd77() {
  level endon(#"game_ended");
  level thread function_321b410897bb432d();
  iprintlnbold("<dev string:x74c>");
}

function private function_6299786dca1ae929() {
  level endon(#"game_ended");
  var_e50a4e84ffa06c2a = arrayrandomize(level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0);

  foreach(var_4d376276647607c7 in var_e50a4e84ffa06c2a) {
    if(var_4d376276647607c7 utility::ent_flag("<dev string:x72c>")) {
      continue;
    }

    var_4d376276647607c7.var_3dfb48cd2da760ed = 1;
    var_4d376276647607c7 function_760e6888e3e99e1d(1);
    var_4d376276647607c7 utility::function_7c10ea82c1e305b8("<dev string:x764>", "<dev string:x764>");
    var_4d376276647607c7.var_1f10fcc8425f5d4 = 1;
    break;
  }

  iprintlnbold("<dev string:x280>");
}

function private function_3a7a2cf1ca3c0b5e() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    Brazier = level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0];
    Brazier.var_3dfb48cd2da760ed = 1;
    Brazier.var_1f10fcc8425f5d4 = 1;
    Brazier utility::function_7c10ea82c1e305b8("<dev string:x764>", "<dev string:x764>");

    if(!Brazier utility::ent_flag("<dev string:x72c>")) {
      Brazier function_760e6888e3e99e1d(1);
    }

    Brazier function_10f75cf5ef72a3fd(player);
  }

  iprintlnbold("<dev string:x2bd>");
}

function private function_519908993c0df2dd() {
  foreach(player in level.players) {
    Brazier = level.var_790317d5e6e353b3.var_c6b9e23aac03b4d0[0];
    Brazier setscriptablepartstate("<dev string:x76b>", "<dev string:x76e>");
    Brazier.var_3dfb48cd2da760ed = 1;
    Brazier utility::function_7c10ea82c1e305b8("<dev string:x764>", "<dev string:x764>");
    Brazier.var_1f10fcc8425f5d4 = 1;
    Brazier utility::ent_flag_set("<dev string:x77a>");

    if(!Brazier utility::ent_flag("<dev string:x72c>")) {
      Brazier function_760e6888e3e99e1d(1);
    }

    Brazier function_10f75cf5ef72a3fd(player);
  }

  iprintlnbold("<dev string:x2bd>");
}

function private function_e3544cbc1726eebb(speedscale, var_a11e7865545aeb70, var_b7a83c120c2a977b, var_ae007d03d938d588, movetopoint) {
  if(speedscale >= var_b7a83c120c2a977b) {
    color = (0, 0, 1);
  } else if(speedscale <= 1) {
    color = (1, 0, 0);
  } else if(var_a11e7865545aeb70 > var_ae007d03d938d588) {
    color = (0, 1, 0);
  } else if(var_a11e7865545aeb70 < var_ae007d03d938d588) {
    color = (1, 1, 0);
  }

  line(self.agent.e_mover.origin, movetopoint, color, 1, 0, 400);
}

# /