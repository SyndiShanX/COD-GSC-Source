/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\shadowvortex.gsc
************************************************/

#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\shadow_rift_common.gsc;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace shadowvortex;

function private autoexec __init__system__() {
  system::register("shadowvortex", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_d7d3b29575a74ecd();
}

function function_d7d3b29575a74ecd() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  var_2550e60f87f8068e = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shadowvortex"];
  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("shadowvortex_ready");
  procpercent = var_2550e60f87f8068e.procpercent ?? 0.15;
  var_a3e31d9c9d0c8ca6 = var_2550e60f87f8068e.var_9225566c1a61c6ca ?? 0.03;
  cooldownentity = var_2550e60f87f8068e.cooldownentity ?? 0;
  cooldownattacker = var_2550e60f87f8068e.cooldownattacker ?? 40;
  cooldownglobal = var_2550e60f87f8068e.cooldownglobal ?? 1;
  var_92c00cb857963986 = var_2550e60f87f8068e.occursondeath ?? 1;
  var_2d38a15555828531 = var_2550e60f87f8068e.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_2550e60f87f8068e.var_1c73b60ea00808df ?? "";
  element = var_2550e60f87f8068e.element ?? "dark";
  var_8dfd54391863af7e = ["shadow_vortex_special_impact_fx": var_2550e60f87f8068e.var_f9fe90333a186e60, "shadow_vortex_teleport_trail": var_2550e60f87f8068e.var_922a5836e93c33c5, "shadow_vortex_warp_air_fx": var_2550e60f87f8068e.var_9a442c59500896d4, "shadow_vortex_warp_ground_fx": var_2550e60f87f8068e.var_3cbfdde09800bf1d];
  namespace_6aaa7d28b5034da8::load_fx(var_8dfd54391863af7e);
  level.var_c44f6ae72757b41a = [];
  level.var_53fffa4f437e1758 = [];
  level.var_fb160ba084b467c = 0;
  ammo_mod::function_6375ba921e1ad6ed("shadowvortex", var_2550e60f87f8068e.id ?? 6, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_db9a5c780c8496ca, var_2d38a15555828531, var_1c73b60ea00808df, &function_42a21b21bf72e984, element);
  namespace_6aaa7d28b5034da8::function_99944af57c3d2c54("zone_armory");
  utility::flag_set("shadowvortex_ready");

  level thread function_ac20751243e8e1e3();
}

function function_dd9a2cb5ff0911c7(func) {
  level.var_c44f6ae72757b41a[level.var_c44f6ae72757b41a.size] = func;
}

function function_1c7741b37105e2d9(func) {
  level.var_53fffa4f437e1758[level.var_53fffa4f437e1758.size] = func;
}

function function_df703f0d3c44e68e(func) {
  if(arraycontains(level.var_53fffa4f437e1758, func)) {
    level.var_53fffa4f437e1758 = arrayremove(level.var_53fffa4f437e1758, func);
  }
}

function function_42a21b21bf72e984() {
  if(level.ammo_mods["shadowvortex"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(isDefined(self.var_6a70f77086cc8218)) {
    var_ff8cdde7defecfaa = [[self.var_6a70f77086cc8218]]();

    if(!var_ff8cdde7defecfaa) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_53fffa4f437e1758) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_db9a5c780c8496ca(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;
  var_b8f3721c1cf18fb7 = var_496ddc075f150eb2.var_b8f3721c1cf18fb7;

  if(level.var_c44f6ae72757b41a.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_c44f6ae72757b41a) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_b8f3721c1cf18fb7);
    }

    return;
  }

  function_7ebadea72ea922fb(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_b8f3721c1cf18fb7);
}

function function_c07a5519180aa421(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8) {
  var_31389415574c377f = function_7b335ab1769dac13(1);
  namespace_6aaa7d28b5034da8::function_e6b7819ffce8e058(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_31389415574c377f);
}

