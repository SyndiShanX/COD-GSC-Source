/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\field_upgrades\field_upgrades_dark_flare.gsc
**************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using script_353e34c229ca1589;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\ied.gsc;
#using scripts\mp\common\equipment\c4.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_762e73cd6088bff;
#using scripts\mp\content_manager.gsc;
#using script_9b5f893c39bde3a;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\supers;

#namespace namespace_38dab43635f9f620;

function private autoexec __init__system__() {
  system::register(#"dark_flare", undefined, undefined, &init);
}

function init() {
  gametypebundle = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_zm_mode");

  if(isDefined(gametypebundle) && isDefined(gametypebundle.var_ccc07a18713f8864)) {
    return;
  }

  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_dark_flare");

  if(!isDefined(superbundle)) {
    return;
  }

  var_de67329e0568dffb = superbundle.var_3edd68b6f6e90ca1;
  var_75c76e1dd26a1b62 = superbundle.var_9151a905f37f6fa;
  var_fff251791d32f8c8 = superbundle.var_8be7c202cfedc853;
  var_5390747646e198c7 = superbundle.var_3edd68b6f6e90ca1;
  level._effect["dark_flare_impact_effect"] = loadfxasset(var_de67329e0568dffb ?? "");
  level._effect["dark_flare_ball_effect"] = loadfxasset(var_75c76e1dd26a1b62 ?? "");
  level._effect["dark_flare_beam_effect"] = loadfxasset(var_fff251791d32f8c8 ?? "");
  level._effect["dark_flare_impact_effect"] = loadfxasset(var_5390747646e198c7 ?? "");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_dark_flare", &function_3ce0018c4808ea00, &function_d0470451839c7eb3, &function_dc9ff23b75577827, &function_f431c04ccd6969d7, undefined, &function_3ce0018c4808ea00);
  supers_mp::function_48aaa60b2ce7b8a1("super_dark_flare_shadow_ball", undefined, &function_d0470451839c7eb3, &function_dc9ff23b75577827, &function_f431c04ccd6969d7, undefined);
  supers_mp::function_48aaa60b2ce7b8a1("super_dark_flare_13s", undefined, &function_d0470451839c7eb3, &function_dc9ff23b75577827, &function_f431c04ccd6969d7, undefined);
  level.var_e18313301e451da3["super_dark_flare"] = "super_dark_flare";
  level.var_e18313301e451da3["super_dark_flare_shadow_ball"] = "super_dark_flare";
  level.var_e18313301e451da3["super_dark_flare_13s"] = "super_dark_flare";

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4a>");
  devgui::add_devgui_command("<dev string:x76>", "<dev string:x89>");
  devgui::function_77df7fe7dd273e10();

  callback::add("killed_body_cloned", &function_f6af973ecf59c35b);
  scene::function_85b13b837056bc8b(&function_ff39d3f01e6a7835);

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    if(isDefined(level.var_926e98bf69477553["super_dark_flare"])) {
      var_42a12fde1d871412 = level.var_926e98bf69477553["super_dark_flare"].offhandweapon;
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", var_42a12fde1d871412, &on_killed_medal);
    }
  }

  level.dark_flare = {
    #var_28079045bda30435: [], #throttle: throttle::throttle_initialize("dark_flare_throttle", 1)
  };
}

function function_3ce0018c4808ea00() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(utility::ent_flag("loadout_augments_setup_in_progress")) {
    utility::waittill_any_timeout(3, "player_loadout_augments_given");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_high_capacity") && !isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::giveperk("specialty_overcharge_field_upgrade");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_extension") && !utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_shadow_ball") && !utility::flag("dark_flare_augment_set")) {
    superinfo = supers_mp::getcurrentsuper();

    if(self.super.staticdata.weaponname != "dark_flare_zm_13s") {
      self notify(#"give_super_cancel");
      waitframe();

      if(supers_mp::getcurrentsuper()) {
        supers_mp::setsuperisinuse(0);
        thread function_6eb2a7dc5d780f1f("super_dark_flare_13s");
      }
    }
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_shadow_ball") && !utility::flag("dark_flare_augment_set")) {
    superinfo = supers_mp::getcurrentsuper();

    if(self.super.staticdata.weaponname != "dark_flare_zm_shadow_ball") {
      self notify(#"give_super_cancel");
      waitframe();

      if(supers_mp::getcurrentsuper()) {
        supers_mp::setsuperisinuse(0);
        thread function_6eb2a7dc5d780f1f("super_dark_flare_shadow_ball");
      }
    }
  }
}

function function_6eb2a7dc5d780f1f(var_f8b3e4f092263429) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_high_capacity") && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }

  supers_mp::clearsuper();
  utility::flag_set("dark_flare_augment_set");
  perkpackage::perkpackage_giveimmediate(var_f8b3e4f092263429, undefined, undefined, undefined, 0);

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_high_capacity")) {
    perk::giveperk("specialty_overcharge_field_upgrade");
  }
}

