/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58ee1ed454d66da8.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\armor;
#using scripts\mp\loot\common_item;

#namespace namespace_a2fbb9f193a5ed20;

function private autoexec __init__system__() {
  system::register(#"hash_f28579dad3a32fcb", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_1339f37dad46cdfd", 0)) {
    return;
  }

  level utility::flag_wait_all("zm_quest_initialized", "scriptables_ready", "doorbuy_init_complete");
  level.var_207c6f5d15e0e1a1 = spawnStruct();
  level.var_207c6f5d15e0e1a1.var_c72c979b2dbc4e94 = [];
  level utility::registersharedfunc(#"hash_f593f19240ee8a9c", #"hash_f9027848f45b0e57", &function_8029992d67c074e8);
  var_2b6982932b3afba3 = zm_quest::function_4616ff5bc47ea2f7(#"hash_cf9b2fa99529bc3c");

  if(var_2b6982932b3afba3) {
    level utility::registersharedfunc(#"zmloot_scarab_hose_ee_mask", #"canpickup", &function_cd4515ffecd6e464);
    level utility::registersharedfunc(#"zmloot_scarab_hose_ee_mask", #"ONUSE", &function_59c26eb1b9cd1b0e);
    level.var_207c6f5d15e0e1a1.var_c72c979b2dbc4e94["zmloot_scarab_hose_ee_mask"] = &function_be5e932592c69d4e;
  }

  var_b0aaf5e5ec45115b = zm_quest::function_4616ff5bc47ea2f7(#"hash_ee671a1fa81f1a29");

  if(var_b0aaf5e5ec45115b) {
    level utility::registersharedfunc(#"zmloot_scarab_grp_ee_mask", #"canpickup", &function_cd4515ffecd6e464);
    level utility::registersharedfunc(#"zmloot_scarab_grp_ee_mask", #"ONUSE", &function_59c26eb1b9cd1b0e);
    level.var_207c6f5d15e0e1a1.var_c72c979b2dbc4e94["zmloot_scarab_grp_ee_mask"] = &function_a4dbbca8a7645b28;
  }

  var_b12aa88f87c296d7 = zm_quest::function_4616ff5bc47ea2f7(#"hash_52ca04197a51edf2");

  if(var_b12aa88f87c296d7) {
    level utility::registersharedfunc(#"zmloot_scarab_twins_ee_mask", #"canpickup", &function_cd4515ffecd6e464);
    level utility::registersharedfunc(#"zmloot_scarab_twins_ee_mask", #"ONUSE", &function_59c26eb1b9cd1b0e);
    level.var_207c6f5d15e0e1a1.var_c72c979b2dbc4e94["zmloot_scarab_twins_ee_mask"] = &function_894778c2ddf8d448;
  }

  level utility::registersharedfunc(#"zmloot_scarab_loom_ride_ee_mask", #"canpickup", &function_cd4515ffecd6e464);
  level utility::registersharedfunc(#"zmloot_scarab_loom_ride_ee_mask", #"ONUSE", &function_59c26eb1b9cd1b0e);
  level.var_207c6f5d15e0e1a1.var_c72c979b2dbc4e94["zmloot_scarab_loom_ride_ee_mask"] = &function_4fc9f4c779ae989;
  callback::add(#"hash_61bdb5dfdbcf747f", &function_edeb5947a8d564a6);
  callback::add(#"player_death", &on_player_death);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add("on_ride_loom", &on_ride_loom);
  level.var_aa557d3b178667ae = ["zmloot_scarab_loom_ride_ee_mask": 4, "zmloot_scarab_grp_ee_mask": 3, "zmloot_scarab_twins_ee_mask": 2, "zmloot_scarab_hose_ee_mask": 1];
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a = [];
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_hose_ee_mask"] = 0;
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_twins_ee_mask"] = 0;
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_grp_ee_mask"] = 0;
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_loom_ride_ee_mask"] = 0;
  common_item::function_c7bbbfcefe78f798("zmloot_scarab_hose_ee_mask", &function_6358a5db1c2da0e3);
  common_item::function_c7bbbfcefe78f798("zmloot_scarab_twins_ee_mask", &function_3ff7c33100522163);
  common_item::function_c7bbbfcefe78f798("zmloot_scarab_grp_ee_mask", &function_3823cac320101d09);
  common_item::function_c7bbbfcefe78f798("zmloot_scarab_loom_ride_ee_mask", &function_da60aa5dd216f5a8);
  level.var_8d077fe0fe487b26 = getEntArray("scarab_ee_mask_pedestal", "targetname");
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_9ff9bf7b3d029f7e", &function_208e6a667e0cc7eb);
  scene::function_85b13b837056bc8b(&function_242c89ca96990d82);
  scene::function_53de0775d8452750(&function_6cabf9faa15342f7);

  level thread function_13875aa3cfb64545();
}

function function_edeb5947a8d564a6(params) {
  self endon(#"death_or_disconnect");

  while(!self isemoteactive() && !self function_985124b0e1e74f2e()) {
    waitframe();
  }

  if(!self.var_6df713f21e9075d1.var_536177437db76a1f.third_person) {
    if(self.var_6df713f21e9075d1.var_536177437db76a1f) {
      self.var_6df713f21e9075d1.var_536177437db76a1f show();
    }

    while(self isemoteactive() || self function_985124b0e1e74f2e()) {
      waitframe();
    }

    if(self.var_6df713f21e9075d1.var_536177437db76a1f && !self.var_6df713f21e9075d1.var_536177437db76a1f.third_person) {
      self.var_6df713f21e9075d1.var_536177437db76a1f hide();
    }
  }
}

function function_242c89ca96990d82() {
  var_6e745a571cd3a8f3 = scene::function_5fe163f439457bd0();

  foreach(player in var_6e745a571cd3a8f3) {
    if(player.var_6df713f21e9075d1.var_536177437db76a1f) {
      player.var_242c89ca96990d82 = 1;
      player.var_6df713f21e9075d1.var_536177437db76a1f hide();
      player.var_6df713f21e9075d1.var_536177437db76a1f hidefromplayer(player);
    }
  }
}

function function_6cabf9faa15342f7() {
  var_6e745a571cd3a8f3 = scene::function_5fe163f439457bd0();

  foreach(player in var_6e745a571cd3a8f3) {
    if(player.var_6df713f21e9075d1.var_536177437db76a1f) {
      player.var_242c89ca96990d82 = undefined;
      player.var_6df713f21e9075d1.var_536177437db76a1f show();
      player.var_6df713f21e9075d1.var_536177437db76a1f showtoplayer(player);

      if(!player.var_6df713f21e9075d1.var_536177437db76a1f.third_person) {
        player.var_6df713f21e9075d1.var_536177437db76a1f hidefromplayer(player);
      }
    }
  }
}

function function_6358a5db1c2da0e3(params) {
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_hose_ee_mask"] = 1;
  self.disable_dragged = 1;
}

function function_3ff7c33100522163(params) {
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_twins_ee_mask"] = 1;
  self.disable_dragged = 1;
}

function function_3823cac320101d09(params) {
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_grp_ee_mask"] = 1;
  self.disable_dragged = 1;
}

function function_da60aa5dd216f5a8(params) {
  level.var_207c6f5d15e0e1a1.var_c0ca090d9e61687a["zmloot_scarab_loom_ride_ee_mask"] = 1;
  self.disable_dragged = 1;
}

function function_cd4515ffecd6e464(itembundle, item, autouse, var_51e0c31d31f04b31) {
  if(isDefined(self) && self.interactions_disabled) {
    return false;
  }

  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self)) {
    return false;
  }

  if(!item) {
    return false;
  }

  if(self.var_6df713f21e9075d1.var_73e37bf886655ce7 == itembundle) {
    return false;
  }

  return true;
}

function private function_59c26eb1b9cd1b0e(itembundle, item, autouse, var_981c264073bf1154) {
  level endon(#"game_ended");

  if(!arraycontains(["zmloot_scarab_hose_ee_mask", "zmloot_scarab_twins_ee_mask", "zmloot_scarab_grp_ee_mask", "zmloot_scarab_loom_ride_ee_mask"], itembundle.ref)) {
    return;
  }

  self.scarab_ee_mask_id = level.var_aa557d3b178667ae[itembundle.ref];

  if(!isDefined(self.var_6df713f21e9075d1)) {
    self.var_6df713f21e9075d1 = spawnStruct();
  }

  if(!isDefined(self.var_6df713f21e9075d1.var_f6d4d287c24a9cdf)) {
    self.var_6df713f21e9075d1.var_f6d4d287c24a9cdf = [];
  }

  if(self.var_6df713f21e9075d1.var_73e37bf886655ce7 == itembundle) {
    return;
  }

  if(self.var_6df713f21e9075d1.var_73e37bf886655ce7) {
    self.var_6df713f21e9075d1.var_b2a6177426a92fea = self.var_6df713f21e9075d1.var_73e37bf886655ce7;

    if(self.var_6df713f21e9075d1.var_536177437db76a1f) {
      self.var_6df713f21e9075d1.var_536177437db76a1f delete();
    }

    var_2d48603fc12163f8 = 0;

    foreach(PEDESTAL in level.var_8d077fe0fe487b26) {
      if(PEDESTAL.script_noteworthy == self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref) {
        var_2d48603fc12163f8 = PEDESTAL;
        break;
      }
    }

    if(var_2d48603fc12163f8) {
      var_2d48603fc12163f8 function_9966a4b0003d61b5(self.var_6df713f21e9075d1.var_73e37bf886655ce7, self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref);
    } else {
      spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
      var_bbd7d44950a15fc = common_item::function_61c2c0251e742ffd(self.var_6df713f21e9075d1.var_73e37bf886655ce7, undefined, spawnoptions);
      var_bbd7d44950a15fc.disable_dragged = 1;
    }

    level utility::flag_clear(var_bbd7d44950a15fc.type + "_worn");
    utility::ent_flag_clear(var_bbd7d44950a15fc.type + "_worn");
    self notify(#"mask_removed");
  }

  self prestreamasset("model", itembundle.worldmodel);
  spawnoptions = function_a266026c6dc0aee4(itembundle.ref);
  mask = utility::spawn_model(itembundle.worldmodel, undefined, undefined, undefined, spawnoptions.scale);
  mask notsolid();
  mask linkTo(self, spawnoptions.tag, spawnoptions.var_f68fc79b6c02dd07, spawnoptions.organgles);
  mask function_7207895b28c71c79(1);
  mask hudoutlineenable("outline_depth_trans_transparent_visible");

  foreach(player in level.players) {
    if(player != self) {
      mask showtoplayer(player);
    }
  }

  if(self getcamerathirdperson()) {
    mask showtoplayer(self);
    mask.third_person = 1;
  } else {
    mask hidefromplayer(self);
    mask.third_person = 0;
  }

  thread function_2138597b31f236d3(mask);
  self.var_6df713f21e9075d1.var_73e37bf886655ce7 = itembundle;
  self.var_6df713f21e9075d1.var_536177437db76a1f = mask;
  level utility::flag_set(itembundle.ref + "_earned");
  level utility::flag_set(itembundle.ref + "_worn");
  utility::ent_flag_set(itembundle.ref + "_worn");
  var_c4d81242b1597e07 = function_cbf15a8c68637bcf(itembundle.ref);

  if(var_c4d81242b1597e07) {
    self.var_6df713f21e9075d1.var_f6d4d287c24a9cdf[itembundle.ref] = 1;
    thread function_ee75973a58b4aaf3(itembundle.ref);
  }

  var_c676dc7caab9091c = level.var_207c6f5d15e0e1a1.var_c72c979b2dbc4e94[itembundle.ref];
  self thread[[var_c676dc7caab9091c]](itembundle, item, autouse, var_981c264073bf1154);
}

function private function_cbf15a8c68637bcf(var_cb8d5df0ecb3aa33) {
  return !self.var_6df713f21e9075d1.var_f6d4d287c24a9cdf[var_cb8d5df0ecb3aa33];
}

function private function_ee75973a58b4aaf3(var_cb8d5df0ecb3aa33) {
  var_8984c1f1eeea88ec = function_d8b90db8d5d11b68(var_cb8d5df0ecb3aa33);

  if(!isalive(self) || self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref != var_cb8d5df0ecb3aa33) {
    return;
  }

  player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec, [self]);
}

function private function_d8b90db8d5d11b68(var_cb8d5df0ecb3aa33) {
  if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_hose_ee_mask") {
    return #"hash_c993bcd052ca91b7";
  }

  if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_twins_ee_mask") {
    return #"hash_b6e912a5ed738902";
  }

  if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_grp_ee_mask") {
    return #"hash_480dbe8daaa80f05";
  }

  if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_loom_ride_ee_mask") {
    return #"hash_9e5a51317bb81344";
  }
}

function private function_a266026c6dc0aee4(var_cb8d5df0ecb3aa33) {
  spawnoptions = {};

  if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_hose_ee_mask") {
    spawnoptions.scale = 1.1;
    spawnoptions.tag = "j_head";
    spawnoptions.var_f68fc79b6c02dd07 = (1.1, -1, 0.25);
    spawnoptions.organgles = (0, 0, 0);
  } else if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_grp_ee_mask") {
    spawnoptions.scale = 0.5;
    spawnoptions.tag = "j_head";
    spawnoptions.var_f68fc79b6c02dd07 = (-6, 6, 0);
    spawnoptions.organgles = (0, 0, 0);
  } else if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_loom_ride_ee_mask") {
    spawnoptions.scale = 1.5;
    spawnoptions.tag = "j_head";
    spawnoptions.var_f68fc79b6c02dd07 = (11, 1.5, 0);
    spawnoptions.organgles = (0, 0, 0);
  } else if(var_cb8d5df0ecb3aa33 == "zmloot_scarab_twins_ee_mask") {
    spawnoptions.scale = 1.1;
    spawnoptions.tag = "j_head";
    spawnoptions.var_f68fc79b6c02dd07 = (1.1, -1, 0.25);
    spawnoptions.organgles = (0, 0, 0);
  }

  return spawnoptions;
}

function private function_2138597b31f236d3(mask) {
  self notify(#"hash_d9202d47a87e5173");
  self endon(#"hash_d9202d47a87e5173");
  self endon(#"death_or_disconnect", #"mask_removed");

  while(true) {
    if(self.var_242c89ca96990d82 || self isplayingxcam() || utility::ent_flag("scene_active")) {
      waitframe();
      continue;
    }

    if(self function_eb1c5f16d7237597()) {
      mask hidefromplayer(self);
    } else if(self getcamerathirdperson()) {
      mask showtoplayer(self);
      mask.third_person = 1;
    } else {
      mask.third_person = 0;
      mask hidefromplayer(self);
    }

    waitframe();
  }
}

function private function_be5e932592c69d4e(itembundle, item, autouse, var_981c264073bf1154) {
  level endon(#"game_ended");
  thread function_f69c1ce45fdcd43d(itembundle, item, autouse, var_981c264073bf1154);

  if(!level._effect["scarab_ee_masks_domain_expansion"] && !level._effect["scarab_ee_masks_domain_expansion_bounds"]) {
    level._effect["scarab_ee_masks_domain_expansion"] = loadfxasset("vfx_sat_levels_zm_scarab_ee_masks_domain_expansion");
    level._effect["scarab_ee_masks_domain_expansion_bounds"] = loadfxasset("vfx_sat_levels_zm_scarab_ee_domain_expansion_bounds");
    level._effect["scarab_ee_masks_domain_expansion_proj_kill"] = loadfxasset("vfx_sat_firefly_aether_shroud_torso_3p_purple");
  }
}

function private function_f69c1ce45fdcd43d(itembundle, item, autouse, var_981c264073bf1154) {
  self notify(#"hash_f7ba8af894e4053d");
  self endon(#"hash_f7ba8af894e4053d");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_6df713f21e9075d1.var_c8ac7c301731cadf = gettime();
  self.var_6df713f21e9075d1.var_c269289d98fec4d3 = 10;
  self.var_6df713f21e9075d1.var_a5f4c33c42ff709b = gettime();
  self.var_6df713f21e9075d1.var_faee80a8dad2f6e6 = 0;
  var_dea57b2cf49478ed = function_bfe98d949f05eaff();

  do {
    wait 0.1;
    timenow = gettime();
    isonground = function_bfe98d949f05eaff();

    if(isonground && !var_dea57b2cf49478ed) {
      self.var_6df713f21e9075d1.var_faee80a8dad2f6e6 = timenow + 1;
    }

    var_dea57b2cf49478ed = isonground;

    if(timenow <= self.var_6df713f21e9075d1.var_faee80a8dad2f6e6) {
      continue;
    }

    if(function_4ef2fe2a5398b858()) {
      self.var_6df713f21e9075d1.var_a5f4c33c42ff709b = timenow;
      continue;
    }

    if(self.var_6df713f21e9075d1.var_c269289d98fec4d3) {
      if(!level utility::time_has_passed(self.var_6df713f21e9075d1.var_c8ac7c301731cadf, self.var_6df713f21e9075d1.var_c269289d98fec4d3)) {
        continue;
      }
    } else if(!level utility::time_has_passed(self.var_6df713f21e9075d1.var_c8ac7c301731cadf, 60)) {
      continue;
    }

    if(!function_d960bde2539c3bf9()) {
      continue;
    }

    if(!level utility::time_has_passed(self.var_6df713f21e9075d1.var_a5f4c33c42ff709b, 3)) {
      timeleft = 3 - (timenow - self.var_6df713f21e9075d1.var_a5f4c33c42ff709b) * 0.001;

      iprintln("<dev string:x24>" + timeleft);

      continue;
    }

    if(level.var_790317d5e6e353b3.var_405ba86a0a3065d9 && level.var_790317d5e6e353b3.var_405ba86a0a3065d9 utility::ent_flag("is_in_lowering_sequence") && distancesquared(self.origin, level.var_790317d5e6e353b3.var_405ba86a0a3065d9.origin) <= squared(525)) {
      level thread utility::draw_circle(level.var_790317d5e6e353b3.var_405ba86a0a3065d9.origin, 525, (0, 0, 0), 1, 1, 100);

      continue;
    }

    if(self.var_6df713f21e9075d1.var_c269289d98fec4d3) {
      self.var_6df713f21e9075d1.var_c269289d98fec4d3 = undefined;
    }

    self.var_6df713f21e9075d1.var_c8ac7c301731cadf = timenow;
    thread function_48a59c3c2f5c9709(timenow);
  }
  while(utility::ent_flag(itembundle.ref + "_worn") && self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref == "zmloot_scarab_hose_ee_mask");
}

function private function_bfe98d949f05eaff() {
  return self isonground() || vehicle::is_in_vehicle(1) || self isonladder() || self isswimming();
}

function private function_4ef2fe2a5398b858() {
  if(self issprintsliding()) {
    return true;
  }

  if(!self isonground() || self isdiving()) {
    return true;
  }

  if(self isremotecontrolling()) {
    return (self function_fadc0f718a6cfc84() || self function_503eb5c7a65c252f() || self function_840406ca91ace7b8() != (0, 0, 0));
  }

  if(self getnormalizedmovement() != (0, 0, 0)) {
    return true;
  }

  return false;
}

function private function_d960bde2539c3bf9() {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self, undefined, 1)) {
    return false;
  }

  if(self isnoclip() || self isufo()) {
    return false;
  }

  if(!isalive(self)) {
    return false;
  }

  if(self isonascender()) {
    return false;
  }

  if(self isjumping()) {
    return false;
  }

  if(!function_bfe98d949f05eaff()) {
    return false;
  }

  if(self islaststandinvulnerable()) {
    return false;
  }

  vehicle = vehicle::get_vehicle();

  if(isDefined(vehicle)) {
    return false;
  }

  return true;
}

function private function_48a59c3c2f5c9709(var_c8ac7c301731cadf) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref != "zmloot_scarab_hose_ee_mask") {
    return;
  }

  var_c3a306a8b444a7fb = utility::spawn_model("tag_origin", self gettagorigin("tag_origin"), self.angles);
  var_c3a306a8b444a7fb playsoundonmovingent(#"hash_95075184eb401f0a");
  var_c3a306a8b444a7fb thread utility::play_loop_sound_on_entity(#"hash_b1a19591ce8feec", (0, 0, 20));
  playFXOnTag(utility::getfx("scarab_ee_masks_domain_expansion"), var_c3a306a8b444a7fb, "tag_origin");
  playFXOnTag(utility::getfx("scarab_ee_masks_domain_expansion_bounds"), var_c3a306a8b444a7fb, "tag_origin");
  var_c3a306a8b444a7fb thread function_9147eac76f0680e4(self, var_c8ac7c301731cadf);
  var_ef7ea34bb57c2cff = self.var_bba1e16138d312c8;
  self.var_bba1e16138d312c8 = &function_e789590599867ea6;
  var_79364e3d44d3b80d = self.var_a48163c16d11e1b1;
  self.var_a48163c16d11e1b1 = &function_a01280595b8b126f;
  var_a32b010c168750aa = 0;

  level thread utility::draw_circle(var_c3a306a8b444a7fb.origin, 190, (0, 0, 0), 1, 1, 500);

  while(var_c3a306a8b444a7fb) {
    wait 0.1;

    if(!var_c3a306a8b444a7fb) {
      break;
    }

    var_c83b287028a279f9 = distancesquared(self.origin, var_c3a306a8b444a7fb.origin);

    if(var_c83b287028a279f9 > 36100) {
      var_c3a306a8b444a7fb thread function_5ccf2d3e03ebc350(self);
      break;
    }

    if(self.armorhealth < self.maxarmorhealth) {
      var_12454f0b928bc1d6 = armor::function_7cab715322b410f3();
      var_575fa5fcfb8b6b1c = level.zombie_augments[#"hash_c19daf76052d7c24"].var_840d64e41ac5801a ?? 8;
      var_12454f0b928bc1d6 += var_575fa5fcfb8b6b1c;
      armor::setarmorhealth(var_12454f0b928bc1d6);

      if(self.var_9ef5dcd22c39f926) {
        thread namespace_74c85f0ddf2d285f::function_ea0fcb86e1a69395();
      }

      if(!var_a32b010c168750aa) {
        var_a32b010c168750aa = 1;
        thread utility::play_loop_sound_on_entity("evt_scarab_mask_skull_heal_lp", (0, 0, 64));
      }
    } else {
      var_a32b010c168750aa = 0;
      self notify("stop sound" + "evt_scarab_mask_skull_heal_lp");
    }

    foreach(var_3dcaeb9b8d313c0f in level.grenades) {
      if(!isDefined(var_3dcaeb9b8d313c0f) || var_3dcaeb9b8d313c0f.exploding) {
        continue;
      }

      var_d406ef2303b98fd6 = distancesquared(var_3dcaeb9b8d313c0f.origin, var_c3a306a8b444a7fb.origin);

      if(var_d406ef2303b98fd6 > 40000) {
        continue;
      }

      var_ff9ae945684e153a = !var_3dcaeb9b8d313c0f.owner && var_3dcaeb9b8d313c0f.classname == "grenade" ? getmissileowner(var_3dcaeb9b8d313c0f) : var_3dcaeb9b8d313c0f.owner;

      if(isPlayer(var_ff9ae945684e153a)) {
        continue;
      }

      if(var_ff9ae945684e153a.team != zm_utility::function_bd2c15d9f0354e97()) {
        continue;
      }

      var_3dcaeb9b8d313c0f setCanDamage(0);
      var_3dcaeb9b8d313c0f.exploding = 1;
      var_3dcaeb9b8d313c0f stopsounds();
      var_e412fdd77e29ef3f = utility::spawn_model("tag_origin", var_3dcaeb9b8d313c0f.origin, var_3dcaeb9b8d313c0f.angles);
      playFXOnTag(utility::getfx("scarab_ee_masks_domain_expansion_proj_kill"), var_e412fdd77e29ef3f, "tag_origin");
      var_e412fdd77e29ef3f thread utility::function_439f7faeb95d2028(0.5);
      var_3dcaeb9b8d313c0f delete();
    }
  }

  self.var_bba1e16138d312c8 = var_ef7ea34bb57c2cff;
  self.var_a48163c16d11e1b1 = var_79364e3d44d3b80d;
  var_a32b010c168750aa = 0;
  self notify("stop sound" + "evt_scarab_mask_skull_heal_lp");
}

function private function_e789590599867ea6(damage, attacker, means_of_death, var_13003337d263b816) {
  return damage * 0.8;
}

function private function_a01280595b8b126f(damage, eattacker, smeansofdeath) {
  return damage * 0.5;
}

function private function_9147eac76f0680e4(player, var_c8ac7c301731cadf) {
  level endon(#"game_ended");
  self endon(#"death");
  currentround = zm_utility::get_round_number();
  var_633489ee645e852b = int(namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", currentround));
  var_e71a91736918de1b = var_633489ee645e852b;
  var_1743d7de6d5bd6bf = 0;
  var_a8dbffa306ec9e71 = 40;
  var_ed0d0651a82b76e3 = var_a8dbffa306ec9e71 * 0.25;
  var_4454dfeae7294a9 = zm_round_spawning::function_f8f9048f8658271c();

  while(!level utility::time_has_passed(var_c8ac7c301731cadf, 10) && var_1743d7de6d5bd6bf < var_a8dbffa306ec9e71) {
    var_40465bf1f7337a23 = getaiarrayinradius(self.origin, 190);
    var_bc29a9fa1201b0a0 = player.origin ?? self.origin;
    var_cd7f665bf1755878 = utility::get_array_of_closest(var_bc29a9fa1201b0a0, var_40465bf1f7337a23);

    foreach(zombie in var_cd7f665bf1755878) {
      if(!level zm_utility::function_b93288512cab9b8c(zombie)) {
        continue;
      }

      if(zombie.aicategory == "boss" || zombie.aicategory == "hvt") {
        continue;
      }

      if(zombie status_effects::function_fa35fc2723e956eb("burn", "domain_expansion")) {
        continue;
      }

      if(zombie.var_65de3f7c461c1611 && zombie val::get("ignoreall")) {
        continue;
      }

      if(var_4454dfeae7294a9 > 0 && var_1743d7de6d5bd6bf >= var_4454dfeae7294a9 - 1) {
        continue;
      }

      if(var_1743d7de6d5bd6bf >= var_ed0d0651a82b76e3) {
        var_7dff4eed3b9fde2c = var_633489ee645e852b * 0.75;
        var_a77a7baed79d52a2 = var_7dff4eed3b9fde2c / 5;
      } else if(var_1743d7de6d5bd6bf >= var_ed0d0651a82b76e3 * 0.5) {
        var_a77a7baed79d52a2 = var_e71a91736918de1b / 5;
      } else {
        var_a77a7baed79d52a2 = var_e71a91736918de1b;
      }

      eattacker = isalive(player) ? player : self;
      zombie thread effect_burn::burn(5, var_a77a7baed79d52a2, 1, eattacker, "domain_expansion", undefined, undefined, "purple_fire", 1, undefined, 1);
      zombie playLoopSound("evt_scarab_mask_skull_burning_lp");
      var_1743d7de6d5bd6bf++;

      if(var_1743d7de6d5bd6bf >= var_a8dbffa306ec9e71) {
        break;
      }
    }

    waitframe();
  }

  thread function_5ccf2d3e03ebc350(player);
}

function private function_5ccf2d3e03ebc350(player) {
  stopFXOnTag(utility::getfx("scarab_ee_masks_domain_expansion"), self, "tag_origin");
  stopFXOnTag(utility::getfx("scarab_ee_masks_domain_expansion_bounds"), self, "tag_origin");
  thread utility::function_439f7faeb95d2028(1);
  var_4454dfeae7294a9 = zm_round_spawning::function_f8f9048f8658271c();
  var_3de11b9b30112a0d = 0;
  var_677ba767edf628a = getaiarrayinradius(self.origin, 142);

  foreach(zombie in var_677ba767edf628a) {
    if(!level zm_utility::function_b93288512cab9b8c(zombie)) {
      continue;
    }

    if(zombie.aicategory == "elite" || zombie.aicategory == "boss" || zombie.aicategory == "hvt") {
      continue;
    }

    if(zombie.var_65de3f7c461c1611 && zombie val::get("ignoreall")) {
      continue;
    }

    if(var_4454dfeae7294a9 > 0 && var_3de11b9b30112a0d >= var_4454dfeae7294a9 - 1) {
      continue;
    }

    var_3de11b9b30112a0d++;
    zombie thread function_5bbe1675085316ab(player);
  }

  var_40465bf1f7337a23 = getaiarrayinradius(self.origin, 238);

  foreach(zombie in var_40465bf1f7337a23) {
    if(!level zm_utility::function_b93288512cab9b8c(zombie)) {
      continue;
    }

    if(zombie.aicategory == "boss" || zombie.aicategory == "hvt") {
      continue;
    }

    if(zombie.var_fe24d9e9f6bab2d4) {
      continue;
    }

    zombie thread zombie_stun::stun_ai(3);
    zombie utility::function_32b24db3127bff40("burned_purple", "burned_on");
    zombie utility::delaythread(3, &utility::function_32b24db3127bff40, "burned_purple", "burned_on");
  }
}

function private function_5bbe1675085316ab(player) {
  self endon(#"death");
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  self.var_fe24d9e9f6bab2d4 = 1;
  zombie_stun::stun_ai(100);
  utility::function_32b24db3127bff40("burned_purple", "burned_on");
  wait randomfloatrange(0.5, 1);

  if(isalive(self) && !self.magic_bullet_shield && !val::get("damageshield")) {
    self dodamage(self.health, self.origin, player, undefined, "MOD_ELEMENTAL_FIRE", level.weaponnone, "none", undefined, 536936448);
  }
}

function private function_a4dbbca8a7645b28(itembundle, item, autouse, var_981c264073bf1154) {}

function private function_894778c2ddf8d448(itembundle, item, autouse, var_981c264073bf1154) {
  if(!isDefined(self.var_6df713f21e9075d1.var_847fe40d015151bb)) {
    self.var_6df713f21e9075d1.var_847fe40d015151bb = 0;
  }

  if(!level callback::exists(#"on_ai_killed", &function_25835a577e3cfb99)) {
    level callback::add(#"on_ai_killed", &function_25835a577e3cfb99);
  }

  thread function_9e79e61ff0287a62(itembundle);
}

function private function_9e79e61ff0287a62(itembundle) {
  self notify(#"hash_22c15c31f8971d25");
  self endon(#"hash_22c15c31f8971d25");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self waittill(#"mask_removed");

  if(level callback::exists(#"on_ai_killed", &function_25835a577e3cfb99)) {
    level callback::remove(#"on_ai_killed", &function_25835a577e3cfb99);
  }
}

function private function_25835a577e3cfb99(params) {
  if(!isPlayer(params.eattacker)) {
    return;
  }

  player = params.eattacker;

  if(self.var_fb70d1836134a225) {
    level thread function_e8cfd118cf3d1ca2(player, self.origin, self.var_5f0553e4f7ab47f7);
  }
}

function private function_e8cfd118cf3d1ca2(player, var_7285fdc0affbf060, var_f9a4774628fedae0 = 0) {
  level endon(#"game_ended");
  player.var_6df713f21e9075d1.var_847fe40d015151bb = gettime();
  self.var_fb70d1836134a225 = undefined;
  self.var_5f0553e4f7ab47f7 = undefined;
  s_scene = spawnStruct();
  s_scene.origin = var_7285fdc0affbf060;
  var_c2914619b3afef50 = vectorNormalize(player.origin - var_7285fdc0affbf060);
  s_scene.angles = (0, vectortoangles(var_c2914619b3afef50)[1], 0);
  playFX(utility::getfx("twins_ee_spawn"), s_scene.origin);
  var_f9e408018eaa89f7 = spawnscriptable(%"ammomod_proc_deadwire_lightning_strike", s_scene.origin);
  playsoundatpos(s_scene.origin + (0, 0, 75), #"hash_f55d02ed9cf27f90");
  var_a973697b8fe90e80 = getplayersinradius(s_scene.origin, 500);

  foreach(nearby_player in var_a973697b8fe90e80) {
    nearby_player playRumbleOnEntity("damage_light");
    nearby_player earthquakeforplayer(0.5, 0.75, s_scene.origin, 500);
  }

  var_bb8c2c9d1273f881 = getaiarrayinradius(s_scene.origin, 60);

  foreach(zombie in var_bb8c2c9d1273f881) {
    if(!level zm_utility::function_b93288512cab9b8c(zombie)) {
      continue;
    }

    if(zombie.aicategory == "boss" || zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special") {
      continue;
    }

    zombie thread function_3be6b9f92f671119(player);
    waitframe();
  }

  s_scene thread scene::play(undefined, "dance_idle", "sat_cin_zm_vig_fly_sisters_dance");
  s_scene.var_fe9ebcd9161bbae8 = s_scene scene::get_entities();

  foreach(mdl in s_scene.var_fe9ebcd9161bbae8) {
    mdl.var_2fc3a5fb762afb6e = 1;
    mdl utility::function_7c10ea82c1e305b8("reveal", "invisible");
    mdl utility::function_7c10ea82c1e305b8("reveal", "reveal_in");
    mdl castshadows();
  }

  wait 0.2;
  a_zombies = getaiarrayinradius(s_scene.origin, 275);
  a_zombies = utility::get_array_of_closest(s_scene.origin, a_zombies);
  var_7cddfafb89c12598 = [];

  foreach(zombie in a_zombies) {
    if(!level zm_utility::function_b93288512cab9b8c(zombie)) {
      continue;
    }

    if(zombie.aicategory == "boss" || zombie.aicategory == "hvt" || zombie.aicategory == "elite" || zombie.aicategory == "special") {
      continue;
    }

    var_7cddfafb89c12598[var_7cddfafb89c12598.size] = zombie;

    if(var_7cddfafb89c12598.size >= 12) {
      break;
    }
  }

  if(var_f9a4774628fedae0) {
    level utility::delaythread(0.6, &function_8dec968223f4f8ee, player, s_scene.var_fe9ebcd9161bbae8);
  }

  foreach(zombie in var_7cddfafb89c12598) {
    zombie thread function_7905b4dc09852f6d(player, s_scene.origin);
    wait randomfloatrange(0.05, 0.15);
  }

  wait 0.75;

  foreach(mdl in s_scene.var_fe9ebcd9161bbae8) {
    mdl utility::function_7c10ea82c1e305b8("reveal", "reveal_out");
    mdl dontcastshadows();
  }

  wait 3;

  foreach(mdl in s_scene.var_fe9ebcd9161bbae8) {
    mdl delete();
  }

  s_scene scene::stop();

  if(var_f9e408018eaa89f7) {
    var_f9e408018eaa89f7 freescriptable();
  }
}

function private function_7905b4dc09852f6d(player, var_7e3ef9239e5b0313) {
  level endon(#"game_ended");
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;

  if(isalive(self) && !self.magic_bullet_shield && !val::get("damageshield")) {
    val::set("ww_quest_a_p", "damage", 0);
    utility::function_32b24db3127bff40("scarab_mask_ee", "twins_mask_on");

    if(utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", "disciple_injection_grabbed")) {
      thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("disciple_injection_grabbed", "grabbed_end", self.origin, self.angles, undefined, 1);
      wait 0.15;
    }

    var_eabf46d6bd414c00 = utility::spawn_model("tag_origin", self.origin, self.angles);
    self linkTo(var_eabf46d6bd414c00, "tag_origin");
    var_eabf46d6bd414c00 moveTo(var_eabf46d6bd414c00.origin + (0, 0, 30), 1, 0.4);
    wait 1;

    if(!isalive(self)) {
      return;
    }

    self unlink();

    if(var_eabf46d6bd414c00) {
      var_eabf46d6bd414c00 delete();
    }

    var_f367f9d3b8965d26 = self.origin;

    if(namespace_61dff66555a7651d::function_4c732b58646bcdb8("head")) {
      namespace_61dff66555a7651d::function_317b7e2ce1f441ed(1, undefined, "head");
    }

    self kill();
    var_24ed309d808c077a = self getcorpseentity();

    if(var_24ed309d808c077a) {
      v_dir = var_f367f9d3b8965d26 - var_7e3ef9239e5b0313;
      v_dir = (v_dir[0], v_dir[1], 0);
      v_dir = vectorNormalize(v_dir);
      var_3a08540ddb5890a9 = randomintrange(6000, 10000);
      var_12bed86b076c8833 = v_dir[0] * var_3a08540ddb5890a9 + randomintrange(-800, 800);
      var_12bed76b076c8600 = v_dir[1] * var_3a08540ddb5890a9 + randomintrange(-800, 800);
      var_12beda6b076c8c99 = randomintrange(6000, 9000);
      var_24ed309d808c077a startragdollfromimpact("torso_lower", (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99));
    }

    if(!isalive(self) && isPlayer(player)) {
      params = spawnStruct();
      params.scoreevent = #"hash_a2a24b22126a6bac";
      player callback::callback("zombie_score_event", params);
    }
  }
}

function private function_3be6b9f92f671119(player) {
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;

  if(namespace_61dff66555a7651d::function_4c732b58646bcdb8("head")) {
    namespace_61dff66555a7651d::function_317b7e2ce1f441ed(1, undefined, "head");
  }

  wait 0.15;

  if(isalive(self) && !self.magic_bullet_shield && !val::get("damageshield")) {
    self kill();

    if(!isalive(self) && isPlayer(player)) {
      params = spawnStruct();
      params.scoreevent = #"hash_a2a24b22126a6bac";
      player callback::callback("zombie_score_event", params);
    }
  }
}

function private function_d1c7e6fd3014be37(player) {
  if(!isalive(player)) {
    return false;
  }

  if(!utility::percent_chance(50)) {
    return false;
  }

  if(!isDefined(player.var_6df713f21e9075d1.var_7be1cad029c59a9a)) {
    player.var_6df713f21e9075d1.var_7be1cad029c59a9a = 0;
  }

  if(!level utility::time_has_passed(player.var_6df713f21e9075d1.var_7be1cad029c59a9a, 120)) {
    return false;
  }

  return true;
}

function private function_8dec968223f4f8ee(player, var_fe9ebcd9161bbae8) {
  player.var_6df713f21e9075d1.var_7be1cad029c59a9a = gettime();

  if(utility::cointoss()) {
    var_fe9ebcd9161bbae8[0] thread dialogue::say(#"hash_b28e50ef9b2ee459");
    return;
  }

  var_fe9ebcd9161bbae8[1] thread dialogue::say(#"hash_5ee739a323e20512");
}

function private function_27ae098dd3b2a437(player) {
  if(player.var_6df713f21e9075d1.var_73e37bf886655ce7.ref != "zmloot_scarab_twins_ee_mask") {
    return false;
  }

  if(!level utility::time_has_passed(player.var_6df713f21e9075d1.var_847fe40d015151bb, getdvarint(@ "hash_806af5ea750623", 120))) {
    return false;
  }

  if(!utility::percent_chance(20)) {
    return false;
  }

  return true;
}

function private function_8029992d67c074e8(params) {
  player = params.eattacker;

  if(!isPlayer(player) || !params.biscritical || self.aicategory != "normal") {
    return true;
  }

  if(params.smeansofdeath == "MOD_GRENADE_SPLASH" || params.smeansofdeath == "MOD_EXPLOSIVE" || params.smeansofdeath == "MOD_MELEE") {
    return true;
  }

  if(!function_27ae098dd3b2a437(player)) {
    return true;
  }

  self.var_fb70d1836134a225 = 1;

  if(!function_d1c7e6fd3014be37(player)) {
    return true;
  }

  self.var_5f0553e4f7ab47f7 = 1;
  return false;
}

function private function_4fc9f4c779ae989(itembundle, item, autouse, var_981c264073bf1154) {
  thread function_c3bfb7557f083cbc();
  zombie_utils::function_dfae6a5bd222c586(&function_89c0f32f87519a07);
}

function private function_c3bfb7557f083cbc() {
  self endon(#"disconnected");
  utility::waittill_any("mask_removed", "death");

  if(self) {
    zombie_utils::function_10c0c35c21e3ed9d(&function_89c0f32f87519a07);
  }
}

function private function_89c0f32f87519a07(params) {
  damage = params.idamage ?? 0;

  if(isPlayer(params.eattacker)) {
    if(params.biscritical && (self.subclass == "zombie_loom" || self.subclass == "zombie_loom_minion")) {
      damage = int(damage * 1.5);
    }
  }

  return damage;
}

function private function_58393cd8ef668279() {
  if(self.var_6df713f21e9075d1.var_73e37bf886655ce7) {
    self.var_6df713f21e9075d1.var_b2a6177426a92fea = self.var_6df713f21e9075d1.var_73e37bf886655ce7;

    if(self.var_6df713f21e9075d1.var_536177437db76a1f) {
      self.var_6df713f21e9075d1.var_536177437db76a1f delete();
    }

    var_2d48603fc12163f8 = 0;

    foreach(PEDESTAL in level.var_8d077fe0fe487b26) {
      if(PEDESTAL.script_noteworthy == self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref) {
        var_2d48603fc12163f8 = PEDESTAL;
        break;
      }
    }

    if(var_2d48603fc12163f8) {
      var_2d48603fc12163f8 function_9966a4b0003d61b5(self.var_6df713f21e9075d1.var_73e37bf886655ce7, self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref);
    } else {
      spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
      var_bbd7d44950a15fc = common_item::function_61c2c0251e742ffd(self.var_6df713f21e9075d1.var_73e37bf886655ce7, undefined, spawnoptions);
      var_bbd7d44950a15fc.disable_dragged = 1;
    }

    level utility::flag_clear(var_bbd7d44950a15fc.type + "_worn");
    utility::ent_flag_clear(var_bbd7d44950a15fc.type + "_worn");
    self notify(#"mask_removed");
    self.var_6df713f21e9075d1.var_73e37bf886655ce7 = undefined;
  }
}

function private on_player_death(params) {
  function_58393cd8ef668279();
}

function private on_player_disconnect(params) {
  function_58393cd8ef668279();
}

function function_9966a4b0003d61b5(mask, ref = "none") {
  x_offset = 0;
  z_offset = 0;
  angles_offset = (0, 0, 0);

  switch (ref) {
    case #"hash_6d7a7c0d4b7602a7":
      z_offset = 32;
      x_offset = -2;
      angles_offset = (0, -90, 0);
      break;
    case #"hash_51a2edfbee05bdb5":
      z_offset = 32;
      x_offset = -2;
      angles_offset = (0, 90, 0);
      break;
    case #"hash_94213e23c1c2bc15":
      z_offset = 26;
      break;
    case #"hash_9865b9ac4258261a":
      z_offset = 36;
      break;
    case #"hash_db653a4972b3c13b":
      z_offset = 0;
      break;
    default:
      z_offset = 0;
      break;
  }

  spawn_origin = (self.origin[0] + x_offset, self.origin[1], self.origin[2] + z_offset);
  spawnoptions = common_item::function_bc5ff2958b71a708(spawn_origin, self.angles + angles_offset);
  spawnoptions.var_fd47e835523b473f = 1;
  item = common_item::function_61c2c0251e742ffd(mask, undefined, spawnoptions);
  item.disable_dragged = 1;
  return item;
}

function private on_ride_loom(params) {
  if(!self.var_7b7afedd2e59d610) {
    self.var_7b7afedd2e59d610 = 1;
    player_banter::function_3b5ae9db63bad39(#"hash_c6050a812e98ed37", [self]);
  }
}

function function_faa069b7f7b34ab() {
  foreach(PEDESTAL in level.var_8d077fe0fe487b26) {
    if(PEDESTAL.script_noteworthy == "zmloot_scarab_hose_ee_mask") {
      PEDESTAL function_9966a4b0003d61b5(%"hash_23072e51581351dc", "zmloot_scarab_hose_ee_mask");
      continue;
    }

    if(PEDESTAL.script_noteworthy == "zmloot_scarab_twins_ee_mask") {
      PEDESTAL function_9966a4b0003d61b5(%"hash_6ddbae43b1c907d8", "zmloot_scarab_twins_ee_mask");
      continue;
    }

    if(PEDESTAL.script_noteworthy == "zmloot_scarab_grp_ee_mask") {
      PEDESTAL function_9966a4b0003d61b5(%"hash_47c51773059c4144", "zmloot_scarab_grp_ee_mask");
      continue;
    }

    if(PEDESTAL.script_noteworthy == "zmloot_scarab_loom_ride_ee_mask") {
      PEDESTAL function_9966a4b0003d61b5(%"hash_505813c990ca9a5b", "zmloot_scarab_loom_ride_ee_mask");
    }
  }
}

function function_208e6a667e0cc7eb(params) {
  spawnoptions = common_item::function_65c7b093a7001815((level.players[0].origin[0], level.players[0].origin[1], level.players[0].origin[2] + 64), level.players[0].angles);
  spawnoptions.var_fd47e835523b473f = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_23072e51581351dc", undefined, spawnoptions);
  item.disable_dragged = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_6ddbae43b1c907d8", undefined, spawnoptions);
  item.disable_dragged = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_47c51773059c4144", undefined, spawnoptions);
  item.disable_dragged = 1;
  item = common_item::function_61c2c0251e742ffd(%"hash_505813c990ca9a5b", undefined, spawnoptions);
  item.disable_dragged = 1;
}

function function_13875aa3cfb64545() {
  devgui::function_9082edeb5db93280("<dev string:x45>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x58>", "<dev string:x64>", &function_faa069b7f7b34ab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x95>", &function_208e6a667e0cc7eb);
  devgui::function_77df7fe7dd273e10();
}

# /