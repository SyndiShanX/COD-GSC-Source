/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b0b685c0da58967.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_ww_quest.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_a1a852b54be6cdd3;

function private autoexec __init__system__() {
  system::register(#"hash_f70c2d942b8c5b0d", undefined, undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  level.var_fede8490da1c3ed3 = zm_quest::get_quest(#"hash_2aa9778743131a7f");
  zm_quest::register_quest_step(#"hash_2aa9778743131a7f", #"step_1", &setup_step_1, &function_61e5b348e99af311);
  zm_quest::register_quest_step(#"hash_2aa9778743131a7f", #"step_2", &setup_step_2, &function_61e5b048e99aec78);
  level utility::flag_wait_all("zm_sat_scarab_ee_anvil_cs_completed", "zm_quest_initialized", "scriptables_ready", "begin_round_logic");
  level zm_save::function_1f44a48caae2acbf();
  level function_95a1a7b1f84d1f6();
  level.var_fede8490da1c3ed3.Anvil = level.var_b23ac8fd1c2b70e6.Anvil;

  if(!isDefined(level.var_fede8490da1c3ed3.var_35d408c24f4c7250)) {
    level.var_fede8490da1c3ed3.var_35d408c24f4c7250 = [];
  }

  level.var_fede8490da1c3ed3.Anvil setscriptablepartstate("usable", "on");
  level.var_fede8490da1c3ed3.Anvil.interaction interaction::function_9dc19595e406d839(&function_f95bf06f1fd45e89);
  level.var_fede8490da1c3ed3.Anvil.interaction interaction::function_316e9b54139e4683(&function_70f894f14fecf53c);
  level.var_fede8490da1c3ed3.Anvil.interaction.owner = undefined;
  level.var_fede8490da1c3ed3.Anvil.interaction.var_3858c302c909d413 = 0;
  level thread function_f031b2e56d3be74b();
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level callback::add(#"player_death", &on_player_death);
  level callback::add("on_round_end", &on_round_end);
  level callback::add(#"player_item_pickup", &function_93f398ded6e8af9a);
  level callback::add(#"player_item_drop", &function_a7d250e6835848ad);
  level callback::add(#"player_used_item", &function_5048387a2aeaf443);

  level function_7fd4aa8d8772d5e5();

  level thread zm_quest::start_quest(#"hash_2aa9778743131a7f");
  level.var_f2ca870da41c2821 = ["dx_zm_sesd_est1_sslh_sesd1anvaccoff1"];
  level.var_6d74410eea9738ac = ["dx_zm_sesd_est1_sslh_sesd1anvcragau"];
}

function private function_95a1a7b1f84d1f6() {
  level utility::flag_wait("WWQ_ASSET_INIT_COMPLETE");
  level.var_b23ac8fd1c2b70e6 utility::ent_flag_wait("zm_quest_completed");
  wait 15;
}

function private function_f031b2e56d3be74b() {
  level endon(#"game_ended");

  while(true) {
    if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08 || level.var_fede8490da1c3ed3.GAUNTLET) {
      level.var_fede8490da1c3ed3.Anvil utility::function_32b24db3127bff40("usable", "off");
    } else {
      level.var_fede8490da1c3ed3.Anvil utility::function_32b24db3127bff40("usable", "on");
    }

    waitframe();
  }
}

function private function_f95bf06f1fd45e89(player) {
  if(player && player.interactions_disabled) {
    return;
  }

  if(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08) {
    return;
  }

  if(self.owner && self.owner != player) {
    return;
  }

  if(self.var_3858c302c909d413) {
    return;
  }

  if(!getdvarint(@ "hash_198acb83ff4a2f93", 0)) {
    if(self.var_cecd12626e88b06c) {
      return;
    }
  }

  current_weapon = player getcurrentweapon();

  if(!isDefined(current_weapon)) {
    return;
  }

  current_weapon = current_weapon getnoaltweapon();

  if(!current_weapon) {
    assert(0, "<dev string:x24>");
    return;
  }

  if(weapon::iswonderweapon(current_weapon) && !player.var_9671b56fc0ea55a9) {
    return;
  }

  if(class::ismeleeweapon(current_weapon) && !player.var_9671b56fc0ea55a9) {
    return;
  }

  if(weapon::iskillstreakweapon(current_weapon) && !player.var_9671b56fc0ea55a9) {
    return;
  }

  if(current_weapon.basename == "sat_sh_terrier_mp" && !player.var_9671b56fc0ea55a9) {
    return;
  }

  if(current_weapon.basename == "sat_dm_tasman_mp" && !player.var_9671b56fc0ea55a9) {
    return;
  }

  level.var_fede8490da1c3ed3.Anvil setscriptablepartstate("usable", "off");

  if(player.var_9671b56fc0ea55a9) {
    player function_4cb002ce1f98f9d6();
    self.owner = undefined;
    level notify(#"hash_889d92583d464708");
  } else {
    player function_920cd90ce4d5d7ce(current_weapon);
    self.owner = player;
    thread function_efa36b06afa00e79(player);
  }

  level.var_fede8490da1c3ed3.Anvil setscriptablepartstate("usable", "on");
}

function private function_70f894f14fecf53c(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_920cd90ce4d5d7ce(current_weapon) {
  if(self.var_9671b56fc0ea55a9) {
    return;
  }

  if(current_weapon) {
    var_4f25070ebe8ca61f = utility::getStruct("ee_anvil_offer_loc", "script_noteworthy");
    self playsoundtoplayer("uin_zm_drop_weap", self);
    var_ba32220871dffa80 = function_2535619d314c1099(current_weapon, var_4f25070ebe8ca61f.origin, var_4f25070ebe8ca61f.angles);
    take_weapon(current_weapon);
    self.var_9671b56fc0ea55a9 = var_ba32220871dffa80;
    var_ba32220871dffa80 thread function_87a166fb93ffbeef();
    level utility::flag_set("ee_anvil_wp_on_anvil");
    var_ba32220871dffa80 thread function_9bbed3e27f22cee6(self);

    if(!utility::flag("anvil_ee_play_first_offer_vo")) {
      level thread play_vo(var_4f25070ebe8ca61f.origin, level.var_f2ca870da41c2821);
      utility::flag_set("anvil_ee_play_first_offer_vo");
    }
  }
}

function function_4cb002ce1f98f9d6() {
  if(!self.var_9671b56fc0ea55a9) {
    return;
  }

  function_b008741a8c14cd();
  self.var_9671b56fc0ea55a9 delete();
  level utility::flag_clear("ee_anvil_wp_on_anvil");
}

function function_9bbed3e27f22cee6(player) {
  level endon(#"game_ended");
  level endon(#"ee_anvil_wp_on_anvil");
  player waittill(#"death_or_disconnect");
  self delete();
}

function function_98b4fb91794b401d(player) {
  level endon(#"game_ended");
  player endon(#"death");
  self.var_3858c302c909d413 = 1;
  level function_23ec21fea23547e6(player);
  player item_weapon::function_e570f94856126417(player.var_7781d04e4cb3af02.weaponobj);
  level thread function_ca0e54c407325875(player);
  level namespace_8f94bbbfcba5eeaf::function_3f203864ea2e36bc();
  self.var_3858c302c909d413 = 0;
  self.owner = undefined;
  level utility::flag_clear("ee_anvil_wp_on_anvil");
  thread function_ca7b191947339bd();
}

function function_ca7b191947339bd() {
  level endon(#"game_ended");
  self.var_cecd12626e88b06c = 1;
  level waittill(#"round_end");
  self.var_cecd12626e88b06c = 0;
}

function private function_ca0e54c407325875(player) {
  level endon(#"game_ended");
  wait 1.1;

  if(!player) {
    return;
  }

  player.var_9671b56fc0ea55a9 delete();
  var_7fb813c2ac295924 = utility::getStruct("ee_anvil_offer_loc", "script_noteworthy").origin;
  player playsoundtoplayer("evt_trail_impact", player);

  if(utility::flag("ee_anvil_do_gauntlet_rewarding") && getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    level utility::flag_clear("ee_anvil_do_gauntlet_rewarding");
    owners = function_7cc7cfed5d7ba6d8();
    function_d8c51b15466f4634(owners);
    return;
  }

  var_16d42a10b0c48355 = utility::getStructArray("ee_anvil_reward_loc", "script_noteworthy");
  var_803636f189544e2 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_common", "default");

  for(i = 0; i < var_803636f189544e2.size; i++) {
    if(var_803636f189544e2[i]) {
      function_cfdb14f88fc49202();
      var_d69018b1e60f35fa = function_50bc33792d6e9bc0(var_16d42a10b0c48355);
      spawnoptions = spawnStruct();
      payload = [#"teamselect", player getentitynumber()];
      spawnoptions.payload = payload;
      item = common_item::function_47324f290423b2d1(var_803636f189544e2[i], var_7fb813c2ac295924, var_d69018b1e60f35fa.origin, undefined, 1);
      item thread function_87a166fb93ffbeef();
      item.var_971e93302cc7c9db = var_d69018b1e60f35fa;
      level.var_fede8490da1c3ed3.var_35d408c24f4c7250[level.var_fede8490da1c3ed3.var_35d408c24f4c7250.size] = item;
      wait 0.1;
    }
  }

  if(player && player.var_7781d04e4cb3af02) {
    var_1a35183efa8032b6 = [];

    switch (player.var_7781d04e4cb3af02.rarity) {
      case 1:
        var_1a35183efa8032b6 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_tool_t1", "default");
        break;
      case 2:
        var_1a35183efa8032b6 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_tool_t2", "default");
        break;
      case 3:
        var_1a35183efa8032b6 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_tool_t3", "default");
        break;
      case 4:
        var_1a35183efa8032b6 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_tool_t4", "default");
        break;
      case 5:
        var_1a35183efa8032b6 = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_tool_t5", "default");
        break;
    }

    for(i = 0; i < var_1a35183efa8032b6.size; i++) {
      if(var_1a35183efa8032b6[i]) {
        function_cfdb14f88fc49202();
        var_d69018b1e60f35fa = function_50bc33792d6e9bc0(var_16d42a10b0c48355);
        item = common_item::function_47324f290423b2d1(var_1a35183efa8032b6[i], var_7fb813c2ac295924, var_d69018b1e60f35fa.origin, undefined, 1);
        item thread function_87a166fb93ffbeef();
        item.var_971e93302cc7c9db = var_d69018b1e60f35fa;
        level.var_fede8490da1c3ed3.var_35d408c24f4c7250[level.var_fede8490da1c3ed3.var_35d408c24f4c7250.size] = item;
        wait 0.1;
      }
    }

    var_1a350b3efa80161f = [];

    switch (player.var_7781d04e4cb3af02.pap_level) {
      case 1:
        var_1a350b3efa80161f = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_crystal_t1", "default");
        break;
      case 2:
        var_1a350b3efa80161f = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_crystal_t2", "default");
        break;
      case 3:
        var_1a350b3efa80161f = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_crystal_t3", "default");
        break;
      case 4:
        var_1a350b3efa80161f = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_scarab_ee_anvil_aether_crystal_t4", "default");
        break;
    }

    for(i = 0; i < var_1a350b3efa80161f.size; i++) {
      if(var_1a350b3efa80161f[i]) {
        function_cfdb14f88fc49202();
        var_d69018b1e60f35fa = function_50bc33792d6e9bc0(var_16d42a10b0c48355);
        item = common_item::function_47324f290423b2d1(var_1a350b3efa80161f[i], var_7fb813c2ac295924, var_d69018b1e60f35fa.origin, undefined, 1);
        item thread function_87a166fb93ffbeef();
        item.var_971e93302cc7c9db = var_d69018b1e60f35fa;
        level.var_fede8490da1c3ed3.var_35d408c24f4c7250[level.var_fede8490da1c3ed3.var_35d408c24f4c7250.size] = item;
        wait 0.1;
      }
    }
  }
}

function private function_50bc33792d6e9bc0(var_f144346027c675dd) {
  level endon(#"game_ended");

  while(true) {
    var_f96dc22ebafe5b69 = utility::array_random(var_f144346027c675dd);

    if(!var_f96dc22ebafe5b69.var_e26932b14b792eb3) {
      var_f96dc22ebafe5b69.var_e26932b14b792eb3 = 1;
      return var_f96dc22ebafe5b69;
    }

    waitframe();
  }
}

function function_cfdb14f88fc49202() {
  if(level.var_fede8490da1c3ed3.var_35d408c24f4c7250.size >= 10) {
    var_3ba19dcaa15a05e8 = level.var_fede8490da1c3ed3.var_35d408c24f4c7250[0];

    if(var_3ba19dcaa15a05e8) {
      level.var_fede8490da1c3ed3.var_35d408c24f4c7250 = arrayremove(level.var_fede8490da1c3ed3.var_35d408c24f4c7250, var_3ba19dcaa15a05e8);
      var_3ba19dcaa15a05e8.var_971e93302cc7c9db.var_e26932b14b792eb3 = 0;
      var_3ba19dcaa15a05e8 freescriptable();
    }
  }
}

function private take_weapon(weap) {
  var_e6eaf06d3a46fe9a = spawnStruct();
  var_e6eaf06d3a46fe9a.weaponobj = weap;
  var_e6eaf06d3a46fe9a.clipammo = self getweaponammoclip(weap);

  if(weapon::isakimbo(weap)) {
    var_e6eaf06d3a46fe9a.var_4bb7da71c7543f45 = self getweaponammoclip(weap, "left");
  }

  var_e6eaf06d3a46fe9a.stockammo = self getweaponammostock(weap);
  var_e6eaf06d3a46fe9a.pap_level = pack_a_punch::get_pap_level(weap);
  var_e6eaf06d3a46fe9a.rarity = item_weapon::function_fb81bd2fe070faa6(weap);
  var_e6eaf06d3a46fe9a.ammo_mod = ammo_mod::get_ammo_mod_name(weap);
  var_e6eaf06d3a46fe9a.basename = weap.basename;
  item_weapon::function_9e7275fa51ace996(weap, "scarabanvilee_takeweapon");
  item_weapon::function_d5633f7b51532440({
    #var_5156a93210ad2807: 1, #dontdrop: 1, #weapon: weap
  });
  var_967f29ce191bd241 = undefined;
  weaplist = self getweaponslistprimaries();

  foreach(var_3c961a0682c21601 in weaplist) {
    if(var_3c961a0682c21601.isalternate || var_3c961a0682c21601.basename == "t10_me_diveknife_mp" || var_3c961a0682c21601.basename == "t10_me_climbfists" || var_3c961a0682c21601.basename == "sat_me_knife_mp") {
      weaplist = arrayremove(weaplist, var_3c961a0682c21601);
    }
  }

  if(weaplist.size > 0) {
    var_967f29ce191bd241 = weaplist[0];
  } else {
    var_5f34f0f5cff22cf4 = self getweaponmeleeslot();

    if(isDefined(var_5f34f0f5cff22cf4)) {
      var_967f29ce191bd241 = var_5f34f0f5cff22cf4;
    } else {
      inventory_utility::_giveweapon(level.defaultfist);
      var_967f29ce191bd241 = level.defaultfist;
    }
  }

  self switchtoweaponimmediate(var_967f29ce191bd241);
  weapon::fixupplayerweapons(self, var_967f29ce191bd241);
  self.var_7781d04e4cb3af02 = var_e6eaf06d3a46fe9a;
}

function private function_b008741a8c14cd() {
  if(isDefined(self) && isDefined(self.var_7781d04e4cb3af02)) {
    var_e6eaf06d3a46fe9a = self.var_7781d04e4cb3af02;
    self playsoundtoplayer("uin_zm_common_pickup_item_mechanical", self);
    item_weapon::function_35910aac16378fec(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.clipammo, var_e6eaf06d3a46fe9a.stockammo);
    item_weapon::function_d6a514964e1e7f2c(var_e6eaf06d3a46fe9a.weaponobj);

    if(var_e6eaf06d3a46fe9a.pap_level > 0) {
      pack_a_punch::function_3f3b9cdbb4843e45(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.pap_level, 1);
    }

    item_weapon::function_40e1cbd0e1f47d1a(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.rarity, 1);

    if(var_e6eaf06d3a46fe9a.ammo_mod) {
      ammo_mod::add_ammo_mod_to_weapon(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.ammo_mod, 1);
    }

    if(weapon::isakimbo(var_e6eaf06d3a46fe9a.weaponobj) && var_e6eaf06d3a46fe9a.var_4bb7da71c7543f45 >= 0) {
      self setweaponammoclip(var_e6eaf06d3a46fe9a.weaponobj, var_e6eaf06d3a46fe9a.var_4bb7da71c7543f45, "left");
    }

    self switchtoweaponimmediate(var_e6eaf06d3a46fe9a.weaponobj);
    weapon::fixupplayerweapons(self, var_e6eaf06d3a46fe9a.weaponobj);
    self.var_7781d04e4cb3af02 = undefined;
  }
}

function private function_efa36b06afa00e79(player) {
  level endon(#"game_ended");
  level endon(#"hash_889d92583d464708");
  wait 10;
  thread function_98b4fb91794b401d(player);
}

function function_d8c51b15466f4634(players) {
  var_81b4ed473d8c2f4f = utility::getStruct("ee_anvil_gunlet_loc", "script_noteworthy");
  var_5f6d595ca8fc8d1 = getscriptbundle(%"hash_e5db3b642aea010");
  spawnoptions = common_item::function_bc5ff2958b71a708(var_81b4ed473d8c2f4f.origin, var_81b4ed473d8c2f4f.angles);
  spawnoptions.var_545526f5ef64607 = 1;
  var_619aa3791b99968c = item_weapon::function_477bf1207c6672a5(var_5f6d595ca8fc8d1, spawnoptions);
  spawnoptions.weapon = pack_a_punch::function_e190a315803e2870(var_619aa3791b99968c, 1);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  item = common_item::function_61c2c0251e742ffd(var_5f6d595ca8fc8d1, undefined, spawnoptions);
  item.var_9cdf6e8431d63a52 = getweaponcamoname(var_619aa3791b99968c);
  item.var_55e9f57a4e01f24c = 1;
  item thread function_87a166fb93ffbeef();
  level.var_fede8490da1c3ed3.GAUNTLET = item;

  foreach(player in players) {
    spawnoptions.var_f25da776b853019d = player;
    player playsoundtoplayer("evt_scarab_anvil_spawn", player);
  }

  foreach(p in level.players) {
    if(arraycontains(players, p)) {
      continue;
    }

    item disablescriptableplayeruse(p);
  }

  if(!utility::flag("anvil_ee_play_spawn_guantlet_vo")) {
    level thread play_vo(var_81b4ed473d8c2f4f.origin, level.var_6d74410eea9738ac);
    utility::flag_set("anvil_ee_play_spawn_guantlet_vo");
  }
}

function function_7cc7cfed5d7ba6d8() {
  if(!isDefined(owners)) {
    owners = [];
  }

  max = 0;

  foreach(p in level.players) {
    if(p.var_5032ff9cc591da82 >= max) {
      max = p.var_5032ff9cc591da82;

      foreach(var_6589f65e75b856e1 in owners) {
        if(var_6589f65e75b856e1.var_5032ff9cc591da82 < max) {
          owners = arrayremove(owners, var_6589f65e75b856e1);
        }
      }

      owners[owners.size] = p;
    }
  }

  return owners;
}

function function_87a166fb93ffbeef() {
  level endon(#"game_eneded");
  self endon(#"death");
  wait 1;
  mover = utility::spawn_model("tag_origin", self.origin, self.angles);
  self.var_bbbd4325dfda2643 = mover;

  if(isent(self)) {
    self linkTo(mover);
  } else {
    utility::scriptable_setparententity(mover);
  }

  mover.var_7fb813c2ac295924 = mover.origin;
  mover.var_a3a48e4be5997575 = mover.origin + (0, 0, 1);
  mover.var_e58e6dfdfdecda0 = mover.origin + (0, 0, -1);
  var_9769b080e778b4c7 = 2 + randomfloatrange(-0.2, 0.2);

  while(true) {
    mover moveTo(mover.var_a3a48e4be5997575, var_9769b080e778b4c7);
    mover waittill(#"movedone");
    mover moveTo(mover.var_e58e6dfdfdecda0, var_9769b080e778b4c7);
    mover waittill(#"movedone");
  }
}

function private setup_step_1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_3f8706f58f29895e") == 1) {
    level utility::flag_set("ee_anvil_offer_pistol");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_6513321c637c66e6") == 1) {
    level utility::flag_set("ee_anvil_offer_smg");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_ed9af6444f69b18d") == 1) {
    level utility::flag_set("ee_anvil_offer_shotgun");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_5a101e974fd681f2") == 1) {
    level utility::flag_set("ee_anvil_offer_ar");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_81cbbd1c74873817") == 1) {
    level utility::flag_set("ee_anvil_offer_lmg");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_5a0635974fce5482") == 1) {
    level utility::flag_set("ee_anvil_offer_dm");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_6509531c63744a74") == 1) {
    level utility::flag_set("ee_anvil_offer_snp");
  }

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_2aa9778743131a7f", #"hash_f652cf7d4f401a59") == 1) {
    level utility::flag_set("ee_anvil_offer_launcher");
  }

  level utility::flag_wait_all("ee_anvil_offer_pistol", "ee_anvil_offer_smg", "ee_anvil_offer_shotgun", "ee_anvil_offer_ar", "ee_anvil_offer_lmg", "ee_anvil_offer_dm", "ee_anvil_offer_snp", "ee_anvil_offer_launcher");
  level utility::flag_set("ee_anvil_do_gauntlet_rewarding");
}

function private function_7fd4aa8d8772d5e5() {
  zm_quest::function_bc99f123a684344f(#"hash_2aa9778743131a7f");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x62>", &function_cbbc514501c16863);
  zm_quest::function_394bdba74beda0aa();
}

function private function_cbbc514501c16863() {
  level utility::flag_set("<dev string:x80>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_6513321c637c66e6", 1);
  level utility::flag_set("<dev string:x93>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_ed9af6444f69b18d", 1);
  level utility::flag_set("<dev string:xaa>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_5a101e974fd681f2", 1);
  level utility::flag_set("<dev string:xbc>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_81cbbd1c74873817", 1);
  level utility::flag_set("<dev string:xcf>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_5a0635974fce5482", 1);
  level utility::flag_set("<dev string:xe1>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_6509531c63744a74", 1);
  level utility::flag_set("<dev string:xf4>");
  zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_f652cf7d4f401a59", 1);

  foreach(player in level.players) {
    player.var_5032ff9cc591da82 = 7;
  }
}

function private function_61e5b348e99af311(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    level utility::flag_set("ee_anvil_offer_pistol");
    level utility::flag_set("ee_anvil_offer_smg");
    level utility::flag_set("ee_anvil_offer_shotgun");
    level utility::flag_set("ee_anvil_offer_ar");
    level utility::flag_set("ee_anvil_offer_lmg");
    level utility::flag_set("ee_anvil_offer_dm");
    level utility::flag_set("ee_anvil_offer_snp");
    level utility::flag_set("ee_anvil_offer_launcher");
  }
}

function function_23ec21fea23547e6(player) {
  if(player.var_7781d04e4cb3af02.pap_level <= 0) {
    return;
  }

  if(!player) {
    return;
  }

  if(!isDefined(player.var_5032ff9cc591da82)) {
    player.var_5032ff9cc591da82 = 0;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_pi_")) {
    if(!utility::flag("ee_anvil_offer_pistol")) {
      level utility::flag_set("ee_anvil_offer_pistol");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_3f8706f58f29895e", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_sm_")) {
    if(!utility::flag("ee_anvil_offer_smg")) {
      level utility::flag_set("ee_anvil_offer_smg");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_6513321c637c66e6", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_sh_")) {
    if(!utility::flag("ee_anvil_offer_shotgun")) {
      level utility::flag_set("ee_anvil_offer_shotgun");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_ed9af6444f69b18d", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_ar_")) {
    if(!utility::flag("ee_anvil_offer_ar")) {
      level utility::flag_set("ee_anvil_offer_ar");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_5a101e974fd681f2", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_lm_")) {
    if(!utility::flag("ee_anvil_offer_lmg")) {
      level utility::flag_set("ee_anvil_offer_lmg");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_81cbbd1c74873817", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_dm_")) {
    if(!utility::flag("ee_anvil_offer_dm")) {
      level utility::flag_set("ee_anvil_offer_dm");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_5a0635974fce5482", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_sn_")) {
    if(!utility::flag("ee_anvil_offer_snp")) {
      level utility::flag_set("ee_anvil_offer_snp");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_6509531c63744a74", 1);
    }

    return;
  }

  if(issubstr(player.var_7781d04e4cb3af02.basename, "_la_")) {
    if(!utility::flag("ee_anvil_offer_launcher")) {
      level utility::flag_set("ee_anvil_offer_launcher");
      player.var_5032ff9cc591da82++;
      zm_quest::function_4eefe6de31f5ddab(#"hash_2aa9778743131a7f", #"hash_f652cf7d4f401a59", 1);
    }
  }
}

function private setup_step_2(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }
}

function private function_61e5b048e99aec78(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
      return;
    }

    if(var_97787b06ac7d7c0f) {
      level thread function_4d57c618a04b583b();
      return;
    }

    var_b64a686a60cda13d = 1;

    foreach(p in level.players) {
      weaplist = p getweaponslistprimaries();

      foreach(var_3c961a0682c21601 in weaplist) {
        if(var_3c961a0682c21601.basename == "sat_ww_firefly_zm") {
          var_b64a686a60cda13d = 0;
          break;
        }
      }
    }

    if(var_b64a686a60cda13d) {
      function_d8c51b15466f4634(level.players);
      level utility::flag_clear("ee_anvil_do_gauntlet_rewarding");
    }
  }
}

function private function_4d57c618a04b583b() {
  level zm_save::function_1f44a48caae2acbf();
  level utility::flag_wait("begin_round_logic");
  var_b64a686a60cda13d = 1;

  foreach(p in level.players) {
    weaplist = p getweaponslistprimaries();

    foreach(var_3c961a0682c21601 in weaplist) {
      if(var_3c961a0682c21601.basename == "sat_ww_firefly_zm") {
        var_b64a686a60cda13d = 0;
        break;
      }
    }
  }

  if(var_b64a686a60cda13d) {
    while(isDefined(level.var_b23ac8fd1c2b70e6.var_f71472696b6c8c08)) {
      waitframe();
    }

    function_d8c51b15466f4634(level.players);
    level utility::flag_clear("ee_anvil_do_gauntlet_rewarding");
  }
}

function function_93f398ded6e8af9a(params) {
  if(params.itembundle.baseweapon == "sat_ww_firefly_zm" && self != level.var_b8f3dfaff402a0a9) {
    level.var_b8f3dfaff402a0a9 = params.player;
  }

  if(params.item.var_bbbd4325dfda2643) {
    if(params.item && !isent(params.item) && params.item isscriptableinstance()) {
      params.item utility::scriptable_clearparententity();
    }

    params.item.var_bbbd4325dfda2643 delete();
  }

  if(params.item.var_971e93302cc7c9db) {
    params.item.var_971e93302cc7c9db.var_e26932b14b792eb3 = 0;
  }

  if(isarray(level.var_fede8490da1c3ed3.var_35d408c24f4c7250) && arraycontains(level.var_fede8490da1c3ed3.var_35d408c24f4c7250, params.item)) {
    level.var_fede8490da1c3ed3.var_35d408c24f4c7250 = arrayremove(level.var_fede8490da1c3ed3.var_35d408c24f4c7250, params.item);
  }
}

function private function_5048387a2aeaf443(params) {
  if(params.item.var_55e9f57a4e01f24c && isnumber(params.item.var_951c89546ec50477) && params.item.var_951c89546ec50477 > 0 && !self function_13c842a7e0d8ff64()) {
    params.item.weaponobj = pack_a_punch::function_e190a315803e2870(params.item.weaponobj, params.item.var_951c89546ec50477, undefined, params.item.var_9cdf6e8431d63a52);
  }
}

function function_a7d250e6835848ad(params) {
  if(params.itembundle.baseweapon == "sat_ww_firefly_zm" && self == level.var_b8f3dfaff402a0a9) {
    level.var_b8f3dfaff402a0a9 = undefined;
  }
}

function on_player_death(params) {
  if(self == level.var_b8f3dfaff402a0a9) {
    weaplist = self getweaponslistprimaries();

    foreach(weap in weaplist) {
      if(weap.basename == "sat_ww_firefly_zm") {
        function_d8c51b15466f4634(level.players);
        return;
      }
    }
  }
}

function on_player_disconnect(params) {
  if(self == level.var_b8f3dfaff402a0a9) {
    function_d8c51b15466f4634(level.players);
  }
}

function on_round_end(params) {
  level notify(#"round_end");
}

function play_vo(v_pos, var_9edba246be039c91) {
  var_f6cf0994de384e53 = utility::spawn_model("tag_origin", v_pos);
  var_f6cf0994de384e53 thread function_facc91eeae3df558();

  foreach(player in level.players) {
    var_fc9b3886c46fd13a = utility::array_random(var_9edba246be039c91);

    if(var_fc9b3886c46fd13a && player) {
      player playsoundtoplayer(var_fc9b3886c46fd13a, player, var_f6cf0994de384e53);
    }
  }
}

function function_facc91eeae3df558() {
  level endon(#"game_ended");
  wait 5;
  self delete();
}