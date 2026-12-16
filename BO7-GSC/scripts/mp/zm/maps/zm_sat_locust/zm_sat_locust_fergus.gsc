/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_fergus.gsc
*********************************************************************/

#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_e80b62c27f88cd32;

function private autoexec init() {
  utility::add_fx("rod_magic", "vfx_sat_levels_zm_locust_mq_fish_float_amb");
  level.var_6eb19557a84e3314 = {};
  level thread function_e3262e735d63ad3d();
  level thread function_c94ce6b17f026661();
  level thread function_440033d7cc342cdd();
  level thread function_5c68e03559f568d();
  level thread function_c025b703507bacf4();
  utility::flag_wait("loading_screen_fade_out_begin");

  debug_init();
}

function private function_e3262e735d63ad3d() {
  utility::flag_wait("loading_screen_fade_out_begin");
  var_b79ab0dc95b26a5f = utility::getStructArray("fishing_pole_loc", "script_noteworthy");
  var_249a7fc36cd1061 = [];

  foreach(rod in var_b79ab0dc95b26a5f) {
    item = function_dd472c8d2675f644(rod.origin, rod.angles);
    var_249a7fc36cd1061[var_249a7fc36cd1061.size] = item;
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_cfb312ccb01e6431", var_249a7fc36cd1061);
  level callback::add(#"hash_6b9fd6ddd4fa7f08", &function_7f4f6877d81fc769);
  level callback::add("quest_item_used", &function_e6025e370f214e3d);
  utility::flag_set("poles_initalized");
}

function private function_c94ce6b17f026661() {
  utility::flag_wait("scriptables_ready");
  level.var_6eb19557a84e3314.var_eae41bc5490a7f25 = utility::getStructArray("fishing_pole_stand_loc", "script_noteworthy");
  level.var_6eb19557a84e3314.var_b50675db2b05c5b4 = utility::getStructArray("fishing_hole_loc", "script_noteworthy");
  level.var_6eb19557a84e3314.var_1bba95c87cfcffc5 = utility::getStructArray("fishing_release_loc", "script_noteworthy");
  var_f4f26fcc4fca2ff4 = &function_8bc3c540e7a2;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_f4f26fcc4fca2ff4 = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", #"hash_d998df300dccc102");
  }

  foreach(Stand in level.var_6eb19557a84e3314.var_eae41bc5490a7f25) {
    Stand.scriptable = spawnscriptable(%"sat_zm_stand_fergus", Stand.origin, Stand.angles);
    Stand.scriptable setscriptablepartstate("usable", "disabled");
    interaction::function_2558ae94964fd952(Stand.scriptable, &function_9f3f6acade8440be, undefined, undefined, var_f4f26fcc4fca2ff4);
    Stand.scriptable.struct = Stand;
    Stand.scriptable.var_69cdc80f6505770f = utility::getStruct(Stand.target, "targetname");
    Stand.scriptable.var_69cdc80f6505770f.var_f9cd5cbcdb7bf574 = Stand;
  }

  foreach(var_12d72740175e8cac in level.var_6eb19557a84e3314.var_b50675db2b05c5b4) {
    var_12d72740175e8cac.scriptable = spawnscriptable(%"sat_zm_hole_fergus", var_12d72740175e8cac.origin, var_12d72740175e8cac.angles);
    var_12d72740175e8cac.scriptable setscriptablepartstate(#"vfx", #"enabled");
    var_12d72740175e8cac.scriptable.var_b3fd65f70afca6aa = 0;
    var_12d72740175e8cac.scriptable.struct = var_12d72740175e8cac;
    var_12d72740175e8cac.idx = int(strtok(var_12d72740175e8cac.groupid, "fishing_spot_")[0]);
    var_12d72740175e8cac.scriptable.var_c170a9e77722475d = utility::getStruct(var_12d72740175e8cac.target, "targetname");
  }

  utility::flag_set("fishing_spots_ready");
}

function private function_440033d7cc342cdd() {
  utility::flag_wait("scriptables_ready");
  var_a269a4efb8cbc0bf = utility::getStructArray("fishing_pole_barrel", "script_noteworthy");
  level.var_6eb19557a84e3314.var_ea38f328c2563561 = [];

  foreach(var_5304ba6d9393336 in var_a269a4efb8cbc0bf) {
    if(isDefined(var_5304ba6d9393336.target)) {
      var_c50461af94c08bab = utility::getStructArray(var_5304ba6d9393336.target, "targetname");
    } else {
      var_c50461af94c08bab = utility::getStructArray("in_barrel_fishing_rod", "script_noteworthy");
    }

    barrel = spawnscriptable(%"sat_zm_barrel_fergus", var_5304ba6d9393336.origin, var_5304ba6d9393336.angles);
    barrel setscriptablepartstate("ping", "enabled");
    barrel.var_5dbe424e52272333 = 1;
    barrel.var_b9b3141173bb8822 = var_c50461af94c08bab;
    barrel thread function_2b6ff212b41877f9();
    interaction::function_2558ae94964fd952(barrel, &function_606e2bee7e73992a, undefined, undefined, &function_9b358cc55447cda6);
    level.var_6eb19557a84e3314.var_ea38f328c2563561[level.var_6eb19557a84e3314.var_ea38f328c2563561.size] = barrel;
  }
}

function private function_5c68e03559f568d() {
  level.var_6eb19557a84e3314.var_2870643174e16d7d = [%"hash_3b91517f24547229", %"hash_3f8f43702c6cf00", %"hash_62e131cf5b4ac168"];
  level.var_6eb19557a84e3314.var_83f376a30c506f71 = [%"hash_150254a440bc8bbf", %"hash_7c820c39c69c1318", %"hash_36a78d1beabdd6f0"];
  level.var_6eb19557a84e3314.var_f0aea41dde4e372b = 0;
  level.var_6eb19557a84e3314.var_cf07f1a305b69864 = 3;
  level.var_6eb19557a84e3314.var_1cb924da3ef7432b = 1;
  level.var_6eb19557a84e3314.var_113cd2679b20848d = 4;
  level.var_6eb19557a84e3314.var_52c648448262fe13 = 0;
  level.var_6eb19557a84e3314.var_57067fd45c59acc5 = 0;
  level.var_6eb19557a84e3314.var_2ceebe70523dfb47 = 0;
  level.var_6eb19557a84e3314.var_57e92172af563c97 = 0;
  level.var_6eb19557a84e3314.var_2219fd082a1a34b3 = 2;
  level.var_6eb19557a84e3314.var_f6ba035cd4dec616 = 2;
  level.var_6eb19557a84e3314.var_35816d56646de390 = 5;
  level.var_6eb19557a84e3314.var_c258347c5d5bff18 = 5;
}

function private function_e6025e370f214e3d(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_fergus" || params.bundle.scriptable == % "hash_2748f9c3ea15c1e8") {
    params.player function_c58d10b4f34e8525(1);
    zm_quest::function_55fa563df88a2834(#"hash_4c9cc3cf85d5472c", #"fishing_rod", 1, params.player);
    params.player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);

    foreach(barrel in level.var_6eb19557a84e3314.var_ea38f328c2563561) {
      if(barrel.var_5dbe424e52272333 < 4) {
        barrel.var_5dbe424e52272333++;
      }
    }

    if(!utility::flag(#"hash_fdfdc31dcb64df13")) {
      function_49218c16f4815e4();
    }
  }
}

function private function_7f4f6877d81fc769(params) {
  if(params.bundle.ref != % "sat_zm_quest_locust_fergus") {
    return true;
  }

  if(params.player function_c981f5f464e676e5() || params.scriptable.var_2ba0e7a9b89e5856) {
    return false;
  }

  return true;
}

function private function_606e2bee7e73992a(player) {
  if(player function_c981f5f464e676e5() || self.var_23ad77aadf447ce9 >= self.var_5dbe424e52272333) {
    return;
  }

  if(!utility::flag(#"hash_fdfdc31dcb64df13")) {
    function_49218c16f4815e4();
  }

  level callback::callback("fishing_barrel_used");
  playsoundatpos(self.origin, "evt_fishing_rod_pickup_item");
  player function_c58d10b4f34e8525(1);
  zm_quest::function_55fa563df88a2834(#"hash_4c9cc3cf85d5472c", #"fishing_rod", 1, player);
  player thread common_item::function_29cda7adf128f6fb(getscriptbundle(%"hash_2ac03b2925ecadc1"), 1);
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);

  if(isDefined(self.var_b9b3141173bb8822[self.var_23ad77aadf447ce9].var_9477c03d5f621323)) {
    self.var_b9b3141173bb8822[self.var_23ad77aadf447ce9].var_9477c03d5f621323 freescriptable();
  }

  self.var_23ad77aadf447ce9++;
}

function private function_2b6ff212b41877f9() {
  self notify(#"hash_b0fc615a8bfcadbf");
  self endon(#"hash_b0fc615a8bfcadbf");
  level endon(#"game_over");

  while(true) {
    self.var_23ad77aadf447ce9 = 0;

    for(i = 0; i < self.var_5dbe424e52272333; i++) {
      var_6720577a9c2306b4 = self.var_b9b3141173bb8822[i];

      if(!isDefined(var_6720577a9c2306b4.var_9477c03d5f621323)) {
        var_6720577a9c2306b4.var_9477c03d5f621323 = function_dd472c8d2675f644(var_6720577a9c2306b4.origin, var_6720577a9c2306b4.angles, 1);
      }
    }

    level waittill(#"on_round_end");
  }
}

function private function_9b358cc55447cda6(interact, player) {
  if(player function_c981f5f464e676e5()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #description: &"zm_sat_locust/rod_barrel_hint", #title: &"zm_sat_locust/rod_barrel_title", #icon: "sat_ui_icon_zm_ping_fishing_rod_01", #type: "HINT_BUTTON"};
}

function function_49218c16f4815e4() {
  utility::flag_set(#"hash_fdfdc31dcb64df13");

  foreach(var_12d72740175e8cac in level.var_6eb19557a84e3314.var_b50675db2b05c5b4) {
    var_12d72740175e8cac.scriptable thread function_28ef017417acf8d8();
  }

  foreach(Stand in level.var_6eb19557a84e3314.var_eae41bc5490a7f25) {
    Stand.scriptable setscriptablepartstate("usable", "enabled");
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

#using_animtree("zm_sat_locust_scriptables");

function private function_c025b703507bacf4() {
  level.scr_animtree["fishing_rod"] = #animtree;
  level.scr_anim["fishing_rod"]["cast_out"][0] = % sat_zm_fishing_rod_cast_out_anim;
  level.scr_eventanim["fishing_rod"]["cast_out"][0] = % "sat_zm_fishing_rod_cast_out_anim";
  level.scr_animtree["fishing_rod"] = #animtree;
  level.scr_anim["fishing_rod"]["idle"][0] = % sat_zm_fishing_nibbling_on_bait_anim;
  level.scr_eventanim["fishing_rod"]["idle"][0] = % "sat_zm_fishing_nibbling_on_bait_anim";
  level.scr_animtree["fishing_rod"] = #animtree;
  level.scr_anim["fishing_rod"]["catch_on_line"][0] = % sat_zm_fishing_set_on_hook_anim;
  level.scr_eventanim["fishing_rod"]["catch_on_line"][0] = % "sat_zm_fishing_set_on_hook_anim";
  level.scr_animtree["fishing_rod"] = #animtree;
  level.scr_anim["fishing_rod"]["bobbbing"][0] = % sat_zm_fishing_bobbing_anim;
  level.scr_eventanim["fishing_rod"]["bobbbing"][0] = % "sat_zm_fishing_bobbing_anim";
  level.scr_animtree["fishing_rod"] = #animtree;
  level.scr_anim["fishing_rod"]["reel_in"][0] = % sat_zm_fishing_reeled_in_anim;
  level.scr_eventanim["fishing_rod"]["reel_in"][0] = % "sat_zm_fishing_reeled_in_anim";
  level.scr_animtree["fishing_rod"] = #animtree;
  level.scr_anim["fishing_rod"]["pulled_away"][0] = % sat_zm_fishing_pulled_away_anim;
  level.scr_eventanim["fishing_rod"]["pulled_away"][0] = % "sat_zm_fishing_pulled_away_anim";
}

function function_7de960b048b6cca6() {}

function private function_aa5c1a22309d79ca(player) {
  self notify(#"hash_113944bdbbf805ea");
  self endon(#"hash_113944bdbbf805ea");
  level endon(#"game_ended");
  level endon(#"zm_game_over");
  self endon(#"hash_4b069fb0a7cf1081");
  self endon(#"hash_956c8b0df2ce8f71");
  player waittill(#"death_or_disconnect");
  var_7a043757a91d4260 = self.var_69cdc80f6505770f.scriptable getscriptablepartstate("vfx") == "enabled_irradiated";

  if(var_7a043757a91d4260) {
    if(!self.var_7eab4c144c4c6f7b) {
      self waittill(#"hash_82d641a2cc94e6cb");
    }

    self.var_69cdc80f6505770f.scriptable thread function_269735aa7872cd67();
  }

  thread function_7e5525cd5b0b543();
}

function private function_9f3f6acade8440be(player) {
  self notify(#"hash_8d02ba43b85814fc");
  self endon(#"hash_8d02ba43b85814fc");

  if(!self.var_69cdc80f6505770f.scriptable.var_4533813cb297530f) {
    return;
  }

  if(!self.var_b71fe93f69521a61 && !player function_c981f5f464e676e5()) {
    return;
  }

  if(self.var_263b6ebc9fcb2ed3 && player != self.var_263b6ebc9fcb2ed3) {
    return;
  }

  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);

  if(!isDefined(self.var_b71fe93f69521a61) && !isDefined(self.var_263b6ebc9fcb2ed3) && player function_c981f5f464e676e5()) {
    thread function_aa5c1a22309d79ca(player);
    player function_c58d10b4f34e8525(0);
    self.var_263b6ebc9fcb2ed3 = player;
    function_438639be07ebc488();
    self.var_b71fe93f69521a61 scriptmodelplayanim("sat_zm_fishing_rod_cast_out_anim", undefined, undefined, 1);
    self setscriptablepartstate("audio", "cast_out");
    self.var_69cdc80f6505770f.scriptable setscriptablepartstate("water_spash", "enabled");
    thread function_d2a597e52ca074dc();
    params = {
      #player: player, #var_b71fe93f69521a61: self.var_b71fe93f69521a61, #var_69cdc80f6505770f: self.struct
    };
    level callback::callback("fergus_rod_placed", params);
    return;
  }

  if(isDefined(self.var_b71fe93f69521a61) && self.var_263b6ebc9fcb2ed3 == player) {
    self notify(#"hash_4b069fb0a7cf1081");

    if(self.var_7eab4c144c4c6f7b) {
      iprintlnbold("<dev string:x24>");

      self setscriptablepartstate("usable", "disabled");
      self setscriptablepartstate("audio", "reel_in");
      self.var_69cdc80f6505770f.scriptable setscriptablepartstate("water_spash", "enabled");
      self.var_b71fe93f69521a61 scriptmodelplayanim("sat_zm_fishing_reeled_in_anim", undefined, undefined, 2);
      self.var_678e30c3c3ad3edc = 1;
      wait 1.25;
      self.var_678e30c3c3ad3edc = 0;
      self.var_7eab4c144c4c6f7b = 0;
      self setscriptablepartstate("audio", "success");
      stopFXOnTag(level._effect["rod_magic"], self.var_b71fe93f69521a61, "j_butt_01");
      self.var_69cdc80f6505770f.scriptable thread function_269735aa7872cd67(player);
    } else {
      var_7a043757a91d4260 = self.var_69cdc80f6505770f.scriptable getscriptablepartstate("vfx") == "enabled_irradiated";

      if(zm_quest::function_b0a5181ebe7bb905() && var_7a043757a91d4260 && utility::flag(#"hash_35fd63a75bced24f") && !utility::flag(#"hash_35fd64a75bced402")) {
        utility::flag_clear(#"hash_35fd63a75bced24f");
        level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
      }
    }

    player function_c58d10b4f34e8525(1);
    self.var_d8c01564b28b72c7 = 0;
    self.var_263b6ebc9fcb2ed3 = undefined;
    self setscriptablepartstate("audio", "rod_from_holder");
    waitframe();
    function_dd503f2010da4a74();
  }
}

function private function_8bc3c540e7a2(interact, player) {
  if(!interact.var_69cdc80f6505770f.scriptable.var_4533813cb297530f) {
    return {
      #string: &"zm_sat_locust/hint_no_fish", #var_26bbd300351fde34: 0, #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function private function_d2a597e52ca074dc() {
  level endon(#"game_ended");
  self.var_263b6ebc9fcb2ed3 endon(#"death_or_disconnect");
  self endon(#"hash_82d641a2cc94e6cb");
  self endon(#"hash_4b069fb0a7cf1081");
  self endon(#"hash_956c8b0df2ce8f71");
  wait 1.2;
  self.var_d8c01564b28b72c7 = 1;
  self setscriptablepartstate("audio", "rod_into_holder");
  self setscriptablepartstate("usable", "enabled");
  var_754976b2e08d514f = self.var_69cdc80f6505770f.scriptable;
  self.var_b71fe93f69521a61 scriptmodelplayanim("sat_zm_fishing_nibbling_on_bait_anim", undefined, undefined, 1);
  time_waited = 0;
  var_7a043757a91d4260 = var_754976b2e08d514f getscriptablepartstate("vfx") == "enabled_irradiated";

  if(zm_quest::function_b0a5181ebe7bb905() && var_7a043757a91d4260) {
    utility::flag_set(#"hash_35fd63a75bced24f");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  thread function_60b4905f1aaa4e5b();
  wait 5;

  while(true) {
    wait 2;
    time_waited += 2;
    var_2517dd2b8b28893e = self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d.var_9800444961e2dff6 ?? 40;

    if(var_754976b2e08d514f.var_4533813cb297530f && utility::percent_chance(var_2517dd2b8b28893e) || level.var_84efa2291c6f053b || time_waited >= 20) {
      function_e0094abe235fcc78();
    }
  }
}

function private function_60b4905f1aaa4e5b() {
  self notify(#"hash_feb3e27026630924");
  self endon(#"hash_feb3e27026630924");
  self endon(#"game_ended");
  self endon(#"hash_4b069fb0a7cf1081");
  self endon(#"hash_82d641a2cc94e6cb");
  self endon(#"hash_956c8b0df2ce8f71");
  var_64344c2915be3ecc = isDefined(self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d) ? self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d.var_6d2623f6214ace88 : 20;
  wait var_64344c2915be3ecc;
  function_e0094abe235fcc78();
}

function private function_e0094abe235fcc78() {
  var_754976b2e08d514f = self.var_69cdc80f6505770f.scriptable;
  var_7f30e21cc431ca00 = int(zm_round_logic::function_c00961f92fc28240() / 15) + 1;
  var_7f30e21cc431ca00 = var_7f30e21cc431ca00 > 3 ? 3 : var_7f30e21cc431ca00;
  var_2b784f49da3d7836 = min(3, var_7f30e21cc431ca00);
  var_754976b2e08d514f.var_b645a67076ea8385 = [];

  for(i = 0; i < var_2b784f49da3d7836; i++) {
    var_754976b2e08d514f.var_b645a67076ea8385[var_754976b2e08d514f.var_b645a67076ea8385.size] = function_8ba6567444d2d7b();
  }

  iprintlnbold("<dev string:x30>");

  self setscriptablepartstate("audio", "on_the_hook");
  function_afd15abcb8d8b59a();
}

function function_afd15abcb8d8b59a() {
  self notify(#"hash_82d641a2cc94e6cb");
  self.var_69cdc80f6505770f.scriptable notify(#"hash_82d641a2cc94e6cb");
}

function private function_8ba6567444d2d7b() {
  profilestart();
  var_b645a67076ea8385 = function_f64393e02b6c8f12(self.var_263b6ebc9fcb2ed3);
  var_a282278e0357849b = isDefined(self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d) ? self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d.var_b715f87dfd5f250a : 5;

  if(!isDefined(var_b645a67076ea8385)) {
    profilestop();
    return undefined;
  }

  if(self.var_263b6ebc9fcb2ed3 && !self.var_263b6ebc9fcb2ed3.var_9c592b2357aff0e9) {
    self.var_263b6ebc9fcb2ed3 thread zm_vo::function_8c1a12974bd11f01(#"hash_d36b610919094be4");
    self.var_263b6ebc9fcb2ed3.var_9c592b2357aff0e9 = 1;
  }

  self.var_7eab4c144c4c6f7b = 1;
  var_ef682ab377047b82 = zm_quest::function_b0a5181ebe7bb905() && var_b645a67076ea8385 == "uranium";

  if(var_ef682ab377047b82) {
    utility::flag_set(#"hash_35fd64a75bced402");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    thread function_c523ce8c548b87bd(var_a282278e0357849b, 0);
  } else {
    thread function_c523ce8c548b87bd(var_a282278e0357849b);
  }

  profilestop();
  return var_b645a67076ea8385;
}

function private function_f64393e02b6c8f12(player) {
  var_69cdc80f6505770f = self.var_69cdc80f6505770f.scriptable;
  var_7a043757a91d4260 = var_69cdc80f6505770f getscriptablepartstate("vfx") == "enabled_irradiated";

  if(var_7a043757a91d4260 && level.var_6eb19557a84e3314.var_cbec9bf7ad43437e) {
    level.var_6eb19557a84e3314.var_cbec9bf7ad43437e = 0;
    return "uranium";
  } else if(var_7a043757a91d4260 && !level.var_6eb19557a84e3314.var_cbec9bf7ad43437e) {
    return;
  }

  var_4f7c497032717657 = getdvarint(@ "hash_c5e7c59f3a6a92bf", 60);
  var_f2175427f10f8721 = isDefined(self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d) ? self.var_263b6ebc9fcb2ed3.var_e38a51443e8fe60d.var_9800444961e2dff6 : var_4f7c497032717657;

  if(var_69cdc80f6505770f.struct.var_cccf2c6d9841b04b || utility::percent_chance(var_f2175427f10f8721)) {
    return "loot";
  }

  return "zombie";
}

function private function_c523ce8c548b87bd(var_c8583d24f2517ab9, var_2f8e3c8041bdf5b4 = 1) {
  level endon(#"game_ended");
  self endon(#"hash_4b069fb0a7cf1081");
  self.var_b71fe93f69521a61 endon(#"death");
  self.var_b71fe93f69521a61 scriptmodelplayanim("sat_zm_fishing_set_on_hook_anim", undefined, undefined, 1);
  playFXOnTag(level._effect["rod_magic"], self.var_b71fe93f69521a61, "j_butt_01");
  wait 5;
  self.var_b71fe93f69521a61 scriptmodelplayanim("sat_zm_fishing_bobbing_anim", undefined, undefined, 1);
  wait var_c8583d24f2517ab9 - 5;

  if(var_2f8e3c8041bdf5b4) {
    thread function_7e5525cd5b0b543();
  }
}

function private function_7e5525cd5b0b543() {
  self notify(#"hash_956c8b0df2ce8f71");
  level notify(#"hash_9b04c48191f2fee5");
  stopFXOnTag(level._effect["rod_magic"], self.var_b71fe93f69521a61, "j_butt_01");

  foreach(var_b645a67076ea8385 in self.var_69cdc80f6505770f.scriptable.var_b645a67076ea8385) {
    if(var_b645a67076ea8385 === "uranium") {
      level callback::callback(#"hash_521d7ba37c0a60b3", {
        #var_69cdc80f6505770f: self.var_69cdc80f6505770f
      });
    }
  }

  self.var_69cdc80f6505770f.scriptable thread function_c89c7a96d390d153();
  self.var_69cdc80f6505770f.scriptable setscriptablepartstate("vfx", "disabled");
  self setscriptablepartstate("audio", "lost_catch");

  if(isDefined(self.var_263b6ebc9fcb2ed3) && !self.var_263b6ebc9fcb2ed3.var_3e0a3ca7352ad065) {
    self.var_263b6ebc9fcb2ed3 thread zm_vo::function_8c1a12974bd11f01(#"hash_99c78e874943696d");
    self.var_263b6ebc9fcb2ed3.var_3e0a3ca7352ad065 = 1;
  }

  self.var_7eab4c144c4c6f7b = 0;

  if(isDefined(self.var_263b6ebc9fcb2ed3)) {
    self.var_263b6ebc9fcb2ed3 function_c58d10b4f34e8525(2);
    self.var_263b6ebc9fcb2ed3 = undefined;
  }

  self.var_b71fe93f69521a61 scriptmodelplayanim("sat_zm_fishing_pulled_away_anim", undefined, undefined, 3);
  var_af18b3855614b3a8 = self.var_b71fe93f69521a61.origin + anglesToForward(self.var_b71fe93f69521a61.angles) * 150 + (0, 0, 75);
  var_84c2e5293e01204c = self.var_69cdc80f6505770f.scriptable.origin - (0, 0, 20);
  self.var_b71fe93f69521a61 utility::function_8001268940441423(self.var_b71fe93f69521a61.origin, var_84c2e5293e01204c, var_af18b3855614b3a8, 1, 0, 0);
  function_dd503f2010da4a74();
  thread function_277117ae7b9425e5(self.var_69cdc80f6505770f.scriptable);
}

function private function_438639be07ebc488() {
  var_9ea5cce461021d7e = self.origin + anglestoup(self.angles) * -2 + anglestoright(self.angles) * 3.5;
  var_84a903dcdf87ad14 = self.angles - (-11, 90, 0);
  self.var_b71fe93f69521a61 = utility::spawn_model(%"sat_zm_locust_fishing_rod_01", var_9ea5cce461021d7e, var_84a903dcdf87ad14);
}

function private function_dd503f2010da4a74() {
  if(!isDefined(self.var_b71fe93f69521a61)) {
    return;
  }

  self.var_b71fe93f69521a61 delete();
  self.var_b71fe93f69521a61 = undefined;
}

function function_a8ad37b2058b4639() {}

function private function_28ef017417acf8d8() {
  level endon(#"game_ended");
  self.var_4533813cb297530f = 1;

  if(self getscriptablepartstate(#"vfx") != "enabled_irradiated") {
    self setscriptablepartstate(#"vfx", #"enabled");
  }
}

function private function_c89c7a96d390d153() {
  level waittill(#"on_round_end");
  thread function_28ef017417acf8d8();
}

function private function_269735aa7872cd67(player) {
  level endon(#"game_ended");
  function_325b3bf9797f5149(self.var_b645a67076ea8385, player);

  if(!isDefined(self.var_2034e56efebccc6e)) {
    self.var_2034e56efebccc6e = 0;
  }

  self.var_2034e56efebccc6e++;
  thread function_277117ae7b9425e5(self);
  level waittill(#"on_round_end");
  self.var_2034e56efebccc6e = 0;
  self.var_a9904e96e7c5cdef = 0;

  iprintlnbold("<dev string:x43>");

  thread function_28ef017417acf8d8();
}

function private function_325b3bf9797f5149(var_1fa1fcabc2e9eecc, player) {
  for(i = 0; i < var_1fa1fcabc2e9eecc.size; i++) {
    var_33bfc916126abc8 = undefined;

    switch (var_1fa1fcabc2e9eecc[i]) {
      case #"hash_7da50b39ef481517":
        var_33bfc916126abc8 = function_dfcfc552b14fee2a(i);
        break;
      case #"hash_f695947f7a9ce23f":
        thread function_db1b0d7f41977e79(i, player);
        break;
      case #"hash_9941fa6e7e21bf9e":
        thread function_b027f11ff8a76d01(i, player);
        break;
      default:
        break;
    }

    params = {
      #player: player, #var_69cdc80f6505770f: self.struct, #var_d95193c0a1bf4b84: var_33bfc916126abc8
    };
    level callback::callback("fergus_general_catch_success", params);

    if(self.var_b3fd65f70afca6aa) {
      self.var_b3fd65f70afca6aa = 0;
      break;
    }
  }

  self.var_b645a67076ea8385 = undefined;
}

function private function_dfcfc552b14fee2a(i) {
  profilestart();
  var_d79b5bf18ede7af8 = self.struct.var_f9cd5cbcdb7bf574.scriptable;
  player = var_d79b5bf18ede7af8.var_263b6ebc9fcb2ed3;
  var_6a892f8fbe7f8267 = [0, 20, -20];
  var_cbff355a2113d566 = isDefined(player.var_e38a51443e8fe60d);
  var_ad7e9e3909abbdca = var_cbff355a2113d566 ? 6 : 4;

  if(var_cbff355a2113d566 && !self.var_a9904e96e7c5cdef && utility::percent_chance(15)) {
    self.var_a9904e96e7c5cdef = 1;
    end_origin = getclosestpointonnavmesh(self.var_c170a9e77722475d.origin);

    if(level.var_6eb19557a84e3314.var_113cd2679b20848d > 0 && utility::percent_chance(10)) {
      powerups::function_7275e99e3c9ca9a2("free_perk", end_origin, "quest");
      level.var_6eb19557a84e3314.var_113cd2679b20848d--;
    } else {
      powerups::function_7275e99e3c9ca9a2(utility::array_random(["full_ammo", "full_power", "full_armor", "double_points", "bonus_points_team", "insta_kill", "nuke"]), end_origin, "quest");
    }

    player playsoundtoplayer("evt_ee_viking_helmet_success", player, player);
  } else {
    self setscriptablepartstate(#"vfx", #"hash_7938210ac9f7239a");
    spawn_origin = var_d79b5bf18ede7af8.var_b71fe93f69521a61 gettagorigin("tag_fx_02");
    offset = anglestoleft(self.var_c170a9e77722475d.angles) * var_6a892f8fbe7f8267[i];
    end_origin = getclosestpointonnavmesh(self.var_c170a9e77722475d.origin + offset);
    spawn_options = common_item::function_f5dfaa3bbdf99a33(end_origin, spawn_origin, self.angles);
    var_77c2e455fcde5ca1 = level.var_6eb19557a84e3314.var_f0aea41dde4e372b;
    var_45b5c11d0702ebb8 = level callback::response(0, "fergus_override_catch_item", {
      #var_754976b2e08d514f: self, #var_69cdc80f6505770f: self.struct, #angles: self.angles, #from_origin: spawn_origin, #var_333e3dd12305988e: end_origin
    });

    if(var_45b5c11d0702ebb8) {
      self.var_b3fd65f70afca6aa = 1;
    }

    if(level.var_6eb19557a84e3314.var_52c648448262fe13 && level.var_6eb19557a84e3314.var_2219fd082a1a34b3 > 0 && utility::percent_chance(33)) {
      itembundle = getscriptbundle("itemspawnentry:zm_sat_item_killstreak_zm_dinj");
      item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
      item.var_e78811eec0c27aa = 1;
      level.var_6eb19557a84e3314.var_2219fd082a1a34b3--;
    } else if(level.var_6eb19557a84e3314.var_57067fd45c59acc5 && level.var_6eb19557a84e3314.var_f6ba035cd4dec616 > 0 && utility::percent_chance(33)) {
      itembundle = getscriptbundle("itemspawnentry:zm_sat_item_killstreak_rcxd");
      item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
      item.var_e78811eec0c27aa = 1;
      level.var_6eb19557a84e3314.var_f6ba035cd4dec616--;
    } else if(level.var_6eb19557a84e3314.var_2ceebe70523dfb47 && level.var_6eb19557a84e3314.var_35816d56646de390 > 0 && utility::percent_chance(33)) {
      itembundle = getscriptbundle("itemspawnentry:zm_sat_item_killstreak_zm_bernard_primary");
      item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
      item.var_e78811eec0c27aa = 1;
      level.var_6eb19557a84e3314.var_35816d56646de390--;
    } else if(level.var_6eb19557a84e3314.var_57e92172af563c97 && level.var_6eb19557a84e3314.var_c258347c5d5bff18 > 0 && utility::percent_chance(33)) {
      itembundle = getscriptbundle("itemspawnentry:zm_sat_item_killstreak_zm_bernard_secondary");
      item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
      item.var_e78811eec0c27aa = 1;
      level.var_6eb19557a84e3314.var_c258347c5d5bff18--;
    } else if(level.var_6eb19557a84e3314.var_cf07f1a305b69864 > 0 && utility::percent_chance(var_ad7e9e3909abbdca)) {
      itembundle = getscriptbundle("itemspawnentry:zm_sat_item_revive_self_revive");
      item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
      level.var_6eb19557a84e3314.var_cf07f1a305b69864--;
    } else if(var_cbff355a2113d566 && level.var_6eb19557a84e3314.var_1cb924da3ef7432b > 0 && utility::percent_chance(2.5)) {
      itembundle = getscriptbundle("itemspawnentry:zm_sat_item_weapon_pi_raygun");
      item = common_item::function_61c2c0251e742ffd(itembundle, undefined, spawn_options);
      level.var_6eb19557a84e3314.var_1cb924da3ef7432b--;
    } else if(!var_45b5c11d0702ebb8) {
      var_b8940482a4a47246 = var_cbff355a2113d566 ? level.var_6eb19557a84e3314.var_83f376a30c506f71 : level.var_6eb19557a84e3314.var_2870643174e16d7d;
      var_99bf86a75313e376 = var_b8940482a4a47246[var_77c2e455fcde5ca1];
      [item] = common_item::function_38cde6a6acb68ea6(var_99bf86a75313e376, 1, spawn_options);

      if(item.type == "zmloot_sat_killstreak_rcxd" || item.type == "zmloot_killstreak_zm_dinj") {
        item.var_e78811eec0c27aa = 1;
      }
    }

    if(self.struct.var_cccf2c6d9841b04b) {
      self.struct.var_cccf2c6d9841b04b = undefined;
    }

    profilestop();
    return item;
  }

  profilestop();
}

function private function_db1b0d7f41977e79(i, player) {
  self endon(#"game_ended");
  var_6a892f8fbe7f8267 = [0, 20, -20];
  self setscriptablepartstate(#"vfx", #"hash_7938210ac9f7239a");
  boot = function_2cedc06898c83328(var_6a892f8fbe7f8267[i]);
  var_30085f70fc117162 = {
    #angles: (0, 0, 0), #origin: boot.origin
  };
  params = {
    #var_707da3d8103e2714: 1, #var_30085f70fc117162: var_30085f70fc117162, #var_17701b6cda5a0d3a: "zombie_base"};
  zm = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(!zm) {
    return;
  }

  zm.var_15598d8e493afe88 = 1;
  zm.var_a13bed1ac47e1b2c = 1;
  level callback::callback(#"hash_4063b53825f36952", {
    #player: player, #zombie: zm
  });
}

function function_2cedc06898c83328(var_6a892f8fbe7f8267 = 0) {
  var_d79b5bf18ede7af8 = self.struct.var_f9cd5cbcdb7bf574.scriptable;
  spawn_origin = var_d79b5bf18ede7af8.var_b71fe93f69521a61 gettagorigin("tag_fx_02");
  offset = anglestoleft(self.var_c170a9e77722475d.angles) * var_6a892f8fbe7f8267;
  end_origin = getclosestpointonnavmesh(self.var_c170a9e77722475d.origin + offset);
  payload = calcscriptablepayloadgravityarc(spawn_origin, getgroundposition(end_origin, 16));
  var_29eefe9a3dc4d3b8 = end_origin - spawn_origin;
  var_56b83f2949dcd213 = vectortoangles((var_29eefe9a3dc4d3b8[0], var_29eefe9a3dc4d3b8[1], 0));
  var_7c59ffbcb017b6ac = spawnscriptable(%"sat_zm_boot_fergus", spawn_origin, var_56b83f2949dcd213, undefined, payload);
  var_7c59ffbcb017b6ac setscriptablepartstate("audio", "reeled_in");
  wait 2;
  var_7c59ffbcb017b6ac setscriptablepartstate("audio", "spawn_zm");
  var_7c59ffbcb017b6ac setscriptablepartstate("vfx", "spawn_zm");
  var_7c59ffbcb017b6ac utility::delaycall(3, &freescriptable);
  earthquake(0.3, 2, var_7c59ffbcb017b6ac.origin, 256);
  wait 2;
  earthquake(1, 0.5, var_7c59ffbcb017b6ac.origin, 256);
  return var_7c59ffbcb017b6ac;
}

function private function_b027f11ff8a76d01(i, player) {
  self setscriptablepartstate(#"vfx", #"hash_68f1965cbb34c2ac");
  var_6a892f8fbe7f8267 = [0, 20, -20];
  offset = anglestoleft(self.var_c170a9e77722475d.origin) * var_6a892f8fbe7f8267[i];
  spawn_origin = getclosestpointonnavmesh(self.var_c170a9e77722475d.origin + offset);
  level callback::callback(#"hash_2e6a3e8ab42d76c5", {
    #player: player, #spawn_origin: spawn_origin
  });
}

function private function_277117ae7b9425e5(var_754976b2e08d514f) {
  level endon(#"game_ended");
  level endon(#"on_round_end");
  thread function_473cd46392037f1e();
  wait 1;
  level endon(#"hash_3d3e49f7fe1007fd");
  var_754976b2e08d514f.var_4533813cb297530f = 0;

  if(!isDefined(self.struct.var_f9cd5cbcdb7bf574)) {
    return;
  }

  self.struct.var_f9cd5cbcdb7bf574.scriptable setscriptablepartstate("usable", "enabled");
}

function private function_473cd46392037f1e() {
  level endon(#"game_ended");
  level endon(#"hash_3d3e49f7fe1007fd");
  level waittill(#"on_round_end");

  if(!isDefined(self.struct.var_f9cd5cbcdb7bf574)) {
    return;
  }

  self.struct.var_f9cd5cbcdb7bf574.scriptable setscriptablepartstate("usable", "enabled");
}

function function_c38092426e9ef6f5() {}

function function_3121067142085a2d() {}

function private function_dd472c8d2675f644(spawn_origin, spawn_angles, var_2ba0e7a9b89e5856 = 0) {
  spawnoptions = common_item::function_bc5ff2958b71a708(spawn_origin, spawn_angles);
  spawnoptions.var_fd47e835523b473f = 1;
  spawnoptions.critical = 1;
  asset = namespace_e495dd30b8e3f508::function_cfc5f86962c886fd(%"zmloot_sat_locust_quest_fergus");
  params = {
    #asset: asset, #spawnoptions: spawnoptions
  };
  rod = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);

  if(var_2ba0e7a9b89e5856) {
    rod.var_2ba0e7a9b89e5856 = 1;
  }

  return rod;
}

function function_c58d10b4f34e8525(var_7b2506640850ad36) {
  zm_quest::function_b57dfe9625966b0b(#"hash_4c9cc3cf85d5472c", 0, #"fishing_rod", var_7b2506640850ad36, undefined, self);

  if(var_7b2506640850ad36 == 1) {
    self.var_38152b2e3b2bcfb1 = 0;
    return;
  }

  self.var_38152b2e3b2bcfb1 = 1;
}

function function_c981f5f464e676e5() {
  if(self.var_38152b2e3b2bcfb1) {
    return 0;
  }

  var_c1bac0d1fd52d9d1 = zm_quest::function_6b5f09e88a4edfce(#"hash_4c9cc3cf85d5472c", 0, #"fishing_rod", self);
  return var_c1bac0d1fd52d9d1;
}

function __debug() {}

function private debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x5f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6b>", "<dev string:x74>", &function_8f1d8bfc8b242861);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x84>", "<dev string:x97>", &function_62a43eab3b05faa);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb3>", "<dev string:xc8>", &function_411d76cb1d83ec56);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xdd>", "<dev string:xf6>", &function_8c72e25539f3fa32);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10f>", "<dev string:x125>", &function_e1221c503c2e6c18);
  devgui::function_77df7fe7dd273e10();
}

function function_8f1d8bfc8b242861() {
  var_da97fa56b19bde65 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cfb312ccb01e6431");

  foreach(var_f9cd5cbcdb7bf574 in var_da97fa56b19bde65) {
    var_f9cd5cbcdb7bf574 freescriptable();
  }

  foreach(player in level.players) {
    player function_c58d10b4f34e8525(1);
    zm_quest::function_55fa563df88a2834(#"hash_4c9cc3cf85d5472c", #"fishing_rod", 1, player);
  }

  foreach(barrel in level.var_6eb19557a84e3314.var_ea38f328c2563561) {
    barrel.var_5dbe424e52272333 = 4;
  }

  function_49218c16f4815e4();
}

function function_62a43eab3b05faa() {
  if(!isDefined(level.var_84efa2291c6f053b)) {
    level.var_84efa2291c6f053b = 0;
  }

  level.var_84efa2291c6f053b = !level.var_84efa2291c6f053b;

  if(level.var_84efa2291c6f053b) {
    iprintlnbold("<dev string:x136>");

    return;
  }

  iprintlnbold("<dev string:x146>");
}

function private function_411d76cb1d83ec56() {
  var_be4a979112a66db0 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_cfb312ccb01e6431");

  if(level.var_6eb19557a84e3314.var_9fe69feacafad312) {
    level.var_6eb19557a84e3314.var_9fe69feacafad312 = 0;
    level notify(#"hash_75d86cc736e2a5d8");
    return;
  }

  level.var_6eb19557a84e3314.var_9fe69feacafad312 = 1;

  foreach(rod in var_be4a979112a66db0) {
    debug::line(rod, rod.origin + (0, 0, 1000), (0, 1, 0), undefined, "<dev string:x159>");
    debug::sphere(rod, 30, (0, 1, 0), undefined, "<dev string:x159>");
  }
}

function function_8c72e25539f3fa32() {
  if(level.var_6eb19557a84e3314.var_ae3dd0b3a2632ee9) {
    level.var_6eb19557a84e3314.var_ae3dd0b3a2632ee9 = 0;
    level notify(#"hash_fa0eac88231904ff");
    return;
  }

  level.var_6eb19557a84e3314.var_ae3dd0b3a2632ee9 = 1;
  var_27b6f7366271ff18 = undefined;

  foreach(var_12d72740175e8cac in level.var_6eb19557a84e3314.var_b50675db2b05c5b4) {
    if(var_12d72740175e8cac.scriptable getscriptablepartstate("<dev string:x170>") == "<dev string:x174>") {
      var_27b6f7366271ff18 = var_12d72740175e8cac.var_f9cd5cbcdb7bf574;
    }
  }

  if(var_27b6f7366271ff18) {
    var_69cdc80f6505770f = var_27b6f7366271ff18.scriptable.var_69cdc80f6505770f.scriptable;
    var_27b6f7366271ff18 notify(#"hash_82ccee92526564e3");
    var_69cdc80f6505770f notify(#"hash_82ccee92526564e3");
    debug::line(var_27b6f7366271ff18, var_27b6f7366271ff18.origin + (0, 0, 1000), (0, 0, 1), undefined, "<dev string:x187>", "<dev string:x187>");
    debug::sphere(var_27b6f7366271ff18, 30, (0, 0, 1), undefined, "<dev string:x187>", "<dev string:x187>");
    debug::line(var_69cdc80f6505770f, var_69cdc80f6505770f.origin + (0, 0, 250), (1, 1, 0), undefined, "<dev string:x187>", "<dev string:x187>");
    debug::sphere(var_69cdc80f6505770f, 30, (1, 1, 0), undefined, "<dev string:x187>", "<dev string:x187>");
    debug::line(var_27b6f7366271ff18, var_69cdc80f6505770f, (1, 1, 1), undefined, "<dev string:x187>", "<dev string:x187>");
    return;
  }

  level.var_6eb19557a84e3314.var_ae3dd0b3a2632ee9 = 0;
  level notify(#"hash_fa0eac88231904ff");
  iprintlnbold("<dev string:x1a1>");
}

function private function_e1221c503c2e6c18() {
  spots = level.var_6eb19557a84e3314.var_68e8459729ecf0c4;

  if(level.var_6eb19557a84e3314.var_f297922719208619) {
    level.var_6eb19557a84e3314.var_f297922719208619 = 0;
    level notify(#"hash_82ccee92526564e3");
    return;
  }

  level.var_6eb19557a84e3314.var_f297922719208619 = 1;

  foreach(spot in spots) {
    var_69cdc80f6505770f = spot.scriptable.var_69cdc80f6505770f.scriptable;
    spot notify(#"hash_fa0eac88231904ff");
    var_69cdc80f6505770f notify(#"hash_fa0eac88231904ff");
    debug::line(spot, spot.origin + (0, 0, 1000), (0, 1, 0), undefined, "<dev string:x1cb>", "<dev string:x1cb>");
    debug::sphere(spot, 30, (0, 1, 0), undefined, "<dev string:x1cb>", "<dev string:x1cb>");
    debug::line(var_69cdc80f6505770f, var_69cdc80f6505770f.origin + (0, 0, 250), (1, 0, 0), undefined, "<dev string:x1cb>", "<dev string:x1cb>");
    debug::sphere(var_69cdc80f6505770f, 30, (1, 0, 0), undefined, "<dev string:x1cb>", "<dev string:x1cb>");
    debug::line(spot, var_69cdc80f6505770f, (1, 1, 1), undefined, "<dev string:x1cb>", "<dev string:x1cb>");
  }
}

# /