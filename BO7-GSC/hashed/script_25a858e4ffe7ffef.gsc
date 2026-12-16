/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25a858e4ffe7ffef.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_boss_fight.gsc;
#using scripts\mp\zm\gametypes\zm_guided.gsc;
#using script_49e4a4c208f44b76;
#using script_53600bb9c82cbdf2;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_fergus.gsc;
#using script_6d876fa941c49c7;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\utility;

#namespace namespace_20ffae828a153837;

function autoexec init() {
  if(game_utility::getgametype() != "zm_guided") {
    return;
  }

  function_8163d4663777f0ec();
  utility::registersharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance", &function_7c250f7751514e2a);
}

function private function_8163d4663777f0ec() {
  zm_guided::function_d82e443000e67c1d(%"sat_zm_prop_earnest", &function_a488de84e3fcfa97);
  zm_guided::function_d82e443000e67c1d(%"sat_zm_prop_chester", &function_194faee2c35dd7b4);
  zm_guided::function_d82e443000e67c1d(%"sat_wm_ww_locust_rec_prop", &function_ecd7b69ce2a8bde9);
  zm_guided::function_d82e443000e67c1d(#"hash_615dfad92a4b326b", &function_c06186b6abbad112);
  zm_guided::function_d82e443000e67c1d(#"hash_a098c327ff36b16b", &function_65b8d77b1ac486a);
  zm_guided::function_d82e443000e67c1d(#"hash_d47e7a05beac35d2", &function_71672188c3531b0b);
  zm_guided::function_d82e443000e67c1d(#"hash_cc24a7e415c2d1fa", &function_c38c2ecc3fa30c3);
  zm_guided::function_d82e443000e67c1d(#"hash_96f397939d24f478", &function_774d8a97e8abd411);
  zm_guided::function_d82e443000e67c1d(#"hash_a94659effa7c6b35", &function_29e645fe5c7f3502);
  zm_guided::function_d82e443000e67c1d(#"hash_c352c332977dea4", &function_8ad2f8049fb13eaf);
  zm_guided::function_d82e443000e67c1d(#"hash_a84e67b0741d4edb", &function_bd9f8cdd9b158e4e);
  zm_guided::function_d82e443000e67c1d(#"hash_d09ef62e904c7cc", &function_5b3d0c0333e2bd71);
  zm_guided::function_d82e443000e67c1d(#"hash_f961c7a5172671d9", &function_63d51e22e84ea998);
  zm_guided::function_d82e443000e67c1d(#"hash_8786c05a63d826c9", &function_6d0bc6db98ea2036);
  zm_guided::function_d82e443000e67c1d(#"hash_1c92cec617cca51f", &function_c5223c2a7b9f4bbc);
  zm_guided::function_d82e443000e67c1d(#"hash_d998df300dccc102", &function_7be2d6d7b97a5471);
  zm_guided::function_d82e443000e67c1d(#"hash_d3a172311502ebff", &function_52cdfce5dc996ca3);
  zm_guided::function_7438ea36f7e0a54a(#"hash_832fdaa6674df3c1", &"zm_sat_locust/hint_constellation_evan_capture");
  zm_guided::function_7438ea36f7e0a54a(#"hash_abf52d69bd7c3f52", &"ZM_SAT_LOCUST/HINT_PLACE_SUNSTONE");
}

function private function_a488de84e3fcfa97(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_earnest_lower", #type: "HINT_BUTTON"};
}

function private function_194faee2c35dd7b4(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"zm_sat_locust/hint_chester_placement", #type: "HINT_BUTTON"};
}

function private function_ecd7b69ce2a8bde9(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: interact.failed ? &"zm_sat_locust/hint_burgess_free" : &"zm_sat_locust/hint_burgess_place", #type: "HINT_BUTTON"};
}

function private function_52cdfce5dc996ca3(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: !utility::flag("ww_step_02_a") ? &"zm_sat_locust/hint_crypt_chain_place" : &"zm_sat_locust/hint_crypt_chain_pull", #type: "HINT_BUTTON"};
}

function private function_c06186b6abbad112(interact, player) {
  if(!utility::flag("mq_rm_step_02")) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_ROSCOE_OPEN", #type: "HINT_BUTTON"};
}

function private function_65b8d77b1ac486a(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_ANTENNA_SEARCH", #type: "HINT_BUTTON"};
}

function private function_71672188c3531b0b(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_ICHABOD_REPAIR", #type: "HINT_BUTTON"};
}

function private function_5b3d0c0333e2bd71(interact, player) {
  if(player.var_55d09c5e6dd5f1e2) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_NEVILLE_BRIDGE_DEPOSIT", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_63d51e22e84ea998(interact, player) {
  if(!utility::flag("mq_rp_step_03_a")) {
    if(level.var_b547902c5dc4bf22.var_a2957a86aa2ebba7 > 0) {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_INSERT_URANIUM", #type: "HINT_BUTTON"};
    } else {
      return {
        #string: &"", #type: "HINT_NOICON"};
    }

    return;
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_USE_CLAW_MACHINE", #type: "HINT_BUTTON"};
}

function private function_6d0bc6db98ea2036(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PICK_LOCK", #type: "HINT_BUTTON"};
}

function private function_bd9f8cdd9b158e4e(interact, player) {
  if(level.var_b547902c5dc4bf22.var_cf29b30fac966d56) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_SYLVESTER_ACTIVATE", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_c38c2ecc3fa30c3(interact, player) {
  if(interact.hidden) {
    if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size == 0) {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PLACE_JAR", #type: "HINT_BUTTON"};
    }

    return;
  }

  if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size > 0) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PICKUP_JAR", #type: "HINT_BUTTON"};
}

function private function_774d8a97e8abd411(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_POUR_JAR", #type: "HINT_BUTTON"};
}

function private function_29e645fe5c7f3502(interact, player) {
  if(interact.var_92312339e02c8408) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PICKUP_JAR", #type: "HINT_BUTTON"};
  }

  if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size > 0) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PLACE_JAR", #type: "HINT_BUTTON"};
  }

  machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");

  if(level.var_b547902c5dc4bf22.var_52cf00fe62f2a886.size == 0 && machine.var_5411e9605c1d79a0 > 0) {
    return {
      #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PICKUP_JAR", #type: "HINT_BUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_8ad2f8049fb13eaf(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_ATOMKRAFT_DEPOSIT", #type: "HINT_BUTTON"};
}

function private function_c5223c2a7b9f4bbc(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_LOCUST/HINT_PLACE_MACK", #type: "HINT_BUTTON"};
}

function private function_7be2d6d7b97a5471(interact, player) {
  if(!interact.var_69cdc80f6505770f.scriptable.var_4533813cb297530f) {
    return {
      #string: &"zm_sat_locust/hint_no_fish", #var_26bbd300351fde34: 0, #type: "HINT_NOBUTTON"};
  } else if(!interact.var_b71fe93f69521a61) {
    if(player namespace_e80b62c27f88cd32::function_c981f5f464e676e5()) {
      return {
        #string: &"ZM_SAT_LOCUST/HINT_PLACE_FERGUS", #var_26bbd300351fde34: 0, #type: "HINT_BUTTON"};
    } else {
      return {
        #string: &"ZM_SAT_LOCUST/HINT_NO_MORE_RODS", #var_26bbd300351fde34: 0, #type: "HINT_NOBUTTON"};
    }
  } else if(interact.var_b71fe93f69521a61 && interact.var_263b6ebc9fcb2ed3 == player) {
    if(interact.var_7eab4c144c4c6f7b) {
      return {
        #string: &"ZM_SAT_LOCUST/HINT_REEL_FERGUS", #var_26bbd300351fde34: 0, #type: "HINT_BUTTON"};
    } else {
      return {
        #string: &"ZM_SAT_LOCUST/HINT_FERGUS_PICKUP", #var_26bbd300351fde34: 0, #type: "HINT_BUTTON"};
    }
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_7c250f7751514e2a() {
  self notify(#"hash_1649f22b9ad90f51");
  self endon(#"hash_1649f22b9ad90f51");

  if(!utility::flag("pap_step_12")) {
    return;
  }

  utility::flag_wait("loading_screen_fade_out_begin");

  if(!utility::flag("ww_step_08")) {
    if(!utility::flag("ww_billiam_step_02")) {
      function_d3661fb77aad74aa();
    } else if(!utility::flag("ww_burgess_step_03")) {
      function_c94d9b98a2879cc3();
    } else {
      function_54ed08a115400802();
    }

    return;
  }

  if(!utility::flag("mq_rm_core") || !utility::flag("mq_rp_step_01_a")) {
    function_f25e302c6a23691b();
    return;
  }

  if(!utility::flag("mq_rp_core")) {
    function_82e113324133fa2e();
    return;
  }

  if(!utility::flag("mq_rl_core")) {
    function_1a83590985f1f187();
    return;
  }

  if(!utility::flag("mq_step_02")) {
    function_b5a03834799a9ea4();
    return;
  }

  zm_quest::function_317ab028e5aff982();
}

function private function_d3661fb77aad74aa() {
  if(!utility::flag("activate_crane")) {
    var_591ee6b5150c1930 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1cb916ba3ee31df5");
    level thread zm_quest::update_guidance([[var_591ee6b5150c1930, 24]], #"hash_e3aec2d006eaaee5", #"activate_crane");
    return;
  }

  if(!utility::flag("ww_billiam_step_02")) {
    var_cd3b453b9a8e9ed0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4e09c158ba9f0b1");
    level thread zm_quest::update_guidance([[var_591ee6b5150c1930, 24], [var_cd3b453b9a8e9ed0, 24]], #"hash_e3aec2d006eaaee5", #"collect_chain");
  }
}

function private function_c94d9b98a2879cc3() {
  if(!utility::flag("ww_burgess_step_02")) {
    Bait = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_56b339695cf8c87c");
    level thread zm_quest::update_guidance([[Bait, 24]], #"hash_e3aec2d006eaaee5", #"acquire_bait");
    return;
  }

  if(!utility::flag("ww_burgess_dm_place_bait")) {
    var_82105be2f21673c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9435edf7f1f7c29e");
    level thread zm_quest::update_guidance([[var_82105be2f21673c, 24]], #"hash_e3aec2d006eaaee5", #"hash_8b03b6e5bd0e8cd4");
    return;
  }

  if(!utility::flag("ww_burgess_step_03_a")) {
    var_82105be2f21673c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9435edf7f1f7c29e");
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_b4e96dfd4f5cd0d");
    return;
  }

  if(!utility::flag("ww_burgess_step_03_b")) {
    Zursa = level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa;
    level thread zm_quest::update_guidance([[Zursa, 96]], #"hash_e3aec2d006eaaee5", #"hash_de905aa854c636bf");
    return;
  }

  if(!utility::flag("ww_burgess_step_03")) {
    Lantern = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1d5ba98e3c79867c");
    Lantern setscriptablepartstate(#"objective", #"enabled");
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"collect_lantern");
  }
}

function private function_54ed08a115400802() {
  if(!utility::flag("ww_step_02_a")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f73be8e16cb86d09")) {
      var_64a3cbc824c722cb = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
      usable = var_64a3cbc824c722cb.chain;
      level thread zm_quest::update_guidance([[usable, 24]], #"hash_e3aec2d006eaaee5", #"place_chain");
    }

    return;
  }

  if(!utility::flag("ww_step_02_b")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f73be8e16cb86d09")) {
      var_64a3cbc824c722cb = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f73be8e16cb86d09");
      usable = var_64a3cbc824c722cb.chain;
      level thread zm_quest::update_guidance([[usable, 24]], #"hash_e3aec2d006eaaee5", #"reveal_crypt");
    }

    return;
  }

  if(!utility::flag("ww_step_03_a")) {
    interact = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_190817d488858e56");
    level thread zm_quest::update_guidance([[interact, 24]], #"hash_e3aec2d006eaaee5", #"place_lantern");
    return;
  }

  if(!utility::flag("ww_step_03_b")) {
    idx = level.var_7da7a066d4c8cd9f.var_d423660d79252da3;
    var_633b58333893f8f0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_96b27119d936f549");
    level thread zm_quest::update_guidance([[var_633b58333893f8f0[idx], 24]], #"hash_e3aec2d006eaaee5", #"solve_lantern");
    return;
  }

  if(!utility::flag("ww_dm_follow")) {
    zm_quest::function_317ab028e5aff982();
    return;
  }

  if(!utility::flag("ww_step_04")) {
    if(utility::flag("ww_dm_spawn_platforms")) {
      zm_quest::function_317ab028e5aff982();
    } else {
      Astrid = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2e86edbff63117fb");
      level thread zm_quest::update_guidance([[Astrid, 102]], #"hash_e3aec2d006eaaee5", #"hash_cf01f7f94f8e7d8");
    }

    return;
  }

  if(!utility::flag("ww_step_07")) {
    usable = undefined;

    foreach(safe_area in level.safe_area.nodes) {
      if(safe_area.enter.script_flag_set == "ww_step_07") {
        usable = safe_area.enter;
        break;
      }
    }

    level thread zm_quest::update_guidance([[usable, 24]], #"hash_e3aec2d006eaaee5", #"enter_lighthouse");
    return;
  }

  if(!utility::flag(#"craft_ww")) {
    usable = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_90013a88c1591def");
    level thread zm_quest::update_guidance([[usable, 24]], #"hash_e3aec2d006eaaee5", #"craft_ww");
  }
}

function private function_f25e302c6a23691b() {
  if(!utility::flag("ww_dm_exit_lighthouse")) {
    zm_quest::function_317ab028e5aff982();
    return;
  }

  if(!utility::flag("mq_rm_step_02")) {
    Crowbar = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e1b204b85412e1fb");
    level thread zm_quest::update_guidance([[Crowbar, 12]], #"hash_e3aec2d006eaaee5", #"collect_crowbar");
    return;
  }

  if(!utility::flag(#"hash_f86ab8d0731a525c")) {
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_246baaab8e88427a");
    return;
  }

  if(!utility::flag("mq_rp_step_01_a")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_3a817233cf6b90fc")) {
      Uranium = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3a817233cf6b90fc");
      Uranium setscriptablepartstate("objective", "enabled");
    }

    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_b3d111d0de8f21b");
    return;
  }

  if(!utility::flag(#"hash_a8fa833fe3563102")) {
    hint = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4f875cbcef002a3e");
    level thread zm_quest::update_guidance([[hint, 24]], #"hash_e3aec2d006eaaee5", #"hash_94d1ee301064d663");
    return;
  }

  if(!utility::flag("mq_rm_step_03")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_ded897a885bd34ad")) {
      shell = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ded897a885bd34ad");
      shell setscriptablepartstate(#"objective", #"enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_85e38cf4f364aeb8");
    } else {
      var_6f6a6bcf0361bc6a = undefined;
      crates = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_66bc71bf51846d35");

      foreach(crate in crates) {
        if(crate.contents == "shell") {
          var_6f6a6bcf0361bc6a = crate;
        }
      }

      level thread zm_quest::update_guidance([[var_6f6a6bcf0361bc6a, 24]], #"hash_e3aec2d006eaaee5", #"hash_85e38cf4f364aeb8");
    }

    return;
  }

  if(!utility::flag(#"hash_a8fa813fe3562d9c")) {
    var_a24bc6b47517c5d9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"aa_gun");
    level thread zm_quest::update_guidance([[var_a24bc6b47517c5d9, 24]], #"hash_e3aec2d006eaaee5", #"load_shell");
    return;
  }

  if(!utility::flag("mq_rm_step_04")) {
    var_a24bc6b47517c5d9 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"aa_gun");
    level thread zm_quest::update_guidance([[var_a24bc6b47517c5d9, 24]], #"hash_e3aec2d006eaaee5", #"hash_8e7888480232f7c5");
    return;
  }

  if(!utility::flag(#"hash_a8fa803fe3562be9")) {
    var_803438c67d34bc70 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_7965f9f5155f3727");
    level thread zm_quest::update_guidance([[var_803438c67d34bc70, 24]], #"hash_e3aec2d006eaaee5", #"hash_28e8fbc23bc6eff");
    return;
  }

  if(!utility::flag(#"hash_a8fa7f3fe3562a36")) {
    var_9b3ead3091199975 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_bec52bfe56bbce14");
    var_9b3ead3091199975 setscriptablepartstate(#"objective", #"enabled");
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"collect_transmitter");
    return;
  }

  if(!utility::flag(#"hash_a8fa7e3fe3562883")) {
    flags = [];

    foreach(point in level.var_db1ca16030498d75.interactions) {
      if(!isDefined(point.script_flag_set)) {
        continue;
      }

      flags[flags.size] = point;
    }

    level thread zm_quest::update_guidance([[flags[0], 24], [flags[1], 24]], #"hash_e3aec2d006eaaee5", #"hash_e5116b3858dacaad");
    return;
  }

  if(!utility::flag("mq_rm_step_06")) {
    var_d7d08cebd948bfb8 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_abb4726aa2b36131");
    level thread zm_quest::update_guidance([[var_d7d08cebd948bfb8, 24]], #"hash_e3aec2d006eaaee5", #"install_transmitter");
    return;
  }

  if(!utility::flag(#"hash_a8fa7d3fe35626d0")) {
    var_d4f84e2030d96f83 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c01102cf94fd91d6")[0];
    var_872dfdca27c7871b = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_38955e6c6cf7717d")[0];
    level thread zm_quest::update_guidance([[var_d4f84e2030d96f83, 12], [var_872dfdca27c7871b, 12]], #"hash_e3aec2d006eaaee5", #"hash_aecf1c627f8c292");
    return;
  }

  if(!utility::flag("mq_rm_step_07_a")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_145b4488d483432a")) {
      var_3da94cda724891c1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_145b4488d483432a");
      level thread zm_quest::update_guidance([[var_3da94cda724891c1, -300]], #"hash_e3aec2d006eaaee5", #"melt_ascender");
    }

    return;
  }

  if(utility::flag(#"hash_a8fa8c3fe356404d")) {
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_f9b848cfa7879665");
    return;
  }

  if(!utility::flag("mq_rm_step_07_c")) {
    if(utility::flag("mq_rm_step_07_b") && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_8668642c73327031")) {
      var_854da142dbade34 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8668642c73327031");
      level thread zm_quest::update_guidance([[var_854da142dbade34, 80]], #"hash_e3aec2d006eaaee5", #"hash_7d08e8007a436ba8");
    } else {
      var_d139642dac99917c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3d6e0a3488afa59b");

      if(!utility::flag("mq_rm_step_07_b")) {
        var_89c26dd537f8b6f3 = [#"hash_56be5844469daf4a", #"hash_56be5744469dad97"];
        ref = var_89c26dd537f8b6f3[level.var_41a9e596c74a0cf8.var_ec428ca55ae51c0e];
      } else {
        var_77adca64e4d22f45 = [#"hash_771cfbbb153243a8", #"hash_771cfebb153248c1"];
        ref = var_77adca64e4d22f45[level.var_41a9e596c74a0cf8.var_ec428ba55ae519db];
      }

      level thread zm_quest::update_guidance([[var_d139642dac99917c, 64]], #"hash_e3aec2d006eaaee5", ref);
    }

    return;
  }

  if(!utility::flag("mq_rm_step_08")) {
    var_b699cdb061cd813c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_25f192b7bac57fef");
    level thread zm_quest::update_guidance([[var_b699cdb061cd813c, 24]], #"hash_e3aec2d006eaaee5", #"collect_wb");
  }
}

function private function_82e113324133fa2e() {
  if(!utility::flag("mq_rp_step_02")) {
    debris = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b006c055b0d91d7e");
    var_6b84570797c7c8e = debris.origin + anglestoleft(debris.angles) * 64 + anglesToForward(debris.angles) * -32;
    level thread zm_quest::update_guidance([[var_6b84570797c7c8e, 100]], #"hash_e3aec2d006eaaee5", #"open_workshop");
    return;
  }

  if(!utility::flag("mq_rp_step_01")) {
    if(!utility::flag(#"hash_fdfdc31dcb64df13")) {
      if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_cfb312ccb01e6431")) {
        utility::flag_wait("poles_initalized");
      }

      var_249a7fc36cd1061 = [];
      var_be4a979112a66db0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cfb312ccb01e6431");

      foreach(rod in var_be4a979112a66db0) {
        if(isDefined(rod)) {
          new_entry = [rod, 24];
          var_249a7fc36cd1061[var_249a7fc36cd1061.size] = new_entry;
        }
      }

      new_entry = [level.var_6eb19557a84e3314.var_c24c703de99c1e68, 24];
      var_249a7fc36cd1061[var_249a7fc36cd1061.size] = new_entry;
      level thread zm_quest::update_guidance(var_249a7fc36cd1061, #"hash_e3aec2d006eaaee5", #"hash_fdfdc31dcb64df13");
    } else if(!utility::flag(#"hash_35fd63a75bced24f")) {
      namespace_7acb35c452673b3::function_5826c8ca68de9fc1();
      var_42e24bab45d415e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e14c6ea2335d2754");
      var_db9800c942f25dca = var_42e24bab45d415e[level.var_b547902c5dc4bf22.var_e29658758f888ffd];
      var_ab556827771b1b11 = var_db9800c942f25dca.var_f9cd5cbcdb7bf574.scriptable;
      level thread zm_quest::update_guidance([[var_ab556827771b1b11]], #"hash_e3aec2d006eaaee5", #"hash_8f06cfaa95a779bc");
    } else if(!utility::flag(#"hash_35fd64a75bced402")) {
      var_db9800c942f25dca = var_42e24bab45d415e[level.var_b547902c5dc4bf22.var_e29658758f888ffd];
      var_ab556827771b1b11 = var_db9800c942f25dca.var_f9cd5cbcdb7bf574.scriptable;
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_a615ae8bff73e713");
    } else if(!utility::flag(#"hash_35fd65a75bced5b5")) {
      var_42e24bab45d415e = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e14c6ea2335d2754");
      var_db9800c942f25dca = var_42e24bab45d415e[level.var_b547902c5dc4bf22.var_e29658758f888ffd];
      var_ab556827771b1b11 = var_db9800c942f25dca.var_f9cd5cbcdb7bf574.scriptable;
      level thread zm_quest::update_guidance([[var_ab556827771b1b11]], #"hash_e3aec2d006eaaee5", #"hash_dc038a26197f340a");
    } else if(!utility::flag(#"hash_f86ab6d0731a4ef6")) {
      var_db9800c942f25dca = var_42e24bab45d415e[level.var_b547902c5dc4bf22.var_e29658758f888ffd];
      var_ab556827771b1b11 = var_db9800c942f25dca.var_f9cd5cbcdb7bf574.scriptable;
      level thread zm_quest::update_guidance([[var_ab556827771b1b11]], #"hash_e3aec2d006eaaee5", #"hash_ba5ddbd81de4d8c9");
    } else if(!utility::flag(#"hash_f86ab7d0731a50a9")) {
      var_b5a00474030439a5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_980b88deb2057ea8");
      level thread zm_quest::update_guidance([[var_b5a00474030439a5, 64]], #"hash_e3aec2d006eaaee5", #"hash_54a0604850589a3c");
    } else if(!utility::flag("mq_rp_step_01_b")) {
      Uranium = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3a817533cf6b9615");
      Uranium setscriptablepartstate("objective", "enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_b3d121d0de8f3ce");
    } else if(!utility::flag(#"hash_f86ab9d0731a540f")) {
      if(!utility::flag(#"hash_5a0400a77099d116")) {
        if(function_58283cb4272bc52a("rcxd") || !namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4683ec9e64b0231")) {
          utility::flag_set(#"hash_5a0400a77099d116");

          if(!utility::flag(#"hash_5a0401a77099d2c9")) {
            if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c1cbfbb594cc679b")) {
              var_b0ee54c91337ab4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c1cbfbb594cc679b");
              level thread zm_quest::update_guidance([[var_b0ee54c91337ab4, 24]], #"hash_e3aec2d006eaaee5", #"hash_10bec1f0ae6e1f2");
            } else {
              level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_10bec1f0ae6e1f2");
            }

            namespace_7acb35c452673b3::function_cf98a4a07345ec2e();
          }
        } else if(!function_58283cb4272bc52a("rcxd") && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_4683ec9e64b0231")) {
          staged_item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_4683ec9e64b0231");
          level thread zm_quest::update_guidance([[staged_item, 24]], #"hash_e3aec2d006eaaee5", #"hash_9338bc0665abd171");
          level thread function_c5afcdf46bd86544("rcxd", #"hash_5a0400a77099d116");
        }
      } else if(!utility::flag(#"hash_5a0401a77099d2c9")) {
        if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_c1cbfbb594cc679b")) {
          var_b0ee54c91337ab4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_c1cbfbb594cc679b");
          level thread zm_quest::update_guidance([[var_b0ee54c91337ab4, 24]], #"hash_e3aec2d006eaaee5", #"hash_10bec1f0ae6e1f2");
        } else {
          level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_10bec1f0ae6e1f2");
        }

        namespace_7acb35c452673b3::function_cf98a4a07345ec2e();
      }
    } else if(!utility::flag(#"hash_f86abad0731a55c2")) {
      var_87692895afac9198 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2ae4cc0540a8e80b");

      foreach(jar in var_87692895afac9198) {
        if(jar.var_1620fc17817f1c6c.var_d30ba273f76d392e) {
          jar setscriptablepartstate(#"objective", #"enabled");
          continue;
        }

        jar setscriptablepartstate(#"usable", #"disabled");
      }

      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_6172acdb0504c920");
    } else if(!utility::flag(#"hash_f86abbd0731a5775")) {
      machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f48d6a93accac874");
      machine setscriptablepartstate(#"objective", #"none");
      var_bd69b7ed499b81e4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d3e8588dd9589cf");
      var_bd69b7ed499b81e4 setscriptablepartstate(#"objective", #"enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_5e60ddb60f28914a");
    } else if(!utility::flag(#"hash_f86abcd0731a5928")) {
      var_542dfaeca72fdfb4 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_ec5ede4c7c6a23f9");
      level thread zm_quest::update_guidance([[var_542dfaeca72fdfb4, 24]], #"hash_e3aec2d006eaaee5", #"hash_e457cca463a17a2b");
    } else if(!utility::flag(#"hash_f86abdd0731a5adb")) {
      lockpick = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_5b9a60da20c84a1f");
      level thread zm_quest::update_guidance([[lockpick, 24]], #"hash_e3aec2d006eaaee5", #"hash_bf275054e22102a3");
    } else if(!utility::flag(#"hash_f86dbad0731c8b99")) {
      var_aa2632973debc153 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_6c7f753a7756664");
      level thread zm_quest::update_guidance([[var_aa2632973debc153, 24]], #"hash_e3aec2d006eaaee5", #"hash_c90becbb71ae1422");
    } else if(!utility::flag("mq_rp_step_01_c")) {
      Uranium = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_3a817433cf6b9462");
      Uranium setscriptablepartstate("objective", "enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_b3d131d0de8f581");
    }

    return;
  }

  if(!utility::flag("mq_rp_step_03")) {
    if(!utility::flag("mq_rp_step_03_a")) {
      var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
      var_566887de7f4205e5 setscriptablepartstate(#"hash_944b976bcc0aae89", #"enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"deposit_rods");
    } else {
      var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
      var_566887de7f4205e5 setscriptablepartstate(#"hash_944b976bcc0aae89", #"disabled");
      machine = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_673ab82d0135347e");
      var_fb7471974f965d26 = machine.origin + anglesToForward(machine.angles) * 24 + anglestoright(machine.angles) * 12;

      if(utility::flag(#"hash_f86db7d0731c8680")) {
        level thread zm_quest::update_guidance([[var_fb7471974f965d26, 48]], #"hash_e3aec2d006eaaee5", #"hash_7e7c628ce81acbcd");
      } else {
        level thread zm_quest::update_guidance([[var_fb7471974f965d26, 48]], #"hash_e3aec2d006eaaee5", #"rod_puzzle");
      }
    }

    return;
  }

  if(!utility::flag("mq_rp_step_04")) {
    if(!utility::flag("mq_rp_step_04_a")) {
      if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_e79bdcc8c83f83cd")) {
        var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e79bdcc8c83f83cd");
      } else if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_f28be2826848a39b")) {
        var_566887de7f4205e5 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f28be2826848a39b");
      }

      if(var_566887de7f4205e5 getscriptablehaspart(#"objective")) {
        var_566887de7f4205e5 setscriptablepartstate(#"objective", #"none");
      }

      var_566887de7f4205e5 setscriptablepartstate(#"hash_944b976bcc0aae89", #"enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_90c01fa8afd00fc5");
    } else if(!utility::flag(#"hash_f86db9d0731c89e6")) {
      DEPOSIT = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
      level thread zm_quest::update_guidance([[DEPOSIT, 24]], #"hash_e3aec2d006eaaee5", #"hash_e0c9a5025e5cd2e6");
    } else if(!utility::flag("mq_rp_step_04_b")) {
      power_switch = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d6b4a5a27116bd73");
      level thread zm_quest::update_guidance([[power_switch, 24]], #"hash_e3aec2d006eaaee5", #"hash_9353712e6aeb2afe");
    }

    return;
  }

  if(!utility::flag("mq_rp_step_05")) {
    if(!utility::flag(#"hash_621593d8eea24f40")) {
      foreach(player in level.players) {
        zm_quest::function_38cacc34ddb8431c(player);
      }
    } else {
      foreach(player in level.players) {
        zm_quest::function_1a1a1e0bd84ac45e(player);
      }
    }

    return;
  }

  if(!utility::flag("mq_rp_step_06")) {
    if(!utility::flag("mq_rp_step_06_a")) {
      zm_quest::function_317ab028e5aff982();
      var_a5e298e05faf5da6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");

      if(var_a5e298e05faf5da6 getscriptablepartstate(#"model", 0, 1) == #"disabled") {
        var_a5e298e05faf5da6 setscriptablepartstate(#"hash_944b976bcc0aae89", #"disabled");
        var_a5e298e05faf5da6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8c446a7ac3c0792a");
      }

      if(var_a5e298e05faf5da6 getscriptablehaspart(#"objective")) {
        var_a5e298e05faf5da6 setscriptablepartstate(#"objective", #"none");
      }

      var_a5e298e05faf5da6 setscriptablepartstate(#"hash_944b976bcc0aae89", #"enabled");
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_e67af73dad21f466");
    } else {
      var_a5e298e05faf5da6 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d11214935188b417");
      var_a5e298e05faf5da6 setscriptablepartstate(#"hash_944b976bcc0aae89", #"disabled");
      DEPOSIT = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_59d80432a1a3fdb9");
      level thread zm_quest::update_guidance([[DEPOSIT, 24]], #"hash_e3aec2d006eaaee5", #"hash_f81611a91c90b209");
    }

    return;
  }

  if(!utility::flag(#"hash_f86db8d0731c8833")) {
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_6318fa7270a0013b");
    return;
  }

  zm_quest::function_317ab028e5aff982();
}

function function_1a83590985f1f187() {
  if(!utility::flag("mq_rl_step_02")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_b1ac45e87d3c09c3")) {
      var_bfddcb7b7d0e3cd8 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b1ac45e87d3c09c3");
      level thread zm_quest::update_guidance([[var_bfddcb7b7d0e3cd8, 24]], #"hash_e3aec2d006eaaee5", #"collect_fragment");
    }

    return;
  }

  if(!utility::flag("mq_rl_step_03")) {
    if(!utility::flag("mq_rl_step_03_a")) {
      var_a85aa5ffe8f1066 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
      level thread zm_quest::update_guidance([[var_a85aa5ffe8f1066, 64]], #"hash_e3aec2d006eaaee5", #"place_fragment");
    } else if(!utility::flag("mq_rl_step_03_b")) {
      var_a85aa5ffe8f1066 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");
      level thread zm_quest::update_guidance([[var_a85aa5ffe8f1066, 64]], #"hash_e3aec2d006eaaee5", #"hash_46057803af6dcc8b");
    } else if(!utility::flag("mq_rl_step_03_c")) {
      var_a85aa5ffe8f1066 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8d00b8d1f10e5389");

      if(!utility::flag(#"hash_718c5a6db53f383f")) {
        if(function_58283cb4272bc52a("zm_dinj") || !namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_2d0603d205a66b71")) {
          utility::flag_set(#"hash_718c5a6db53f383f");
          level thread zm_quest::update_guidance([[var_a85aa5ffe8f1066, 32]], #"hash_e3aec2d006eaaee5", #"hash_1a6c2f18426c14d7");
        } else if(!function_58283cb4272bc52a("zm_dinj") && namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_2d0603d205a66b71")) {
          staged_item = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_2d0603d205a66b71");
          level thread zm_quest::update_guidance([[staged_item, 24]], #"hash_e3aec2d006eaaee5", #"hash_5d03f0865e35b274");
          level thread function_c5afcdf46bd86544("zm_dinj", #"hash_718c5a6db53f383f");
        }
      } else {
        level thread zm_quest::update_guidance([[var_a85aa5ffe8f1066, 32]], #"hash_e3aec2d006eaaee5", #"hash_1a6c2f18426c14d7");
      }
    } else if(!utility::flag("mq_rl_step_03_d")) {
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"holdout");
    } else if(!utility::flag("mq_rl_step_03_e")) {
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_be030634210db169");
    }

    return;
  }

  if(!utility::flag("mq_rl_step_04")) {
    var_3e919c1915edaba3 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_49fe01f298f554e2");

    if(!utility::flag("mq_rl_step_04_a")) {
      level thread zm_quest::update_guidance([[var_3e919c1915edaba3, 24]], #"hash_e3aec2d006eaaee5", #"hash_abf52d69bd7c3f52");
    } else if(!utility::flag("mq_rl_step_04_b")) {
      level thread zm_quest::update_guidance([[var_3e919c1915edaba3, 24]], #"hash_e3aec2d006eaaee5", #"activate_offering");
    }

    return;
  }

  if(!utility::flag("mq_rl_step_05")) {
    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_e254894438a37f89")) {
      compass = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_e254894438a37f89");
      var_93dfb4dc62ef3920 = undefined;

      foreach(var_f5b16abc1d32185c in compass.var_8745eab4352b2f5d) {
        if(var_f5b16abc1d32185c.code == compass.var_fb4d6e54090ed7e9[compass.var_1e77188bbab73740]) {
          var_93dfb4dc62ef3920 = var_f5b16abc1d32185c;
          break;
        }
      }

      level thread zm_quest::update_guidance([[var_93dfb4dc62ef3920, 48]], #"hash_e3aec2d006eaaee5", #"hash_6b5a806498d19632");
    }
  }
}

function private function_b5a03834799a9ea4() {
  if(!utility::flag("boss_vote_passed")) {
    terminal = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
    level thread zm_quest::update_guidance([[terminal, 24]], #"hash_e3aec2d006eaaee5", #"hash_c6726fcf33a632ae");
    return;
  }

  if(!utility::flag("mq_bs_show_guidance")) {
    zm_quest::function_317ab028e5aff982();
    return;
  }

  if(!utility::flag("mq_bs_step_01")) {
    var_887c7621f818de31 = namespace_20a35fb89d031e70::function_d5a7054c4568605c();

    if(var_887c7621f818de31.size > 0) {
      var_efaac172cb50caf4 = [];

      foreach(var_f211aa29a6951dcd in var_887c7621f818de31) {
        if(zombie_boss_virgil::function_1293b0a7911132cb(var_f211aa29a6951dcd)) {
          continue;
        }

        var_4ab36b435d23f46c = getxhash(var_f211aa29a6951dcd.name);

        if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(var_4ab36b435d23f46c)) {
          var_4f7d0ae488f0b8a1 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(var_4ab36b435d23f46c);
        }

        if(var_4f7d0ae488f0b8a1) {
          var_efaac172cb50caf4[var_efaac172cb50caf4.size] = [var_4f7d0ae488f0b8a1];
        }
      }

      level thread zm_quest::update_guidance(var_efaac172cb50caf4, #"hash_e3aec2d006eaaee5", #"hash_685d2bd6159a25e1");
    } else {
      level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_685d2bd6159a25e1");
    }

    return;
  }

  if(!utility::flag("mq_bs_step_02_a")) {
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_9fdd558e1a18452c");
    return;
  }

  if(!utility::flag("mq_bs_step_02_b")) {
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_a8d64a5bfdf24153");
    return;
  }

  if(!utility::flag("mq_bs_step_03")) {
    level thread zm_quest::update_guidance(undefined, #"hash_e3aec2d006eaaee5", #"hash_2c70eaf6557b3171");
    return;
  }

  if(utility::flag("mq_bs_step_03")) {
    level thread zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_e3aec2d006eaaee5", #"hash_2c70eaf6557b3171");
  }
}

function private function_58283cb4272bc52a(streak_name) {
  var_7f7a15793981015b = 0;

  foreach(player in level.players) {
    if(player.streakdata.streaks.size == 0) {
      continue;
    }

    if(player.streakdata.streaks[1].streakname == streak_name) {
      var_7f7a15793981015b = 1;
    }
  }

  return var_7f7a15793981015b;
}

function private function_c5afcdf46bd86544(streak_name, flag) {
  self notify(#"hash_b896244eb4d94064");
  self endon(#"hash_b896244eb4d94064");
  level endon(#"game_ended", flag);

  while(true) {
    if(function_58283cb4272bc52a(streak_name)) {
      break;
    }

    wait 0.1;
  }

  utility::delaythread(level.framedurationseconds, &function_7c250f7751514e2a);
  utility::flag_set(flag);
}