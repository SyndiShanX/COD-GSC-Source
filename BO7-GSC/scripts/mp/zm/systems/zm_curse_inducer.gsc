/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_curse_inducer.gsc
******************************************************/

#using scripts\common\vote_system_shared.gsc;
#using scripts\mp\interaction.gsc;
#using script_657e27b4628aaf50;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace namespace_8e1a3e79f02ee303;

function function_5c7ec33581a52ca4(var_239b77d2f197bc72 = % "hash_565a4420d8b46dac", spawn_point) {
  setdvarifuninitialized(@ "hash_355264c46b268345", 0);

  if(!getdvarint(@ "hash_355264c46b268345", 0)) {
    return;
  }

  if(isDefined(level.var_fa6a79a281dfe2a3)) {
    return;
  }

  assert(isDefined(var_239b77d2f197bc72), "<dev string:x24>");
  level.var_fa6a79a281dfe2a3 = spawnStruct();
  level.var_fa6a79a281dfe2a3.var_1059aa266990cfb2 = var_239b77d2f197bc72;
  level.var_fa6a79a281dfe2a3.var_74761884f5182908 = [];
  level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6 = [];
  level.var_fa6a79a281dfe2a3.var_269f9f78402e32fd = getdvarint(@ "hash_73ad3b29b6b93a02", 1);
  level.var_fa6a79a281dfe2a3.var_d8d945c5c51bc222 = getdvarint(@ "hash_d8816def5f4e650f", 0);
  level.var_fa6a79a281dfe2a3.var_4dd5f23c88147a14 = 0;
  level.var_fa6a79a281dfe2a3.var_9cb864481adaaefc = 0;
  level.var_1fc058405b53460d = 0;
  function_58e30714b0f0f7e5(var_239b77d2f197bc72);
  zm_quest::function_3c363613c60958f5("curse_inducer_voting");
  level thread function_4242e67321324789(spawn_point);

  level thread function_f95a29a720a2342c();
}

function private function_58e30714b0f0f7e5(var_239b77d2f197bc72) {
  var_842f8729c47ce4a6 = getscriptbundle(var_239b77d2f197bc72);
  assert(isDefined(var_842f8729c47ce4a6), "<dev string:x5e>" + var_239b77d2f197bc72);

  foreach(var_752b7d73b4f0f402 in var_842f8729c47ce4a6.relics) {
    if(!isDefined(var_752b7d73b4f0f402.relicdata)) {
      continue;
    }

    var_4446fb7b6b8c9fc2 = getscriptbundle(var_752b7d73b4f0f402.relicdata);

    if(isDefined(var_4446fb7b6b8c9fc2)) {
      level.var_fa6a79a281dfe2a3.var_74761884f5182908[level.var_fa6a79a281dfe2a3.var_74761884f5182908.size] = var_4446fb7b6b8c9fc2;
    }
  }

  if(!level.var_fa6a79a281dfe2a3.var_d8d945c5c51bc222) {
    level.var_fa6a79a281dfe2a3.var_d8d945c5c51bc222 = level.var_fa6a79a281dfe2a3.var_74761884f5182908.size;
  }
}

function private function_4242e67321324789(spawnpoint) {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_ed100f9a07836d02 = spawnStruct();

  if(utility::issharedfuncdefined(#"curse_inducer", #"hash_49a2df9ae8bd04b9")) {
    var_ed100f9a07836d02 = utility::callsharedfunc(#"curse_inducer", #"hash_49a2df9ae8bd04b9");
  } else {
    var_ed100f9a07836d02 = utility::getStruct("round_accelerant", "targetname");
  }

  assert(isDefined(var_ed100f9a07836d02), "<dev string:x94>");
  level.var_fa6a79a281dfe2a3.origin = var_ed100f9a07836d02.origin;
  level.var_fa6a79a281dfe2a3.angles = var_ed100f9a07836d02.angles;
  level.var_fa6a79a281dfe2a3.mdl = spawnscriptable(%"hash_749ad51d8205d901", var_ed100f9a07836d02.origin, var_ed100f9a07836d02.angles);
  interact = interaction::register_interact(var_ed100f9a07836d02.origin + (0, 0, 30), 64, &function_b156f070a660d682, &function_631dbd66ab220555);

  if(isDefined(interact)) {
    interact.var_3604ebf28ebcdb39 = 1;
    interact.var_95479fa017b7b979 = 1;
    interact setusefov(360);
    interact sethintonobstruction("show");
  }

  level.var_fa6a79a281dfe2a3.interact = interact;
  level.var_fa6a79a281dfe2a3.var_c5d6516d6e3e76f0 = namespace_e12fcbb77696544e::function_d0b5beb373cec66();
  interact.var_7d3c1031c8e3dfd7 = 0;
  interact.var_69a1196ff0622b60 = 0;
}

function private function_426b18af971fc322() {
  if(!self.var_7d3c1031c8e3dfd7) {
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "player_close");
    self.var_7d3c1031c8e3dfd7 = 1;
  }
}

function private function_72604f9c08da86a() {
  if(self.var_7d3c1031c8e3dfd7 && self.var_95479fa017b7b979) {
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "deactivate");
    self.var_7d3c1031c8e3dfd7 = 0;
  }
}

