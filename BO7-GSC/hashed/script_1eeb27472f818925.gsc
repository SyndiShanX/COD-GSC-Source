/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1eeb27472f818925.gsc
**********************************************/

#using script_2bf5529af94c9a0;
#using script_35efc59124dbb5db;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_6f175ab567ad9495;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_779bcd4e2a6ac44b;

function init() {
  data = {
    #ww: undefined, #var_44fe5dbe9c95f756: undefined, #var_26418a6c99f974fb: undefined
  };
  level.var_ebfb26f91bd45893.var_1e5d973acb8a3591 = data;
  utility::flag_set(#"hash_b571771f8fced32b");
}

function execute(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("mantis_ww_quest_crafting_table_build_disabled");
  utility::flag_wait(#"hash_b571771f8fced32b");
  data = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591;
  data.var_26418a6c99f974fb = function_b06216bc00a58631("ww_quest_crafting_table_future");
  data.var_44fe5dbe9c95f756 = function_b06216bc00a58631("ww_quest_crafting_table_past");
  utility::flag_set("crafting_table_setup_complete");
  level callback::add(#"player_used_item", &function_b035882402d85e2a);
  level callback::add(#"player_used_item", &function_ffcdff3277e6f507);
  utility::flag_wait("wwu_weapon_retrieved");
}

function cleanup(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("wwu_weapon_retrieved");
  }

  level zm_quest::function_ad7936cf139a7fd7(7);
}

function private function_b06216bc00a58631(id) {
  crafting_table = utility::getent_or_struct(id, "script_noteworthy");
  var_b9baf4c3d55af2ec = {
    #angles: crafting_table gettagangles("tag_sundergat"), #origin: crafting_table gettagorigin("tag_sundergat") + (7.25, -5, 0)
  };

  if(!isDefined(crafting_table) || !isDefined(var_b9baf4c3d55af2ec)) {
    return;
  }

  crafting_table.var_b9baf4c3d55af2ec = var_b9baf4c3d55af2ec;
  crafting_table thread damage::monitordamage(115, "none", &function_e85c89402eedd43e, &function_34b1080c11b15065);
  return crafting_table;
}

function private function_4dd45f19da3f7189(interact, player) {
  if(!function_da6cd951611b3b8f(interact.crafting_table) || !player function_d200f9b2d5093289() || function_90d0ffa323f14e8f(interact.crafting_table)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  hint = {
    #icon: "ui_icon_zm_ping_work_bench", #buttoncallout: &"zm_sat_mantis/wwu_place_btn_callout", #description: &"zm_sat_mantis/wwu_crafting_table_add_ww", #title: &"zm_sat_mantis/ww_crafting_table_title", #string: &"zm_sat_mantis/ww_crafting_table", #type: "HINT_BUTTON"};
  return hint;
}

function private function_b7ddb095488646d8(player) {
  if(self.in_use || isDefined(player) && player.interactions_disabled || !function_da6cd951611b3b8f(self.crafting_table) || function_90d0ffa323f14e8f(self.crafting_table)) {
    return;
  }

  crafting_table = self.crafting_table;

  if(player function_d200f9b2d5093289()) {
    crafting_table.var_1aa662eb53dfe73a = player function_b8be0f03e93c6706(crafting_table);
    crafting_table.var_1aa662eb53dfe73a function_7653c765b6c7b815();
    crafting_table function_c3b70f86e25c962a();
    crafting_table setscriptablepartstate("effects", "crafting");
    crafting_table function_158023f2cec0c8c9();
    return;
  }

  crafting_table function_c3b70f86e25c962a();
}

function private function_90d0ffa323f14e8f(crafting_table) {
  return isDefined(crafting_table.var_1aa662eb53dfe73a);
}

function private function_da6cd951611b3b8f(crafting_table) {
  is_open = crafting_table getscriptablepartstate("base") == "opened";
  return is_open;
}

function private function_103525db248c98a7(crafting_table) {
  is_closed = crafting_table getscriptablepartstate("base") == "closed";
  return is_closed;
}

function private function_e85c89402eedd43e(params) {
  if(function_103525db248c98a7(self) && namespace_e5bec19a2173f137::function_bc467c6094cc58d5()) {
    self setscriptablepartstate("base", "open");
    self setscriptablepartstate("effects", "idle");

    if(isDefined(self.var_1aa662eb53dfe73a)) {
      self.var_1aa662eb53dfe73a function_e203bba36cfb19d0();
      thread function_e2c7b3828af12db8(self.var_1aa662eb53dfe73a);
    } else {
      function_b0bd2d74ecf4aa70();
    }

    function_158023f2cec0c8c9();
    utility::ent_flag_set("wwu_crafting_table_opened");
  }
}

function private function_c3b70f86e25c962a(params) {
  if(function_da6cd951611b3b8f(self)) {
    if(isDefined(self.interactable)) {
      self.interactable freescriptable();
    }

    self setscriptablepartstate("base", "close_slow");
    wait 2;
    utility::ent_flag_clear("wwu_crafting_table_opened");
  }
}

function private function_e2c7b3828af12db8(var_1aa662eb53dfe73a) {
  while(isDefined(var_1aa662eb53dfe73a)) {
    wait 0.1;
  }

  function_b0bd2d74ecf4aa70();
}

function private function_b0bd2d74ecf4aa70() {
  self.interactable = zm_quest::function_91f9590e98d57ff6(self.var_b9baf4c3d55af2ec.origin, &function_b7ddb095488646d8, &function_4dd45f19da3f7189, "small");
  self.interactable.crafting_table = self;
}

function private function_34b1080c11b15065(data) {
  if(isPlayer(data.attacker) && data.meansofdeath == "MOD_MELEE") {
    function_e85c89402eedd43e();
  }

  return false;
}

function private function_25c168654be046ae() {
  foreach(player in level.players) {
    primary_weapons = player getweaponslistprimaries();

    foreach(weapon in primary_weapons) {
      if(weapon.basename == "sat_ww_mantis_zm" && !weapon hasattachment("sat_bar_ww_mantis")) {
        return 1;
      }
    }
  }
}

function private function_d200f9b2d5093289() {
  current_weapon = self getcurrentweapon();
  return current_weapon.basename == "sat_ww_mantis_zm" && !current_weapon hasattachment("sat_bar_ww_mantis");
}

function private function_158023f2cec0c8c9() {
  data = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591;
  var_26418a6c99f974fb = data.var_26418a6c99f974fb;
  var_44fe5dbe9c95f756 = data.var_44fe5dbe9c95f756;

  if(self == var_26418a6c99f974fb || !function_90d0ffa323f14e8f(var_44fe5dbe9c95f756)) {
    return;
  }

  if(function_103525db248c98a7(var_44fe5dbe9c95f756)) {
    function_63a79c0666db526f(var_26418a6c99f974fb);
    var_26418a6c99f974fb thread function_c3b70f86e25c962a();
    weapon = function_bb97ccf714e57dc9(var_26418a6c99f974fb);

    if(weapon) {
      weapon function_7653c765b6c7b815();
      var_26418a6c99f974fb.var_1aa662eb53dfe73a = weapon;
      data.ww = weapon;
      var_26418a6c99f974fb setscriptablepartstate("effects", "crafting");
    }

    return;
  }

  function_bbe7d00dac1159b8(var_26418a6c99f974fb);
  data.ww = undefined;
}

function private function_b8be0f03e93c6706(crafting_table) {
  weapon = self getcurrentweapon();

  if(weapon.basename != "sat_ww_mantis_zm") {
    assertmsg("<dev string:x24>");
    return;
  }

  var_1cae2fa18bc716e3 = getscriptbundle(%"hash_415cacfc80d21aab");
  var_4dd0af5579fd7831 = item_weapon::function_8daff85dacc00ff4(self, weapon, weapon.ammomod);
  var_b9baf4c3d55af2ec = crafting_table.var_b9baf4c3d55af2ec;
  self playsoundtoplayer("evt_wwq_weapon_part_placed", self);
  spawn_options = common_item::function_bc5ff2958b71a708(var_b9baf4c3d55af2ec.origin, var_b9baf4c3d55af2ec.angles);
  spawn_options.weapon = weapon;
  spawn_options.weaponinfostruct = var_4dd0af5579fd7831;
  spawn_options.var_8d4f327170228364 = 1;
  spawn_options.var_b8402e625c429a31 = 1;
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_9161cf0784b6951d = 1;
  spawn_options.var_f35b5b18b029c493 = 0;
  spawn_options.critical = 1;
  var_8a61d4195b4b6e64 = item_weapon::function_b960bc85ea91de14(var_1cae2fa18bc716e3, spawn_options);
  var_8a61d4195b4b6e64 setscriptablepartstate(var_8a61d4195b4b6e64.type, "visible_original_position_no_stem_no_obst");
  inventory_utility::_takeweapon(weapon);
  waitframe();
  inventory_utility::forcevalidweapon(self.primaryweapons[1] ? self.primaryweapons[1] : self.primaryweapons[0]);
  crafting_table.var_1aa662eb53dfe73a = var_8a61d4195b4b6e64;
  crafting_table.var_67379fe2c23c06ad = var_4dd0af5579fd7831;
  crafting_table utility::ent_flag_set("wwu_crafting_table_stored_weapon");

  if(!crafting_table.var_869d23761820eea6) {
    thread zm_vo::function_8c1a12974bd11f01(#"hash_fd95bf368e8213e7", #"hash_5212ed7ec42f115a");
    crafting_table.var_869d23761820eea6 = 1;
  }

  return var_8a61d4195b4b6e64;
}

function private function_bb97ccf714e57dc9(crafting_table) {
  data = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591;
  var_18f4c68404a50950 = data.var_44fe5dbe9c95f756;

  if(!isDefined(var_18f4c68404a50950.var_1aa662eb53dfe73a) || !isDefined(var_18f4c68404a50950.var_67379fe2c23c06ad)) {
    assertmsg("<dev string:x52>");
    return;
  }

  var_1cae2fa18bc716e3 = getscriptbundle(%"hash_39bfecdb33df38fc");
  var_cdb29508b5dec13b = var_18f4c68404a50950.var_67379fe2c23c06ad;
  var_b9baf4c3d55af2ec = crafting_table.var_b9baf4c3d55af2ec;
  playsoundatpos(var_b9baf4c3d55af2ec.origin, "evt_zm_player_craft_success");
  spawn_options = common_item::function_bc5ff2958b71a708(var_b9baf4c3d55af2ec.origin, var_b9baf4c3d55af2ec.angles);
  spawn_options.var_4dd0af5579fd7831 = var_cdb29508b5dec13b;
  spawn_options.var_5e83a7841e8bc604 = var_18f4c68404a50950.var_1aa662eb53dfe73a.weaponobj.variantid;
  spawn_options.var_26e2b63849fb2e8f = var_18f4c68404a50950.var_1aa662eb53dfe73a.weaponobj.camo;
  spawn_options.var_8d4f327170228364 = 1;
  spawn_options.var_b8402e625c429a31 = 1;
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_9161cf0784b6951d = 1;
  spawn_options.var_f35b5b18b029c493 = 0;
  spawn_options.critical = 1;
  spawn_options.var_545526f5ef64607 = var_cdb29508b5dec13b.paplv;
  spawn_options.var_36e2ab22ba37416c = var_cdb29508b5dec13b.ammomod;
  var_8a61d4195b4b6e64 = item_weapon::function_b960bc85ea91de14(var_1cae2fa18bc716e3, spawn_options);
  var_8a61d4195b4b6e64 setscriptablepartstate(var_8a61d4195b4b6e64.type, "visible_original_position_no_stem_no_obst");
  var_8a61d4195b4b6e64.var_7da7a066d4c8cd9f = 1;
  crafting_table.var_1aa662eb53dfe73a = var_8a61d4195b4b6e64;
  data.ww = var_8a61d4195b4b6e64;
  crafting_table utility::ent_flag_set("wwu_crafting_table_stored_weapon");
  return var_8a61d4195b4b6e64;
}

function private function_bbe7d00dac1159b8(crafting_table) {
  if(!function_90d0ffa323f14e8f(crafting_table)) {
    return;
  }

  crafting_table.var_1aa662eb53dfe73a freescriptable();
  crafting_table.var_67379fe2c23c06ad = undefined;
  crafting_table utility::ent_flag_clear("wwu_crafting_table_stored_weapon");
}

function private function_63a79c0666db526f(crafting_table) {
  if(!function_90d0ffa323f14e8f(crafting_table)) {
    return;
  }

  var_1aa662eb53dfe73a = crafting_table.var_1aa662eb53dfe73a;
  var_4dd0af5579fd7831 = crafting_table.var_67379fe2c23c06ad;

  if(!isDefined(var_1aa662eb53dfe73a) || !isDefined(var_4dd0af5579fd7831)) {
    return;
  }

  var_1cae2fa18bc716e3 = getscriptbundle(%"hash_415cacfc80d21aab");
  var_b9baf4c3d55af2ec = crafting_table.var_b9baf4c3d55af2ec;
  spawn_options = common_item::function_f5dfaa3bbdf99a33(crafting_table.origin + anglesToForward(crafting_table.angles) * 70, var_b9baf4c3d55af2ec.origin);
  spawn_options.weaponinfostruct = var_4dd0af5579fd7831;
  spawn_options.var_26e2b63849fb2e8f = var_1aa662eb53dfe73a.weaponobj.camo;
  spawn_options.var_fd47e835523b473f = 1;
  spawn_options.var_9161cf0784b6951d = 1;
  spawn_options.var_f35b5b18b029c493 = 0;
  spawn_options.critical = 1;
  spawn_options.var_545526f5ef64607 = var_4dd0af5579fd7831.paplv;
  spawn_options.var_36e2ab22ba37416c = var_4dd0af5579fd7831.ammomod;
  item_weapon::function_b960bc85ea91de14(var_1cae2fa18bc716e3, spawn_options);
  function_bbe7d00dac1159b8(crafting_table);
}

function private function_b035882402d85e2a(params) {
  data = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591;
  var_44fe5dbe9c95f756 = data.var_44fe5dbe9c95f756;

  if(params.item == var_44fe5dbe9c95f756.var_1aa662eb53dfe73a) {
    var_44fe5dbe9c95f756.var_1aa662eb53dfe73a = undefined;
    var_44fe5dbe9c95f756.var_67379fe2c23c06ad = undefined;
    var_44fe5dbe9c95f756 utility::ent_flag_clear("wwu_crafting_table_stored_weapon");
  }
}

function private function_ffcdff3277e6f507(params) {
  data = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591;

  if(params.item == data.ww) {
    data.var_26418a6c99f974fb setscriptablepartstate("base", "close_slow");
    data.var_44fe5dbe9c95f756 setscriptablepartstate("effects", "idle");
    function_bbe7d00dac1159b8(data.var_44fe5dbe9c95f756);
    utility::flag_set("wwu_weapon_retrieved");
    thread utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_mantis_artifact_2");
    thread zm_vo::function_8c1a12974bd11f01(#"hash_c041330e8718a960", #"hash_5212ed7ec42f115a");
  }
}

function function_bcdd8958faa3f63b() {
  if(zm_quest::function_81d3aa805b848ed8(#"hash_fceafdb93947e902", #"hash_66d91a1c9c39b198")) {
    return 0;
  }

  self endon(#"hash_2c4eefaf7e2b24b6");
  utility::flag_wait("crafting_table_setup_complete");
  var_d9dc85da8753dbe1 = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591;
  level callback::add(#"hash_f22ab85a92e1bfd9", &function_64ebe12c3517a045);

  while(!utility::flag("wwu_weapon_retrieved")) {
    wait 1;

    if(!function_25c168654be046ae() && !function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756)) {
      weapon = undefined;

      if(function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_26418a6c99f974fb)) {
        weapon = var_d9dc85da8753dbe1.var_26418a6c99f974fb.var_1aa662eb53dfe73a;
      } else if(level.var_f65c2466da709f8.var_1e5d983acb8a37c4.ww) {
        weapon = level.var_f65c2466da709f8.var_1e5d983acb8a37c4.ww;
      } else if(level.var_ebfb26f91bd45893.var_1e5d973acb8a3591.dropped_weapon) {
        weapon = level.var_ebfb26f91bd45893.var_1e5d973acb8a3591.dropped_weapon;
      } else {
        namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
        zm_quest::function_317ab028e5aff982();
        return;
      }

      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c8a468a77c9523eb", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", weapon.origin, "wwq_mark_ww", 15, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_b81af227cc9e5ea3", #past: #"hash_912ce9702a2b6610"}, #var_7be076c9078045aa: #"hash_c8a468a77c9523eb"});
      level waittill(#"ww_picked_up");
    } else if(!function_da6cd951611b3b8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756) && !function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756)) {
      childthread function_fece42099cc71c0();
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_95665c00aac054e1", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_44fe5dbe9c95f756.origin, "wwq_mark_workbench", 80, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_b81af227cc9e5ea3", #past: #"hash_912ce9702a2b6610"}, #var_7be076c9078045aa: #"hash_95665c00aac054e1"});
      utility::waittill_any_ents_return_params(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756, "wwu_crafting_table_opened", level, "no_player_holds_ww");
    } else if(!function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756)) {
      childthread function_fece42099cc71c0();
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_95665b00aac0532e", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_44fe5dbe9c95f756.origin, "wwq_mark_workbench", 80, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_b81af227cc9e5ea3", #past: #"hash_912ce9702a2b6610"}, #var_7be076c9078045aa: #"hash_95665b00aac0532e"});
      utility::waittill_any_ents_return_params(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756, "wwu_crafting_table_stored_weapon", level, "no_player_holds_ww");
    } else if(function_da6cd951611b3b8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756) && function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756)) {
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_c8a468a77c9523eb", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_44fe5dbe9c95f756.origin, "wwq_mark_workbench", 80, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_b81af227cc9e5ea3", #past: #"hash_912ce9702a2b6610"}, #var_7be076c9078045aa: #"hash_c8a468a77c9523eb"});
      var_d9dc85da8753dbe1.var_44fe5dbe9c95f756 utility::function_adae3a467e19ce3("wwu_crafting_table_stored_weapon");
    } else if(!var_d9dc85da8753dbe1.var_26418a6c99f974fb utility::ent_flag("wwu_crafting_table_opened")) {
      var_d9dc85da8753dbe1.var_44fe5dbe9c95f756 childthread function_2ed8737b6c524955();
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_95665a00aac0517b", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_26418a6c99f974fb.origin, "wwq_mark_workbench", 80, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_b81af227cc9e5ea3", #past: #"hash_912ce9702a2b6610"}, #var_7be076c9078045aa: #"hash_95665a00aac0517b"});
      utility::waittill_any_ents_return_params(var_d9dc85da8753dbe1.var_26418a6c99f974fb, "wwu_crafting_table_opened", var_d9dc85da8753dbe1.var_44fe5dbe9c95f756, "ww_workbench_altered");
    } else if(function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_26418a6c99f974fb) && function_90d0ffa323f14e8f(var_d9dc85da8753dbe1.var_44fe5dbe9c95f756)) {
      var_d9dc85da8753dbe1.var_44fe5dbe9c95f756 childthread function_2ed8737b6c524955();
      thread zm_quest::update_guidance(undefined, #"hash_4670d9548e1da722", #"hash_95665900aac04fc8", 1);
      namespace_a7211835085600d5::function_a68f63eef3fbdba7(#"hash_4670d9548e1da722", var_d9dc85da8753dbe1.var_26418a6c99f974fb.origin, "wwq_mark_workbench", 80, 1, {
        #var_b8acd07eb7e38c4e: {
          #future: #"hash_b81af227cc9e5ea3", #past: #"hash_912ce9702a2b6610"}, #var_7be076c9078045aa: #"hash_95665900aac04fc8"});
      utility::waittill_any_ents_return_params(level, "wwu_weapon_retrieved", var_d9dc85da8753dbe1.var_44fe5dbe9c95f756, "ww_workbench_altered");
    }

    namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  }

  namespace_a7211835085600d5::function_db4d51a2aeb2492a(#"hash_4670d9548e1da722");
  zm_quest::function_317ab028e5aff982();
  return 1;
}

function private function_64ebe12c3517a045(params) {
  if(params.objweapon && params.objweapon.basename == "sat_ww_mantis_zm" && !params.objweapon hasattachment("sat_bar_ww_mantis")) {
    level.var_ebfb26f91bd45893.var_1e5d973acb8a3591.dropped_weapon = params.instance;
  }
}

function private function_fece42099cc71c0() {
  self notify(#"hash_26267cbe77e25c07");
  self endon(#"hash_26267cbe77e25c07");
  level endon(#"game_ended");

  while(true) {
    if(!function_25c168654be046ae() && !function_90d0ffa323f14e8f(level.var_ebfb26f91bd45893.var_1e5d973acb8a3591.var_44fe5dbe9c95f756)) {
      level notify(#"no_player_holds_ww");
    }

    wait 0.5;
  }
}

function private function_2ed8737b6c524955() {
  self notify(#"hash_cb1cf1fae10e229c");
  self endon(#"hash_cb1cf1fae10e229c");
  level endon(#"game_ended");

  while(true) {
    if(function_da6cd951611b3b8f(self) || !function_90d0ffa323f14e8f(self)) {
      self notify(#"ww_workbench_altered");
    }

    wait 0.5;
  }
}