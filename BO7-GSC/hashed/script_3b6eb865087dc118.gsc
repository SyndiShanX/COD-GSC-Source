/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b6eb865087dc118.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_657e27b4628aaf50;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a6c33b614364964;

function private autoexec __init__system__() {
  system::register(#"hash_1029a8f5163af82d", undefined, undefined, &function_fcc8fd3b8df00375);
}

function function_fcc8fd3b8df00375() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  level thread function_98864690407641bc();
}

function function_98864690407641bc() {
  utility::waittill_any_timeout(5, "create_script_initialized");
  level.var_39919ce9d7e181ff = utility::getStruct("relic_warp_loc_1", "script_noteworthy");
  level.var_a32e584ceb8b4012 = utility::getStruct("relic_warp_loc_2", "script_noteworthy");
  level.var_bfe520ab0ebcfc6f = utility::getStruct("relic_warp_loc_3", "script_noteworthy");
  level.var_90792de34fb52a71 = utility::getStructArray("relic_green_portal", "targetname");
  level.var_6db8e79c25b8c282 = utility::getStructArray("relic_yellow_portal", "targetname");
  level.var_6f3871e3c5318901 = utility::getStructArray("relic_red_portal", "targetname");
  level.var_7f13ceaacec1dc2e = [];

  if(level.var_90792de34fb52a71 && level.var_6db8e79c25b8c282 && level.var_6f3871e3c5318901) {
    if(level.gametypebundle.var_59ebff77b310078) {
      foreach(index, portal in level.var_90792de34fb52a71) {
        portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index]);
      }

      foreach(index, portal in level.var_6db8e79c25b8c282) {
        portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index]);
      }

      foreach(index, portal in level.var_6f3871e3c5318901) {
        portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index]);
      }
    }
  }

  level callback::add(#"hash_cc320162d769daec", &function_ef45683e3477d1b1);
  level callback::add(#"hash_1c0d5271eaecb02d", &function_8ac10f2e840c6068);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_c0396c9a8e871b1c", &function_e39d6d49c8c1b317);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_662b3647b6715fe0", &function_cd6ec8d944da6075);

  level thread function_73c9bcc0bccf708c();
}

function portal_spawn(var_5baed3bc95a508d1, struct, var_63dea6fc4545be8a) {
  if(!isDefined(struct)) {
    return;
  }

  if(level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal) {
    return;
  }

  foreach(player in level.players) {
    player playlocalsound("evt_relic_mrpeeks_stinger");
  }

  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1] = {};
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal = spawnscriptable("zm_relic_portals", struct.origin, struct.angles);
  waitframe();
  var_e1c13e64ab096270 = "green_portal";
  reliclist = level.var_7cbe31c66e6e65da["easy"].relics;

  if(issubstr(var_5baed3bc95a508d1, "easy")) {
    var_e1c13e64ab096270 = "green_portal";
    reliclist = level.var_7cbe31c66e6e65da["easy"].relics;
  } else if(issubstr(var_5baed3bc95a508d1, "medium")) {
    var_e1c13e64ab096270 = "yellow_portal";
    reliclist = level.var_7cbe31c66e6e65da["medium"].relics;
  } else if(issubstr(var_5baed3bc95a508d1, "hard")) {
    var_e1c13e64ab096270 = "red_portal";
    reliclist = level.var_7cbe31c66e6e65da["hard"].relics;
  }

  if(level.gametypebundle.var_59ebff77b310078) {
    var_63dea6fc4545be8a = function_ebcf998bf875708c(reliclist, 0);
  }

  if(!var_63dea6fc4545be8a) {
    return;
  }

  var_106d6c00295c54c9 = level.var_c4ffb30e278ebec8[var_63dea6fc4545be8a];
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal utility::function_7c10ea82c1e305b8("vfx", var_e1c13e64ab096270);
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.var_b5d9934f3f7aaffd = var_e1c13e64ab096270;
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.var_5baed3bc95a508d1 = var_5baed3bc95a508d1;
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact = spawnscriptable("zm_sat_relic_portal_interact", struct.origin, struct.angles);
  var_3fca795b5b4699fa = level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact;
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact = interaction::function_2558ae94964fd952(var_3fca795b5b4699fa, &function_e9d3a8c492f3262f);
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact utility::function_7c10ea82c1e305b8("relic_interact", "on_visible");
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact interaction::function_316e9b54139e4683(&function_f636bd9519c020d7);
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact.var_cfb168905b4e59ca = 55;
  level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.interact.portal = level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal;

  if(level.gametypebundle.var_59ebff77b310078) {
    level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal.var_aadb7535959da099 = &function_273ae46e243b928;
  }

  if(var_106d6c00295c54c9.var_f7e80a0ac856b06b) {
    var_a440f797160037ba = getscriptbundle(var_106d6c00295c54c9.var_f7e80a0ac856b06b);
  }

  function_404ffd9a49c2cc4b(var_5baed3bc95a508d1, var_106d6c00295c54c9, var_63dea6fc4545be8a, var_a440f797160037ba, reliclist);
  logstring("[R_MOD] Relic Portal Spawned " + var_63dea6fc4545be8a + " , " + var_106d6c00295c54c9.var_f7e80a0ac856b06b);
  return level.var_7f13ceaacec1dc2e[var_5baed3bc95a508d1].portal;
}

