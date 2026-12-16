/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\field_upgrades\field_upgrades_aether_shroud.gsc
*****************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using script_4f9ce8d249a99f4a;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\supers;

#namespace namespace_990f4bbf2f40eb8a;

function private autoexec __init__system__() {
  system::register(#"aether_shroud", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_aether_shroud");

  if(!isDefined(superbundle)) {
    return;
  }

  var_41bf192ada44559a = superbundle.var_1b41e5673800aa21;
  var_d881ff74de58de57 = superbundle.var_8eb1b6b613d4c005;
  var_9d9c7b953ee02aac = superbundle.var_fbc87e444b409bba;
  level._effect["aether_shroud_1p_effect"] = loadfxasset(var_41bf192ada44559a ?? "");
  level._effect["aether_shroud_3p_head_effect"] = loadfxasset(var_d881ff74de58de57 ?? "");
  level._effect["aether_shroud_3p_torso_effect"] = loadfxasset(var_9d9c7b953ee02aac ?? "");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_aether_shroud", &function_b6f939879ac8816a, &function_f10e1420d85981cb, &function_c7e691ce4cbee987, &function_63c791098b816b7, undefined, &function_b6f939879ac8816a);

  if(!isDefined(level.var_6f847c531576ce6b)) {
    level.var_6f847c531576ce6b = [];
  }

  if(!isDefined(level.var_1eb7c7e5ddc66725)) {
    level.var_1eb7c7e5ddc66725 = [];
  }

  scene::function_85b13b837056bc8b(&function_406825b10cce6821);
  level callback::add(#"on_ai_killed_medal", &on_killed_medal);
  level callback::add(#"hash_8a9074faaf7b732f", &function_4ea1276a2675c751);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4d>");
  devgui::add_devgui_command("<dev string:x7c>", "<dev string:x92>");
  devgui::function_77df7fe7dd273e10();
}

function function_406825b10cce6821() {
  foreach(player in level.players) {
    if(player utility::ent_flag("aether_shroud_in_use")) {
      player function_63c791098b816b7();
    }
  }
}

function function_b6f939879ac8816a() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"aether_shroud_extension")) {
    base_duration = field_upgrades::function_5f728868b18ef0c0("super_aether_shroud", #"usetime");

    if(!isDefined(base_duration)) {
      base_duration = 8;
    }

    self.var_87e9b1896b9a4e5f = base_duration;
    var_68ed3aee0ade8b7 = base_duration + base_duration * (level.zombie_augments[#"aether_shroud_extension"].var_756d4b57563470dc ?? 0);
    self.super.staticdata.usetime = var_68ed3aee0ade8b7;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"aether_shroud_high_capacity") && !isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::giveperk("specialty_overcharge_field_upgrade");
  }
}

function function_f10e1420d85981cb() {
  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"aether_shroud_high_capacity") && isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    perk::removeperk("specialty_overcharge_field_upgrade");
  }
}

function function_fc2c22d3c418e1c4(v_position, n_radius, var_3e8ffd1c444a5a2a) {
  var_9f829dd4984d562e = spawnStruct();
  var_9f829dd4984d562e.v_position = v_position;
  var_9f829dd4984d562e.n_radius = n_radius;
  var_9f829dd4984d562e.var_3e8ffd1c444a5a2a = var_3e8ffd1c444a5a2a;

  if(!isDefined(level.var_6f847c531576ce6b)) {
    level.var_6f847c531576ce6b = [];
  }

  level.var_6f847c531576ce6b[level.var_6f847c531576ce6b.size] = var_9f829dd4984d562e;
}

function function_8c8f958e252e459a(var_3e8ffd1c444a5a2a) {
  if(isarray(level.var_6f847c531576ce6b)) {
    var_e6552cdce29c2c5a = [];

    foreach(var_9f829dd4984d562e in level.var_6f847c531576ce6b) {
      if(var_9f829dd4984d562e.var_3e8ffd1c444a5a2a == var_3e8ffd1c444a5a2a) {
        if(!isDefined(var_e6552cdce29c2c5a)) {
          var_e6552cdce29c2c5a = [];
        }

        var_e6552cdce29c2c5a[var_e6552cdce29c2c5a.size] = var_9f829dd4984d562e;
      }
    }

    foreach(var_ea67a78dc7ca05be in var_e6552cdce29c2c5a) {
      level.var_6f847c531576ce6b = arrayremove(level.var_6f847c531576ce6b, var_ea67a78dc7ca05be);
    }
  }
}

