/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\field_upgrades\field_upgrades_wiley_fox.gsc
*************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_2b51dca51198db31;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vortex;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_b32960bc5245468d;

function private autoexec __init__system__() {
  system::register(#"wiley_fox", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_wiley_fox");

  if(!isDefined(superbundle)) {
    return;
  }

  level.wiley_fox = {};
  level._effect["vfx_t10_gameplay_zm_weapons_fld_dark_flare_shadow_ball_explo_sm"] = loadfxasset("vfx_t10_gameplay_zm_weapons_fld_dark_flare_shadow_ball_explo_sm");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_zmb_imp"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_zmb_imp");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_trail"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_trail");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_explo"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_explo");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_tornado_disperse"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_tornado_disperse");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_despawn"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_despawn");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_flashover_ground_ch01"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_flashover_ground_ch01");
  level._effect["vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_circle_base_ground_ch01"] = loadfxasset("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_circle_base_ground_ch01");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_wiley_fox", &function_6354bce437d8ab6d, &function_40d5ebe77f23d304, &function_d05151962cab8668, &function_9b8c221e82091f98, undefined, &function_6354bce437d8ab6d);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x49>");
  devgui::add_devgui_command("<dev string:x74>", "<dev string:x86>");
  devgui::function_77df7fe7dd273e10();

  sweapon = function_cd9c9a91097d6b7a();

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0) && isweapon(sweapon) && !isnullweapon(sweapon)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", sweapon.basename, &on_killed_medal);
  }

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    if(isDefined(level.var_926e98bf69477553["super_wiley_fox"])) {
      var_dc4d8099c2ede0a1 = level.var_926e98bf69477553["super_wiley_fox"].offhandweapon;

      if(isDefined(var_dc4d8099c2ede0a1)) {
        utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", var_dc4d8099c2ede0a1, &function_46b4c3e05957a762);
      }

      var_8ac0f54f118c9b95 = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_56671611da19f6ab ?? % "sat_molotov_zm_wileyfox";

      if(isweapon(var_8ac0f54f118c9b95) && !isnullweapon(var_8ac0f54f118c9b95)) {
        utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", var_8ac0f54f118c9b95, &function_46b4c3e05957a762);
      }
    }
  }

  level.wiley_fox.throttle = throttle::throttle_initialize("super_wiley_fox", 2);
  level.wiley_fox.objweapon = sweapon;

  if(!isDefined(level.wiley_fox.var_28079045bda30435)) {
    level.wiley_fox.var_28079045bda30435 = [];
  }
}

function function_8d49fd253faf38ee() {
  foreach(player in level.players) {
    if(player utility::ent_flag("wiley_fox_active")) {
      player function_9b8c221e82091f98();
    }
  }
}

function private on_zombie_ai_damaged(params) {}

