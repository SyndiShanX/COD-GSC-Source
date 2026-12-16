/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d7ec2b299be2712.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\systems\zm_interaction.gsc;
#using script_35efc59124dbb5db;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\damage;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_3de1d658cf6efb87;

function init() {
  data = {
    #var_6afd41378ae2cf21: [], #var_d0e1de01dd93b506: [#"sat_zm_quest_mantis_wwq_core": "sat_zm_mantis_ww_part_core", #"sat_zm_quest_mantis_wwq_barrel": "sat_zm_mantis_ww_part_barrel", #"sat_zm_quest_mantis_wwq_stock": "sat_zm_mantis_ww_part_stock"], #var_de058c7d66295d7f: [#"sat_zm_quest_mantis_wwq_core": utility::getStruct("ww_spawn_node_part_core", "script_noteworthy"), #"sat_zm_quest_mantis_wwq_barrel": utility::getStruct("ww_spawn_node_part_barrel", "script_noteworthy"), #"sat_zm_quest_mantis_wwq_stock": utility::getStruct("ww_spawn_node_part_stock", "script_noteworthy")], #var_cfba9edfa7080d63: [#"sat_zm_quest_mantis_wwq_stock", #"sat_zm_quest_mantis_wwq_barrel", #"sat_zm_quest_mantis_wwq_core", #"sat_zm_quest_mantis_wwq_sealant"], #var_469db0b788273953: [], #ww: undefined, #var_8d54405dd0d884f0: function_b06216bc00a58631()
  };
  level.var_f65c2466da709f8.var_1e5d983acb8a37c4 = data;
  magicbox::function_2e49cd8681e36211(1);
  utility::flag_set(#"hash_e4e0fff6792df402");
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    thread function_eb9c56bd0916eee1();
    return;
  }

  utility::flag_wait("ww_picked_up");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  level callback::add(#"player_item_drop", &function_7b7f50090b8b7a49);
  level callback::add(#"player_disconnect", &function_892bdc3baf343ac3);
  level callback::add(#"player_death", &function_892bdc3baf343ac3);
  level callback::add("zm_packed_weapon", &function_4ac95cf918146b2a);

  foreach(part in level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_50b8323dd2228861) {
    part freescriptable();
  }

  magicbox::function_2e49cd8681e36211(0);
  magicbox::function_6c4ffb8218367c4b(%"hash_415cacfc80d21aab", 3);
  utility::flag_set("mantis_ww_quest_completed");

  if(skipped || var_e4988207ae5366a6) {
    thread function_d7d22446bf1304ec();
  }
}

function private function_b06216bc00a58631() {
  var_8d54405dd0d884f0 = utility::getent_or_struct("ww_quest_crafting_table_future", "script_noteworthy");
  var_20855ba5189e9cf1 = {
    #angles: var_8d54405dd0d884f0 gettagangles("tag_sundergat"), #origin: var_8d54405dd0d884f0 gettagorigin("tag_sundergat")
  };

  if(!isDefined(var_8d54405dd0d884f0) || !isDefined(var_20855ba5189e9cf1)) {
    return;
  }

  var_8d54405dd0d884f0.interaction = zm_quest::function_91f9590e98d57ff6(var_20855ba5189e9cf1.origin, &function_cb1bd299282f5ba3, &function_99abaf74ffb67880, "small");
  var_8d54405dd0d884f0 thread damage::monitordamage(115, "none", &function_e85c89402eedd43e, &function_34b1080c11b15065);
  return var_8d54405dd0d884f0;
}

function private function_eb9c56bd0916eee1() {
  utility::flag_wait(#"hash_e4e0fff6792df402");
  data = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;
  data.var_8d54405dd0d884f0.interaction zm_quest::function_9170db4686f796e2();
  data.var_8d54405dd0d884f0 damage::monitordamageend();
  utility::flag_set("mantis_ww_quest_crafting_table_build_disabled");
}

function private function_e85c89402eedd43e(params) {
  var_8d54405dd0d884f0 = level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_8d54405dd0d884f0;

  if(!function_da6cd951611b3b8f()) {
    var_8d54405dd0d884f0 setscriptablepartstate("base", "open");
    utility::flag_set("mantis_ww_quest_crafting_table_opened");
  }
}

function private function_34b1080c11b15065(data) {
  if(isPlayer(data.attacker) && data.meansofdeath == "MOD_MELEE" && !utility::flag("ww_building")) {
    function_e85c89402eedd43e();

    if(!self.var_5cf1de7a8b48085f) {
      level thread battlechatter_mp::trysaylocalsound(data.attacker, #"bc_flavor_player_positive");
      self.var_5cf1de7a8b48085f = 1;
    }
  }

  return false;
}

function private function_da6cd951611b3b8f() {
  is_open = level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_8d54405dd0d884f0 getscriptablepartstate("base") == "opened";
  var_de258c9c87c36219 = level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_8d54405dd0d884f0 getscriptablepartstate("base") == "open" || level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_8d54405dd0d884f0 getscriptablepartstate("base") == "open_slow";
  return is_open || var_de258c9c87c36219;
}

function private function_cb1bd299282f5ba3(player) {
  if(self.in_use || isDefined(player) && player.interactions_disabled || !function_da6cd951611b3b8f()) {
    return;
  }

  data = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;
  var_451ccf13f7310404 = player function_cd62721444662419();
  self.in_use = 1;

  if(var_451ccf13f7310404.size > 0) {
    player playsoundtoplayer("evt_wwq_weapon_part_placed", player);

    if(data.var_469db0b788273953.size == 0) {
      player thread zm_vo::function_8c1a12974bd11f01(#"hash_30cf1dacc6ca154f", #"hash_5212ed7ec42f115a");
    }

    foreach(part in var_451ccf13f7310404) {
      function_57a547a95ce0bb15(part);
      data.var_469db0b788273953[data.var_469db0b788273953.size] = part;
    }
  } else if(function_d10d15200b330266()) {
    player val::set("using_WW_table", "killstreaks", 0);
    player zm_interaction::function_307c21197e0798d4(&"zm_sat_mantis/ww_crafting_table_building");
    player zm_quest::function_eb3a5a6c3f4f3ba6({
      #var_d7c6a535c5ff30e1: "using_WW_table"});
    result = player zm_interaction::function_df340931f1a0fe6e(2, self, self.var_cfb168905b4e59ca);
    player zm_quest::function_b94186b3fb991490({
      #var_d7c6a535c5ff30e1: "using_WW_table"});
    player zm_interaction::function_7c7ed762cd4d0333();

    if(result) {
      function_2c0d4fc8e2b12565();
    }
  } else {
    wait 2;
  }

  if(isDefined(self)) {
    self.in_use = 0;
  }
}

function private function_57a547a95ce0bb15(part) {
  data = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;

  if(part == #"sat_zm_quest_mantis_wwq_sealant") {
    data.var_8d54405dd0d884f0 setscriptablepartstate("effects", "add_sealant");
    return;
  }

  var_e1771d172fb72727 = data.var_d0e1de01dd93b506[part];
  var_30085f70fc117162 = data.var_de058c7d66295d7f[part];
  part = spawnscriptable(var_e1771d172fb72727, var_30085f70fc117162.origin, var_30085f70fc117162.angles);
  part setscriptablepartstate(part.type, "display");
  part setscriptablepartstate("effects", "display");

  if(part getscriptablehaspart("movement")) {
    part setscriptablepartstate("movement", "display");
  }

  data.var_6afd41378ae2cf21[data.var_6afd41378ae2cf21.size] = part;
}

function private function_39bcdc011f424520() {
  data = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;

  foreach(part in data.var_6afd41378ae2cf21) {
    part freescriptable();
  }

  data.var_6afd41378ae2cf21 = [];
}

function private function_99abaf74ffb67880(interact, player) {
  if(isDefined(player) && player.interactions_disabled || interact.in_use || !function_da6cd951611b3b8f()) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hint = {
    #icon: "ui_icon_zm_ping_work_bench", #buttoncallout: &"zm_sat_mantis/ww_crafting_table_add_parts_callout", #description: &"zm_sat_mantis/ww_crafting_table_add_parts", #title: &"zm_sat_mantis/ww_crafting_table_title", #string: &"zm_sat_mantis/ww_crafting_table", #type: "HINT_BUTTON"};

  if(function_d10d15200b330266()) {
    hint.description = &"zm_sat_mantis/ww_crafting_table_build";
    hint.buttoncallout = &"zm_sat_mantis/ww_crafting_table_build_callout";
  } else if(player function_cd62721444662419().size == 0) {
    hint.aux_text = &"zm_sat_mantis/ww_crafting_table_need_parts";
    hint.interactable = 0;
  }

  return hint;
}

function private function_d10d15200b330266() {
  var_d10d15200b330266 = level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_cfba9edfa7080d63.size == level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_469db0b788273953.size;

  if(var_d10d15200b330266) {
    utility::flag_set("ww_can_build");
  }

  return var_d10d15200b330266;
}

function private function_cd62721444662419() {
  data = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;
  var_451ccf13f7310404 = [];

  foreach(part in data.var_cfba9edfa7080d63) {
    if(!arraycontains(data.var_469db0b788273953, part) && zm_quest::function_6b5f09e88a4edfce(#"hash_14b84c237e411165", 0, part, self)) {
      var_451ccf13f7310404[var_451ccf13f7310404.size] = part;
    }
  }

  return var_451ccf13f7310404;
}

function private function_2c0d4fc8e2b12565() {
  utility::flag_set("ww_building");
  data = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;
  function_eb9c56bd0916eee1();
  wait 0.5;
  data.var_8d54405dd0d884f0 setscriptablepartstate("base", "close_slow");
  wait 1;
  function_39bcdc011f424520();
  thread function_12056963ce96a766(data.var_8d54405dd0d884f0.origin);
  var_30085f70fc117162 = {
    #angles: data.var_8d54405dd0d884f0 gettagangles("tag_sundergat"), #origin: data.var_8d54405dd0d884f0 gettagorigin("tag_sundergat") + (7.25, -5, 0)
  };
  var_1cae2fa18bc716e3 = getscriptbundle(%"hash_415cacfc80d21aab");
  spawn_options = common_item::function_bc5ff2958b71a708(var_30085f70fc117162.origin, var_30085f70fc117162.angles);
  spawn_options.var_8d4f327170228364 = 1;
  spawn_options.var_b8402e625c429a31 = 1;
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_9161cf0784b6951d = 1;
  spawn_options.var_f35b5b18b029c493 = 0;
  spawn_options.critical = 1;
  data.var_8d54405dd0d884f0 setscriptablepartstate("effects", "crafted");
  wait 3.4;
  ww = item_weapon::function_b960bc85ea91de14(var_1cae2fa18bc716e3, spawn_options);
  ww setscriptablepartstate(ww.type, "visible_original_position_no_stem_no_obst");
  ww.var_7da7a066d4c8cd9f = 1;
  data.ww = ww;
  playsoundatpos(var_30085f70fc117162.origin, "evt_zm_player_craft_success");
  utility::flag_clear("ww_building");
  utility::flag_set("ww_built");

  if(!callback::exists(#"player_used_item", &function_b035882402d85e2a)) {
    level callback::add(#"player_used_item", &function_b035882402d85e2a);
  }
}

function private function_b035882402d85e2a(params) {
  if(params.item.weaponobj.basename != "sat_ww_mantis_zm") {
    return;
  }

  self.var_d8b9fb9a067d1a56 = 1;

  if(!utility::flag("ww_picked_up") && params.item == level.var_f65c2466da709f8.var_1e5d983acb8a37c4.ww) {
    level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_8d54405dd0d884f0 setscriptablepartstate("base", "close_slow");
    thread function_9454bc3cf1deb18a(self, level.var_f65c2466da709f8.var_1e5d983acb8a37c4.var_8d54405dd0d884f0.origin);
    level.var_f65c2466da709f8.var_1e5d983acb8a37c4.ww = undefined;
    utility::flag_set("ww_picked_up");
  }

  level notify(#"ww_picked_up");
}

function private function_7b7f50090b8b7a49(params) {
  waitframe();

  if(!self.var_d8b9fb9a067d1a56 || params.item.weaponobj.basename != "sat_ww_mantis_zm") {
    return;
  }

  self.var_d8b9fb9a067d1a56 = 0;
}

function private function_892bdc3baf343ac3(params) {
  if(!self.var_d8b9fb9a067d1a56) {
    return;
  }

  primary_weapons = self getweaponslistprimaries();

  foreach(weapon in primary_weapons) {
    if(weapon.basename == "sat_ww_mantis_zm") {
      bundle_name = weapon hasattachment("sat_bar_ww_mantis") ? % "hash_39bfecdb33df38fc" : % "hash_415cacfc80d21aab";
      var_1cae2fa18bc716e3 = getscriptbundle(bundle_name);
      var_30085f70fc117162 = utility::getStruct("ww_respawn_node_weapon", "script_noteworthy");
      var_4dd0af5579fd7831 = item_weapon::function_8daff85dacc00ff4(self, weapon, weapon.ammomod);
      spawn_options = common_item::function_bc5ff2958b71a708(var_30085f70fc117162.origin + (7.25, -5, 0), var_30085f70fc117162.angles);
      spawn_options.weapon = weapon;
      spawn_options.weaponinfostruct = var_4dd0af5579fd7831;
      spawn_options.var_8d4f327170228364 = 1;
      spawn_options.var_fd47e835523b473f = 1;
      spawn_options.var_9161cf0784b6951d = 1;
      spawn_options.var_f35b5b18b029c493 = 0;
      spawn_options.critical = 1;
      spawn_options.var_545526f5ef64607 = var_4dd0af5579fd7831.paplv;
      spawn_options.var_36e2ab22ba37416c = var_4dd0af5579fd7831.ammomod;
      var_8a61d4195b4b6e64 = item_weapon::function_b960bc85ea91de14(var_1cae2fa18bc716e3, spawn_options);
      var_8a61d4195b4b6e64 setscriptablepartstate(var_8a61d4195b4b6e64.type, "visible_original_position_no_stem_no_obst");

      if(isDefined(var_8a61d4195b4b6e64.linkedparent)) {
        var_8a61d4195b4b6e64 utility::scriptable_clearparententity();
      }

      var_8a61d4195b4b6e64.var_7da7a066d4c8cd9f = 1;
      level.var_f65c2466da709f8.var_1e5d983acb8a37c4.ww = var_8a61d4195b4b6e64;
    }
  }
}

function private function_4ac95cf918146b2a(params) {
  if(params.var_39044599845b54cf.basename != "sat_ww_mantis_zm") {
    return;
  }

  zm_quest::function_4eefe6de31f5ddab(#"hash_14b84c237e411165", #"hash_bf8df11decb275fc", params.var_951c89546ec50477);
}

function private function_d7d22446bf1304ec() {
  zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("loading_screen_over");

  foreach(player in level.players) {
    primary_weapons = player getweaponslistprimaries();

    foreach(weapon in primary_weapons) {
      if(weapon.basename == "sat_ww_mantis_zm") {
        return;
      }
    }
  }

  var_1cae2fa18bc716e3 = utility::flag(#"hash_7efb0d03c7643928") ? getscriptbundle(%"hash_39bfecdb33df38fc") : getscriptbundle(%"hash_415cacfc80d21aab");
  var_30085f70fc117162 = utility::getStruct("ww_respawn_node_weapon", "script_noteworthy");
  spawn_options = common_item::function_bc5ff2958b71a708(var_30085f70fc117162.origin + (7.25, -5, 0), var_30085f70fc117162.angles);
  spawn_options.var_8d4f327170228364 = 1;
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_9161cf0784b6951d = 1;
  spawn_options.var_f35b5b18b029c493 = 0;
  spawn_options.critical = 1;
  spawn_options.var_545526f5ef64607 = zm_quest::function_73720cdf21c3cfd7(#"hash_14b84c237e411165", #"hash_bf8df11decb275fc") ?? 0;
  var_8a61d4195b4b6e64 = item_weapon::function_b960bc85ea91de14(var_1cae2fa18bc716e3, spawn_options);
  var_8a61d4195b4b6e64 setscriptablepartstate(var_8a61d4195b4b6e64.type, "visible_original_position_no_stem_no_obst");
  var_8a61d4195b4b6e64.var_7da7a066d4c8cd9f = 1;
  level.var_f65c2466da709f8.var_1e5d983acb8a37c4.ww = var_8a61d4195b4b6e64;
}

function private function_12056963ce96a766(location) {
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw4aplsl");
  } else {
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw4aplsl");
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}

function private function_9454bc3cf1deb18a(player, location) {
  player zm_vo::function_8c1a12974bd11f01(#"hash_260e6b0f1b28d09c", #"hash_5212ed7ec42f115a");
  player player_banter::function_850de641659a4090();
  utility::flag_waitopen_all_array(["mantis_vo_twins_banter_active", "end_of_round_vo_playing"]);
  utility::flag_set("mantis_vo_twins_banter_active");
  var_e08e43086d97578a = randomint(2);

  if(var_e08e43086d97578a == 0) {
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw4pubgra1ln1");
    wait 4;
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw4pubgra1ln2");
    wait 6.5;
  } else {
    playsoundatpos(location, "dx_zm_mawn_mntw_detw_mw4pubgra2ln1");
    wait 5.5;
    playsoundatpos(location, "dx_zm_mawn_mntw_lvtw_mw4pubgra2ln2");
    wait 3.5;
  }

  utility::flag_clear("mantis_vo_twins_banter_active");
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_14b84c237e411165", #"hash_606cf2ac9d492559")) {
    return false;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  var_d9dc85da8753dbe1 = level.var_f65c2466da709f8.var_1e5d983acb8a37c4;

  if(!utility::flag("mantis_ww_quest_crafting_table_opened")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c8a46ba77c952904", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_8d54405dd0d884f0.origin, "wwq_mark_workbench", 80, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_c8a46ba77c952904"});
    utility::flag_wait("mantis_ww_quest_crafting_table_opened");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

  if(!utility::flag("ww_can_build")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c8a46ea77c952e1d", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_8d54405dd0d884f0.origin, "wwq_mark_workbench", 80, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_c8a46ea77c952e1d"});
    utility::flag_wait("ww_can_build");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

  if(!utility::flag("ww_built")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c8a46da77c952c6a", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_8d54405dd0d884f0.origin, "wwq_mark_workbench", 80, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_c8a46da77c952c6a"});
    utility::flag_wait("ww_built");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");

  if(!utility::flag("ww_picked_up")) {
    thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c8a468a77c9523eb", 1);
    namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_8d54405dd0d884f0.origin, "wwq_mark_ww", 80, 1, {
      #var_b8acd07eb7e38c4e: {
        #future: #"hash_13c1630bcde247b6", #past: #"hash_5d0e2eca82d48d3d"}, #var_7be076c9078045aa: #"hash_c8a468a77c9523eb"});
    utility::flag_wait("ww_picked_up");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  return true;
}