function function_d0470451839c7eb3() {
  if(self.super.staticdata.weaponname == "dark_flare_zm_13s" || self.super.staticdata.weaponname == "dark_flare_zm_shadow_ball") {
    utility::flag_clear("dark_flare_augment_set");
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_high_capacity") && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }
}

function function_ff39d3f01e6a7835() {
  foreach(player in level.players) {
    if(player utility::ent_flag("dark_flare_active")) {
      player function_e1c18044cb4e9edc();
    }
  }
}

function function_5e4c8d81d666c458(params) {
  function_e1c18044cb4e9edc();
}

function function_e1c18044cb4e9edc() {
  self stopgestureviewmodel();
  callback::remove(#"hash_9741c7ee14b21924", &function_5e4c8d81d666c458);
  callback::remove(#"player_weapon_change", &function_5e4c8d81d666c458);
  self.dark_flare_active = undefined;
  self.var_895c433a2b7a4088 = 1;
  function_a77d049ba5227e1f();

  if(isDefined(self.super.usepercent)) {
    self.super.usepercent = 0;
  }
}

function function_dc9ff23b75577827() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(player::isinlaststand(self)) {
    return;
  }

  if(!callback::exists(#"hash_9741c7ee14b21924", &function_5e4c8d81d666c458)) {
    callback::add(#"hash_9741c7ee14b21924", &function_5e4c8d81d666c458);
  }

  if(!callback::exists(#"player_weapon_change", &function_5e4c8d81d666c458)) {
    callback::add(#"player_weapon_change", &function_5e4c8d81d666c458);
  }

  val::set("dark_flare", "fire", 0);
  val::set("dark_flare", "weapon_switch", 0);
  val::set("dark_flare", "offhand_primary_weapons", 0);
  val::set("dark_flare", "offhand_secondary_weapons", 0);
  val::set("dark_flare", "interactions", 0);
  val::set("dark_flare", "crouch", 0);
  val::set("dark_flare", "prone", 0);
  val::set("dark_flare", "script_weapon_switch", 1);
  val::set("dark_flare", "super_switching", 0);
  val::set("dark_flare", "vehicle_use", 0);
  val::set("dark_flare", "weapon_pickup", 0);
  val::set("dark_flare", "allow_grab", 0);
  val::set("dark_flare", "reload", 0);
  val::set("dark_flare", "disallow_loot_but_auto_loot", 1);

  if(isDefined(level.var_926e98bf69477553["super_dark_flare"])) {
    if(self getstance() != "stand") {
      self setstance("stand");
    }

    var_42a12fde1d871412 = level.var_926e98bf69477553["super_dark_flare"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_42a12fde1d871412, "super_dark_flare");

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        utility::function_7c10ea82c1e305b8("wand_fx", "wand_on_dark_flare");
      }

      if(utility::ent_flag("dark_flare_active")) {
        return 0;
      }

      self.var_895c433a2b7a4088 = undefined;
      thread dark_flare_active(var_42a12fde1d871412);
      return 1;
    }
  }

  val::reset_all("dark_flare");
  callback::remove(#"hash_9741c7ee14b21924", &function_5e4c8d81d666c458);
  callback::remove(#"player_weapon_change", &function_5e4c8d81d666c458);
  return 0;
}

function function_f431c04ccd6969d7(fromdeath, attacker) {
  level endon(#"game_ended");
  thread function_9531467167d06bb9(fromdeath, attacker);
  return false;
}

function private function_9531467167d06bb9(fromdeath, attacker) {
  wait 0.5;
  function_a77d049ba5227e1f();

  if(!self.var_895c433a2b7a4088) {
    thread function_fbba8b2449d9132d();
  } else {
    supers_mp::updatesuperuiprogress();
    val::reset_all("dark_flare");
    utility::ent_flag_clear("dark_flare_active");
  }

  if(isDefined(self.var_c523a7a3c73300bc)) {
    foreach(zombie in self.var_c523a7a3c73300bc) {
      zombie.var_2e0de0bbf33095c6 = undefined;
      zombie val::reset_all("dark_flare_dismember");
    }

    self.var_c523a7a3c73300bc = function_5713d46873b29625(self.var_c523a7a3c73300bc);
  }

  if(!isDefined(self.var_ed562dd778a34806)) {
    self notify(#"end_dark_flare");
  }

  callback::callback("field_upgrade_ended", {
    #ref: "super_dark_flare"});

  if(self.var_45b23a9c47825133 && utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
    utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_dark_flare_success");
  }

  self.var_45b23a9c47825133 = undefined;
  callback::remove(#"hash_9741c7ee14b21924", &function_5e4c8d81d666c458);
  callback::remove(#"player_weapon_change", &function_5e4c8d81d666c458);
  utility::ent_flag_clear("dark_flare_active");
  utility::ent_flag_clear("field_upgrade_in_use");
}

function function_fbba8b2449d9132d() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait 1.75;
  val::reset_all("dark_flare");
}

function function_c88e9699f0bd3b61(potential_enemies, playercenter, castend, radius) {
  var_848bcdccf79ce399 = anglestoaxis(self getplayerangles());
  var_c0f7496f2de8a3e = playercenter - var_848bcdccf79ce399["right"] * radius;
  playerright = playercenter + var_848bcdccf79ce399["right"] * radius;
  playerup = playercenter + var_848bcdccf79ce399["up"] * radius;
  var_f3b615de35a5c2e3 = playercenter - var_848bcdccf79ce399["up"] * radius;
  var_c5fcf185650cbc36 = castend - var_848bcdccf79ce399["right"] * radius + var_848bcdccf79ce399["forward"] * radius;
  var_8465ab582174fe0b = castend + var_848bcdccf79ce399["right"] * radius + var_848bcdccf79ce399["forward"] * radius;
  var_935f1e284035d0a = castend + var_848bcdccf79ce399["up"] * radius + var_848bcdccf79ce399["forward"] * radius;
  var_1657f43e4a93f4cb = castend - var_848bcdccf79ce399["up"] * radius + var_848bcdccf79ce399["forward"] * radius;
  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_trigger", "physicscontents_missileclip"]);

  if(!isDefined(potential_enemies)) {
    potential_enemies = [];
  }

  ignore_list = function_1ded0c1c9f14f10b(potential_enemies, []);
  var_b93a52c567d8b963 = physics_raycast(var_c0f7496f2de8a3e, var_c5fcf185650cbc36, contents, ignore_list, 0, "physicsquery_all", 0, 1);
  ignore_list = function_1ded0c1c9f14f10b(var_b93a52c567d8b963, ignore_list);
  var_ccdce6f0ba316872 = physics_raycast(playerright, var_8465ab582174fe0b, contents, ignore_list, 0, "physicsquery_all", 0, 1);
  ignore_list = function_1ded0c1c9f14f10b(var_ccdce6f0ba316872, ignore_list);
  var_2c75f73f12cac7b3 = physics_raycast(playerup, var_935f1e284035d0a, contents, ignore_list, 0, "physicsquery_all", 0, 1);
  ignore_list = function_1ded0c1c9f14f10b(var_2c75f73f12cac7b3, ignore_list);
  var_7903f098ebc14dc2 = physics_raycast(var_f3b615de35a5c2e3, var_1657f43e4a93f4cb, contents, ignore_list, 0, "physicsquery_all", 0, 1);
  ignore_list = function_1ded0c1c9f14f10b(var_7903f098ebc14dc2, ignore_list);

  if(getdvarint(@ "hash_b3259748a4962ef8", 0)) {
    var_d4618b70ea2e3eee = int(0.1 / level.framedurationseconds);
    line(var_c0f7496f2de8a3e, var_c5fcf185650cbc36, var_b93a52c567d8b963.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, var_d4618b70ea2e3eee);
    line(playerright, var_8465ab582174fe0b, var_ccdce6f0ba316872.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, var_d4618b70ea2e3eee);
    line(playerup, var_935f1e284035d0a, var_2c75f73f12cac7b3.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, var_d4618b70ea2e3eee);
    line(var_f3b615de35a5c2e3, var_1657f43e4a93f4cb, var_7903f098ebc14dc2.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, var_d4618b70ea2e3eee);
  }

  potential_enemies = arraycombine(potential_enemies, var_b93a52c567d8b963, var_ccdce6f0ba316872, var_2c75f73f12cac7b3, var_7903f098ebc14dc2);
  return potential_enemies;
}

function function_1ded0c1c9f14f10b(var_ca4611d8547ec442, ignore_list) {
  foreach(result in var_ca4611d8547ec442) {
    if(!isDefined(result["entity"])) {
      continue;
    }

    ignore_list[ignore_list.size] = result["entity"];
  }

  return ignore_list;
}

function dark_flare_active(var_42a12fde1d871412) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  utility::ent_flag_init("field_upgrade_in_use");
  utility::ent_flag_set("field_upgrade_in_use");
  utility::ent_flag_set("dark_flare_active");
  self.dark_flare_active = 1;
  self.var_416620a8510f63b4 = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareBeamDistance");
  self.var_3721c1b150f3b38f = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareCylinderDiameter");
  self.var_dc58879cfee40e71 = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareDuration");
  self.var_309d3d200b85f4ed = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareMinDamage");
  self.var_729e55e9507ff20e = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareBaseDamagePerTick");
  self.var_61dbbf5af2fa3237 = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareSpecialDamageCap");
  self.var_6f444fb48f289d53 = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareEliteDamageCap");
  self.var_ebd32538cfd5ffeb = field_upgrades::function_5f728868b18ef0c0("super_dark_flare", "darkFlareBossDamageCap");

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_big_beam")) {
    var_9c57542385331991 = 1;
    self.var_3721c1b150f3b38f += self.var_3721c1b150f3b38f * (level.zombie_augments[#"dark_flare_big_beam"].var_2b9583cab7dd0cb5 ?? 0);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_dark_pact")) {
    self.var_9c4020f1fd9d7b4e = 1;
    val::reset("dark_flare_revive", "toggle_remote_revive");
    self.var_f0f37c5c0e8dc20c = level.zombie_augments[#"dark_flare_dark_pact"].var_f671e1194dbb9386 ?? 0;
    self.var_16a6377471fb6976 = level.zombie_augments[#"dark_flare_dark_pact"].var_16a6377471fb6976 ?? 0;
    thread function_98b32b6f04e02c53();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_extension")) {
    self.var_dc58879cfee40e71 += self.var_dc58879cfee40e71 * (level.zombie_augments[#"dark_flare_extension"].var_9549061ff7d3fc70 ?? 0);
  }

  castcontents = trace::create_contents(0, 1, 1, 0, 1, 0);
  var_1a8e86b2afb6be4f = trace::create_contents(1, 0, 0, 0, 0, 0);
  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_trigger", "physicscontents_missileclip"]);
  level.beamTickThrottle = throttle::throttle_initialize("beamTickThrottle", 1, utility::function_6f5d2e1f1ff70482(100));
  start_time = gettime();
  current_time = 0;
  wait 0.5;
  function_e4cf58e5cd81aa53();
  self.var_c523a7a3c73300bc = [];
  self.var_42a12fde1d871412 = var_42a12fde1d871412;
  self.var_2c57898bedf02d26 = [];

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_shadow_ball")) {
    var_5236d58dc0546d94 = level.zombie_augments[#"dark_flare_shadow_ball"].var_cbbf82ca761b79a6 ?? 0;
    var_160c398d937255b4 = level.zombie_augments[#"dark_flare_shadow_ball"].var_281f88c80c8d9819 ?? 0;
    var_c6af8633abb29e7 = content_manager::spawn_script_model(self, "tag_origin_shadow_ball", 0, 1);
    var_65dfbc242c74d4aa = vectorNormalize(anglesToForward(self getplayerangles())) * 30;

    if(self issprinting() || self issprintsliding()) {
      var_65dfbc242c74d4aa = vectorNormalize(anglesToForward(self getplayerangles())) * 50;
    }

    var_c6af8633abb29e7.origin = self gettagorigin("j_head") + var_65dfbc242c74d4aa;
    dist = var_5236d58dc0546d94 * self.var_dc58879cfee40e71;
    v_forward = anglesToForward(self getplayerangles()) * dist;
    var_c6af8633abb29e7 moveTo(var_c6af8633abb29e7.origin + v_forward, self.var_dc58879cfee40e71);

    if(var_9c57542385331991) {
      var_c6af8633abb29e7 utility::function_7c10ea82c1e305b8("particle", "particle_big");
    } else {
      var_c6af8633abb29e7 utility::function_7c10ea82c1e305b8("particle", "particle");
    }

    if(!isDefined(self.var_aa6eb7083ba75f0b)) {
      self.var_aa6eb7083ba75f0b = [];
    }

    if(!arraycontains(self.var_aa6eb7083ba75f0b, var_c6af8633abb29e7)) {
      self.var_aa6eb7083ba75f0b[self.var_aa6eb7083ba75f0b.size] = var_c6af8633abb29e7;
      thread function_d4fc6dc5e373892d(var_c6af8633abb29e7);
    }
  } else {
    var_3f0afb874a713f43 = undefined;
    var_b6dbad0ba103d205 = undefined;

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_phantasmal")) {
      var_3f0afb874a713f43 = level.zombie_augments[#"dark_flare_phantasmal"].var_3800717341db17cf ?? 0;
      var_b6dbad0ba103d205 = level.zombie_augments[#"dark_flare_phantasmal"].var_aa38f68d540e49a8 ?? 0;
    }

    while(current_time < self.var_dc58879cfee40e71) {
      self.var_2c57898bedf02d26 = [];
      current_time = utility::function_6f5d2e1f1ff70482(gettime() - start_time);

      if(utility::ent_flag("interrupt_dark_flare")) {
        current_time = self.var_dc58879cfee40e71;
        thread function_e1c18044cb4e9edc();
        break;
      }

      if(self.var_895c433a2b7a4088) {
        current_time = self.var_dc58879cfee40e71;
      }

      if(current_time >= self.var_dc58879cfee40e71) {
        break;
      }

      if(!val::get("weapon")) {
        current_time = self.var_dc58879cfee40e71;
        thread function_e1c18044cb4e9edc();
      }

      playercenter = self gettagorigin("j_head");
      playerforward = anglesToForward(self getplayerangles());
      castend = playercenter + playerforward * self.var_416620a8510f63b4;
      castresult = physics_raycast(playercenter, castend, castcontents, level.players, 0, "physicsquery_closest");

      if(isDefined(castresult)) {
        if(castresult.size != 0) {
          castend = castresult[0]["position"] + playerforward * 0.1;
        }

        var_f70e53b05181e8c6 = level.var_e3465ddef476b330 ?? 0;
        potential_enemies = physics_raycast(playercenter, castend, contents, undefined, var_f70e53b05181e8c6, "physicsquery_all", 0, 1);

        if(!isDefined(potential_enemies)) {
          potential_enemies = [];
        }

        if(isDefined(var_3f0afb874a713f43)) {
          var_340e925940dadbd7 = 15;
          var_e7549e2e9b153575 = var_3f0afb874a713f43 / 2;

          while(var_e7549e2e9b153575 > 0) {
            playerpos = anglesToForward(self getplayerangles() + (0, var_e7549e2e9b153575, 0));
            var_7be42314eba71a90 = playercenter + playerpos * var_b6dbad0ba103d205;
            var_c9f6a1e590c090a6 = physics_raycast(playercenter, var_7be42314eba71a90, contents, undefined, var_f70e53b05181e8c6, "physicsquery_all", 0, 1);
            potential_enemies = arraycombine(potential_enemies, var_c9f6a1e590c090a6);

            if(getdvarint(@ "hash_b3259748a4962ef8", 0)) {
              line(playercenter, var_7be42314eba71a90, potential_enemies.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, int(0.1 / level.framedurationseconds));
            }

            var_e7549e2e9b153575 -= var_340e925940dadbd7;
            waitframe();
          }

          var_c5d5dd7e24be5355 = var_3f0afb874a713f43 / 2 * -1;

          while(var_c5d5dd7e24be5355 < 0) {
            var_be6de2dae62780a7 = anglesToForward(self getplayerangles() + (0, var_c5d5dd7e24be5355, 0));
            var_d28e11556353774 = playercenter + var_be6de2dae62780a7 * var_b6dbad0ba103d205;
            var_24259be5d401cd4a = physics_raycast(playercenter, var_d28e11556353774, contents, undefined, var_f70e53b05181e8c6, "physicsquery_all", 0, 1);
            potential_enemies = arraycombine(potential_enemies, var_24259be5d401cd4a);

            if(getdvarint(@ "hash_b3259748a4962ef8", 0)) {
              line(playercenter, var_d28e11556353774, potential_enemies.size > 0 ? (0, 1, 0) : (1, 0, 0), 1, 1, int(0.1 / level.framedurationseconds));
            }

            var_c5d5dd7e24be5355 += var_340e925940dadbd7;
            waitframe();
          }
        }

        potential_enemies = function_c88e9699f0bd3b61(potential_enemies, playercenter, castend, self.var_3721c1b150f3b38f / 2);

        if(var_9c57542385331991) {
          potential_enemies = function_c88e9699f0bd3b61(potential_enemies, playercenter, castend, self.var_3721c1b150f3b38f / 4);
        }

        if(utility::issharedfuncdefined(#"dark_flare", #"hash_d3bbf1093b70aec7")) {
          self thread[[utility::getsharedfunc(#"dark_flare", #"hash_d3bbf1093b70aec7")]](potential_enemies);
        }

        function_e0d77bc1a18176e9(castend, self.var_3721c1b150f3b38f / 2);
        self.var_c523a7a3c73300bc = function_46f9072493651dc9(self.var_c523a7a3c73300bc);
        function_4b24dfc341ff5baa(potential_enemies);
      }

      self notify(#"hash_26914f545447e08a");

      if(isDefined(level.beamTickThrottle)) {
        throttle::throttle_wait_in_queue(level.beamTickThrottle, self);
      }

      wait 0.1;
    }
  }

  val::reset("dark_flare_revive", "toggle_remote_revive");
}

function function_98b32b6f04e02c53() {
  self endon(#"end_dark_flare");
  str_team = self.team;
  self.var_2c57898bedf02d26 = [];

  while(self.dark_flare_active) {
    var_e71d4811bfa1d660 = undefined;

    foreach(player in self.var_2c57898bedf02d26) {
      if(player.inlaststand) {
        if(!player.beingrevived && isDefined(player.laststandreviveent)) {
          player.beingremoterevived = 1;

          if(!player.var_59bdb583f92af3d1) {
            player.var_59bdb583f92af3d1 = 1;
            val::set("dark_flare_revive", "toggle_remote_revive", 1);
            reviveent = player.laststandreviveent;
            reviveent notify(#"trigger", self);
          }
        }
      }
    }

    var_e71d4811bfa1d660 = undefined;

    foreach(player in level.players) {
      if(player.team != str_team) {
        continue;
      }

      if(!arraycontains(self.var_2c57898bedf02d26, player) && player.var_59bdb583f92af3d1) {
        player.beingremoterevived = undefined;
        player.var_59bdb583f92af3d1 = undefined;
        continue;
      }

      if(arraycontains(self.var_2c57898bedf02d26, player) && player.var_59bdb583f92af3d1) {
        var_e71d4811bfa1d660 = 1;
      }
    }

    if(!var_e71d4811bfa1d660) {
      val::reset("dark_flare_revive", "toggle_remote_revive");
    }

    waitframe();
  }

  foreach(player in level.players) {
    if(player.team != str_team) {
      continue;
    }

    player.beingremoterevived = undefined;
    player.var_59bdb583f92af3d1 = undefined;
  }

  val::reset("dark_flare_revive", "toggle_remote_revive");
}

function function_4b24dfc341ff5baa(potential_enemies) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(isDefined(potential_enemies) && potential_enemies.size != 0) {
    var_716a1d27a49e3861 = [];
    var_8a24917f6d586fa3 = damage_utility::function_cf1c753aefa70ea1(self.team);

    foreach(potential_target in potential_enemies) {
      if(isDefined(potential_target["entity"]) && arraycontains(level.dark_flare.var_28079045bda30435, potential_target["entity"])) {
        if(isDefined(potential_target["entity"].proxy)) {
          if(potential_target["entity"].proxy isscriptableinstance()) {
            potential_target["entity"].proxy scriptabledodamage(10, self, self, potential_target["position"], (0, 0, 0), "MOD_ELEMENTAL_DARK", self.var_42a12fde1d871412);
          }
        } else {
          ent = potential_target["entity"];
          var_bd92b960a5e8dd16 = potential_target["position"] ?? ent.origin;

          if(isai(ent)) {
            round_difficulty = ent zombie_utils::function_4bf8f8029470b1a();
          } else {
            round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
          }

          zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

          if(!isDefined(zombie_base_health)) {
            zombie_base_health = 100;
          }

          n_damage = int(zombie_base_health * self.var_729e55e9507ff20e);

          if(n_damage < self.var_309d3d200b85f4ed) {
            n_damage = self.var_309d3d200b85f4ed;
          }

          ent dodamage(n_damage, var_bd92b960a5e8dd16, self, self, "MOD_ELEMENTAL_DARK", self.var_42a12fde1d871412, undefined, undefined, 1610678272);
        }

        throttle::throttle_wait_in_queue(level.dark_flare.throttle, potential_target["entity"]);
        continue;
      } else if(isDefined(potential_target["entity"]) && arraycontains(var_8a24917f6d586fa3, potential_target["entity"])) {
        ent = potential_target["entity"];
        var_bd92b960a5e8dd16 = potential_target["position"] ?? ent.origin;

        if(isai(ent)) {
          round_difficulty = ent zombie_utils::function_4bf8f8029470b1a();
        } else {
          round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
        }

        zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

        if(!isDefined(zombie_base_health)) {
          zombie_base_health = 100;
        }

        n_damage = int(zombie_base_health * self.var_729e55e9507ff20e);

        if(n_damage < self.var_309d3d200b85f4ed) {
          n_damage = self.var_309d3d200b85f4ed;
        }

        ent dodamage(n_damage, var_bd92b960a5e8dd16, self, self, "MOD_ELEMENTAL_DARK", self.var_42a12fde1d871412, undefined, undefined, 1610678272);
      } else if(isDefined(potential_target["scriptable"]) && arraycontains(level.dark_flare.var_28079045bda30435, potential_target["scriptable"])) {
        if(potential_target["scriptable"] isscriptableinstance() && !arraycontains(var_716a1d27a49e3861, potential_target["scriptable"])) {
          potential_target["scriptable"] scriptabledodamage(10, self, self, potential_target["position"], (0, 0, 0), "MOD_ELEMENTAL_DARK", self.var_42a12fde1d871412);
          var_716a1d27a49e3861[var_716a1d27a49e3861.size] = potential_target["scriptable"];
          throttle::throttle_wait_in_queue(level.dark_flare.throttle, potential_target);
        }

        continue;
      }

      if(isalive(potential_target["entity"]) && potential_target["entity"].team != self.team) {
        zombie = potential_target["entity"];
        zombie val::set("dark_flare_dismember", "allow_dismember", 0);

        if((isagent(zombie) || isPlayer(zombie)) && isalive(zombie) && zombie.team != self.team) {
          if(isalive(zombie) && !arraycontains(self.var_c523a7a3c73300bc, zombie)) {
            self.var_c523a7a3c73300bc[self.var_c523a7a3c73300bc.size] = zombie;
            zombie thread function_67cde07e76fb641f();
          }

          var_bd92b960a5e8dd16 = potential_target["position"] ?? zombie.origin;
          round_difficulty = zombie zombie_utils::function_4bf8f8029470b1a();
          zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

          if(!isDefined(zombie_base_health)) {
            zombie_base_health = 100;
          }

          n_damage = int(zombie_base_health * self.var_729e55e9507ff20e);

          if(isagent(zombie) && n_damage >= zombie.health) {
            zombie.var_e3a2860aa01bf9e9 = 1;
          }

          if(n_damage < self.var_309d3d200b85f4ed) {
            n_damage = self.var_309d3d200b85f4ed;
          }

          zombie dodamage(n_damage, var_bd92b960a5e8dd16, self, self, "MOD_ELEMENTAL_DARK", self.var_42a12fde1d871412, undefined, undefined, 1610678272);
          function_3dbe3fd6f75fbd6a(zombie);

          if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_slowdown")) {
            var_f701773818298fb4 = 1;

            if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
              var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self, zombie);
            }

            if(var_f701773818298fb4 && !zombie.var_2e0de0bbf33095c6) {
              zombie.var_2e0de0bbf33095c6 = 1;
              var_450de6d5cec91203 = level.zombie_augments[#"dark_flare_slowdown"].var_e1b4f0a6fbe716c5 ?? 0;
              zombie effect_slow::slow("dark_flare_slowdown", var_450de6d5cec91203, 2, self, &function_cb9164f240124e13, undefined, "dark");
            }
          }

          throttle::throttle_wait_in_queue(level.dark_flare.throttle, zombie);
        }
      }

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_dark_pact")) {
        if(isPlayer(potential_target["entity"]) && potential_target["entity"] != self && potential_target["entity"].team == self.team) {
          player = potential_target["entity"];
          var_f701773818298fb4 = 1;

          if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
            var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
          }

          if(var_f701773818298fb4) {
            if(!arraycontains(self.var_2c57898bedf02d26, player)) {
              self.var_2c57898bedf02d26[self.var_2c57898bedf02d26.size] = player;
            }

            if(utility::ent_flag("disable_player_heal_items")) {
              return;
            }

            if(!player::isinlaststand(player)) {
              if(!isDefined(self.var_f0f37c5c0e8dc20c)) {
                self.var_f0f37c5c0e8dc20c = 0;
              }

              player thread function_107233ea77c5384a(2);
              var_29f18b0ab91f918e = player.health + self.var_f0f37c5c0e8dc20c;
              player.health = int(clamp(var_29f18b0ab91f918e, player.health, player.maxhealth));
            }
          }
        }
      }
    }
  }
}

function function_3dbe3fd6f75fbd6a(zombie) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_shadow_burn")) {
    var_61555e416c3dcb64 = level.zombie_augments[#"dark_flare_shadow_burn"].var_2f8134201309c201 ?? 0;
    var_40d4da2c4f941beb = level.zombie_augments[#"dark_flare_shadow_burn"].var_7335bcf1eba6e077 ?? 0;
    round_difficulty = zombie zombie_utils::function_4bf8f8029470b1a();
    var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

    if(isDefined(zombie.aicategory)) {
      switch (zombie.aicategory) {
        case #"hash_8c089e813083e510":
          var_85776d0e9f6d9b35 = int(var_1a1c333cb875e7e1 * var_61555e416c3dcb64);
          zombie effect_burn::burn(var_40d4da2c4f941beb, var_85776d0e9f6d9b35, 1, self, undefined, undefined, undefined, "shadow", undefined, self.super.weaponobj, 1);
          break;
        case #"hash_7b0e2f2ed84f34":
          var_85776d0e9f6d9b35 = int(var_1a1c333cb875e7e1 * var_61555e416c3dcb64);
          zombie effect_burn::burn(var_40d4da2c4f941beb, var_85776d0e9f6d9b35, 1, self, undefined, undefined, undefined, "shadow", undefined, self.super.weaponobj, 1);
          break;
        default:
          break;
      }
    }
  }
}

function function_d4fc6dc5e373892d(var_ed562dd778a34806) {
  level endon(#"game_ended");
  callback::add(#"player_disconnect", &function_dfdb9f8a54eb919d, var_ed562dd778a34806);
  self.dark_flare_active = 1;
  castcontents = trace::create_contents(0, 1, 1, 0, 1, 0);
  var_1a8e86b2afb6be4f = trace::create_contents(1, 0, 0, 0, 0, 0);
  level.beamTickThrottle = throttle::throttle_initialize("beamTickThrottle", 1, utility::function_6f5d2e1f1ff70482(100));
  start_time = gettime();
  current_time = 0;
  self.var_c523a7a3c73300bc = [];
  var_160c398d937255b4 = level.zombie_augments[#"dark_flare_shadow_ball"].var_281f88c80c8d9819 ?? 0;
  var_b89737961560d863 = level.zombie_augments[#"dark_flare_shadow_ball"].var_12f836e3de4128b0 ?? 0;
  var_9747cc44136d9032 = level.zombie_augments[#"dark_flare_shadow_ball"].var_ca50ce23ee0c7d5a ?? 0;
  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_trigger", "physicscontents_missileclip"]);
  var_9c57542385331991 = undefined;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_big_beam")) {
    var_9c57542385331991 = 1;
    var_160c398d937255b4 += var_160c398d937255b4 * (level.zombie_augments[#"dark_flare_big_beam"].var_2b9583cab7dd0cb5 ?? 0);
  }

  while(current_time < self.var_dc58879cfee40e71) {
    self.var_2c57898bedf02d26 = [];
    current_time = utility::function_6f5d2e1f1ff70482(gettime() - start_time);

    if(isDefined(var_ed562dd778a34806)) {
      potential_enemies = undefined;
      potential_enemies = physics_querypoint(var_ed562dd778a34806.origin, var_160c398d937255b4, contents, undefined, "physicsquery_all");
      var_1e94abfb26054955 = physics_querypoint(var_ed562dd778a34806.origin, 5, trace::create_default_contents(1), undefined, "physicsquery_all");

      if(utility::issharedfuncdefined(#"dark_flare", #"hash_d3bbf1093b70aec7")) {
        self thread[[utility::getsharedfunc(#"dark_flare", #"hash_d3bbf1093b70aec7")]](potential_enemies);
      }

      function_e0d77bc1a18176e9(var_ed562dd778a34806.origin, var_160c398d937255b4);

      if(var_1e94abfb26054955.size > 0) {
        break;
      }

      self.var_c523a7a3c73300bc = function_46f9072493651dc9(self.var_c523a7a3c73300bc);
      function_4b24dfc341ff5baa(potential_enemies);
    }

    if(isDefined(level.beamTickThrottle)) {
      throttle::throttle_wait_in_queue(level.beamTickThrottle, self);
    }

    wait 0.1;
  }

  function_15ff20fb89e48251(var_ed562dd778a34806, var_9747cc44136d9032, var_b89737961560d863, var_9c57542385331991);
  thread function_dfdb9f8a54eb919d(undefined, var_ed562dd778a34806);
}

function function_dfdb9f8a54eb919d(sparams, var_ed562dd778a34806) {
  if(isDefined(self)) {
    callback::remove(#"player_disconnect", &function_dfdb9f8a54eb919d);
    arrayremove(self.var_aa6eb7083ba75f0b, var_ed562dd778a34806);
  }

  if(!var_ed562dd778a34806) {
    return;
  }

  var_ed562dd778a34806 utility::function_7c10ea82c1e305b8("particle", "off");
  var_ed562dd778a34806 delete();
}

function function_15ff20fb89e48251(var_ed562dd778a34806, var_160c398d937255b4, var_b89737961560d863, var_59add3ef312bb86e) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!var_ed562dd778a34806) {
    return;
  }

  var_ed562dd778a34806 endon(#"death");
  var_b7726227f42cbb57 = level.streakglobals.streakbundles["rcxd"];
  n_radius = var_160c398d937255b4;
  var_b89737961560d863 = var_b89737961560d863;

  if(var_59add3ef312bb86e) {
    var_ed562dd778a34806 utility::function_7c10ea82c1e305b8("aether_pulse", "on_big");
  } else {
    var_ed562dd778a34806 utility::function_7c10ea82c1e305b8("aether_pulse", "on");
  }

  a_zombies = getaiarrayinradius(var_ed562dd778a34806.origin, n_radius);

  foreach(zombie in a_zombies) {
    if(isalive(zombie) && !arraycontains(self.var_c523a7a3c73300bc, zombie)) {
      self.var_c523a7a3c73300bc[self.var_c523a7a3c73300bc.size] = zombie;
    }

    if(isai(zombie) && isalive(zombie) && zombie.team != self.team) {
      var_bd92b960a5e8dd16 = zombie.origin;
      round_difficulty = zombie zombie_utils::function_4bf8f8029470b1a();
      zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

      if(!isDefined(zombie_base_health)) {
        zombie_base_health = 100;
      }

      n_damage = int(zombie_base_health * var_b89737961560d863);

      if(n_damage >= zombie.health) {
        zombie.var_e3a2860aa01bf9e9 = 1;
      }

      var_471b16bf43cda71a = !zombie zombie_traverse::is_traversing();
      var_24ed309d808c077a = zombie getcorpseentity();

      if(var_471b16bf43cda71a && isDefined(var_24ed309d808c077a)) {
        var_24ed309d808c077a thread function_9621e4c1336f9037(var_ed562dd778a34806);
      }

      if(n_damage < self.var_578d71b7c00fc4ba) {
        n_damage = self.var_578d71b7c00fc4ba;
      }

      zombie dodamage(n_damage, var_bd92b960a5e8dd16, self, self, "MOD_ELEMENTAL_DARK", undefined, undefined, undefined, 1073807360);
      function_3dbe3fd6f75fbd6a(zombie);
    }

    corpses = function_955f614470e71cb2(var_ed562dd778a34806.origin, var_160c398d937255b4);

    foreach(corpse in corpses) {
      corpse thread function_9621e4c1336f9037(var_ed562dd778a34806);
    }
  }

  waitframe();
  var_1b77bade8b7ef074 = var_ed562dd778a34806.origin;
  earthquake(0.2, level.streakglobals.streakbundles["rcxd"].var_3b037088c6e733f9 * 0.25, var_1b77bade8b7ef074, n_radius);
  playrumbleonposition("grenade_rumble", var_1b77bade8b7ef074);
  physicsexplosionsphere(var_1b77bade8b7ef074, n_radius, 0, 200, 0);
  self radiusdamage(var_ed562dd778a34806.origin, n_radius, var_b7726227f42cbb57.var_795b7c0589ec54d, var_b7726227f42cbb57.var_771a1c058761a33, self, "MOD_ELEMENTAL_DARK");
  glassradiusdamage(var_ed562dd778a34806.origin, n_radius, 200, 100);
  var_ed562dd778a34806 utility::function_7c10ea82c1e305b8("aether_pulse", "off");
}

function function_9621e4c1336f9037(var_ed562dd778a34806) {
  v_dir = vectorNormalize(self.origin - var_ed562dd778a34806.origin);
  v_launch = v_dir * randomintrange(2200, 2400) + (0, 0, randomintrange(900, 1100));

  if(isDefined(self) && !self isragdoll()) {
    self startragdollfromimpact("torso_lower", v_launch * 1.2);
  }
}

function function_cb9164f240124e13(...) {
  if(isDefined(self)) {
    self.var_2e0de0bbf33095c6 = undefined;
  }
}

function function_e0d77bc1a18176e9(center, radius) {
  if(isDefined(self.ieds) && isvector(center)) {
    foreach(ied in self.ieds) {
      if(isDefined(ied.origin)) {
        if(distance2dsquared(ied.origin, center) < radius * radius) {
          ied thread ied::ied_explode(self);
        }
      }
    }
  }

  if(isDefined(self.c4s)) {
    foreach(c4 in self.c4s) {
      if(isDefined(c4.origin)) {
        if(distance2dsquared(c4.origin, center) < radius * radius) {
          c4 thread c4::c4_explode(self);
        }
      }
    }
  }
}

function function_107233ea77c5384a(duration) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  var_bc848277cbadf6f9 = self.var_14237761a6491554 ?? "super_fx_on";
  utility::function_7c10ea82c1e305b8("healing_aura_fx", var_bc848277cbadf6f9);
  wait duration;
  utility::function_7c10ea82c1e305b8("healing_aura_fx", "super_fx_off");
}

function function_67cde07e76fb641f() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("darkFlareImpact", "vfx_start");

  if(!callback::exists("pre_killed_body_cloned", &function_5da8178bffbab10c)) {
    callback::add("pre_killed_body_cloned", &function_5da8178bffbab10c);
  }

  namespace_659599414270bd0a::function_80623a2279a4d888();

  if(isstartstr(self.subclass, "zombie_base") && !namespace_b76ff2659823e89d::is_crawling()) {
    self function_786bb6aa1b76c7ee("death_dafg_dissolve", 1);
  }

  wait 2;
  utility::function_7c10ea82c1e305b8("darkFlareImpact", "off");

  if(isstartstr(self.subclass, "zombie_base")) {
    self function_786bb6aa1b76c7ee("death_dafg_dissolve", 0);
  }

  namespace_659599414270bd0a::function_341313cbbc642e59();
  callback::remove("pre_killed_body_cloned", &function_5da8178bffbab10c);
}

function private function_5da8178bffbab10c(params) {
  utility::ent_flag_set("dissolve_purple");
  utility::ent_flag_set("dark_aether_bubble");
}

function function_e4cf58e5cd81aa53() {
  if(!player::isinlaststand(self)) {
    self playrumblelooponentity("dark_flare_rumble");
  }

  waitframe();

  if(isalive(self) && !player::isinlaststand(self) && !utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_shadow_ball")) {
    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_big_beam")) {
      utility::function_7c10ea82c1e305b8("dark_flare_fx", "super_fx_big_beam_on");
      return;
    }

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"dark_flare_phantasmal")) {
      utility::function_7c10ea82c1e305b8("dark_flare_fx", "super_fx_phantasmal_on");
      return;
    }

    utility::function_7c10ea82c1e305b8("dark_flare_fx", "super_fx_on");
  }
}

function function_71b99a1e5ad49a16() {
  if(!isDefined(self.var_dc58879cfee40e71)) {
    return;
  }

  self endon(#"death_or_disconnect");
  self notify(#"applyfovpresentation");
  self endon(#"applyfovpresentation");
  self lerpfovbypreset("zombiedefault");
  utility::waittill_any_timeout_no_endon_death(self.var_dc58879cfee40e71, "super_use_finished", "end_dark_flare");
  self lerpfovbypreset("default_2seconds");
  self playlocalsound("deadsilence_end");
}

function function_a77d049ba5227e1f() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self stoprumble("dark_flare_rumble");
  self playSound("eqp_fug_aethershroud_deactivate");
  self stoploopsound("eqp_fug_aethershroud_loop");
  utility::function_7c10ea82c1e305b8("dark_flare_fx", "super_fx_off");
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "dark_flare", sweapon);
  }

  victim.var_14d3b0ff6745363c = 1;
  params = {
    #var_321aa5867f9b207a: 1, #stats: "kills", #ref: "super_dark_flare", #field_upgrade: "dark_flare", #victim: victim, #player: self
  };
  callback::callback("on_field_upgrade_kill_track", params);

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["dark_flare"]) && self.rapidkill_data["dark_flare"].rapidkill_count == 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_beamed");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_beamed");
      }

      self.var_45b23a9c47825133 = 1;
    }
  }
}

function function_3b554181b86df63c(object) {
  if(!isDefined(object) || !(isent(object) || object isscriptableinstance())) {
    assertmsg("<dev string:xb8>");
    return;
  }

  if(!isDefined(level.dark_flare) || arraycontains(level.dark_flare.var_28079045bda30435, object)) {
    return;
  }

  object thread function_1147131c6e5afd4b();
  level.dark_flare.var_28079045bda30435[level.dark_flare.var_28079045bda30435.size] = object;
}

function function_98e315ce70ff7faf(object) {
  if(!isDefined(object) || !(isent(object) || object isscriptableinstance())) {
    assertmsg("<dev string:xfb>");
    return;
  }

  if(!isDefined(level.dark_flare) || !arraycontains(level.dark_flare.var_28079045bda30435, object)) {
    return;
  }

  level.dark_flare.var_28079045bda30435 = arrayremove(level.dark_flare.var_28079045bda30435, object);
}

function private function_1147131c6e5afd4b() {
  level endon(#"zm_game_over");
  self endon(#"hash_a0748263cdec9bf7");
  self waittill(#"death");
  level.dark_flare.var_28079045bda30435 = arrayremove(level.dark_flare.var_28079045bda30435, self);
  self notify(#"hash_a0748263cdec9bf7");
}

function private function_f6af973ecf59c35b(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body) && self.var_e3a2860aa01bf9e9) {
    wait 6;

    if(isDefined(body)) {
      body delete();
    }
  }
}