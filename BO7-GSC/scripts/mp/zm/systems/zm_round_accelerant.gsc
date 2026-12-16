/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_round_accelerant.gsc
*********************************************************/

#using scripts\common\vote_system_shared.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;

#namespace namespace_9f30f5390242b251;

function function_84fea488c9cd2064() {
  setdvarifuninitialized(@ "hash_6bfc8f70c4585e00", 0);
  setdvarifuninitialized(@ "hash_54d97c81fc15dc50", 0);

  if(!getdvarint(@ "hash_54d97c81fc15dc50", 0)) {
    return;
  }

  if(isDefined(level.var_f7b4ed545fb97f9b)) {
    return;
  }

  level._effect["rampage_inducer_despawn"] = loadfxasset("vfx_jup_ob_gameplay_zm_rampage_inducer_despawn");
  level callback::add("on_round_end", &function_449e7ed200f89e8c);
  level callback::add("on_zombie_ai_spawned", &function_691eb243fc280e3e);
  level callback::add("zm_exfil_started", &function_38475f8325dfebdd);
  zm_quest::function_3c363613c60958f5("rampage_inducer_voting");
  level thread function_fc31421343e6ee27();
}

function function_38475f8325dfebdd(params) {
  if(level utility::flag("rampage_inducer_activated")) {
    function_6485bdcb078ba68a(0);
  }
}