function function_389c71a28c63b4e6(var_97295a559c409ff5) {
  if(isstring(var_97295a559c409ff5)) {
    var_97295a559c409ff5 = getEnt(var_97295a559c409ff5, #targetname);
  }

  if(isent(var_97295a559c409ff5)) {
    if(!isDefined(level.var_1eb7c7e5ddc66725)) {
      level.var_1eb7c7e5ddc66725 = [];
    }

    level.var_1eb7c7e5ddc66725[level.var_1eb7c7e5ddc66725.size] = var_97295a559c409ff5;
  }
}

function function_d14f1f669499ab41(var_97295a559c409ff5) {
  if(isstring(var_97295a559c409ff5)) {
    var_97295a559c409ff5 = getEnt(var_97295a559c409ff5, #targetname);
  }

  if(isent(var_97295a559c409ff5)) {
    level.var_1eb7c7e5ddc66725 = arrayremove(level.var_1eb7c7e5ddc66725, var_97295a559c409ff5);
  }
}

function function_c7e691ce4cbee987() {
  if(isDefined(level.var_926e98bf69477553["super_aether_shroud"])) {
    var_beb93023240c5eee = level.var_926e98bf69477553["super_aether_shroud"].offhandweapon;
    thread function_bc842998963a71c6(var_beb93023240c5eee);
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_beb93023240c5eee, "super_aether_shroud");

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        self setscriptablepartstate("wand_fx", "wand_on_aether_shroud", 0);
      }

      thread function_1136ead1ffb2b240();
      return true;
    }
  }

  return false;
}