function function_7ebadea72ea922fb(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_b8f3721c1cf18fb7) {
  var_31389415574c377f = var_b8f3721c1cf18fb7 ?? function_7b335ab1769dac13();
  namespace_6aaa7d28b5034da8::function_cbc3615eabf02728(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_31389415574c377f);
}

function function_e9a47a9f1d0c7984(origin, angles, attacker, weapon_name, var_e5e377349bdef1e4 = 0, var_fb01fe2bccef07e4 = 0) {
  var_31389415574c377f = function_7b335ab1769dac13();
  namespace_6aaa7d28b5034da8::function_259eadb8cbb1422f(origin, angles, attacker, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, 0, 0, weapon_name, undefined, var_31389415574c377f);
}

function private function_7b335ab1769dac13(var_19798c41d7a2e0f5 = 0) {
  bundle = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shadowvortex"];
  var_31389415574c377f = {
    #var_4ffaa10c855d8342: 1, #var_6df9f9ad99fe80b7: var_19798c41d7a2e0f5, #var_3dd9bd4460531c30: 1, #var_e085937a3498110c: "shadow_vortex_teleport_trail", #var_224f265fd5efc9ff: "shadow_vortex_special_impact_fx", #var_75653cbca1a6c623: "shadow_vortex_warp_air_fx", #var_ea11f196c7e0e9a4: "shadow_vortex_warp_ground_fx", #var_12f51ba01dc7e6b7: 1, #var_35b3d42b2ec17530: bundle.var_adb925f069b9d510 ?? 0, #teleportdistance: bundle.var_f7ee62c54cc9896e ?? 1000, #var_545df25427f28e6f: bundle.var_c78bc7419d98ebef ?? 120, #var_16689710f73bec72: bundle.var_d8db9ee46aa8824e ?? 5, #var_20baf5221f9d6a68: bundle.var_5d0ebc2d1991ee8 ?? 950, #var_20de0b221fc3e282: bundle.var_5f401c2d1bf9702 ?? 700, #var_e20efab7b51bd48c: bundle.var_897b5456e28e1ffc ?? 500, #var_ad5d8364fc4272f: bundle.var_e0a1549712332acb ?? 2, #var_777af2c647c3599e: bundle.var_50e8690d7b5bc3ae ?? 60, #var_b2dd3f86af2d2115: bundle.var_1202b0589b3b4911 ?? 3, #scriptable: bundle.shadowvortexscriptable ?? "ammomod_proc_shadow_vortex"};

  if(var_19798c41d7a2e0f5) {
    var_31389415574c377f.var_72a90f364689c62e = level.zombie_augments[#"shadowvortex_blackhole"].duration ?? 3;
    var_31389415574c377f.var_b066533f67522edb = level.zombie_augments[#"shadowvortex_blackhole"].var_a9d42f9d27852c82 ?? 5;
    var_31389415574c377f.var_5971e13c19dcfb76 = level.zombie_augments[#"shadowvortex_blackhole"].var_3fa96aee7af3da21 ?? 5;
    var_31389415574c377f.var_675add54f325c39d = level.zombie_augments[#"shadowvortex_blackhole"].radius ?? 120;
    var_31389415574c377f.var_132a8a9d90263f02 = level.zombie_augments[#"shadowvortex_blackhole"].var_10a87bfa03bd7d70 ?? 120;
    var_31389415574c377f.var_8c067c10e669edaa = level.zombie_augments[#"shadowvortex_blackhole"].var_21661d908c670aeb ?? 10;
  }

  return var_31389415574c377f;
}

function function_d90b9de4f31e04e4() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x31>");
  }
}

function function_ac20751243e8e1e3() {
  devgui::function_9082edeb5db93280("<dev string:x4d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5e>", "<dev string:x71>", &function_d90b9de4f31e04e4, 0);
  devgui::function_77df7fe7dd273e10();
}

# /