function private function_c63d3ba6b25a3d8e() {
  self notify(#"hash_dc56871cf01db60f");
  self endon(#"hash_dc56871cf01db60f");
  level endon(#"game_ended");
  self endon(#"hash_6e6e2400a0a0fc37");

  while(true) {
    self.var_69a1196ff0622b60 = 0;
    waitframe();

    if(self.var_69a1196ff0622b60 <= 0) {
      function_72604f9c08da86a();

      if(!self.var_7d3c1031c8e3dfd7) {
        return;
      }
    }
  }
}

function private function_ab0e0491b5b85f3b(var_4446fb7b6b8c9fc2) {
  var_884933266e480107 = level.var_c4ffb30e278ebec8[%"relic:sat_zm_firefly_xi_relic"];

  if(!isDefined(var_884933266e480107) || var_4446fb7b6b8c9fc2.lootid != var_884933266e480107.lootid) {
    return;
  }

  waitframe();

  foreach(player in level.players) {
    player.var_9413068bac411438 = [];
    var_876c09e7cda665ee = [];

    foreach(perk in player.perks_active) {
      var_876c09e7cda665ee[var_876c09e7cda665ee.size] = perk;
    }

    foreach(perk in var_876c09e7cda665ee) {
      var_4eade8b4558610e = isDefined(player.var_9617244d7b4c2ae0) && player.var_9617244d7b4c2ae0[perk];
      player utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_6843c64da905f4f8", perk, var_4eade8b4558610e, 0, 0);
    }
  }
}

function private function_c3ebc6977ba19053() {
  var_8cac6998746b53e0 = [];

  foreach(var_4446fb7b6b8c9fc2 in level.var_fa6a79a281dfe2a3.var_74761884f5182908) {
    if(!namespace_c4ffb30e278ebec8::function_9ee232e9e55c3939(var_4446fb7b6b8c9fc2.modifiertype)) {
      var_8cac6998746b53e0[var_8cac6998746b53e0.size] = var_4446fb7b6b8c9fc2;
    }
  }

  if(utility::issharedfuncdefined(#"curse_inducer", #"hash_7bd5942a5e07aa20")) {
    var_8cac6998746b53e0 = utility::callsharedfunc(#"curse_inducer", #"hash_7bd5942a5e07aa20", var_8cac6998746b53e0);
  }

  if(!var_8cac6998746b53e0.size) {
    iprintlnbold("<dev string:xec>");

    return;
  }

  n_max = level.var_fa6a79a281dfe2a3.var_d8d945c5c51bc222;

  if(level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6.size >= n_max) {
    iprintlnbold("<dev string:x121>" + n_max);

    return;
  }

  var_78b9628d20f38f44 = randomint(var_8cac6998746b53e0.size);
  var_4446fb7b6b8c9fc2 = var_8cac6998746b53e0[var_78b9628d20f38f44];
  function_ab0e0491b5b85f3b(var_4446fb7b6b8c9fc2);
  namespace_c4ffb30e278ebec8::function_f6ef95770f20fc2c(var_4446fb7b6b8c9fc2);
  level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6[level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6.size] = var_4446fb7b6b8c9fc2;

  if(var_4446fb7b6b8c9fc2.lootid) {
    foreach(player in level.players) {
      player setclientomnvar("ui_zm_echo_portal_splash_reward_lootid", var_4446fb7b6b8c9fc2.lootid);
      player thread hud_message::showsplash(#"hash_f63238ad7dbd2c15");
    }
  }

  logstring("[CurseInducer] Curse activated: " + var_4446fb7b6b8c9fc2.modifiertype);
  wait 2;

  if(level.var_fa6a79a281dfe2a3.mdl) {
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("vfx", "leave");
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("material", "off");
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("icon", "off");
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("audio", "leave");
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("ambient", "off");
    wait 2;
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "deactivate");
  }

  foreach(e_player in level.players) {
    e_player callback::callback(#"hash_e5725a37fb41232c");
  }

  level notify(#"hash_e9e3249a0ac480ad");

  if(!function_feb8d344bf54724f()) {
    function_9094f25538aa1d86();
  }
}

function private function_9094f25538aa1d86() {
  level.var_fa6a79a281dfe2a3.var_9cb864481adaaefc = 1;
  level.var_1fc058405b53460d = 1;

  if(isDefined(level.var_fa6a79a281dfe2a3.interact)) {
    level.var_fa6a79a281dfe2a3.interact notify(#"hash_6e6e2400a0a0fc37");
    level.var_fa6a79a281dfe2a3.interact delete();
    level.var_fa6a79a281dfe2a3.interact = undefined;
  }

  if(!isDefined(level.var_fa6a79a281dfe2a3.mdl)) {
    return;
  }

  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "deactivate");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("vfx", "off");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("material", "off");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("icon", "off");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("audio", "off");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("ambient", "off");
}

function private function_feb8d344bf54724f() {
  foreach(var_4446fb7b6b8c9fc2 in level.var_fa6a79a281dfe2a3.var_74761884f5182908) {
    if(!namespace_c4ffb30e278ebec8::function_9ee232e9e55c3939(var_4446fb7b6b8c9fc2.modifiertype)) {
      return true;
    }
  }

  return false;
}

function private function_631dbd66ab220555(usable, player) {
  if(usable.var_95479fa017b7b979 && isDefined(level.var_fa6a79a281dfe2a3.mdl)) {
    usable.var_69a1196ff0622b60++;
    usable function_426b18af971fc322();
    usable thread function_c63d3ba6b25a3d8e();
  }

  if(utility::flag("zm_vote_active") || utility::flag("exfil_active")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(isDefined(player) && isDefined(usable) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(usable.var_127b6f020192431e || !usable.var_3604ebf28ebcdb39 || !usable.var_95479fa017b7b979) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #icon: "ui_icon_zm_ping_rampage_indicator", #buttoncallout: &"shared_hintstrings/activate_rampage", #description: &"ZM_CURSE_INDUCER/CURSE_INDUCER_DESCRIPTION", #title: &"ZM_CURSE_INDUCER/CURSE_INDUCER_TITLE", #string: &"shared_hintstrings/activate_rampage", #type: "HINT_BUTTON"};
}

function private function_b156f070a660d682(player) {
  level endon(#"game_ended");

  if(utility::flag("zm_vote_active") || utility::flag("exfil_active")) {
    return;
  }

  if(player.interactions_disabled) {
    return;
  }

  if(!self.var_3604ebf28ebcdb39 || !self.var_95479fa017b7b979) {
    return;
  }

  self.var_127b6f020192431e = 1;
  self.var_3604ebf28ebcdb39 = 0;

  if(isDefined(level.var_fa6a79a281dfe2a3.mdl)) {
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "activate");
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("vfx", "on");
    level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("audio", "activate");
  }

  var_3faf858e79cd17bb = spawnStruct();
  var_3faf858e79cd17bb.var_13b821efe9485acc = &"ZM_CURSE_INDUCER/X_INITIATED_CURSE_INDUCER";
  var_3faf858e79cd17bb.description = &"ZM_CURSE_INDUCER/CURSE_INDUCER_ACTIVATE_DESCRIPTION";
  b_passed = zm_quest::vote_think(player, var_3faf858e79cd17bb, undefined, 3);
  self.var_127b6f020192431e = undefined;

  if(!b_passed) {
    if(isDefined(level.var_fa6a79a281dfe2a3.mdl)) {
      level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "deactivate");
      level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("vfx", "off");
      level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("audio", "off");
    }

    if(isDefined(self)) {
      self.var_3604ebf28ebcdb39 = 1;
    }

    return;
  }

  if(isDefined(self)) {
    self.var_95479fa017b7b979 = 0;
    self.var_3604ebf28ebcdb39 = 1;
  }

  level thread function_c3ebc6977ba19053();
}

function function_9f25631e8d88e2bd() {
  return level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6 ?? [];
}

function function_cb4f8b0d4f0c17ae(var_149792b82e27cb20) {
  return namespace_c4ffb30e278ebec8::function_9ee232e9e55c3939(var_149792b82e27cb20);
}

function function_64f6dcc68981b223(var_149792b82e27cb20) {
  if(!isDefined(level.var_fa6a79a281dfe2a3)) {
    return;
  }

  var_f8373945efaf680a = [];

  foreach(var_4446fb7b6b8c9fc2 in level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6) {
    if(var_4446fb7b6b8c9fc2.modifiertype == var_149792b82e27cb20) {
      namespace_c4ffb30e278ebec8::function_90442c590e60cb05(var_4446fb7b6b8c9fc2);
      continue;
    }

    var_f8373945efaf680a[var_f8373945efaf680a.size] = var_4446fb7b6b8c9fc2;
  }

  level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6 = var_f8373945efaf680a;
}

function function_6c19140a47ed7028() {
  if(!isDefined(level.var_fa6a79a281dfe2a3)) {
    return;
  }

  foreach(var_4446fb7b6b8c9fc2 in level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6) {
    namespace_c4ffb30e278ebec8::function_90442c590e60cb05(var_4446fb7b6b8c9fc2);
  }

  level.var_fa6a79a281dfe2a3.var_89db6aafc5939fb6 = [];
}

function function_438913a3164399c9(n) {
  if(!isDefined(level.var_fa6a79a281dfe2a3)) {
    return;
  }

  var_db2ab6ebd5ee2191 = n > 0 ? n : level.var_fa6a79a281dfe2a3.var_74761884f5182908.size;
  level.var_fa6a79a281dfe2a3.var_d8d945c5c51bc222 = var_db2ab6ebd5ee2191;
}

function function_b477dadfb1410aae(var_95479fa017b7b979) {
  if(!(isDefined(level.var_fa6a79a281dfe2a3) && isDefined(level.var_fa6a79a281dfe2a3.interact))) {
    return;
  }

  level.var_fa6a79a281dfe2a3.interact.var_95479fa017b7b979 = var_95479fa017b7b979;

  if(var_95479fa017b7b979) {
    level.var_fa6a79a281dfe2a3.interact setCursorHint("HINT_BUTTON");
    level.var_fa6a79a281dfe2a3.interact setHintString(&"shared_hintstrings/activate_rampage");
    return;
  }

  level.var_fa6a79a281dfe2a3.interact setCursorHint("HINT_NOBUTTON");
  level.var_fa6a79a281dfe2a3.interact setHintString(&"");
}

function function_efe6b1936113d24b(var_16af6624858ffa21) {
  if(!isDefined(level.var_fa6a79a281dfe2a3)) {
    return;
  }

  assert(isDefined(var_16af6624858ffa21), "<dev string:x14b>");

  if(isDefined(level.var_fa6a79a281dfe2a3.mdl)) {
    level.var_fa6a79a281dfe2a3.mdl.origin = var_16af6624858ffa21.origin;
    level.var_fa6a79a281dfe2a3.mdl.angles = var_16af6624858ffa21.angles;
  }

  if(isDefined(level.var_fa6a79a281dfe2a3.interact)) {
    level.var_fa6a79a281dfe2a3.interact notify(#"hash_6e6e2400a0a0fc37");
    level.var_fa6a79a281dfe2a3.interact delete();
  }

  if(level.var_fa6a79a281dfe2a3.var_9cb864481adaaefc) {
    level.var_fa6a79a281dfe2a3.interact = undefined;
    function_9094f25538aa1d86();
    return;
  }

  interact = interaction::register_interact(var_16af6624858ffa21.origin + (0, 0, 30), 64, &function_b156f070a660d682, &function_631dbd66ab220555);

  if(isDefined(interact)) {
    interact.var_3604ebf28ebcdb39 = 1;
    interact.var_95479fa017b7b979 = 1;
    interact.var_7d3c1031c8e3dfd7 = 0;
    interact.var_69a1196ff0622b60 = 0;
    interact setusefov(360);
    interact sethintonobstruction("show");
  }

  level.var_fa6a79a281dfe2a3.interact = interact;
  level.var_fa6a79a281dfe2a3.origin = var_16af6624858ffa21.origin;
  level.var_fa6a79a281dfe2a3.angles = var_16af6624858ffa21.angles;
  function_1572a91b3abc6866();
}

function private function_1572a91b3abc6866() {
  if(!isDefined(level.var_fa6a79a281dfe2a3.mdl)) {
    return;
  }

  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("base", "deactivate");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("vfx", "off");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("material", "on");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("icon", "on");
  level.var_fa6a79a281dfe2a3.mdl setscriptablepartstate("ambient", "on");
}

function private function_f95a29a720a2342c() {
  devgui::function_9082edeb5db93280("<dev string:x175>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x187>", "<dev string:x19d>", &function_281fed9e6c29b3);
  devgui::function_77df7fe7dd273e10();
}

function private function_281fed9e6c29b3() {
  if(!isDefined(level.var_fa6a79a281dfe2a3)) {
    iprintlnbold("<dev string:x1b4>");
    return;
  }

  var_ed100f9a07836d02 = {
    #angles: level.var_fa6a79a281dfe2a3.angles, #origin: level.var_fa6a79a281dfe2a3.origin
  };
  function_efe6b1936113d24b(var_ed100f9a07836d02);
  iprintlnbold("<dev string:x1d4>");
}

# /