function function_e9d3a8c492f3262f(player) {
  if(self.var_df00f5fbf4a6d195) {
    return;
  }

  if(utility::flag("start_boss_fight")) {
    return;
  }

  if(player.interactions_disabled) {
    return;
  }

  var_14aab45251d77234 = self.var_5baed3bc95a508d1;
  challengeref = self.var_928a089b815e11df;

  if(utility::issharedfuncdefined(challengeref, #"hash_e042082431a803da")) {
    if(utility::callsharedfunc(challengeref, #"hash_e042082431a803da") == 0) {
      return;
    }
  }

  var_b3d8d0a711843f0a = "zm_sat_teleport_vortex_green";
  var_35369f8394bddd73 = "green_vs";
  var_5f420050486809d9 = level.var_39919ce9d7e181ff;

  if(issubstr(self.var_5baed3bc95a508d1, "easy")) {
    var_35369f8394bddd73 = "green_vs";
    var_5f420050486809d9 = level.var_39919ce9d7e181ff;
    var_9131196d218a197d = "green";
  } else if(issubstr(self.var_5baed3bc95a508d1, "medium")) {
    var_35369f8394bddd73 = "yellow_vs";
    var_5f420050486809d9 = level.var_a32e584ceb8b4012;
    var_9131196d218a197d = "yellow";
  } else if(issubstr(self.var_5baed3bc95a508d1, "hard")) {
    var_35369f8394bddd73 = "red_vs";
    var_5f420050486809d9 = level.var_bfe520ab0ebcfc6f;
    var_9131196d218a197d = "red";
  }

  var_5489a0edbdfeebfc = level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1];

  if(self.var_106d6c00295c54c9.var_f7e80a0ac856b06b && !level.var_65cedb384457695e) {
    if(level.gametypebundle.var_59ebff77b310078 && self.var_618de9e73de3a48d > 0) {
      level notify(#"restart_round");
      n_round = self.var_618de9e73de3a48d;
      zm_round_logic::function_68bdb49c82c0f892(n_round);
    }

    var_3faf858e79cd17bb = spawnStruct();
    var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_368ffead421750f5";
    var_3faf858e79cd17bb.header = &"hash_61740678afe29134";
    var_3faf858e79cd17bb.description = &"zm_sat_r_mod/relics_disabled_trial";
    b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb);

    if(b_passed && zm_quest::function_f98968f17772726c(1)) {
      self.var_df00f5fbf4a6d195 = 1;
      var_5489a0edbdfeebfc.portal namespace_280f87ba3e1aae8a::function_f4e21bb3d60470a2(self.var_668c08cad822fb1e, undefined, var_5f420050486809d9);
    } else {
      return;
    }

    if(!level.gametypebundle.var_59ebff77b310078) {
      if(self.portal) {
        self.portal freescriptable();
      }

      if(self) {
        self freescriptable();
      }
    }

    return;
  }

  player playsoundtoplayer(#"ui_zm_core_purchase_deny", player);
  self.var_df00f5fbf4a6d195 = 0;
}

function private function_ebcf998bf875708c(reliclist, index) {
  Relic = undefined;

  if(level.gametypebundle.var_59ebff77b310078) {
    Relic = reliclist[index].relicdata;
  }

  return Relic;
}

function function_f636bd9519c020d7(interact, player) {
  if(utility::flag("start_boss_fight")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.var_df00f5fbf4a6d195) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hint_data = interact function_1e2d92fa2ad032be(interact, player);

  if(level.gametypebundle.var_59ebff77b310078 && interact.portal) {
    player zm_utility::function_6fca5749e8c5007a(interact.portal);
  }

  var_14aab45251d77234 = interact.var_5baed3bc95a508d1;
  challengeref = interact.var_928a089b815e11df;

  if(utility::issharedfuncdefined(challengeref, #"hash_f50e57484a42476e")) {
    var_5ae30e77fc8e02ff = utility::callsharedfunc(challengeref, #"hash_f50e57484a42476e");

    if(var_5ae30e77fc8e02ff) {
      return var_5ae30e77fc8e02ff;
    }
  }

  return {
    #interactable: hint_data.interactable, #var_776a268784e089af: hint_data.var_776a268784e089af, #var_492f94db590aab17: hint_data.var_492f94db590aab17, #var_8057007f1447410b: hint_data.var_8057007f1447410b, #buttoncallout: hint_data.buttoncallout, #icon: "ui_hud_minimap_teleportation_portal", #var_609f30dc7ba9270: hint_data.var_609f30dc7ba9270, #aux_text: hint_data.aux_text, #description: hint_data.description, #title: hint_data.title, #params: [], #string: hint_data.var_ca8523ea008acd97, #type: hint_data.type
  };
}

function private function_1e2d92fa2ad032be(interact, player) {
  hint_data = {};
  hint_data.type = "HINT_BUTTON";
  hint_data.title = &"zm_sat_r_mod/crucible_desc";
  hint_data.description = interact.var_94c89824a639d812;
  hint_data.buttoncallout = &"zm_sat_r_mod/portalrelic";
  hint_data.interactable = 1;

  if(interact.var_32e452fc519bf7ea) {
    hint_data.description = interact.var_32e452fc519bf7ea;
  }

  if(interact.var_1e43d2d2d6b5cb39) {
    hint_data.aux_text = &"zm_sat_r_mod/relics_disabled_trial";
  } else {
    hint_data.var_609f30dc7ba9270 = &"zm_sat_r_mod/relics_disabled_trial";
  }

  if(level.gametypebundle.var_59ebff77b310078) {
    hint_data.var_8057007f1447410b = &"zm_sat_r_mod/portalrelic_change_relic";
    hint_data.var_492f94db590aab17 = 1;
  }

  return hint_data;
}

function function_1c0a6e520d0f0cfb(player, var_e78fe14d1a55fee9) {
  reliclist = level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.interact.reliclist;

  if(!isDefined(level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.var_7ecffaa11286203d)) {
    level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.var_7ecffaa11286203d = 0;
  }

  level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.var_7ecffaa11286203d++;

  if(level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.var_7ecffaa11286203d >= reliclist.size) {
    level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.var_7ecffaa11286203d = 0;
  }

  var_5ea0dc7889086434 = function_ebcf998bf875708c(reliclist, level.var_7f13ceaacec1dc2e[self.var_5baed3bc95a508d1].portal.var_7ecffaa11286203d);
  var_106d6c00295c54c9 = level.var_c4ffb30e278ebec8[var_5ea0dc7889086434];

  if(var_106d6c00295c54c9.var_f7e80a0ac856b06b) {
    var_a440f797160037ba = getscriptbundle(var_106d6c00295c54c9.var_f7e80a0ac856b06b);
  }

  function_404ffd9a49c2cc4b(self.var_5baed3bc95a508d1, var_106d6c00295c54c9, var_5ea0dc7889086434, var_a440f797160037ba, reliclist);
}

function function_bff3f5da92054d76(interact) {
  return true;
}

function function_273ae46e243b928(interact) {
  var_83ed92f76a8975ea = {};
  var_83ed92f76a8975ea.var_b5410045d7e4b8c4 = &function_1c0a6e520d0f0cfb;
  var_83ed92f76a8975ea.var_71dcc241ec928818 = &function_bff3f5da92054d76;
  var_83ed92f76a8975ea.var_8c429812367b06d9 = 0.5;
  return var_83ed92f76a8975ea;
}

function private function_404ffd9a49c2cc4b(var_14aab45251d77234, var_106d6c00295c54c9, var_63dea6fc4545be8a, var_a440f797160037ba, reliclist) {
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_5baed3bc95a508d1 = var_14aab45251d77234;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_106d6c00295c54c9 = var_106d6c00295c54c9;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_668c08cad822fb1e = var_63dea6fc4545be8a;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.name = var_106d6c00295c54c9.name;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_94c89824a639d812 = var_a440f797160037ba ? var_a440f797160037ba.description : undefined;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.reliclist = reliclist;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_618de9e73de3a48d = var_a440f797160037ba.var_618de9e73de3a48d;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_32e452fc519bf7ea = var_a440f797160037ba ? var_a440f797160037ba.var_b3c2cf901b97d199 : undefined;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_1e43d2d2d6b5cb39 = var_a440f797160037ba ? var_a440f797160037ba.var_b50018cd3fb7ca88 : undefined;
  level.var_7f13ceaacec1dc2e[var_14aab45251d77234].portal.interact.var_928a089b815e11df = var_a440f797160037ba ? var_a440f797160037ba.modifiertype : undefined;
}

function private function_ef45683e3477d1b1(params) {
  if(level.var_7f13ceaacec1dc2e.size > 0) {
    foreach(struct in level.var_7f13ceaacec1dc2e) {
      if(struct.portal) {
        struct.portal utility::function_7c10ea82c1e305b8("vfx", "off");

        if(struct.portal.interact) {
          struct.portal.interact.var_df00f5fbf4a6d195 = 1;
        }
      }
    }
  }
}

function private function_8ac10f2e840c6068(params) {
  if(level.var_7f13ceaacec1dc2e.size > 0) {
    foreach(struct in level.var_7f13ceaacec1dc2e) {
      if(struct.portal && struct.portal.var_b5d9934f3f7aaffd) {
        struct.portal utility::function_7c10ea82c1e305b8("vfx", struct.portal.var_b5d9934f3f7aaffd);

        if(struct.portal.interact) {
          struct.portal.interact.var_df00f5fbf4a6d195 = 0;
        }
      }
    }
  }

  if(!params.var_c5acdbec60b34aab) {
    var_4446fb7b6b8c9fc2 = level.var_c4ffb30e278ebec8[params.var_2cec3a304ac8ac34];
    index = var_4446fb7b6b8c9fc2.portalindex;
    tier = var_4446fb7b6b8c9fc2.tier;
    difficulty = namespace_c4ffb30e278ebec8::function_d0c08a0a6af33ba3(tier);

    switch (difficulty) {
      case #"hash_22ce4003c1e5227b":
        var_5489a0edbdfeebfc = level.var_90792de34fb52a71[index];
        break;
      case #"hash_c71b112fe04823d6":
        var_5489a0edbdfeebfc = level.var_6db8e79c25b8c282[index];
        break;
      case #"hash_cc9157548a55043c":
        var_5489a0edbdfeebfc = level.var_6f3871e3c5318901[index];
        break;
      default:
        break;
    }

    if(difficulty && var_5489a0edbdfeebfc) {
      portal = portal_spawn(difficulty + "_" + index, var_5489a0edbdfeebfc, params.var_2cec3a304ac8ac34);

      if(portal.interact) {
        portal.interact.var_df00f5fbf4a6d195 = 1;
      }

      portal utility::function_7c10ea82c1e305b8("vfx", "gray_portal");
      portal thread function_9dafe62383fe31d9(difficulty);
      return;
    }

    assertmsg("<dev string:x24>");
  }
}

function private function_9dafe62383fe31d9(var_184829cd590affa4) {
  level endon(#"game_ended");
  level waittill(#"on_round_start");

  switch (var_184829cd590affa4) {
    case #"hash_22ce4003c1e5227b":
      color = "green";
      break;
    case #"hash_c71b112fe04823d6":
      color = "yellow";
      break;
    case #"hash_cc9157548a55043c":
      color = "red";
      break;
    default:
      break;
  }

  utility::function_7c10ea82c1e305b8("vfx", color + "_portal");

  if(self.interact) {
    self.interact.var_df00f5fbf4a6d195 = 0;
  }
}

function function_e39d6d49c8c1b317(params) {
  var_596590136b015a9e = hashcat(%"relic:", params[0]);
  var_4446fb7b6b8c9fc2 = level.var_c4ffb30e278ebec8[var_596590136b015a9e];
  index = level.var_c4ffb30e278ebec8[var_596590136b015a9e].portalindex;

  if(!var_4446fb7b6b8c9fc2) {
    return;
  }

  tier = var_4446fb7b6b8c9fc2.tier;
  tiername = "easy" + "_" + index;
  portal = level.var_90792de34fb52a71[index];

  switch (tier) {
    case 1:
      portal = level.var_90792de34fb52a71[index];
      tiername = "easy" + "_" + index;
      break;
    case 2:
      portal = level.var_6db8e79c25b8c282[index];
      tiername = "medium" + "_" + index;
      break;
    case 3:
      portal = level.var_6f3871e3c5318901[index];
      tiername = "hard" + "_" + index;
      break;
  }

  if(level.var_7f13ceaacec1dc2e[tiername].portal) {
    level.var_7f13ceaacec1dc2e[tiername].portal freescriptable();
    level.var_7f13ceaacec1dc2e[tiername].portal.interact freescriptable();
  }

  portal_spawn(tiername, portal, var_596590136b015a9e);
}

function function_cd6ec8d944da6075(params) {
  foreach(var_596590136b015a9e, Relic in level.var_c4ffb30e278ebec8) {
    var_4446fb7b6b8c9fc2 = Relic;
    index = Relic.portalindex;

    if(!var_4446fb7b6b8c9fc2) {
      continue;
    }

    if(!var_4446fb7b6b8c9fc2.var_f7e80a0ac856b06b) {
      continue;
    }

    map_name = level.mapname;
    map_name = removesubstr(map_name, "zm_sat_");

    if(var_4446fb7b6b8c9fc2.var_8bfc4deb88469ce1 != map_name) {
      continue;
    }

    tier = var_4446fb7b6b8c9fc2.tier;
    tiername = "easy" + "_" + index;
    portal = level.var_90792de34fb52a71[index];

    switch (tier) {
      case 1:
        portal = level.var_90792de34fb52a71[index];
        tiername = "easy" + "_" + index;
        break;
      case 2:
        portal = level.var_6db8e79c25b8c282[index];
        tiername = "medium" + "_" + index;
        break;
      case 3:
        portal = level.var_6f3871e3c5318901[index];
        tiername = "hard" + "_" + index;
        break;
    }

    if(level.var_7f13ceaacec1dc2e[tiername].portal) {
      level.var_7f13ceaacec1dc2e[tiername].portal freescriptable();
      level.var_7f13ceaacec1dc2e[tiername].portal.interact freescriptable();
    }

    var_106d6c00295c54c9 = level.var_c4ffb30e278ebec8[var_596590136b015a9e];
    logstring("[R_MOD] DEBUG Relic Portal Spawned with console callback " + var_596590136b015a9e + " , " + var_106d6c00295c54c9.var_f7e80a0ac856b06b);
    portal_spawn(tiername, portal, var_596590136b015a9e);
  }
}

function function_73c9bcc0bccf708c() {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x63>");

  foreach(var_67ee68870815dc41, var_42fe1e632599ce53 in level.var_7cbe31c66e6e65da["<dev string:x76>"].relics) {
    if(isDefined(var_42fe1e632599ce53.relicdata)) {
      var_ead6cad3657a6923 = getxhashsourcename(var_42fe1e632599ce53.relicdata);
      var_ead6cad3657a6923 = removesubstr(var_ead6cad3657a6923, "<dev string:x7b>");
      index = level.var_c4ffb30e278ebec8[var_42fe1e632599ce53.relicdata].portalindex;
      devgui::function_cd4e263c1f3018ae("<dev string:x82>" + var_ead6cad3657a6923, "<dev string:x96>" + "<dev string:x76>" + "<dev string:xaa>" + var_ead6cad3657a6923 + "<dev string:xaa>" + index, &function_e04157f746064448, 0);
    }
  }

  foreach(var_67ee68870815dc41, var_42fe1e632599ce53 in level.var_7cbe31c66e6e65da["<dev string:xac>"].relics) {
    if(isDefined(var_42fe1e632599ce53.relicdata)) {
      var_ead6cad3657a6923 = getxhashsourcename(var_42fe1e632599ce53.relicdata);
      var_ead6cad3657a6923 = removesubstr(var_ead6cad3657a6923, "<dev string:x7b>");
      index = level.var_c4ffb30e278ebec8[var_42fe1e632599ce53.relicdata].portalindex;
      devgui::function_cd4e263c1f3018ae("<dev string:xb3>" + var_ead6cad3657a6923, "<dev string:x96>" + "<dev string:xac>" + "<dev string:xaa>" + var_ead6cad3657a6923 + "<dev string:xaa>" + index, &function_e04157f746064448, 0);
    }
  }

  foreach(var_67ee68870815dc41, var_42fe1e632599ce53 in level.var_7cbe31c66e6e65da["<dev string:xc8>"].relics) {
    if(isDefined(var_42fe1e632599ce53.relicdata)) {
      var_ead6cad3657a6923 = getxhashsourcename(var_42fe1e632599ce53.relicdata);
      var_ead6cad3657a6923 = removesubstr(var_ead6cad3657a6923, "<dev string:x7b>");
      index = level.var_c4ffb30e278ebec8[var_42fe1e632599ce53.relicdata].portalindex;
      devgui::function_cd4e263c1f3018ae("<dev string:xcd>" + var_ead6cad3657a6923, "<dev string:x96>" + "<dev string:xc8>" + "<dev string:xaa>" + var_ead6cad3657a6923 + "<dev string:xaa>" + index, &function_e04157f746064448, 0);
    }
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:xdf>", "<dev string:xf6>", &function_df0fbabbcab46063);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x110>", "<dev string:x127>", &function_df0fbbbbcab46296);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x141>", "<dev string:x158>", &function_df0fbcbbcab464c9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x172>", "<dev string:x18a>", &function_408f6592db135340);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a5>", "<dev string:x1bd>", &function_408f6892db1359d9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d8>", "<dev string:x1f0>", &function_408f6792db1357a6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20b>", "<dev string:x220>", &function_3825f941812ae73f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x238>", "<dev string:x24d>", &function_3825fa41812ae972);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x265>", "<dev string:x27a>", &function_3825fb41812aeba5);
  devgui::function_77df7fe7dd273e10();
}

function function_7f004e0df8400142(var_3b768c5ba5d5b8db) {
  foreach(player in level.players) {
    origin = var_3b768c5ba5d5b8db.origin;
    angles = var_3b768c5ba5d5b8db.angles + (0, -90, 0);
    right = anglestoright(var_3b768c5ba5d5b8db.angles);
    var_d6256e22332206c6 = vectortoangles(right) + (0, 180, 0);
    var_dfcdb500ce642a84 = origin + anglesToForward(angles) * 24;
    var_dfcdb500ce642a84 = getgroundposition(var_dfcdb500ce642a84, 16);
    player setOrigin(var_dfcdb500ce642a84);
    player setplayerangles(var_d6256e22332206c6);
  }
}

function function_df0fbabbcab46063(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_90792de34fb52a71[0]);
}

function function_df0fbbbbcab46296(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_90792de34fb52a71[1]);
}

function function_df0fbcbbcab464c9(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_90792de34fb52a71[2]);
}

function function_408f6592db135340(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_6db8e79c25b8c282[0]);
}

