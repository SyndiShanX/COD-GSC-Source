/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_557198d0f2a9749b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using script_480ac8eb154c8bac;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace zm_vault;

function init() {
  level._effect["bank_vault_blast"] = loadfxasset("vfx_t10_levels_zm_quartz_clearing_blast");
  level callback::add("on_exfil_start", &function_a7e970e310be4e24);
  level utility::flag_wait("begin_round_logic");

  if(!isDefined(level.var_824f43160e0b8bf6)) {
    level.var_824f43160e0b8bf6 = ["player_in_vault"];
  }

  function_5a4ef4d1a9499b6c();
  function_762cf6dcc1c2116();

  if(!isDefined(level.zm_vault_info)) {
    level.zm_vault_info = spawnStruct();
  }

  level callback::add("on_round_start", &on_round_start);

  function_1731abb3c10e764c();

  level callback::add("on_agent_spawned", &function_c5bb4457f9b74f92);
  level callback::add("zone_changed", &function_50102e6d6b9832c9);

  if(!threatbiasgroupexists("zm_vault_threat_player")) {
    createthreatbiasgroup("zm_vault_threat_player");
  }

  if(!threatbiasgroupexists("zm_vault_threat")) {
    createthreatbiasgroup("zm_vault_threat");
  }

  if(!threatbiasgroupexists("player_team")) {
    createthreatbiasgroup("player_team");
  }

  if(!threatbiasgroupexists("zm_vault_threat_inside_zombie")) {
    createthreatbiasgroup("zm_vault_threat_inside_zombie");
  }

  setignoremegroup("zm_vault_threat_player", "zm_vault_threat");
  level callback::add(#"player_spawned", &on_player_spawned);
  zm_quest::function_3c363613c60958f5("player_in_vault");

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_d9607b5d02c43ce2", &function_29726a35a05d6028);
}

function function_a7e970e310be4e24(params) {
  foreach(player in level.players) {
    if(player.var_1946560132e8d336) {
      player function_7068aeca4797661f();
    }
  }
}

function on_player_spawned(params) {
  if(!threatbiasgroupexists("player_team")) {
    createthreatbiasgroup("player_team");
  }

  self setthreatbiasgroup("player_team");
}

function function_c5bb4457f9b74f92(params) {
  self setthreatbiasgroup("zm_vault_threat");
}

function on_round_start(var_8582cc5f29b6732c) {
  level notify(#"hash_ecec8218b8ffedc1");
}

function function_f341aad33e35ec73(var_336b0ef16bb04f6d) {
  if(!isDefined(level.var_824f43160e0b8bf6)) {
    level.var_824f43160e0b8bf6 = ["player_in_vault"];
  }

  if(isarray(var_336b0ef16bb04f6d)) {
    level.var_824f43160e0b8bf6 = arraycombine(var_336b0ef16bb04f6d);
    return;
  }

  if(isstring(var_336b0ef16bb04f6d)) {
    level.var_824f43160e0b8bf6[level.var_824f43160e0b8bf6.size] = var_336b0ef16bb04f6d;
  }
}

function function_93fd9ff20837601b(var_8b54e6f6741129a9) {
  if(isDefined(var_8b54e6f6741129a9)) {
    level.var_da2ec466f927a897 = var_8b54e6f6741129a9;
  }
}

function function_ac2aa369965d5755(var_4d72419185dca54b) {
  var_410648b6cf8839a4 = utility::getStructArray("vault_safe_deposit_door", "script_noteworthy");

  foreach(DEPOSIT in var_410648b6cf8839a4) {
    DEPOSIT.var_4d72419185dca54b = var_4d72419185dca54b;
  }
}

function function_6125d99a46e4daf7(var_59c94ba8facd11a9) {
  var_410648b6cf8839a4 = utility::getStructArray("vault_safe_deposit_door", "script_noteworthy");

  foreach(DEPOSIT in var_410648b6cf8839a4) {
    DEPOSIT.var_59c94ba8facd11a9 = var_59c94ba8facd11a9;
  }
}

function function_17f9216cd447597b(var_f1f038800a8b989d) {
  var_410648b6cf8839a4 = utility::getStructArray("vault_safe_deposit_door", "script_noteworthy");

  foreach(DEPOSIT in var_410648b6cf8839a4) {
    DEPOSIT.var_f1f038800a8b989d = var_f1f038800a8b989d;
  }
}

function function_91e85a45ddbdbf50(var_35fc490cc2adf4ae) {
  var_410648b6cf8839a4 = utility::getStructArray("vault_safe_deposit_door", "script_noteworthy");

  foreach(DEPOSIT in var_410648b6cf8839a4) {
    DEPOSIT.var_35fc490cc2adf4ae = var_35fc490cc2adf4ae;
  }
}

function function_562d3465eae380a3(org_or_ent, use_callback, var_b2107da793be51f7, var_dd642e56f6f6882d) {
  var_45b620bc30783968 = undefined;

  if(isvector(org_or_ent)) {
    var_45b620bc30783968 = spawnscriptable("zm_quest_scriptable_interact", org_or_ent);
  } else if(isvector(org_or_ent.origin)) {
    var_45b620bc30783968 = spawnscriptable("zm_quest_scriptable_interact", org_or_ent.origin);
  }

  if(!isDefined(var_45b620bc30783968)) {
    print("<dev string:x24>");
    return;
  }

  var_45b620bc30783968.var_dd642e56f6f6882d = var_dd642e56f6f6882d ? var_dd642e56f6f6882d : "small";
  var_45b620bc30783968 utility::function_7c10ea82c1e305b8("base", var_45b620bc30783968.var_dd642e56f6f6882d);

  if(isfunction(var_b2107da793be51f7)) {
    var_45b620bc30783968 interaction::function_316e9b54139e4683(var_b2107da793be51f7);
  }

  if(isfunction(use_callback)) {
    var_45b620bc30783968 = interaction::function_2558ae94964fd952(var_45b620bc30783968, use_callback);
  }

  return var_45b620bc30783968;
}

function function_5a4ef4d1a9499b6c() {
  var_410648b6cf8839a4 = utility::getStructArray("vault_safe_deposit_door", "script_noteworthy");

  foreach(mdl in var_410648b6cf8839a4) {
    mdl.sbl = spawnscriptable(mdl.script_string, mdl.origin, mdl.angles);

    if(isDefined(mdl.var_4d72419185dca54b)) {
      mdl[[mdl.var_4d72419185dca54b]]();
    } else {
      mdl.sbl setscriptablepartstate("base", "outline");
    }

    a_s_child_structs = utility::getStructArray(mdl.target, "targetname");

    foreach(struct in a_s_child_structs) {
      if(struct.script_noteworthy == "vault_safe_deposit_interact") {
        mdl.interact = function_562d3465eae380a3(struct.origin, &function_d60cb6d491afd823, &function_a1cff74ef82859fa);
        mdl.interact.var_cdffc7900315043f = spawnscriptable("zm_t10_bank_vault_deposit_box", mdl.origin, mdl.angles);
        mdl.interact.parent_struct = struct;
        mdl.interact.var_8ec231e91dc8538b = int(struct.script_label);
        continue;
      }

      if(struct.script_noteworthy == "vault_cache_pos") {
        mdl.var_aaae6e994b5e84a8 = struct;
        continue;
      }

      mdl.var_d19453f819035118 = struct;
    }

    mdl.var_ef9348b51a228817 = 1;
    mdl.var_4e792499564a0caf = 0;
    mdl.var_3fc727dd13e5100b = mdl.angles;
    mdl.interact.my_model = mdl;
  }

  level thread function_33df21ce92b9a76a();
}

function function_33df21ce92b9a76a() {
  level endon(#"game_ended");

  while(true) {
    var_75dc230adf9e617e = 0;

    foreach(player in level.players) {
      if(player.var_1946560132e8d336) {
        var_75dc230adf9e617e = 1;
        break;
      }
    }

    if(var_75dc230adf9e617e && !utility::flag("player_in_vault")) {
      level utility::flag_set("player_in_vault");
    } else if(!var_75dc230adf9e617e && utility::flag("player_in_vault")) {
      level utility::flag_clear("player_in_vault");
    }

    wait 0.5;
  }
}

function function_762cf6dcc1c2116() {
  level.var_f875996907e43075 = utility::getStruct("sq_bank_vault_sml_door_in", "script_noteworthy");
  level.var_f875996907e43075.interact = interaction::register_interact(level.var_f875996907e43075.origin, 64, &function_a9a86c9c6b20fe63);
  level.var_f875996907e43075.interact interaction::function_316e9b54139e4683(&function_234b6e9ca093f33a);
  level.var_a19642e4383dc3e8 = utility::getStruct("sq_bank_vault_sml_door_out", "script_noteworthy");
  level.var_a19642e4383dc3e8.interact = interaction::register_interact(level.var_a19642e4383dc3e8.origin, 32, &function_a9a86c9c6b20fe63);
  level.var_a19642e4383dc3e8.interact interaction::function_316e9b54139e4683(&function_234b6e9ca093f33a);
}

function function_234b6e9ca093f33a(interact, player) {
  if(isPlayer(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(!zm_quest::function_f98968f17772726c(1, level.var_824f43160e0b8bf6)) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player zm_quest::function_9b18c35fba5c3d31()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(player.var_f08775337dde635e) {
    if(level.mapname == "zm_t10_quartz" || level.mapname == "zm_t10_topaz") {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_t10_quartz/sq_quartz_armory_in_cd", #type: "HINT_NOBUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_t10_garnet/sq_bank_vault_in_cd", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  if(player.var_1946560132e8d336) {
    if(level.mapname == "zm_t10_quartz" || level.mapname == "zm_t10_topaz") {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_t10_quartz/sq_bank_vault_leave_armory", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"zm_t10_garnet/sq_bank_vault_leave_vault", #type: "HINT_BUTTON"};
    }

    return;
  }

  if(level.mapname == "zm_t10_quartz" || level.mapname == "zm_t10_topaz") {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_t10_quartz/sq_bank_vault_enter_armory", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"zm_t10_garnet/sq_bank_vault_enter_vault", #type: "HINT_BUTTON"};
}

function function_a9a86c9c6b20fe63(player) {
  if(player.var_f08775337dde635e) {
    return;
  }

  if(player zm_quest::function_9b18c35fba5c3d31()) {
    return;
  }

  player thread function_16c4704d7e6691f9();
}

function function_16c4704d7e6691f9() {
  level endon(#"game_ended");
  self endon(#"death");

  if(!zm_quest::function_f98968f17772726c(1, level.var_824f43160e0b8bf6)) {
    return;
  }

  if(self.var_1946560132e8d336) {
    function_7068aeca4797661f();
    return;
  }

  val::set("zm_vault_unlock", "killstreaks", 0);
  val::set("zm_vault_unlock", "supers", 0);
  val::set("zm_vault_unlock", "ignore_afk", 1);
  self.var_1946560132e8d336 = 1;
  self setclientomnvar("ui_zm_is_in_vault", 1);
  callback::add(#"player_death", &function_dda7366724a715d6);
  self.var_a8fe9b95bacfd1df = self getthreatbiasgroup();
  self setthreatbiasgroup("zm_vault_threat_player");
  level thread zm_fasttravel::function_cbb08198e7c84adf(level.var_f875996907e43075, self, undefined, 0);
  self playsoundtoplayer(#"hash_e3dd103edf3456d9", self);
  self waittill(#"fasttravel_over");

  if(isDefined(level.zm_vault_info.var_f9181733f04ba2a6)) {
    level thread[[level.zm_vault_info.var_f9181733f04ba2a6]](self);
  }

  zm_quest::disable_specific_player_bgb(1);
  thread function_e8774d9820c8f940();
  thread function_a14d393963c271cc();
}

function function_7068aeca4797661f() {
  self.var_1946560132e8d336 = 0;
  self setclientomnvar("ui_zm_is_in_vault", 0);
  self notify(#"hash_856281cfe4852869");
  self setthreatbiasgroup("player_team");
  level thread zm_fasttravel::function_cbb08198e7c84adf(level.var_a19642e4383dc3e8, self, undefined, 0);
  self playsoundtoplayer(#"hash_f8bcc0873a0f0539", self);
  self waittill(#"fasttravel_over");

  if(isDefined(level.zm_vault_info.var_9e2da6c350db19e6)) {
    level thread[[level.zm_vault_info.var_9e2da6c350db19e6]](self);
  }

  val::reset_all("zm_vault_unlock");
  zm_quest::disable_specific_player_bgb(0);
  thread function_9a6f5b759a6ecb82();
  function_aac21b520ad82c51(0, 0, 1);
  callback::remove(#"player_death", &function_dda7366724a715d6);
}

function function_dda7366724a715d6(params) {}

function function_e8774d9820c8f940() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_8f257ac5b2dfd3ba");
  thread function_64a58cd635805010(1, "vault_last_ten_secs");
  wait 35;
  self notify(#"vault_last_ten_secs");
  thread function_64a58cd635805010(0, "vault_cut_countdown");
  wait 10;
  self notify(#"vault_cut_countdown");
  self notify(#"hash_856281cfe4852869");
  self.var_f08775337dde635e = 1;
  zm_quest::disable_specific_player_bgb(0);
  self.var_1946560132e8d336 = 0;
  self setclientomnvar("ui_zm_is_in_vault", 0);
  level thread zm_fasttravel::function_cbb08198e7c84adf(level.var_a19642e4383dc3e8, self, undefined, 0);
  self waittill(#"fasttravel_over");
  self setthreatbiasgroup("player_team");

  if(isDefined(level.zm_vault_info.var_9e2da6c350db19e6)) {
    level thread[[level.zm_vault_info.var_9e2da6c350db19e6]](self);
  }

  val::reset_all("zm_vault_unlock");
  function_aac21b520ad82c51(1, 1, 0);
  callback::remove(#"player_death", &function_dda7366724a715d6);
  thread function_9a6f5b759a6ecb82();
}

function function_64a58cd635805010(var_6f1a82b73d7d6094, var_c8b29b5ba5c03e99) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");

  if(isDefined(var_c8b29b5ba5c03e99)) {
    self endon(var_c8b29b5ba5c03e99);
  }

  while(self.var_1946560132e8d336) {
    if(var_6f1a82b73d7d6094) {
      self playsoundtoplayer(#"hash_9a83ce5da0e5e56d", self);
    } else {
      self playsoundtoplayer(#"hash_fc4cc1352a8de4af", self);
    }

    wait 1;
  }
}

function function_a14d393963c271cc(var_a4a4200b07b39ed0) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");

  if(!isDefined(level.zm_vault_info.a_vault_zone)) {
    return;
  }

  while(self.var_1946560132e8d336) {
    self waittill(#"zone_changed", zone_name);

    if(self.var_1946560132e8d336 && !arraycontains(level.zm_vault_info.a_vault_zone, zone_name)) {
      self notify(#"hash_d76e25604e3325c2");
      self.var_1946560132e8d336 = 0;
      self setclientomnvar("ui_zm_is_in_vault", 0);

      if(threatbiasgroupexists("player_team")) {
        self setthreatbiasgroup("player_team");
      }

      if(isDefined(level.zm_vault_info.var_9e2da6c350db19e6)) {
        level thread[[level.zm_vault_info.var_9e2da6c350db19e6]](self);
      }

      val::reset_all("zm_vault_unlock");

      if(isDefined(var_a4a4200b07b39ed0)) {
        val::reset_all(var_a4a4200b07b39ed0);
      }

      thread function_9a6f5b759a6ecb82();
      callback::remove(#"player_death", &function_dda7366724a715d6);
    }
  }
}

function function_d2fc93a923951674() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hash_8f257ac5b2dfd3ba");

  while(true) {
    self waittill(#"hash_c4b3f6231bd9326d");
  }
}

function function_9a6f5b759a6ecb82() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_1ac2df4b3ea940a5");
  self notify(#"hash_8f257ac5b2dfd3ba");
  self.var_f08775337dde635e = 1;
  level waittill(#"hash_ecec8218b8ffedc1");
  self.var_f08775337dde635e = 0;
  self notify(#"hash_1ac2df4b3ea940a5");
}

function function_aac21b520ad82c51(var_8473f30fa3f8a348 = 1, var_79aebce64a2c1ae4 = 1, var_8c9e277ebb899529 = 0) {
  level endon(#"game_ended");
  self playsoundevent(%"sndevent_vault_clear_blast");
  playFXOnTag(level._effect["bank_vault_blast"], self, "tag_origin");
  wait 0.5;
  zm_quest::function_835556fe63cd2edd(self.origin, 1000, 0, 1, var_8473f30fa3f8a348, var_79aebce64a2c1ae4, var_8c9e277ebb899529);
}

function function_d60cb6d491afd823(player) {
  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  if(self.my_model.var_4e792499564a0caf == 0) {
    if(player function_a478625651e7cd86()) {
      self.my_model.var_4e792499564a0caf = 1;
      player.var_d00ff91a47ca160b = 1;
      player function_c4ac5ad310655c9f(self);

      switch (player.var_7cdcfc5fb5849f1a) {
        case 1:
          self.var_cdffc7900315043f setscriptablepartstate("base", "sfx_use_key_sml");
          break;
        case 2:
          self.var_cdffc7900315043f setscriptablepartstate("base", "sfx_use_key_med");
          break;
        case 3:
          self.var_cdffc7900315043f setscriptablepartstate("base", "sfx_use_key_lrg");
          break;
        case 4:
          self.var_cdffc7900315043f setscriptablepartstate("base", "sfx_use_key_gld");
          break;
      }

      player thread function_8c01a44060609902(self);
    }
  }
}

function function_c4ac5ad310655c9f(interact) {
  if(self.var_7cdcfc5fb5849f1a != 4) {
    return;
  }

  if(!isDefined(self.var_74bd92dbc461b998)) {
    self.var_74bd92dbc461b998 = [];
  }

  if(!isDefined(level.var_da2ec466f927a897)) {
    return;
  }

  self.var_74bd92dbc461b998[self.var_74bd92dbc461b998.size] = interact.var_8ec231e91dc8538b;

  if(self.var_74bd92dbc461b998[self.var_74bd92dbc461b998.size - 1] == level.var_da2ec466f927a897[self.var_74bd92dbc461b998.size - 1]) {
    if(self.var_74bd92dbc461b998.size == level.var_da2ec466f927a897.size) {
      self.var_2ba2ce5249618194 = 1;
      self.var_74bd92dbc461b998 = [];
    }

    return;
  }

  self.var_74bd92dbc461b998 = [];
}

function function_5d2cc58e201257fb(interact) {
  level endon(#"game_ended");
  self endon(#"death");
  var_2366cab6df93ac3b = utility::spawn_model("tag_origin", self.origin, self.angles);
  var_3265d1dcc32a45b3 = utility::getStructArray(interact.target, "targetname");

  foreach(loc in var_3265d1dcc32a45b3) {
    if(loc.script_noteworthy == "back_loc") {
      var_f612d4d237680e6 = loc;
      break;
    }
  }

  self playerlinkTo(var_2366cab6df93ac3b);
  var_2366cab6df93ac3b rotateTo(var_f612d4d237680e6.angles, 0.1);
  wait 0.1;
  var_2366cab6df93ac3b moveTo(var_f612d4d237680e6.origin, 0.1);
  var_2366cab6df93ac3b waittill(#"movedone");
  var_2366cab6df93ac3b delete();
}

function function_8c01a44060609902(interact) {
  level endon(#"game_ended");
  self endon(#"death");
  interact.my_model thread function_ab43a3c963061e5f(self);
  sparams = spawnStruct();

  if(isDefined(self.var_7cdcfc5fb5849f1a) && self.var_7cdcfc5fb5849f1a != 0) {
    sparams.var_41f8529e24f6fb4b = self.var_7cdcfc5fb5849f1a;
  }

  sparams.owner = self;
  callback::callback("lootkey_used", sparams);
  callback::callback("remove_lootkey");
  wait 0.5;

  if(isDefined(interact.my_model.var_59c94ba8facd11a9)) {
    interact.my_model[[interact.my_model.var_59c94ba8facd11a9]]();
  } else {
    interact.my_model.sbl setscriptablepartstate("anim", "open");
  }

  if(isDefined(interact.my_model.var_35fc490cc2adf4ae)) {
    self[[interact.my_model.var_35fc490cc2adf4ae]](interact);
  } else {
    var_f4cb02a016fbff88 = item_lootkey::function_b17c68cf95160f9f(self.var_7cdcfc5fb5849f1a);

    if(!isDefined(var_f4cb02a016fbff88)) {
      return;
    }

    function_bf900b34390eff55(var_f4cb02a016fbff88, interact.my_model.var_aaae6e994b5e84a8.origin);
    self.var_7cdcfc5fb5849f1a = 0;
  }

  self.var_d00ff91a47ca160b = 0;
}

function function_a1cff74ef82859fa(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.my_model.var_4e792499564a0caf == 1 || !player.var_1946560132e8d336) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  if(isDefined(player) && player.var_7cdcfc5fb5849f1a > 0) {
    if(level.mapname == "zm_t10_quartz" || level.mapname == "zm_t10_topaz") {
      return {
        #string: &"zm_t10_quartz/armory_open_safe", #type: "HINT_NOICON"};
    }

    return {
      #string: &"zm_t10_garnet/sq_bank_vault_open_safe", #type: "HINT_NOICON"};
  }

  if(level.mapname == "zm_t10_quartz" || level.mapname == "zm_t10_topaz") {
    return {
      #string: &"zm_t10_quartz/armory_no_key", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"zm_t10_garnet/sq_bank_vault_no_key", #type: "HINT_NOBUTTON"};
}

function function_a478625651e7cd86() {
  if(!isDefined(self.var_7cdcfc5fb5849f1a) || self.var_7cdcfc5fb5849f1a == 0) {
    return false;
  }

  return true;
}

function function_ab43a3c963061e5f(opener) {
  level endon(#"game_ended");
  opener endon(#"death_or_disconnect");

  if(isDefined(self.var_f1f038800a8b989d)) {
    self thread[[self.var_f1f038800a8b989d]](opener);
    return;
  }

  self.sbl setscriptablepartstate("base", "no_outline");
  self.interact utility::function_7c10ea82c1e305b8("base", "off");
  opener waittill(#"hash_856281cfe4852869");
  level waittill(#"on_round_start");
  n_move_time = 0.2;
  self.sbl setscriptablepartstate("anim", "close");
  wait n_move_time;
  self.var_4e792499564a0caf = 0;
  self.sbl setscriptablepartstate("base", "outline");
  self.interact utility::function_7c10ea82c1e305b8("base", self.interact.var_dd642e56f6f6882d);
}

function createclientfontstring(text, font, fontscale) {
  fontelem = newclienthudelem(self);
  fontelem.elemtype = "font";
  fontelem.font = font;
  fontelem.fontscale = fontscale;
  fontelem.basefontscale = fontscale;
  fontelem.x = 0;
  fontelem.y = 0;
  fontelem.width = 0;
  fontelem.color = (1, 1, 1);
  fontelem.height = int(level.fontheight * fontscale);
  fontelem.xoffset = 0;
  fontelem.yoffset = 0;
  fontelem.children = [];
  fontelem hud_util::setparent(level.uiparent);
  fontelem.hidden = 0;
  fontelem settext(text);
  return fontelem;
}

function function_bf900b34390eff55(listbundlename, origin, var_802a3493464a2bcf) {
  function_5b1a2380e7241363(origin, listbundlename, self, var_802a3493464a2bcf);
}

function function_5b1a2380e7241363(position, var_e9564cd22ae43276, player, var_110039e440c985e7, var_770007a8047d20ab, var_981d8974bc1eefc6, var_905740c596a40047 = 0) {
  reward_level = item_lootkey::function_1dcea2dbc321ee7(var_e9564cd22ae43276);
  item_count = round(4 / reward_level) + 1;
  item_count = clamp(item_count, 1, 4);
  item_count = int(item_count);
  var_4c2e06924cf3cc6a = % "hash_22a1c93ef87752f3";
  var_aaf013937e69a716 = function_c11af7a197679429(var_e9564cd22ae43276, item_count);
  var_d972d428ce15ca30 = undefined;

  if(isDefined(var_110039e440c985e7)) {
    if(common_item::function_3cba34a99d02cd9(var_110039e440c985e7) == "weapon") {
      var_4c2e06924cf3cc6a = % "hash_360b62fa9b31d0d9";
      var_d972d428ce15ca30 = var_110039e440c985e7;
    } else {
      var_aaf013937e69a716[var_aaf013937e69a716.size] = var_110039e440c985e7;
    }
  }

  if(isDefined(var_770007a8047d20ab)) {
    if(common_item::function_498ad287e390e8bc(var_770007a8047d20ab)) {
      var_720797fdf44c7ef1 = var_770007a8047d20ab;
    } else {
      var_4cabd7415c39d332 = var_770007a8047d20ab;
    }
  }

  if(function_f58c446d53f972b2(var_e9564cd22ae43276) && var_110039e440c985e7 != % "itemspawnentry:zm_t10_item_weapon_pi_raygun" && var_720797fdf44c7ef1 != "weapon" && var_4cabd7415c39d332 != % "itemspawnentry:zm_t10_item_weapon_pi_raygun") {
    var_4c2e06924cf3cc6a = % "hash_360b62fa9b31d0d9";
    var_d972d428ce15ca30 = % "itemspawnentry:zm_t10_item_weapon_pi_raygun";
  } else if(function_d8612a5c4d34f5cb(var_e9564cd22ae43276) && !arraycontains([%"itemspawnentry:zm_t10_item_aether_tool", %"itemspawnentry:zm_t10_item_aether_tool_2", %"itemspawnentry:zm_t10_item_aether_tool_3", %"itemspawnentry:zm_t10_item_aether_tool_4"], var_110039e440c985e7) && !arraycontains([%"itemspawnentry:zm_t10_item_aether_tool", %"itemspawnentry:zm_t10_item_aether_tool_2", %"itemspawnentry:zm_t10_item_aether_tool_3", %"itemspawnentry:zm_t10_item_aether_tool_4"], var_4cabd7415c39d332)) {
    var_4c2e06924cf3cc6a = % "hash_22a1c93ef87752f3";
    var_b364816233e8a012 = int(clamp(reward_level, 0, 3));
    var_d972d428ce15ca30 = [%"itemspawnentry:zm_t10_item_aether_tool", %"itemspawnentry:zm_t10_item_aether_tool_2", %"itemspawnentry:zm_t10_item_aether_tool_3", %"itemspawnentry:zm_t10_item_aether_tool_4"][var_b364816233e8a012];
  } else if(var_720797fdf44c7ef1 == "weapon") {
    var_4c2e06924cf3cc6a = % "hash_22a1c93ef87752f3";
    var_d972d428ce15ca30 = function_5e1cfbda20e418b7(var_e9564cd22ae43276);
  }

  var_a56ad3e62cba5019 = 0;
  var_325f32b2d9220d5f = var_aaf013937e69a716.size;

  for(i = 0; i < var_325f32b2d9220d5f; i++) {
    item_name = var_aaf013937e69a716[i];

    if(common_item::function_3cba34a99d02cd9(item_name) != "weapon") {
      if(!isDefined(var_720797fdf44c7ef1) && !isDefined(var_4cabd7415c39d332)) {
        continue;
      } else if(isDefined(var_720797fdf44c7ef1) && common_item::function_3cba34a99d02cd9(item_name) != var_720797fdf44c7ef1) {
        continue;
      } else if(isDefined(var_4cabd7415c39d332) && item_name != var_4cabd7415c39d332) {
        continue;
      }
    }

    if(!isDefined(var_d972d428ce15ca30) && !var_a56ad3e62cba5019) {
      var_4c2e06924cf3cc6a = % "hash_360b62fa9b31d0d9";
      var_a56ad3e62cba5019 = 1;
      continue;
    }

    var_aaf013937e69a716[i] = undefined;
  }

  var_aaf013937e69a716 = function_5713d46873b29625(var_aaf013937e69a716);

  if(isDefined(var_d972d428ce15ca30)) {
    if(var_aaf013937e69a716.size == item_count) {
      var_aaf013937e69a716[0] = undefined;
      var_aaf013937e69a716 = function_5713d46873b29625(var_aaf013937e69a716);
    }

    var_aaf013937e69a716[var_aaf013937e69a716.size] = var_d972d428ce15ca30;
  }

  interact = common_cache::function_74364c32a1e82886(var_4c2e06924cf3cc6a, position, 50, &function_d910678a10dc30db);
  interact sethintonobstruction("show");

  for(i = 0; i < var_aaf013937e69a716.size; i++) {
    item_name = var_aaf013937e69a716[i];

    if(common_item::function_3cba34a99d02cd9(item_name) == "weapon") {
      var_7459e788130a8c38 = getscriptbundlefieldvalues(item_name, [#"baseweapon", #"rarity"]);
      weaponname = var_7459e788130a8c38.baseweapon;
      rarity = var_7459e788130a8c38.rarity;
      var_45e2a5990e58404e = player weaponmetadata::function_c68204eff69ed046(weaponname);

      if(isDefined(var_45e2a5990e58404e)) {
        var_aaf013937e69a716[i] = undefined;
        item_bundle_name = item_weapon::function_3da93a43aae4473d(var_45e2a5990e58404e.basename, rarity);
        weapondata = item_weapon::function_fdc74b9be99fda2f(var_45e2a5990e58404e);
        weapondata.rarity = rarity;
        weapondata.weaponobj = var_45e2a5990e58404e;
        common_cache::function_990ee9d9acd2d1d5(interact.cache, player, item_bundle_name, undefined, undefined, undefined, weapondata);
      }
    }
  }

  common_cache::function_6e9defb713a31012(interact.cache, player, var_aaf013937e69a716, 1);

  if(var_905740c596a40047) {
    interact thread common_cache::function_4cf6a3c4374a7ae3(player);
  }

  thread function_2af08d422c9ec7ad(interact);
  thread function_596935caf8abb6cd(interact, player);
  return interact;
}

function function_5e1cfbda20e418b7(var_e9564cd22ae43276) {
  s_bundle = getscriptbundle(var_e9564cd22ae43276);

  if(isarray(s_bundle.itemlistentries)) {
    foreach(var_8fe1c40c3cabe229 in s_bundle.itemlistentries) {
      if(!isDefined(var_8fe1c40c3cabe229.itemspawnlist)) {
        continue;
      }

      var_e9564cd22ae43276 = hashcat(%"itemspawnlist:", var_8fe1c40c3cabe229.itemspawnlist);
      var_aaf013937e69a716 = function_c11af7a197679429(var_e9564cd22ae43276, 1);

      if(common_item::function_3cba34a99d02cd9(var_aaf013937e69a716[0]) != "weapon") {
        return var_aaf013937e69a716[0];
      }
    }
  }

  if(!isDefined(s_bundle.itementries)) {
    s_bundle.itementries = [];
  }

  foreach(var_855818d7dc4b41da in s_bundle.itementries) {
    if(!isDefined(var_855818d7dc4b41da)) {
      continue;
    }

    if(common_item::function_3cba34a99d02cd9(var_855818d7dc4b41da.itemspawnentry) != "weapon") {
      return var_855818d7dc4b41da.itemspawnentry;
    }
  }
}

function function_d910678a10dc30db(interact, player) {
  return {
    #var_26bbd300351fde34: 0, #string: &"shared_hintstrings/open_cache", #type: "HINT_BUTTON"};
}

function private function_2af08d422c9ec7ad(interact) {
  level endon(#"game_ended");
  level endon(#"hash_ecec8218b8ffedc1");
  interact.cache waittill(#"death");

  if(interact) {
    interact delete();
  }
}

function private function_596935caf8abb6cd(interact, player) {
  level endon(#"game_ended");
  interact endon(#"death");
  interact.cache endon(#"death");
  player endon(#"death_or_disconnect");
  player waittill(#"hash_856281cfe4852869");

  if(interact) {
    interact delete();
  }
}

function function_f58c446d53f972b2(var_f99d6834181a056a) {
  if(self.var_2ba2ce5249618194) {
    var_6022e4c40fb92351 = 65;
  } else if(var_f99d6834181a056a == level.lootkeybundle.var_43bfb2f05feb9a16) {
    var_6022e4c40fb92351 = 0.5;
  } else if(var_f99d6834181a056a == level.lootkeybundle.var_43bfb1f05feb97e3) {
    var_6022e4c40fb92351 = 1;
  } else if(var_f99d6834181a056a == level.lootkeybundle.var_43bfb0f05feb95b0) {
    var_6022e4c40fb92351 = 3;
  } else {
    var_6022e4c40fb92351 = 5;
  }

  if(self.var_2ba2ce5249618194) {
    self.var_2ba2ce5249618194 = 0;
  }

  if(getdvarint(@ "hash_8a0b982dd4c566e5", 0)) {
    var_6022e4c40fb92351 = 100;
  }

  return utility::percent_chance(var_6022e4c40fb92351);
}

function function_d8612a5c4d34f5cb(var_f99d6834181a056a) {
  if(self.var_f82c92e83b6d6c7b) {
    var_6022e4c40fb92351 = 65;
  } else if(var_f99d6834181a056a == level.lootkeybundle.var_43bfb2f05feb9a16) {
    var_6022e4c40fb92351 = 0.5;
  } else if(var_f99d6834181a056a == level.lootkeybundle.var_43bfb1f05feb97e3) {
    var_6022e4c40fb92351 = 1;
  } else if(var_f99d6834181a056a == level.lootkeybundle.var_43bfb0f05feb95b0) {
    var_6022e4c40fb92351 = 3;
  } else {
    var_6022e4c40fb92351 = 5;
  }

  if(self.var_f82c92e83b6d6c7b) {
    self.var_f82c92e83b6d6c7b = 0;
  }

  if(getdvarint(@ "hash_11a556f3624bcaf0", 0)) {
    var_6022e4c40fb92351 = 100;
  }

  return utility::percent_chance(var_6022e4c40fb92351);
}

function function_50102e6d6b9832c9(params) {
  if(isDefined(params.zone_struct) && isDefined(params.zone_struct.zone_name)) {
    self notify(#"zone_changed", params.zone_struct.zone_name);
  }
}

function function_1731abb3c10e764c() {
  devgui::function_9082edeb5db93280("<dev string:x4b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a>", "<dev string:x5a>", &function_5c2691fb25e0589e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c>", "<dev string:x7c>", &function_3440ca154bb86e19);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8c>", "<dev string:x9e>", &function_dd5b00dc43f747e7);
  devgui::function_77df7fe7dd273e10();
}

function function_dd5b00dc43f747e7() {
  var_de871460bc51277b = level.players[0].origin;
  cache = common_cache::spawncache(%"hash_2d934d0d59034987", var_de871460bc51277b, (0, 0, 0));
  common_cache::function_a136b84fc5c0dfab(cache, %"hash_444f827398b51b1b", 8, 1);
}

function function_5c2691fb25e0589e() {
  spawnoptions = common_item::function_b5f9898fe07a29f9(level.players[0]);
  common_item::function_38cde6a6acb68ea6("<dev string:xb6>", 1, spawnoptions);
}

function function_3440ca154bb86e19() {
  foreach(player in level.players) {
    player notify(#"hash_1ac2df4b3ea940a5");
    player.var_f08775337dde635e = 0;
  }
}

function function_29726a35a05d6028(params) {
  spawnoptions = common_item::function_b5f9898fe07a29f9(level.players[0]);
  common_item::function_38cde6a6acb68ea6("<dev string:xb6>", 1, spawnoptions);
}

# /