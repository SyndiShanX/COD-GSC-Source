/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40fb5a6f03526e9a.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_phonos_cs.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_500f7643ce96edc2;

function private autoexec __init__system__() {
  system::register(#"hash_dcd75ff07be3568e", #"zm_quest", &function_a152df2f1e40d89b, &function_df0ea1392dd63838);
}

function private function_a152df2f1e40d89b() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_a23bf6f5f0ec875 = zm_quest::get_quest(#"hash_dcd75ff07be3568e");
  level._effect[#"hash_45576c66a16bd041"] = loadfxasset("vfx_t10_gameplay_zm_soul_charge_purple");
  level._effect[#"hash_b872697deaa69f7b"] = loadfxasset("vfx_t10_gameplay_zm_zombie_souls_trail");
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_ec6bdb749c4a2d17", &function_dd5bb22611526289);
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_b444248b9bed2d8e", &function_b675483df23ecc3d, &function_4ac0140a8f54e4b3);
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_b444238b9bed2bdb", &function_b675453df23ec5a4, &function_4ac0150a8f54e6e6);
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_b444228b9bed2a28", &function_b675463df23ec7d7, &function_4ac0160a8f54e919);
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_d0f91aa6fc4d978", &function_6bf22ea7b110be6c, &function_71f0563a8146ee82);
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_d0f94aa6fc4de91", &function_6bf231a7b110c505, &function_71f0553a8146ec4f);
  zm_quest::register_quest_step(#"hash_dcd75ff07be3568e", #"hash_d0f93aa6fc4dcde", &function_6bf230a7b110c2d2, &function_71f0543a8146ea1c);
  namespace_eb48ed8ac3f19ded::main();
}

function private function_df0ea1392dd63838() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_dcd75ff07be3568e");
}

function private function_dd5bb22611526289(b_skipped, var_97787b06ac7d7c0f) {
  level thread function_19117c4431b8b85f();
}

function private function_19117c4431b8b85f() {
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait("scriptables_ready");
  var_d82a4b1bc4c7054 = getEntArray("ee_phonos_record_find", #targetname);

  foreach(record in var_d82a4b1bc4c7054) {
    interact = zm_quest::function_91f9590e98d57ff6(record.origin + (0, 0, 24), &function_31b849134e1fe13b, undefined, "hidden");
    interact.record = record;
    record.interact = interact;
  }

  level utility::flag_wait_any("ruby_ee_rec_found_1", "ruby_ee_rec_found_2", "ruby_ee_rec_found_3");
  waitframe();

  foreach(record in var_d82a4b1bc4c7054) {
    if(level utility::flag("ruby_ee_rec_found_" + record.script_noteworthy)) {
      record.interact function_31b849134e1fe13b();
    }
  }

  var_ec583cd3b03b865d = utility::getStructArray("ee_phonos_record_placed");

  foreach(var_b3159313ced60d60 in var_ec583cd3b03b865d) {
    var_b3159313ced60d60.capture_trigger = getnoentvolumearray("ee_phonos_capture_trigger_" + var_b3159313ced60d60.script_noteworthy, #targetname)[0];
    interact = zm_quest::function_91f9590e98d57ff6(var_b3159313ced60d60, &function_21eefce4ddd56664, undefined, "hidden");
    interact.info = var_b3159313ced60d60;
    interact.info.var_eac4d65212683113 = 0;

    if(zm_quest::function_73720cdf21c3cfd7(#"hash_dcd75ff07be3568e", getxhash(var_b3159313ced60d60.script_noteworthy))) {
      interact function_ecbe90de84cfb804();
    }
  }
}

function private function_31b849134e1fe13b(player) {
  level utility::flag_set("ruby_ee_rec_found_" + self.record.script_noteworthy);

  if(!isDefined(level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db)) {
    level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db = [];
  }

  level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db[level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db.size] = self.record.script_noteworthy;

  if(player) {
    player playsoundtoplayer("uin_zm_common_pickup_item", player);
  }

  self.record delete();
  self freescriptable();
}

function private function_21eefce4ddd56664(player) {
  if(level utility::flag("ruby_ee_rec_used_" + self.info.script_noteworthy)) {
    return;
  }

  if(!self.var_904656f3af1be11b) {
    if(!level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db.size) {
      return;
    }

    function_ecbe90de84cfb804(player);
  }

  self.var_904656f3af1be11b rotateby((0, 3600, 0), 30);
  level utility::flag_set("ruby_ee_rec_playing_" + self.info.script_noteworthy);
  level utility::flag_set("ruby_ee_rec_used_" + self.info.script_noteworthy);
  function_ad6f66df218a1cdc(self.info);
  var_596290282a6b4144 = function_3acfcc6407f744fd(self.info);
  s_landing = utility::getStruct("ee_phonos_reward_" + self.info.script_noteworthy);
  spawnoptions = common_item::function_f5dfaa3bbdf99a33(s_landing.origin, self.info.var_4b4e6b999024cf0d.origin);
  spawnoptions.var_9161cf0784b6951d = 0;
  common_item::function_38cde6a6acb68ea6(var_596290282a6b4144.itemspawnlist, var_596290282a6b4144.n_count, spawnoptions);

  if(!level utility::flag("ee_phonos_reward_" + self.info.script_noteworthy) && var_596290282a6b4144.n_count == 5) {
    level utility::flag_set("ee_phonos_reward_" + self.info.script_noteworthy);
    spawnoptions.var_9161cf0784b6951d = 1;
    common_item::function_61c2c0251e742ffd(%"hash_63a8dbb95fa75efb", 1, spawnoptions);
    playsoundatpos(self.origin, "evt_success_stinger");
  }

  level utility::flag_clear("ruby_ee_rec_playing_" + self.info.script_noteworthy);
  level waittill(#"on_round_end");
  level utility::flag_clear("ruby_ee_rec_used_" + self.info.script_noteworthy);
  self.info.var_eac4d65212683113 = 0;
}

function private function_ecbe90de84cfb804(player) {
  var_1d4f24c09fcc8c00 = level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db[level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db.size - 1];
  level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db = arrayremove(level.var_a23bf6f5f0ec875.var_87d9af34cdf7f9db, var_1d4f24c09fcc8c00);

  switch (var_1d4f24c09fcc8c00) {
    case #"hash_31100fbc01bd387c":
      var_1479f07b528e4ff7 = % "01a::t10_int_decor_vinyl_record_01";
      break;
    case #"hash_311012bc01bd3d35":
      var_1479f07b528e4ff7 = % "01b::t10_int_decor_vinyl_record_01";
      break;
    case #"hash_311011bc01bd3ba2":
      var_1479f07b528e4ff7 = % "t10_int_decor_vinyl_record_01";
      break;
  }

  level utility::flag_set("ruby_ee_rec_placed_" + self.info.script_noteworthy);
  zm_quest::function_4eefe6de31f5ddab(#"hash_dcd75ff07be3568e", getxhash(self.info.script_noteworthy), 1);
  self.var_904656f3af1be11b = utility::spawn_model(var_1479f07b528e4ff7, self.origin, self.angles);

  if(player) {
    player playsoundtoplayer("evt_item_placed_generic", player);
  }
}

function private function_ad6f66df218a1cdc(var_23a4e25a48865052) {
  var_23a4e25a48865052 endon(#"hash_59bd8603ddc16975");
  var_23a4e25a48865052 thread function_8db37ea72a9b4b2a();

  while(var_23a4e25a48865052.capture_trigger) {
    var_23a4e25a48865052.capture_trigger waittill(#"trigger", ent);

    if(isai(ent) && !ent callback::exists("on_zombie_ai_killed", &function_b87d65ac814b36bc, var_23a4e25a48865052)) {
      ent callback::add("on_zombie_ai_killed", &function_b87d65ac814b36bc, var_23a4e25a48865052);
    }
  }
}

function private function_8db37ea72a9b4b2a() {
  alias = hashcat(#"hash_9b2e0aa092507ad3", self.script_noteworthy);
  playsoundatpos(self.origin, alias);
  wait 30;
  self notify(#"hash_59bd8603ddc16975");
}

function private function_b87d65ac814b36bc(params, info) {
  if(self && (isPlayer(params.eattacker) || isPlayer(params.eattacker.owner)) && level utility::flag("ruby_ee_rec_playing_" + info.script_noteworthy) && self istouching(info.capture_trigger) && function_abcd0a8ed4c4106c(params, info.script_noteworthy)) {
    var_dac75f4116c98678 = self getcentroid();
    playFX(level._effect[#"hash_45576c66a16bd041"], var_dac75f4116c98678);
    level thread function_513d0f249c9fde30(var_dac75f4116c98678, info);
  }
}

function private function_abcd0a8ed4c4106c(params, var_48bfea3d0b39b29c) {
  switch (var_48bfea3d0b39b29c) {
    case #"hash_81362f13a0a0d675":
      if(params.smeansofdeath == "MOD_MELEE") {
        return true;
      }

      break;
    case #"hash_5b21878931904ace":
      if(params.objweapon.inventorytype == "offhand" || issubstr(params.objweapon.basename, "mini_sentry_turret")) {
        return true;
      }

      break;
    case #"hash_4e14337458825829":
      if(params.objweapon.var_ce6d3fe64c890912 || self.var_e797f68de73ece4e == "_ashroud" || params.eattacker.var_1136ead1ffb2b240) {
        return true;
      }

      break;
  }

  return false;
}

function private function_513d0f249c9fde30(v_start, info) {
  e_fx = utility::spawn_model("tag_origin", v_start);
  playFXOnTag(level._effect[#"hash_b872697deaa69f7b"], e_fx, "tag_origin");
  e_fx playLoopSound("evt_trail_lp");
  n_time = distance2d(v_start, info.origin) / 200;
  var_9c125691cbffe41d = utility::getStruct(info.target);
  info.var_4b4e6b999024cf0d = utility::getStruct(var_9c125691cbffe41d.target);
  e_fx utility::function_8001268940441423(v_start, info.var_4b4e6b999024cf0d.origin, var_9c125691cbffe41d.origin, n_time, 0, 1);
  e_fx delete();
  playsoundatpos(info.var_4b4e6b999024cf0d.origin, "evt_trail_impact");
  info.var_eac4d65212683113++;

  iprintln(info.var_eac4d65212683113 + "<dev string:x24>");
}

function private function_3acfcc6407f744fd(info) {
  n_round = zm_utility::get_round_number();

  if(n_round < 6) {
    var_4d650d91c3465e42 = int(info.var_eac4d65212683113);
  } else if(n_round < 11) {
    var_4d650d91c3465e42 = int(info.var_eac4d65212683113 / 2);
  } else if(n_round < 20) {
    var_4d650d91c3465e42 = int(info.var_eac4d65212683113 / 3);
  } else {
    var_4d650d91c3465e42 = int(info.var_eac4d65212683113 / 4);
  }

  var_4d650d91c3465e42 = min(5, var_4d650d91c3465e42);

  switch (info.script_noteworthy) {
    case #"hash_81362f13a0a0d675":
      var_cb3339676e766e86 = % "hash_20e6ae94f84d9769";
      break;
    case #"hash_5b21878931904ace":
      var_cb3339676e766e86 = % "hash_7588d1e5f06f25e1";
      break;
    case #"hash_4e14337458825829":
      var_cb3339676e766e86 = % "hash_6cb8be94c23cc099";
      break;
  }

  return {
    #n_count: var_4d650d91c3465e42, #itemspawnlist: var_cb3339676e766e86
  };
}

function private function_b675483df23ecc3d(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ruby_ee_rec_found_1");
}

function private function_4ac0140a8f54e4b3(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ruby_ee_rec_found_1");
}

function private function_b675453df23ec5a4(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ruby_ee_rec_found_2");
}

function private function_4ac0150a8f54e6e6(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ruby_ee_rec_found_2");
}

function private function_b675463df23ec7d7(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ruby_ee_rec_found_3");
}

function private function_4ac0160a8f54e919(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ruby_ee_rec_found_3");
}

function private function_6bf22ea7b110be6c(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ee_phonos_reward_" + "museum");
}

function private function_71f0563a8146ee82(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ee_phonos_reward_" + "museum");
}

function private function_6bf231a7b110c505(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ee_phonos_reward_" + "study");
}

function private function_71f0553a8146ec4f(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ee_phonos_reward_" + "study");
}

function private function_6bf230a7b110c2d2(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_wait("ee_phonos_reward_" + "planetarium");
}

function private function_71f0543a8146ea1c(b_skipped, var_97787b06ac7d7c0f) {
  level utility::flag_set("ee_phonos_reward_" + "planetarium");
}