function function_408f6892db1359d9(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_6db8e79c25b8c282[1]);
}

function function_408f6792db1357a6(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_6db8e79c25b8c282[2]);
}

function function_3825f941812ae73f(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_6f3871e3c5318901[0]);
}

function function_3825fa41812ae972(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_6f3871e3c5318901[1]);
}

function function_3825fb41812aeba5(var_3b768c5ba5d5b8db) {
  function_7f004e0df8400142(level.var_6f3871e3c5318901[2]);
}

function function_e04157f746064448(params) {
  portal = level.var_90792de34fb52a71[int(params[2])];

  switch (params[0]) {
    case #"hash_22ce4003c1e5227b":
      portal = level.var_90792de34fb52a71[int(params[2])];
      break;
    case #"hash_c71b112fe04823d6":
      portal = level.var_6db8e79c25b8c282[int(params[2])];
      break;
    case #"hash_cc9157548a55043c":
      portal = level.var_6f3871e3c5318901[int(params[2])];
      break;
  }

  if(level.var_7f13ceaacec1dc2e[params[0] + "<dev string:x292>" + int(params[2])].portal) {
    level.var_7f13ceaacec1dc2e[params[0] + "<dev string:x292>" + int(params[2])].portal freescriptable();
    level.var_7f13ceaacec1dc2e[params[0] + "<dev string:x292>" + int(params[2])].portal.interact freescriptable();
  }

  var_dbf36bb24cecb4a3 = "<dev string:x7b>" + params[1];
  var_596590136b015a9e = getxhashasset(var_dbf36bb24cecb4a3);
  var_106d6c00295c54c9 = level.var_c4ffb30e278ebec8[var_596590136b015a9e];
  logstring("<dev string:x294>" + var_596590136b015a9e + "<dev string:x2b8>" + var_106d6c00295c54c9.var_f7e80a0ac856b06b);
  portal_spawn(params[0] + "<dev string:x292>" + int(params[2]), portal, var_596590136b015a9e);
}

# /