function private function_fc31421343e6ee27() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");

  if(utility::issharedfuncdefined(#"rampage_inducer", #"hash_491936336da9a017")) {
    level.var_f7b4ed545fb97f9b = utility::callsharedfunc(#"rampage_inducer", #"hash_491936336da9a017");
  } else {
    level.var_f7b4ed545fb97f9b = utility::getStruct("round_accelerant", "targetname");
  }

  assert(isDefined(level.var_f7b4ed545fb97f9b), "<dev string:x24>");
  level.var_f7b4ed545fb97f9b.var_68f8b6d59d9f3560 = function_32e28dc65b7ed3c();
  level.var_f7b4ed545fb97f9b.var_e06b5c72f9591a0f = 0;
  level.var_f7b4ed545fb97f9b.var_f59d84f4db67443f = 0;
  level.var_f7b4ed545fb97f9b.mdl = utility::spawn_model("t10_zm_essence_container_orange", level.var_f7b4ed545fb97f9b.origin, level.var_f7b4ed545fb97f9b.angles);
  assert(level.var_f7b4ed545fb97f9b.mdl isscriptable(), "<dev string:x53>");
  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", level.var_f7b4ed545fb97f9b.mdl, "minimap");
  level.var_f7b4ed545fb97f9b.interact = interaction::register_interact(level.var_f7b4ed545fb97f9b.origin + (0, 0, 30), 64, &function_9d23b0b3118638f2, undefined, undefined, undefined, undefined, "HINT_BUTTON");
  level.var_f7b4ed545fb97f9b.interact.var_762f5d19a53f7c0 = 0;
  level.var_f7b4ed545fb97f9b.interact.var_3604ebf28ebcdb39 = 1;
  level.var_f7b4ed545fb97f9b.interact.var_95479fa017b7b979 = 1;
  level.var_f7b4ed545fb97f9b.interact setusefov(130);
  level.var_f7b4ed545fb97f9b.interact interaction::function_316e9b54139e4683(&function_272a6dfdd1d92b1f);
  level.var_f7b4ed545fb97f9b.var_c5d6516d6e3e76f0 = namespace_e12fcbb77696544e::function_d0b5beb373cec66();
}

function private function_32e28dc65b7ed3c() {
  round = zm_round_logic::function_c00961f92fc28240();

  if(!isDefined(round)) {
    round = 1;
  }

  var_e582988afa6ff332 = int(floor(round / 5));
  return clamp(20 + var_e582988afa6ff332 * 5, 20, 95);
}

function function_6485bdcb078ba68a(active) {
  if(!active) {
    setomnvar("ui_zm_rampage_inducer_active", 0);
    level utility::flag_clear("rampage_inducer_activated");
    level.var_4a38700181272d10 = 0;

    if(isDefined(level.var_f7b4ed545fb97f9b.mdl) && level.var_f7b4ed545fb97f9b.mdl isscriptable()) {
      level.var_f7b4ed545fb97f9b.mdl setscriptablepartstate("base", "deactivate");
      level.var_f7b4ed545fb97f9b.mdl setscriptablepartstate("audio_rampind_use", "deactivate");
    }

    if(isDefined(level.var_f7b4ed545fb97f9b)) {
      level.var_f7b4ed545fb97f9b.var_e06b5c72f9591a0f = 0;
    }

    level thread function_db3ccf18b8b4832();
    return;
  }

  setomnvar("ui_zm_rampage_inducer_active", 1);

  if(!isDefined(level.var_f7b4ed545fb97f9b)) {
    function_84fea488c9cd2064();
  }

  level utility::flag_set("rampage_inducer_activated");
  level.var_4a38700181272d10 = 0;

  if(isDefined(level.var_f7b4ed545fb97f9b.mdl) && level.var_f7b4ed545fb97f9b.mdl isscriptable()) {
    level.var_f7b4ed545fb97f9b.mdl setscriptablepartstate("base", "activate");
    level.var_f7b4ed545fb97f9b.mdl setscriptablepartstate("audio_rampind_use", "activate");
  }

  var_d67449707720df4a = function_32e28dc65b7ed3c();

  if(isDefined(level.var_f7b4ed545fb97f9b)) {
    level.var_f7b4ed545fb97f9b.var_e06b5c72f9591a0f = 1;
    level.var_f7b4ed545fb97f9b.var_68f8b6d59d9f3560 = var_d67449707720df4a;
  }

  var_88a5b75e51384e9 = getaiarray("team_two_hundred");

  foreach(zombie in var_88a5b75e51384e9) {
    if(!isalive(zombie)) {
      continue;
    }

    if(issubstr(zombie.subclass, "zombie_galileo")) {
      continue;
    }

    if(utility::percent_chance(var_d67449707720df4a ?? 20) && issubstr(zombie.subclass, "zombie_base") && zombie.subclass != "zombie_base_armored_agni" && zm_round_logic::function_c00961f92fc28240() >= 20) {
      zombie thread zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "rampage_inducer", 25);
      continue;
    }

    if(!zombie asm_bb::bb_movetyperequested("super_sprint")) {
      zombie thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "rampage_inducer", 25);
    }
  }

  level.var_7f3b57eeced54ded = &function_5858a2e13d8f36a5;
  level.var_545d992d40a9d7de = &function_6d48483f3385646;
  params = {
    #var_7d58dba64851f5d9: level.var_545d992d40a9d7de
  };
  level callback::callback(#"hash_da9c9f574ec3737b", params);
}

function function_3542ec7ba0e8ca05() {
  self endon(#"death");

  if(isDefined(self.subclass) && !issubstr(self.subclass, "zombie_base") && !issubstr(self.subclass, "zombie_vermin") && !issubstr(self.subclass, "zombie_galileo")) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  wait 1;

  if(utility::percent_chance(level.var_f7b4ed545fb97f9b.var_68f8b6d59d9f3560) && self.subclass != "zombie_base_armored_agni" && zm_round_logic::function_c00961f92fc28240() >= 20) {
    thread zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "rampage_inducer", 25);
    return;
  }

  if(!asm_bb::bb_movetyperequested("super_sprint")) {
    thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "rampage_inducer", 25);
  }
}

function function_a0065c82eb4d0d03() {
  var_88a5b75e51384e9 = getaiarray("team_two_hundred");

  foreach(zombie in var_88a5b75e51384e9) {
    if(isalive(zombie)) {
      zombie thread zombie_utils::function_a8ce00e0448cb6f0(undefined, "rampage_inducer");
    }
  }
}