function private function_bc842998963a71c6(weapon_name) {
  self notify(#"hash_31aad48d50f1a739");
  self endon(#"hash_31aad48d50f1a739");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"end_aether_shroud");
  self waittill(#"last_stand_enter");
  var_103f58f9a150596a = makeweapon(weapon_name);
  wait var_103f58f9a150596a.firetime;
  waitframe();

  if(utility::ent_flag("aether_shroud_in_use")) {
    thread function_63c791098b816b7();
  }
}

function private function_27d8618a2a5e0659() {
  self notify(#"hash_f3f2c135cd4fff7b");
  self endon(#"hash_f3f2c135cd4fff7b");
  self endon(#"end_aether_shroud", #"death_or_disconnect");
  self waittill(#"weapon_fired");
  thread supers_mp::superusefinished();
}

function function_63c791098b816b7(fromdeath, attacker) {
  self notify(#"end_aether_shroud");
  utility::ent_flag_clear("field_upgrade_in_use");
  utility::ent_flag_clear("aether_shroud_in_use");
  params = {
    #var_4ce2be89357100be: self.var_f9bb8b067e21f9a6 ?? 0, #player: self
  };
  callback::callback("aether_shroud_ended", params);
  callback::callback("field_upgrade_ended", {
    #ref: "super_aether_shroud"});

  if(self.var_f9bb8b067e21f9a6 >= 5) {
    if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
      utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_aether_shroud_success");
    }
  }

  self.var_f9bb8b067e21f9a6 = undefined;
  return false;
}

function function_1136ead1ffb2b240() {
  self endon(#"disconnect");
  utility::ent_flag_init("field_upgrade_in_use");
  utility::ent_flag_set("field_upgrade_in_use");
  utility::ent_flag_init("aether_shroud_in_use");
  utility::ent_flag_set("aether_shroud_in_use");
  self.var_1136ead1ffb2b240 = 1;
  var_dc58879cfee40e71 = level.superglobals.staticsuperdata["super_aether_shroud"].usetime;
  params = {
    #duration: var_dc58879cfee40e71, #player: self
  };
  callback::callback("aether_shroud_started", params);

  if(self.var_568623dc77af5450) {
    self.var_568623dc77af5450 = undefined;
    postfxbundle = level.var_926e98bf69477553["super_aether_shroud"].var_67f9d640c30063e7;
    pbgpostfxbundleend(self, postfxbundle);
  }

  if(isDefined(level.var_83d22984577c2e1c)) {
    self[[level.var_83d22984577c2e1c]](1);
  } else {
    val::set("aether_shroud", "ignoreme", 1);
  }

  val::set("aether_shroud", "allow_grab", 0);
  thread function_e4cf58e5cd81aa53();

  if(level.var_926e98bf69477553["super_aether_shroud"].var_31de3b2154460b4) {
    var_d7f262dcf07a14c5 = level.sharedfuncs[#"player"][#"hash_104a5cd5cbb639b6"];
    var_64473ee4dca213c1 = level.sharedfuncs[#"player"][#"hash_64b07f4926bae8f8"];

    if(var_d7f262dcf07a14c5 && var_64473ee4dca213c1) {
      self[[var_d7f262dcf07a14c5]]();
      thread function_27d8618a2a5e0659();
    }
  }

  var_efc80e8d3a6c9b8 = utility::waittill_any_timeout(100, "last_stand_enter", "death", "end_aether_shroud");

  if(var_64473ee4dca213c1) {
    self[[var_64473ee4dca213c1]]();
  }

  if(isDefined(level.var_83d22984577c2e1c)) {
    self[[level.var_83d22984577c2e1c]](0);
  }

  val::reset_all("aether_shroud");
  thread function_a77d049ba5227e1f();
  self.var_1136ead1ffb2b240 = undefined;
  utility::ent_flag_clear("field_upgrade_in_use");
  utility::ent_flag_clear("aether_shroud_in_use");
}

function function_ee25e63da29db8ca() {
  curweap = self getcurrentprimaryweapon();
  total_ammo = self getammocount(curweap);
  clip_size = int(min(total_ammo, weaponclipsize(curweap)));
  var_310403950a4736a3 = total_ammo - clip_size;

  if(var_310403950a4736a3 < 0) {
    var_310403950a4736a3 = 0;
    clip_size = total_ammo;
  }

  self setweaponammoclip(curweap, clip_size);
  self setweaponammostock(curweap, var_310403950a4736a3);
}

function function_e4cf58e5cd81aa53() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"end_aether_shroud");
  thread function_7127962beb951ae();
  postfxbundle = level.var_926e98bf69477553["super_aether_shroud"].var_67f9d640c30063e7;
  pbgpostfxbundlestart(self, postfxbundle);
  waitframe();

  if(isalive(self) && !player::isinlaststand(self)) {
    self setscriptablepartstate("aether_shroud_fx", "super_fx_on", 0);
  }
}

function function_7127962beb951ae() {
  self endon(#"death_or_disconnect");
  self notify(#"applyfovpresentation");
  self endon(#"applyfovpresentation");
  self lerpfovbypreset("zombiedefault");
  utility::waittill_any_timeout_no_endon_death(100, "super_use_finished", "end_aether_shroud");
  self lerpfovbypreset("default_2seconds");
}

function function_a77d049ba5227e1f() {
  postfxbundle = level.var_926e98bf69477553["super_aether_shroud"].var_67f9d640c30063e7;
  pbgpostfxbundleend(self, postfxbundle);
  self setscriptablepartstate("aether_shroud_fx", "super_fx_deactivate", 0);
}

function private on_killed_medal(params) {
  player = params.attacker;

  if(player.var_1136ead1ffb2b240) {
    if(!isDefined(player.var_f9bb8b067e21f9a6)) {
      player.var_f9bb8b067e21f9a6 = 0;
    }

    player.var_f9bb8b067e21f9a6++;

    if(player.var_f9bb8b067e21f9a6 == 5) {
      player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_hideandseek");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        player utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_hideandseek");
      }
    }

    params = {
      #stats: "kills_while_active", #ref: "super_aether_shroud", #field_upgrade: "aether_shroud", #victim: params.victim, #player: player
    };
    player callback::callback("on_field_upgrade_kill_track", params);
  }
}

function private function_4ea1276a2675c751(params) {
  if(params.reviver != self && params.reviver.var_1136ead1ffb2b240) {
    reviver = params.reviver;
    reviver namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_spectralsalvation");
    reviver callback::callback("field_upgrade_stats_track", {
      #stats: "revives_while_shrouded", #ref: "super_aether_shroud", #player: reviver
    });
  }
}