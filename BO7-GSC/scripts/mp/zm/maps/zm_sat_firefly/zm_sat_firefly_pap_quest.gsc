/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_pap_quest.gsc
**************************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_interaction.gsc;
#using script_2345a75c9a066520;
#using scripts\mp\interaction.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_script_garage.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;

#namespace namespace_9d47e1ec96f27741;

function init() {
  level thread function_277e591e97d5d692();
  level._effect["generator_blast"] = loadfxasset("vfx_t10_levels_zm_quartz_clearing_blast");

  if(!(isusingmatchrulesdata() && getmatchrulesdata("zmData", "papQuest"))) {
    if(utility::issharedfuncdefined(#"firefly_pap_quest", #"hash_c87b411e7826157c")) {
      level thread utility::callsharedfunc(#"firefly_pap_quest", #"hash_c87b411e7826157c");
      return;
    }

    level thread function_b354eae9b61a5138();
    return;
  }

  level utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_db077913b65c7469", &function_955343f02c6a448f);
  level utility::registersharedfunc(#"firefly_pap_quest", #"hash_dd921d8e3237e83a", &function_5c8cae29c3778e59);
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_firefly_script_quest_pap_cs_completed");
  level.var_4167c56f077e1806 = zm_quest::get_quest(#"firefly_pap_quest");
  zm_quest::register_quest_step(#"firefly_pap_quest", #"find_tedd", &function_ea341c314dc1aadc, &function_43ef8d1264a156d3);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"grab_tedd", &function_ea341f314dc1b175, &function_43ef8e1264a15906);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_173b90792d621e7b", &function_ea341e314dc1af42, &function_43ef8f1264a15b39);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_58b1560ac31a150f", &function_ea3419314dc1a443, &function_43ef901264a15d6c);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_58b1570ac31a16c2", &function_ea3418314dc1a210, &function_43ef911264a15f9f);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_77439cafa364fc99", &function_ea341b314dc1a8a9, &function_43ef921264a161d2);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_cadac07a2223c10b", &function_ea341a314dc1a676, &function_43ef931264a16405);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_5e0384efb03fb23d", &function_ea3424314dc1bc74, &function_43ef951264a1686b);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_9d836a50954dd2a5", &function_d244ed6e00eae737, &function_92a21734ed21306);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_5d0575e20f0d331b", &function_d244ee6e00eae96a, &function_92a20734ed210d3);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_75327ace4466fad5", &function_d244ef6e00eaeb9d, &function_92a1f734ed20ea0);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_4800dee03659d19e", &function_d244e96e00eade6b, &function_92a25734ed21bd2);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_b17f76ec152a269b", &function_d244eb6e00eae2d1, &function_92a23734ed2176c);
  zm_quest::register_quest_step(#"firefly_pap_quest", #"hash_173b91792d62202e", &function_d244e46e00ead36c, &function_92a2a734ed226d1);
  level.var_759d027eca7a10d1 = zm_quest::get_quest(#"hash_9deee04807c7b80c");
  zm_quest::register_quest_step(#"hash_9deee04807c7b80c", #"hash_10dae9b1ebcb78e5", &function_6a64790c2f45edb3, &function_5633a9780ace8c72);
  zm_quest::register_quest_step(#"hash_9deee04807c7b80c", #"clear_infestation", &function_6a647a0c2f45efe6, &function_5633a8780ace8a3f);
  zm_quest::register_quest_step(#"hash_9deee04807c7b80c", #"flip_power_switch", &function_6a647b0c2f45f219, &function_5633a7780ace880c);
  level thread function_986f70d2077edce1();
  level callback::add(#"player_connect", &on_player_connect);

  if(level.var_4167c56f077e1806.completed == 0) {
    level val::set("task_firefly_pap", "task_logic_activate", 0);
  }

  function_fbcd0e33e7b97bd2();
}

function private function_277e591e97d5d692() {
  level endon(#"game_ended");
  level utility::flag_set("power_on");
  level utility::flag_wait("open_sesame");

  if(getdvarint(@ "hash_5f0836c6f2287300", 1)) {
    level function_4f30728f9d7763b8();

    foreach(step in level.var_4167c56f077e1806.steps) {
      level zm_quest::function_e65609834444650c(step, 0);
    }

    level thread namespace_5ce9a33f888d9be5::function_d897dbe501977ee4();
    level thread namespace_dfdafd23f30f0cfc::function_4aaca8864b49d3b7();
  } else if(level.var_4167c56f077e1806) {
    foreach(step in level.var_4167c56f077e1806.steps) {
      level zm_quest::function_e65609834444650c(step, 0);
    }
  }

  level utility::flag_set("power_on1");
  level utility::flag_set("power_on2");
  level utility::flag_set("power_on3");
  activateworldevent("we_lgt_power_on_ashwood");
  activateworldevent("we_lgt_power_on_cabin");
  activateworldevent("we_lgt_power_on_farm");
}

function private function_4f30728f9d7763b8() {
  foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
    Generator function_20189923a1c8d801(1);
    Generator function_94f74113fccf9241(undefined, 1);
  }
}

function private function_986f70d2077edce1() {
  level endon(#"game_ended");
  level.var_1f0b531f139f7db0 = 1;
  level function_61c9b769dce4cfea();
  level callback::add(#"player_connect", &function_1d7dc6ccd0163192);
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"firefly_pap_quest");
  level thread zm_quest::start_quest(#"hash_9deee04807c7b80c");
}

function private function_61c9b769dce4cfea() {
  level.var_4167c56f077e1806.var_fce0c3e197569778 = [];
  level.var_4167c56f077e1806.var_a3e31c6af9c21d0c = [];
  level thread function_cc27ea6e90481be();
  level thread function_3dda3630e8e4bdb5();
  level thread function_b4ae20daa5051b05();
  level thread function_fcfb9d7c9720b6da();
}

function private function_cc27ea6e90481be() {
  level endon(#"game_ended");
  level utility::flag_wait("common_items_init");
  level utility::flag_wait("items_database_init");
  var_7e65eb02bfdf2f8a = utility::getStruct("pap_drain_grate", "targetname");
  level.var_4167c56f077e1806.var_b95b6a86019e33dc = spawnscriptable(%"zm_sat_firefly_pap_sewer_grate", var_7e65eb02bfdf2f8a.origin, var_7e65eb02bfdf2f8a.angles);
  var_acd33a16ae5cb413 = utility::getStruct("tedd_head_spawn", "targetname");
  itembundle = getscriptbundle(%"hash_77e9d6437336e65b");
  spawnoptions = common_item::function_bc5ff2958b71a708(var_acd33a16ae5cb413.origin, var_acd33a16ae5cb413.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  positioningdata = common_item::function_b4bee4333994e45a(var_acd33a16ae5cb413.origin, var_acd33a16ae5cb413.angles);
  level.var_4167c56f077e1806.var_6d015a0ee195982d = common_item::function_2352d25db9e97696(itembundle, 1, positioningdata, spawnoptions);
  level.var_4167c56f077e1806.var_6d015a0ee195982d setscriptablepartstate("zmloot_quest_firefly_pap_tedd", "unusable");
  level.var_4167c56f077e1806.var_6d015a0ee195982d.disable_dragged = 1;
  level.var_4167c56f077e1806.var_acd33a16ae5cb413 = var_acd33a16ae5cb413;
  level.var_4167c56f077e1806.var_65d91ede50a64fd7 = utility::function_1808878d1c511ce8(var_acd33a16ae5cb413.origin, var_acd33a16ae5cb413.angles);
  level callback::add("quest_item_used", &function_e99281cd62b2a486);
  level.var_4167c56f077e1806.var_6d015a0ee195982d thread function_a2f0e0447c2c1e0e();
}

function private function_b354eae9b61a5138() {
  level.var_4167c56f077e1806 = spawnStruct();
  level thread function_50c7b9d446723569();
  level thread function_d506f6bdc0198dca();
  level thread function_7558e3f6107eac5a();
  level thread function_e168acc075c9b365();
}

function private function_50c7b9d446723569() {
  level utility::flag_wait("common_items_init");
  level utility::flag_wait("items_database_init");
  var_7e65eb02bfdf2f8a = utility::getStruct("pap_drain_grate", "targetname");
  level.var_4167c56f077e1806.var_b95b6a86019e33dc = spawnscriptable(%"zm_sat_firefly_pap_sewer_grate", var_7e65eb02bfdf2f8a.origin, var_7e65eb02bfdf2f8a.angles);
  var_acd33a16ae5cb413 = utility::getStruct("tedd_head_spawn", "targetname");
  itembundle = getscriptbundle(%"hash_77e9d6437336e65b");
  spawnoptions = common_item::function_bc5ff2958b71a708(var_acd33a16ae5cb413.origin, var_acd33a16ae5cb413.angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.dropradiusscale = 0;
  spawnoptions.critical = 1;
  positioningdata = common_item::function_b4bee4333994e45a(var_acd33a16ae5cb413.origin, var_acd33a16ae5cb413.angles);
  level.var_4167c56f077e1806.var_6d015a0ee195982d = common_item::function_2352d25db9e97696(itembundle, 1, positioningdata, spawnoptions);
  level.var_4167c56f077e1806.var_6d015a0ee195982d setscriptablepartstate("zmloot_quest_firefly_pap_tedd", "unusable");
  level.var_4167c56f077e1806.var_6d015a0ee195982d.disable_dragged = 1;
  level.var_4167c56f077e1806.var_acd33a16ae5cb413 = var_acd33a16ae5cb413;
}

function private function_d506f6bdc0198dca() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");
  var_3f946f362023172 = getnoentvolumearray("pap_wood_barrier_trig", #targetname);
  var_c54aa7f2ae6c37f3 = utility::getStructArray("pap_wood_barrier", "targetname");

  foreach(struct in var_c54aa7f2ae6c37f3) {
    var_332e3744433bf2a = getEntArray(struct.target, #targetname);

    foreach(mdl in var_332e3744433bf2a) {
      var_a128fefc914016a3 = namespace_5ce9a33f888d9be5::function_b599e26a924c173b(mdl);

      foreach(trig in var_3f946f362023172) {
        var_ed7447cc1a106ad8 = getEnt(trig.target, #target);
        var_ed7447cc1a106ad8.var_a0d364b16ee53ab6 = &"";

        if(trig.target == struct.target) {
          trig.center_struct = struct;

          if(!isDefined(trig.var_80b057e698a00a7f)) {
            trig.var_80b057e698a00a7f = [];
          }

          trig.var_80b057e698a00a7f[trig.var_80b057e698a00a7f.size] = var_a128fefc914016a3;
        }
      }
    }
  }

  level utility::flag_set("firefly_pap_doors_init");
}

function private function_7558e3f6107eac5a() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  level.var_4167c56f077e1806.var_81f89aa28c631a5c = [];
  var_7781158486c6c66 = utility::getStructArray("aether_generator", "targetname");

  foreach(struct in var_7781158486c6c66) {
    var_a2dc001ae679b00b = utility::spawn_model(%"sat_zm_aether_energy_generator_main_on_fxanim", struct.origin, struct.angles);
    var_a2dc001ae679b00b setscriptablepartstate("fx", "on");
    var_222f2450b7c9d25e = utility::spawn_model(%"sat_zm_aether_energy_generator_main_fxanim", struct.origin, struct.angles);
    var_a2dc001ae679b00b.var_102002952a7f1925 = [];

    for(i = 1; i <= 3; i++) {
      origin = var_222f2450b7c9d25e gettagorigin("tag_generator_0" + int(i));
      angles = var_222f2450b7c9d25e gettagangles("tag_generator_0" + int(i));
      cylinder = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_cylinder", origin, angles);
      cylinder setscriptablepartstate("fx", "on");

      if(i == 2) {
        cylinder setscriptablepartstate("liquid", "liquid02");
      }

      if(i == 3) {
        cylinder setscriptablepartstate("liquid", "liquid03");
      }

      var_a2dc001ae679b00b.var_102002952a7f1925[var_a2dc001ae679b00b.var_102002952a7f1925.size] = cylinder;
    }

    var_222f2450b7c9d25e delete();
  }
}

function private function_e168acc075c9b365() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_b5809cfa7fb65f9 = utility::getStructArray("power_switch", "targetname");

  foreach(struct in var_b5809cfa7fb65f9) {
    if(struct.script_parameters == "lakefront") {
      var_f21589e51c3a56 = spawnscriptable(%"zm_sat_firefly_pap_power_switch_lake", struct.origin, struct.angles);
      var_f21589e51c3a56 setscriptablepartstate("electrical_box", "on");
      continue;
    }

    if(struct.script_parameters == "sunken") {
      var_f21589e51c3a56 = spawnscriptable(%"zm_sat_firefly_pap_power_switch_small", struct.origin, struct.angles);
    } else {
      var_f21589e51c3a56 = spawnscriptable(%"zm_sat_firefly_pap_power_switch", struct.origin, struct.angles);
    }

    var_f21589e51c3a56 setscriptablepartstate("usable", "unusable");
    var_4118aec8470d34de = utility::getStruct(struct.target, "targetname");
    var_f21589e51c3a56.var_9050ce4d3ac1e218 = utility::spawn_model(%"sat_zm_power_switch_handle", var_4118aec8470d34de.origin, var_4118aec8470d34de.angles);
    var_f21589e51c3a56.var_9050ce4d3ac1e218 setscriptablepartstate("base", "hide");
    var_f21589e51c3a56.var_9050ce4d3ac1e218 calloutmarkerping::function_608710c894185549();
    var_f21589e51c3a56 thread function_360da0acde6e7e18();
  }
}

function private function_1d7dc6ccd0163192(params) {
  thread function_7a6ed2a236d87a7();
}

function private function_ea341c314dc1aadc(b_skipped, var_97787b06ac7d7c0f) {
  level endon(#"game_ended");

  if(!b_skipped) {
    a_s_waypoints = utility::getStructArray("pap_step_1_waypoint", "targetname");

    foreach(struct in a_s_waypoints) {
      level function_38448ec66340d598(struct.origin, "pap_step_1");
    }
  }

  level utility::flag_wait("doorbuy_janus_warehouse_bought");
}

function private function_43ef8d1264a156d3(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_743184ffb8871248("janus_warehouse_db_instance");
  }
}

function private function_ea341f314dc1b175(b_skipped, var_97787b06ac7d7c0f) {
  level.var_4167c56f077e1806.var_4d508051023e0181 = getEnt("trig_damage_drain", #targetname);

  if(zm_save::function_1dda3554974a999e() && zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"hash_12004310469554b4") && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level.var_4167c56f077e1806.var_4d508051023e0181 function_2a9c2b6872d056f3();
  }

  if(isDefined(level.var_4167c56f077e1806.var_4d508051023e0181)) {
    level.var_4167c56f077e1806.var_4d508051023e0181 thread function_429868805d9d42d7();
  }

  if(!b_skipped) {
    if(!level utility::flag("pap_step_2_part_1_complete")) {
      level function_38448ec66340d598(level.var_4167c56f077e1806.var_4d508051023e0181.origin, "pap_step_2", undefined, undefined, undefined, [level.var_4167c56f077e1806.var_6d015a0ee195982d]);
      level utility::flag_wait("pap_step_2_part_1_complete");
      level function_45b00b1b3a595819();
    }

    level function_38448ec66340d598(level.var_4167c56f077e1806.var_6d015a0ee195982d.origin + (0, 0, 15), "pap_step_2");
    level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"grab_tedd");
  }

  level utility::flag_wait("pap_step_2_complete");
}

function private function_43ef8e1264a15906(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped) {
    level utility::flag_set("pap_step_2_complete");

    if(isDefined(level.var_4167c56f077e1806.var_4d508051023e0181)) {
      level.var_4167c56f077e1806.var_4d508051023e0181 delete();
    }

    if(isDefined(level.var_4167c56f077e1806.var_e1a3cf08917630d9)) {
      level.var_4167c56f077e1806.var_e1a3cf08917630d9 delete();
    }

    if(isDefined(level.var_4167c56f077e1806.var_6d015a0ee195982d)) {
      level common_item::function_869d7676e359a627(level.var_4167c56f077e1806.var_6d015a0ee195982d);
      level function_d36bcd4a6aa8ee3();
    }

    level.var_4167c56f077e1806.var_b95b6a86019e33dc utility::function_32b24db3127bff40("body", "open");
  }
}

function private function_429868805d9d42d7() {
  level endon(#"game_ended");
  trig = self;
  trig endon(#"death");

  while(true) {
    trig waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(attacker) && meansofdeath == "MOD_MELEE" && !player::isinlaststand(attacker) && !attacker.var_e39ecdb6e8092826) {
      function_2a9c2b6872d056f3();
    }
  }
}

function private function_2a9c2b6872d056f3() {
  level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_12004310469554b4", 1);
  level.var_4167c56f077e1806.var_b95b6a86019e33dc setscriptablepartstate("body", "open");
  level.var_4167c56f077e1806.var_6d015a0ee195982d setscriptablepartstate("zmloot_quest_firefly_pap_tedd", "visible");
  level utility::flag_set("pap_step_2_part_1_complete");
  self delete();
}

function private function_d36bcd4a6aa8ee3(player) {
  if(!getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    zm_quest::function_b57dfe9625966b0b(#"pluto_upgrade", 0, #"stage", 1);
  }

  if(isDefined(player)) {
    player playSound(#"evt_quest_pap_head_pickup");

    if(!getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
      zm_quest::function_55fa563df88a2834(#"pluto_upgrade", #"stage", 1, player);
    }

    foreach(other_player in level.players) {
      other_player thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_firefly_artifact_1");
    }

    level.var_4167c56f077e1806.var_65d91ede50a64fd7 linkTo(player, "j_spine4");
  }

  level.var_4167c56f077e1806.var_65d91ede50a64fd7 thread function_125fb2ac6fe73ce4(player);
  level utility::flag_set("pap_step_2_complete");
}

function private function_ea341e314dc1af42(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level function_38448ec66340d598(level.wonder_veh, "pap_step_3", undefined, undefined, 100, [level.wonder_veh]);
  }

  level utility::flag_wait("pap_step_3_complete");
}

function private function_43ef8f1264a15b39(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level utility::flag_set("pap_step_3_complete");
    level utility::flag_set("upgraded_pluto_to_stage_" + 1);
    level.wonder_veh.var_e1230b4b12571ca0 = 1;

    if(isDefined(level.wonder_veh.var_1b88e2a3d2f16a3c)) {
      level.wonder_veh.var_1b88e2a3d2f16a3c delete();
    }
  }
}

function private function_ea3419314dc1a443(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_1f7b116ed77f6769();
    level utility::flag_wait("pap_step_4_part_1_complete");
  }
}

function private function_43ef901264a15d6c(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped) {
    if(!var_97787b06ac7d7c0f && !level utility::flag("pap_step_4_part_1_complete")) {
      level function_cf1384abab133a48();
    }

    level utility::flag_set("pap_step_4_part_1_complete");

    if(var_97787b06ac7d7c0f) {
      level thread function_238c293ee822b30b();
    }
  }
}

function private function_1f7b116ed77f6769() {
  level endon(#"game_ended");
  level endon(#"pap_step_4_part_1_complete");

  while(true) {
    if(level.wonder_veh.occupants.size < 1) {
      function_55a4a97a308a2684("pap_step_4");
      var_8c567f816a359de4 = 0;
    } else {
      if(!level utility::flag("pap_hint_vo_played")) {
        level utility::flag_set("pap_hint_vo_played");
        level thread function_624179b4c70b7fcc();
      }

      if(!var_8c567f816a359de4) {
        level function_45b00b1b3a595819();

        foreach(trig in level.var_4167c56f077e1806.var_b5657eb862efe0c0) {
          level function_38448ec66340d598(trig.origin, "pap_step_4", undefined, undefined, undefined, trig.var_80b057e698a00a7f);
        }

        var_8c567f816a359de4 = 1;
      }
    }

    wait 0.2;
  }
}

function private function_ea3418314dc1a210(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_91e1b6e56bc4671c();
    var_1c6fbca79eeead93 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"hash_497cee0998e16c06");

    if(var_1c6fbca79eeead93 == 2) {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"travel_to_farm");
    } else {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"hash_895b54b6a9ac3f63");
    }
  }

  level utility::flag_wait("pap_step_4_part_2_complete");
}

function private function_43ef911264a15f9f(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped) {
    if(!var_97787b06ac7d7c0f && !level utility::flag("pap_step_4_part_2_complete")) {
      level function_cf1384abab133a48(0);
    }

    level utility::flag_set("pap_step_4_part_2_complete");
  }
}

function private function_91e1b6e56bc4671c() {
  level endon(#"game_ended");
  level endon(#"pap_step_4_part_2_complete");

  while(true) {
    if(level.wonder_veh.occupants.size < 1) {
      function_55a4a97a308a2684("pap_step_5");
      var_8c567f816a359de4 = 0;
    } else if(!var_8c567f816a359de4) {
      level function_45b00b1b3a595819();
      Barrier = function_aa6c0481c3c4cb69();

      if(!Barrier) {
        return;
      }

      level function_38448ec66340d598(Barrier.origin, "pap_step_5", undefined, undefined, undefined, Barrier.var_80b057e698a00a7f);
      var_8c567f816a359de4 = 1;
    }

    wait 0.2;
  }
}

function private function_ea341b314dc1a8a9(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    if(zm_save::function_1dda3554974a999e()) {
      level utility::flag_wait("pap_quest_generator_save_restore_complete");
    }

    Generator = function_7e66039289e9ad28();

    if(Generator utility::ent_flag("cooling_down")) {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"generator_cooldown");
      Generator utility::function_adae3a467e19ce3("cooling_down");
      level function_7006f17257efb8b8(#"firefly_pap_quest", #"hash_77439cafa364fc99");
      level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_step_6", 1, undefined, undefined, [Generator]);
      level utility::flag_set("player_found_first_generator");
    }

    if(!level utility::flag("player_found_first_generator")) {
      if(Generator.var_bd33d5047397e6c0 == "farm") {
        level function_38448ec66340d598(utility::getStruct("farm_generator_bread_crumb", "targetname").origin, "pap_step_6", undefined, undefined, undefined, [Generator]);
        level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"hash_b178bde2554d26d");
      } else {
        level function_38448ec66340d598(utility::getStruct("lakefront_generator_bread_crumb", "targetname").origin, "pap_step_6", undefined, undefined, undefined, [Generator]);
        level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"hash_cc37078ac8023112");
      }

      level thread function_1579c2b5d0399e56(Generator);
    }
  }

  level waittill(#"hash_cedb493d0aa2e656");
}

function private function_1579c2b5d0399e56(Generator) {
  level endon(#"game_ended");
  level endon(#"hash_cedb493d0aa2e656");
  level endon(#"player_found_first_generator");

  while(true) {
    foreach(player in level.players) {
      if(distancesquared(player.origin, Generator.origin) < squared(1100)) {
        level function_45b00b1b3a595819();
        level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_step_6", 1, undefined, undefined, [Generator]);
        level function_7006f17257efb8b8(#"firefly_pap_quest", #"hash_77439cafa364fc99");
        return;
      }
    }

    waitframe();
  }
}

function private function_43ef921264a161d2(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level utility::flag_set("player_found_first_generator");
  level function_2f72e545c8669b3e();
}

function private function_ea341a314dc1a676(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator utility::ent_flag("infestation_event_active")) {
        var_9162a5799f48d7ee = Generator;

        if(var_9162a5799f48d7ee.var_bd33d5047397e6c0 == "farm") {
          level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 2);
          continue;
        }

        if(var_9162a5799f48d7ee.var_bd33d5047397e6c0 == "lakefront") {
          level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 1);
        }
      }
    }

    if(!isDefined(var_9162a5799f48d7ee) && !level utility::flag("first_generator_cleared")) {
      level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", #"hash_77439cafa364fc99");
    }

    if(!var_9162a5799f48d7ee && level utility::flag("first_generator_cleared")) {
      return;
    }

    level function_38448ec66340d598(var_9162a5799f48d7ee.origin + (0, 0, 150), "pap_step_7", undefined, undefined, undefined, [var_9162a5799f48d7ee]);
    level zm_quest::function_9f49b2a045ece8ae(100, 1, #"firefly_pap_quest", #"hash_cadac07a2223c10b");
    var_9162a5799f48d7ee utility::function_adae3a467e19ce3("infestation_event_active");
    var_6c44c9956e947f07 = 0;

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator utility::ent_flag("infestation_cleared")) {
        var_6c44c9956e947f07 = 1;
      }
    }

    if(!var_6c44c9956e947f07) {
      level function_45b00b1b3a595819();
      level zm_quest::function_fb3af5600f6a9441(3, 1, #"firefly_pap_quest", #"hash_cadac07a2223c10b");
      waitframe();
      level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", #"hash_77439cafa364fc99");
    }
  }
}

function private function_43ef931264a16405(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_e709e22b5fc8c849();
  }
}

function private function_ea3424314dc1bc74(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    Generator = function_7e66039289e9ad28();

    if(Generator.var_bd33d5047397e6c0 == "lakefront") {
      var_88f551659aee1716 = (0, 0, 20);
      var_271a6de87733ce81 = Generator.var_367c8ec9003f6ef8;
    } else {
      var_88f551659aee1716 = (0, 0, 65);
      var_271a6de87733ce81 = Generator.var_367c8ec9003f6ef8.var_9050ce4d3ac1e218;
    }

    level function_38448ec66340d598(Generator.var_367c8ec9003f6ef8.origin + var_88f551659aee1716, "pap_step_9", undefined, undefined, undefined, [var_271a6de87733ce81]);
  }

  level utility::flag_wait("generator_1_activated");
}

function private function_43ef951264a1686b(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(isDefined(level.var_4167c56f077e1806.var_4414bdbce2a8fb63)) {
    zm_quest::function_935902a323ff8f4a(level.var_4167c56f077e1806.var_4414bdbce2a8fb63);
  }

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_267eca0a92304404();
  }
}

function private function_d244ed6e00eae737(b_skipped, var_97787b06ac7d7c0f) {
  level thread zm_quest::function_ad7936cf139a7fd7(5);

  if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"hash_3eb02b0d2b27321a")) {
    level utility::flag_set("pap_step_11_part_1_complete");
  }

  if(!b_skipped) {
    if(!level callback::exists("zone_changed", &function_3cd251d730126743)) {
      level callback::add("zone_changed", &function_3cd251d730126743);
    }

    level thread function_95ab5a1065dfed29();
    Generator = function_dbdf455da9d150da();
    assert(isDefined(Generator.var_d4ac234ee368c2ca.script_noteworthy), "<dev string:x24>");
    level.var_4167c56f077e1806.var_2a16792569c9403a = Generator.var_d4ac234ee368c2ca.script_noteworthy;
    level utility::flag_wait("pap_step_11_part_1_complete");
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_3eb02b0d2b27321a", 1);
    level utility::flag_wait("pap_step_11_complete");
  }
}

function private function_92a21734ed21306(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level callback::remove("zone_changed", &function_3cd251d730126743);

  if(b_skipped) {
    level utility::flag_set("pap_step_11_part_1_complete");
    level utility::flag_set("pap_step_11_complete");

    if(!var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
      level function_4c752ef567f5993b();
    }
  }
}

function private function_95ab5a1065dfed29() {
  self notify(#"hash_35a12591c5f2f54");
  self endon(#"hash_35a12591c5f2f54");
  level endon(#"game_ended");
  level endon(#"pap_step_11_complete");
  var_56426d867cf70813 = 0;
  var_56426e867cf70a46 = 0;

  while(true) {
    if(isDefined(level.var_4167c56f077e1806.var_4414bdbce2a8fb63)) {
      wait 0.2;
      continue;
    }

    if(level.wonder_veh.occupants.size < 1) {
      function_55a4a97a308a2684("pap_step_11");
      var_56426d867cf70813 = 0;
      var_56426e867cf70a46 = 0;
    } else if(!utility::flag("pap_step_11_part_1_complete")) {
      if(!var_56426d867cf70813) {
        level function_45b00b1b3a595819();
        Generator = function_dbdf455da9d150da();
        level.var_4167c56f077e1806.var_2a16792569c9403a = Generator.var_d4ac234ee368c2ca.script_noteworthy;
        level function_38448ec66340d598(Generator.var_d4ac234ee368c2ca.origin, "pap_step_11");
        var_56426d867cf70813 = 1;
        var_56426e867cf70a46 = 0;
      }
    } else if(!var_56426e867cf70a46) {
      level function_45b00b1b3a595819();
      Generator = function_dbdf455da9d150da();
      level.var_4167c56f077e1806.var_2a16792569c9403a = Generator.var_d4ac234ee368c2ca.script_noteworthy;
      level function_38448ec66340d598(Generator.var_d4ac224ee368c097.origin, "pap_step_11");
      var_56426d867cf70813 = 0;
      var_56426e867cf70a46 = 1;
    }

    wait 0.2;
  }
}

function private function_3cd251d730126743(params) {
  if(params.zone_struct.script_zone_name == level.var_4167c56f077e1806.var_2a16792569c9403a) {
    level utility::flag_set("pap_step_11_part_1_complete");
  }

  if(params.zone_struct.script_zone_name == "zone_sunken_north" || params.zone_struct.script_zone_name == "zone_sunken") {
    level utility::flag_set("pap_step_11_part_1_complete");
    level utility::flag_set("pap_step_11_complete");
  }
}

function private function_d244ee6e00eae96a(b_skipped, var_97787b06ac7d7c0f) {
  Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];
  assert(isDefined(Generator), "<dev string:x77>");

  if(!b_skipped) {
    if(zm_save::function_1dda3554974a999e()) {
      level utility::flag_wait("pap_quest_generator_save_restore_complete");
    }

    if(!level utility::flag("player_up_in_sunken") && !level zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"hash_f710813281bfa13d")) {
      var_628f0255858be7c2 = utility::getStructArray("pap_ascender", "targetname");

      foreach(struct in var_628f0255858be7c2) {
        level function_38448ec66340d598(struct.origin, "pap_step_12");
      }

      if(!level callback::exists("zone_changed", &function_ae4413573e611898)) {
        level callback::add("zone_changed", &function_ae4413573e611898);
      }

      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"hash_8003094480a90051");
      level utility::flag_wait_any_array(["player_up_in_sunken", "doorbuy_sunken_bridge_bought"]);
      level function_45b00b1b3a595819();
    }

    if(Generator utility::ent_flag("cooling_down") && zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"hash_1e8ab1b59c374367")) {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"generator_cooldown");
      Generator utility::function_adae3a467e19ce3("cooling_down");
      level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_step_12", 1, undefined, undefined, [Generator]);
    } else if(!level utility::flag("doorbuy_sunken_bridge_bought")) {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"hash_8003094480a90051");
      level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_step_12", 1, undefined, undefined, [Generator]);
      level utility::flag_wait("doorbuy_sunken_bridge_bought");
      level function_45b00b1b3a595819();
    }

    level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_step_12", 1, undefined, undefined, [Generator]);
    level function_7006f17257efb8b8(#"firefly_pap_quest", #"hash_5d0575e20f0d331b");
  }

  level waittill(#"hash_313f70b69b76483");
}

function private function_92a20734ed210d3(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level callback::remove("zone_changed", &function_ae4413573e611898);
  level function_2f72e545c8669b3e();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_743184ffb8871248("sunken_bridge_db_instance");
  }
}

function private function_ae4413573e611898(params) {
  if(params.zone_struct.script_zone_name == "zone_sunken_brothel" || params.zone_struct.script_zone_name == "zone_sunken_sheriff_exterior") {
    level utility::flag_set("player_up_in_sunken");
    level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_f710813281bfa13d", 1);
    level callback::remove("zone_changed", &function_ae4413573e611898);
  }
}

function private function_d244ef6e00eaeb9d(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level zm_quest::function_9f49b2a045ece8ae(100, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];
    level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_step_13", undefined, undefined, undefined, [Generator]);
    Generator utility::function_adae3a467e19ce3("infestation_event_active");

    if(!Generator utility::ent_flag("infestation_cleared")) {
      level zm_quest::function_fb3af5600f6a9441(3, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
      waitframe();
      level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", #"hash_5d0575e20f0d331b");
    }
  }
}

function private function_92a1f734ed20ea0(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] function_20189923a1c8d801(1);
  }
}

function private function_d244e96e00eade6b(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];
    level function_38448ec66340d598(Generator.var_367c8ec9003f6ef8.origin + (-10, 0, 35), "pap_step_15", undefined, undefined, undefined, [Generator.var_367c8ec9003f6ef8.var_9050ce4d3ac1e218]);
  }

  level utility::flag_wait("generator_sunken_activated");
}