function function_6354bce437d8ab6d() {
  self.var_8276a20b2d5e847e = spawnStruct();

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_66e8d8875f75b089")) {
    self.var_8276a20b2d5e847e.var_9858eaa00ccbd55a = 1;
    self.var_8276a20b2d5e847e.var_a4cd0ad384b34830 = level.zombie_augments[#"hash_66e8d8875f75b089"].var_c96a95fc32528ba5 ?? 24;
    self.var_8276a20b2d5e847e.var_5a3a29e74b125cda = level.zombie_augments[#"hash_66e8d8875f75b089"].var_b8383cbda7e9ef57 ?? 100;
    self.var_8276a20b2d5e847e.var_98f880cbf937d77b = level.zombie_augments[#"hash_66e8d8875f75b089"].var_f25dde19f82fbbe6 ?? 0.4;
    self.var_8276a20b2d5e847e.var_8de6eb284f40b76 = level.zombie_augments[#"hash_66e8d8875f75b089"].var_c57e3f1953efc03f ?? 90;
    self.var_8276a20b2d5e847e.var_37914a9a64771e98 = level.zombie_augments[#"hash_66e8d8875f75b089"].var_f0c7caf77e2ecf5 ?? 48;
    self.var_8276a20b2d5e847e.var_a09797892d8b3f01 = level.zombie_augments[#"hash_66e8d8875f75b089"].var_efe62fef6b7026a7 ?? 0.4;
    self.var_8276a20b2d5e847e.var_c332123c5efa9fb4 = level.zombie_augments[#"hash_66e8d8875f75b089"].var_15d2612db67a94dc ?? 48;
    self.var_8276a20b2d5e847e.var_14ebcef9c3a6ee7f = level.zombie_augments[#"hash_66e8d8875f75b089"].var_2971043f17d215a5 ?? 0.5;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_c97efd0e58f4ea00")) {
    self.var_8276a20b2d5e847e.var_b9de534c4a81bff0 = 1;
    self.var_8276a20b2d5e847e.var_423820613d22be44 = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_558cd18214a44390 ?? 0.2;
    self.var_8276a20b2d5e847e.var_6379ae92bc2440d7 = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_54ede2ee93d7a3 ?? 32;
    self.var_8276a20b2d5e847e.var_88c04b3deb711ebd = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_8d4215a13189f49 ?? 3;
    self.var_8276a20b2d5e847e.var_332c841f44578cc2 = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_213cf9bf1ba9d63e ?? 5;
    self.var_8276a20b2d5e847e.var_4617b44113056db = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_7de33b87995abe17 ?? 2;
    self.var_8276a20b2d5e847e.var_38ed291b29c47875 = level.zombie_augments[#"hash_c97efd0e58f4ea00"].var_56671611da19f6ab ?? % "sat_molotov_zm_wileyfox";
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"wiley_fox_fireball")) {
    self.var_8276a20b2d5e847e.var_998ab702194eb902 = 1;
    self.var_8276a20b2d5e847e.var_8ba032eda7c0ca98 = level.zombie_augments[#"wiley_fox_fireball"].var_64f4cfdade7b61ff ?? 1;
    self.var_8276a20b2d5e847e.var_a45f31c890e87fd3 = level.zombie_augments[#"wiley_fox_fireball"].var_2156771241445406 ?? 0.5;
    self.var_8276a20b2d5e847e.var_c2ab0dabfa281aab = level.zombie_augments[#"wiley_fox_fireball"].var_de1de3409eb1b39e ?? 0.5;
    self.var_8276a20b2d5e847e.var_3b420d727c88bd3d = level.zombie_augments[#"wiley_fox_fireball"].var_ed968622dc45b2ad ?? 2000;
    self.var_8276a20b2d5e847e.var_b7935f50fe74633e = level.zombie_augments[#"wiley_fox_fireball"].var_87d11b3b87126b4e ?? 5;
    self.var_8276a20b2d5e847e.var_56b6c4678abac269 = level.zombie_augments[#"wiley_fox_fireball"].var_435fe595d1117a3f ?? 0.5;
    self.var_8276a20b2d5e847e.var_c2025becb5e2262a = level.zombie_augments[#"wiley_fox_fireball"].var_61b66704783b8482 ?? 0.5;
    self.var_8276a20b2d5e847e.var_d8ab7b3f6eb71829 = level.zombie_augments[#"wiley_fox_fireball"].var_34753bf4907a539 ?? 0.5;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_455b98fe7e7910f4")) {
    self.var_8276a20b2d5e847e.var_1b95ac07ee37aaa9 = 1;
    self.var_8276a20b2d5e847e.var_7f908ed6ed960a65 = level.zombie_augments[#"hash_455b98fe7e7910f4"].var_b78307be95f9eb79 ?? 256;
    self.var_8276a20b2d5e847e.var_781ed3a5defb1d6 = level.zombie_augments[#"hash_455b98fe7e7910f4"].var_2aad6127ec1dc19a ?? 0.75;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_be655207918a256e")) {
    base_duration = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", #"usetime");

    if(!isDefined(base_duration)) {
      base_duration = 8;
    }

    self.var_87e9b1896b9a4e5f = base_duration;
    var_521b304cf59ee58b = level.zombie_augments[#"hash_be655207918a256e"].var_68f58cf538cabf53 ?? 1;
    self.super.staticdata.usetime = base_duration * (1 + var_521b304cf59ee58b);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_e9bfe9dd5307f242")) {
    var_e7f8e4a0b3394ae0 = level.zombie_augments[#"hash_e9bfe9dd5307f242"].var_cf32f87b6ca8bdf1 ?? 0;
    self.var_8276a20b2d5e847e.var_829b9657c07fb14a = 1;
    self.var_8276a20b2d5e847e.var_e7f8e4a0b3394ae0 = var_e7f8e4a0b3394ae0;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_7b5926dde5d16ccc")) {
    self.var_8276a20b2d5e847e.var_b201a05210ce396f = level.zombie_augments[#"hash_7b5926dde5d16ccc"].var_27ea3d17d5fe2352 ?? 0.4;
    self.var_8276a20b2d5e847e.var_7e3a77604eaa1c50 = level.zombie_augments[#"hash_7b5926dde5d16ccc"].var_7ee1e0905576fd31 ?? 90;
    self.var_8276a20b2d5e847e.var_a22df49682088cc9 = level.zombie_augments[#"hash_7b5926dde5d16ccc"].var_c11032716f4d7bf4 ?? 0.2;
    self.var_8276a20b2d5e847e.var_fdbd6f4aab55499e = level.zombie_augments[#"hash_7b5926dde5d16ccc"].var_cee3b7875e449aa7 ?? 120;
    self.var_8276a20b2d5e847e.var_49668c5a2d9216d0 = 1;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_5b4d5cee2921fe4c")) {
    self.var_8276a20b2d5e847e.var_c5ff28c44013ef20 = level.zombie_augments[#"hash_5b4d5cee2921fe4c"].var_3426f8fca4a2779 ?? 0.25;
    self.var_8276a20b2d5e847e.var_183442260d21f100 = 1;
  }
}

function function_40d5ebe77f23d304() {
  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }
}

function function_d05151962cab8668() {
  if(isDefined(level.var_926e98bf69477553["super_wiley_fox"])) {
    var_dc4d8099c2ede0a1 = level.var_926e98bf69477553["super_wiley_fox"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_dc4d8099c2ede0a1, "super_wiley_fox");

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        self setscriptablepartstate("wand_fx", "wand_on_wiley_fox", 0);
      }

      if(!callback::exists(#"hash_9741c7ee14b21924", &function_f0f22a45d80ed336)) {
        callback::add(#"hash_9741c7ee14b21924", &function_f0f22a45d80ed336);
      }

      n_radius = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxRadius");
      utility::function_7c10ea82c1e305b8("wiley_fox_fx", "super_fx_on");
      thread wiley_fox_active(n_radius);
      return true;
    }
  }

  return false;
}

function function_9b8c221e82091f98(fromdeath, attacker) {
  if(isDefined(self.var_e5996377e9a13e32["wiley_fox_speed_boost" + self.name])) {
    weapons::function_986fc44dada307f4("wiley_fox_speed_boost" + self.name);
    weapons::updatemovespeedscale();
  }

  callback::remove(#"hash_9741c7ee14b21924", &function_f0f22a45d80ed336);
  level callback::remove(#"on_ai_killed", &on_ai_killed);
  callback::callback("field_upgrade_ended", {
    #ref: "super_wiley_fox"});
  utility::ent_flag_clear("field_upgrade_in_use");
  utility::ent_flag_clear("wiley_fox_active");
  utility::function_7c10ea82c1e305b8("wiley_fox_fx", "super_fx_off");
  self.var_8276a20b2d5e847e.active = undefined;
  return false;
}

function wiley_fox_active(n_radius) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  utility::ent_flag_init("field_upgrade_in_use");
  utility::ent_flag_set("field_upgrade_in_use");
  utility::ent_flag_init("wiley_fox_active");
  utility::ent_flag_set("wiley_fox_active");
  self.var_8276a20b2d5e847e.active = 1;
  var_a6ea8227757b50fa = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxSpeedMultiplier");
  var_d0bfd70dfec99a64 = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxTickRate");
  var_dc58879cfee40e71 = self.super.staticdata.usetime;

  if(!isDefined(var_dc58879cfee40e71)) {
    var_dc58879cfee40e71 = 15;
  }

  if(self.var_8276a20b2d5e847e.var_829b9657c07fb14a) {
    function_563cf424de73f1c8(n_radius);
  }

  if(self.var_8276a20b2d5e847e.var_183442260d21f100) {
    var_a6ea8227757b50fa = self.var_8276a20b2d5e847e.var_c5ff28c44013ef20;
  }

  if(self.var_8276a20b2d5e847e.var_998ab702194eb902) {
    thread function_70253ab895f9a659();
  }

  thread function_aa77f557a77da3a1(var_dc58879cfee40e71);
  weapons::function_4512b7715789e4cf("wiley_fox_speed_boost" + self.name, 1 + var_a6ea8227757b50fa);
  weapons::updatemovespeedscale();

  if(self.var_8276a20b2d5e847e.var_9858eaa00ccbd55a) {
    thread function_b91a66839de48311(var_dc58879cfee40e71);
  }

  if(self.var_8276a20b2d5e847e.var_b9de534c4a81bff0) {
    thread function_d7e680878fc01ca7();
  }

  level callback::add(#"on_ai_killed", &on_ai_killed);
  var_ad7589628db392e6 = 2;

  while(var_dc58879cfee40e71 > 0 && self.var_8276a20b2d5e847e.active) {
    var_ad7589628db392e6++;
    vel = self getvelocity();

    if(self.var_8276a20b2d5e847e.var_1b95ac07ee37aaa9 && var_ad7589628db392e6 % 3 == 0) {
      self playsoundonmovingent(#"hash_d0421fb104afa16d");
      playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_flashover_ground_ch01"), self gettagorigin("tag_origin") + vel / 4);
      function_47c664b6c01e712c(self.var_8276a20b2d5e847e.var_7f908ed6ed960a65, 1);
      function_e0e077f2371c96e1(self.var_8276a20b2d5e847e.var_7f908ed6ed960a65);
    } else {
      self playsoundonmovingent(#"hash_d0421fb104afa16d");
      playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_circle_base_ground_ch01"), self gettagorigin("tag_origin") + vel / 4);
      function_47c664b6c01e712c(n_radius);
      function_e0e077f2371c96e1(n_radius);
    }

    var_dc58879cfee40e71 -= var_d0bfd70dfec99a64;
    wait var_d0bfd70dfec99a64;
    waitframe();
  }

  self.var_1248666fa5037807 = undefined;
  self.var_8276a20b2d5e847e.active = undefined;
}

function function_f0f22a45d80ed336(params) {
  self.var_8276a20b2d5e847e.active = undefined;

  if(isDefined(self.super.usepercent)) {
    self.super.usepercent = 0;
  }
}

function function_2687893e2771d45d(var_7e6a438028219bb1) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(self.var_8276a20b2d5e847e.active) {
    forward_offset = self.var_8276a20b2d5e847e.var_d8ab7b3f6eb71829 ?? 30;
    up_offset = self.var_8276a20b2d5e847e.var_56b6c4678abac269 ?? 10;
    horizontal_offset = self.var_8276a20b2d5e847e.var_c2025becb5e2262a ?? 10;
    var_65dfbc242c74d4aa = vectorNormalize(anglesToForward(self getplayerangles())) * forward_offset;
    var_bad2947d64cf89f0 = vectorNormalize(anglestoup(self getplayerangles())) * up_offset;

    if(horizontal_offset < 0) {
      var_8dfc72cbe16e3d39 = vectorNormalize(anglestoleft(self getplayerangles())) * abs(horizontal_offset);
    } else {
      var_8dfc72cbe16e3d39 = vectorNormalize(anglestoright(self getplayerangles())) * horizontal_offset;
    }

    target_pos = self getEye() + var_65dfbc242c74d4aa + var_bad2947d64cf89f0 + var_8dfc72cbe16e3d39;

    if(isDefined(var_7e6a438028219bb1)) {
      var_7e6a438028219bb1.origin = target_pos;
      var_7e6a438028219bb1.angles = self getplayerangles();
    } else {
      break;
    }

    waitframe();
  }
}

function function_70253ab895f9a659() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_7e6a438028219bb1 = content_manager::spawn_script_model(self, "tag_origin_wiley_fox_fireball", 0, 1);
  thread function_2687893e2771d45d(var_7e6a438028219bb1);
  var_7e6a438028219bb1 utility::function_7c10ea82c1e305b8("particle", "particle");
  fire_rate = self.var_8276a20b2d5e847e.var_c2ab0dabfa281aab ?? 0.5;

  while(self.var_8276a20b2d5e847e.active) {
    self.var_30c79d03889fb04d = 0;
    self.var_30c79d03889fb04d = self attackButtonPressed();

    if(self.var_30c79d03889fb04d) {
      thread function_ea94f089dea743aa(var_7e6a438028219bb1);
      wait fire_rate;
    }

    waitframe();
  }

  var_7e6a438028219bb1 utility::function_7c10ea82c1e305b8("particle", "off");
  playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_despawn"), var_7e6a438028219bb1.origin);
  var_7e6a438028219bb1 delete();
}

function function_ea94f089dea743aa(var_7e6a438028219bb1) {
  speed_scale = self.var_8276a20b2d5e847e.var_8ba032eda7c0ca98 ?? 1;
  dist = self.var_8276a20b2d5e847e.var_3b420d727c88bd3d ?? 2000;
  vel = dist / speed_scale;
  var_8a6257e1202abdb8 = function_9e4c92b84cbd01d1(dist);
  targetdir = vectorNormalize(var_8a6257e1202abdb8 - var_7e6a438028219bb1.origin);
  startpos = var_7e6a438028219bb1.origin;

  if(distance(startpos, var_8a6257e1202abdb8) < 30) {
    var_abd58754455d819c = content_manager::spawn_script_model(self, "tag_origin_wiley_fox_fireball", 0, 1);
    var_abd58754455d819c.origin = var_8a6257e1202abdb8;
    thread function_44e3dcbcd1d7fad3(var_abd58754455d819c);
    return;
  }

  endpos = startpos + targetdir * dist;
  var_a7b1b0fe9f435c46 = distance(startpos, endpos);
  var_25649f6f94b19043 = var_a7b1b0fe9f435c46 / vel;
  var_abd58754455d819c = magicgrenademanual("wiley_fox_fireball", var_7e6a438028219bb1.origin, targetdir * vel, 10, self);
  var_abd58754455d819c.dest = endpos;
  thread function_8ea42e9bbe34f10(var_abd58754455d819c, var_25649f6f94b19043);
}

function function_8ea42e9bbe34f10(Fireball, duration) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  radius = self.var_8276a20b2d5e847e.var_b7935f50fe74633e ?? 5;
  start_time = gettime();
  current_time = 0;
  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_trigger"]);

  while(current_time < duration) {
    current_time = utility::function_6f5d2e1f1ff70482(gettime() - start_time);

    if(isDefined(Fireball)) {
      potential_enemies = undefined;
      potential_enemies = physics_querypoint(Fireball.origin, radius, contents, undefined, "physicsquery_all");
      var_21ede1a2688a75fc = function_579ee49cd053b069(Fireball, potential_enemies);

      if(var_21ede1a2688a75fc) {
        break;
      }
    }

    waitframe();
  }

  function_e0e077f2371c96e1(radius);

  if(Fireball) {
    Fireball utility::function_7c10ea82c1e305b8("particle", "off");
    Fireball delete();
  }
}

function function_44e3dcbcd1d7fad3(Fireball) {
  Fireball playSound("eqp_fug_wf_fireball_shoot");
  radius = self.var_8276a20b2d5e847e.var_b7935f50fe74633e ?? 5;
  contents = physics_createcontents(["physicscontents_characterproxy", "physicscontents_trigger"]);
  potential_enemies = undefined;
  potential_enemies = physics_querypoint(Fireball.origin, radius, contents, undefined, "physicsquery_all");
  function_579ee49cd053b069(Fireball, potential_enemies);
  playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_ball_explo"), Fireball.origin);
  Fireball utility::function_7c10ea82c1e305b8("particle", "off");
  waitframe();
  Fireball delete();
}

function function_579ee49cd053b069(Fireball, potential_enemies) {
  if(isDefined(potential_enemies) && potential_enemies.size != 0) {
    var_3c7315680ee6e243 = self.var_8276a20b2d5e847e.var_a45f31c890e87fd3 ?? 0.5;

    foreach(potential_target in potential_enemies) {
      if(isalive(potential_target["entity"]) && potential_target["entity"].team != self.team) {
        zombie = potential_target["entity"];

        if((isagent(zombie) || isPlayer(zombie)) && isalive(zombie) && zombie.team != self.team) {
          round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
          zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

          if(!isDefined(zombie_base_health)) {
            zombie_base_health = 100;
          }

          n_damage = int(zombie_base_health * var_3c7315680ee6e243);
          sweapon = function_cd9c9a91097d6b7a();
          zombie dodamage(n_damage, Fireball.origin, self, self, "MOD_ELEMENTAL_FIRE", sweapon, undefined, undefined, 1610678272);
          zombie function_98437b644c347a29();
          return 1;
        }
      }
    }
  }
}

function function_9e4c92b84cbd01d1(range) {
  startpos = self getEye();
  endpos = startpos + anglesToForward(self getplayerangles()) * range;
  contents = trace::create_contents(1, 1, 1, 1, 1, 1);
  ignorelist = [];
  hit = physics_raycast(startpos, endpos, contents, ignorelist, 0, "physicsquery_closest");

  if(isDefined(hit[0]["position"])) {
    return hit[0]["position"];
  }

  return endpos;
}

function function_d7e680878fc01ca7() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.var_8276a20b2d5e847e.var_1751051e9b391024 = [];

  while(self.var_8276a20b2d5e847e.active) {
    var_a67d207532dfb1ca = self.var_8276a20b2d5e847e.var_332c841f44578cc2;
    var_ded67bbe2bb04e5d = self.var_8276a20b2d5e847e.var_423820613d22be44;
    var_e8f739cd277d7116 = 1;

    if(self.var_8276a20b2d5e847e.var_1751051e9b391024.size < self.var_8276a20b2d5e847e.var_88c04b3deb711ebd) {
      round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
      zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

      if(!isDefined(zombie_base_health)) {
        zombie_base_health = 100;
      }

      damage = int(zombie_base_health * var_ded67bbe2bb04e5d);
      var_b7b609abde6844aa = self getcentroid();
      var_b7b609abde6844aa = utility::groundpos(var_b7b609abde6844aa);
      var_a2ed83ab36ec43c8 = spawn("script_model", var_b7b609abde6844aa);
      var_a2ed83ab36ec43c8.owner = self;
      var_a2ed83ab36ec43c8.weapon_name = function_cd9c9a91097d6b7a().basename;
      var_a2ed83ab36ec43c8.prevent_knockdown = 1;
      var_a2ed83ab36ec43c8.var_d7594a5edcf54e30 = &function_d7594a5edcf54e30;
      burnbundle = spawnStruct();

      if(burnbundle) {
        if(!isDefined(level.var_4ed2b0d51126a35d)) {
          level.var_4ed2b0d51126a35d = makeweapon(self.var_8276a20b2d5e847e.var_38ed291b29c47875);
        }

        if(isDefined(level.var_4ed2b0d51126a35d)) {
          burnbundle.useweapon = level.var_4ed2b0d51126a35d;
        }

        burnbundle.var_35807474702938c6 = 1;
        burnbundle.var_c3f25b11c2247a29 = damage;
        burnbundle.var_78880e1476d45684 = damage;
        burnbundle.var_7ceb375188b38c13 = damage;
        burnbundle.var_b4261d601af6a28a = var_a67d207532dfb1ca;
        burnbundle.var_797382a688d68a64 = var_a67d207532dfb1ca;
        burnbundle.var_29dd3c8b7a515774 = var_e8f739cd277d7116;
        burnbundle.var_13727c7357581d8d = 0;
        burnbundle.var_61041a515545d346 = "_wfox";
        var_a2ed83ab36ec43c8.var_5b038f631de3ad97 = burnbundle;
        var_a2ed83ab36ec43c8.blueprintdefindex = 0;
        self.var_8276a20b2d5e847e.var_1751051e9b391024[self.var_8276a20b2d5e847e.var_1751051e9b391024.size] = var_a2ed83ab36ec43c8;
        thread molotov::molotov_simulate_impact(var_a2ed83ab36ec43c8, var_b7b609abde6844aa, (0, 0, 1), undefined, (0, 0, 100), gettime(), "wiley_fox_free_radical_pool");
        thread function_aacdf0073bcc007a(var_a2ed83ab36ec43c8, var_a67d207532dfb1ca);
      }
    }

    wait self.var_8276a20b2d5e847e.var_4617b44113056db;
  }
}

function function_aacdf0073bcc007a(var_a2ed83ab36ec43c8, var_a67d207532dfb1ca) {
  wait var_a67d207532dfb1ca;

  if(isDefined(var_a2ed83ab36ec43c8)) {
    if(isDefined(self.var_8276a20b2d5e847e.var_1751051e9b391024)) {
      self.var_8276a20b2d5e847e.var_1751051e9b391024 = arrayremove(self.var_8276a20b2d5e847e.var_1751051e9b391024, var_a2ed83ab36ec43c8);
    }

    var_a2ed83ab36ec43c8 delete();
  }
}

function function_d7594a5edcf54e30() {}

function function_b91a66839de48311(var_dc58879cfee40e71) {
  var_1f1ae1d34ed4ddc2 = content_manager::spawn_script_model(self, "tag_origin", 0, 1);
  var_1f1ae1d34ed4ddc2.var_b00e16429a04e3be = content_manager::spawn_script_model(self, "tag_origin_firestorm", 0, 1);
  angle = self getplayerangles();
  var_65dfbc242c74d4aa = vectorNormalize(anglesToForward((0, angle[1], angle[2]))) * self.var_8276a20b2d5e847e.var_a4cd0ad384b34830;
  start_pos = self gettagorigin("j_head") + var_65dfbc242c74d4aa;
  total_dist = self.var_8276a20b2d5e847e.var_5a3a29e74b125cda;
  var_1f1ae1d34ed4ddc2.var_b00e16429a04e3be utility::function_7c10ea82c1e305b8("particle", "particle");
  start_pos = getclosestpointonnavmesh(start_pos);
  thread function_c255dac6ddfee73c(var_1f1ae1d34ed4ddc2, start_pos, vectorNormalize(anglesToForward(self getplayerangles())), total_dist, var_dc58879cfee40e71);
  var_be3ddb862deb0056 = spawnStruct();
  var_be3ddb862deb0056.var_acefecea26e4c38d = var_1f1ae1d34ed4ddc2.var_b00e16429a04e3be.origin;
  var_be3ddb862deb0056.var_d2dd063ccc9340a7 = 24;
  var_be3ddb862deb0056.team = self.team;
  var_be3ddb862deb0056.var_1584d560f0aac804 = self.var_8276a20b2d5e847e.var_8de6eb284f40b76;
  var_be3ddb862deb0056.var_1463ab6a4d79a773 = [];
  var_be3ddb862deb0056.active = 1;
  var_be3ddb862deb0056.var_e84057597fe120ad = self.var_8276a20b2d5e847e.var_c332123c5efa9fb4;
  var_1f1ae1d34ed4ddc2 thread function_14040b20d128d23d(var_dc58879cfee40e71, var_be3ddb862deb0056);
  thread function_618174a9ce1e709d(var_1f1ae1d34ed4ddc2, var_1f1ae1d34ed4ddc2.var_b00e16429a04e3be, var_be3ddb862deb0056);
}

function function_c255dac6ddfee73c(var_1f1ae1d34ed4ddc2, start_pos, rand_dir, total_dist, var_dc58879cfee40e71) {
  var_1f1ae1d34ed4ddc2 moveTo(start_pos, 1);
  wait 1;
  var_1f1ae1d34ed4ddc2.var_941eb295d8df104c = 1;
  var_1f1ae1d34ed4ddc2 moveTo(var_1f1ae1d34ed4ddc2.origin + rand_dir * total_dist, var_dc58879cfee40e71 - 1);
}

function function_618174a9ce1e709d(var_1f1ae1d34ed4ddc2, var_b00e16429a04e3be, var_be3ddb862deb0056) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_6d285696aa4b9d53 = var_be3ddb862deb0056.var_1584d560f0aac804 * var_be3ddb862deb0056.var_1584d560f0aac804;
  sweapon = "none";

  if(isDefined(level.weaponmetadata[%"wiley_fox"])) {
    if(!isDefined(level.weaponmetadata[%"wiley_fox"].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[%"wiley_fox"].weapon);
      level.weaponmetadata[%"wiley_fox"].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[%"wiley_fox"].weaponobj;
    }
  }

  var_be3ddb862deb0056.var_ee589ae431c7ecdf = 1;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(!isDefined(zombie_base_health)) {
    zombie_base_health = 100;
  }

  var_1f1ae1d34ed4ddc2 thread function_5062749decad4e85(var_b00e16429a04e3be, var_be3ddb862deb0056);

  while(var_be3ddb862deb0056.active) {
    if(!var_1f1ae1d34ed4ddc2.var_941eb295d8df104c) {
      waitframe();
      continue;
    }

    var_be3ddb862deb0056.vortex_center = var_b00e16429a04e3be function_f444fc83d5936889(var_be3ddb862deb0056.var_d2dd063ccc9340a7);
    var_3ae58588ddfc1990 = 0;
    var_4fc2a9a74f9ebedd = getaiarrayinradius(var_be3ddb862deb0056.vortex_center, var_be3ddb862deb0056.var_1584d560f0aac804);

    function_e0e077f2371c96e1(self.var_8276a20b2d5e847e.var_37914a9a64771e98);

    foreach(agent in var_4fc2a9a74f9ebedd) {
      if(!isalive(agent) || agent.unittype != "zombie") {
        continue;
      }

      if(agent.team == self.team) {
        continue;
      }

      var_b96b03906adea51d = distancesquared(agent.origin, var_be3ddb862deb0056.vortex_center) <= var_6d285696aa4b9d53;

      if(agent.unittype == "zombie" && agent.aicategory == "normal") {
        if(var_be3ddb862deb0056.var_ee589ae431c7ecdf) {
          var_be3ddb862deb0056.var_ee589ae431c7ecdf = undefined;
          var_be3ddb862deb0056 thread function_3be377f9adc4f40c(agent, var_b96b03906adea51d, self, sweapon);
        }
      }

      var_3ae58588ddfc1990++;

      if(var_3ae58588ddfc1990 % 10 == 0) {
        waitframe();
      }

      var_4a8eff01ee1f67a0 = distancesquared(var_be3ddb862deb0056.vortex_center, agent getcentroid());

      if(!self.var_8276a20b2d5e847e.active) {
        break;
      }

      max_dist = self.var_8276a20b2d5e847e.var_37914a9a64771e98 * self.var_8276a20b2d5e847e.var_37914a9a64771e98;

      if(var_4a8eff01ee1f67a0 <= max_dist && !agent.var_2c2dcc44e9bd54b2) {
        agent dodamage(zombie_base_health * self.var_8276a20b2d5e847e.var_a09797892d8b3f01, var_be3ddb862deb0056.vortex_center, self, self, "MOD_ELEMENTAL_FIRE", sweapon, undefined, undefined, 1073807360);
      }
    }

    if(var_3ae58588ddfc1990 == 0 || var_3ae58588ddfc1990 % 10 > 0) {
      waitframe();
    }

    wait self.var_8276a20b2d5e847e.var_14ebcef9c3a6ee7f;
    var_be3ddb862deb0056.var_ee589ae431c7ecdf = 1;
  }
}

function private function_5062749decad4e85(var_b00e16429a04e3be, var_be3ddb862deb0056) {
  while(var_be3ddb862deb0056.active) {
    var_b00e16429a04e3be.origin = getclosestpointonnavmesh(self.origin);
    waitframe();
  }
}

function private function_3be377f9adc4f40c(zombie, is_pulled, player, sweapon) {
  if(!zombie.var_19238dbcc969affa || !zombie.var_5927d2279779cec0 || !zombie val::get("allow_secondary_attack_damage")) {
    is_pulled = 0;
  }

  zombie thread function_8a0e4d915f64425c(self, is_pulled, player, sweapon);
}

function function_8a0e4d915f64425c(var_be3ddb862deb0056, is_pulled, player, sweapon) {
  assert(isagent(self));
  var_4a8eff01ee1f67a0 = distancesquared(var_be3ddb862deb0056.vortex_center, self getcentroid());
  max_dist = var_be3ddb862deb0056.var_e84057597fe120ad * var_be3ddb862deb0056.var_e84057597fe120ad;
  var_ffe58be46bfdb0d4 = var_4a8eff01ee1f67a0 <= max_dist;

  if(var_ffe58be46bfdb0d4) {
    self.var_2c2dcc44e9bd54b2 = 1;
    self.forceannihilate = 1;

    if(isai(self) && isDefined(self.subclass) && self.subclass == "zombie_base") {
      if(utility::function_4c656524ecb504d6("firestorm_tornado_spin")) {
        namespace_9d8e359c3b1041e5::animscripted_sharedfunc("firestorm_tornado_spin", "firestorm_tornado_spin");
      }
    }

    self dodamage(self.maxhealth, var_be3ddb862deb0056.vortex_center, player, player, "MOD_ELEMENTAL_FIRE", sweapon, undefined, undefined, 1073807360);

    if(!isalive(self)) {
      return;
    }
  }

  if(is_pulled) {
    pull_origin = var_be3ddb862deb0056.vortex_center;
    vortex_height = max(var_be3ddb862deb0056.vortex_center[2] - var_be3ddb862deb0056.var_acefecea26e4c38d[2], 0);
    vortex_payload = {
      #mode: "blackhole", #height: vortex_height, #grenade: var_be3ddb862deb0056.grenade
    };
    is_new = vortex::function_34fd2b2cf9be7c91("blackhole", var_be3ddb862deb0056, pull_origin, var_be3ddb862deb0056.var_e84057597fe120ad, vortex_payload);

    if(is_new) {
      var_be3ddb862deb0056.var_1463ab6a4d79a773[var_be3ddb862deb0056.var_1463ab6a4d79a773.size] = self;
      self.var_4489c3598c4d53e4 = var_be3ddb862deb0056.owner;
    }

    return;
  }

  var_6badcf985ecff301 = function_c421bc7468f607df(var_be3ddb862deb0056);

  if(var_6badcf985ecff301) {
    var_be3ddb862deb0056.var_1463ab6a4d79a773 = arrayremove(var_be3ddb862deb0056.var_1463ab6a4d79a773, self);
  }
}

function function_1bc269f5f9a9ec39(vortex) {
  v_dir = vectorNormalize(vortex.vortex_center - self.origin);
  v_launch = v_dir * randomintrange(2200, 2400) + (0, 0, randomintrange(900, 1100));
  var_471b16bf43cda71a = !zombie_traverse::is_traversing();
  var_24ed309d808c077a = self getcorpseentity();

  if(var_471b16bf43cda71a && isDefined(var_24ed309d808c077a) && !var_24ed309d808c077a isragdoll()) {
    var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch * 1.2);
  }
}

function private function_c421bc7468f607df(var_be3ddb862deb0056) {
  var_6badcf985ecff301 = vortex::function_e21a69b0888bd12a("blackhole", var_be3ddb862deb0056);
  return var_6badcf985ecff301;
}

function private function_f444fc83d5936889(var_d2dd063ccc9340a7) {
  return self.origin + var_d2dd063ccc9340a7 * anglestoup(self.angles);
}

function function_14040b20d128d23d(var_dc58879cfee40e71, var_be3ddb862deb0056) {
  wait var_dc58879cfee40e71;
  self.var_b00e16429a04e3be utility::function_7c10ea82c1e305b8("particle", "off");
  var_be3ddb862deb0056.active = undefined;

  foreach(agent in var_be3ddb862deb0056.var_1463ab6a4d79a773) {
    if(isalive(agent)) {
      agent function_c421bc7468f607df(var_be3ddb862deb0056);
    }
  }

  playFX(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_tornado_disperse"), self.var_b00e16429a04e3be.origin);
  self.var_b00e16429a04e3be delete();
  self delete();
}

function function_563cf424de73f1c8(radius) {
  var_6f5c0bece5deb66e = getaiarrayinradius(self.origin, radius);
  var_d9ae8d38fd3d24d2 = self.team == "allies" ? "axis" : "allies";
  playFXOnTag(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_zmb_imp"), self, "j_spine4");

  foreach(ai in var_6f5c0bece5deb66e) {
    if(isai(ai) && isalive(ai)) {
      if(ai.team == self.team) {
        continue;
      }

      if(ai.aicategory == "special" || ai.aicategory == "elite" && self.var_8276a20b2d5e847e.var_e7f8e4a0b3394ae0 > 0) {
        ai zombie_stun::stun_ai(self.var_8276a20b2d5e847e.var_e7f8e4a0b3394ae0);
        continue;
      }

      ai zombie_knockdown::function_6fc167d4a3590991(ai.origin);
    }
  }
}

function function_47c664b6c01e712c(n_radius, var_fa1654d7063af4ba) {
  var_6f5c0bece5deb66e = getaiarrayinradius(self.origin, n_radius);
  var_fe3e3df76b434e9b = sortbydistance(var_6f5c0bece5deb66e, self.origin);
  var_d9ae8d38fd3d24d2 = self.team == "allies" ? "axis" : "allies";

  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_882cdadff5226264)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_882cdadff5226264 = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxDamagePct") ?? 0;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_b53442ffcb1f64)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_b53442ffcb1f64 = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxBurnDamagePct") ?? 0;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_dec171824ae8d571)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_dec171824ae8d571 = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxBurnDuration") ?? 0;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_53f1d6dd88b74227)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_53f1d6dd88b74227 = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxBurnTickRate") ?? 0.5;
  }

  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_1d1c50c768631355)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_1d1c50c768631355 = function_534812d4381a69a0();
  }

  if(level.superglobals.staticsuperdata["super_wiley_fox"].var_1d1c50c768631355) {
    enemyplayers = getplayersinradius(self.origin, n_radius, undefined, 0, undefined, var_d9ae8d38fd3d24d2);
  }

  var_518c65e5c8dc07b6 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", 1);
  var_882cdadff5226264 = var_518c65e5c8dc07b6 * level.superglobals.staticsuperdata["super_wiley_fox"].var_882cdadff5226264;

  if(var_fa1654d7063af4ba) {
    var_882cdadff5226264 = var_518c65e5c8dc07b6 * self.var_8276a20b2d5e847e.var_781ed3a5defb1d6;
  }

  if(self.var_8276a20b2d5e847e.var_49668c5a2d9216d0 && !var_fa1654d7063af4ba) {
    var_c1465f4199b48a4f = var_518c65e5c8dc07b6 * self.var_8276a20b2d5e847e.var_b201a05210ce396f;
    var_311325d9a482e35 = var_518c65e5c8dc07b6 * self.var_8276a20b2d5e847e.var_a22df49682088cc9;

    foreach(ai in var_fe3e3df76b434e9b) {
      if(isai(ai) && isalive(ai)) {
        distsq = distancesquared(self.origin, ai.origin);

        if(distsq <= self.var_8276a20b2d5e847e.var_7e3a77604eaa1c50 * self.var_8276a20b2d5e847e.var_7e3a77604eaa1c50) {
          ai thread function_a979c45501b6c0d3(self, var_c1465f4199b48a4f);
        } else if(distsq <= self.var_8276a20b2d5e847e.var_fdbd6f4aab55499e * self.var_8276a20b2d5e847e.var_fdbd6f4aab55499e) {
          ai thread function_a979c45501b6c0d3(self, var_311325d9a482e35);
        } else {
          ai thread function_a979c45501b6c0d3(self, var_882cdadff5226264);
        }

        var_254fa0af17b38aaf = randomfloat(0.05);
        wait var_254fa0af17b38aaf;
      }
    }

    return;
  }

  foreach(ai in var_fe3e3df76b434e9b) {
    if(isai(ai) && isalive(ai)) {
      ai thread function_a979c45501b6c0d3(self, var_882cdadff5226264);
    }

    var_254fa0af17b38aaf = randomfloat(0.05);
    wait var_254fa0af17b38aaf;
  }

  foreach(player in enemyplayers) {
    if(isalive(player)) {
      player thread function_1eb0a35a2ac52666(self, var_882cdadff5226264);
    }

    var_254fa0af17b38aaf = randomfloat(0.05);
    wait var_254fa0af17b38aaf;
  }
}

function function_1eb0a35a2ac52666(var_bf9f263a78d8b28d, var_882cdadff5226264) {
  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_cdab8d2d54b6d9b9)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_cdab8d2d54b6d9b9 = function_21d7bc4bd237d046().statuseffectduration ?? 3;
  }

  var_bf9f263a78d8b28d.var_5b038f631de3ad97 = function_b49b15d4ae1a3bf6();
  thread molotov::molotov_burn_for_time(level.superglobals.staticsuperdata["super_wiley_fox"].var_cdab8d2d54b6d9b9, var_bf9f263a78d8b28d, var_bf9f263a78d8b28d, var_bf9f263a78d8b28d);
  var_bf9f263a78d8b28d.var_5b038f631de3ad97 = undefined;
}

function private function_21d7bc4bd237d046() {
  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_da2631ec0430392e)) {
    var_ca2a910061d22088 = function_7252f02e44c8d966();
    weaponmetadata = level.weaponmetadata[var_ca2a910061d22088.var_1616e6fbba9a722d];
    assert(isDefined(weaponmetadata), "<dev string:xb5>" + var_ca2a910061d22088.basename + "<dev string:xf1>");
    level.superglobals.staticsuperdata["super_wiley_fox"].var_da2631ec0430392e = weaponmetadata;
  }

  return level.superglobals.staticsuperdata["super_wiley_fox"].var_da2631ec0430392e;
}

function private function_534812d4381a69a0() {
  if(!isDefined(field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxPlayerBurnWeapon"))) {
    return false;
  }

  return istrue(function_21d7bc4bd237d046().var_b77a740e69bf0cc8);
}

function private function_b49b15d4ae1a3bf6() {
  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_9ab95a10d322d20e)) {
    weaponmetadata = function_21d7bc4bd237d046();
    var_85776d0e9f6d9b35 = weaponmetadata.var_f4088615e20740d ?? 15;
    var_8c782c7eea9205c0 = weaponmetadata.statuseffecttick ?? 0.15;
    bundle = structcopy(molotov::function_3e9310b1a77da960(), 0);
    bundle.useweapon = function_7252f02e44c8d966().basename;
    bundle.var_35807474702938c6 = 0;
    bundle.means_of_death = "MOD_FIRE";
    bundle.var_c3f25b11c2247a29 = var_85776d0e9f6d9b35;
    bundle.var_78880e1476d45684 = var_85776d0e9f6d9b35;
    bundle.var_7ceb375188b38c13 = var_85776d0e9f6d9b35;
    bundle.var_29dd3c8b7a515774 = var_8c782c7eea9205c0;
    bundle.var_13727c7357581d8d = 1;
    bundle.var_61041a515545d346 = weaponmetadata.var_484d08002b62439 ?? "_wfox";
    level.superglobals.staticsuperdata["super_wiley_fox"].var_9ab95a10d322d20e = bundle;
  }

  return level.superglobals.staticsuperdata["super_wiley_fox"].var_9ab95a10d322d20e;
}

function function_a979c45501b6c0d3(var_bf9f263a78d8b28d, var_882cdadff5226264) {
  self endon(#"death");

  if(isDefined(var_882cdadff5226264) && isalive(var_bf9f263a78d8b28d)) {
    sweapon = function_cd9c9a91097d6b7a();

    if(utility::hastag(self.model, "j_spine4")) {
      playFXOnTag(utility::getfx("vfx_sat_gameplay_zm_weapons_fld_wf_wild_fire_zmb_imp"), self, "j_spine4");
    }

    round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
    zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

    if(!isDefined(zombie_base_health)) {
      zombie_base_health = 100;
    }

    var_e14399678731088d = level.superglobals.staticsuperdata["super_wiley_fox"].var_b53442ffcb1f64;
    var_85776d0e9f6d9b35 = int(isDefined(zombie_base_health) ? zombie_base_health * var_e14399678731088d : 5);
    var_19e897f718fe3692 = level.superglobals.staticsuperdata["super_wiley_fox"].var_dec171824ae8d571;
    var_8c782c7eea9205c0 = level.superglobals.staticsuperdata["super_wiley_fox"].var_53f1d6dd88b74227;
    var_882cdadff5226264 = int(zombie_base_health * var_882cdadff5226264 / 100);
    self dodamage(var_882cdadff5226264, self.origin, var_bf9f263a78d8b28d, var_bf9f263a78d8b28d, "MOD_ELEMENTAL_FIRE", sweapon, "torso_upper", undefined, 1073807360);
    wait 0.5;
    thread effect_burn::burn(var_19e897f718fe3692, var_85776d0e9f6d9b35, var_8c782c7eea9205c0, var_bf9f263a78d8b28d, "wiley_fox", "_wfox", var_bf9f263a78d8b28d, "MOD_ELEMENTAL_FIRE", undefined, sweapon, 1, 1);
    function_98437b644c347a29();
    var_6e8fd9afd952a448 = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxSlowDuration") ?? 0.25;

    if(self.aicategory == "normal" || self.aicategory == "special") {
      thread function_b7c9c82f16f40c11(var_bf9f263a78d8b28d, var_6e8fd9afd952a448);
    }

    params = {
      #sweapon: sweapon, #eattacker: var_bf9f263a78d8b28d, #damage: var_882cdadff5226264
    };
  }
}

function function_cd9c9a91097d6b7a() {
  sweapon = "none";

  if(isDefined(level.weaponmetadata[%"wiley_fox"])) {
    if(!isDefined(level.weaponmetadata[%"wiley_fox"].weaponobj)) {
      sweapon = makeweapon(level.weaponmetadata[%"wiley_fox"].weapon);
      level.weaponmetadata[%"wiley_fox"].weaponobj = sweapon;
    } else {
      sweapon = level.weaponmetadata[%"wiley_fox"].weaponobj;
    }
  }

  return sweapon;
}

function private function_7252f02e44c8d966() {
  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_114684e021c8f65e)) {
    level.superglobals.staticsuperdata["super_wiley_fox"].var_114684e021c8f65e = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxPlayerBurnWeapon");
  }

  weaponasset = level.superglobals.staticsuperdata["super_wiley_fox"].var_114684e021c8f65e;
  assert(isDefined(weaponasset), "<dev string:x145>");

  if(!isDefined(level.superglobals.staticsuperdata["super_wiley_fox"].var_3ca2c9547718f978)) {
    weaponobj = makeweapon(weaponasset);
    level.var_1de668bdb367b433[weaponobj.basenamehash] = "equip_molotov";
    supers_mp::registersuperextraweapon("super_wiley_fox", weaponobj.basename);

    if(!isDefined(level.equipment.table["equip_molotov"].damageweaponnames)) {
      level.equipment.table["equip_molotov"].damageweaponnames = [];
    }

    if(!arraycontains(level.equipment.table["equip_molotov"].damageweaponnames, weaponobj.basename)) {
      level.equipment.table["equip_molotov"].damageweaponnames[level.equipment.table["equip_molotov"].damageweaponnames.size] = weaponobj.basename;
    }

    level.superglobals.staticsuperdata["super_wiley_fox"].var_3ca2c9547718f978 = weaponobj;
  }

  return level.superglobals.staticsuperdata["super_wiley_fox"].var_3ca2c9547718f978;
}

function function_b7c9c82f16f40c11(attacker, duration) {
  level endon(#"game_ended");
  self endon(#"death");

  if(duration <= 0.1) {
    return;
  }

  var_ccd3a1a84e7fbeef = field_upgrades::function_5f728868b18ef0c0("super_wiley_fox", "wileyFoxSlowPercent") ?? 0.1;

  if(self.aisettings.var_3dae55586fee0a61) {
    effect_slow::slow("wiley_fox", var_ccd3a1a84e7fbeef, duration, attacker, &function_3d9014a4ca5e10d2, undefined, "fire");
  }
}

function function_3d9014a4ca5e10d2(...) {
  if(!isDefined(self)) {
    return;
  }
}

function function_aa77f557a77da3a1(var_dc58879cfee40e71) {
  self endon(#"death_or_disconnect");
  thread function_426a9fbc446824c3(var_dc58879cfee40e71);
}

function function_426a9fbc446824c3(var_dc58879cfee40e71) {
  if(!isDefined(var_dc58879cfee40e71)) {
    return;
  }

  self endon(#"death_or_disconnect");
  self notify(#"applyfovpresentation");
  self endon(#"applyfovpresentation");
  self lerpfovbypreset("zombiedefault");
  utility::waittill_any_timeout_no_endon_death(var_dc58879cfee40e71, "super_use_finished");
  self lerpfovbypreset("default_2seconds");
}

function function_46de587c02000485() {
  self endon(#"disconnect");
}

function on_ai_killed(sparams) {
  if(isPlayer(sparams.eattacker)) {
    player = sparams.eattacker;

    if(player.var_8276a20b2d5e847e.active) {
      var_24ed309d808c077a = self getcorpseentity();

      if(var_24ed309d808c077a) {
        var_24ed309d808c077a utility::ent_flag_set("burned");
      }
    }
  }
}

function private function_2d6835dc0475693a(augmentname) {
  return istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", augmentname));
}

function function_98437b644c347a29() {
  if(utility::ent_flag("burned")) {
    return;
  }

  utility::ent_flag_set("burned");
  utility::function_32b24db3127bff40("burned", "burned_on");
  wait 2;
  utility::ent_flag_clear("burned");
  utility::function_32b24db3127bff40("burned", "burned_off");
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "wiley_fox", sweapon);
  }

  victim.var_14d3b0ff6745363c = 1;
  params = {
    #var_321aa5867f9b207a: 1, #stats: "kills", #ref: "super_wiley_fox", #field_upgrade: "wiley_fox", #victim: victim, #player: self
  };
  callback::callback("on_field_upgrade_kill_track", params);

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["wiley_fox"]) && self.rapidkill_data["wiley_fox"].rapidkill_count == 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_a8c996f7cbdf02ae");
      utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_wiley_fox_success");
    }
  }
}

function private function_46b4c3e05957a762(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "wiley_fox", sweapon);
  }

  victim.var_14d3b0ff6745363c = 1;

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["wiley_fox"]) && self.rapidkill_data["wiley_fox"].rapidkill_count == 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_a8c996f7cbdf02ae");
      utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_wiley_fox_success");
    }
  }
}

function function_e0e077f2371c96e1(n_radius) {
  var_c127d6dcc18f3fe5 = damage_utility::function_cf1c753aefa70ea1(self.team);

  if(level.wiley_fox.var_28079045bda30435.size == 0 && var_c127d6dcc18f3fe5.size == 0 || !isalive(self)) {
    return;
  }

  var_c127d6dcc18f3fe5 = arraycombine(var_c127d6dcc18f3fe5, level.wiley_fox.var_28079045bda30435);
  var_c127d6dcc18f3fe5 = function_6a293b884c444a20(var_c127d6dcc18f3fe5, self.origin, n_radius);

  if(var_c127d6dcc18f3fe5.size == 0) {
    return;
  }

  foreach(target in var_c127d6dcc18f3fe5) {
    if(isent(target)) {
      target dodamage(1, self.origin, self, self, "MOD_ELEMENTAL_FIRE", level.wiley_fox.objweapon, "none", undefined, 1);
      continue;
    }

    if(!isent(target) && target isscriptableinstance()) {
      target scriptabledodamage(1, self, self, target.origin, undefined, "MOD_ELEMENTAL_FIRE", level.wiley_fox.objweapon);
    }
  }
}

function function_3b554181b86df63c(object) {
  if(!isDefined(object) || !(isent(object) || object isscriptableinstance())) {
    assertmsg("<dev string:x1b6>");
    return;
  }

  if(level.wiley_fox.var_28079045bda30435 && arraycontains(level.wiley_fox.var_28079045bda30435, object)) {
    return;
  }

  object thread function_1147131c6e5afd4b();

  if(!isDefined(level.wiley_fox.var_28079045bda30435)) {
    level.wiley_fox.var_28079045bda30435 = [];
  }

  level.wiley_fox.var_28079045bda30435[level.wiley_fox.var_28079045bda30435.size] = object;
}

function function_98e315ce70ff7faf(object) {
  if(!isDefined(object) || !(isent(object) || object isscriptableinstance())) {
    assertmsg("<dev string:x1f8>");
    return;
  }

  if(!isDefined(level.wiley_fox) || !arraycontains(level.wiley_fox.var_28079045bda30435, object)) {
    return;
  }

  level.wiley_fox.var_28079045bda30435 = arrayremove(level.wiley_fox.var_28079045bda30435, object);
  object notify(#"hash_aced81f6177e422e");
}

function private function_1147131c6e5afd4b() {
  level endon(#"zm_game_over");
  self endon(#"hash_aced81f6177e422e");
  self waittill(#"death");
  level.wiley_fox.var_28079045bda30435 = arrayremove(level.wiley_fox.var_28079045bda30435, self);
  self notify(#"hash_aced81f6177e422e");
}