function function_5858a2e13d8f36a5(roundnumber, var_d1955bb71a7d15a) {
  if(isDefined(var_d1955bb71a7d15a)) {
    return;
  }

  var_386ba9ac08a050d = zm_round_spawning::function_5f35aa2e209190da(roundnumber, var_d1955bb71a7d15a);
  return min(0.5, var_386ba9ac08a050d * 0.5);
}

function function_6d48483f3385646() {
  return 0.5;
}

function private function_272a6dfdd1d92b1f(usable, player) {
  if(utility::flag("zm_vote_active") || utility::flag("exfil_active")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(isDefined(player) && isDefined(usable)) {
    if(player.interactions_disabled) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }
  }

  if(usable.var_127b6f020192431e || !usable.var_3604ebf28ebcdb39 || !usable.var_95479fa017b7b979) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  string = &"shared_hintstrings/activate_rampage";

  if(level utility::flag("rampage_inducer_activated")) {
    string = &"shared_hintstrings/deactivate_rampage";
  }

  return {
    #icon: "ui_icon_zm_ping_rampage_indicator", #buttoncallout: string, #description: &"shared_hintstrings/rampage_inducer_description", #title: &"shared_hintstrings/rampage_inducer", #string: string, #type: "HINT_BUTTON"};
}

function function_9d23b0b3118638f2(player) {
  level endon(#"game_ended");

  if(utility::flag("zm_vote_active") || utility::flag("exfil_active")) {
    return;
  }

  if(player.interactions_disabled) {
    return;
  }

  if(!self.var_3604ebf28ebcdb39) {
    return;
  }

  if(!self.var_95479fa017b7b979) {
    return;
  }

  if(level utility::flag("rampage_inducer_activated")) {
    self.var_127b6f020192431e = 1;
    self.var_3604ebf28ebcdb39 = 0;

    if(level.players.size > 1) {
      foreach(e_player in level.players) {
        e_player thread hud_message::showsplash("zm_rampage_inducer_deactivate_initiated", undefined, player);
      }
    }

    var_3faf858e79cd17bb = spawnStruct();
    var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_14926d3043f802c2";
    var_3faf858e79cd17bb.description = &"hash_43039533777f181e";
    b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb, undefined, 3);
    self.var_127b6f020192431e = undefined;

    if(!b_passed) {
      self.var_3604ebf28ebcdb39 = 1;
      return;
    }

    function_6485bdcb078ba68a(0);
    self.var_762f5d19a53f7c0 = 0;

    foreach(e_player in level.players) {
      e_player thread hud_message::showsplash("zm_rampage_inducer_deactivate");
      e_player callback::callback(#"hash_2aa5b4d8cc07dff0");
    }

    wait 8;
    self.var_3604ebf28ebcdb39 = 1;
    return;
  }

  self.var_127b6f020192431e = 1;
  self.var_3604ebf28ebcdb39 = 0;

  if(level.players.size > 1) {
    foreach(e_player in level.players) {
      e_player thread hud_message::showsplash("zm_rampage_inducer_activate_initiated", undefined, player);
    }
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"hash_2caa80cc3739eb71";
  var_3faf858e79cd17bb.description = &"zm_hud/rampage_inducer_description";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb, undefined, 3);
  self.var_127b6f020192431e = undefined;

  if(!b_passed) {
    self.var_3604ebf28ebcdb39 = 1;
    return;
  }

  function_6485bdcb078ba68a(1);
  self.var_762f5d19a53f7c0 = 1;

  foreach(e_player in level.players) {
    e_player thread hud_message::showsplash("zm_rampage_inducer_activate");
    e_player callback::callback(#"hash_8d01d5b76b0739a3");
  }

  wait 8;
  self.var_3604ebf28ebcdb39 = 1;
}

function function_db3ccf18b8b4832() {
  level thread function_a0065c82eb4d0d03();
  level.var_7f3b57eeced54ded = undefined;
  level.var_545d992d40a9d7de = undefined;
  level notify(#"round_accelerant_closed");
  params = {
    #var_7d58dba64851f5d9: level.var_545d992d40a9d7de
  };
  level callback::callback(#"hash_da9c9f574ec3737b", params);
}

function function_691eb243fc280e3e(params) {
  if(!level utility::flag("rampage_inducer_activated")) {
    return;
  }

  thread function_3542ec7ba0e8ca05();
}

function function_449e7ed200f89e8c(params) {
  level endon(#"game_ended");

  if(level utility::flag("rampage_inducer_activated")) {
    if(!isDefined(level.var_4a38700181272d10)) {
      level.var_4a38700181272d10 = 0;
    }

    level.var_4a38700181272d10++;
  }

  level.var_f7b4ed545fb97f9b.var_68f8b6d59d9f3560 = function_32e28dc65b7ed3c();

  if(zm_round_logic::function_c00961f92fc28240() >= 1000) {
    if(!isDefined(level.var_f7b4ed545fb97f9b.interact)) {
      return;
    }

    level.var_f7b4ed545fb97f9b.interact delete();

    foreach(player in level.players) {
      player function_63428427b4f5daad();
    }

    playFX(level._effect["rampage_inducer_despawn"], level.var_f7b4ed545fb97f9b.origin);
    level.var_f7b4ed545fb97f9b.mdl delete();
    level utility::flag_clear("rampage_inducer_activated");
    level thread function_db3ccf18b8b4832();
    level callback::remove("on_round_end", &function_449e7ed200f89e8c);
    level callback::remove("on_zombie_ai_spawned", &function_691eb243fc280e3e);
  }
}

function function_8a9e1480fc21c85b(var_4757d34809a7954c) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 = createclientfontstring("<dev string:x75>", "<dev string:x76>", 1);
  self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 hud_util::setpoint("<dev string:x7e>", "<dev string:x7e>", 20, 75);
  self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 endon(#"death");

  while(true) {
    if(isDefined(var_4757d34809a7954c.var_70ccda55220ce097)) {
      self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 setdevtext("<dev string:x83>" + var_4757d34809a7954c.var_70ccda55220ce097 + "<dev string:x89>");
    }

    wait 0.1;
  }
}

function function_f95517c048499db1(var_762f5d19a53f7c0, var_9f4429dcad1102a1) {
  if(!isDefined(self.var_c5d6516d6e3e76f0)) {
    self.var_c5d6516d6e3e76f0 = spawnStruct();
  }

  if(var_762f5d19a53f7c0) {
    var_e8e4d8cd9d608c2e = &"shared_hintstrings/rampage_title_activate";
  } else {
    var_e8e4d8cd9d608c2e = &"shared_hintstrings/rampage_title_deactivate";
  }

  self.var_c5d6516d6e3e76f0.var_9b7d4882ebc59982 = createclientfontstring(var_e8e4d8cd9d608c2e, "default", 1);
  self.var_c5d6516d6e3e76f0.var_9b7d4882ebc59982 hud_util::setpoint("LEFT", "LEFT", 20, 20);

  if(var_9f4429dcad1102a1) {
    return;
  }

  self.var_c5d6516d6e3e76f0.var_cebdc0aa6a8e138c = createclientfontstring(&"shared_hintstrings/rampage_accept", "default", 1);
  self.var_c5d6516d6e3e76f0.var_cebdc0aa6a8e138c hud_util::setpoint("LEFT", "LEFT", 20, 45);
  self.var_c5d6516d6e3e76f0.var_5dd3558441821a76 = createclientfontstring(&"shared_hintstrings/rampage_decline", "default", 1);
  self.var_c5d6516d6e3e76f0.var_5dd3558441821a76 hud_util::setpoint("LEFT", "LEFT", 20, 60);
  self.var_c5d6516d6e3e76f0.var_ca9fe654e96763bb = createclientbar((1, 1, 1), 100, 10);
  self.var_c5d6516d6e3e76f0.var_ca9fe654e96763bb hud_util::setpoint("LEFT", "LEFT", 20, 75);
  self.var_c5d6516d6e3e76f0.var_ca9fe654e96763bb thread function_aec7268a2a496d29();
}

function function_aec7268a2a496d29() {
  level endon(#"game_ended");
  self endon(#"death");
  start_time = gettime();

  while(true) {
    var_4a804f3c73fbfeea = utility::function_6f5d2e1f1ff70482(gettime() - start_time) / 15;
    var_4a804f3c73fbfeea = clamp(var_4a804f3c73fbfeea, 0, 1);
    hud_util::updatebar(1 - var_4a804f3c73fbfeea);
    waitframe();
  }
}

function function_63428427b4f5daad() {
  if(isDefined(self.var_c5d6516d6e3e76f0)) {
    if(isDefined(self.var_c5d6516d6e3e76f0.var_9b7d4882ebc59982)) {
      self.var_c5d6516d6e3e76f0.var_9b7d4882ebc59982 destroy();
    }

    if(isDefined(self.var_c5d6516d6e3e76f0.var_cebdc0aa6a8e138c)) {
      self.var_c5d6516d6e3e76f0.var_cebdc0aa6a8e138c destroy();
    }

    if(isDefined(self.var_c5d6516d6e3e76f0.var_5dd3558441821a76)) {
      self.var_c5d6516d6e3e76f0.var_5dd3558441821a76 destroy();
    }

    if(isDefined(self.var_c5d6516d6e3e76f0.var_ca9fe654e96763bb)) {
      self.var_c5d6516d6e3e76f0.var_ca9fe654e96763bb hud_util::destroyelem();
    }

    if(isDefined(self.var_c5d6516d6e3e76f0.var_a8e853f391b80753)) {
      self.var_c5d6516d6e3e76f0.var_a8e853f391b80753 destroy();
    }
  }
}

function createclientbar(color, width, height) {
  barelem = newclienthudelem(self);
  barelem.x = 0;
  barelem.y = 0;
  barelem.frac = 0;
  barelem.color = color;
  barelem.sort = -2;
  barelem.shader = "progress_bar_fill";
  barelem setshader("progress_bar_fill", width, height);
  barelem.hidden = 0;
  barelem.archived = 0;
  barelembg = newclienthudelem(self);
  barelembg.elemtype = "bar";
  barelembg.width = width;
  barelembg.height = height;
  barelembg.xoffset = 0;
  barelembg.yoffset = 0;
  barelembg.bar = barelem;
  barelembg.children = [];
  barelembg.sort = -3;
  barelembg.color = (0, 0, 0);
  barelembg.alpha = 0.5;
  barelembg hud_util::setparent(level.uiparent);
  barelembg setshader("progress_bar_bg", width + 4, height + 4);
  barelembg.hidden = 0;
  barelembg.archived = 0;
  return barelembg;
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
  fontelem.archived = 0;
  return fontelem;
}

function function_7055422fdb16978b(var_95479fa017b7b979) {
  if(!(isDefined(level.var_f7b4ed545fb97f9b) && isDefined(level.var_f7b4ed545fb97f9b.interact))) {
    return;
  }

  level.var_f7b4ed545fb97f9b.interact.var_95479fa017b7b979 = var_95479fa017b7b979;

  if(var_95479fa017b7b979) {
    level.var_f7b4ed545fb97f9b.interact setCursorHint("HINT_BUTTON");

    if(level.var_f7b4ed545fb97f9b.interact.var_762f5d19a53f7c0) {
      level.var_f7b4ed545fb97f9b.interact setHintString(&"shared_hintstrings/activate_rampage");
      level.var_f7b4ed545fb97f9b.interact setCursorHint("HINT_BUTTON");
    } else {
      level.var_f7b4ed545fb97f9b.interact setHintString(&"shared_hintstrings/deactivate_rampage");
      level.var_f7b4ed545fb97f9b.interact setCursorHint("HINT_BUTTON");
    }

    return;
  }

  level.var_f7b4ed545fb97f9b.interact setCursorHint("HINT_NOBUTTON");
  level.var_f7b4ed545fb97f9b.interact setHintString(&"");
}