function private function_92a25734ed21bd2(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  var_814f628dd963b6e8 = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];

  if(b_skipped && !var_97787b06ac7d7c0f) {
    var_814f628dd963b6e8.var_367c8ec9003f6ef8 function_856a35b894d372be(undefined, b_skipped);
  }

  if(var_97787b06ac7d7c0f) {
    if(level zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"garage_opened")) {
      level thread namespace_dfdafd23f30f0cfc::function_4aaca8864b49d3b7();
    }
  }
}

function private function_d244eb6e00eae2d1(b_skipped, var_97787b06ac7d7c0f) {
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb", &function_2a0d81b12c44bd4);

  if(!b_skipped) {
    level thread function_91d709734fcd1978();
    level thread function_de23a7977d7489b9("pap_step_17", #"hash_b17f76ec152a269b");

    if(!(level.wonder_veh.occupants.size > 0)) {
      level endon(#"shed_upgrade_available");

      if(!level callback::exists(#"player_vehicle_enter", &function_311992ba5cb5b360)) {
        level callback::add(#"player_vehicle_enter", &function_311992ba5cb5b360);
      }

      level waittill(#"hash_7f8c58ff3e14b159");
      level function_45b00b1b3a595819();
    }
  }

  if(b_skipped && !var_97787b06ac7d7c0f && level.wonder_veh) {
    level.wonder_veh thread namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
    level utility::flag_set("<dev string:x99>");
  }

  level utility::flag_wait("shed_upgrade_available");
}

function private function_92a23734ed2176c(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level callback::remove(#"player_vehicle_enter", &function_311992ba5cb5b360);

  if(b_skipped) {
    level thread namespace_dfdafd23f30f0cfc::function_4aaca8864b49d3b7();
  }
}

function private function_de23a7977d7489b9(var_3fb65a129e9cbad8, var_fe0e62bba060478e) {
  self notify(#"hash_625fa73d7427b4a9");
  self endon(#"hash_625fa73d7427b4a9");
  level endon(#"game_ended");
  level endon(#"shed_upgrade_available");
  step = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", var_fe0e62bba060478e);

  while(true) {
    if(step.completed) {
      return;
    }

    if(isDefined(level.var_4167c56f077e1806.var_4414bdbce2a8fb63)) {
      wait 0.2;
      continue;
    }

    if(!level.wonder_veh.occupants.size > 0) {
      function_55a4a97a308a2684(var_3fb65a129e9cbad8);
      var_8c567f816a359de4 = 0;
    } else if(!var_8c567f816a359de4) {
      level function_45b00b1b3a595819();
      level function_38448ec66340d598(level.var_1b7735821fd80ddd.var_64351f3b4aa0fe0e.origin + (0, 0, 75), var_3fb65a129e9cbad8);
      var_8c567f816a359de4 = 1;
    }

    wait 0.2;
  }
}

function private function_91d709734fcd1978() {
  self notify(#"hash_6a5560ea871dd61b");
  self endon(#"hash_6a5560ea871dd61b");
  level endon(#"game_ended");
  level endon("upgraded_pluto_to_stage_" + 2);

  while(true) {
    if(isDefined(level.var_4167c56f077e1806.var_4414bdbce2a8fb63)) {
      wait 0.1;
      continue;
    }

    if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_4b9482ccfc73d4d2")) {
      if(utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_4b9482ccfc73d4d2")) {
        level utility::flag_set("shed_upgrade_available");
      } else {
        step = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_173b91792d62202e");

        if(step.started && !step.completed) {
          zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", #"hash_b17f76ec152a269b");
          return;
        }

        level utility::flag_clear("shed_upgrade_available");
      }
    } else {
      assert("<dev string:xb0>");
    }

    wait 0.1;
  }
}

function private function_d244e46e00ead36c(b_skipped, var_97787b06ac7d7c0f) {
  if(!utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb")) {
    utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb", &function_2a0d81b12c44bd4);
  }

  if(!b_skipped) {
    level function_38448ec66340d598(utility::getStruct("garage_pap_hanging_part", "targetname").origin + (0, 0, 18), "pap_step_18");
  }

  if(b_skipped && !var_97787b06ac7d7c0f && level.wonder_veh) {
    level.wonder_veh.var_e1230b4b12571ca0 = 2;
  }

  level utility::flag_wait("upgraded_pluto_to_stage_" + 2);
  level musicbank_utility::function_5aca66c390aa347d(level.players, #"papsuccess");

  if(!b_skipped) {
    if(isPlayer(level.wonder_veh.var_17aacd04863e2127)) {
      level.var_4167c56f077e1806.var_5ea5579f09400c6c = level.wonder_veh.var_17aacd04863e2127 calloutmarkerping::function_920a63c06abdefe8(level.wonder_veh.var_ca6180304500d7cb getscriptableindex());
      level thread function_5eb1056596873164();
    }
  }

  level val::reset("task_firefly_pap", "task_logic_activate");
}

function private function_92a2a734ed226d1(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_65c3903a874d7bdb", undefined);

  if(!getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    zm_quest::function_b57dfe9625966b0b(#"pluto_upgrade", 0, #"stage", 2);
  }

  level thread function_b4093883de542108();

  if(b_skipped) {
    level utility::flag_set("upgraded_pluto_to_stage_" + 2);
    level.wonder_veh.var_e1230b4b12571ca0 = 2;
    level namespace_dfdafd23f30f0cfc::function_102a2b6455cb506a();
    level val::reset("task_firefly_pap", "task_logic_activate");

    if(!var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
      level.wonder_veh thread namespace_dfdafd23f30f0cfc::function_d696b1e2e8b90e1d();
    }
  }
}

function private function_2a0d81b12c44bd4() {
  return 2;
}

function private function_5eb1056596873164() {
  level endon(#"game_ended");
  wait 30;
  level.wonder_veh.var_ca6180304500d7cb calloutmarkerping::function_608710c894185549();
}

function private function_6a64790c2f45edb3(b_skipped, var_97787b06ac7d7c0f) {
  if(level.var_759d027eca7a10d1.var_3d3007c934f2a34 && !level.var_4167c56f077e1806 utility::ent_flag("zm_quest_completed")) {
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", level.var_4167c56f077e1806.steps[level.var_4167c56f077e1806.var_7be076c9078045aa].ref);
  }

  level utility::flag_wait("first_generator_cleared");

  if(!b_skipped) {
    level thread function_b4093883de542108();
  }

  if(!level utility::flag("player_found_second_generator_at_lake_or_farm")) {
    level thread function_6489b5819582a033();
  }

  if(level.var_759d027eca7a10d1.var_3d3007c934f2a34) {
    Generator = function_6578e286ae2fa60d();
    Generator utility::function_adae3a467e19ce3("cooling_down");
    level thread function_b4093883de542108();
  }

  level waittill(#"hash_2471703945bc8d31");

  if(level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] utility::ent_flag("infestation_event_active")) {
    level thread zm_quest::restart_quest(#"hash_9deee04807c7b80c");
  }
}

function private function_5633a9780ace8c72(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("player_found_second_generator_at_lake_or_farm");
  zm_quest::function_317ab028e5aff982();
  level function_2f72e545c8669b3e();
}

function private function_6489b5819582a033() {
  level endon(#"game_ended");
  level endon(#"hash_cedb493d0aa2e656");

  if(!level.var_4167c56f077e1806.completed) {
    level.var_4167c56f077e1806 waittill(#"zm_quest_completed");
  }

  Generator = function_6578e286ae2fa60d();

  if(!isDefined(Generator)) {
    return;
  }

  Generator endon(#"infestation_cleared");

  while(true) {
    foreach(player in level.players) {
      if(distancesquared(player.origin, Generator.origin) < squared(1100)) {
        level utility::flag_set("player_found_second_generator_at_lake_or_farm");
        level thread function_b4093883de542108();
        return;
      }
    }

    waitframe();
  }
}

function private function_6a647a0c2f45efe6(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    if(level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] utility::ent_flag("infestation_cleared") && level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] utility::ent_flag("infestation_cleared")) {
      return;
    }

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator.var_bd33d5047397e6c0 != "sunken" && Generator utility::ent_flag("infestation_event_active")) {
        var_9162a5799f48d7ee = Generator;
      }
    }

    if(!isDefined(var_9162a5799f48d7ee)) {
      level thread zm_quest::function_80abdea0cd4c89a7(#"hash_9deee04807c7b80c", #"hash_10dae9b1ebcb78e5");
    }

    if(!level.var_4167c56f077e1806 utility::ent_flag("zm_quest_completed")) {
      level function_45b00b1b3a595819();
    }

    if(var_9162a5799f48d7ee == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
      level.var_4167c56f077e1806.var_4414bdbce2a8fb63 = zm_quest::function_b98d4144845ffc13("pap_last_generator_step_2", 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_9162a5799f48d7ee.origin + (0, 0, 90), undefined, undefined, undefined, 0, 1);
      level zm_quest::function_9f49b2a045ece8ae(100, 1, #"hash_9deee04807c7b80c", #"clear_infestation");
    }

    var_9162a5799f48d7ee utility::function_adae3a467e19ce3("infestation_event_active");

    if(!var_9162a5799f48d7ee utility::ent_flag("infestation_cleared")) {
      zm_quest::function_935902a323ff8f4a(level.var_4167c56f077e1806.var_4414bdbce2a8fb63);
      level.var_4167c56f077e1806.var_4414bdbce2a8fb63 = undefined;
      level zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_9deee04807c7b80c", #"clear_infestation");
      waitframe();
      level thread zm_quest::function_80abdea0cd4c89a7(#"hash_9deee04807c7b80c", #"hash_10dae9b1ebcb78e5");
    }
  }
}

function private function_5633a8780ace8a3f(b_skipped, var_97787b06ac7d7c0f) {
  if(isDefined(level.var_4167c56f077e1806.var_4414bdbce2a8fb63)) {
    zm_quest::function_935902a323ff8f4a(level.var_4167c56f077e1806.var_4414bdbce2a8fb63);
    level.var_4167c56f077e1806.var_4414bdbce2a8fb63 = undefined;
  }

  if(!level.var_4167c56f077e1806 utility::ent_flag("zm_quest_completed") && !b_skipped) {
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", level.var_4167c56f077e1806.steps[level.var_4167c56f077e1806.var_7be076c9078045aa].ref);
  }

  if(b_skipped && !var_97787b06ac7d7c0f) {
    level function_4f30728f9d7763b8();
  }
}

function private function_6a647b0c2f45f219(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level thread function_b4093883de542108();
  }

  level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] utility::ent_flag_wait("activated");
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] utility::ent_flag_wait("activated");
}

function private function_5633a7780ace880c(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_196abf749b081332();

  if(isDefined(level.var_4167c56f077e1806.var_4414bdbce2a8fb63)) {
    zm_quest::function_935902a323ff8f4a(level.var_4167c56f077e1806.var_4414bdbce2a8fb63);
    level.var_4167c56f077e1806.var_4414bdbce2a8fb63 = undefined;
  }

  if(zm_quest::function_209ca091001f4c64(#"hash_cda4e7df69dd352a")) {
    level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_cda4e7df69dd352a", #"hash_53e6eb4207b98332");
    level utility::delaythread(2.5, &zm_quest::function_fba942a1cfd85f5d, 0, 1, #"hash_cda4e7df69dd352a", #"hash_53e6eb4207b98332");
  }

  if(!level.var_4167c56f077e1806 utility::ent_flag("zm_quest_completed") && !b_skipped) {
    level thread zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", level.var_4167c56f077e1806.steps[level.var_4167c56f077e1806.var_7be076c9078045aa].ref);
  }

  level utility::delaythread(2.5, &function_e150b30c0436dc49);
  level utility::delaythread(2.5, &function_2f72e545c8669b3e);
}

function private function_e150b30c0436dc49() {
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"hash_10dae9b1ebcb78e5");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"hash_53e6eb4207b98332");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"hash_10dae9b1ebcb78e5");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"hash_53e6eb4207b98332");
}

function private function_6578e286ae2fa60d() {
  if(!level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] utility::ent_flag("infestation_cleared")) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
  } else if(!level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] utility::ent_flag("infestation_cleared")) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"];
  }

  return Generator;
}

function private function_196abf749b081332() {
  self notify(#"hash_ba23e16967f8c2c2");
  self endon(#"hash_ba23e16967f8c2c2");
  level endon(#"game_ended");
  level.var_4167c56f077e1806 utility::ent_flag_wait("zm_quest_completed");
  level thread zm_quest::function_ad7936cf139a7fd7(7);
}

function private function_b4093883de542108() {
  self notify(#"hash_1ba3a91be34c84ce");
  self endon(#"hash_1ba3a91be34c84ce");
  level endon(#"game_ended");
  level.var_759d027eca7a10d1 endon(#"zm_quest_completed");
  level.var_4167c56f077e1806 utility::ent_flag_wait("zm_quest_completed");
  var_f1fda4194b5323db = level.var_759d027eca7a10d1.steps[level.var_759d027eca7a10d1.var_7be076c9078045aa];

  if(var_f1fda4194b5323db.ref == #"flip_power_switch") {
    if(!level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] utility::ent_flag("activated")) {
      Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
      var_88f551659aee1716 = 65;
    } else {
      Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"];
      var_88f551659aee1716 = 20;
    }

    level.var_4167c56f077e1806.var_4414bdbce2a8fb63 = zm_quest::function_b98d4144845ffc13("pap_last_generator_step_3", 1, "ui_icon_zm_objective", "icon_small_medium", "current", Generator.var_367c8ec9003f6ef8.origin + (0, 0, var_88f551659aee1716), undefined, undefined, undefined, 0, 1);
    level thread function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"hash_53e6eb4207b98332");
  }

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    if(var_f1fda4194b5323db.ref == #"hash_10dae9b1ebcb78e5") {
      var_fe0e62bba060478e = #"hash_10dae9b1ebcb78e5";

      if(!level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] utility::ent_flag("infestation_cleared")) {
        Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];

        if(!level utility::flag("player_found_second_generator_at_lake_or_farm")) {
          var_fe0e62bba060478e = #"hash_b178bde2554d26d";
        } else if(Generator utility::ent_flag("cooling_down")) {
          var_fe0e62bba060478e = #"generator_cooldown";
        }
      } else {
        Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"];

        if(!level utility::flag("player_found_second_generator_at_lake_or_farm")) {
          var_fe0e62bba060478e = #"hash_cc37078ac8023112";
        } else if(Generator utility::ent_flag("cooling_down")) {
          var_fe0e62bba060478e = #"generator_cooldown";
        }
      }

      level thread zm_quest::update_guidance([[Generator, 90]], #"hash_cda4e7df69dd352a", var_fe0e62bba060478e, 1);
    }
  }
}

function private function_955343f02c6a448f() {
  level utility::registersharedfunc(#"hash_bd4be070b3c32991", #"hash_db077913b65c7469", undefined);
  thread function_1dec8d91038deedb();
}

function private function_1dec8d91038deedb() {
  level endon(#"game_ended");
  level.wonder_veh.var_1b88e2a3d2f16a3c = interaction::register_interact(level.wonder_veh.origin + (0, 0, 30), 100, &function_ef2dbfbbbad6d10e, &function_5cb8e682fe2bbb54);
  level.wonder_veh.var_1b88e2a3d2f16a3c endon(#"death");
  level.wonder_veh.var_1b88e2a3d2f16a3c sethintonobstruction("show");
  level.wonder_veh.var_1b88e2a3d2f16a3c setusableenabled(0);
  level utility::flag_wait("pap_step_2_complete");
  level.wonder_veh.var_1b88e2a3d2f16a3c setusableenabled(1);
}

function private function_5cb8e682fe2bbb54(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.b_in_use) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hintstring_obj = {
    #icon: "sat_ui_icon_hud_minmap_wondervehicle01_stage01", #buttoncallout: &"zm_sat_firefly/pluto_install", #description: &"zm_sat_firefly/pluto_upgrade_1", #title: &"zm_sat_firefly/pluto_r_title", #type: "HINT_BUTTON"};
  return hintstring_obj;
}

function private function_ef2dbfbbbad6d10e(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(self.b_in_use) {
    return;
  }

  self.b_in_use = 1;
  val::set("upgrading_pluto", "killstreaks", 0);
  player setscriptablepartstate("sndCrafting", "crafting", 0);
  player thread zm_interaction::function_307c21197e0798d4(&"zm_sat_firefly/shed_upgrade_caption");
  player zm_quest::function_eb3a5a6c3f4f3ba6({
    #var_d7c6a535c5ff30e1: "upgrading_pluto"});
  result = player zm_interaction::function_df340931f1a0fe6e(2, self, self.var_cfb168905b4e59ca);

  if(player.var_a0de55e36be21b7a) {
    player thread zm_interaction::function_7c7ed762cd4d0333();
  }

  if(player) {
    if(result) {
      player setscriptablepartstate("sndCrafting", "success", 0);
    } else {
      player setscriptablepartstate("sndCrafting", "fail", 0);
    }

    player zm_quest::function_b94186b3fb991490({
      #var_d7c6a535c5ff30e1: "upgrading_pluto"});
    player val::reset_all("upgrading_pluto");
  }

  if(result) {
    level thread function_f67e8ae93efa90b4(player);
    level.wonder_veh.var_e1230b4b12571ca0 = 1;
    level utility::flag_set("pap_step_3_complete");

    if(self) {
      self delete();
    }

    return;
  }

  self.b_in_use = 0;
}

function private function_311992ba5cb5b360(params) {
  if(params.vehicle.var_b6a3f46ec4332fd8) {
    level notify(#"hash_7f8c58ff3e14b159");
  }
}

function private function_3dda3630e8e4bdb5() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");
  var_3f946f362023172 = getnoentvolumearray("pap_wood_barrier_trig", #targetname);
  var_c54aa7f2ae6c37f3 = utility::getStructArray("pap_wood_barrier", "targetname");

  foreach(struct in var_c54aa7f2ae6c37f3) {
    var_332e3744433bf2a = getEntArray(struct.target, #targetname);

    foreach(mdl in var_332e3744433bf2a) {
      var_a128fefc914016a3 = namespace_5ce9a33f888d9be5::function_b599e26a924c173b(mdl);

      foreach(trig in var_3f946f362023172) {
        var_ed7447cc1a106ad8 = getEnt(trig.target, #target);
        var_ed7447cc1a106ad8.var_a0d364b16ee53ab6 = &"zm_sat_firefly/pluto_wood_barrier_hint";

        if(trig.target == struct.target) {
          trig.center_struct = struct;

          if(!isDefined(trig.var_80b057e698a00a7f)) {
            trig.var_80b057e698a00a7f = [];
          }

          trig.var_80b057e698a00a7f[trig.var_80b057e698a00a7f.size] = var_a128fefc914016a3;
        }
      }
    }
  }

  level.var_4167c56f077e1806.var_b5657eb862efe0c0 = [];
  level.var_4167c56f077e1806.var_f438f7b962be3ab = [];

  foreach(trig in var_3f946f362023172) {
    if(trig.script_noteworthy == "janus_door") {
      level.var_4167c56f077e1806.var_b5657eb862efe0c0[level.var_4167c56f077e1806.var_b5657eb862efe0c0.size] = trig;
    } else {
      level.var_4167c56f077e1806.var_f438f7b962be3ab[level.var_4167c56f077e1806.var_f438f7b962be3ab.size] = trig;
    }

    trig thread function_df3e922a3b922edf();

    trig thread namespace_5ce9a33f888d9be5::function_d850fff2db81e7e();
    trig callback::add("wood_barrier_broken", &function_3898286ad0b06777);
  }
}

function private function_3898286ad0b06777(params) {
  if(self.script_noteworthy == "janus_door") {
    level utility::flag_set("pap_step_4_part_1_complete");
  } else {
    level utility::flag_set("pap_step_4_part_2_complete");
  }

  if(!params.var_9682afafe2425248) {
    if(self.target == "janus_to_lakefront_ts_db" || self.target == "lakefront_to_janus_ts_db") {
      level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 1);
      return;
    }

    level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 2);
  }
}

function private function_cf1384abab133a48(var_114a601036e2d680 = 1) {
  var_8f384e04d48758bd = level.var_4167c56f077e1806.var_b5657eb862efe0c0;

  if(!var_114a601036e2d680) {
    var_8f384e04d48758bd = level.var_4167c56f077e1806.var_f438f7b962be3ab;
  }

  foreach(trig in var_8f384e04d48758bd) {
    trig namespace_5ce9a33f888d9be5::function_e9ce319c844ea8b7();
  }
}

function private function_238c293ee822b30b() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");
  var_3f946f362023172 = getnoentvolumearray("pap_wood_barrier_trig", #targetname);
  var_e5ccbf542c55e9dd = getnoentvolumearray("zone_unlock_trig", #targetname);
  var_3f946f362023172 = arraycombine(var_3f946f362023172, var_e5ccbf542c55e9dd);

  foreach(trig in var_3f946f362023172) {
    a_doors = getEntArray(trig.target, #targetname);

    if(a_doors.size < 1) {
      trig namespace_5ce9a33f888d9be5::function_e9ce319c844ea8b7(1);
    }
  }

  var_1684fa089b74b11a = utility::getStructArray("power_gate_model", "targetname");

  foreach(struct in var_1684fa089b74b11a) {
    a_doors = getEntArray(struct.target, #targetname);

    if(a_doors.size < 1) {
      level function_743184ffb8871248(struct.target);
    }
  }
}

function private function_aa6c0481c3c4cb69() {
  var_1c6fbca79eeead93 = level zm_quest::function_73720cdf21c3cfd7(#"firefly_pap_quest", #"hash_497cee0998e16c06");

  if(var_1c6fbca79eeead93 == 2) {
    Barrier = getnoentvolumearray("farm_to_janus_ts_db", #target)[0];
  } else {
    Barrier = getnoentvolumearray("lakefront_to_janus_ts_db", #target)[0];
  }

  return Barrier;
}

function private function_1b74fe7664a8ad8f(var_54181fced3ca0cd1, step) {
  a_doors = getEntArray(var_54181fced3ca0cd1, #target);

  foreach(door in a_doors) {
    objectiveid = zm_quest::function_b98d4144845ffc13(step, 1, "ui_icon_zm_objective", "icon_small_medium", "current", door.origin, undefined, undefined, undefined, 0, 1);
    level.var_4167c56f077e1806.var_fce0c3e197569778[level.var_4167c56f077e1806.var_fce0c3e197569778.size] = objectiveid;
  }
}

function private function_743184ffb8871248(door_targetname, var_d2d01d58b7e1e970 = 0) {
  a_doors = getEntArray(door_targetname, #target);

  foreach(door in a_doors) {
    if(var_d2d01d58b7e1e970) {
      var_cb908d8b27f264a1 = getEntArray(door.target, #targetname);

      foreach(mdl in var_cb908d8b27f264a1) {
        if(mdl.model == "sat_zm_gate_frame_metal_01" || mdl.model == "sat_zm_gate_frame_metal_02") {
          fx = spawnscriptable(%"zm_sat_firefly_pap_power_gate", mdl.origin, mdl.angles);
          fx utility::scriptable_setparententity(mdl);
          fx setscriptablepartstate("fx", "open");
          fx utility::delaythread(4, &function_3ecb3a3a0cfd30d3);
        }
      }
    }

    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }
}

function private function_3ecb3a3a0cfd30d3() {
  self freescriptable();
}

function private function_df3e922a3b922edf() {
  self endon(#"death");

  while(true) {
    if(!getdvarint(@ "hash_b2a03725aa1e2ff5", 0)) {
      waitframe();
      continue;
    }

    drawtrigger(self);
    waitframe();
  }
}

function private function_b4ae20daa5051b05() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  utility::registersharedfunc(#"dark_flare", #"hash_d3bbf1093b70aec7", &function_1f7fc83b06996fec);
  level.var_4167c56f077e1806.var_81f89aa28c631a5c = [];
  var_7781158486c6c66 = utility::getStructArray("aether_generator", "targetname");

  foreach(struct in var_7781158486c6c66) {
    var_a2dc001ae679b00b = utility::spawn_model(%"sat_zm_aether_energy_generator_main_fxanim", struct.origin, struct.angles);
    var_a2dc001ae679b00b.var_102002952a7f1925 = [];

    for(i = 1; i <= 3; i++) {
      origin = var_a2dc001ae679b00b gettagorigin("tag_generator_0" + int(i));
      angles = var_a2dc001ae679b00b gettagangles("tag_generator_0" + int(i));
      cylinder = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_cylinder", origin, angles);

      if(i == 2) {
        cylinder setscriptablepartstate("liquid", "liquid02");
      }

      if(i == 3) {
        cylinder setscriptablepartstate("liquid", "liquid03");
      }

      var_a2dc001ae679b00b.var_102002952a7f1925[var_a2dc001ae679b00b.var_102002952a7f1925.size] = cylinder;
    }

    var_a2dc001ae679b00b.var_5b5b635f0f48853b = 2;
    var_a2dc001ae679b00b.var_725afa5fbef29930 = [];
    var_a2dc001ae679b00b.var_bd33d5047397e6c0 = struct.script_parameters;
    var_a2dc001ae679b00b.var_bb3cfcbf65750e32 = struct.script_power;
    var_a2dc001ae679b00b.interact = interaction::function_2558ae94964fd952(var_a2dc001ae679b00b getlinkedscriptableinstance(), &function_11839ec085cbe55f, undefined, undefined, &function_e32ca911bc875b4d);
    var_a2dc001ae679b00b.var_fd850913e59c56a8 = function_7367854d740d847();

    if(!isDefined(level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters])) {
      level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters] = var_a2dc001ae679b00b;
    }
  }

  var_7cd7fa26e8731c59 = utility::getStructArray("aether_generator_pustule", "targetname");

  foreach(struct in var_7cd7fa26e8731c59) {
    assert(isDefined(level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters]), "<dev string:x101>");

    if(!isDefined(level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_4d0b4c7baa1aec17)) {
      level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_4d0b4c7baa1aec17 = [];
    }

    switch (int(struct.script_label)) {
      case 1:
        var_f55200464b573092 = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_pustule_01", struct.origin, struct.angles);
        break;
      case 2:
        var_f55200464b573092 = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_pustule_02", struct.origin, struct.angles);
        break;
      case 3:
        var_f55200464b573092 = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_pustule_03", struct.origin, struct.angles);
        break;
      default:
        assertmsg("<dev string:x12a>");
        break;
    }

    var_f55200464b573092.Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters];
    level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_4d0b4c7baa1aec17[level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_4d0b4c7baa1aec17.size] = var_f55200464b573092;

    if(utility::issharedfuncdefined(#"zm_dinj", #"hash_82f3df73536352e5")) {
      utility::callsharedfunc(#"zm_dinj", #"hash_82f3df73536352e5", var_f55200464b573092);
    }
  }

  scriptable::scriptable_adddamagedcallback(&function_764d79c7408016d6);
  scriptable::scriptable_adddamagedcallback(&function_32d7ec6937cda318);
  var_57f8690ddf136c98 = utility::getStructArray("aether_generator_infestation_core", "targetname");

  foreach(struct in var_57f8690ddf136c98) {
    assert(isDefined(level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters]), "<dev string:x153>");
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters];
    var_2e34876e86fba0d0 = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_infestation_core", Generator.origin, Generator.angles);
    var_2e34876e86fba0d0.Vines = spawnscriptable(%"zm_sat_firefly_pap_aether_generator_infestation_core_vines", Generator.origin, Generator.angles);
    var_2e34876e86fba0d0 setscriptablepartstate("health", "ignore_damage");
    var_2e34876e86fba0d0.Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters];
    level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_2e34876e86fba0d0 = var_2e34876e86fba0d0;

    if(utility::issharedfuncdefined(#"zm_dinj", #"hash_82f3df73536352e5")) {
      utility::callsharedfunc(#"zm_dinj", #"hash_82f3df73536352e5", var_2e34876e86fba0d0);
    }
  }

  if(level zm_save::function_1dda3554974a999e()) {
    level thread function_28cd5c7d2ae192f();
  }

  foreach(player in level.players) {
    player thread function_7a6ed2a236d87a7();
  }

  foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
    Generator thread function_bd6b9a54f91ef7df();
  }

  level utility::flag_set("pap_generator_assets_init_complete");
}

function private function_1f7fc83b06996fec(potential_enemies) {
  foreach(enemy in potential_enemies) {
    if(isDefined(enemy["scriptable"])) {
      if(issubstr(enemy["scriptable"].type, "zm_sat_firefly_pap_aether_generator_pustule")) {
        function_764d79c7408016d6(self, self, enemy["scriptable"], 50, undefined, "MOD_ELEMENTAL_DARK");
        continue;
      }

      if(issubstr(enemy["scriptable"].type, "zm_sat_firefly_pap_aether_generator_infestation_core")) {
        function_32d7ec6937cda318(self, self, enemy["scriptable"], 50, undefined, "MOD_ELEMENTAL_DARK");
      }
    }
  }
}

function private function_bd6b9a54f91ef7df() {
  self notify(#"hash_38958f363ae56614");
  self endon(#"hash_38958f363ae56614");
  level endon(#"game_ended");
  self endon(#"infestation_cleared");
  level utility::flag_wait("begin_round_logic");

  switch (self.var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      var_ab427d3665ee48f7 = zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_57ced84c016c6c03");
      break;
    case #"hash_9c5e8152de8ef99":
      var_ab427d3665ee48f7 = zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93");
      break;
    case #"hash_eff0649069653dd":
      var_ab427d3665ee48f7 = zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_1e8ab1b59c374367");
      break;
    default:
      assertmsg("<dev string:x17f>");
      break;
  }

  if(var_ab427d3665ee48f7) {
    return;
  }

  zone_struct = zone_manager::function_90e5c3e2272b0130(self.origin);

  while(true) {
    if(zone_struct.is_enabled) {
      function_892cee25f9038001();
      return;
    }

    waitframe();
  }
}

function private function_1c2a5173b92f8069(var_4d0b4c7baa1aec17) {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");

  if(!isDefined(self.var_fb44f2f10bdb1bd8)) {
    self.var_fb44f2f10bdb1bd8 = [];
  }

  switch (level.players.size) {
    case 1:
      var_4c2edd757396ffbe = randomintrange(9, 11);
      break;
    case 2:
      var_4c2edd757396ffbe = randomintrange(10, 12);
      break;
    case 3:
      var_4c2edd757396ffbe = randomintrange(11, 13);
      break;
    case 4:
      var_4c2edd757396ffbe = randomintrange(12, 14);
      break;
    default:
      var_4c2edd757396ffbe = randomintrange(9, 11);
      break;
  }

  var_10b51b9614f30801 = self.var_fd850913e59c56a8 / var_4c2edd757396ffbe;
  var_4c2edd757396ffbe -= self.var_fb44f2f10bdb1bd8.size;

  foreach(var_f55200464b573092 in self.var_fb44f2f10bdb1bd8) {
    var_f55200464b573092 function_fbcda20b1e56ee80(var_10b51b9614f30801);
  }

  if(var_4c2edd757396ffbe < 1) {
    return;
  }

  var_4d0b4c7baa1aec17 = arrayrandomize(var_4d0b4c7baa1aec17);

  foreach(index, var_f55200464b573092 in var_4d0b4c7baa1aec17) {
    if(index >= var_4c2edd757396ffbe) {
      break;
    }

    if(arraycontains(self.var_fb44f2f10bdb1bd8, var_f55200464b573092)) {
      continue;
    }

    var_f55200464b573092 function_fbcda20b1e56ee80(var_10b51b9614f30801);
    self.var_fb44f2f10bdb1bd8[self.var_fb44f2f10bdb1bd8.size] = var_f55200464b573092;
  }
}

function private function_fbcda20b1e56ee80(var_10b51b9614f30801) {
  var_f55200464b573092 = self;
  var_f55200464b573092.destroyed = 0;
  var_f55200464b573092.health = var_10b51b9614f30801;
  var_f55200464b573092.var_af9564bb9a74d19f = var_10b51b9614f30801;
  var_f55200464b573092 setscriptablepartstate("body", "show");
  var_f55200464b573092 setscriptablepartstate("health", "damage_detect");
}

function private function_5209673ff777c461() {
  var_29f4889fe5e1dc0a = self.var_fd850913e59c56a8 / self.var_fb44f2f10bdb1bd8.size;

  foreach(var_f55200464b573092 in self.var_fb44f2f10bdb1bd8) {
    var_f55200464b573092.health = var_29f4889fe5e1dc0a;
    var_f55200464b573092.var_af9564bb9a74d19f = var_29f4889fe5e1dc0a;
  }
}

function private function_7367854d740d847() {
  switch (level.players.size) {
    case 1:
      var_f93a08c86c2cd513 = 800;
      break;
    case 2:
      var_f93a08c86c2cd513 = 1000;
      break;
    case 3:
      var_f93a08c86c2cd513 = 1100;
      break;
    case 4:
      var_f93a08c86c2cd513 = 1100;
      break;
    default:
      var_f93a08c86c2cd513 = 800;
      break;
  }

  return var_f93a08c86c2cd513;
}

function private function_45fc1397bf6c0924() {
  switch (level.players.size) {
    case 1:
      var_f93a08c86c2cd513 = 500;
      break;
    case 2:
      var_f93a08c86c2cd513 = 750;
      break;
    case 3:
      var_f93a08c86c2cd513 = 1000;
      break;
    case 4:
      var_f93a08c86c2cd513 = 1250;
      break;
    default:
      var_f93a08c86c2cd513 = 500;
      break;
  }

  return var_f93a08c86c2cd513;
}

function private function_28cd5c7d2ae192f() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("pap_generator_assets_init_complete");
  var_710fd8b530f440d9 = zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_57ced84c016c6c03");

  if(isDefined(var_710fd8b530f440d9)) {
    switch (var_710fd8b530f440d9) {
      case 1:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] function_20189923a1c8d801(1, 1);
        break;
      case 2:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] function_7dcb9145104fe9af();
        break;
      case 3:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] thread function_5c8cae29c3778e59(1);
        break;
      case 4:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] function_892cee25f9038001();
        break;
      default:
        break;
    }
  }

  var_34804792407a6a54 = zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93");

  if(isDefined(var_34804792407a6a54)) {
    switch (var_34804792407a6a54) {
      case 1:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] function_20189923a1c8d801(1, 1);
        break;
      case 2:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] function_7dcb9145104fe9af();
        break;
      case 3:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] thread function_5c8cae29c3778e59(1);
        break;
      case 4:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] function_892cee25f9038001();
        break;
      default:
        break;
    }
  }

  var_e438a6cfb5ce45c = zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_1e8ab1b59c374367");

  if(isDefined(var_e438a6cfb5ce45c)) {
    switch (var_e438a6cfb5ce45c) {
      case 1:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] function_20189923a1c8d801(1, 1);
        break;
      case 2:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] function_7dcb9145104fe9af();
        break;
      case 3:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] thread function_5c8cae29c3778e59(1);
        break;
      case 4:
        level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] function_892cee25f9038001();
        break;
      default:
        break;
    }
  }

  level utility::flag_set("pap_quest_generator_save_restore_complete");
}

function private function_7e66039289e9ad28() {
  var_1c6fbca79eeead93 = level zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_497cee0998e16c06");

  if(var_1c6fbca79eeead93 == 2) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
  } else {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"];
  }

  return Generator;
}

function private function_dbdf455da9d150da() {
  if(zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_57ced84c016c6c03") == 2 && zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93") == 2) {
    var_620a38a69407feca = distance2dsquared(level.wonder_veh.origin, level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"].origin);
    var_cd6a4b8d5041a135 = distance2dsquared(level.wonder_veh.origin, level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"].origin);

    if(var_620a38a69407feca < var_cd6a4b8d5041a135) {
      return level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"];
    } else {
      return level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
    }

    return;
  }

  if(zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_57ced84c016c6c03") == 2) {
    return level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"];
  }

  if(zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93") == 2) {
    return level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
  }
}

function private function_764d79c7408016d6(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_sat_firefly_pap_aether_generator_pustule_01" && instance.type != % "zm_sat_firefly_pap_aether_generator_pustule_02" && instance.type != % "zm_sat_firefly_pap_aether_generator_pustule_03" || instance.destroyed) {
    return;
  }

  if(instance.Generator utility::ent_flag("stage_changing")) {
    return;
  }

  if(isDefined(instance.health)) {
    if(isPlayer(eattacker)) {
      idamage = instance function_40d810b7cf594a30(idamage, smeansofdeath, objweapon, einflictor);

      if(!instance.Generator utility::ent_flag("infestation_event_active")) {
        instance.Generator function_e407f1f156fa0e80(eattacker);
      }

      if(idamage > 0) {
        instance.health -= idamage;
        eattacker damagefeedback::updatehitmarker("standard", instance.health <= 0, undefined, 0, undefined);
      }

      if(instance.health <= 0) {
        instance setscriptablepartstate("health", "ignore_damage");
        instance setscriptablepartstate("body", "bursted");
        instance.destroyed = 1;
        instance.Generator function_ea2137afc8a3b24f();
      }
    }
  }
}

function private function_40d810b7cf594a30(idamage, smeansofdeath, objweapon, einflictor) {
  max_health = self.var_af9564bb9a74d19f;

  if(isDefined(einflictor)) {
    if(!isDefined(einflictor.var_1b47dc19ddc8f2ca)) {
      einflictor.var_1b47dc19ddc8f2ca = 0;
    }
  }

  if(isDefined(objweapon) && weapon::iswonderweapon(objweapon)) {
    if(smeansofdeath == "MOD_PROJECTILE_SPLASH") {
      idamage = function_7e38b19400aafd9d(einflictor, idamage);
    }

    return idamage;
  }

  switch (smeansofdeath) {
    case #"hash_a5123f4d02745600":
      var_8f98d87abe348e13 = int(max_health * 0.5) + 1;
      idamage = int(min(idamage, var_8f98d87abe348e13));
      return idamage;
    default:
      break;
  }

  if(objweapon.classname == "grenade") {
    idamage = function_7e38b19400aafd9d(einflictor, idamage);
    return idamage;
  }

  if(objweapon.basename == "rcxd") {
    if(smeansofdeath != "MOD_EXPLOSIVE") {
      return 0;
    } else {
      var_8f98d87abe348e13 = int(max_health * 1);
      idamage = int(min(idamage, var_8f98d87abe348e13));
    }

    return idamage;
  }

  if(objweapon.classname == "rocketlauncher") {
    if(utility::issharedfuncdefined(#"zm_dinj", #"hash_389d91ff0ab89542")) {
      if(objweapon.basename == utility::callsharedfunc(#"zm_dinj", #"hash_389d91ff0ab89542")) {
        if(smeansofdeath == "MOD_PROJECTILE") {
          idamage = int(max_health * 0.51);
        } else if(smeansofdeath == "MOD_IMPACT") {
          idamage = int(max_health * 1);
        }

        return idamage;
      }
    }

    if(objweapon.basename == "sat_ks_compound_mp") {
      return idamage;
    }

    idamage = function_7e38b19400aafd9d(einflictor, idamage);
    return idamage;
  }

  return idamage;
}

function private function_7e38b19400aafd9d(einflictor, idamage) {
  current_time = gettime();

  if(!isDefined(einflictor)) {
    return idamage;
  }

  if(isDefined(einflictor.var_ccece36867a1c869) && einflictor.var_ccece36867a1c869 - current_time > 100) {
    einflictor.var_ccece36867a1c869 = gettime();
    einflictor.var_1b47dc19ddc8f2ca = 1;
  } else if(einflictor.var_1b47dc19ddc8f2ca >= 20) {
    idamage = 0;
  } else {
    einflictor.var_ccece36867a1c869 = gettime();
    einflictor.var_1b47dc19ddc8f2ca++;
  }

  return idamage;
}

function private function_32d7ec6937cda318(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != % "zm_sat_firefly_pap_aether_generator_infestation_core") {
    return;
  }

  if(instance.Generator.var_5b5b635f0f48853b != 1 || instance.Generator utility::ent_flag("stage_changing")) {
    return;
  }

  if(isPlayer(eattacker)) {
    idamage = instance function_1738a9033650c95e(idamage, smeansofdeath, objweapon);

    if(idamage > 0) {
      eattacker damagefeedback::updatehitmarker("standard", undefined, 1, 0, undefined);
      instance.Generator function_ea2137afc8a3b24f(idamage);
    }
  }
}

function private function_1738a9033650c95e(idamage, smeansofdeath, objweapon) {
  max_health = self.Generator.var_86434b12a77588d7;

  if(isDefined(objweapon) && weapon::iswonderweapon(objweapon)) {
    var_8f98d87abe348e13 = int(max_health * 0.51);
    idamage = int(min(idamage, var_8f98d87abe348e13));
    return idamage;
  }

  switch (smeansofdeath) {
    case #"hash_a5123f4d02745600":
      var_8f98d87abe348e13 = int(max_health * 0.15) + 1;
      idamage = int(min(idamage, var_8f98d87abe348e13));
      return idamage;
    default:
      break;
  }

  if(objweapon.classname == "grenade") {
    var_8f98d87abe348e13 = int(max_health * 0.51);
    idamage = int(min(idamage, var_8f98d87abe348e13));
    return idamage;
  }

  if(objweapon.basename == "rcxd") {
    if(smeansofdeath != "MOD_EXPLOSIVE") {
      return 0;
    } else {
      var_8f98d87abe348e13 = int(max_health * 0.51);
      idamage = int(min(idamage, var_8f98d87abe348e13));
    }

    return idamage;
  }

  if(objweapon.classname == "rocketlauncher") {
    if(utility::issharedfuncdefined(#"zm_dinj", #"hash_389d91ff0ab89542")) {
      if(objweapon.basename == utility::callsharedfunc(#"zm_dinj", #"hash_389d91ff0ab89542")) {
        if(smeansofdeath == "MOD_PROJECTILE") {
          idamage = int(max_health * 0.15);
        } else if(smeansofdeath == "MOD_IMPACT") {
          idamage = int(max_health * 0.35);
        }

        return idamage;
      }
    }

    var_8f98d87abe348e13 = int(max_health * 1);
    idamage = int(min(idamage, var_8f98d87abe348e13));
    return idamage;
  }

  return idamage;
}

function private function_ea2137afc8a3b24f(var_66c741b08cb63ef8) {
  if(self.var_5b5b635f0f48853b != 1) {
    var_aed57c0a4d3bf4c3 = function_d67123b017a26934();

    if(var_aed57c0a4d3bf4c3) {
      self notify(#"hash_1cb7d7e7836141e9");
      var_40239747c9290ca6 = self.var_5b5b635f0f48853b - 1;

      switch (var_40239747c9290ca6) {
        case 1:
          function_e473767afd8ade08();
          break;
        default:
          break;
      }
    } else {
      var_3471316e3ec32d4a = function_dd6d2135a0a7bd0f();

      if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
        if(self.var_bd33d5047397e6c0 == "sunken") {
          level zm_quest::function_9f49b2a045ece8ae(var_3471316e3ec32d4a, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
        } else {
          function_ffd992482ca10a76(var_3471316e3ec32d4a);
        }
      }
    }

    return;
  }

  self.var_fd850913e59c56a8 -= var_66c741b08cb63ef8;

  if(self.var_fd850913e59c56a8 <= 0) {
    iprintlnbold("<dev string:x19d>");

    self notify(#"hash_1cb7d7e7836141e9");
    var_962c36abf8fc1624 = 0;

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator utility::ent_flag("infestation_cleared")) {
        var_962c36abf8fc1624++;
      }
    }

    if(var_962c36abf8fc1624 == 0) {
      thread function_f29a971fb5b401d9();
    }

    function_20189923a1c8d801();
  }
}

function private function_d67123b017a26934() {
  var_f8c0db3845f6672f = 1;

  foreach(var_f55200464b573092 in self.var_fb44f2f10bdb1bd8) {
    if(!var_f55200464b573092.destroyed) {
      var_f8c0db3845f6672f = 0;
    }
  }

  return var_f8c0db3845f6672f;
}

function private function_dd6d2135a0a7bd0f() {
  var_2eca7dc2f0b7b425 = self.var_fb44f2f10bdb1bd8.size;
  var_74e47ec77c7aec8 = 0;

  foreach(var_f55200464b573092 in self.var_fb44f2f10bdb1bd8) {
    if(!var_f55200464b573092.destroyed) {
      var_74e47ec77c7aec8++;
    }
  }

  var_5a8534fc98aaa306 = var_74e47ec77c7aec8 / var_2eca7dc2f0b7b425;
  return 80 * var_5a8534fc98aaa306 + 20;
}

function private function_7a6ed2a236d87a7() {
  self notify(#"hash_7ae593900f857012");
  self endon(#"hash_7ae593900f857012");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"molotov_used", grenade);
    var_4d0b4c7baa1aec17 = getentitylessscriptablearray(%"zm_sat_firefly_pap_aether_generator_pustule_01", undefined, grenade.origin, 30);
    var_4d0b4c7baa1aec17 = arraycombine(var_4d0b4c7baa1aec17, getentitylessscriptablearray(%"zm_sat_firefly_pap_aether_generator_pustule_02", undefined, grenade.origin, 30));
    var_4d0b4c7baa1aec17 = arraycombine(var_4d0b4c7baa1aec17, getentitylessscriptablearray(%"zm_sat_firefly_pap_aether_generator_pustule_03", undefined, grenade.origin, 30));

    foreach(var_f55200464b573092 in var_4d0b4c7baa1aec17) {
      var_f55200464b573092 thread function_6bc32f047ad1046c(self, grenade);
    }

    var_24a6002a4ac2efea = getentitylessscriptablearray(%"zm_sat_firefly_pap_aether_generator_infestation_core", undefined, grenade.origin, 95);

    foreach(Core in var_24a6002a4ac2efea) {
      Core thread function_6bc32f047ad1046c(self, grenade);
    }
  }
}

function private function_6bc32f047ad1046c(player, grenade) {
  self notify(#"hash_9a813a08567d94cb");
  self endon(#"hash_9a813a08567d94cb");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  self.Generator endon(#"cooling_down");
  time_elapsed = 0;

  while(true) {
    if(time_elapsed >= 8) {
      return;
    }

    if(!isDefined(self)) {
      return;
    }

    if(self getscriptablepartstate("health") == "ignore_damage" || self getscriptablepartstate("body") == "hidden") {
      wait 0.25;
      time_elapsed += 0.25;
      continue;
    }

    if(self.type == % "zm_sat_firefly_pap_aether_generator_pustule_01" || self.type == % "zm_sat_firefly_pap_aether_generator_pustule_02" || self.type == % "zm_sat_firefly_pap_aether_generator_pustule_03") {
      function_764d79c7408016d6(undefined, player, self, 15, undefined, "MOD_EXPLOSIVE", grenade.var_3d8ed75516955886);
    } else if(self.type == % "zm_sat_firefly_pap_aether_generator_infestation_core") {
      function_32d7ec6937cda318(undefined, player, self, 15, undefined, "MOD_EXPLOSIVE", grenade.var_3d8ed75516955886);
    }

    wait 0.25;
    time_elapsed += 0.25;
  }
}

function private function_99e59c97b426f7e4() {
  level endon(#"game_ended");
  wait 1.5;

  if(isDefined(self)) {
    self freescriptable();
  }
}

function private function_e407f1f156fa0e80(var_6e6722e90aa68436) {
  iprintlnbold("<dev string:x1bc>");

  if(!level utility::flag("first_clear_infestation_event_started")) {
    level utility::flag_set("first_clear_infestation_event_started");
    var_6e6722e90aa68436 thread function_3ad7970229098e00();
  }

  if(!isDefined(level.var_4167c56f077e1806.var_dd6debb03d739fc)) {
    level.var_4167c56f077e1806.var_dd6debb03d739fc = self;
  }

  if(self.var_bd33d5047397e6c0 == "sunken") {
    level notify(#"hash_313f70b69b76483");
  } else {
    level notify(#"hash_2471703945bc8d31");
    var_541f95354e1eb1d1 = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_cadac07a2223c10b");

    if(!var_541f95354e1eb1d1.completed) {
      var_541f94354e1eaf9e = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_77439cafa364fc99");
      level zm_quest::function_e65609834444650c(var_541f94354e1eaf9e, 0);
    }
  }

  self.var_fd850913e59c56a8 = function_7367854d740d847();
  function_5209673ff777c461();
  level notify(#"hash_cedb493d0aa2e656");

  if(!isDefined(self.var_5a59e4113644766b)) {
    self.var_5a59e4113644766b = 1;
  } else {
    self.var_5a59e4113644766b++;
  }

  self setscriptablepartstate("audio", "stinger_begin");
  function_a49c78e7e4973e7e(3);
  utility::ent_flag_set("infestation_event_active");
  thread function_5bac3a0f0ebc8253();
  thread function_8d09937a343f0011();
  function_67fb65497998083();
}

function private function_8d09937a343f0011() {
  level endon(#"game_ended");
  self endon(#"infestation_cleared");
  var_dc8bbbf8be7be6e = 0;

  if(!level utility::flag("clear_infestation_hud_timer_in_progress")) {
    var_dc8bbbf8be7be6e = 1;
    level utility::flag_set("clear_infestation_hud_timer_in_progress");
    thread function_fd6ff76c73e2d908();

    if(level.var_4167c56f077e1806.ref == #"hash_6da5e0cc8bfa9384") {
      var_55bf5f28f023117f = #"hash_6da5e0cc8bfa9384";
      var_fe0e62bba060478e = #"clear_infestation";
    } else if(level.var_4167c56f077e1806.ref == #"hash_2b20061a83c98bc8") {
      var_55bf5f28f023117f = #"hash_2b20061a83c98bc8";
      var_fe0e62bba060478e = #"clear_infestation";
    } else if(self.var_bd33d5047397e6c0 == "sunken") {
      var_55bf5f28f023117f = #"firefly_pap_quest";
      var_fe0e62bba060478e = #"hash_75327ace4466fad5";
    } else if(utility::flag("first_generator_cleared")) {
      var_55bf5f28f023117f = #"hash_9deee04807c7b80c";
      var_fe0e62bba060478e = #"clear_infestation";
    } else {
      var_55bf5f28f023117f = #"firefly_pap_quest";
      var_fe0e62bba060478e = #"hash_cadac07a2223c10b";
    }

    step = zm_quest::function_878e500f7d327f32(var_55bf5f28f023117f, var_fe0e62bba060478e);
    step thread function_11b494bcb828faeb();
    step utility::waittill_any("zm_quest_step_tracker_showing", "splash_before_tracker_timeout");
  }

  time_left = getdvarint(@ "hash_dd75894db09e49fe", 30);

  while(true) {
    if(var_dc8bbbf8be7be6e) {
      zm_quest::function_612a9ad0db22c29c(time_left * 1000, 1, var_55bf5f28f023117f, var_fe0e62bba060478e);
      var_3471316e3ec32d4a = function_dd6d2135a0a7bd0f();

      if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
        if(self.var_bd33d5047397e6c0 == "sunken") {
          level zm_quest::function_9f49b2a045ece8ae(var_3471316e3ec32d4a, 1, var_55bf5f28f023117f, var_fe0e62bba060478e);
        } else {
          function_ffd992482ca10a76(var_3471316e3ec32d4a);
        }
      }
    }

    wait 1;
    time_left--;

    if(time_left <= 0) {
      function_5c8cae29c3778e59();
      return;
    }
  }
}

function private function_11b494bcb828faeb() {
  level endon(#"game_ended");
  self endon(#"zm_quest_step_tracker_showing");
  wait 10;
  self notify(#"splash_before_tracker_timeout");
}

function private function_fd6ff76c73e2d908() {
  level endon(#"game_ended");
  utility::ent_flag_wait_any("infestation_cleared", "cooling_down");
  level utility::flag_clear("clear_infestation_hud_timer_in_progress");
}

function private function_5bac3a0f0ebc8253() {
  level endon(#"game_ended");
  self endon(#"infestation_cleared");
  self endon(#"cooling_down");
  a_alive_players = utility::get_alive_players();
  var_55b4820aa585b4f0 = a_alive_players.size * 5 + 10;
  round_number = zm_round_logic::function_c00961f92fc28240();
  var_de539f54e6451957 = function_3807d834d4cba337();
  var_cf16460c5f637668 = 2;

  if(zm_utility::get_round_number() > 4) {
    var_cf16460c5f637668 = 5;
  } else if(self.var_5a59e4113644766b > 2) {
    var_cf16460c5f637668 = 5;
  }

  var_17701b6cda5a0d3a = "zombie_base";

  while(utility::ent_flag("infestation_event_active")) {
    var_eef41c87cb0f84b1 = zm_utility::function_cf67225ad7a03071();
    var_ae1ed70b7b50bc1a = getaiarrayinradius(self.origin, 750, zm_utility::function_bd2c15d9f0354e97());

    if(var_eef41c87cb0f84b1 >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
      var_29155e0ed4821acf = arraycombineunique(var_ae1ed70b7b50bc1a, self.var_725afa5fbef29930);
      var_d7b3a1f33b95bf77 = zm_utility::function_922d522db5f1ceda(1, ["normal"], var_29155e0ed4821acf);

      if(!var_d7b3a1f33b95bf77) {
        waitframe();
        continue;
      }
    }

    if(var_ae1ed70b7b50bc1a.size >= var_55b4820aa585b4f0) {
      waitframe();
      continue;
    }

    spawners = zone_spawner::function_20c574a6ba7cc5c6(var_de539f54e6451957, var_17701b6cda5a0d3a);

    if(!isDefined(spawners) || spawners.size <= 0) {
      waitframe();
      continue;
    }

    var_de48a45b1c40e0e4 = utility::array_random(spawners);
    var_aa7147cdf545a162 = distancesquared(self.origin, var_de48a45b1c40e0e4.origin);

    if(var_aa7147cdf545a162 > squared(800)) {
      waitframe();
      continue;
    }

    thread function_727a6ade54c0d137(var_17701b6cda5a0d3a, var_de48a45b1c40e0e4, round_number);
    wait var_cf16460c5f637668;
  }
}

function private function_3807d834d4cba337() {
  assert(isDefined(self.var_bd33d5047397e6c0), "<dev string:x1d6>");

  switch (self.var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      var_cfdcb332178e0755 = ["zone_lakefront_cliffs_south"];
      break;
    case #"hash_9c5e8152de8ef99":
      var_cfdcb332178e0755 = ["zone_farm", "zone_farm_gate"];
      break;
    case #"hash_eff0649069653dd":
      var_cfdcb332178e0755 = ["zone_sunken_platform", "zone_sunken_platform_close_to_brothel"];
      break;
    default:
      assertmsg("<dev string:x17f>");
      break;
  }

  return var_cfdcb332178e0755;
}

function private function_727a6ade54c0d137(zombie_type, spawner, round_number) {
  if(!utility::ent_flag("infestation_event_active")) {
    return;
  }

  zombie = agent_manager::spawn_agent(zombie_type, spawner.origin, spawner.angles, "team_two_hundred");

  if(isDefined(zombie)) {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
    zombie namespace_659599414270bd0a::function_80623a2279a4d888();
    zombie val::set("firefly_pap_quest", "allow_brot", 0);
    zombie val::set("firefly_pap_quest", "ignore_cleanup", 1);
    zombie.ignore_enemy_count = 1;
    zombie.no_powerups = 1;
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie.var_4ba4d2d97fbec4d4 = 1;
    zombie callback::add(#"on_ai_killed", &function_e6721f649aae3843, {
      #Generator: self
    });
    zombie zombie_utils::function_b9f07a39b299f9d6(round_number);
    zombie.kiastring = #"zombie_kia_mission_kill";
    zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawner);
    self.var_725afa5fbef29930[self.var_725afa5fbef29930.size] = zombie;
  }
}

function private function_e6721f649aae3843(params, var_82a9e1b3da572654) {
  if(isDefined(var_82a9e1b3da572654.Generator.var_725afa5fbef29930)) {
    var_82a9e1b3da572654.Generator.var_725afa5fbef29930 = function_46f9072493651dc9(var_82a9e1b3da572654.Generator.var_725afa5fbef29930);
  }
}

function private function_892cee25f9038001() {
  level endon(#"game_ended");
  utility::ent_flag_set("stage_changing");
  utility::ent_flag_clear("infestation_event_active");
  self.var_5b5b635f0f48853b = 2;
  self.var_fdd148a56ef7ce64 = 1;

  if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
    if(self.var_bd33d5047397e6c0 == "sunken") {
      level zm_quest::function_9f49b2a045ece8ae(100, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
    } else {
      function_ffd992482ca10a76(100);
    }
  }

  function_a49c78e7e4973e7e(4);

  iprintlnbold("<dev string:x207>");

  self setscriptablepartstate("audio", "stinger_respawn");

  foreach(cylinder in self.var_102002952a7f1925) {
    cylinder setscriptablepartstate("fx", "infestation_active");
  }

  function_1c2a5173b92f8069(self.var_4d0b4c7baa1aec17);
  self.var_fd850913e59c56a8 = function_7367854d740d847();
  utility::ent_flag_clear("stage_changing");
}

function private function_e473767afd8ade08() {
  level endon(#"game_ended");
  utility::ent_flag_set("stage_changing");
  utility::ent_flag_set("infestation_event_active");
  self.var_5b5b635f0f48853b = 1;

  if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
    if(self.var_bd33d5047397e6c0 == "sunken") {
      level zm_quest::function_9f49b2a045ece8ae(20, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
    } else {
      function_ffd992482ca10a76(20);
    }
  }

  waitframe();
  self.var_2e34876e86fba0d0 setscriptablepartstate("body", "show");
  self.var_2e34876e86fba0d0 setscriptablepartstate("health", "damage_detect");
  self.var_2e34876e86fba0d0.Vines setscriptablepartstate("body", "hide");
  self setscriptablepartstate("fx", "layer_destroyed");
  self setscriptablepartstate("audio", "stinger_core");

  foreach(var_f55200464b573092 in self.var_4d0b4c7baa1aec17) {
    var_f55200464b573092 utility::function_32b24db3127bff40("body", "hidden");
  }

  foreach(cylinder in self.var_102002952a7f1925) {
    cylinder setscriptablepartstate("fx", "layer_destroyed");
  }

  self.var_fd850913e59c56a8 = function_45fc1397bf6c0924();
  self.var_86434b12a77588d7 = self.var_fd850913e59c56a8;
  function_67fb65497998083();
  utility::ent_flag_clear("stage_changing");
}

function private function_20189923a1c8d801(var_a54fc8c132ad96ae = 0, var_9682afafe2425248 = 0) {
  if(utility::ent_flag("infestation_cleared")) {
    return;
  }

  level endon(#"game_ended");

  if(level utility::flag("first_generator_cleared") && self.var_bd33d5047397e6c0 != "sunken") {
    step = zm_quest::function_878e500f7d327f32(#"hash_9deee04807c7b80c", #"hash_10dae9b1ebcb78e5");

    if(!step.completed) {
      level zm_quest::function_e65609834444650c(step, undefined, 0);
    }

    step = zm_quest::function_878e500f7d327f32(#"hash_9deee04807c7b80c", #"clear_infestation");

    if(!step.completed) {
      level zm_quest::function_e65609834444650c(step, undefined, 0);
    }
  }

  if(self.var_bd33d5047397e6c0 != "lakefront" && self.var_367c8ec9003f6ef8 getscriptablepartstate("audio") != "on") {
    self.var_367c8ec9003f6ef8.var_9050ce4d3ac1e218 setscriptablepartstate("base", "static");
  } else if(self.var_bd33d5047397e6c0 == "lakefront" && self.var_367c8ec9003f6ef8 getscriptablepartstate("electrical_box") != "on") {
    self.var_367c8ec9003f6ef8 setscriptablepartstate("base", "static");
  }

  utility::ent_flag_set("stage_changing");
  utility::ent_flag_clear("infestation_event_active");
  utility::ent_flag_set("infestation_cleared");

  switch (self.var_bd33d5047397e6c0) {
    case #"hash_9c5e8152de8ef99":
      level utility::flag_set("first_generator_cleared");

      if(!var_9682afafe2425248) {
        zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 2);
      }

      function_ffd992482ca10a76(0);
      break;
    case #"hash_2f38b0d124dff2c9":
      level utility::flag_set("first_generator_cleared");

      if(!var_9682afafe2425248) {
        zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 1);
      }

      function_ffd992482ca10a76(0);
      break;
    case #"hash_eff0649069653dd":
      if(isDefined(level.var_4167c56f077e1806.var_dd6debb03d739fc) && self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
        level zm_quest::function_9f49b2a045ece8ae(0, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
      }

      break;
    default:
      assertmsg("<dev string:x21d>");
      break;
  }

  if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
    level.var_4167c56f077e1806.var_dd6debb03d739fc = undefined;
  }

  function_a49c78e7e4973e7e(1);

  iprintlnbold("<dev string:x245>");

  if(!var_a54fc8c132ad96ae) {
    waitframe();

    if(self.var_bd33d5047397e6c0 != "sunken") {
      var_1e5d9b3acb8a3e5d = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_77439cafa364fc99");
      var_1e5d9a3acb8a3c2a = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_cadac07a2223c10b");

      if(!var_1e5d9b3acb8a3e5d.completed) {
        level zm_quest::function_e65609834444650c(var_1e5d9b3acb8a3e5d);
      }

      if(!var_1e5d9a3acb8a3c2a.completed) {
        level zm_quest::function_e65609834444650c(var_1e5d9a3acb8a3c2a, undefined, 0);
      }
    } else {
      step = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_5d0575e20f0d331b");

      if(!step.completed) {
        level zm_quest::function_e65609834444650c(step);
      }

      step = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_75327ace4466fad5");

      if(!step.completed) {
        level zm_quest::function_e65609834444650c(step, undefined, 0);
      }
    }
  }

  self setscriptablepartstate("audio", "stinger_success");
  self setscriptablepartstate("fx", "cleared");

  foreach(cylinder in self.var_102002952a7f1925) {
    cylinder setscriptablepartstate("fx", "cleared");
  }

  self.var_2e34876e86fba0d0 setscriptablepartstate("body", "bursted");
  self.var_2e34876e86fba0d0 thread utility::delaythread(3, &function_99e59c97b426f7e4);
  self.var_2e34876e86fba0d0.Vines freescriptable();

  foreach(var_f55200464b573092 in self.var_4d0b4c7baa1aec17) {
    var_f55200464b573092 freescriptable();
  }

  function_9efe4fb54799f9e8();
  function_67fb65497998083("evt_ee_complete_success_stinger");
  utility::ent_flag_clear("stage_changing");

  if(self.var_367c8ec9003f6ef8 utility::ent_flag("on")) {
    function_94f74113fccf9241(var_9682afafe2425248);
  }
}

function function_5c8cae29c3778e59(var_97787b06ac7d7c0f = 0) {
  level endon(#"game_ended");
  self notify(#"hash_1cb7d7e7836141e9");
  utility::ent_flag_clear("infestation_event_active");
  utility::ent_flag_set("cooling_down");
  self.var_5b5b635f0f48853b = 0;

  if(!var_97787b06ac7d7c0f) {
    if(!level utility::flag("generator_failed_first_time")) {
      level utility::flag_set("generator_failed_first_time");
      thread function_26ad7e7aed602b4d();
    }
  } else {
    level utility::flag_set("generator_failed_first_time");
  }

  if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
    if(self.var_bd33d5047397e6c0 == "sunken") {
      level zm_quest::function_9f49b2a045ece8ae(100, 1, #"firefly_pap_quest", #"hash_75327ace4466fad5");
    } else {
      function_ffd992482ca10a76(100);
    }

    level.var_4167c56f077e1806.var_dd6debb03d739fc = undefined;
  }

  function_a49c78e7e4973e7e(3);

  iprintlnbold("<dev string:x259>");

  waitframe();
  self.var_2e34876e86fba0d0 setscriptablepartstate("body", "cooldown");
  self.var_2e34876e86fba0d0.Vines setscriptablepartstate("body", "covered");
  self setscriptablepartstate("audio", "stinger_fail");

  foreach(var_f55200464b573092 in self.var_fb44f2f10bdb1bd8) {
    if(var_f55200464b573092 getscriptablepartstate("body") == "show") {
      var_f55200464b573092 setscriptablepartstate("body", "stone");
      continue;
    }

    arrayremove(self.var_fb44f2f10bdb1bd8, var_f55200464b573092);
  }

  self setscriptablepartstate("fx", "failed");

  foreach(cylinder in self.var_102002952a7f1925) {
    cylinder setscriptablepartstate("fx", "failed");
  }

  function_9efe4fb54799f9e8();

  if(var_97787b06ac7d7c0f) {
    level waittill(#"on_round_start");
  }

  level waittill(#"on_round_start");
  utility::ent_flag_clear("cooling_down");
  thread function_892cee25f9038001();
}

function private function_7dcb9145104fe9af() {
  level endon(#"game_ended");
  function_20189923a1c8d801(1, 1);
  function_94f74113fccf9241(1);
}

function private function_a49c78e7e4973e7e(stage) {
  if(!isDefined(stage)) {
    switch (self.var_bd33d5047397e6c0) {
      case #"hash_2f38b0d124dff2c9":
        level zm_quest::function_6265be8d0549e1b1(level.var_4167c56f077e1806.ref, #"hash_57ced84c016c6c03");
        break;
      case #"hash_9c5e8152de8ef99":
        level zm_quest::function_6265be8d0549e1b1(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93");
        break;
      case #"hash_eff0649069653dd":
        level zm_quest::function_6265be8d0549e1b1(level.var_4167c56f077e1806.ref, #"hash_1e8ab1b59c374367");
        break;
      default:
        assertmsg("<dev string:x17f>");
        break;
    }

    return;
  }

  switch (self.var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"hash_57ced84c016c6c03", stage);
      break;
    case #"hash_9c5e8152de8ef99":
      level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93", stage);
      break;
    case #"hash_eff0649069653dd":
      level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"hash_1e8ab1b59c374367", stage);
      break;
    default:
      assertmsg("<dev string:x17f>");
      break;
  }
}

function private function_9efe4fb54799f9e8() {
  level endon(#"game_ended");
  playFXOnTag(level._effect["generator_blast"], self, "tag_origin");
  wait 0.5;

  foreach(zom in self.var_725afa5fbef29930) {
    zom thread function_a7c08aebf358218();
  }

  var_f1e09242bd38f8a = getaiarrayinradius(self.origin, 800, zm_utility::function_bd2c15d9f0354e97());

  foreach(zom in var_f1e09242bd38f8a) {
    zom thread function_a7c08aebf358218();
  }
}

function private function_a7c08aebf358218() {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.aicategory == "hvt" || self.aicategory == "boss") {
    return;
  }

  if(!zm_utility::function_b93288512cab9b8c(self)) {
    return;
  }

  if(val::get("damageshield")) {
    return;
  }

  if(self.var_698cf8d8d4a8cbb9) {
    self.nuked = 1;
    self.full_gib = 1;
    self.forceannihilate = 1;
    self.no_powerups = 1;
    self.var_a13bed1ac47e1b2c = 1;
    self.var_66504c8a8a5ed6dd = 1;
    self kill();
  }

  if(!self.var_4ba4d2d97fbec4d4 && self.aicategory != "normal") {
    zm_cleanup_manager::function_44f5bec4abb163f1(undefined, 1);
    return;
  }

  zombie_stun::stun_ai(100);
  wait randomfloatrange(0.25, 0.5);

  if(isalive(self)) {
    if(!self.var_4ba4d2d97fbec4d4 && self.aicategory == "normal") {
      zm_cleanup_manager::function_dd62e2042418b7e5();
    }

    self.nuked = 1;
    self.full_gib = 1;
    self.forceannihilate = 1;
    self.no_powerups = 1;
    self.var_a13bed1ac47e1b2c = 1;
    self.var_66504c8a8a5ed6dd = 1;
    self kill();
  }
}

function private function_67fb65497998083(var_bc17616c7682f5c7) {
  a_players = getplayersinradius(self.origin, 500);

  foreach(player in a_players) {
    player playRumbleOnEntity("damage_heavy");
    player earthquakeforplayer(0.3, 2, player.origin, 100);
  }
}

function private function_e32ca911bc875b4d(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(isDefined(level.var_cbe0c7aecbbd5064)) {
    return [[level.var_cbe0c7aecbbd5064]](interact, player);
  }

  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_11839ec085cbe55f(player) {
  if(isDefined(level.var_ef98efe43679ef7a)) {
    return [[level.var_ef98efe43679ef7a]](self, player);
  }

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }
}

function on_player_connect(params) {
  if(level utility::flag_exist("power_on1")) {
    utility::delaythread(10, &function_e9389fe557ab47ee, "we_lgt_power_on_cabin");
  }

  if(level utility::flag_exist("power_on2")) {
    utility::delaythread(10, &function_e9389fe557ab47ee, "we_lgt_power_on_farm");
  }

  if(level utility::flag_exist("power_on3")) {
    utility::delaythread(10, &function_e9389fe557ab47ee, "we_lgt_power_on_ashwood");
  }
}

function private function_e9389fe557ab47ee(world_event) {
  activateworldevent(world_event);
}

function private function_2887c738fc2a5395(world_event) {
  deactivateworldevent(world_event);
}

function private function_94f74113fccf9241(var_9682afafe2425248 = 0, var_a54fc8c132ad96ae = 0, var_dd682273ab8c4a44) {
  level endon(#"game_ended");

  if(!var_9682afafe2425248 && var_dd682273ab8c4a44) {
    var_8ed81d894da30d42 = 0;

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator utility::ent_flag("activated")) {
        var_8ed81d894da30d42++;
      }
    }

    if(var_8ed81d894da30d42 == 0) {
      thread function_bdc49698e401c257(var_dd682273ab8c4a44);
    } else if(var_8ed81d894da30d42 == 2) {
      thread function_10452585f63bcddf(var_dd682273ab8c4a44);
    }
  }

  if(utility::ent_flag("activated")) {
    return;
  }

  utility::ent_flag_set("activated");

  if(var_9682afafe2425248) {
    var_a54fc8c132ad96ae = 1;
  }

  iprintlnbold("<dev string:x272>");

  function_a49c78e7e4973e7e(2);
  self setModel(%"sat_zm_aether_energy_generator_main_on_fxanim");
  self setscriptablepartstate("fx", "activate");
  thread function_c0aca2b74f354669();

  if(!var_9682afafe2425248) {
    foreach(cylinder in self.var_102002952a7f1925) {
      cylinder setscriptablepartstate("fx", "on");
    }
  } else {
    foreach(cylinder in self.var_102002952a7f1925) {
      cylinder setscriptablepartstate("fx", "force_on");
    }
  }

  switch (self.var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      level utility::flag_set("generator_1_activated");

      if(!var_9682afafe2425248) {
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 1);
      }

      if(!var_a54fc8c132ad96ae) {
        wait 5;
      }

      level utility::flag_set("power_on1");
      activateworldevent("we_lgt_power_on_cabin");
      level function_7e95b2322b9820b6("lakefront");
      break;
    case #"hash_9c5e8152de8ef99":
      level utility::flag_set("generator_1_activated");

      if(!var_9682afafe2425248) {
        level zm_quest::function_4eefe6de31f5ddab(#"firefly_pap_quest", #"hash_497cee0998e16c06", 2);
      }

      if(!var_a54fc8c132ad96ae) {
        wait 0.6;
        wait 5;
      }

      level utility::flag_set("power_on2");
      activateworldevent("we_lgt_power_on_farm");
      level function_7e95b2322b9820b6("farm");
      break;
    case #"hash_eff0649069653dd":
      level utility::flag_set("generator_sunken_activated");

      if(!var_a54fc8c132ad96ae) {
        wait 0.6;
        wait 5;
      }

      level utility::flag_set("power_on3");
      activateworldevent("we_lgt_power_on_ashwood");
      level function_7e95b2322b9820b6("sunken");
      break;
    default:
      assert("<dev string:x287>" + self.var_bd33d5047397e6c0);
      break;
  }

  utility::flag_set(self.var_bb3cfcbf65750e32);

  if(level utility::flag("power_on2") && level utility::flag("power_on1")) {
    foreach(step in level.var_759d027eca7a10d1.steps) {
      if(!step.completed) {
        level zm_quest::function_e65609834444650c(step);
      }
    }
  }
}

function private function_c0aca2b74f354669() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"hash_d4adc6c8f40817d6");
    thread zm_utility::function_1d82e63812f9640a(self.origin, 200, 0.5, "damage_heavy", 0.2, 300, "damage_light", 0.15);
  }
}

function private function_fcfb9d7c9720b6da() {
  level endon(#"game_ended");
  level utility::flag_wait("pap_generator_assets_init_complete");
  var_b5809cfa7fb65f9 = utility::getStructArray("power_switch", "targetname");

  foreach(struct in var_b5809cfa7fb65f9) {
    assert(isDefined(level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters]), "<dev string:x2b2>");

    if(struct.script_parameters == "lakefront") {
      var_f21589e51c3a56 = spawnscriptable(%"zm_sat_firefly_pap_power_switch_lake", struct.origin, struct.angles);
      var_f21589e51c3a56 thread function_e3e5bc3589b6c96e();
    } else {
      if(struct.script_parameters == "sunken") {
        var_f21589e51c3a56 = spawnscriptable(%"zm_sat_firefly_pap_power_switch_small", struct.origin, struct.angles);
      } else {
        var_f21589e51c3a56 = spawnscriptable(%"zm_sat_firefly_pap_power_switch", struct.origin, struct.angles);
      }

      var_4118aec8470d34de = utility::getStruct(struct.target, "targetname");
      var_f21589e51c3a56.var_9050ce4d3ac1e218 = utility::spawn_model(%"sat_zm_power_switch_handle", var_4118aec8470d34de.origin, var_4118aec8470d34de.angles);
    }

    var_81ba5094f6cf0941 = interaction::function_2558ae94964fd952(var_f21589e51c3a56, &function_856a35b894d372be, undefined, undefined, &function_ed5688c31e5210bc);
    var_81ba5094f6cf0941.Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters];
    level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_367c8ec9003f6ef8 = var_f21589e51c3a56;
  }

  var_c5c3e3916a3a20ca = utility::getStructArray("travel_to_sunken_waypoint_1", "targetname");

  foreach(struct in var_c5c3e3916a3a20ca) {
    assert(isDefined(struct.script_parameters), "<dev string:x2f8>");
    level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_d4ac234ee368c2ca = struct;
  }

  var_c5c3e3916a3a20ca = utility::getStructArray("travel_to_sunken_waypoint_2", "targetname");

  foreach(struct in var_c5c3e3916a3a20ca) {
    assert(isDefined(struct.script_parameters), "<dev string:x2f8>");
    level.var_4167c56f077e1806.var_81f89aa28c631a5c[struct.script_parameters].var_d4ac224ee368c097 = struct;
  }

  if(zm_save::function_1dda3554974a999e()) {
    level thread function_b24cbe85607f5b23();
  }
}

function private function_ed5688c31e5210bc(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.Generator utility::ent_flag("infestation_cleared")) {
    hintstring_obj = {
      #icon: "sat_ui_icon_zm_generic_power_switch", #buttoncallout: &"shared_hintstrings/use", #description: &"zm_sat_firefly/pap_power_switch_desc", #title: &"zm_sat_firefly/pap_power_switch_title", #type: "HINT_BUTTON"};
    return hintstring_obj;
  } else {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  return hintstring_obj;
}

function private function_856a35b894d372be(player, var_9682afafe2425248 = 0, b_skipped = 0) {
  if(utility::ent_flag("on")) {
    return;
  }

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(utility::ent_flag("power_switch_reset_in_progress")) {
    return;
  }

  if(!self.Generator utility::ent_flag("infestation_cleared")) {
    level endon(#"game_ended");
    utility::ent_flag_set("power_switch_reset_in_progress");

    if(self.Generator.var_bd33d5047397e6c0 != "lakefront") {
      self setscriptablepartstate("audio", "on_nopower");
      function_360da0acde6e7e18();
      wait 0.5;
      self setscriptablepartstate("audio", "on_to_off");
      function_360da0acde6e7e18(0.5, 1);
    } else {
      self setscriptablepartstate("electrical_box", "on_and_then_reset");
      wait 0.75;
    }

    utility::ent_flag_clear("power_switch_reset_in_progress");
    return;
  }

  if(self.Generator.var_bd33d5047397e6c0 != "lakefront") {
    self setscriptablepartstate("audio", "on");
    thread function_360da0acde6e7e18();
    self.var_9050ce4d3ac1e218 setscriptablepartstate("base", "hide");
    self.var_9050ce4d3ac1e218 calloutmarkerping::function_608710c894185549();
  }

  self.Generator thread function_94f74113fccf9241(var_9682afafe2425248, b_skipped, player);

  switch (self.Generator.var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"hash_4d37c9e8d1f2352e", 1);
      break;
    case #"hash_9c5e8152de8ef99":
      level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"hash_b3a6629d9e19a950", 1);
      break;
    case #"hash_eff0649069653dd":
      level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"hash_124733acd5f6f30c", 1);
      break;
    default:
      assertmsg("<dev string:x342>");
      break;
  }

  utility::ent_flag_set("on");

  if(self.Generator.var_bd33d5047397e6c0 != "lakefront") {
    self setscriptablepartstate("usable", "unusable");
    return;
  }

  self setscriptablepartstate("electrical_box", "on");
}

function private function_e3e5bc3589b6c96e() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_lakefront_cabin_bought");
  self setscriptablepartstate("electrical_box", "off");
}

function private function_360da0acde6e7e18(time, var_18a244e127be80ac = 0) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(time)) {
    time = 0.35;
  }

  rotation = -90;

  if(var_18a244e127be80ac) {
    rotation = 90;
  }

  var_98a008d15f044e1c = self.var_9050ce4d3ac1e218;
  var_98a008d15f044e1c rotateTo(var_98a008d15f044e1c.angles + (0, 0, rotation), time);

  if(!var_18a244e127be80ac) {
    var_98a008d15f044e1c setscriptablepartstate("fx", "on");
  }

  var_98a008d15f044e1c waittill(#"rotatedone");
}

function private function_b24cbe85607f5b23() {
  level endon(#"game_ended");
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("pap_quest_generator_save_restore_complete");

  if(level zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_4d37c9e8d1f2352e")) {
    level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"].var_367c8ec9003f6ef8 function_856a35b894d372be(undefined, 1);
  }

  if(level zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_b3a6629d9e19a950")) {
    level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"].var_367c8ec9003f6ef8 function_856a35b894d372be(undefined, 1);
  }

  if(level zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_124733acd5f6f30c")) {
    level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"].var_367c8ec9003f6ef8 function_856a35b894d372be(undefined, 1);
  }
}

function private function_7e95b2322b9820b6(var_bd33d5047397e6c0) {
  level endon(#"game_ended");

  if(level.var_3972df70ae115143) {
    return;
  }

  level utility::flag_wait("doorbuy_init_complete");
  assert(isDefined(var_bd33d5047397e6c0), "<dev string:x374>");

  switch (var_bd33d5047397e6c0) {
    case #"hash_2f38b0d124dff2c9":
      level function_743184ffb8871248("sunken_to_lakefront_ts_db", 1);
      break;
    case #"hash_9c5e8152de8ef99":
      level function_743184ffb8871248("sunken_to_farm_ts_db", 1);
      break;
    case #"hash_eff0649069653dd":
      level function_4c752ef567f5993b();
      break;
    default:
      assertmsg("<dev string:x3a8>");
      break;
  }
}

function function_4c752ef567f5993b() {
  level notify(#"hash_1a8aa5be8a431960");

  if(level.var_3972df70ae115143) {
    return;
  }

  level function_743184ffb8871248("sunken_to_lakefront_ts_db", 1);
  level function_743184ffb8871248("sunken_to_farm_ts_db", 1);

  if(!getdvarint(@ "hash_af9f3b894ff6a556", 0)) {
    level function_743184ffb8871248("sunken_to_115_ts_db", 1);
    level function_743184ffb8871248("sunken_to_launchpad_ts_db", 1);
  }
}

function private function_5c2332507afde5af(var_9fbdfdf0aa8b449e) {
  level endon(#"game_ended");
  level endon(#"hash_1a8aa5be8a431960");

  while(true) {
    foreach(player in level.players) {
      foreach(gate in var_9fbdfdf0aa8b449e) {
        if(distancesquared(player.origin, gate.origin) <= squared(650)) {
          return;
        }
      }

      waitframe();
    }

    wait 0.2;
  }
}

function function_f538355bb1ac751a() {
  level endon(#"game_ended");
  level.var_3972df70ae115143 = 1;
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_firefly_script_quest_pap_cs_completed");
  level.var_4167c56f077e1806 = zm_quest::get_quest(#"hash_6da5e0cc8bfa9384");
  level.var_4167c56f077e1806.var_a3e31c6af9c21d0c = [];
  zm_quest::register_quest_step(#"hash_6da5e0cc8bfa9384", #"hash_10dae9b1ebcb78e5", &function_2d8a491c43b82794, &function_26b9fc4e19878bc7);
  zm_quest::register_quest_step(#"hash_6da5e0cc8bfa9384", #"clear_infestation", &function_2d8a4c1c43b82e2d, &function_26b9fd4e19878dfa);
  zm_quest::register_quest_step(#"hash_6da5e0cc8bfa9384", #"flip_power_switch", &function_2d8a4b1c43b82bfa, &function_26b9fe4e1987902d);
  level function_7e12e31678bcd7a8();
  level callback::add(#"player_connect", &function_1d7dc6ccd0163192);
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"hash_6da5e0cc8bfa9384");
}

function private function_7e12e31678bcd7a8() {
  level endon(#"game_ended");
  level.var_4167c56f077e1806.var_fce0c3e197569778 = [];
  level thread function_50c7b9d446723569();
  level thread function_d506f6bdc0198dca();
  level function_b4ae20daa5051b05();
  level function_fcfb9d7c9720b6da();
  level utility::flag_wait("pap_generator_assets_init_complete");
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"].var_367c8ec9003f6ef8 function_856a35b894d372be();
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] function_94f74113fccf9241(undefined, 1);
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"].var_367c8ec9003f6ef8 function_856a35b894d372be();
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] function_94f74113fccf9241(undefined, 1);
}

function private function_2d8a491c43b82794(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
    level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_farm_survival_step_1", undefined, undefined, undefined, [Generator]);

    if(level.var_4167c56f077e1806.var_3d3007c934f2a34 || zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_2b65c5a85d3afd93") == 3) {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"generator_cooldown");
      Generator utility::function_adae3a467e19ce3("cooling_down");
      level function_7006f17257efb8b8(#"hash_6da5e0cc8bfa9384", #"hash_10dae9b1ebcb78e5");
    }
  }

  level waittill(#"hash_cedb493d0aa2e656");
}

function private function_26b9fc4e19878bc7(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level function_2f72e545c8669b3e();
}

function private function_2d8a4c1c43b82e2d(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    var_9162a5799f48d7ee = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
    level function_38448ec66340d598(var_9162a5799f48d7ee.origin + (0, 0, 150), "pap_farm_survival_step_2", undefined, undefined, undefined, [var_9162a5799f48d7ee]);
    level zm_quest::function_9f49b2a045ece8ae(100, 1, #"hash_6da5e0cc8bfa9384", #"clear_infestation");
    var_9162a5799f48d7ee utility::function_adae3a467e19ce3("infestation_event_active");

    if(!var_9162a5799f48d7ee utility::ent_flag("infestation_cleared")) {
      level function_45b00b1b3a595819();
      level zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_6da5e0cc8bfa9384", #"clear_infestation");
      waitframe();
      level thread zm_quest::function_80abdea0cd4c89a7(#"hash_6da5e0cc8bfa9384", #"hash_10dae9b1ebcb78e5");
    }
  }
}

function private function_26b9fd4e19878dfa(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_7d796b42ed821579();
  }
}

function private function_2d8a4b1c43b82bfa(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"];
    level function_38448ec66340d598(Generator.var_367c8ec9003f6ef8.origin + (0, 0, 65), "pap_farm_survival_step_3", undefined, undefined, undefined, [Generator.var_367c8ec9003f6ef8.var_9050ce4d3ac1e218]);
  }

  level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] utility::ent_flag_wait("activated");
}

function private function_26b9fe4e1987902d(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_267eca0a92304404();
  }
}

function function_2aa22232fa3bfbf6() {
  level endon(#"game_ended");
  level.var_6f60871b44475daa = 1;
  level.var_3972df70ae115143 = 1;
  level utility::flag_wait("zm_quest_initialized");
  level utility::flag_wait("zm_sat_firefly_script_quest_pap_cs_completed");
  level.var_4167c56f077e1806 = zm_quest::get_quest(#"hash_2b20061a83c98bc8");
  level.var_4167c56f077e1806.var_a3e31c6af9c21d0c = [];
  zm_quest::register_quest_step(#"hash_2b20061a83c98bc8", #"hash_10dae9b1ebcb78e5", &function_fbf0c6fba65765f0, &function_2a360d5d041a755b);
  zm_quest::register_quest_step(#"hash_2b20061a83c98bc8", #"clear_infestation", &function_fbf0c9fba6576c89, &function_2a360e5d041a778e);
  zm_quest::register_quest_step(#"hash_2b20061a83c98bc8", #"flip_power_switch", &function_fbf0c8fba6576a56, &function_2a360f5d041a79c1);
  level function_f0ebb55589aae00c();
  level callback::add(#"player_connect", &function_1d7dc6ccd0163192);

  if(level.var_4167c56f077e1806.completed == 0) {
    level val::set("task_firefly_pap", "task_logic_activate", 0);
  }

  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  level thread zm_quest::start_quest(#"hash_2b20061a83c98bc8");
}

function private function_f0ebb55589aae00c() {
  level endon(#"game_ended");
  level.var_4167c56f077e1806.var_fce0c3e197569778 = [];
  level thread function_50c7b9d446723569();
  level thread function_d506f6bdc0198dca();
  level function_b4ae20daa5051b05();
  level function_fcfb9d7c9720b6da();
  level utility::flag_wait("pap_generator_assets_init_complete");
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"].var_367c8ec9003f6ef8 function_856a35b894d372be();
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["farm"] function_94f74113fccf9241(undefined, 1);
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"].var_367c8ec9003f6ef8 function_856a35b894d372be();
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["lakefront"] function_94f74113fccf9241(undefined, 1);
}

function private function_fbf0c6fba65765f0(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];
    level function_38448ec66340d598(Generator.origin + (0, 0, 150), "pap_sunken_survival_step_1", undefined, undefined, undefined, [Generator]);

    if(level.var_4167c56f077e1806.var_3d3007c934f2a34 || zm_quest::function_73720cdf21c3cfd7(level.var_4167c56f077e1806.ref, #"hash_1e8ab1b59c374367") == 3) {
      level function_7006f17257efb8b8(#"hash_cda4e7df69dd352a", #"generator_cooldown");
      Generator utility::function_adae3a467e19ce3("cooling_down");
      level function_7006f17257efb8b8(#"hash_2b20061a83c98bc8", #"hash_10dae9b1ebcb78e5");
    }
  }

  level waittill(#"hash_cedb493d0aa2e656");
}

function private function_2a360d5d041a755b(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level function_2f72e545c8669b3e();
}

function private function_fbf0c9fba6576c89(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    var_9162a5799f48d7ee = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];
    level function_38448ec66340d598(var_9162a5799f48d7ee.origin + (0, 0, 150), "pap_sunken_survival_step_2", undefined, undefined, undefined, [var_9162a5799f48d7ee]);
    level zm_quest::function_9f49b2a045ece8ae(100, 1, #"hash_2b20061a83c98bc8", #"clear_infestation");
    var_9162a5799f48d7ee utility::function_adae3a467e19ce3("infestation_event_active");

    if(!var_9162a5799f48d7ee utility::ent_flag("infestation_cleared")) {
      level function_45b00b1b3a595819();
      level zm_quest::function_fb3af5600f6a9441(3, 1, #"hash_2b20061a83c98bc8", #"clear_infestation");
      waitframe();
      level thread zm_quest::function_80abdea0cd4c89a7(#"hash_2b20061a83c98bc8", #"hash_10dae9b1ebcb78e5");
    }
  }
}

function private function_2a360e5d041a778e(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level function_d8c12d1853433b9d();
  }
}

function private function_fbf0c8fba6576a56(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"];
    level function_38448ec66340d598(Generator.var_367c8ec9003f6ef8.origin + (-10, 0, 35), "pap_sunken_survival_step_3", undefined, undefined, undefined, [Generator.var_367c8ec9003f6ef8.var_9050ce4d3ac1e218]);
  }

  level.var_4167c56f077e1806.var_81f89aa28c631a5c["sunken"] utility::ent_flag_wait("activated");
}

function private function_2a360f5d041a79c1(b_skipped, var_97787b06ac7d7c0f) {
  level function_45b00b1b3a595819();
  level val::reset("task_firefly_pap", "task_logic_activate");

  if(b_skipped && !var_97787b06ac7d7c0f && !level.var_4167c56f077e1806.var_3d3007c934f2a34) {
    level val::reset("task_firefly_pap", "task_logic_activate");

    level function_38a28bc1b6831a56();
  }
}

function private function_e709e22b5fc8c849() {
  if(getdvarint(@ "hash_bfbddb32ffc1ffa", 1)) {
    var_1e5d943acb8a2ef8 = zm_quest::function_878e500f7d327f32(#"hash_9deee04807c7b80c", #"hash_10dae9b1ebcb78e5");
    var_1e5d973acb8a3591 = zm_quest::function_878e500f7d327f32(#"hash_9deee04807c7b80c", #"clear_infestation");
    zm_quest::function_e65609834444650c(var_1e5d943acb8a2ef8, undefined, 1);
    zm_quest::function_e65609834444650c(var_1e5d973acb8a3591, undefined, 1);

    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator.var_bd33d5047397e6c0 != "<dev string:x3cc>") {
        Generator function_20189923a1c8d801(1);
      }
    }
  }
}

function private function_7d796b42ed821579() {
  if(getdvarint(@ "hash_bfbddb32ffc1ffa", 1)) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["<dev string:x3d3>"];
    Generator function_20189923a1c8d801(1);
  }
}

function private function_d8c12d1853433b9d() {
  if(getdvarint(@ "hash_bfbddb32ffc1ffa", 1)) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["<dev string:x3cc>"];
    Generator function_20189923a1c8d801(1);
  }
}

function private function_267eca0a92304404() {
  if(getdvarint(@ "hash_bfbddb32ffc1ffa", 1)) {
    foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
      if(Generator.var_bd33d5047397e6c0 != "<dev string:x3cc>") {
        Generator.var_367c8ec9003f6ef8 function_856a35b894d372be();
        Generator function_94f74113fccf9241();
      }
    }
  }
}

function private function_38a28bc1b6831a56() {
  if(getdvarint(@ "hash_bfbddb32ffc1ffa", 1)) {
    Generator = level.var_4167c56f077e1806.var_81f89aa28c631a5c["<dev string:x3cc>"];
    Generator.var_367c8ec9003f6ef8 function_856a35b894d372be();
    Generator function_94f74113fccf9241();
  }
}

function private function_cacb3190f6081c61() {
  if(getdvarint(@ "hash_bfbddb32ffc1ffa", 1)) {
    level function_743184ffb8871248("<dev string:x3d8>");
    level function_743184ffb8871248("<dev string:x3ee>");
    level function_743184ffb8871248("<dev string:x406>");
    level function_743184ffb8871248("<dev string:x422>");
  }
}

function function_8e273bcb09200a19() {
  level zm_quest::function_4eefe6de31f5ddab(level.var_4167c56f077e1806.ref, #"garage_opened", 1);
}

function private function_43c010e79a05f667(var_fe0e62bba060478e, var_d7c3e70506957e9b) {
  level endon(var_d7c3e70506957e9b);
  level endon(#"game_ended");

  while(true) {
    if(level.wonder_veh.occupants.size < 1) {
      level callback::remove(#"player_vehicle_enter", &function_311992ba5cb5b360);
      zm_quest::function_80abdea0cd4c89a7(#"firefly_pap_quest", var_fe0e62bba060478e);
      return;
    }

    waitframe();
  }
}

function private function_7006f17257efb8b8(var_55bf5f28f023117f, var_fe0e62bba060478e, var_f876db4a720ad76b, var_6573b2bbd219d66 = 2) {
  level zm_quest::function_fba942a1cfd85f5d(1, 1, var_55bf5f28f023117f, var_fe0e62bba060478e);
  level zm_quest::function_fb3af5600f6a9441(var_6573b2bbd219d66, 1, var_55bf5f28f023117f, var_fe0e62bba060478e);

  if(level zm_sat_firefly::function_24006873400b7a8()) {
    level thread zm_quest::update_guidance(var_f876db4a720ad76b, var_55bf5f28f023117f, var_fe0e62bba060478e);
  }
}

function private function_2f72e545c8669b3e() {
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"generator_cooldown");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"hash_b178bde2554d26d");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"hash_cc37078ac8023112");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"hash_8003094480a90051");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"travel_to_farm");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"hash_895b54b6a9ac3f63");
  level zm_quest::function_fb3af5600f6a9441(0, 1, #"hash_cda4e7df69dd352a", #"grab_tedd");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"generator_cooldown");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"hash_b178bde2554d26d");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"hash_cc37078ac8023112");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"hash_8003094480a90051");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"travel_to_farm");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"hash_895b54b6a9ac3f63");
  level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_cda4e7df69dd352a", #"grab_tedd");
}

function private function_55a4a97a308a2684(name) {
  if(level.wonder_veh.health <= 50) {
    if(!level utility::flag("marker_pluto_repair_active")) {
      level function_45b00b1b3a595819();
      level function_38448ec66340d598(level.wonder_veh, name, undefined, &"zm_sat_firefly/repair", 100, [level.wonder_veh]);
      level utility::flag_set("marker_pluto_repair_active");
    }

    return;
  }

  if(!level utility::flag("marker_pluto_active")) {
    level function_45b00b1b3a595819();
    level function_38448ec66340d598(level.wonder_veh, name, undefined, undefined, 100, [level.wonder_veh]);
    level utility::flag_set("marker_pluto_active");
  }
}

function private function_7d20fb299554cb15() {
  level utility::flag_clear("marker_pluto_repair_active");
  level utility::flag_clear("marker_pluto_active");
}

function private function_45b00b1b3a595819() {
  foreach(id in level.var_4167c56f077e1806.var_fce0c3e197569778) {
    level zm_quest::function_935902a323ff8f4a(id);
  }

  level.var_4167c56f077e1806.var_fce0c3e197569778 = [];

  foreach(target in level.var_4167c56f077e1806.var_a3e31c6af9c21d0c) {
    calloutmarkerping::function_ab4e5514677fba94(target);
  }

  level.var_4167c56f077e1806.var_a3e31c6af9c21d0c = [];
  function_7d20fb299554cb15();
}

function private function_38448ec66340d598(var_e397b30e7ef49596, step_name, var_8f93fe2f61b27c56 = 1, str_label, offset, var_895bdd0db4c4515) {
  if(zm_quest::function_209ca091001f4c64(#"hash_9deee04807c7b80c")) {
    return;
  }

  if(isent(var_e397b30e7ef49596)) {
    objectiveid = zm_quest::function_dc297429579c6e7f(step_name, 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_e397b30e7ef49596, offset, str_label, undefined, 0, var_8f93fe2f61b27c56, 0);
  } else {
    objectiveid = zm_quest::function_b98d4144845ffc13(step_name, 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_e397b30e7ef49596, undefined, str_label, undefined, 0, var_8f93fe2f61b27c56);
  }

  if(!level.var_4167c56f077e1806.var_a3e31c6af9c21d0c) {
    level.var_4167c56f077e1806.var_a3e31c6af9c21d0c = [];
  }

  foreach(target in var_895bdd0db4c4515) {
    if(isDefined(objectiveid)) {
      calloutmarkerping::function_9bd4bf4f8fe74b16(target, objectiveid, 6);
      level.var_4167c56f077e1806.var_a3e31c6af9c21d0c[level.var_4167c56f077e1806.var_a3e31c6af9c21d0c.size] = target;
    }
  }

  level.var_4167c56f077e1806.var_fce0c3e197569778[level.var_4167c56f077e1806.var_fce0c3e197569778.size] = objectiveid;
  return objectiveid;
}

function private function_e99281cd62b2a486(params) {
  itembundle = params.bundle;

  switch (itembundle.ref) {
    case #"hash_410bb687e9af691e":
      level function_d36bcd4a6aa8ee3(self);
      break;
    default:
      break;
  }
}

function private function_ffd992482ca10a76(amount) {
  if(self == level.var_4167c56f077e1806.var_dd6debb03d739fc) {
    if(level.var_4167c56f077e1806.ref == #"firefly_pap_quest") {
      var_1e5d9a3acb8a3c2a = zm_quest::function_878e500f7d327f32(#"firefly_pap_quest", #"hash_cadac07a2223c10b");

      if(var_1e5d9a3acb8a3c2a.completed) {
        key = #"hash_9deee04807c7b80c";
        var_fe0e62bba060478e = #"clear_infestation";
      } else {
        key = #"firefly_pap_quest";
        var_fe0e62bba060478e = #"hash_cadac07a2223c10b";
      }
    } else if(level.var_4167c56f077e1806.ref == #"hash_6da5e0cc8bfa9384") {
      key = #"hash_6da5e0cc8bfa9384";
      var_fe0e62bba060478e = #"clear_infestation";
    } else if(level.var_4167c56f077e1806.ref == #"hash_2b20061a83c98bc8") {
      key = #"hash_2b20061a83c98bc8";
      var_fe0e62bba060478e = #"clear_infestation";
    }

    level zm_quest::function_9f49b2a045ece8ae(amount, 1, key, var_fe0e62bba060478e);
  }
}

function private function_a2f0e0447c2c1e0e() {
  level endon(#"game_ended");
  self endon(#"death");
  level utility::flag_wait("match_start_vo_done");
  wait 2;

  if(level utility::flag("end_of_round_vo_playing")) {
    zm_quest::function_8934bb2a9028bdc5();
  }

  level.var_4167c56f077e1806.var_65d91ede50a64fd7 dialogue::say(#"hash_7d8f10727a91944b");

  for(timer = 0; true; timer++) {
    if(timer >= 30) {
      timer = 0;

      if(level utility::flag("end_of_round_vo_playing")) {
        continue;
      }

      level.var_4167c56f077e1806.var_65d91ede50a64fd7 dialogue::say(#"hash_7d8f10727a91944b");
    }

    wait 1;
  }
}

function private function_125fb2ac6fe73ce4(player) {
  level endon(#"game_ended");
  self endon(#"death");
  self stopsounds();
  dialogue::stop_dialogue();

  if(player) {
    if(player zm_vo::function_e85dacef47230f38()) {
      player zm_vo::function_8c1a12974bd11f01(#"hash_7f76d06eb62c5874", #"bc_flavor_player_positive");
    } else if(!level utility::flag("end_of_round_vo_playing") && level utility::flag("match_start_vo_done")) {
      dialogue::say(#"hash_72ddef7273f05a0f");
      player zm_vo::function_8c1a12974bd11f01(#"hash_70108cf331f27c8e", #"bc_flavor_player_positive");
    }
  }

  self delete();
}

function private function_f67e8ae93efa90b4(player) {
  level endon(#"game_ended");

  if(player) {
    player endon(#"death_or_disconnect");
    utility::flag_wait("tedd_attached");
    player zm_vo::function_8c1a12974bd11f01(#"silver_install", #"bc_flavor_player_positive");
    level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_bddb4186453f868", 1);
  }
}

function private function_624179b4c70b7fcc() {
  level endon(#"game_ended");
  wait 3;
  level.wonder_veh utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_bd9c8186450318d", 1);
}

function private function_3ad7970229098e00() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  zm_vo::function_8c1a12974bd11f01(#"hash_12973f35a416ac58", #"hash_5212ed7ec42f115a");
}

function private function_26ad7e7aed602b4d() {
  level endon(#"game_ended");
  self endon(#"death");
  a_players = getplayersinradius(self.origin, 800);

  if(a_players.size > 0) {
    player = a_players[randomint(a_players.size)];
    level battlechatter_mp::trysaylocalsound(player, #"bc_flavor_player_negative");
  }
}

function private function_f29a971fb5b401d9() {
  level endon(#"game_ended");
  self endon(#"death");
  a_players = getplayersinradius(self.origin, 800);
  a_players = arrayrandomize(a_players);

  foreach(player in a_players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(#"hash_a9f8c97ffdb8fda6");

      if(var_db75d3de862ce072) {
        return;
      }
    }
  }

  if(!var_db75d3de862ce072 && a_players.size > 0) {
    player = a_players[randomint(a_players.size)];
    player zm_vo::function_8c1a12974bd11f01(#"hash_a9f8c97ffdb8fda6", #"bc_flavor_player_positive");
  }
}

function private function_bdc49698e401c257(player) {
  level endon(#"game_ended");
  self endon(#"death");
  player endon(#"death_or_disconnect");
  player zm_vo::function_8c1a12974bd11f01(#"hash_736702e6410bba3d");
}

function private function_10452585f63bcddf(player) {
  level endon(#"game_ended");
  self endon(#"death");
  player endon(#"death_or_disconnect");
  player zm_vo::function_8c1a12974bd11f01(#"hash_bac00820214d900f", #"bc_flavor_player_positive");
}

function private function_fbcd0e33e7b97bd2() {
  devgui::function_9082edeb5db93280("<dev string:x445>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x462>", "<dev string:x485>", &function_89b33e43b119172f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x498>", "<dev string:x4c2>", &function_ab39312f545b3854);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4dc>", "<dev string:x501>", &function_2538c7867f97b3de);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x516>", "<dev string:x53d>", &function_bd02a2ed53d7815a);
  zm_quest::function_394bdba74beda0aa();
}

function private function_ab39312f545b3854() {
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["<dev string:x554>"] function_20189923a1c8d801(1);
}

function private function_2538c7867f97b3de() {
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["<dev string:x3d3>"] function_20189923a1c8d801(1);
}

function private function_bd02a2ed53d7815a() {
  level.var_4167c56f077e1806.var_81f89aa28c631a5c["<dev string:x3cc>"] function_20189923a1c8d801(1);
}

function private function_89b33e43b119172f() {
  foreach(Generator in level.var_4167c56f077e1806.var_81f89aa28c631a5c) {
    foreach(var_f55200464b573092 in Generator.var_4d0b4c7baa1aec17) {
      var_f55200464b573092 setscriptablepartstate("<dev string:x55e>", "<dev string:x563>");
    }
  }
}

# /