/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_ww_quest.gsc
*************************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\points.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\traps\trap_core.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\magicbox.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_mq.gsc;
#using scripts\mp\zm\systems\zm_urchin.gsc;
#using script_56e2519a4d33f9a2;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\common\weapons\weap_fireflyww.gsc;
#using scripts\mp\common\weapons\weap_manglercannon.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using script_aa3bac81ad4fc8e;
#using script_ac28d65e8605696;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_pluto_upgrade.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\movers;

#namespace namespace_f8e49ea48e14e7d0;

function private autoexec __init__system__() {
  system::register(#"hash_8118de0ab70397b9", undefined, undefined, &init);
}

function init() {
  if(getdvarint(@ "hash_e0341a7c41406166", 0)) {
    level._effect["aether_canister_cam_vfx"] = loadfxasset("vfx_t10_levels_zm_garnet_aether_cannister_carrying_cam");
    level._effect["zombie_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
    level._effect["zombie_impact_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
    level._effect["zombie_impact_purple"] = loadfxasset("vfx_sat_firefly_wwq_zmb_death_purple");
    level._effect["wonder_energy_pulse"] = loadfxasset("vfx_sat_firefly_wwq_vehicle_pulse");
    level._effect["aether_energy_trail"] = loadfxasset("vfx_sat_zm_firefly_wwq_vault_energy_absorb_trail");
    level._effect["ww_teleport"] = loadfxasset("vfx_sat_zm_firefly_wwq_creature_teleport_fail");
    level._effect["bio_scan"] = loadfxasset("vfx_sat_firefly_wwq_light_beam");
    level._effect["bio_scan_circle"] = loadfxasset("vfx_sat_firefly_wwq_circle_security_clearance");
    level._effect["pickup_cover"] = loadfxasset("vfx_sat_zm_firefly_wwq_pickup_ambient");
  }

  level utility::flag_wait_all("zm_sat_firefly_script_quest_ww_cs_completed", "zm_quest_initialized", "scriptables_ready", "doorbuy_init_complete");
  level utility::registersharedfunc(#"zm_quest", #"hash_85468165ad5b3400", &function_bb129b51b3f383ae);
  level.firefly_ww_quest = zm_quest::get_quest(#"firefly_ww_quest");
  level function_d5e072f51a5bda55();

  if(isusingmatchrulesdata() && !getmatchrulesdata("zmData", "wwQuest")) {
    return;
  }

  level function_cdb536a6b25e4356();
  level magicbox::function_2e49cd8681e36211(1);

  if(getdvarint(@ "hash_e0341a7c41406166", 0)) {
    level zm_save::function_1f44a48caae2acbf();
    var_7be076c9078045aa = level.firefly_ww_quest.steps[level.firefly_ww_quest.var_7be076c9078045aa];

    if(zm_save::function_fcccc3d2a616b1c7() && !level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_3d7c184087b6eb74") && var_7be076c9078045aa.ref == #"setup_delivery") {
      level.var_7a9189a1c01f00be utility::ent_flag_set("block_update_guidance");
    }

    level thread zm_quest::start_quest(#"firefly_ww_quest");
  }

  level thread function_ba9bca63f7295a67();
}

function function_bb129b51b3f383ae() {
  return zm_quest::function_99235977fdf12feb(#"firefly_ww_quest");
}

function private function_cdb536a6b25e4356() {
  zm_quest::function_3c363613c60958f5("firefly_ww_quest");
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_2ed7a5ae2e02ce96", &function_a6c039ae8e3916dd, &function_32a49f98f1839d9e);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_f9d5c7ccbdfca64", &function_a78eb023f8c4c11c);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_2dc50dfee0272f9a", &function_48583a540e1f7e6d);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_4bc27163c1adcce0", &function_74cf35cb8c233f73, &function_24096dec67918b3d);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"setup_delivery", &function_5f27d14e40573b40);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"aether_energy_extraction", &function_fcb7efc858bb6055, &function_7de88cdb37253574);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"crazy_taxi", &function_dad762401332758e, &function_3ca3f0039055330b);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_5a5f57814888a3c4", &function_88f5f850780a6942, &function_311bcb6352dcf17);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_2628b3662d042f0c", &function_d17e280d6fac9f17);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"hash_ab5d1400594ebb61", &function_250933da8d3acb42, &function_d320084b93d98117);
  zm_quest::register_quest_step(#"firefly_ww_quest", #"respawn_ww", undefined, &function_813030dca4a9352e);
}

function private function_d5e072f51a5bda55() {
  level.firefly_ww_quest.var_7e1e72ff34455acc = spawnStruct();
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl = utility::function_b3fc2f9ce7786d99("fww_v", #targetname);

  if(isent(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl) && level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.model == "sat_zm_vault_flesh_01_active_fxanim") {
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("anim", "close_idle");
  }

  var_f9855c557d11e49d = level zm_sat_firefly::function_24006873400b7a8() ? "idle" : "off";

  if(!getdvarint(@ "hash_e0341a7c41406166", 0)) {
    var_f9855c557d11e49d = "off";
  }

  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("ping", var_f9855c557d11e49d);

  if(!isDefined(level.firefly_ww_quest.var_7e1e72ff34455acc.progress)) {
    level.firefly_ww_quest.var_7e1e72ff34455acc.progress = 0;
  }

  var_bb8ee5d831e6b4a1 = utility::getStruct("fww_v_f_s", "targetname");
  var_bb8ee5d831e6b4a1.var_7182ce63690734f7 = 3;
  var_7d96177d66efadd5 = utility::getStruct("fww_v_b_s", "targetname");
  var_7d96177d66efadd5.var_7182ce63690734f7 = 2;
  var_eab91b06ee73cea3 = utility::getStruct("fww_v_l_s", "targetname");
  var_eab91b06ee73cea3.var_7182ce63690734f7 = 0;
  var_78a8544ddfb401ac = utility::getStruct("fww_v_r_s", "targetname");
  var_78a8544ddfb401ac.var_7182ce63690734f7 = 1;
  level.firefly_ww_quest.var_e327c4bd0a3ed3fd = [];

  foreach(s_doorbuy in level.a_s_doorbuys) {
    foreach(door in s_doorbuy.interact.doors) {
      if(door.targetname != "farm_barn_db") {
        continue;
      }

      if(door.model != "sat_zm_farm_float_03_fxanim" && door.model != "sat_construction_door_farm_barn_door_01" && door.model != "sat_construction_door_farm_barn_door_02") {
        continue;
      }

      if(door.model == "sat_construction_door_farm_barn_door_01" && door.var_954ab25ca7274839.type != "zm_sat_doorbuy_ping" || door.model == "sat_construction_door_farm_barn_door_02" && door.var_954ab25ca7274839.type != "cp_mp_doorbuy_minimap_double_door_pingable") {
        continue;
      }

      var_3725b6bf806c9122 = door.model == "sat_zm_farm_float_03_fxanim" ? door : door.var_954ab25ca7274839;
      level.firefly_ww_quest.var_e327c4bd0a3ed3fd = arraycombineunique(level.firefly_ww_quest.var_e327c4bd0a3ed3fd, [var_3725b6bf806c9122]);
    }
  }

  level.firefly_ww_quest.var_e81a6e44cbb46236 = [var_eab91b06ee73cea3, var_78a8544ddfb401ac, var_7d96177d66efadd5, var_bb8ee5d831e6b4a1];
  level.firefly_ww_quest.var_7beabd5eecea599c = utility::getStruct("fww_sec_ab", "targetname");
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl = utility::spawn_model(%"sat_zm_aether_canister_dynamic_fxanim", level.firefly_ww_quest.var_7beabd5eecea599c.origin, level.firefly_ww_quest.var_7beabd5eecea599c.angles);
  level.firefly_ww_quest.var_7beabd5eecea599c.var_4fd310cd0b32030f = 1;
  level.firefly_ww_quest.var_7beabd5eecea599c.interact = interaction::function_2558ae94964fd952(level.firefly_ww_quest.var_7beabd5eecea599c.mdl getlinkedscriptableinstance(), &function_7f1bb8213817a93, undefined, undefined, &function_5207d742dc82a5df);
  level.firefly_ww_quest.var_7beabd5eecea599c.interact.mdl = level.firefly_ww_quest.var_7beabd5eecea599c.mdl;
  level.firefly_ww_quest.var_7beabd5eecea599c.interact.var_a7754bc017e65d98 = level.firefly_ww_quest.var_7beabd5eecea599c;
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("base", "cannot_use");
  level.firefly_ww_quest.var_f9f72736451013bb = utility::getStruct("fww_sec_c", "targetname");
  level.firefly_ww_quest.var_ef04a35e7eaf8a53 = utility::function_30dbabe3200518b("fww_sec_d", #targetname);

  if(!isDefined(level.firefly_ww_quest.var_ef04a35e7eaf8a53)) {
    level.firefly_ww_quest.var_ef04a35e7eaf8a53 = utility::getStruct("fww_sec_d", "targetname");
  }

  if(level.firefly_ww_quest.var_ef04a35e7eaf8a53 utility::function_de1f80d93273abf5()) {
    level.firefly_ww_quest.var_ef04a35e7eaf8a53.mdl = level.firefly_ww_quest.var_ef04a35e7eaf8a53;
  }

  if(!isDefined(level.firefly_ww_quest.var_ef04a35e7eaf8a53.mdl)) {
    level.firefly_ww_quest.var_ef04a35e7eaf8a53.mdl = utility::spawn_model(%"sat_zm_aether_barrel_storage_base", level.firefly_ww_quest.var_ef04a35e7eaf8a53.origin, level.firefly_ww_quest.var_ef04a35e7eaf8a53.angles);
  }

  level.firefly_ww_quest.var_6c1394a72bab48af = spawnStruct();
  level.firefly_ww_quest.var_6c1394a72bab48af.sbl = utility::function_30dbabe3200518b("fww_sec_t", #targetname);
  level.firefly_ww_quest.var_6c1394a72bab48af.interact = interaction::function_2558ae94964fd952(level.firefly_ww_quest.var_6c1394a72bab48af.sbl, &function_81190209e33147f3, undefined, undefined, &function_444e1dc004601f3f);
  level.firefly_ww_quest.var_6c1394a72bab48af.interact.sbl = level.firefly_ww_quest.var_6c1394a72bab48af.sbl;
  level.firefly_ww_quest.var_6c1394a72bab48af.interact.var_a7754bc017e65d98 = level.firefly_ww_quest.var_6c1394a72bab48af;
  var_bd166e2aa5a0fd9d = level zm_sat_firefly::function_24006873400b7a8() ? "idle" : "off";

  if(!getdvarint(@ "hash_e0341a7c41406166", 0)) {
    var_bd166e2aa5a0fd9d = "off";
  }

  level.firefly_ww_quest.var_6c1394a72bab48af.sbl utility::function_32b24db3127bff40("ping", var_bd166e2aa5a0fd9d);
  level.firefly_ww_quest.var_adb8bdf91749de3 = utility::getStruct("fww_sec_s", "targetname");
  level.firefly_ww_quest.var_472676df8b3d0265 = getEntArray("wwq_storage_clip", #targetname);

  foreach(clip in level.firefly_ww_quest.var_472676df8b3d0265) {
    clip disconnectPaths();
    clip solid();
  }

  level.firefly_ww_quest.var_c1f736e2f66ad165 = utility::getStruct("fww_t_ab", "targetname");
  level.firefly_ww_quest.var_c1f736e2f66ad165.var_bb3cfcbf65750e32 = "power_on3";
  level.firefly_ww_quest.var_c1f736e2f66ad165.var_61583f3ee95c3f0a = "we_lgt_power_on_ashwood";
  level.firefly_ww_quest.var_e923a8986534e479 = utility::getStruct("fww_f_ab", "targetname");
  level.firefly_ww_quest.var_e923a8986534e479.var_bb3cfcbf65750e32 = "power_on2";
  level.firefly_ww_quest.var_e923a8986534e479.var_61583f3ee95c3f0a = "we_lgt_power_on_farm";
  level.firefly_ww_quest.var_ebc7351f6a37a33e = utility::getStruct("fww_l_ab", "targetname");
  level.firefly_ww_quest.var_ebc7351f6a37a33e.var_bb3cfcbf65750e32 = "power_on1";
  level.firefly_ww_quest.var_ebc7351f6a37a33e.var_61583f3ee95c3f0a = "we_lgt_power_on_cabin";
  level.firefly_ww_quest.var_3c2b958988525c86 = [level.firefly_ww_quest.var_c1f736e2f66ad165, level.firefly_ww_quest.var_e923a8986534e479, level.firefly_ww_quest.var_ebc7351f6a37a33e];
  level.firefly_ww_quest.var_45280f83a973bb97 = [];
  level.firefly_ww_quest.var_45280f83a973bb97[0] = ["sat_zm_aetheric_symbols_08", "sat_zm_aetheric_symbols_07", "sat_zm_aetheric_symbols_06", "sat_zm_aetheric_symbols_03"];
  level.firefly_ww_quest.var_45280f83a973bb97[1] = ["sat_zm_aetheric_symbols_16", "sat_zm_aetheric_symbols_04", "sat_zm_aetheric_symbols_10", "sat_zm_aetheric_symbols_14"];
  level.firefly_ww_quest.var_45280f83a973bb97[2] = ["sat_zm_aetheric_symbols_17", "sat_zm_aetheric_symbols_18", "sat_zm_aetheric_symbols_11", "sat_zm_aetheric_symbols_01"];
  var_4a8eee18f42e71b2 = getentitylessscriptablearray("fww_f_s", #targetname);

  if(!isDefined(var_4a8eee18f42e71b2)) {
    var_4a8eee18f42e71b2 = utility::getStructArray("fww_f_s", "targetname");
  }

  level.firefly_ww_quest.var_4a8eee18f42e71b2 = arraysort(var_4a8eee18f42e71b2, undefined, &function_acf66c7bcfc4a400);

  for(i = 0; i < level.firefly_ww_quest.var_4a8eee18f42e71b2.size; i++) {
    var_d2f6ff24b75082be = getdvarint(@ "hash_e0341a7c41406166", 0) ? randomint(4) : 0;
    var_5b377d8f012f0b1 = level.firefly_ww_quest.var_4a8eee18f42e71b2[i];
    var_be2b26959a32ff77 = level.firefly_ww_quest.var_45280f83a973bb97[i][var_d2f6ff24b75082be];

    if(var_5b377d8f012f0b1 utility::function_de1f80d93273abf5()) {
      var_5b377d8f012f0b1.mdl = var_5b377d8f012f0b1;
      var_3e066fe791b826aa = ["left_symbol", "right_symbol", "back_symbol"][i];
      var_5b377d8f012f0b1.mdl utility::function_32b24db3127bff40(var_3e066fe791b826aa, var_be2b26959a32ff77);
    }

    if(!isDefined(var_5b377d8f012f0b1.mdl)) {
      var_5b377d8f012f0b1.mdl = utility::spawn_model(var_be2b26959a32ff77, var_5b377d8f012f0b1.origin, var_5b377d8f012f0b1.angles);
    }

    level.firefly_ww_quest.var_748aaeaf64dfc687[i] = var_5b377d8f012f0b1;
  }

  level.firefly_ww_quest.var_1ccacaad7d794986 = spawnStruct();
  level.firefly_ww_quest.var_1ccacaad7d794986.sbl = utility::function_30dbabe3200518b("fww_v_sum_c", #targetname);
  level.firefly_ww_quest.var_1ccacaad7d794986.trigger = getnoentvolumearray("fww_sum_failsafe", #targetname)[0];
  level.firefly_ww_quest.var_d69e4eb311b10cc7 = getEntArray("wwq_clip", #targetname);

  foreach(clip in level.firefly_ww_quest.var_d69e4eb311b10cc7) {
    clip connectpaths();
    clip notsolid();
  }

  level.firefly_ww_quest.var_13f3df23852d9c5a = [];
  level.firefly_ww_quest.var_13f3df23852d9c5a[0] = utility::getStruct("fww_v_r_s1", "targetname");
  level.firefly_ww_quest.var_13f3df23852d9c5a[1] = utility::getStruct("fww_v_r_s2", "targetname");
  level.firefly_ww_quest.var_48048aed4574f572 = level.firefly_ww_quest.var_13f3df23852d9c5a[0].origin;
  level.firefly_ww_quest.var_1d5d2bed26821e5c = level.firefly_ww_quest.var_13f3df23852d9c5a[0].angles;
  var_b023ec842afe3dd6 = utility::getStructArray("fww_v_rs", "targetname");
  var_1d889a48d1b26017 = randomint(10);
  level.firefly_ww_quest.var_b023ec842afe3dd6 = arrayrandomize(var_b023ec842afe3dd6, var_1d889a48d1b26017);
  item_bundle = getscriptbundle(%"hash_7dedf5bcb43f68e7");
  spawnoptions = common_item::function_bc5ff2958b71a708(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  positioningdata = common_item::function_b4bee4333994e45a(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.angles);

  foreach(var_1fcaa9d65aab7c5 in level.firefly_ww_quest.var_b023ec842afe3dd6) {
    if(!common_item::items_isenabled()) {
      continue;
    }

    var_1fcaa9d65aab7c5.sbl = common_item::function_2352d25db9e97696(item_bundle, 1, positioningdata, spawnoptions);
    var_1fcaa9d65aab7c5.sbl function_7653c765b6c7b815();
  }

  level.firefly_ww_quest.var_bde645934ace0323[#"hash_fb0eee05f38579be"]["banterName"] = #"hash_fb0eee05f38579be";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_a21a7f363346300b"]["banterName"] = #"hash_a21a7f363346300b";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_a6076f47e020fc69"]["banterName"] = #"hash_a6076f47e020fc69";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_90eb90608de89d7d"]["banterName"] = #"hash_90eb90608de89d7d";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_3afa14262bf24405"]["banterName"] = #"hash_3afa14262bf24405";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_6ab9faf612440ca8"]["banterName"] = #"hash_6ab9faf612440ca8";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_86fdd551c833af59"]["banterName"] = #"hash_86fdd551c833af59";
  level.firefly_ww_quest.var_bde645934ace0323[#"hash_e3a088adc861cd25"]["banterName"] = #"hash_e3a088adc861cd25";
  level.firefly_ww_quest.var_47cc729e70a5601a = spawnStruct();
  level utility::flag_set("firefly_ww_quest_items_inited");
}

function private function_acf66c7bcfc4a400(item1, item2) {
  return isDefined(item1.script_int) && isDefined(item2.script_int) ? int(item1.script_int) < int(item2.script_int) : int(item1.script_noteworthy) < int(item2.script_noteworthy);
}

function private function_2fe825e40352d2b5(s_exfil) {
  if(!isDefined(level.firefly_ww_quest.steps)) {
    return;
  }

  foreach(step in level.firefly_ww_quest.steps) {
    step.b_skipped = 1;
  }

  level thread zm_quest::function_317ab028e5aff982();
  level zm_quest::quit_quest(#"firefly_ww_quest");
}

function private function_51f12524c830dd09() {
  self notify(#"hash_2d55c8678130930e");
  self endon(#"hash_2d55c8678130930e");
  level endon(#"game_ended");

  if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_10ac09cd1266e2e4")) {
    return;
  }

  var_f1fda4194b5323db = level.firefly_ww_quest.steps[level.firefly_ww_quest.var_7be076c9078045aa];
  level.firefly_ww_quest utility::function_adae3a467e19ce3("showing_failure_ui");

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    var_6f25a74d1bcf454 = level zm_quest::get_quest(#"firefly_pap_quest");
    var_6f25a74d1bcf454 utility::ent_flag_wait("zm_quest_completed");
    var_72ff9a1f8a0203db = var_f1fda4194b5323db.index > 2 && var_f1fda4194b5323db.index < 5 && !level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_ab_got");
    var_d547b9e0c1d783cc = !level.firefly_ww_quest.var_7beabd5eecea599c.var_619c74ef69fba3b0 && var_72ff9a1f8a0203db;

    if((level.wonder_veh.var_7493baa2cd62443 != 3 || !level utility::flag("doorbuy_farm_barn_bought")) && !level.firefly_ww_quest utility::ent_flag("is_sss_step") && !var_d547b9e0c1d783cc && !level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr") && (!level.firefly_ww_quest utility::ent_flag("is_craxi_step") || level.firefly_ww_quest.var_7beabd5eecea599c.progress < 1) && !level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag("is_sc_active")) {
      if(level.wonder_veh.var_7493baa2cd62443 != 3) {
        if(!level.firefly_ww_quest.var_7beabd5eecea599c.var_619c74ef69fba3b0 && !level.firefly_ww_quest.var_7beabd5eecea599c.var_6bbbc08c0181bd79) {
          level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2ed7a5ae2e02ce96");
          level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_f9d5c7ccbdfca64");
          level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2dc50dfee0272f9a");
          level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
          level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"setup_delivery");
          level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"grab_ab");
          level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2ed7a5ae2e02ce96");
          level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_f9d5c7ccbdfca64");
          level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2dc50dfee0272f9a");
          level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
          level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"setup_delivery");
          level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"grab_ab");
          level thread namespace_8d3fb147d606cf6::function_51f12524c830dd09();
        }

        while(level.wonder_veh.var_7493baa2cd62443 != 3) {
          wait 1;
        }

        level utility::flag_wait("upgraded_pluto_to_stage_" + 3);
        wait 1;
      }

      if(!level utility::flag("doorbuy_farm_barn_bought")) {
        var_28418cde11ed7c81 = [];

        for(i = 0; i < level.firefly_ww_quest.var_e327c4bd0a3ed3fd.size; i++) {
          var_28418cde11ed7c81[var_28418cde11ed7c81.size] = [level.firefly_ww_quest.var_e327c4bd0a3ed3fd[i], 90, undefined, undefined, undefined, level.firefly_ww_quest.var_e327c4bd0a3ed3fd[i]];
        }

        level thread zm_quest::update_guidance(var_28418cde11ed7c81, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2ed7a5ae2e02ce96");
        level utility::flag_wait("doorbuy_farm_barn_bought");
      }
    }
  }

  if(var_f1fda4194b5323db.ref == #"hash_f9d5c7ccbdfca64" || var_f1fda4194b5323db.ref == #"hash_2dc50dfee0272f9a" || level.firefly_ww_quest utility::ent_flag("is_sss_step")) {
    level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_clear("quest_guidance_updated");

    if(!level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_fixed")) {
      var_6f25a74d1bcf454 = level zm_quest::get_quest(#"firefly_pap_quest");
      var_6f25a74d1bcf454 utility::ent_flag_wait("zm_quest_completed");

      if(!level.firefly_ww_quest utility::ent_flag("player_saw_ab")) {
        var_5b26823cf1b5c5fc = [level.firefly_ww_quest.var_7beabd5eecea599c.mdl, undefined, undefined, undefined, undefined, level.firefly_ww_quest.var_7beabd5eecea599c.mdl];
        level thread zm_quest::update_guidance([var_5b26823cf1b5c5fc], level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_121dc0302eba80ec");
        level.firefly_ww_quest.var_7beabd5eecea599c.mdl zm_quest::function_124b24d6d500ae55(150, 1);
        level.firefly_ww_quest utility::ent_flag_set("player_saw_ab");
      }

      if(isDefined(level.europa) && isDefined(level.firefly_ww_quest.var_6c1394a72bab48af.sbl.origin) && !level.europa europa::is_activated()) {
        level utility::flag_wait("europa_assets_ready");
        var_159dec021a90303d = function_47c86977a18df38b(level.europa_unlock_ee.var_7c61a76d1c4dbd41, level.firefly_ww_quest.var_6c1394a72bab48af.sbl.origin);
        var_ae36cc7543517391 = [var_159dec021a90303d, 25, undefined, undefined, undefined, var_159dec021a90303d];
        var_fe0e62bba060478e = #"call_europa";
      } else {
        var_ae36cc7543517391 = [level.firefly_ww_quest.var_6c1394a72bab48af.sbl, 25, undefined, undefined, undefined, level.firefly_ww_quest.var_6c1394a72bab48af.sbl];
        var_fe0e62bba060478e = #"hash_f9d5c7ccbdfca64";
      }

      level thread zm_quest::update_guidance([var_ae36cc7543517391], level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_fe0e62bba060478e);
      level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_set("quest_guidance_updated");
    } else if(level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_active")) {
      level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
      level zm_quest::function_fb3af5600f6a9441(2, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");

      if(!function_618a4f63fe97cd0d()) {
        var_7be076c9078045aa = level zm_quest::function_878e500f7d327f32(level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
        var_7be076c9078045aa utility::waittill_any("zm_quest_step_tracker_showing", "splash_before_tracker_timeout");
      }

      var_ae36cc7543517391 = [level.firefly_ww_quest.var_f9f72736451013bb.origin];
      level thread zm_quest::update_guidance([var_ae36cc7543517391], level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
      level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_set("quest_guidance_updated");
      n_time_left = 60;
      var_d19ffa05935919ac = gettime();

      while(n_time_left > 0 && level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_active")) {
        var_7a41d658bacdab68 = utility::function_6f5d2e1f1ff70482(gettime() - var_d19ffa05935919ac);
        n_time_left = 60 - var_7a41d658bacdab68;
        level zm_quest::function_612a9ad0db22c29c(n_time_left * 1000, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
        wait 1;
      }
    } else {
      var_ae36cc7543517391 = [level.firefly_ww_quest.var_6c1394a72bab48af.sbl, 25, undefined, undefined, undefined, level.firefly_ww_quest.var_6c1394a72bab48af.sbl];
      level thread zm_quest::update_guidance([var_ae36cc7543517391], level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2dc50dfee0272f9a");
      level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_set("quest_guidance_updated");
    }

    return;
  }

  if(!level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_full") && (var_f1fda4194b5323db.ref == #"setup_delivery" || var_f1fda4194b5323db.ref == #"aether_energy_extraction" || level.firefly_ww_quest utility::ent_flag("is_craxi_step"))) {
    level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_clear("quest_guidance_updated");
    var_507c213135d26997 = 3 - level.firefly_ww_quest.var_7e1e72ff34455acc.progress;

    if(!level.firefly_ww_quest utility::ent_flag("is_craxi_step") || level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr")) {
      if(level zm_sat_firefly::function_24006873400b7a8() && level.firefly_ww_quest.var_7beabd5eecea599c.var_4fd310cd0b32030f && !level.firefly_ww_quest.var_7beabd5eecea599c.var_619c74ef69fba3b0 && (!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_ab_got") || level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr"))) {
        var_fe0e62bba060478e = #"grab_ab";
      } else {
        var_fe0e62bba060478e = level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr") ? #"aether_energy_extraction" : var_f1fda4194b5323db.ref;
      }
    } else if(!level zm_sat_firefly::function_24006873400b7a8()) {
      var_fe0e62bba060478e = #"crazy_taxi";
    } else if(level zm_sat_firefly::function_24006873400b7a8() && level.firefly_ww_quest.var_7beabd5eecea599c.var_4fd310cd0b32030f && !level.firefly_ww_quest.var_7beabd5eecea599c.var_619c74ef69fba3b0 && (!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_ab_got") || level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr"))) {
      var_fe0e62bba060478e = #"grab_ab";
    } else if(level.firefly_ww_quest.var_7beabd5eecea599c.progress < var_507c213135d26997) {
      var_fe0e62bba060478e = level.firefly_ww_quest.var_7beabd5eecea599c.progress < 1 ? #"setup_delivery" : #"hash_3367f7aa0ab01ca7";
    } else {
      var_fe0e62bba060478e = #"hash_cd2f167a0c99f2a6";
    }

    level.firefly_ww_quest.var_7beabd5eecea599c.var_fe0e62bba060478e = var_fe0e62bba060478e;

    if(!level.firefly_ww_quest.var_7beabd5eecea599c.var_619c74ef69fba3b0 && (!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_ab_got") || level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr"))) {
      var_5b26823cf1b5c5fc = [level.firefly_ww_quest.var_7beabd5eecea599c.mdl, undefined, undefined, undefined, undefined, level.firefly_ww_quest.var_7beabd5eecea599c.mdl];
      var_5b26823cf1b5c5fc = [var_5b26823cf1b5c5fc];
    } else {
      if(level.firefly_ww_quest.var_7beabd5eecea599c.progress < var_507c213135d26997) {
        var_5b26823cf1b5c5fc = [];

        foreach(var_a86c4524a6f74e84 in level.firefly_ww_quest.var_3c2b958988525c86) {
          if(var_a86c4524a6f74e84 utility::ent_flag("is_on_cooldown")) {
            continue;
          }

          Generator = function_f727edb1f17e9f25(var_a86c4524a6f74e84);

          if(!Generator utility::ent_flag("activated")) {
            continue;
          }

          var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [Generator, 150, undefined, undefined, undefined, Generator];
        }
      }

      if(level.firefly_ww_quest.var_7beabd5eecea599c.progress >= var_507c213135d26997 || level.firefly_ww_quest.var_7beabd5eecea599c.progress > 0 && var_5b26823cf1b5c5fc.size < 1) {
        var_5b26823cf1b5c5fc = [level.firefly_ww_quest.var_7e1e72ff34455acc.sbl, 75, undefined, undefined, undefined, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl];
        var_5b26823cf1b5c5fc = [var_5b26823cf1b5c5fc];
      } else if(var_5b26823cf1b5c5fc.size < 1) {
        var_fe0e62bba060478e = #"hash_26b4778edc93e87a";
      }
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_fe0e62bba060478e, 1);
    level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_set("quest_guidance_updated");
    return;
  }

  if(var_f1fda4194b5323db.ref != #"hash_2628b3662d042f0c" && var_f1fda4194b5323db.ref != #"hash_ab5d1400594ebb61" && (level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_full") || var_f1fda4194b5323db.ref == #"hash_5a5f57814888a3c4")) {
    var_5b26823cf1b5c5fc = [];

    foreach(var_777ace7c3446ac88 in level.firefly_ww_quest.var_748aaeaf64dfc687) {
      data = [var_777ace7c3446ac88, 150];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
    }

    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = [level.firefly_ww_quest.var_7e1e72ff34455acc.sbl, 75, undefined, undefined, undefined, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_5a5f57814888a3c4");
    return;
  }

  if(var_f1fda4194b5323db.ref == #"hash_2628b3662d042f0c" && !level.firefly_ww_quest utility::ent_flag("is_ww_picked_up")) {
    var_5b26823cf1b5c5fc = [level.firefly_ww_quest.var_7e1e72ff34455acc.sbl, 75, undefined, undefined, undefined, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl];
    var_5b26823cf1b5c5fc = [var_5b26823cf1b5c5fc];
    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2628b3662d042f0c");
    return;
  }

  if(level.firefly_ww_quest utility::ent_flag("is_ww_picked_up") && !level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag("is_sc_complete")) {
    var_5b26823cf1b5c5fc = [];
    var_eee91ca54d5f05a7 = [level.firefly_ww_quest.var_1ccacaad7d794986.origin, 0, 208];
    var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = var_eee91ca54d5f05a7;

    foreach(var_1fcaa9d65aab7c5 in level.firefly_ww_quest.var_b023ec842afe3dd6) {
      if(var_1fcaa9d65aab7c5.sbl utility::ent_flag("fireflyww_is_retrieved")) {
        continue;
      }

      if(!var_1fcaa9d65aab7c5.sbl utility::function_9f2c41c1dcc8c94("model", "ready")) {
        continue;
      }

      data = [var_1fcaa9d65aab7c5.sbl, undefined, undefined, undefined, undefined, var_1fcaa9d65aab7c5.sbl];
      var_5b26823cf1b5c5fc[var_5b26823cf1b5c5fc.size] = data;
    }

    level thread zm_quest::update_guidance(var_5b26823cf1b5c5fc, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    return;
  }

  if(level.firefly_ww_quest utility::ent_flag("is_ww_picked_up") && level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag("is_sc_complete")) {
    var_fe0e62bba060478e = level zm_sat_firefly::function_24006873400b7a8() ? #"complete" : #"hash_ab5d1400594ebb61";
    level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_fe0e62bba060478e);
    level zm_quest::function_fb3af5600f6a9441(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_fe0e62bba060478e);
    level thread zm_quest::update_guidance(undefined, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_fe0e62bba060478e);
  }
}

function private function_618a4f63fe97cd0d() {
  return game_utility::function_d68874417f3eea5c();
}

function private function_d02f207fbace53ba(radius, time, zone, event_name, var_392d8b2be6a2351b, var_433229a73fc98ea5 = 1200, var_f87d760f10a73375, var_df125048d0e44125 = 0, var_cf16460c5f637668, var_ef9c3997f9bd7592, var_2506340c1533b0e2, var_d39b3b01b149048d = self.origin) {
  self notify(#"hash_5a8ab6a21225d224");
  self endon(#"hash_5a8ab6a21225d224");
  level endon(#"game_ended");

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

  while(utility::ent_flag(var_f87d760f10a73375)) {
    var_c6457b9450c88863 = getplayersinradius(var_d39b3b01b149048d, var_433229a73fc98ea5);

    if(var_c6457b9450c88863.size > 0 && (!isDefined(var_e145557eae07e615) || var_e145557eae07e615.size != var_c6457b9450c88863.size)) {
      var_e145557eae07e615 = var_c6457b9450c88863;
      var_55b4820aa585b4f0 = var_e145557eae07e615.size * 5 + 10;
      var_a958b2f1050461c1 = var_cf16460c5f637668;
      var_a958b2f1050461c1 -= var_e145557eae07e615.size == 1 ? 2 : 0;
      var_a958b2f1050461c1 /= var_e145557eae07e615.size >= 4 ? 3.75 : var_e145557eae07e615.size;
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
        logstring("<dev string:x24>" + var_f87d760f10a73375 + "<dev string:x41>");

        waitframe();
        continue;
      }
    }

    var_fa6ce69c0e6a4a22 = arrayintersection(var_9e5ef79d94efc7eb, self.var_89948a2f26214de8);

    if(var_9e5ef79d94efc7eb.size >= var_55b4820aa585b4f0 && var_fa6ce69c0e6a4a22.size >= var_ef9c3997f9bd7592) {
      logstring("<dev string:x24>" + var_f87d760f10a73375 + "<dev string:x7a>" + var_55b4820aa585b4f0 + "<dev string:xb6>" + var_ef9c3997f9bd7592 + "<dev string:xb8>");

      waitframe();
      continue;
    }

    var_17701b6cda5a0d3a = function_b3988325430ce242("zombie_base");

    if(!isDefined(var_17701b6cda5a0d3a)) {
      logstring("<dev string:x24>" + var_f87d760f10a73375 + "<dev string:xbb>" + var_17701b6cda5a0d3a + "<dev string:xb8>");

      waitframe();
      continue;
    }

    var_33e3fae68ea718e3 = zone_spawner::function_20c574a6ba7cc5c6(zone.zone_name, var_17701b6cda5a0d3a);
    var_33e3fae68ea718e3 = utility::get_array_of_closest(var_d39b3b01b149048d, var_33e3fae68ea718e3, undefined, undefined, var_392d8b2be6a2351b);
    var_a650a0c6e936d32e = zone_spawner::function_20c574a6ba7cc5c6(getarraykeys(zone.var_c96b1c3cfbbd6aac), var_17701b6cda5a0d3a);
    var_a650a0c6e936d32e = utility::get_array_of_closest(var_d39b3b01b149048d, var_a650a0c6e936d32e, undefined, undefined, var_392d8b2be6a2351b);

    if(!var_1669aec371992be8) {
      var_1669aec371992be8 = 1;
      spawners = var_33e3fae68ea718e3.size > 0 ? var_33e3fae68ea718e3 : var_a650a0c6e936d32e;
    } else {
      spawners = utility::percent_chance(80) ? var_33e3fae68ea718e3 : var_a650a0c6e936d32e;
    }

    if(!isDefined(spawners) || spawners.size <= 0) {
      logstring("<dev string:x24>" + var_f87d760f10a73375 + "<dev string:xe3>");

      waitframe();
      continue;
    }

    var_de48a45b1c40e0e4 = utility::array_random(spawners);
    thread function_fcc576ce75ae207c(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, event_name, var_ffbf0943ef41f5cd);
    var_5818b14097fe1399 = utility::function_6f5d2e1f1ff70482(gettime());
  }

  callback::remove(#"on_ai_killed", &function_a8219108040d8468, self);

  if(!level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    powerups::function_b3ef1ccbc3c4bbbb(1);
  }

  points::function_2b4273c6ce33f6eb();

  if(var_2506340c1533b0e2) {
    return;
  }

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

  foreach(ai in ais) {
    if(!zm_utility::function_b93288512cab9b8c(ai)) {
      continue;
    }

    ai thread function_50ad2aedd39077e5();
  }

  self.var_89948a2f26214de8 = undefined;
}

function private function_fcc576ce75ae207c(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, event_name, var_ffbf0943ef41f5cd) {
  level endon(#"game_ended");
  zombie = agent_manager::spawn_agent(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4.origin, (0, 0, 0), "team_two_hundred");

  if(isDefined(zombie)) {
    zombie.var_8986d0eef2b93060 = zombie.kiastring;
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("sprint" == "super_sprint" || "sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "sprint" == "sprint" ? "run" : "sprint", event_name, 6);
    zombie zombie_utils::function_b9f07a39b299f9d6(var_ffbf0943ef41f5cd);
    zombie val::set(event_name, "ignore_cleanup", 1);
    zombie.var_772c1d46c61305f8 = 1;
    zombie.ignore_enemy_count = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.no_powerups = 1;
    zombie.var_15598d8e493afe88 = 1;
    self.var_89948a2f26214de8[self.var_89948a2f26214de8.size] = zombie;
    zombie zone_spawner::function_ce10e453e7f7bb8e(var_de48a45b1c40e0e4);
  }
}

function private function_50ad2aedd39077e5() {
  level endon(#"game_ended");
  self endon(#"death");
  wait randomfloatrange(1, 1.25);
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  zombie_stun::stun_ai(100);
  self playsoundevent(%"sndevent_ai_papdeath_start");

  if(self tagexists("j_spine4")) {
    self.var_6cd99d11f4ac6027 = playFXOnTag(level._effect["zombie_impact"], self, "j_spine4");
  }

  wait randomfloatrange(0.5, 1);

  if(isalive(self) && self tagexists("j_spine4")) {
    self playsoundevent(%"sndevent_ai_papdeath_explode");
    self.var_6cd99d11f4ac6027 = stopFXOnTag(level._effect["zombie_impact"], self, "j_spine4");
    self.var_8b88f4ee09048bdd = playFXOnTag(level._effect["zombie_impact_blood"], self, "j_spine4");
  }

  wait 0.25;

  if(isalive(self) && !self.magic_bullet_shield && !val::get("damageshield")) {
    self kill();
  }
}

function private function_a8219108040d8468(sparams, var_cd6fe84ede3ba4ae) {
  var_cd6fe84ede3ba4ae.var_89948a2f26214de8 = utility::array_removedead_or_dying(var_cd6fe84ede3ba4ae.var_89948a2f26214de8);
}

function private function_f8c6a4e681e1b609(var_fe6c867545324e40, distance, func, ...) {
  self endon(#"stop_delay_thread");
  self endon(#"death_or_disconnect");
  var_750b43408cd73917 = isvector(var_fe6c867545324e40) ? var_fe6c867545324e40 : var_fe6c867545324e40.origin;
  var_8106f5c3abefbda2 = 0;

  while(!var_8106f5c3abefbda2) {
    foreach(player in level.players) {
      var_82fc813f395da0e9 = distancesquared(var_750b43408cd73917, player.origin);
      var_8106f5c3abefbda2 = var_82fc813f395da0e9 < squared(distance);

      if(var_8106f5c3abefbda2) {
        break;
      }
    }

    wait 0.1;
  }

  self thread[[func]](flat_args(vararg, varargcount));
}

function function_7544b009dd330759(var_bbce2afe8677eae9, var_40e9094b1574bf98, var_85eec463724acbc9) {
  if(overlord::function_dce0a14273dfa0a8() || level utility::flag("overlord_paused") || level utility::flag("player_banter_playing") || !var_bbce2afe8677eae9 || var_85eec463724acbc9) {
    return;
  }

  if(isvector(var_40e9094b1574bf98)) {
    player = getplayersinradius(var_40e9094b1574bf98, 500, undefined, 1)[0];
  } else if(isalive(var_40e9094b1574bf98) && isPlayer(var_40e9094b1574bf98)) {
    player = var_40e9094b1574bf98;
  } else {
    return;
  }

  level overlord::function_724ca7b94bf1fb66(1);
  soundtype = var_bbce2afe8677eae9 == 0 ? #"bc_flavor_player_negative" : var_bbce2afe8677eae9 == 1 ? #"bc_flavor_player_positive" : #"hash_5212ed7ec42f115a";
  level battlechatter_mp::trysaylocalsound(player, soundtype);
  level utility::delaythread(1, &overlord::function_724ca7b94bf1fb66, 0);
  var_85eec463724acbc9 = 1;
}

function private function_a6c039ae8e3916dd(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_51f12524c830dd09();
  }

  level callback::remove("on_exfil_start", &function_2fe825e40352d2b5);
  level callback::add("on_exfil_start", &function_2fe825e40352d2b5);

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_1b7dde180d11822f) {
    level.firefly_ww_quest.var_47cc729e70a5601a.var_1b7dde180d11822f = 1;
    level thread function_f8c6a4e681e1b609(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, 250, &function_7544b009dd330759, 2, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin);
  }
}

function private function_32a49f98f1839d9e(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped && !var_97787b06ac7d7c0f && !level.firefly_ww_quest.var_3d3007c934f2a34) {
    var_27729b5034168c47 = getEntArray("farm_barn_db", #targetname);

    foreach(door in var_27729b5034168c47) {
      door thread doorbuy::doorbuy_used(undefined, undefined, 1);
    }
  }
}

function private function_a78eb023f8c4c11c(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f || level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_6a8e54128250cf6d") || self.var_340e733ebf2ff06d && self.completed) {
    if(!level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_fixed")) {
      function_f9c8afe21502a40(undefined);
    }

    return;
  }

  level thread function_51f12524c830dd09();

  if(!level.firefly_ww_quest.var_ef04a35e7eaf8a53.interact) {
    level.firefly_ww_quest.var_ef04a35e7eaf8a53.interact = zm_quest::function_91f9590e98d57ff6(level.firefly_ww_quest.var_ef04a35e7eaf8a53.mdl.origin + (0, 0, 45), &function_12111988e2f81a9, &function_8b5df25d6c2e676f);
  }

  level callback::remove(#"europa_activated", &function_4e07d97648d75a2b);
  level callback::add(#"europa_activated", &function_4e07d97648d75a2b);
  level callback::remove(#"hash_37755561c52ab458", &function_c92bb4dc32f9c462);
  level callback::add(#"hash_37755561c52ab458", &function_c92bb4dc32f9c462);
  level utility::callsharedfunc(#"europa", #"hash_28df9ffe0637327e", "firefly_ww_quest_security_terminal", level.firefly_ww_quest.var_6c1394a72bab48af.sbl, undefined, 128, undefined, 1, 0, undefined, &function_f9c8afe21502a40);
  level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_wait("is_fixed");

  if(level.firefly_ww_quest.var_ef04a35e7eaf8a53.interact) {
    level.firefly_ww_quest.var_ef04a35e7eaf8a53.interact freescriptable();
  }

  level.firefly_ww_quest thread namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47(#"hash_fb0eee05f38579be", -1);
  level callback::remove(#"europa_activated", &function_4e07d97648d75a2b);
  level callback::remove(#"hash_37755561c52ab458", &function_c92bb4dc32f9c462);
}

function private function_12111988e2f81a9(player) {
  if(!isalive(player) || player.interactions_disabled || level.firefly_ww_quest.var_47cc729e70a5601a.var_fe2f5ab18c2398c0) {
    return;
  }

  level thread function_7544b009dd330759(2, player, level.firefly_ww_quest.var_47cc729e70a5601a.var_fe2f5ab18c2398c0);
}

function private function_8b5df25d6c2e676f(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_4e07d97648d75a2b(sparams) {
  level thread function_51f12524c830dd09();
}

function private function_c92bb4dc32f9c462(sparams) {
  level thread function_51f12524c830dd09();
}

function private function_f9c8afe21502a40(sparams) {
  level.firefly_ww_quest.var_6c1394a72bab48af.sbl utility::function_7c10ea82c1e305b8("base", "can_use");
  level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_set("is_fixed");
  utility::callsharedfunc(#"europa", #"hash_3ac6bb166921f4af", "firefly_ww_quest_security_terminal");
}

function private function_48583a540e1f7e6d(b_skipped, var_97787b06ac7d7c0f) {
  if(!level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_fixed")) {
    function_f9c8afe21502a40(undefined);
    level callback::remove(#"europa_activated", &function_4e07d97648d75a2b);
    level callback::remove(#"hash_37755561c52ab458", &function_c92bb4dc32f9c462);
  }

  if(self.var_340e733ebf2ff06d && self.completed) {
    return;
  }

  if(b_skipped || var_97787b06ac7d7c0f || level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_6a8e54128250cf6d") || level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_successful")) {
    return;
  }

  level thread function_51f12524c830dd09();
  level.firefly_ww_quest.var_6c1394a72bab48af utility::function_adae3a467e19ce3("is_on_cooldown");
  level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_wait("is_active");
}

function private function_81190209e33147f3(player) {
  if(!isDefined(self.sbl) || !isDefined(player) || player.interactions_disabled) {
    return;
  }

  if(!level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_fixed")) {
    return;
  }

  if(self.var_a7754bc017e65d98 utility::ent_flag("is_successful") || self.var_a7754bc017e65d98 utility::ent_flag("is_active") || self.var_a7754bc017e65d98 utility::ent_flag("is_on_cooldown")) {
    return;
  }

  thread function_ef663847d36f2545(player);

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_c76a9b6a04d50dfd) {
    level thread function_7544b009dd330759(1, player, level.firefly_ww_quest.var_47cc729e70a5601a.var_c76a9b6a04d50dfd);
  }
}

function private function_444e1dc004601f3f(interact, player) {
  if(interact.var_a7754bc017e65d98 utility::ent_flag("is_on_cooldown")) {
    return {
      #string: &"shared_hintstrings/trap_cooldown_hint", #type: "HINT_NOBUTTON"};
  }

  if(!level zm_sat_firefly::function_24006873400b7a8() || interact.var_a7754bc017e65d98 utility::ent_flag("is_successful")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"shared_hintstrings/hint_activate", #type: "HINT_NOICON"};
}

function private function_ef663847d36f2545(activator) {
  level endon(#"game_ended");
  self.sbl utility::function_32b24db3127bff40("base", "cannot_use");
  self.var_a7754bc017e65d98 utility::ent_flag_set("is_active");

  if(!isDefined(level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec)) {
    level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec = utility::spawn_model("tag_origin", level.firefly_ww_quest.var_f9f72736451013bb.origin + (0, 0, 10), level.firefly_ww_quest.var_f9f72736451013bb.angles);
  }

  var_a74326164f8c8c8b = vectortoangles(vectorNormalize(level.firefly_ww_quest.var_f9f72736451013bb.origin - level.firefly_ww_quest.var_adb8bdf91749de3.origin));

  if(!isDefined(level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec)) {
    level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec = utility::spawn_model("tag_origin", level.firefly_ww_quest.var_adb8bdf91749de3.origin, var_a74326164f8c8c8b);
  }

  self.var_a7754bc017e65d98 utility::ent_flag_clear("quest_guidance_updated");
  level.firefly_ww_quest utility::ent_flag_wait("is_sss_step");
  playFXOnTag(level._effect["bio_scan"], level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec, "tag_origin");
  playFXOnTag(level._effect["bio_scan_circle"], level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec, "tag_origin");
  level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec playSound(#"evt_wwq_security_scan_start");
  level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec playLoopSound(#"hash_bd0c7af7a2ab74a6");
  level thread function_51f12524c830dd09();
  self.var_a7754bc017e65d98 utility::ent_flag_wait("quest_guidance_updated");
  var_365221307520b549 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.firefly_ww_quest.var_f9f72736451013bb.origin));
  self.var_a7754bc017e65d98 thread function_d02f207fbace53ba(450, 60, var_365221307520b549, "ss_event", 1000, undefined, "is_active", undefined, 3.75, 12, undefined, self.sbl.origin);
  level zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
  var_a61da3b8290021b0 = 0;
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());
  progress = 0;

  while(true) {
    wait 0.5;
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
    var_cb0209b713fe3e13 = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;

    if(var_cb0209b713fe3e13 > 60) {
      break;
    }

    if(progress >= 100) {
      break;
    }

    agent = undefined;
    var_9764a587d92077ea = getplayersandaiarrayinradius(level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec.origin, 50);

    if(var_9764a587d92077ea.size > 1) {
      var_8eb31d15423ae31a = 0;

      if(var_9764a587d92077ea.size == 2 && level.europa && level.europa europa::is_activated()) {
        var_bef89789cd63e5cf = 0;
        var_8c01ca543439fb3e = 0;

        foreach(ent in var_9764a587d92077ea) {
          if(ent == level.europa) {
            var_bef89789cd63e5cf = 1;
          }

          if(ent == activator) {
            var_8c01ca543439fb3e = 1;
            agent = ent;
          }
        }

        var_8eb31d15423ae31a = var_bef89789cd63e5cf && var_8c01ca543439fb3e;
      }

      if(!var_8eb31d15423ae31a) {
        if(!var_a61da3b8290021b0) {
          var_a61da3b8290021b0 = 1;
          level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec playLoopSound(#"evt_wwq_security_scan_lp_alarm");
        }

        continue;
      }
    } else if(var_9764a587d92077ea.size < 1) {
      if(!var_a61da3b8290021b0) {
        var_a61da3b8290021b0 = 1;
        level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec playLoopSound(#"evt_wwq_security_scan_lp_alarm");
      }

      if(!isDefined(var_34799441b260a00a)) {
        var_34799441b260a00a = utility::function_6f5d2e1f1ff70482(gettime());
      }

      var_f79c409a3b70c83f = utility::function_6f5d2e1f1ff70482(gettime()) - var_34799441b260a00a;

      if(var_f79c409a3b70c83f > 5) {
        break;
      }

      continue;
    }

    if(!isDefined(agent)) {
      agent = var_9764a587d92077ea[0];
    }

    if(!isalive(agent)) {
      continue;
    }

    if(!isPlayer(agent)) {
      if(!(isDefined(agent.aicategory) && isDefined(agent.health) && isDefined(agent.maxhealth)) || agent.type != "zombie" || !zm_utility::function_b93288512cab9b8c(agent)) {
        continue;
      }

      continue;
    }

    if(activator != agent) {
      continue;
    }

    if(agent.var_e39ecdb6e8092826) {
      continue;
    }

    if(agent utility::ent_flag("aether_shroud_in_use")) {
      continue;
    }

    if(player::isinlaststand(agent)) {
      continue;
    }

    if(agent killstreak_utility::function_a5054fd7c6a8fbf8()) {
      var_359cad62d73f79e5 = agent killstreak_utility::function_9215693d851efb5();
      var_f485422f78ea700e = 0;

      foreach(killstreak in var_359cad62d73f79e5) {
        if(isstring(killstreak.streakname) && killstreak.streakname == "sentry_gun") {
          var_f485422f78ea700e = 1;
          break;
        }
      }

      if(!var_f485422f78ea700e) {
        continue;
      }
    }

    if(var_a61da3b8290021b0) {
      var_a61da3b8290021b0 = 0;
      level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec stoploopsound();
      level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec playSound(#"hash_a3a34802b34b0bdd");
    }

    var_34799441b260a00a = undefined;
    progress += 2.5;
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
  }

  if(var_a61da3b8290021b0) {
    var_a61da3b8290021b0 = 0;
    level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec stoploopsound();
  }

  stopFXOnTag(level._effect["bio_scan_circle"], level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec, "tag_origin");
  killfxontag(level._effect["bio_scan"], level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec, "tag_origin");
  level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec stoploopsound();
  level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec playSound(#"hash_a87c8eda039a1a52");

  if(progress < 100) {
    if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_d6b892188fe06c2c) {
      level thread function_7544b009dd330759(0, activator, level.firefly_ww_quest.var_47cc729e70a5601a.var_d6b892188fe06c2c);
    }

    level zm_quest::function_fb3af5600f6a9441(3, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
    level zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
    level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
    self.sbl utility::function_32b24db3127bff40("base", "cooldown");
    self.var_a7754bc017e65d98 utility::ent_flag_set("is_on_cooldown");
    self.var_a7754bc017e65d98 utility::ent_flag_clear("is_active");
    level waittill(#"on_round_end");
    self.var_a7754bc017e65d98 utility::ent_flag_clear("is_on_cooldown");
    self.sbl utility::function_32b24db3127bff40("base", "can_use");
    return;
  }

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_55de16b04902ec3d) {
    level thread function_7544b009dd330759(1, activator, level.firefly_ww_quest.var_47cc729e70a5601a.var_55de16b04902ec3d);
  }

  level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_4bc27163c1adcce0");
  level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_set("is_successful");
  level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag_clear("is_active");
  level.firefly_ww_quest.var_f9f72736451013bb.var_4e4825467e40e8ec delete();
  level.firefly_ww_quest.var_adb8bdf91749de3.var_4e4825467e40e8ec delete();
}

function private function_74cf35cb8c233f73(b_skipped, var_97787b06ac7d7c0f) {
  var_76865511e11784d = zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"hash_2dc50dfee0272f9a");

  if(var_97787b06ac7d7c0f || b_skipped || var_76865511e11784d.b_skipped || level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_6a8e54128250cf6d")) {
    return;
  }

  level.firefly_ww_quest utility::ent_flag_set("is_sss_step");
  level.firefly_ww_quest.var_6c1394a72bab48af utility::function_adae3a467e19ce3("is_active");

  if(!level.firefly_ww_quest.var_6c1394a72bab48af utility::ent_flag("is_successful")) {
    level.firefly_ww_quest utility::ent_flag_clear("is_sss_step");
    var_34d2a9ff045eee54 = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"hash_2dc50dfee0272f9a");
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_ww_quest", var_34d2a9ff045eee54.ref);
    level waittill(#"never");
  }
}

function private function_24096dec67918b3d(b_skipped, var_97787b06ac7d7c0f) {
  level.firefly_ww_quest utility::ent_flag_clear("is_sss_step");
  level utility::flag_wait("firefly_ww_quest_items_inited");

  foreach(clip in level.firefly_ww_quest.var_472676df8b3d0265) {
    clip connectpaths();
    clip notsolid();
  }

  if(level.firefly_ww_quest.var_ef04a35e7eaf8a53.b_opened) {
    return;
  }

  level zm_quest::function_4eefe6de31f5ddab(#"firefly_ww_quest", #"hash_6a8e54128250cf6d", 1);
  level.firefly_ww_quest.var_ef04a35e7eaf8a53.mdl utility::function_32b24db3127bff40("move", "slide_move");
  wait 2;
  level.firefly_ww_quest.var_ef04a35e7eaf8a53.b_opened = 1;

  if(isDefined(level.firefly_ww_quest.var_7beabd5eecea599c.mdl)) {
    level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("base", "can_use");
    level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("ping", "idle");
  }

  level.firefly_ww_quest.var_6c1394a72bab48af.sbl utility::function_32b24db3127bff40("base", "off");
  level.firefly_ww_quest.var_6c1394a72bab48af.sbl utility::function_32b24db3127bff40("ping", "off");
}

function private function_5f27d14e40573b40(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("initial_player_spawned");
  level.var_576445c1b2f1d271["override_jumppad_watchEnter"] = &function_59d0caa02a782f49;
  level utility::flag_set("pause_tessie_task_wwq");

  if(isDefined(level.var_8cff5e93e7f5e8) && (level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_292de6481f568fc8" || level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"hash_118650abf6b05f4f")) {
    level val::set("task_wwq", "task_logic_activate", 0);
  }

  var_76865511e11784d = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"hash_2dc50dfee0272f9a");

  if(!self.var_340e733ebf2ff06d && (b_skipped || var_97787b06ac7d7c0f || var_76865511e11784d.b_skipped) && !isDefined(level.firefly_ww_quest.var_7beabd5eecea599c.player)) {
    var_3641fe418dfb41b1 = (b_skipped || var_76865511e11784d.b_skipped) && !var_97787b06ac7d7c0f;

    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_3d7c184087b6eb74") || var_3641fe418dfb41b1) {
      level.firefly_ww_quest.var_7beabd5eecea599c.interact thread function_7f1bb8213817a93(level.players[0]);
    }

    level utility::flag_set("pause_tessie_task_wwq");
  }

  var_921f51e781ffd11c = level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_13991ec3739582b3");

  if(zm_save::function_fcccc3d2a616b1c7() && isDefined(var_921f51e781ffd11c) && var_921f51e781ffd11c != 3) {
    level.firefly_ww_quest.var_7e1e72ff34455acc.progress = var_921f51e781ffd11c;
    level.firefly_ww_quest.var_7e1e72ff34455acc thread function_f2a75b82f5feaa8f(1);
  }

  if(!isDefined(level.firefly_ww_quest.var_7e1e72ff34455acc.progress)) {
    level.firefly_ww_quest.var_7e1e72ff34455acc.progress = 0;
  }

  if(!self.var_340e733ebf2ff06d) {
    level thread function_51f12524c830dd09();
    level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_wait("is_ab_got");
    level.var_7a9189a1c01f00be utility::ent_flag_clear("block_update_guidance");

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      Generator setscriptablepartstate("usable", "usable");
    }

    level.var_cbe0c7aecbbd5064 = &function_1db384113f484478;
    level.var_ef98efe43679ef7a = &function_d5e6f8e16932423c;
    level callback::add(#"player_spawned", &function_ec5d1703d5fc69dd);
  } else if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr") && level utility::flag("doorbuy_farm_barn_bought") && level zm_sat_firefly::function_24006873400b7a8() && !level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_full")) {
    level thread function_51f12524c830dd09();
  }

  if(!self.var_340e733ebf2ff06d && b_skipped && !level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76) {
    var_8994ad0f77d2af0c = !isDefined(level.firefly_ww_quest.var_7beabd5eecea599c.progress) || level.firefly_ww_quest.var_7beabd5eecea599c.progress == 0;
    level.firefly_ww_quest.var_7beabd5eecea599c.progress = var_8994ad0f77d2af0c ? level.firefly_ww_quest.var_7beabd5eecea599c.progress + 1 : 1;
    level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76 = 1;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76) {
    return;
  }

  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_wait("is_extr");
}

function private function_59d0caa02a782f49(var_9f3cac99ec5eeae9, ent) {
  if(!isalive(ent) || !isPlayer(ent) || level.firefly_ww_quest.var_7beabd5eecea599c.player != ent || !level.firefly_ww_quest.var_7beabd5eecea599c.mdl) {
    return;
  }

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_98afcd3e889c999c) {
    level thread function_7544b009dd330759(0, ent, level.firefly_ww_quest.var_47cc729e70a5601a.var_98afcd3e889c999c);
  }

  ent thread function_de7abb58d0a1293(level.firefly_ww_quest.var_7beabd5eecea599c, "drop_canister_check");
}

function private function_5207d742dc82a5df(interact, player) {
  if(!isDefined(player) || level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_9f2c41c1dcc8c94("base", "cannot_use") || weap_manglercannon::is_mangler_cannon(player getcurrentweapon()) || player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #string: &"zm_t10_garnet/interaction_carry_on", #type: "HINT_NOICON"};
}

function private function_7f1bb8213817a93(player) {
  level endon(#"game_ended");

  if(!isDefined(self.mdl) || !isDefined(player) || weap_manglercannon::is_mangler_cannon(player getcurrentweapon()) || player.interactions_disabled) {
    return;
  }

  if(self.var_a7754bc017e65d98 utility::ent_flag("is_ab_got")) {
    return;
  }

  if(self.var_a7754bc017e65d98 utility::ent_flag("is_in_aed")) {
    if(self.var_a7754bc017e65d98 utility::ent_flag("is_extr")) {
      return;
    }

    self.var_a7754bc017e65d98.var_a793391979fbfb8a = 1;
    self.var_a7754bc017e65d98 utility::ent_flag_clear("is_in_aed");
    self.var_a7754bc017e65d98.var_63fcc9bb6c678138 = undefined;
  }

  level zm_quest::function_4eefe6de31f5ddab(#"firefly_ww_quest", #"hash_3d7c184087b6eb74", 1);
  self.var_a7754bc017e65d98.var_6bbbc08c0181bd79 = self.var_a7754bc017e65d98.var_619c74ef69fba3b0;
  self.var_a7754bc017e65d98.mdl utility::function_32b24db3127bff40("base", "cannot_use");
  self.var_a7754bc017e65d98.mdl utility::function_32b24db3127bff40("pickup", "picked_up");
  self.var_a7754bc017e65d98.mdl getlinkedscriptableinstance() calloutmarkerping::function_608710c894185549();
  level callback::remove(#"player_vehicle_exit", &function_ffd450bab3725dce);
  level callback::add(#"player_vehicle_enter", &function_41b9616d74df7ada);
  self.var_a7754bc017e65d98.var_bd95b18b61a76411 = 0;
  self.var_a7754bc017e65d98.var_619c74ef69fba3b0 = 0;
  self.var_a7754bc017e65d98.mdl unlink();
  self.var_a7754bc017e65d98.var_2727ac550b8edcf3 = undefined;
  self.var_a7754bc017e65d98.var_4fd310cd0b32030f = 0;
  self.var_a7754bc017e65d98 notify(#"is_ab_got");
  self.var_a7754bc017e65d98 utility::ent_flag_set("is_ab_got");

  if(!isDefined(self.var_a7754bc017e65d98.progress)) {
    self.var_a7754bc017e65d98.progress = 0;
  }

  self.var_a7754bc017e65d98.player = player;
  self.var_a7754bc017e65d98.var_a8c2787e86f31fcd = undefined;

  if(self.var_a7754bc017e65d98.var_a793391979fbfb8a || self.var_a7754bc017e65d98 utility::ent_flag("is_in_aed")) {
    if(level.firefly_ww_quest utility::ent_flag("is_craxi_step")) {
      level thread function_51f12524c830dd09();
    }
  } else if(self.var_a7754bc017e65d98.progress < 1 || level.firefly_ww_quest utility::ent_flag("is_craxi_step")) {
    level thread function_51f12524c830dd09();
  }

  self.var_a7754bc017e65d98.var_a793391979fbfb8a = 0;
  self.var_a7754bc017e65d98.var_6bbbc08c0181bd79 = 0;
  level zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"canister_2", 1, undefined, player);
  level zm_quest::function_55fa563df88a2834(#"misc", #"canister_2", 1, player);
  self.mdl notsolid();
  self.mdl linkTo(player, "j_spine4", (-16, 9, 6), (114, 5, 0));
  var_a7363c4b6db881c = ["sprint", "remote_killstreaks", "crouch", "prone"];
  player.var_ff2e0673e13ac2ee = 1;
  player val::set_array("carry_on_canister", var_a7363c4b6db881c, 0);

  if(self.var_a7754bc017e65d98.progress > 0) {
    playfxontagforclients(level._effect["aether_canister_cam_vfx"], player, "j_head", player);
    player setscriptablepartstate("firefly_canister_hold_audio", "on");
    var_5e1c75975eb34ec4 = self.var_a7754bc017e65d98.progress < 3 ? #"hash_a21a7f363346300b" : #"hash_a6076f47e020fc69";
    level.firefly_ww_quest thread namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47(var_5e1c75975eb34ec4, -1, player);
  } else {
    level.firefly_ww_quest thread namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47(#"hash_90eb90608de89d7d", -1, player);
  }

  player setclientomnvar("ui_hud_carried_item_index", 6);
  player setclientomnvar("ui_hud_carried_item_count", 1);
  player thread function_de12b01ac45a3e0e(self.var_a7754bc017e65d98);
  player thread function_4863b57bd3a4454d(self.var_a7754bc017e65d98);
}

function private function_de12b01ac45a3e0e(var_7beabd5eecea599c) {
  level endon(#"game_ended");
  level.firefly_ww_quest endon(#"hash_297ff11c69a33cca");
  level endon(#"hash_d17e746858cf1488");
  var_7beabd5eecea599c endon(#"is_ab_got");
  self endon(#"death_or_disconnect");

  while(true) {
    if(self getcamerathirdperson()) {
      var_7beabd5eecea599c.mdl showtoplayer(self);
    } else {
      var_7beabd5eecea599c.mdl hidefromplayer(self);
    }

    wait 0.1;
  }
}

function private function_41b9616d74df7ada(params) {
  if(!params.vehicle.var_b6a3f46ec4332fd8) {
    return;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c.player != self) {
    return;
  }

  if(level.wonder_veh.tedd && !level.wonder_veh.tedd.var_b6f6811f0d9fa263) {
    level.wonder_veh.tedd.var_b6f6811f0d9fa263 = 1;
    level.wonder_veh thread utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_6ae4afed220bcaab", 1);
  }

  var_acd89814a4379b6e = spawnStruct();
  var_acd89814a4379b6e.var_29739c6fec03ea5a = level.wonder_veh gettagorigin("tag_aether_cannister");
  var_acd89814a4379b6e.var_d031766fa9c6574c = level.wonder_veh gettagangles("tag_aether_cannister");
  var_acd89814a4379b6e.drop_type = "placed_in_vehicle";
  thread function_de7abb58d0a1293(level.firefly_ww_quest.var_7beabd5eecea599c, "player_enter_vehicle", var_acd89814a4379b6e);
  level callback::remove(#"player_vehicle_exit", &function_ffd450bab3725dce);
  level callback::add(#"player_vehicle_exit", &function_ffd450bab3725dce);
}

function private function_ffd450bab3725dce(params) {
  if(!params.vehicle.var_b6a3f46ec4332fd8) {
    return;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c.var_4fd310cd0b32030f) {
    return;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_ab_got") || level.firefly_ww_quest.var_7beabd5eecea599c.var_2727ac550b8edcf3 != self) {
    return;
  }

  if(params.specialexit == "_to_roof") {
    return;
  }

  level.firefly_ww_quest.var_7beabd5eecea599c.interact thread function_7f1bb8213817a93(self);
}

function private function_4863b57bd3a4454d(var_7beabd5eecea599c) {
  level endon(#"game_ended");
  level endon(#"hash_d17e746858cf1488");
  var_7beabd5eecea599c endon(#"is_ab_got");
  self notifyonplayercommand("drop_canister_check", "+stance");
  self notifyonplayercommand("drop_canister_check", "+prone");
  self notifyonplayercommand("drop_canister_check", "+movedown");

  while(true) {
    result = utility::waittill_any_return("death_or_disconnect", "playing_game_over_scene", "last_stand_enter", "drop_canister_check", "active_roll_begin", "progressing_bear_attack_quest", "progressing_dmps_ee");

    if(result == "death_or_disconnect" || result == "playing_game_over_scene" || !isalive(self) || result == "last_stand_enter" || result == "active_roll_begin" || result == "progressing_bear_attack_quest" || result == "progressing_dmps_ee") {
      break;
    }

    if(self isonascender() || !self isonground() || self isonladder() || self isjumping() || self ishighjumping()) {
      continue;
    }

    break;
  }

  thread function_de7abb58d0a1293(var_7beabd5eecea599c, result);
}

function private function_de7abb58d0a1293(var_7beabd5eecea599c, result, var_acd89814a4379b6e = spawnStruct()) {
  level endon(#"game_ended");
  var_7beabd5eecea599c.mdl endon(#"death");

  if(isDefined(self)) {
    val::reset("carry_on_canister", "crouch");
    val::reset("carry_on_canister", "prone");
  }

  foreach(player in level.players) {
    if(isDefined(player)) {
      var_7beabd5eecea599c.mdl showtoplayer(player);
    }
  }

  level callback::remove(#"player_vehicle_enter", &function_41b9616d74df7ada);

  if(result == "death_or_disconnect" || result == "playing_game_over_scene") {
    if(result == "playing_game_over_scene") {
      var_7beabd5eecea599c.mdl hide();
    } else if(var_7beabd5eecea599c.var_bd95b18b61a76411) {
      vehicle = level.wonder_veh;
    }
  } else if(isalive(self)) {
    if(isPlayer(self)) {
      level zm_quest::function_b57dfe9625966b0b(#"misc", 0, #"canister_2", 0, undefined, self);
    }

    self notifyonplayercommandremove("drop_canister_check", "+stance");
    self notifyonplayercommandremove("drop_canister_check", "+prone");
    self notifyonplayercommandremove("drop_canister_check", "+movedown");

    if(var_7beabd5eecea599c.progress > 0) {
      self setscriptablepartstate("firefly_canister_hold_audio", "off_playsound");
      stopFXOnTag(level._effect["aether_canister_cam_vfx"], self, "j_head");
    }

    val::reset_all("carry_on_canister");
    self.var_ff2e0673e13ac2ee = 0;
    self setclientomnvar("ui_hud_carried_item_index", 6);
    self setclientomnvar("ui_hud_carried_item_count", 0);

    if(result == "player_enter_vehicle") {
      vehicle = level.wonder_veh;
      var_7beabd5eecea599c.var_bd95b18b61a76411 = 1;
      var_7beabd5eecea599c.var_2727ac550b8edcf3 = self;
    } else {
      vehicle = function_ff53b2caf72c2bea();
    }
  }

  var_7beabd5eecea599c.player = undefined;
  var_7beabd5eecea599c.mdl unlink();
  var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("base", "can_use");

  if(isDefined(vehicle) && result != "player_enter_vehicle") {
    var_acd89814a4379b6e.var_29739c6fec03ea5a = undefined;
    var_acd89814a4379b6e.var_d031766fa9c6574c = undefined;
  }

  var_b7c95846e0592242 = self ? self.origin : var_7beabd5eecea599c.origin;
  var_2c095f7b864a250 = getgroundposition(var_b7c95846e0592242, 1);
  var_5c8e7bf7fb3ac77e = (0, 0, -3);
  var_29739c6fec03ea5a = var_acd89814a4379b6e.var_29739c6fec03ea5a ?? var_2c095f7b864a250;

  if(isDefined(var_29739c6fec03ea5a)) {
    var_7beabd5eecea599c.mdl.origin = var_29739c6fec03ea5a;
  }

  var_7beabd5eecea599c.mdl.angles = var_acd89814a4379b6e.var_d031766fa9c6574c ?? var_5c8e7bf7fb3ac77e;
  var_7beabd5eecea599c.unresolved_collision_func = &movers::unresolved_collision_void;

  if(isDefined(vehicle)) {
    tag = var_7beabd5eecea599c.var_bd95b18b61a76411 ? "tag_aether_cannister" : "";
    var_7beabd5eecea599c.mdl linkTo(vehicle, tag);
    var_7beabd5eecea599c.var_619c74ef69fba3b0 = 1;
  }

  var_d3f894131ef4054a = "placed_on_ground";
  drop_type = var_acd89814a4379b6e.drop_type ?? var_d3f894131ef4054a;
  var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("pickup", drop_type);
  level notify(#"hash_d17e746858cf1488");
  var_7beabd5eecea599c utility::ent_flag_clear("is_ab_got");

  if(!var_7beabd5eecea599c utility::ent_flag("is_in_aed") && (var_7beabd5eecea599c.progress < 1 || !isDefined(vehicle) && level.firefly_ww_quest utility::ent_flag("is_craxi_step"))) {
    level thread function_51f12524c830dd09();
  }

  if(var_7beabd5eecea599c.var_a8c2787e86f31fcd || isDefined(vehicle)) {
    return;
  }

  var_7beabd5eecea599c endon(#"is_ab_got");
  var_cf7234a97bb6655f = utility::getStructArray("fww_failsafe_loc", "targetname");
  var_daa976c3bd95e4e5 = utility::get_array_of_closest(var_7beabd5eecea599c.mdl.origin, var_cf7234a97bb6655f, undefined, undefined, 100);

  if(var_daa976c3bd95e4e5[0]) {
    sphere(var_daa976c3bd95e4e5[0].origin, 100, (1, 0, 1), 1, int(8 * getframeduration()));

    var_a9d1b92b22e9e830 = 8;
    n_time_left = 8;
  }

  if(!isDefined(var_a9d1b92b22e9e830)) {
    var_a9d1b92b22e9e830 = 150;
  }

  n_time_left = var_a9d1b92b22e9e830;
  var_d19ffa05935919ac = gettime();

  while(n_time_left > 0) {
    var_7a41d658bacdab68 = utility::function_6f5d2e1f1ff70482(gettime() - var_d19ffa05935919ac);
    n_time_left = var_a9d1b92b22e9e830 - var_7a41d658bacdab68;
    wait 1;
  }

  var_7beabd5eecea599c.mdl unlink();
  var_7beabd5eecea599c.var_4fd310cd0b32030f = 1;
  var_7beabd5eecea599c.var_619c74ef69fba3b0 = 0;
  var_7beabd5eecea599c.mdl.origin = var_7beabd5eecea599c.origin;
  var_7beabd5eecea599c.mdl.angles = var_7beabd5eecea599c.angles;

  if(!var_7beabd5eecea599c.var_a1029c238846f4b0) {
    var_57c67bd5f19e87b7 = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"setup_delivery");
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_ww_quest", var_57c67bd5f19e87b7.ref);
  }
}

function private function_fcb7efc858bb6055(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("initial_player_spawned");

  if(var_97787b06ac7d7c0f || b_skipped) {
    return;
  }

  var_7685e511e1168e8 = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"setup_delivery");

  if(!self.var_340e733ebf2ff06d && var_7685e511e1168e8.b_skipped && !isDefined(level.firefly_ww_quest.var_7beabd5eecea599c.player)) {
    level.firefly_ww_quest.var_7beabd5eecea599c.interact thread function_7f1bb8213817a93(level.players[0]);
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76) {
    level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
    level zm_quest::function_317ab028e5aff982();
    return;
  }

  if(isDefined(level.var_2b5fa68e6a533218.var_7002a144b4b849f2) && isDefined(level.wonder_veh)) {
    level.wonder_veh calloutmarkerping::function_7c0ee9d4b604e6d6(level.var_2b5fa68e6a533218.var_7002a144b4b849f2);
    level.wonder_veh notify(#"remove_c_taxi_ping");
  }

  if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr") && (level utility::flag("doorbuy_farm_barn_bought") || !level zm_sat_firefly::function_24006873400b7a8())) {
    level thread function_51f12524c830dd09();
  }

  level.firefly_ww_quest.var_7beabd5eecea599c utility::function_adae3a467e19ce3("is_extr");
  level zm_quest::function_317ab028e5aff982();
}

function private function_d5e6f8e16932423c(interact, player) {
  Generator = interact.entity;

  if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_in_aed") && level.firefly_ww_quest.var_7beabd5eecea599c.player != player) {
    return;
  }

  if(!Generator utility::ent_flag("activated")) {
    return;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr")) {
    return;
  }

  if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_in_aed") && level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_fully_dec")) {
    return;
  }

  if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_in_aed") && level.firefly_ww_quest.var_7beabd5eecea599c.progress >= 3) {
    return;
  }

  var_63fcc9bb6c678138 = function_22891980fcfd4ada(Generator);

  if(var_63fcc9bb6c678138 utility::ent_flag("is_on_cooldown") && level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 != var_63fcc9bb6c678138) {
    return;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_in_aed") && level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 != var_63fcc9bb6c678138) {
    return;
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_in_aed")) {
    level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_clear("is_in_aed");
    level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("base", "can_use");
    level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 = undefined;
    level.firefly_ww_quest.var_7beabd5eecea599c.var_a793391979fbfb8a = 1;
    level.firefly_ww_quest.var_7beabd5eecea599c.interact function_7f1bb8213817a93(player);
    return;
  }

  thread function_3b095f0a71e81ae4(var_63fcc9bb6c678138, Generator, player);

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_eedfb545e8935f01) {
    level thread function_7544b009dd330759(1, player, level.firefly_ww_quest.var_47cc729e70a5601a.var_eedfb545e8935f01);
  }
}

function private function_22891980fcfd4ada(Generator) {
  switch (Generator.var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      return level.firefly_ww_quest.var_ebc7351f6a37a33e;
    case #"hash_9c5e8152de8ef99":
      return level.firefly_ww_quest.var_e923a8986534e479;
    case #"hash_eff0649069653dd":
      return level.firefly_ww_quest.var_c1f736e2f66ad165;
    default:
      assertmsg("<dev string:xf9>");
      return;
  }
}

function private function_f727edb1f17e9f25(var_63fcc9bb6c678138) {
  foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
    if(var_63fcc9bb6c678138 == level.firefly_ww_quest.var_ebc7351f6a37a33e && Generator.var_bd33d5047397e6c0 != "lakefront") {
      continue;
    }

    if(var_63fcc9bb6c678138 == level.firefly_ww_quest.var_e923a8986534e479 && Generator.var_bd33d5047397e6c0 != "farm") {
      continue;
    }

    if(var_63fcc9bb6c678138 == level.firefly_ww_quest.var_c1f736e2f66ad165 && Generator.var_bd33d5047397e6c0 != "sunken") {
      continue;
    }

    return Generator;
  }
}

function private function_3b095f0a71e81ae4(var_63fcc9bb6c678138, Generator, player) {
  level endon(#"game_ended");
  level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 = var_63fcc9bb6c678138;
  level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 utility::ent_flag_set("is_extr");
  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_set("is_extr");
  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_set("is_in_aed");
  level notify(#"hash_5a23390ae3e31bd0");
  level zm_quest::function_317ab028e5aff982();

  if(level.firefly_ww_quest.var_7beabd5eecea599c.progress < 1 || level.firefly_ww_quest utility::ent_flag("is_craxi_step")) {
    level thread function_51f12524c830dd09();
  }

  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_wait("quest_guidance_updated");
  level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
  level zm_quest::function_fb3af5600f6a9441(2, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
  level zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
  var_acd89814a4379b6e = spawnStruct();
  var_acd89814a4379b6e.var_29739c6fec03ea5a = Generator gettagorigin("tag_battery");
  var_acd89814a4379b6e.var_d031766fa9c6574c = Generator gettagangles("tag_battery");
  var_acd89814a4379b6e.drop_type = "placed_in_generator";
  level.firefly_ww_quest.var_7beabd5eecea599c.var_a8c2787e86f31fcd = 1;
  player function_de7abb58d0a1293(level.firefly_ww_quest.var_7beabd5eecea599c, "drop_canister_check", var_acd89814a4379b6e);
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("base", "cannot_use");
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("decay", 0 + "_decay");
  var_71e1b9e708fe36a7 = level.firefly_ww_quest.var_7beabd5eecea599c.progress + "_3";
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("audio", "start_filling");
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("fill", var_71e1b9e708fe36a7);
  wait 1;
  var_71e1b9e708fe36a7 = clamp(level.firefly_ww_quest.var_7beabd5eecea599c.progress + 1, 0, 3);
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("audio", "filling");
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("fill", var_71e1b9e708fe36a7 + "_" + 3 + "_full");
  Generator utility::function_7c10ea82c1e305b8("body", "start_extracting");
  Generator function_70576dbab4f88e19("generator_audio_speed", 1);
  var_365221307520b549 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(Generator.origin));
  var_63fcc9bb6c678138 thread function_d02f207fbace53ba(750, 15, var_365221307520b549, "aether_extraction", 1250, undefined, "is_extr", undefined, 3.25, 15);
  n_time_left = 15;
  var_d19ffa05935919ac = gettime();

  while(n_time_left > 0) {
    var_7a41d658bacdab68 = utility::function_6f5d2e1f1ff70482(gettime() - var_d19ffa05935919ac);
    n_time_left = 15 - var_7a41d658bacdab68;
    progress = 15 - n_time_left;
    level zm_quest::function_9f49b2a045ece8ae(progress, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
    level zm_quest::function_612a9ad0db22c29c(n_time_left * 1000, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
    wait 1;
  }

  level.firefly_ww_quest.var_7beabd5eecea599c.var_f148ae7fefd08df4 = Generator;
  level.firefly_ww_quest.var_7beabd5eecea599c.progress++;
  clamp(level.firefly_ww_quest.var_7beabd5eecea599c.progress, 0, 3);
  level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("audio", "fill_end");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"aether_energy_extraction");
  level zm_quest::function_317ab028e5aff982();
  Generator setModel(%"sat_zm_aether_energy_generator_main_fxanim");
  Generator utility::function_7c10ea82c1e305b8("fx", "done_extracting");
  Generator function_70576dbab4f88e19("generator_audio_speed", 0);

  foreach(cylinder in Generator.var_102002952a7f1925) {
    cylinder utility::function_7c10ea82c1e305b8("fx", "done_extracting");
  }

  Generator utility::function_7c10ea82c1e305b8("body", "off");
  var_63fcc9bb6c678138 utility::ent_flag_clear("is_extr");
  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_clear("is_extr");
  var_63fcc9bb6c678138 childthread function_dd9b23b2bf287a6c();
  wait 5;
  var_bb3cfcbf65750e32 = Generator.var_bd33d5047397e6c0 == "lakefront" ? "power_on1" : Generator.var_bd33d5047397e6c0 == "farm" ? "power_on2" : "power_on3";
  level utility::flag_clear(var_bb3cfcbf65750e32);
  deactivateworldevent(var_63fcc9bb6c678138.var_61583f3ee95c3f0a);
  level namespace_10a2622e5cab3909::function_477b6dafe486c6b0("saw_blade_trap_switch", 1);
  wait 15;
  level utility::flag_set(var_bb3cfcbf65750e32);
  activateworldevent(var_63fcc9bb6c678138.var_61583f3ee95c3f0a);
  level namespace_10a2622e5cab3909::function_477b6dafe486c6b0("saw_blade_trap_switch", 0);
  wait 165;
  Generator utility::function_7c10ea82c1e305b8("fx", "on");

  foreach(cylinder in Generator.var_102002952a7f1925) {
    cylinder utility::function_7c10ea82c1e305b8("fx", "on");
  }

  Generator setModel(%"sat_zm_aether_energy_generator_main_on_fxanim");
  var_f1fda4194b5323db = level.firefly_ww_quest.steps[level.firefly_ww_quest.var_7be076c9078045aa];

  if(var_f1fda4194b5323db.ref == #"setup_delivery" || var_f1fda4194b5323db.ref == #"aether_energy_extraction" || level.firefly_ww_quest utility::ent_flag("is_craxi_step")) {
    level thread function_51f12524c830dd09();
  }
}

function private function_dd9b23b2bf287a6c() {
  utility::ent_flag_set("is_on_cooldown");
  self.cooldowntime = 185;

  while(self.cooldowntime > 0) {
    wait 1;
    self.cooldowntime--;
  }

  utility::ent_flag_clear("is_on_cooldown");
}

function private function_ec5d1703d5fc69dd(sparams) {
  self endon(#"disconnect");
  wait 8;
  level utility::flag_wait("firefly_ww_quest_items_inited");

  foreach(var_63fcc9bb6c678138 in level.firefly_ww_quest.var_3c2b958988525c86) {
    if(level utility::flag(var_63fcc9bb6c678138.var_bb3cfcbf65750e32)) {
      activateworldevent(var_63fcc9bb6c678138.var_61583f3ee95c3f0a);
    } else {
      deactivateworldevent(var_63fcc9bb6c678138.var_61583f3ee95c3f0a);
    }

    waitframe();
  }
}

function private function_1db384113f484478(interact, player) {
  Generator = interact.entity;
  var_63fcc9bb6c678138 = function_22891980fcfd4ada(Generator);

  if(var_63fcc9bb6c678138 utility::ent_flag("is_on_cooldown") && level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 != var_63fcc9bb6c678138) {
    return {
      #params: [var_63fcc9bb6c678138.cooldowntime], #string: &"zm_sat_firefly/firefly_wwq_cooldown", #type: "HINT_NOBUTTON"};
  }

  if(!Generator utility::ent_flag("activated") && level zm_sat_firefly::function_24006873400b7a8() && level.firefly_ww_quest.var_7beabd5eecea599c.player == player) {
    return {
      #string: &"shared_hintstrings/need_power_red", #type: "HINT_NOBUTTON"};
  }

  if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_in_aed") && level.firefly_ww_quest.var_7beabd5eecea599c.progress < 3) {
    if(level zm_sat_firefly::function_24006873400b7a8() && level.firefly_ww_quest.var_7beabd5eecea599c.player == player) {
      return {
        #string: &"shared_hintstrings/place", #type: "HINT_NOICON"};
    }
  } else if(!level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_extr") && !level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_fully_dec") && level.firefly_ww_quest.var_7beabd5eecea599c.var_63fcc9bb6c678138 == var_63fcc9bb6c678138) {
    return {
      #string: &"zm_t10_garnet/interaction_carry_on", #type: "HINT_NOICON"};
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_7de88cdb37253574(b_skipped, var_97787b06ac7d7c0f) {
  if((var_97787b06ac7d7c0f || b_skipped) && level.firefly_ww_quest.var_7e1e72ff34455acc.progress != 3) {
    level.firefly_ww_quest.var_7e1e72ff34455acc.progress = 3;
    level.firefly_ww_quest.var_7e1e72ff34455acc thread function_f2a75b82f5feaa8f(1);
  }
}

function private function_dad762401332758e(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("initial_player_spawned");
  var_7685f511e116b1b = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"aether_energy_extraction");

  if(var_97787b06ac7d7c0f || b_skipped || var_7685f511e116b1b.b_skipped) {
    return;
  }

  level.firefly_ww_quest utility::ent_flag_set("is_craxi_step");
  level thread function_51f12524c830dd09();
  var_f148ae7fefd08df4 = level.firefly_ww_quest.var_7beabd5eecea599c.var_f148ae7fefd08df4;
  var_c2002eac05211e03 = level.firefly_ww_quest.var_7beabd5eecea599c.progress >= 3 && var_f148ae7fefd08df4.var_bd33d5047397e6c0 == "farm";

  if(isDefined(level.wonder_veh) && isPlayer(level.firefly_ww_quest.var_7beabd5eecea599c.player) && !var_c2002eac05211e03) {
    level.firefly_ww_quest.var_7002a144b4b849f2 = level.firefly_ww_quest.var_7beabd5eecea599c.player calloutmarkerping::function_81aa43aad6e47820(level.wonder_veh getentitynumber());
    level.wonder_veh thread calloutmarkerping::function_3c501da3379eca0a(level.firefly_ww_quest.var_7beabd5eecea599c.player, level.firefly_ww_quest.var_7002a144b4b849f2, ["remove_c_taxi_ping"], undefined, 30);
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76) {
    if(isDefined(level.firefly_ww_quest.var_7beabd5eecea599c.player)) {
      level.firefly_ww_quest.var_7beabd5eecea599c.player thread function_de7abb58d0a1293(level.firefly_ww_quest.var_7beabd5eecea599c, "dev_skip");
      level.firefly_ww_quest.var_7beabd5eecea599c utility::function_adae3a467e19ce3("is_ab_got");
    }

    level.firefly_ww_quest.var_7beabd5eecea599c.interact thread function_7f1bb8213817a93(level.players[0]);

    if(level.firefly_ww_quest.var_7beabd5eecea599c.mdl) {
      level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("decay", 0 + "_decay");
      var_71e1b9e708fe36a7 = level.firefly_ww_quest.var_7beabd5eecea599c.progress + "_3";
      level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("audio", "ambient_filled");
      level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("fill", var_71e1b9e708fe36a7);
    }

    level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76 = 0;
  }

  level.firefly_ww_quest.var_7e1e72ff34455acc thread function_67b5b0d01b842d95();

  if(level.firefly_ww_quest.var_7beabd5eecea599c.progress > 0) {
    level.firefly_ww_quest.var_7beabd5eecea599c thread function_ac02e13c0f9d83c();
    level.firefly_ww_quest.var_7beabd5eecea599c thread function_e738fa72f3efd76f();
  }

  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_wait_any("is_extr", "is_deleted");

  if(!level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_full")) {
    level.firefly_ww_quest utility::ent_flag_clear("is_craxi_step");
    level function_6580703500a68f81();
    var_fd69de40e7527157 = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"setup_delivery");
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_ww_quest", var_fd69de40e7527157.ref);
    level waittill(#"never");
  }

  level zm_quest::function_317ab028e5aff982();
}

function private function_e738fa72f3efd76f() {
  self notify(#"hash_e24248926a2fe3f6");
  self endon(#"hash_e24248926a2fe3f6");
  level endon(#"game_ended");

  if(!isDefined(level.wonder_veh.var_8e2f1c7e823ffc5b)) {
    level.wonder_veh.var_8e2f1c7e823ffc5b = utility::spawn_model("tag_origin", level.wonder_veh gettagorigin("tag_aether_cannister"), (0, 0, 0));
  }

  level.wonder_veh.var_8e2f1c7e823ffc5b linkTo(level.wonder_veh, "tag_aether_cannister", (0, 0, 0), (90, 90, 0));

  while(!self.var_4fd310cd0b32030f && level.firefly_ww_quest.var_7beabd5eecea599c.progress > 0) {
    if(!self.var_619c74ef69fba3b0 && (!isDefined(self.player) || !isDefined(self.player function_ff53b2caf72c2bea()))) {
      wait 1;
      continue;
    }

    playFXOnTag(level._effect["wonder_energy_pulse"], level.wonder_veh.var_8e2f1c7e823ffc5b, "tag_origin");
    level.wonder_veh playSound(#"hash_b8c4ec4aa73e90d4");

    frame_duration = getframeduration();
    var_a9a3df5cf2a744f4 = int(5 * frame_duration);
    sphere(level.wonder_veh.origin, 350, (1, 0, 1), 1, var_a9a3df5cf2a744f4);

    nearby_ai = getaiarrayinradius(level.wonder_veh.origin, 350, zm_utility::function_bd2c15d9f0354e97());

    foreach(zombie in nearby_ai) {
      if(!zm_utility::function_b93288512cab9b8c(zombie) || zombie.type != "zombie" || !isDefined(zombie.health)) {
        continue;
      }

      if(zombie.aicategory == "normal") {
        dmg = zombie.health;
      } else {
        if(!isDefined(zombie.maxhealth)) {
          continue;
        }

        var_4fb3f5ae2ffbaf27 = (zombie.aicategory == "special" ? 30 : 10) / 100;
        dmg = zombie.maxhealth * var_4fb3f5ae2ffbaf27;
      }

      var_5e94b7b011663cfd = zombie.health - dmg <= 0;

      if(var_5e94b7b011663cfd) {
        start = level.wonder_veh.origin;
        end = zombie.origin;
        var_a2edc5cf45eced9e = vectorNormalize(end - start);
        zombie.ragdollimpactvector = var_a2edc5cf45eced9e * 8000;
        zombie.ragdollhitloc = "torso_lower";
        zombie.do_immediate_ragdoll = 1;
      }

      zombie dodamage(dmg, zombie.origin, self.mdl, self.mdl, "MOD_UNKNOWN", level.weaponnone, "none", undefined, 536936448);

      if(var_5e94b7b011663cfd) {
        params = spawnStruct();
        params.scoreevent = #"zombie_kia_mission_kill";
        var_e145557eae07e615 = getplayersinradius(level.wonder_veh.origin, 350);

        foreach(player in var_e145557eae07e615) {
          if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
            continue;
          }

          player callback::callback("zombie_score_event", params);
        }

        corpse = zombie getcorpseentity();

        if(corpse && corpse tagexists("j_spine4")) {
          corpse.var_61ed1c4af740a6fb = playFXOnTag(level._effect["zombie_impact_purple"], corpse, "j_spine4");
        }

        waitframe();
      }
    }

    a_scriptables = getentitylessscriptablearray(undefined, undefined, level.wonder_veh.origin, 350);

    foreach(var_918dfe40e4ccc2a1 in a_scriptables) {
      if(var_918dfe40e4ccc2a1.type != % "hash_335fc91333117f12" && var_918dfe40e4ccc2a1.type != % "zm_sat_urchin_large") {
        continue;
      }

      if(!var_918dfe40e4ccc2a1 utility::ent_flag("active") && !var_918dfe40e4ccc2a1 utility::ent_flag("doing_warning_state") || var_918dfe40e4ccc2a1 utility::ent_flag("doing_force_explo")) {
        continue;
      }

      var_918dfe40e4ccc2a1 zm_urchin::function_85be62527427f3af();
    }

    wait 5;
  }

  if(level.wonder_veh.var_8e2f1c7e823ffc5b) {
    level.wonder_veh.var_8e2f1c7e823ffc5b delete();
  }
}

function private function_ff53b2caf72c2bea() {
  vehicle = undefined;
  moving_platform = self getmovingplatformparent();

  if(isDefined(moving_platform)) {
    var_2f2fdd8359217aab = anglestoup(moving_platform.angles);
    var_ea6ee32bec218e5b = vectordot(var_2f2fdd8359217aab, self.origin - moving_platform.origin);

    if(var_ea6ee32bec218e5b < 150 && var_ea6ee32bec218e5b > 15 && isDefined(self getgroundentity())) {
      vehicle = moving_platform;
    }
  }

  return vehicle;
}

function private function_ac02e13c0f9d83c() {
  level endon(#"game_ended");
  level endon(#"hash_5a23390ae3e31bd0");
  utility::ent_flag_wait("quest_guidance_updated");
  var_e7f65fcbdd676f57 = level.firefly_ww_quest.var_7beabd5eecea599c.var_fe0e62bba060478e;
  level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_e7f65fcbdd676f57);
  level zm_quest::function_fb3af5600f6a9441(2, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_e7f65fcbdd676f57);

  if(level.firefly_ww_quest.var_7beabd5eecea599c.mdl) {
    level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("audio", "decaying");
  }

  if(!function_618a4f63fe97cd0d()) {
    var_7be076c9078045aa = level zm_quest::function_878e500f7d327f32(level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", level.firefly_ww_quest.var_7beabd5eecea599c.var_fe0e62bba060478e);
    var_7be076c9078045aa utility::waittill_any("zm_quest_step_tracker_showing", "splash_before_tracker_timeout");
  }

  n_time_left = 105;
  var_d19ffa05935919ac = gettime();

  while(n_time_left > 0 && level.firefly_ww_quest.var_7beabd5eecea599c.mdl && !level.firefly_ww_quest utility::ent_flag("force_full_decay")) {
    var_7a41d658bacdab68 = utility::function_6f5d2e1f1ff70482(gettime() - var_d19ffa05935919ac);
    n_time_left = 105 - var_7a41d658bacdab68;
    var_d7a1ec841905def6 = int(n_time_left);
    var_8c19611e8a236af6 = 100 - var_d7a1ec841905def6 / 105 * 100;
    var_93850f2389ce60b7 = int(var_8c19611e8a236af6);

    if(var_93850f2389ce60b7 % 20 == 0) {
      if(n_time_left <= 0) {
        break;
      }

      if(level.firefly_ww_quest.var_7beabd5eecea599c.mdl) {
        level.firefly_ww_quest.var_7beabd5eecea599c.mdl utility::function_32b24db3127bff40("decay", var_93850f2389ce60b7 + "_decay");
      }
    }

    level zm_quest::function_612a9ad0db22c29c(n_time_left * 1000, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_e7f65fcbdd676f57);
    wait 1;
  }

  if(self.var_619c74ef69fba3b0 && level.wonder_veh.tedd && !level.wonder_veh.tedd.var_e33b85fd22540ed6) {
    level.wonder_veh.tedd.var_e33b85fd22540ed6 = 1;
    level.wonder_veh thread utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_6bdcaded22de6894", 1);
  }

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_bdf77b16b0ec4945 && level.firefly_ww_quest.var_7beabd5eecea599c.player) {
    level thread function_7544b009dd330759(0, level.firefly_ww_quest.var_7beabd5eecea599c.player, level.firefly_ww_quest.var_47cc729e70a5601a.var_bdf77b16b0ec4945);
  }

  function_1b29660d07ca2124(1);
  level.firefly_ww_quest utility::ent_flag_set("showing_failure_ui");
  level zm_quest::function_fb3af5600f6a9441(3, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_e7f65fcbdd676f57);
  level.firefly_ww_quest utility::delaythread(2.5, &utility::ent_flag_clear, "showing_failure_ui");
}

function private function_1b29660d07ca2124(var_455fdf4f22424c85 = 0) {
  level endon(#"game_ended");

  if(isDefined(self.player)) {
    self.player setscriptablepartstate("firefly_canister_hold_audio", "off_playsound");
    stopFXOnTag(level._effect["aether_canister_cam_vfx"], self.player, "j_head");
  }

  self.progress = 0;
  utility::ent_flag_set("is_fully_dec");

  if(level.firefly_ww_quest.var_7beabd5eecea599c.mdl) {
    self.mdl utility::function_32b24db3127bff40("audio", "off");

    if(var_455fdf4f22424c85) {
      self.mdl utility::function_32b24db3127bff40("decay", 100 + "_decay");
      wait 2;
    } else {
      self.mdl utility::function_32b24db3127bff40("decay", "empty_deposit");
      wait 1;
    }

    if(self.mdl) {
      self.mdl utility::function_32b24db3127bff40("fill", self.progress + "_" + 3 + "_full");
    }

    wait 0.5;

    if(self.mdl) {
      self.mdl utility::function_32b24db3127bff40("decay", 0 + "_decay");
    }
  }

  utility::ent_flag_clear("is_fully_dec");

  if(var_455fdf4f22424c85) {
    level utility::delaythread(2.5, &function_6580703500a68f81);
    level utility::delaythread(2.5, &function_51f12524c830dd09);
  } else {
    level function_6580703500a68f81();
    level thread function_51f12524c830dd09();
  }

  utility::function_adae3a467e19ce3("is_energy_flying");

  if(level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_full")) {
    self.var_a8c2787e86f31fcd = 1;

    if(isDefined(self.player)) {
      self.player setscriptablepartstate("firefly_canister_hold_audio", "off_playsound");
      stopFXOnTag(level._effect["aether_canister_cam_vfx"], self.player, "j_head");
      self.player function_de7abb58d0a1293(self, "drop_canister_check");
    }

    if(self.mdl) {
      self.mdl delete();
    }

    utility::ent_flag_set("is_deleted");
  }
}

function private function_6580703500a68f81() {
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"firefly_ww_quest", #"crazy_taxi");

  if(zm_quest::function_4616ff5bc47ea2f7(#"hash_8349e4f4e364941b")) {
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_8349e4f4e364941b", #"hash_3367f7aa0ab01ca7");
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_8349e4f4e364941b", #"hash_cd2f167a0c99f2a6");
  }
}

function private function_67b5b0d01b842d95() {
  self notify(#"hash_127dd732a9d98d84");
  self endon(#"hash_127dd732a9d98d84");
  level endon(#"game_ended");
  var_4fdbbc550ccdc21d = 0;

  while(!var_4fdbbc550ccdc21d) {
    var_e145557eae07e615 = getplayersinradius(self.sbl.origin, 250);

    foreach(player in var_e145557eae07e615) {
      if(!isDefined(self.sbl) || !isDefined(player) || player.interactions_disabled || !level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag("is_ab_got")) {
        wait 1;
        continue;
      }

      if(level.firefly_ww_quest.var_7beabd5eecea599c.player != player) {
        wait 1;
        continue;
      }

      if(level.firefly_ww_quest.var_7beabd5eecea599c.progress < 1) {
        wait 1;
        continue;
      }

      up_angles = anglestoup(self.sbl.angles);
      var_f572500837a92fdf = vectordot(up_angles, player.origin - self.sbl.origin);

      if(var_f572500837a92fdf > 150) {
        wait 1;
        continue;
      }

      var_4fdbbc550ccdc21d = 1;
      break;
    }

    wait 0.5;
  }

  self.progress += level.firefly_ww_quest.var_7beabd5eecea599c.progress;

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_3c0483919e95c276 && level.firefly_ww_quest.var_7beabd5eecea599c.player) {
    level thread function_7544b009dd330759(1, level.firefly_ww_quest.var_7beabd5eecea599c.player, level.firefly_ww_quest.var_47cc729e70a5601a.var_3c0483919e95c276);
  }

  level.firefly_ww_quest.var_7beabd5eecea599c thread function_174869f929a0cf89();
  wait 0.5;
  thread function_f2a75b82f5feaa8f();
}

function private function_174869f929a0cf89() {
  level endon(#"game_ended");
  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_set("is_energy_flying");
  var_679b917165026a2f = utility::spawn_model("tag_origin", self.mdl.origin, vectortoangles((0, 0, 1)));
  waitframe();
  playFXOnTag(level._effect["aether_energy_trail"], var_679b917165026a2f, "tag_origin");
  level thread utility::play_sound_in_space("evt_wwq_vault_eat_ab_energy", var_679b917165026a2f.origin);
  wait 1;
  start = var_679b917165026a2f.origin;
  end = level.firefly_ww_quest.var_48048aed4574f572 + (0, 0, 16);
  var_1b79315579b1df73 = (start + end) / 2;
  var_67826db7688a058a = var_1b79315579b1df73[2] + distance(start, var_1b79315579b1df73);
  var_9ff7b1b7dd1448a1 = (var_1b79315579b1df73[0], var_1b79315579b1df73[1], var_67826db7688a058a);
  var_679b917165026a2f thread utility::function_8001268940441423(start, end, var_9ff7b1b7dd1448a1, 1);
  wait 0.95;
  stopFXOnTag(level._effect["aether_energy_trail"], var_679b917165026a2f, "tag_origin");
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("fx", "absorb");
  var_679b917165026a2f thread utility::function_439f7faeb95d2028(1);
  earthquake(0.25, 1, end, 250);
  playrumbleonposition("heavy_1s", end);
  level thread utility::play_sound_in_space("evt_wwq_vault_eat_ab_energy_finish", end);
  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_clear("is_energy_flying");
}

function private function_f2a75b82f5feaa8f(var_af2051f0bc799da2 = 0) {
  level endon(#"game_ended");

  if(self.progress >= 3) {
    utility::ent_flag_set("is_full");
  }

  level.firefly_ww_quest.var_7beabd5eecea599c thread function_1b29660d07ca2124();
  level.firefly_ww_quest.var_7beabd5eecea599c utility::function_adae3a467e19ce3("is_energy_flying");
  level notify(#"hash_5a23390ae3e31bd0");
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_ww_quest", #"hash_13991ec3739582b3", self.progress);
  wait_time = var_af2051f0bc799da2 ? 0 : 1.5;
  var_eab91b06ee73cea3 = level.firefly_ww_quest.var_e81a6e44cbb46236[0];

  if(!var_eab91b06ee73cea3.var_a5066dd739e56d6c && self.progress > 0) {
    var_eab91b06ee73cea3.var_a5066dd739e56d6c = 1;
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40(["left_symbol", "right_symbol", "back_symbol"][0], "default");
    wait wait_time;
  }

  var_78a8544ddfb401ac = level.firefly_ww_quest.var_e81a6e44cbb46236[1];

  if(!var_78a8544ddfb401ac.var_a5066dd739e56d6c && self.progress > 1) {
    var_78a8544ddfb401ac.var_a5066dd739e56d6c = 1;
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40(["left_symbol", "right_symbol", "back_symbol"][1], "default");
    wait wait_time;
  }

  if(self.progress >= 3) {
    var_7d96177d66efadd5 = level.firefly_ww_quest.var_e81a6e44cbb46236[2];
    var_7d96177d66efadd5.var_a5066dd739e56d6c = 1;
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40(["left_symbol", "right_symbol", "back_symbol"][2], "default");
    var_bb8ee5d831e6b4a1 = level.firefly_ww_quest.var_e81a6e44cbb46236[3];
    var_bb8ee5d831e6b4a1.var_a5066dd739e56d6c = 1;
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("anim", "open");
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("fx", "symbol_ambient");
    utility::ent_flag_set("is_symbols_show");

    if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_2144b267d9620a58 && level.firefly_ww_quest.var_7beabd5eecea599c.player) {
      level thread function_7544b009dd330759(2, level.firefly_ww_quest.var_7beabd5eecea599c.player, level.firefly_ww_quest.var_47cc729e70a5601a.var_2144b267d9620a58);
    }
  }
}

function private function_3ca3f0039055330b(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"grab_ab");
  }

  level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"setup_delivery");
  level utility::flag_clear("pause_tessie_task_wwq");

  if(!level val::get("task_logic_activate")) {
    level val::set("task_wwq", "task_logic_activate");
  }

  level.firefly_ww_quest utility::ent_flag_clear("is_craxi_step");

  if(level.firefly_ww_quest.var_7beabd5eecea599c.var_a1029c238846f4b0) {
    return;
  }

  level.firefly_ww_quest.var_7beabd5eecea599c.var_a1029c238846f4b0 = 1;

  if((var_97787b06ac7d7c0f || b_skipped) && level.firefly_ww_quest.var_7e1e72ff34455acc.progress != 3) {
    level.firefly_ww_quest.var_7e1e72ff34455acc.progress = 3;
    level.firefly_ww_quest.var_7e1e72ff34455acc thread function_f2a75b82f5feaa8f(1);

    if(level utility::flag("pause_tessie_task_wwq")) {
      level utility::flag_clear("pause_tessie_task_wwq");
    }

    if(!level val::get("task_logic_activate")) {
      level val::set("task_wwq", "task_logic_activate");
    }
  }

  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_wait("is_full");

  if(level.wonder_veh.var_8e2f1c7e823ffc5b) {
    level.wonder_veh.var_8e2f1c7e823ffc5b delete();
  }

  foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
    Generator setscriptablepartstate("usable", "unusable");
  }

  level.var_576445c1b2f1d271["override_jumppad_watchEnter"] = undefined;
  level callback::remove(#"player_spawned", &function_ec5d1703d5fc69dd);
  level.firefly_ww_quest.var_7beabd5eecea599c.var_a8c2787e86f31fcd = 1;

  if(isDefined(level.firefly_ww_quest.var_7beabd5eecea599c.player)) {
    level.firefly_ww_quest.var_7beabd5eecea599c.player setscriptablepartstate("firefly_canister_hold_audio", "off_playsound");
    stopFXOnTag(level._effect["aether_canister_cam_vfx"], level.firefly_ww_quest.var_7beabd5eecea599c.player, "j_head");
    level.firefly_ww_quest.var_7beabd5eecea599c.player function_de7abb58d0a1293(level.firefly_ww_quest.var_7beabd5eecea599c, "drop_canister_check");
  }

  if(level.firefly_ww_quest.var_7beabd5eecea599c.mdl) {
    level.firefly_ww_quest.var_7beabd5eecea599c.mdl delete();
  }

  level.firefly_ww_quest.var_7beabd5eecea599c utility::ent_flag_set("is_deleted");
}

function private function_88f5f850780a6942(b_skipped, var_97787b06ac7d7c0f) {
  if(isDefined(level.var_2b5fa68e6a533218.var_7002a144b4b849f2) && isDefined(level.wonder_veh)) {
    level.wonder_veh calloutmarkerping::function_7c0ee9d4b604e6d6(level.var_2b5fa68e6a533218.var_7002a144b4b849f2);
    level.wonder_veh notify(#"remove_c_taxi_ping");
  }

  if(var_97787b06ac7d7c0f || b_skipped) {
    level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_set("is_complete");
    return;
  }

  foreach(var_44f186c5f7075c1d in level.firefly_ww_quest.var_e81a6e44cbb46236) {
    var_ebaee93d40b84094 = anglesToForward(var_44f186c5f7075c1d.angles);
    var_caab51e0887b0963 = var_44f186c5f7075c1d.origin + var_ebaee93d40b84094 * 44 + (0, 0, -20);
    var_44f186c5f7075c1d.interact = zm_quest::function_91f9590e98d57ff6(var_caab51e0887b0963, &function_610a9cbba4fc8674, &function_277ee0adb2c52fb4, "extrasmall_anyanglefov");
    var_44f186c5f7075c1d.interact.var_a7754bc017e65d98 = var_44f186c5f7075c1d;
  }

  level thread function_51f12524c830dd09();
  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_wait("is_complete");
}

function private function_610a9cbba4fc8674(player) {
  if(self.var_a7754bc017e65d98 utility::ent_flag("is_swapping")) {
    return;
  }

  playerangles = player getplayerangles();
  playerlookdir = anglesToForward(playerangles);
  originoffset = (0, 0, -60);
  var_30736d696a032221 = isPlayer(player) && player getcamerathirdperson() ? 0.89 : 0.975;
  var_d02fa75282ca8f3f = [];

  foreach(var_44f186c5f7075c1d in level.firefly_ww_quest.var_e81a6e44cbb46236) {
    var_84a7396e21d5b7ba = vectordot(playerlookdir, vectorNormalize(var_44f186c5f7075c1d.origin + originoffset - player.origin));
    var_d02fa75282ca8f3f[var_d02fa75282ca8f3f.size] = var_84a7396e21d5b7ba;
  }

  var_b62bc0ef73a41e0e = arraysort(var_d02fa75282ca8f3f, undefined, &function_e8eaa5513ef69669)[0];
  var_c527272f7a17e566 = vectordot(playerlookdir, vectorNormalize(self.var_a7754bc017e65d98.origin + originoffset - player.origin));
  var_6a77d11636c116d5 = distance2dsquared(player.origin, self.var_a7754bc017e65d98.origin + originoffset);

  if(var_6a77d11636c116d5 > squared(30)) {
    var_3e237fd4c3bce53b = distance2dsquared(player.origin, self.origin);

    if(var_3e237fd4c3bce53b >= squared(48) || var_c527272f7a17e566 < var_b62bc0ef73a41e0e && var_c527272f7a17e566 < var_30736d696a032221) {
      return;
    }
  }

  if(level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_wrong_input_spawn_zombies") || level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_complete") || level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_checking_input")) {
    return;
  }

  var_cb7b13df04ee5809 = self.var_a7754bc017e65d98.var_7182ce63690734f7;

  if(var_cb7b13df04ee5809 == 3) {
    level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_set("is_checking_input");
    thread function_353de732315b1f48(player);
    return;
  }

  self.var_a7754bc017e65d98 utility::ent_flag_set("is_swapping");

  if(!isDefined(self.var_a7754bc017e65d98.var_bc4f329a58b0c98e) || self.var_a7754bc017e65d98.var_bc4f329a58b0c98e >= 3) {
    self.var_a7754bc017e65d98.var_bc4f329a58b0c98e = -1;
  }

  self.var_a7754bc017e65d98.var_bc4f329a58b0c98e++;
  var_ddd47ec4b1da404 = ["left_symbol", "right_symbol", "back_symbol"][var_cb7b13df04ee5809];
  var_b9b3b83d1557beab = level.firefly_ww_quest.var_45280f83a973bb97[var_cb7b13df04ee5809][self.var_a7754bc017e65d98.var_bc4f329a58b0c98e];

  if(isDefined(var_ddd47ec4b1da404) && isDefined(var_b9b3b83d1557beab)) {
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40(var_ddd47ec4b1da404, var_b9b3b83d1557beab);
  }

  wait 0.75;
  self.var_a7754bc017e65d98 utility::ent_flag_clear("is_swapping");
}

function private function_e8eaa5513ef69669(var_b449a6cf38e90cd1, var_59f2c12b6b615667) {
  return var_b449a6cf38e90cd1 >= var_59f2c12b6b615667;
}

function private function_277ee0adb2c52fb4(interact, player) {
  if(!level zm_sat_firefly::function_24006873400b7a8()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  playerangles = player getplayerangles();
  playerlookdir = anglesToForward(playerangles);
  var_c527272f7a17e566 = vectordot(playerlookdir, vectorNormalize(interact.origin - player.origin));
  var_a3ca0e318e03980f = distance2dsquared(player.origin, interact.origin);

  if(var_c527272f7a17e566 < 0.975 && var_a3ca0e318e03980f >= squared(48)) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_wrong_input_spawn_zombies") || level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag("is_complete")) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  var_cb7b13df04ee5809 = interact.var_a7754bc017e65d98.var_7182ce63690734f7;

  if(var_cb7b13df04ee5809 == 3) {
    return {
      #string: &"zm_sat_firefly_post/input", #type: "HINT_NOICON"};
  }

  return {
    #string: &"zm_sat_firefly_post/hint_rotate", #type: "HINT_NOICON"};
}

function private function_353de732315b1f48(player) {
  level endon(#"game_ended");
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("anim", "close");
  wait 0.87;
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::delaythreadendon(0.6, "is_complete", &utility::function_32b24db3127bff40, "anim", "open");
  var_adc55968668a1c6c = 1;
  var_b7ffc086099320e5 = level.firefly_ww_quest.var_e81a6e44cbb46236.size - 1;

  for(i = 0; i < var_b7ffc086099320e5; i++) {
    var_44f186c5f7075c1d = level.firefly_ww_quest.var_e81a6e44cbb46236[i];
    var_5b377d8f012f0b1 = level.firefly_ww_quest.var_748aaeaf64dfc687[var_44f186c5f7075c1d.var_7182ce63690734f7];
    var_ddd47ec4b1da404 = ["left_symbol", "right_symbol", "back_symbol"][var_44f186c5f7075c1d.var_7182ce63690734f7];

    if(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_9f2c41c1dcc8c94(var_ddd47ec4b1da404, var_5b377d8f012f0b1.mdl.model)) {
      continue;
    }

    var_adc55968668a1c6c = 0;
    break;
  }

  if(var_adc55968668a1c6c) {
    level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_set("is_complete");
    level.firefly_ww_quest.var_7e1e72ff34455acc.sbl notify(#"is_complete");
    level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_clear("is_checking_input");
    playsoundatpos(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, #"hash_75c660e1c3edf8a3");

    if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_1a8de49901cb255d) {
      level thread function_7544b009dd330759(2, player, level.firefly_ww_quest.var_47cc729e70a5601a.var_1a8de49901cb255d);
    }

    return;
  }

  if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_d5efe235b75756ea) {
    level thread function_7544b009dd330759(0, player, level.firefly_ww_quest.var_47cc729e70a5601a.var_d5efe235b75756ea);
  }

  level zm_quest::function_fb3af5600f6a9441(3, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_5a5f57814888a3c4");
  level utility::delaythread(2.5, &zm_quest::function_fb3af5600f6a9441, 2, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_5a5f57814888a3c4");
  level utility::delaythread(2.75, &function_51f12524c830dd09);
  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_set("is_wrong_input_spawn_zombies");
  var_c6457b9450c88863 = getplayersinradius(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, 1200);

  foreach(player in var_c6457b9450c88863) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    player playrumblelooponentity("low_highfreq");
  }

  earthquake(0.25, 5, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, 1200);
  playsoundatpos(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, #"hash_7cfca44690359480");
  var_162e6ea6e6407c69 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin));
  level.firefly_ww_quest.var_7e1e72ff34455acc thread function_d02f207fbace53ba(500, 5, var_162e6ea6e6407c69, "symbol_lock", 800, undefined, "is_wrong_input_spawn_zombies", 1, 3, 10, 1, level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin);
  wait 5;
  var_c6457b9450c88863 = getplayersinradius(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, 1200);

  foreach(player in var_c6457b9450c88863) {
    if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player)) {
      continue;
    }

    player stoprumble("low_highfreq");
  }

  for(i = 0; i < level.firefly_ww_quest.var_e81a6e44cbb46236.size; i++) {
    var_44f186c5f7075c1d = level.firefly_ww_quest.var_e81a6e44cbb46236[i];
    var_44f186c5f7075c1d.var_bc4f329a58b0c98e = -1;

    if(var_44f186c5f7075c1d.var_7182ce63690734f7 != 3) {
      var_ddd47ec4b1da404 = ["left_symbol", "right_symbol", "back_symbol"][var_44f186c5f7075c1d.var_7182ce63690734f7];
      level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40(var_ddd47ec4b1da404, "default");
    }
  }

  wait 1;
  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_clear("is_wrong_input_spawn_zombies");
  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_clear("is_checking_input");
}

function private function_311bcb6352dcf17(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");
  level.firefly_ww_quest.var_7e1e72ff34455acc utility::function_c8aa9ca39ac53bd0(["is_full", "is_symbols_show"]);
  level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_5a5f57814888a3c4");

  if(!level.firefly_ww_quest utility::ent_flag("wwq_first_time_completed")) {
    level zm_quest::function_317ab028e5aff982();
  }

  for(i = 0; i < level.firefly_ww_quest.var_e81a6e44cbb46236.size; i++) {
    var_44f186c5f7075c1d = level.firefly_ww_quest.var_e81a6e44cbb46236[i];

    if(var_44f186c5f7075c1d.var_7182ce63690734f7 != 3) {
      var_ddd47ec4b1da404 = ["left_symbol", "right_symbol", "back_symbol"][var_44f186c5f7075c1d.var_7182ce63690734f7];
      level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40(var_ddd47ec4b1da404, "off");
    }

    if(isDefined(var_44f186c5f7075c1d.interact)) {
      var_44f186c5f7075c1d.interact freescriptable();
    }
  }

  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("fx", "symbol_success");
  wait 1;
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("model", "open");
  wait 1;
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl notsolid();
}

function private function_d17e280d6fac9f17(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("initial_player_spawned");

  if(var_97787b06ac7d7c0f || b_skipped || level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_10ac09cd1266e2e4")) {
    return;
  }

  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("audio", "off");
  level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag_clear("is_sc_complete");
  level.firefly_ww_quest utility::ent_flag_clear("wwq_guidance_finished");
  level.firefly_ww_quest utility::ent_flag_clear("is_ww_picked_up");

  if(!isDefined(level.firefly_ww_quest.var_744bbf78fb616248) && common_item::items_isenabled()) {
    var_afdb8b8004a4da94 = getscriptbundle(%"hash_e5db3b642aea010");
    spawnoptions = common_item::function_bc5ff2958b71a708(level.firefly_ww_quest.var_48048aed4574f572, level.firefly_ww_quest.var_1d5d2bed26821e5c);
    spawnoptions.var_fd47e835523b473f = 1;
    spawnoptions.var_5fa61841e327b2c8 = 1;
    spawnoptions.dropradiusscale = 0;
    spawnoptions.critical = 1;
    item_weapon = item_weapon::function_b960bc85ea91de14(var_afdb8b8004a4da94, spawnoptions);
    level.firefly_ww_quest.var_6c150f7629ea7156 = item_weapon;
    level.firefly_ww_quest.var_744bbf78fb616248 = item_weapon.weaponobj;
    level.firefly_ww_quest.var_7da8436789fe3152 = spawnoptions;
    level.firefly_ww_quest.var_77d66e21d01c77bb = var_afdb8b8004a4da94;
    level.firefly_ww_quest.var_6c150f7629ea7156.var_ba4e68a561950eac = 1;
    level namespace_5b17cb78d88b124c::function_2c1c775b372991b0(0, undefined, undefined, undefined, [item_weapon]);

    if(self.var_340e733ebf2ff06d) {
      level thread function_2da6f99d19c4ee28(level.firefly_ww_quest.var_48048aed4574f572);
    }

    item_weapon setscriptablepartstate(#"obloot_custom_weapon", #"visible_original_position_no_stem");
    item_weapon thread function_aa04f0de7fd161cc();
    level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_set("ww_in_v");
    level callback::remove(#"player_used_item", &function_c189445879836297);
    level callback::add(#"player_used_item", &function_c189445879836297);
  }

  var_38f42c598f72843e = level zm_quest::function_878e500f7d327f32(#"firefly_pluto_upgrade", #"hash_173b92792d6221e1");

  if(var_38f42c598f72843e.completed) {
    level utility::delaythread(1, &function_51f12524c830dd09);
  }

  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_wait("ww_in_v");

  while(!isDefined(level.firefly_ww_quest.var_6c150f7629ea7156)) {
    wait 0.1;
  }

  link = utility::spawn_model("tag_origin", level.firefly_ww_quest.var_48048aed4574f572 + (0, 0, 4), level.firefly_ww_quest.var_1d5d2bed26821e5c);

  if(isDefined(level.firefly_ww_quest.var_6c150f7629ea7156.linkedparent)) {
    level.firefly_ww_quest.var_6c150f7629ea7156 utility::scriptable_clearparententity();
  }

  level.firefly_ww_quest.var_6c150f7629ea7156 utility::scriptable_setparententity(link, (0, 0, -4));
  link bobbing(level.firefly_ww_quest.var_1d5d2bed26821e5c, 0.8, 5, 5);
  playFXOnTag(level._effect["pickup_cover"], link, "tag_origin");
  level.firefly_ww_quest.var_1ccacaad7d794986 utility::function_adae3a467e19ce3("is_on_cooldown");
  thread function_82b78368b531569();
  level.firefly_ww_quest utility::ent_flag_wait("is_ww_picked_up");
  level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_clear("ww_in_v");

  if(link) {
    stopFXOnTag(level._effect["pickup_cover"], link, "tag_origin");
    link delete();
  }

  foreach(clip in level.firefly_ww_quest.var_d69e4eb311b10cc7) {
    clip disconnectPaths();
    clip solid();
  }

  var_162e6ea6e6407c69 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin));
  var_5b0873410dc7a173 = zone_manager::function_91bf10cdf9f58492(var_162e6ea6e6407c69.zone_name);

  foreach(player in var_5b0873410dc7a173) {
    player val::set("sc_event", "round_spawning_ignore_player", 1);
  }

  level callback::add("zone_changed", &function_193ef20f45479e53, var_162e6ea6e6407c69);
  level zone_spawner::function_2ce7db1d59b307d8(var_162e6ea6e6407c69.zone_name);
  var_c2ba1cc8b1e7d056 = ["zone_farm", "zone_farm_cellar", "zone_farm_house", "zone_farm_rear", "zone_farm_barn", "zone_farm_gate", "zone_farm_garage", "zone_farm_close_to_tower", "zone_farm_road", "zone_farm_close_to_sunken"];
  level thread zm_quest::function_97dffdc4f7e787fe(undefined, var_c2ba1cc8b1e7d056, undefined, undefined, 0, 0, undefined, 1, undefined, 0.5);
  level.firefly_ww_quest.var_1ccacaad7d794986.sbl utility::delaythread(2, &utility::function_32b24db3127bff40, "reveal", "show");
  level.firefly_ww_quest.var_1ccacaad7d794986.sbl utility::delaythread(2, &utility::function_32b24db3127bff40, "audio", "on");
}

function private function_aa04f0de7fd161cc() {
  self endon(#"death");
  level.firefly_ww_quest endon(#"is_ww_picked_up");

  while(!level.firefly_ww_quest utility::ent_flag("is_ww_picked_up")) {
    foreach(player in level.players) {
      if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(player) && player hasweapon(self.weaponobj)) {
        self disablescriptableplayeruse(player);
        continue;
      }

      self enablescriptableplayeruse(player);
    }

    wait 1;
  }
}

function private function_82b78368b531569() {
  level endon(#"game_ended");
  level.firefly_ww_quest endon(#"is_ww_picked_up");

  if(!level.firefly_ww_quest utility::ent_flag("wwq_first_time_completed") || !level zm_sat_firefly::function_24006873400b7a8()) {
    return;
  }

  while(!level.firefly_ww_quest utility::ent_flag("is_ww_picked_up")) {
    if(function_3343f083309374e3()) {
      if(!level.firefly_ww_quest utility::ent_flag("wwq_guidance_finished")) {
        level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2628b3662d042f0c");
        level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
        var_fe0e62bba060478e = level zm_sat_firefly::function_24006873400b7a8() ? #"complete" : #"hash_ab5d1400594ebb61";
        level zm_quest::function_fba942a1cfd85f5d(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", var_fe0e62bba060478e);
        level.firefly_ww_quest utility::ent_flag_set("wwq_guidance_finished");
        level thread namespace_8d3fb147d606cf6::function_51f12524c830dd09();
        level thread namespace_c01227ee606ca6fb::function_51f12524c830dd09();
      }
    } else if(level.firefly_ww_quest utility::ent_flag("wwq_guidance_finished")) {
      level.firefly_ww_quest utility::ent_flag_clear("wwq_guidance_finished");
      level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2628b3662d042f0c");
      level zm_quest::function_fb3af5600f6a9441(2, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_2628b3662d042f0c");
      level thread function_51f12524c830dd09();
    }

    wait 2;
  }
}

function private function_2da6f99d19c4ee28(org = (0, 0, 0), ang = (0, 0, 0)) {
  fx_tag = utility::spawn_tag_origin(org, ang);
  fx_tag endon(#"death");
  fx_tag show();
  playFXOnTag(level._effect["ww_teleport"], fx_tag, "tag_origin");
  wait 3;
  stopFXOnTag(level._effect["ww_teleport"], fx_tag, "tag_origin");

  if(fx_tag) {
    fx_tag delete();
  }
}

function private function_c189445879836297(params) {
  if(!(isDefined(params) && isDefined(params.item.weaponobj) && isDefined(level.firefly_ww_quest.var_6c150f7629ea7156))) {
    return;
  }

  if(params.item != level.firefly_ww_quest.var_6c150f7629ea7156) {
    return;
  }

  if(isDefined(level.firefly_ww_quest.var_6c150f7629ea7156.linkedparent)) {
    level.firefly_ww_quest.var_6c150f7629ea7156 utility::scriptable_clearparententity();
  }

  level.firefly_ww_quest utility::delaythread(0.75, &namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47, #"hash_3afa14262bf24405", 0, self);
  level.firefly_ww_quest utility::ent_flag_set("is_ww_picked_up");
  level.firefly_ww_quest notify(#"is_ww_picked_up");
  level.firefly_ww_quest.var_6c150f7629ea7156 = params.item;
  level.firefly_ww_quest.var_8d5116d7a7572bc = self;
  level callback::add(#"player_item_drop", &function_afcf822b791cf2ad);
  self switchtoweaponimmediate(params.item.weaponobj);
}

function private function_afcf822b791cf2ad(params) {
  waitframe();

  if(!level.firefly_ww_quest utility::ent_flag("is_ww_picked_up")) {
    return;
  }

  if(!(isDefined(params) && isDefined(params.item.weaponobj) && isDefined(level.firefly_ww_quest.var_744bbf78fb616248))) {
    return;
  }

  if(params.item.weaponobj != level.firefly_ww_quest.var_744bbf78fb616248) {
    return;
  }

  if(self != level.firefly_ww_quest.var_8d5116d7a7572bc) {
    return;
  }

  level callback::remove(#"player_item_drop", &function_afcf822b791cf2ad);
  level.firefly_ww_quest endon(#"is_ww_picked_up");
  level.firefly_ww_quest.var_6c150f7629ea7156 = params.item;
  level.firefly_ww_quest.var_6c150f7629ea7156 function_7653c765b6c7b815();
  level.firefly_ww_quest.var_6c150f7629ea7156 enablescriptableplayeruse(level.firefly_ww_quest.var_8d5116d7a7572bc);
  wait 5;
  level thread function_2da6f99d19c4ee28(level.firefly_ww_quest.var_6c150f7629ea7156.origin);
  level.firefly_ww_quest.var_6c150f7629ea7156 = undefined;
  level.firefly_ww_quest.var_744bbf78fb616248 = undefined;

  if(params.item) {
    params.item freescriptable();
  }
}

function private function_250933da8d3acb42(b_skipped, var_97787b06ac7d7c0f) {
  var_56188aed30cdd4da = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"hash_2628b3662d042f0c");

  if(var_97787b06ac7d7c0f || b_skipped || var_56188aed30cdd4da.b_skipped || level zm_quest::function_73720cdf21c3cfd7(#"firefly_ww_quest", #"hash_10ac09cd1266e2e4")) {
    return;
  }

  foreach(player in level.players) {
    if(isalive(player) && level.firefly_ww_quest.var_1ccacaad7d794986.trigger && ispointinvolume(player.origin, level.firefly_ww_quest.var_1ccacaad7d794986.trigger)) {
      var_c23d3df539fa470a = getgroundposition(level.firefly_ww_quest.var_13f3df23852d9c5a[1].origin, 5);
      level thread namespace_af5a2e4a7277c1d::teleport_player(player, var_c23d3df539fa470a, player.angles);
    }
  }

  level thread function_51f12524c830dd09();
  wait 4;
  level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag_set("is_sc_active");
  level.firefly_ww_quest.var_1ccacaad7d794986 thread function_f8d3b8dee3b10254();
  level.firefly_ww_quest.var_1ccacaad7d794986 thread function_44ac8c1bc17fccf4();
  level.firefly_ww_quest.var_1ccacaad7d794986 utility::function_adae3a467e19ce3("is_sc_active");

  foreach(clip in level.firefly_ww_quest.var_d69e4eb311b10cc7) {
    clip connectpaths();
    clip notsolid();
  }

  if(!level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag("is_sc_complete")) {
    level zm_quest::function_317ab028e5aff982();
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_ww_quest", var_56188aed30cdd4da.ref);
    level waittill(#"never");
  }

  level thread function_51f12524c830dd09();
}

function private function_f8d3b8dee3b10254() {
  self.progress = 0;
  var_162e6ea6e6407c69 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin));

  if(!isDefined(var_162e6ea6e6407c69)) {
    var_162e6ea6e6407c69 = level.firefly_ww_quest.var_8d5116d7a7572bc zone_manager::get_current_zone();
  }

  var_259651d312d02011 = undefined;
  var_fa69bba90ee3aa = 0;
  wait 2;

  while(utility::ent_flag("is_sc_active") && var_fa69bba90ee3aa < 6) {
    if(isDefined(var_259651d312d02011)) {
      var_ab92adee957b096e = utility::function_6f5d2e1f1ff70482(gettime()) - var_259651d312d02011;

      if(var_ab92adee957b096e < 0.5) {
        waitframe();
        continue;
      }
    }

    var_259651d312d02011 = utility::function_6f5d2e1f1ff70482(gettime());
    var_1fcaa9d65aab7c5 = level.firefly_ww_quest.var_b023ec842afe3dd6[var_fa69bba90ee3aa];
    link = utility::spawn_model("tag_origin", var_1fcaa9d65aab7c5.sbl.origin, vectortoangles((0, 0, 1)));

    if(isDefined(var_1fcaa9d65aab7c5.sbl.linkedparent)) {
      var_1fcaa9d65aab7c5.sbl utility::scriptable_clearparententity();
    }

    var_1fcaa9d65aab7c5.sbl utility::scriptable_setparententity(link);
    link.origin = level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin;
    link.angles = level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.angles;
    var_1fcaa9d65aab7c5.sbl utility::function_32b24db3127bff40("model", "traveling");
    path_array = [level.firefly_ww_quest.var_13f3df23852d9c5a[0].origin, level.firefly_ww_quest.var_13f3df23852d9c5a[1].origin, var_1fcaa9d65aab7c5.origin];
    link utility::function_2159dd4196ff4b81(path_array, 1, 1, 0, 1, 1, 0.5, istrue(level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad));

    if(isDefined(var_1fcaa9d65aab7c5.sbl.linkedparent)) {
      link.angles = var_1fcaa9d65aab7c5.angles;
      var_1fcaa9d65aab7c5.sbl utility::scriptable_clearparententity();
    }

    link delete();
    var_1fcaa9d65aab7c5.sbl utility::ent_flag_clear("fireflyww_is_retrieved");
    var_1fcaa9d65aab7c5 thread function_cb9ce5e40645338c();
    var_1fcaa9d65aab7c5.sbl utility::function_32b24db3127bff40("model", "ready");
    var_1fcaa9d65aab7c5.sbl utility::function_32b24db3127bff40("ping", "idle");

    if(utility::ent_flag("is_sc_active") && var_fa69bba90ee3aa < 6) {
      level thread function_51f12524c830dd09();
    }

    var_fa69bba90ee3aa++;
    var_6ef24e4613588a04 = var_fa69bba90ee3aa / 6;

    if(var_6ef24e4613588a04 >= 0.333333 && !utility::ent_flag("is_sc_spawn_start")) {
      utility::ent_flag_set("is_sc_spawn_start");
      thread function_d02f207fbace53ba(500, 120, var_162e6ea6e6407c69, "sc_event", 800, undefined, "is_sc_active", 1, 3.75, 15, undefined, self.sbl.origin);
    }
  }

  utility::function_adae3a467e19ce3("is_sc_active");
  utility::ent_flag_clear("is_sc_spawn_start");

  foreach(var_1fcaa9d65aab7c5 in level.firefly_ww_quest.var_b023ec842afe3dd6) {
    var_1fcaa9d65aab7c5.sbl utility::ent_flag_set("reset");
    var_1fcaa9d65aab7c5 thread function_cb9ce5e40645338c();
  }
}

function private function_cb9ce5e40645338c() {
  self notify(#"hash_9511982451c9f085");
  self endon(#"hash_9511982451c9f085");
  level endon(#"game_ended");
  self.sbl endon(#"death");

  while(!self.sbl utility::ent_flag("reset")) {
    if(self.sbl.var_3542eed684e39d18) {
      self.sbl utility::function_32b24db3127bff40("model", "traveling_nofx");
      break;
    }

    waitframe();
  }

  result = self.sbl utility::function_e2baa5896d5756cc(["reset", "fireflyww_is_retrieved"]);

  if(isDefined(self.sbl.linkedparent)) {
    self.sbl utility::scriptable_clearparententity();
  }

  if(level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag("is_sc_active") && result == "fireflyww_is_retrieved") {
    if(isalive(level.firefly_ww_quest.var_8d5116d7a7572bc)) {
      level.firefly_ww_quest thread namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47(#"hash_6ab9faf612440ca8", -1, level.firefly_ww_quest.var_8d5116d7a7572bc, #"bc_flavor_player_positive");
    }

    level.firefly_ww_quest.var_1ccacaad7d794986.progress++;
    level zm_quest::function_9f49b2a045ece8ae(level.firefly_ww_quest.var_1ccacaad7d794986.progress, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    level thread function_51f12524c830dd09();
  } else if(!level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag("is_sc_complete")) {
    link = utility::spawn_model("tag_origin", self.sbl.origin, self.sbl.angles);
    self.sbl utility::scriptable_setparententity(link);
    self.sbl utility::function_32b24db3127bff40("model", "traveling");
    path_array = [self.origin, level.firefly_ww_quest.var_13f3df23852d9c5a[1].origin, level.firefly_ww_quest.var_13f3df23852d9c5a[0].origin];
    link utility::function_2159dd4196ff4b81(path_array, 1, 1, 0, 1, 1, 0.5, istrue(level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad));

    if(isDefined(self.sbl.linkedparent)) {
      link.origin = level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin;
      link.angles = level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.angles;
      self.sbl utility::scriptable_clearparententity();
    }

    link delete();
  }

  self.sbl utility::function_32b24db3127bff40("model", "default");
  self.sbl utility::function_32b24db3127bff40("ping", "off");
  self.sbl utility::ent_flag_clear("reset");
}

function private function_44ac8c1bc17fccf4() {
  level endon(#"game_ended");
  level notify(#"sc_event");
  var_8d5116d7a7572bc = level.firefly_ww_quest.var_8d5116d7a7572bc;

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    level zm_quest::function_fba942a1cfd85f5d(1, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    level zm_quest::function_fb3af5600f6a9441(2, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    level zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
  }

  var_162e6ea6e6407c69 = zone_manager::function_90e5c3e2272b0130(getclosestpointonnavmesh(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin));

  if(!isDefined(var_162e6ea6e6407c69)) {
    var_162e6ea6e6407c69 = var_8d5116d7a7572bc zone_manager::get_current_zone();
  }

  var_5b0873410dc7a173 = zone_manager::function_91bf10cdf9f58492(var_162e6ea6e6407c69.zone_name);
  level musicbank_utility::function_5aca66c390aa347d(var_5b0873410dc7a173, #"hash_48842b7a7bb9bd25");
  var_427b3d2c2f8fb546 = utility::function_6f5d2e1f1ff70482(gettime());

  while(true) {
    var_cb0209b713fe3e13 = utility::function_6f5d2e1f1ff70482(gettime()) - var_427b3d2c2f8fb546;

    if(var_cb0209b713fe3e13 > 120) {
      logstring("<dev string:x121>");

      break;
    }

    if(!isalive(var_8d5116d7a7572bc) || player::isinlaststand(var_8d5116d7a7572bc)) {
      logstring("<dev string:x14c>");

      break;
    }

    if(!isDefined(level.firefly_ww_quest.var_744bbf78fb616248)) {
      logstring("<dev string:x192>");

      break;
    }

    if(var_8d5116d7a7572bc.var_946d3fe38a85ecfb) {
      var_8d5116d7a7572bc.var_cb1f8edf70251de = level.firefly_ww_quest.var_744bbf78fb616248;
      var_8d5116d7a7572bc callback::remove(#"hash_d558db2dac47d5f7", &function_e2dad1e3b1d361cd);
      var_8d5116d7a7572bc callback::add(#"hash_d558db2dac47d5f7", &function_e2dad1e3b1d361cd);

      logstring("<dev string:x1f2>");

      break;
    }

    if(var_8d5116d7a7572bc bgb::is_active("anywhere_but_here")) {
      logstring("<dev string:x236>");

      break;
    }

    var_9764a587d92077ea = getplayersandaiarrayinradius(self.sbl.origin, 172);

    if(!arraycontains(var_9764a587d92077ea, var_8d5116d7a7572bc)) {
      logstring("<dev string:x273>");

      break;
    }

    if(self.progress >= 6) {
      if(level zm_sat_firefly::function_24006873400b7a8()) {
        wait 1.5;
      }

      utility::ent_flag_set("is_sc_complete");
      break;
    }

    wait 0.5;
  }

  level.firefly_ww_quest.var_1ccacaad7d794986.sbl utility::function_32b24db3127bff40("reveal", "hide");
  level.firefly_ww_quest.var_1ccacaad7d794986.sbl utility::function_32b24db3127bff40("audio", "stop");
  level.firefly_ww_quest.var_7e1e72ff34455acc.sbl utility::function_32b24db3127bff40("fx", "blast");
  level musicbank_utility::function_4f253fd35ec68cbc(level.players, #"hash_48842b7a7bb9bd25");
  var_5b0873410dc7a173 = zone_manager::function_91bf10cdf9f58492(var_162e6ea6e6407c69.zone_name);

  foreach(player in var_5b0873410dc7a173) {
    player val::reset("sc_event", "round_spawning_ignore_player");
  }

  level callback::remove(#"player_item_drop", &function_afcf822b791cf2ad);
  level callback::remove("zone_changed", &function_193ef20f45479e53, var_162e6ea6e6407c69);
  level thread utility::delaythreadendon(8, "sc_event", &zone_spawner::function_8a020f24a3b73c79, var_162e6ea6e6407c69.zone_name);

  if(!utility::ent_flag("is_sc_complete")) {
    if(!level.firefly_ww_quest.var_47cc729e70a5601a.var_8e4cc1db01952c7) {
      level thread function_7544b009dd330759(0, player, level.firefly_ww_quest.var_47cc729e70a5601a.var_8e4cc1db01952c7);
    }

    playsoundatpos(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, #"evt_wwq_vault_defend_fail");

    if(isalive(var_8d5116d7a7572bc)) {
      var_8d5116d7a7572bc.var_b4b5b6ea04345176 = player::isinlaststand(var_8d5116d7a7572bc);

      if(isDefined(level.firefly_ww_quest.var_744bbf78fb616248) && !var_8d5116d7a7572bc.var_e39ecdb6e8092826) {
        var_8d5116d7a7572bc inventory_utility::_takeweapon(level.firefly_ww_quest.var_744bbf78fb616248);
        level.firefly_ww_quest.var_744bbf78fb616248 = undefined;
      }

      if(!player::isinlaststand(var_8d5116d7a7572bc) && !var_8d5116d7a7572bc.var_e39ecdb6e8092826 && !var_8d5116d7a7572bc.var_758feed359019083 && !var_8d5116d7a7572bc isswitchingweapon() && !var_8d5116d7a7572bc isgestureplaying()) {
        var_8d5116d7a7572bc inventory_utility::forcevalidweapon();
      }

      level.firefly_ww_quest.var_8d5116d7a7572bc = undefined;
    }

    level.firefly_ww_quest utility::ent_flag_clear("is_ww_picked_up");
    level.firefly_ww_quest utility::ent_flag_set("showing_failure_ui");
    level zm_quest::function_fb3af5600f6a9441(3, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    level zm_quest::function_9f49b2a045ece8ae(0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    level.firefly_ww_quest utility::delaythread(2, &zm_quest::function_fb3af5600f6a9441, 0, 1, level.var_7cdd031e33789da7[#"hash_8349e4f4e364941b"] && zm_sat_firefly::function_24006873400b7a8() ? #"hash_8349e4f4e364941b" : #"firefly_ww_quest", #"hash_ab5d1400594ebb61");
    level.firefly_ww_quest utility::delaythread(2, &utility::ent_flag_clear, "showing_failure_ui");
    level thread function_2da6f99d19c4ee28(level.firefly_ww_quest.var_7da8436789fe3152.baseorigin);
    level utility::waittill_notify_or_timeout_return("on_round_end", 2);

    if(common_item::items_isenabled() && (!isalive(var_8d5116d7a7572bc) || !level.firefly_ww_quest.var_744bbf78fb616248 || var_8d5116d7a7572bc.var_946d3fe38a85ecfb)) {
      spawnoptions = common_item::function_bc5ff2958b71a708(level.firefly_ww_quest.var_48048aed4574f572, level.firefly_ww_quest.var_1d5d2bed26821e5c);
      spawnoptions.var_fd47e835523b473f = 1;
      spawnoptions.var_5fa61841e327b2c8 = 1;
      spawnoptions.dropradiusscale = 16;
      spawnoptions.critical = 1;
      item_weapon = item_weapon::function_b960bc85ea91de14(level.firefly_ww_quest.var_77d66e21d01c77bb, spawnoptions);
      level.firefly_ww_quest.var_744bbf78fb616248 = item_weapon.weaponobj;
      level.firefly_ww_quest.var_6c150f7629ea7156 = item_weapon;
    }

    if(isDefined(level.firefly_ww_quest.var_6c150f7629ea7156) && isDefined(level.firefly_ww_quest.var_6c150f7629ea7156.weaponobj)) {
      level namespace_5b17cb78d88b124c::function_2c1c775b372991b0(0, undefined, undefined, undefined, [level.firefly_ww_quest.var_6c150f7629ea7156]);
      level.firefly_ww_quest.var_6c150f7629ea7156 utility::delaycall(0.07, &function_7653c765b6c7b815);
    }

    level thread function_51f12524c830dd09();
    utility::ent_flag_set("is_on_cooldown");
    utility::ent_flag_clear("is_sc_active");
    level.firefly_ww_quest.var_7e1e72ff34455acc utility::ent_flag_set("ww_in_v");

    if(level zm_quest::function_b0a5181ebe7bb905()) {
      wait 10;
    } else {
      level waittill(#"on_round_end");
    }

    utility::ent_flag_clear("is_on_cooldown");

    if(isDefined(level.firefly_ww_quest.var_6c150f7629ea7156) && isDefined(level.firefly_ww_quest.var_6c150f7629ea7156.weaponobj)) {
      level.firefly_ww_quest.var_6c150f7629ea7156 notify(#"hash_72bd7c04e732c09c");
      level.firefly_ww_quest.var_6c150f7629ea7156 thread function_aa04f0de7fd161cc();
    }

    return;
  }

  playsoundatpos(level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin, #"hash_f5cadf7f51d06428");
  utility::ent_flag_clear("is_sc_active");
}

function private function_193ef20f45479e53(params, var_162e6ea6e6407c69) {
  if(!isalive(self)) {
    return;
  }

  var_77898ab40e53d0ae = params.zone_struct;

  if(var_162e6ea6e6407c69.zone_name == var_77898ab40e53d0ae.zone_name) {
    val::set("sc_event", "round_spawning_ignore_player", 1);
    return;
  }

  val::reset("sc_event", "round_spawning_ignore_player");
}

function private function_e2dad1e3b1d361cd(params) {
  if(!isalive(self) && isDefined(self.var_cb1f8edf70251de)) {
    return;
  }

  inventory_utility::_takeweapon(self.var_cb1f8edf70251de);
  self.var_cb1f8edf70251de = undefined;
  inventory_utility::forcevalidweapon(self.primaryweapons[0]);
  callback::remove(#"hash_d558db2dac47d5f7", &function_e2dad1e3b1d361cd);
}

function private function_d320084b93d98117(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level zm_quest::function_317ab028e5aff982();
  }

  level thread zm_quest::function_ad7936cf139a7fd7(12);
  level magicbox::function_6c4ffb8218367c4b(%"hash_e5db3b642aea010", 4);
  level magicbox::function_2e49cd8681e36211(0);

  foreach(player in level.players) {
    player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_firefly_artifact_5");
  }

  level.firefly_ww_quest.var_1ccacaad7d794986 utility::ent_flag_set("is_sc_complete");
  level.firefly_ww_quest utility::delaythread(2, &namespace_c01227ee606ca6fb::function_51f12524c830dd09);
  level.firefly_ww_quest utility::delaythread(2, &utility::ent_flag_set, "wwq_guidance_finished");
  level.firefly_ww_quest utility::ent_flag_set("wwq_first_time_completed");
  level thread function_81b5d6dfef068a01();
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_ww_quest", #"hash_10ac09cd1266e2e4", 1);
  level callback::remove(#"player_used_item", &function_c189445879836297);
}

function private function_81b5d6dfef068a01() {
  player = level.firefly_ww_quest.var_8d5116d7a7572bc;

  if(!isPlayer(player)) {
    player = level.players[0];
  }

  zm_quest::function_8934bb2a9028bdc5();
  wait 1;
  level.firefly_ww_quest namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47(#"hash_86fdd551c833af59", -1, player, #"hash_5212ed7ec42f115a");

  if(!level.firefly_ww_quest.var_4e3217aa99440872) {
    level.firefly_ww_quest.var_4e3217aa99440872 = 1;
    wait 5;
    zm_quest::function_841ccde84941aafa([#"hash_e3a088adc861cd25"]);
    level.firefly_ww_quest namespace_ee72e39a7ee4cbdf::function_f03330a037a88f47(#"hash_e3a088adc861cd25", -1);
  }
}

function private function_813030dca4a9352e(b_skipped, var_97787b06ac7d7c0f) {
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_ww_quest", #"hash_9227e1eff29cebb3", 1);

  if(!level callback::exists(#"player_death", &function_674f565359a341d1)) {
    level callback::add(#"player_death", &function_674f565359a341d1);
  }

  if(!level callback::exists(#"player_disconnect", &function_674f565359a341d1)) {
    level callback::add(#"player_disconnect", &function_674f565359a341d1);
  }

  if(!level callback::exists(#"player_item_drop", &function_c855f7617917942e)) {
    level callback::add(#"player_item_drop", &function_c855f7617917942e);
  }

  level.firefly_ww_quest utility::ent_flag_wait("is_ww_resp");
  level.firefly_ww_quest utility::ent_flag_clear("is_ww_resp");
  level callback::remove(#"player_death", &function_674f565359a341d1);
  level callback::remove(#"player_disconnect", &function_674f565359a341d1);
  level callback::remove(#"player_item_drop", &function_c855f7617917942e);
  level zm_quest::function_6265be8d0549e1b1(#"firefly_ww_quest", #"hash_9227e1eff29cebb3");
  level zm_quest::function_6265be8d0549e1b1(#"firefly_ww_quest", #"hash_10ac09cd1266e2e4");
  level.firefly_ww_quest.var_6c150f7629ea7156 = undefined;
  level.firefly_ww_quest.var_744bbf78fb616248 = undefined;
  var_56188aed30cdd4da = level zm_quest::function_878e500f7d327f32(#"firefly_ww_quest", #"hash_2628b3662d042f0c");
  level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_ww_quest", var_56188aed30cdd4da.ref);
  level waittill(#"never");
}

function private function_674f565359a341d1(sparams) {
  player = sparams.victim ?? self;

  if(player function_3343f083309374e3() || level.firefly_ww_quest.var_b60c1fd3b1677216.size > 0) {
    return;
  }

  level.firefly_ww_quest utility::ent_flag_set("is_ww_resp");

  logstring("<dev string:x2bb>");

  iprintlnbold("<dev string:x2bb>");
}

function private function_c855f7617917942e(sparams) {
  waitframe();

  if(sparams.item.weaponobj.basename != "sat_ww_firefly_zm") {
    return;
  }

  if(!isDefined(level.firefly_ww_quest.var_b60c1fd3b1677216)) {
    level.firefly_ww_quest.var_b60c1fd3b1677216 = [];
  }

  level.firefly_ww_quest.var_b60c1fd3b1677216[level.firefly_ww_quest.var_b60c1fd3b1677216.size] = sparams.item;
  sparams.item waittill(#"death");

  if(function_3343f083309374e3() || sparams.item.pickedup) {
    level.firefly_ww_quest.var_b60c1fd3b1677216 = arrayremove(level.firefly_ww_quest.var_b60c1fd3b1677216, sparams.item);
    return;
  }

  level.firefly_ww_quest utility::ent_flag_set("is_ww_resp");

  logstring("<dev string:x2f8>");

  iprintlnbold("<dev string:x2f8>");
}

function private function_3343f083309374e3() {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    foreach(weapon in player.weaponlist) {
      if(weapon.basename != "sat_ww_firefly_zm") {
        continue;
      }

      if(self == player) {
        continue;
      }

      return true;
    }
  }

  return false;
}

function function_ba9bca63f7295a67() {
  if(!level.firefly_ww_quest.var_7e1e72ff34455acc.sbl) {
    return;
  }

  level.firefly_ww_quest.var_4734fc996f874eff = spawnStruct();

  if(!isDefined(level.firefly_ww_quest.var_4734fc996f874eff.var_3c53e6bf591666f3)) {
    level.firefly_ww_quest.var_4734fc996f874eff.var_3c53e6bf591666f3 = 1;
  }

  if(!isDefined(level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad)) {
    level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad = 0;
  }

  zm_quest::function_bc99f123a684344f(#"firefly_ww_quest");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x338>", "<dev string:x353>", &function_4c3f2d6c20077019);
  zm_quest::function_c1400a2f4670c23f();

  foreach(step in level.firefly_ww_quest.steps) {
    zm_quest::function_1b5b11caffa04d9a(#"firefly_ww_quest", step.ref);

    switch (step.index) {
      case 1:
      case 2:
      case 3:
        path = "<dev string:x369>";
        var_3e012a6d0afcac8c = level.firefly_ww_quest.var_f9f72736451013bb.origin;
        devgui::function_cd4e263c1f3018ae(path, "<dev string:x385>" + var_3e012a6d0afcac8c[0] + "<dev string:x396>" + var_3e012a6d0afcac8c[1] + "<dev string:x396>" + var_3e012a6d0afcac8c[2], &function_82d34688b32c0fb);
        break;
      case 4:
        path = "<dev string:x398>";
        var_3e012a6d0afcac8c = getclosestpointonnavmesh(level.firefly_ww_quest.var_c1f736e2f66ad165.origin);
        devgui::function_cd4e263c1f3018ae(path, "<dev string:x385>" + var_3e012a6d0afcac8c[0] + "<dev string:x396>" + var_3e012a6d0afcac8c[1] + "<dev string:x396>" + var_3e012a6d0afcac8c[2], &function_82d34688b32c0fb);
        path = "<dev string:x3ba>";
        var_3e012a6d0afcac8c = getclosestpointonnavmesh(level.firefly_ww_quest.var_e923a8986534e479.origin);
        devgui::function_cd4e263c1f3018ae(path, "<dev string:x385>" + var_3e012a6d0afcac8c[0] + "<dev string:x396>" + var_3e012a6d0afcac8c[1] + "<dev string:x396>" + var_3e012a6d0afcac8c[2], &function_82d34688b32c0fb);
        path = "<dev string:x3d5>";
        var_3e012a6d0afcac8c = getclosestpointonnavmesh(level.firefly_ww_quest.var_ebc7351f6a37a33e.origin);
        devgui::function_cd4e263c1f3018ae(path, "<dev string:x385>" + var_3e012a6d0afcac8c[0] + "<dev string:x396>" + var_3e012a6d0afcac8c[1] + "<dev string:x396>" + var_3e012a6d0afcac8c[2], &function_82d34688b32c0fb);
        devgui::function_cd4e263c1f3018ae("<dev string:x3f0>", "<dev string:x402>", &function_a4780d2bb3c1eea6);
        devgui::function_cd4e263c1f3018ae("<dev string:x414>", "<dev string:x426>", &function_a4780d2bb3c1eea6);
        devgui::function_cd4e263c1f3018ae("<dev string:x438>", "<dev string:x44a>", &function_a4780d2bb3c1eea6);
        devgui::function_cd4e263c1f3018ae("<dev string:x45c>", "<dev string:x46b>", &function_dc6eb903454306e4);
        break;
      case 7:
        devgui::function_cd4e263c1f3018ae("<dev string:x47b>", "<dev string:x48e>", &function_bf04bc2bcd54fc49);
      default:
        path = "<dev string:x4a2>";
        var_3e012a6d0afcac8c = level.firefly_ww_quest.var_7e1e72ff34455acc.sbl.origin;
        devgui::function_cd4e263c1f3018ae(path, "<dev string:x385>" + var_3e012a6d0afcac8c[0] + "<dev string:x396>" + var_3e012a6d0afcac8c[1] + "<dev string:x396>" + var_3e012a6d0afcac8c[2], &function_82d34688b32c0fb);
        break;
    }

    zm_quest::function_394bdba74beda0aa();
  }
}

function private function_82d34688b32c0fb(params) {
  x = float(params[0]);
  y = float(params[1]);
  z = float(params[2]);
  var_3e012a6d0afcac8c = (x, y, z);
  var_bd04bf9737ce7846 = getclosestpointonnavmesh(var_3e012a6d0afcac8c);
  player = level.players[0];
  player setOrigin(var_bd04bf9737ce7846);
}

function private function_4c3f2d6c20077019() {
  level.firefly_ww_quest.var_4734fc996f874eff.var_3c53e6bf591666f3 = !level.firefly_ww_quest.var_4734fc996f874eff.var_3c53e6bf591666f3;

  iprintlnbold("<dev string:x4b7>" + level.firefly_ww_quest.var_4734fc996f874eff.var_3c53e6bf591666f3);
}

function private function_a4780d2bb3c1eea6(params) {
  progress = params[0];
  level.firefly_ww_quest.var_7beabd5eecea599c.progress = int(progress);
  level.firefly_ww_quest.var_7beabd5eecea599c.var_76b6631efede5b76 = 1;
  var_fd69de40e7527157 = level.firefly_ww_quest.steps[4];
  var_70f7be3d8d6aeed4 = [var_fd69de40e7527157.ref];
  zm_quest::function_11b75e2232ce3d4(var_70f7be3d8d6aeed4);
  zm_quest::function_317ab028e5aff982();
  level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_ww_quest", var_fd69de40e7527157.ref);
}

function private function_bf04bc2bcd54fc49(params) {
  level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad = !level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad;

  iprintlnbold("<dev string:x4b7>" + level.firefly_ww_quest.var_4734fc996f874eff.var_c8f9a0cee2aaf3ad);
}

function private function_dc6eb903454306e4(params) {
  level.firefly_ww_quest utility::ent_flag_set("<dev string:x4d0>");
  level.firefly_ww_quest utility::delaythread(2, &utility::ent_flag_clear, "<dev string:x4d0>");

  iprintlnbold("<dev string:x4e1>");
}

# /