/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\swim_common.gsc
******************************************/

#using scripts\common\callbacks;
#using scripts\common\heartbeat;
#using scripts\common\math;
#using scripts\common\omnvar_utility;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace swim_common;

function private autoexec __init__system__() {
  system::register(#"swim_common", #"val", &pre_main, undefined);
}

function private pre_main() {
  val::function_402f339f6d4125e5("swimming", &function_72bf9ef5283c708);
}

function initcommonswim(var_87ca408e836d56cf, var_91e79c1e5d912497, var_96154933dff85312, enterfunc, exitfunc, surfacefunc, descendfunc, playsoundfunc, visionsetfunc, drownfunc, var_21022c7158b2a4b3, var_f10d7aeea25eb7ff) {
  setdvarifuninitialized(@ "hash_2a4f08bc79265550", 0);
  level.swim = spawnStruct();
  level.swim.var_87ca408e836d56cf = var_87ca408e836d56cf;
  level.swim.var_91e79c1e5d912497 = var_91e79c1e5d912497;
  level.swim.var_96154933dff85312 = var_96154933dff85312;
  level.swim.enterfunc = enterfunc;
  level.swim.exitfunc = exitfunc;
  level.swim.surfacefunc = surfacefunc;
  level.swim.descendfunc = descendfunc;
  level.swim.playsoundfunc = playsoundfunc;
  level.swim.visionsetfunc = visionsetfunc;
  level.swim.drownfunc = drownfunc;
  level.swim.var_3869cac93d7db6df = var_21022c7158b2a4b3;
  level.swim.var_f10d7aeea25eb7ff = var_f10d7aeea25eb7ff;
  level.swim.sfx = function_ed96c9cfaa5c69cb();
  function_a4f8facf751a8de0();
}

function function_ed96c9cfaa5c69cb() {
  sfx = spawnStruct();
  sfx buildaliasarray(["sfx", "surface", "slow", "quiet", "plr"], "mvmt_swim_surfacing_plr_slow");
  sfx buildaliasarray(["sfx", "surface", "slow", "quiet", "npc"], "mvmt_swim_surfacing_npc_slow");
  sfx buildaliasarray(["sfx", "surface", "slow", "breath", "plr"], "mvmt_swim_surfacing_plr_slow_gasping");
  sfx buildaliasarray(["sfx", "surface", "slow", "breath", "npc"], "mvmt_swim_surfacing_npc_slow_gasping");
  sfx buildaliasarray(["sfx", "surface", "slow", "gasp", "plr"], "mvmt_swim_surfacing_plr_slow_gasping");
  sfx buildaliasarray(["sfx", "surface", "slow", "gasp", "npc"], "mvmt_swim_surfacing_npc_slow_gasping");
  sfx buildaliasarray(["sfx", "surface", "fast", "quiet", "plr"], "mvmt_swim_surfacing_plr_sprint");
  sfx buildaliasarray(["sfx", "surface", "fast", "quiet", "npc"], "mvmt_swim_surfacing_npc_sprint");
  sfx buildaliasarray(["sfx", "surface", "fast", "breath", "plr"], "mvmt_swim_surfacing_plr_sprint_gasping");
  sfx buildaliasarray(["sfx", "surface", "fast", "breath", "npc"], "mvmt_swim_surfacing_npc_sprint_gasping");
  sfx buildaliasarray(["sfx", "surface", "fast", "gasp", "plr"], "mvmt_swim_surfacing_plr_sprint_gasping");
  sfx buildaliasarray(["sfx", "surface", "fast", "gasp", "npc"], "mvmt_swim_surfacing_npc_sprint_gasping");
  sfx buildaliasarray(["sfx", "descend", "slow", "quiet", "plr"], "mvmt_swim_plunging_plr_slow");
  sfx buildaliasarray(["sfx", "descend", "slow", "quiet", "npc"], "mvmt_swim_plunging_npc_slow");
  sfx buildaliasarray(["sfx", "descend", "slow", "breath", "plr"], "mvmt_swim_plunging_plr_slow_inhaling");
  sfx buildaliasarray(["sfx", "descend", "slow", "breath", "npc"], "mvmt_swim_plunging_npc_slow_inhaling");
  sfx buildaliasarray(["sfx", "descend", "slow", "gasp", "plr"], "mvmt_swim_plunging_plr_slow_inhaling");
  sfx buildaliasarray(["sfx", "descend", "slow", "gasp", "npc"], "mvmt_swim_plunging_npc_slow_inhaling");
  sfx buildaliasarray(["sfx", "descend", "fast", "quiet", "plr"], "mvmt_swim_plunging_plr_sprint");
  sfx buildaliasarray(["sfx", "descend", "fast", "quiet", "npc"], "mvmt_swim_plunging_npc_sprint");
  sfx buildaliasarray(["sfx", "descend", "fast", "breath", "plr"], "mvmt_swim_plunging_plr_sprint_inhaling");
  sfx buildaliasarray(["sfx", "descend", "fast", "breath", "npc"], "mvmt_swim_plunging_npc_sprint_inhaling");
  sfx buildaliasarray(["sfx", "descend", "fast", "gasp", "plr"], "mvmt_swim_plunging_plr_sprint_inhaling");
  sfx buildaliasarray(["sfx", "descend", "fast", "gasp", "npc"], "mvmt_swim_plunging_npc_sprint_inhaling");
  sfx buildaliasarray(["dlg", "surface", "slow", "quiet", "plr"], "plr_breath_swim_surface_inh");
  sfx buildaliasarray(["dlg", "surface", "slow", "quiet", "npc"], "npc_breath_swim_surface_inh");
  sfx buildaliasarray(["dlg", "surface", "slow", "breath", "plr"], "plr_breath_swim_surface_gasp_inh");
  sfx buildaliasarray(["dlg", "surface", "slow", "breath", "npc"], "npc_breath_swim_surface_gasp_inh");
  sfx buildaliasarray(["dlg", "surface", "slow", "gasp", "plr"], "plr_breath_swim_surface_gasp_inh");
  sfx buildaliasarray(["dlg", "surface", "slow", "gasp", "npc"], "npc_breath_swim_surface_gasp_inh");
  sfx buildaliasarray(["dlg", "surface", "fast", "quiet", "plr"], "plr_breath_swim_surface_inh");
  sfx buildaliasarray(["dlg", "surface", "fast", "quiet", "npc"], "npc_breath_swim_surface_inh");
  sfx buildaliasarray(["dlg", "surface", "fast", "breath", "plr"], "plr_breath_swim_surface_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "surface", "fast", "breath", "npc"], "npc_breath_swim_surface_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "surface", "fast", "gasp", "plr"], "plr_breath_swim_surface_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "surface", "fast", "gasp", "npc"], "npc_breath_swim_surface_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "descend", "slow", "quiet", "plr"], "plr_breath_swim_descend_inh");
  sfx buildaliasarray(["dlg", "descend", "slow", "quiet", "npc"], "npc_breath_swim_descend_inh");
  sfx buildaliasarray(["dlg", "descend", "slow", "breath", "plr"], "plr_breath_swim_descend_gasp_inh");
  sfx buildaliasarray(["dlg", "descend", "slow", "breath", "npc"], "npc_breath_swim_descend_gasp_inh");
  sfx buildaliasarray(["dlg", "descend", "slow", "gasp", "plr"], "plr_breath_swim_descend_gasp_inh");
  sfx buildaliasarray(["dlg", "descend", "slow", "gasp", "npc"], "npc_breath_swim_descend_gasp_inh");
  sfx buildaliasarray(["dlg", "descend", "fast", "quiet", "plr"], "plr_breath_swim_descend_inh");
  sfx buildaliasarray(["dlg", "descend", "fast", "quiet", "npc"], "npc_breath_swim_descend_inh");
  sfx buildaliasarray(["dlg", "descend", "fast", "breath", "plr"], "plr_breath_swim_descend_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "descend", "fast", "breath", "npc"], "npc_breath_swim_descend_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "descend", "fast", "gasp", "plr"], "plr_breath_swim_descend_gasp_sprint_inh");
  sfx buildaliasarray(["dlg", "descend", "fast", "gasp", "npc"], "npc_breath_swim_descend_gasp_sprint_inh");
  return sfx;
}

function function_a4f8facf751a8de0() {
  level._effect["swim_bubbles_light"] = loadfxasset(level.gamemodebundle.var_168e06ec94653a5a);
  level._effect["swim_gasp_bubbles"] = loadfxasset(level.gamemodebundle.var_57e6abeabae3d168);
  level._effect["swim_drowning_bubbles"] = loadfxasset(level.gamemodebundle.var_b7af1ab819d37e39);
}

function buildaliasarray(keys, sfx) {
  i = 0;
  currentstruct = self;

  while(true) {
    if(keys.size > i + 1) {
      currentstruct function_4f8e8e236aa2d8cb(keys[i]);
    } else {
      currentstruct function_9461342671d97418(keys[i], sfx);
      break;
    }

    currentstruct = currentstruct.array[keys[i]];
    i++;
  }
}

function function_a372953c9b6fd183(keys) {
  currentstruct = level.swim.sfx;
  i = 0;

  foreach(key in keys) {
    if(keys.size > i + 1) {
      currentstruct = currentstruct.array[key];
    } else {
      return currentstruct.array[key];
    }

    i++;
  }
}

function function_4f8e8e236aa2d8cb(key) {
  if(!isDefined(self.array)) {
    self.array = [];
  }

  if(!isDefined(self.array[key])) {
    self.array[key] = spawnStruct();
  }
}

function function_9461342671d97418(key, sfx) {
  if(!isDefined(self.array)) {
    self.array = [];
  }

  if(!isDefined(self.array[key])) {
    self.array[key] = sfx;
  }
}

function function_5f2e885971e27d50() {
  if(isDefined(self.swim)) {
    return;
  }

  self.swim = {
    #sfxstate: "none", #heartbeat: 0, #sprinting: 0, #drowning: 0, #breathcritical: 0, #swimming: 0, #underwater: 0, #breath: 100
  };
  createswimoverlay();
  thread function_d0ab97dd384c0600();
  thread function_7b53a5ec98a4fb5a();
  self endon(#"death", #"disconnect", #"showing_final_killcam", #"hash_8b73ce80a06d395d", #"started_spawnplayer");
  function_8bc658615151fc11();
  childthread function_54abfe78c75d3b80();
  childthread function_1cd729be2c6c72c5();
  childthread function_e5f749436761b7b5();
}

function function_54abfe78c75d3b80() {
  while(true) {
    utility::waittill_any(#"hash_e581298a90e2b03", #"hash_46b476c4551de1bb");
    function_8bc658615151fc11();
  }
}

function function_8bc658615151fc11() {
  var_4b961d311f22902d = [[level.swim.var_3869cac93d7db6df]]();

  if(var_4b961d311f22902d) {
    function_6c0a071348a7629b();
  } else if(self isswimming()) {
    function_b44a6c747454efce();
  } else {
    function_7ca78e7cdfd38015(1.5);
  }

  if(var_4b961d311f22902d) {
    if(!self.swim.underwater) {
      childthread function_51208b2efbedb7b3();
    }
  } else if(self.swim.underwater) {
    childthread function_1fcc272380ba6e7b();
  }

  omnvar_utility::function_58bd31d56367a73d(o "swim_under_water", self.swim.underwater);
}

function function_1cd729be2c6c72c5() {
  while(true) {
    utility::waittill_any(#"hash_b534ad7bcd72e3cb", #"hash_6e819c2237697793", #"vehicle_enter", #"vehicle_exit");
    function_6bdb1756a49fb143();
    function_8bc658615151fc11();
  }
}

function function_6bdb1756a49fb143() {
  if(function_cba2881b5e36d851() && !self.swim.swimming) {
    childthread playerswimming();
  }

  if(!function_cba2881b5e36d851() && self.swim.swimming) {
    childthread function_1d34a8e960ba182d();
  }
}

function function_cba2881b5e36d851() {
  return self isswimming();
}

function function_e5f749436761b7b5() {
  while(true) {
    utility::waittill_any(#"hash_7f58c3f2740206cc", #"hash_aac4c1e91ab9d588");
    function_a640fd8ea8074213();
  }
}

function function_a640fd8ea8074213() {
  if(self isswimsprinting()) {
    if(!self.swim.sprinting) {
      self.swim.sprinting = 1;

      if(self isswimunderwater()) {
        self setclientomnvar(o "swim_breath_meter_sprint", 1);
      }
    }

    return;
  }

  if(self.swim.sprinting) {
    self.swim.sprinting = 0;

    if(self isswimunderwater()) {
      self setclientomnvar(o "swim_breath_meter_sprint", 0);
    }
  }
}

function function_d0ab97dd384c0600() {
  hudelm = self.swim.swimoverlay;
  utility::waittill_any(#"death_or_disconnect", #"showing_final_killcam", #"hash_8b73ce80a06d395d", #"started_spawnplayer");

  if(hudelm) {
    hudelm destroy();
  }
}

function function_7b53a5ec98a4fb5a() {
  self endon(#"disconnect");
  utility::waittill_any(#"death", #"showing_final_killcam", #"hash_8b73ce80a06d395d", #"started_spawnplayer");
  function_d84c22be029c5b12();
}

function function_d84c22be029c5b12() {
  uideathcleanup();
  function_d5783b89b4b286c7();
  scriptabledeathcleanup();
  clearbreathcritical();
  self.swim = undefined;
}

function uideathcleanup() {
  self setclientomnvar(o "swim_breath_meter_hide", 1);
}

function function_d5783b89b4b286c7() {
  function_7ca78e7cdfd38015(0.05);
}

function scriptabledeathcleanup() {
  utility::function_32b24db3127bff40(#"swimdebris", #"abovewater");
  utility::function_32b24db3127bff40(#"swimbubbles", #"abovewater");
}

function function_1fcc272380ba6e7b() {
  self.swim.underwater = 0;
  self notify(#"hash_3030751fd4115249");
  self endon(#"hash_3030751fd4115249");
  childthread function_d47496a4474c3fc7();
  childthread function_1757897fbb59eac7();
  childthread function_71d614df117588b();
  childthread function_7bb48fc2e84f6f2b();
  clearbreathcritical();
  function_e3e50f394caf650d();
  self childthread[[level.swim.surfacefunc]]();

  if(self isswimsprinting()) {
    self setclientomnvar(o "swim_breath_meter_sprint", 0);
  }
}

function function_51208b2efbedb7b3() {
  self.swim.underwater = 1;
  self notify(#"hash_3030751fd4115249");
  self endon(#"hash_3030751fd4115249");
  childthread function_5cc0958b50414648();
  childthread function_d416b0e2d9a2e557();
  childthread function_7295c410a0b571c3();
  childthread function_d55eb3a4b6aa0756();
  childthread function_b3d73c8e2ca844f6();
  self childthread[[level.swim.descendfunc]]();

  if(self isswimsprinting()) {
    self setclientomnvar(o "swim_breath_meter_sprint", 1);
  }
}

function playerswimming() {
  self notify(#"scr_change_swim_state");
  self endon(#"scr_change_swim_state");
  self.swim.swimming = 1;
  self childthread[[level.swim.enterfunc]]();
  params = spawnStruct();
  params.player = self;
  callback::callback(#"hash_217a0a0536f749b8", params);
}

function function_1d34a8e960ba182d() {
  self notify(#"scr_change_swim_state");
  self endon(#"scr_change_swim_state");
  self.swim.swimming = 0;
  self childthread[[level.swim.exitfunc]]();
  params = spawnStruct();
  params.player = self;
  callback::callback(#"hash_c63f9d0c88a2d656", params);
}

function isplayerunderwater() {
  return istrue(self.swim.underwater);
}

function isplayerswimming() {
  return istrue(self.swim.swimming);
}

function function_7ca78e7cdfd38015(time) {
  if(self.swim.sfxstate == "none") {
    return;
  }

  self.swim.sfxstate = "none";
  self clearsoundsubmix("player_swimming_underwater", 0.2);
  self clearsoundsubmix("iw9_player_drowning", 0);
  self setentitysoundcontext("atmosphere", "");
  self clearclienttriggeraudiozone(0.1);
  self notify(#"hash_e7c4f4b436524d7c");
}

function function_b44a6c747454efce() {
  if(self.swim.sfxstate == "surface") {
    return;
  }

  self.swim.sfxstate = "surface";
  self clearsoundsubmix("iw9_player_drowning", 0);
  self setentitysoundcontext("atmosphere", "water_surface");
  self clearclienttriggeraudiozone(0.1);
  self notify(#"hash_dc27cd15d9564f35");
}

function function_6c0a071348a7629b() {
  if(self.swim.sfxstate == "submerged") {
    return;
  }

  self.swim.sfxstate = "submerged";
  self setentitysoundcontext("atmosphere", "underwater");

  if(isDefined(level.snd.var_11f6270d915c2f5b)) {
    self setclienttriggeraudiozone(level.snd.var_11f6270d915c2f5b, 0.1);
  } else {
    self setclienttriggeraudiozone("underwater", 0.1);
  }

  self notify(#"hash_d6c47bd2cde09578");
}

function function_f14426225c903665() {
  plrsfx = "mvmt_swim_gagging_plr_bubbles";
  var_7a6ab0cb2e533515 = "plr_breath_swim_pain_gag";

  if(soundexists(plrsfx)) {
    self[[level.swim.playsoundfunc]](plrsfx);
  }

  if(soundexists(var_7a6ab0cb2e533515)) {
    self[[level.swim.playsoundfunc]](var_7a6ab0cb2e533515);
  }
}

function function_25d266e9fea068c0() {
  plrsfx = "mvmt_swim_plr_bubbles_light";
  var_7a6ab0cb2e533515 = "";

  if(plrsfx != "") {
    if(soundexists(plrsfx)) {
      self[[level.swim.playsoundfunc]](plrsfx);
    }
  }

  if(var_7a6ab0cb2e533515 != "") {
    if(soundexists(var_7a6ab0cb2e533515)) {
      self[[level.swim.playsoundfunc]](var_7a6ab0cb2e533515);
    }
  }
}

function function_83bd848dd2631b82() {
  plrsfx = "mvmt_swim_gagging_plr_bubbles_critical";
  var_7a6ab0cb2e533515 = "plr_breath_swim_pain_choke";

  if(randomintrange(0, 1)) {
    var_7a6ab0cb2e533515 = "plr_breath_swim_pain_gag";
  }

  if(soundexists(plrsfx)) {
    self[[level.swim.playsoundfunc]](plrsfx);
  }

  if(soundexists(var_7a6ab0cb2e533515)) {
    self[[level.swim.playsoundfunc]](var_7a6ab0cb2e533515);
  }
}

function function_71d614df117588b() {
  if(!function_52f40f2f133ccb1d()) {
    return;
  }

  function_9c37c819694e107c();
  function_51dfe980848002f4();
}

function function_d55eb3a4b6aa0756() {
  if(!function_52f40f2f133ccb1d()) {
    return;
  }

  function_e87b98db3b0a63ff();
  function_cadda8bedabcc027();
}

function function_e87b98db3b0a63ff() {
  utility::function_32b24db3127bff40("swimDebris", "underWater");
}

function function_9c37c819694e107c() {
  utility::function_32b24db3127bff40("swimDebris", "aboveWater");
}

function function_cadda8bedabcc027() {
  utility::function_32b24db3127bff40("swimBubbles", "bubblesEnter");
}

function function_51dfe980848002f4() {
  utility::function_32b24db3127bff40("swimBubbles", "aboveWater");
}

function function_8471c9d328a1b33a() {
  self thread[[level.swim.var_f10d7aeea25eb7ff]]("swim_gasp_bubbles", #"hash_e581298a90e2b03", 3);
  utility::function_32b24db3127bff40("swimBubbles", "bubblesHeavy");
}

function function_9881b5e592ce081d() {
  self thread[[level.swim.var_f10d7aeea25eb7ff]]("swim_bubbles_light", #"hash_e581298a90e2b03", 3);
}

function function_61f0eb6cf8e8aa81() {
  self thread[[level.swim.var_f10d7aeea25eb7ff]]("swim_drowning_bubbles", #"hash_e581298a90e2b03", 3);
}

function playsoundalias(plrsfx, npcsfx, soundsource) {
  self[[level.swim.playsoundfunc]](plrsfx, npcsfx, soundsource);
}

function function_7bb48fc2e84f6f2b() {
  if(!function_52f40f2f133ccb1d()) {
    return;
  }

  dof_surface();
}

function function_b3d73c8e2ca844f6() {
  if(!function_52f40f2f133ccb1d()) {
    return;
  }

  dof_descend();
}

function dof_surface() {
  if(!isDefined(level.dyndof)) {
    self disablephysicaldepthoffieldscripting();
  }
}

function dof_descend() {
  if(!isDefined(level.dyndof)) {
    self enablephysicaldepthoffieldscripting(1);
    self setphysicaldepthoffield(1, 200, 100);
    self setphysicalviewmodeldepthoffield(6, 100);
  }
}

function function_1757897fbb59eac7() {
  self.swim.swimoverlay fadeovertime(1);
  self.swim.swimoverlay.alpha = 0;
}

function function_d416b0e2d9a2e557() {
  self.swim.swimoverlay fadeovertime(0.05);

  while(true) {
    waittillframeend();

    if(function_52f40f2f133ccb1d()) {
      updateswimoverlaycolor();
      function_21fa96f8fd9e0c57();
    }

    wait 0.05;
  }
}

function function_7295c410a0b571c3() {
  var_e1b700dd3740f51b = function_949715f5eceb122b();

  if(!isDefined(self.heartbeat)) {
    return;
  }

  while(true) {
    self.heartbeat waittill(#"heartbeat");
    wait 0.2 * self.heartbeat.pulseduration;

    if(isDefined(self) && isbreathcritical()) {
      if(isDefined(self) && function_52f40f2f133ccb1d()) {
        factor = math::normalize_value(0, var_e1b700dd3740f51b, self.swim.breath);

        if(factor > 0.66) {
          heartbeat = "heartbeatLight";
        } else if(factor > 0.33) {
          heartbeat = "heartbeatMed";
        } else {
          heartbeat = "heartbeatHeavy";
        }

        childthread heartbeat::function_8dc91616e5f2c60(heartbeat);
      }
    }
  }
}

function function_5cc0958b50414648() {
  godmode = 0;
  var_2859b323d7bd59b8 = undefined;
  var_9d0449d244d95662 = undefined;
  var_90e27206ad8164e9 = undefined;
  var_7381ec71f6140ad9 = undefined;
  var_967633652f134280 = undefined;

  while(true) {
    if(self.swim.breath > 0) {
      function_72bf9ef5283c708(val::get("swimming"));
      godmode = 0;
    }

    while(self.swim.breath > 0) {
      if(isDefined(self.swim.var_fe4523bf6919a4be) && getdvarint(@ "hash_42deeb1fb385c72", 1)) {
        self setclientomnvar(o "swim_breath_meter_hide", !self.swim.var_fe4523bf6919a4be);
        self.swim.var_fe4523bf6919a4be = undefined;
      }

      var_f85f6227588a6183 = var_2859b323d7bd59b8 != self.swim.breath;
      breathholdtime = [[function_3e7ee06878dfe96a()]]();
      var_603826bc448b1a88 = [[level.swim.var_91e79c1e5d912497]]();
      var_90bd440a478720df = getdvarint(@ "hash_2a4f08bc79265550") || self.usingscubagasmask && self.gasmaskequipped;
      var_9f47982a6ad237d3 = !var_90bd440a478720df && !function_7e1e4556b3a0f2c9();

      if(var_90bd440a478720df) {
        self.swim.breath = 100;
      }

      if(var_9f47982a6ad237d3) {
        self.swim.breath -= 100 / breathholdtime * 0.05;
        self.swim.breath = clamp(self.swim.breath, 0, 100);
      }

      var_2859b323d7bd59b8 = self.swim.breath;

      if(var_f85f6227588a6183 || !(var_90e27206ad8164e9 === breathholdtime) || !(var_7381ec71f6140ad9 === var_603826bc448b1a88) || !(var_967633652f134280 === var_9f47982a6ad237d3)) {
        childthread function_da3a0cd99e5aeae1(self.swim.breath, breathholdtime, var_603826bc448b1a88, var_9f47982a6ad237d3);
        var_90e27206ad8164e9 = breathholdtime;
        var_7381ec71f6140ad9 = var_603826bc448b1a88;
        var_967633652f134280 = var_9f47982a6ad237d3;
      }

      self setclientomnvar(o "swim_breath_meter_percent", int(self.swim.breath));
      self function_e8f0149d8d8e76de(int(self.swim.breath));
      wait 0.05;
    }

    godmode = swim_drown(godmode);
  }
}

function private function_72bf9ef5283c708(value) {
  if(isDefined(self.swim)) {
    self.swim.var_fe4523bf6919a4be = value;
  }
}

function private function_da3a0cd99e5aeae1(breath, breathholdtime, var_603826bc448b1a88, var_9f47982a6ad237d3) {
  self notify(#"hash_be41a214f1ba72e1");
  self endon(#"hash_be41a214f1ba72e1");

  if(!var_9f47982a6ad237d3) {
    return;
  }

  var_1c79ef805a6efc7f = function_27a5aadfdc43940f(0.66, breathholdtime, var_603826bc448b1a88);
  var_8b2995168aa06f08 = function_27a5aadfdc43940f(0.33, breathholdtime, var_603826bc448b1a88);

  if(breath > var_1c79ef805a6efc7f) {
    childthread function_f95aeb0b4b682367(breathholdtime * (breath - var_1c79ef805a6efc7f) / 100, &lightbubbles);
  }

  if(breath > var_8b2995168aa06f08) {
    childthread function_f95aeb0b4b682367(breathholdtime * (breath - var_8b2995168aa06f08) / 100, &lightbubbles);
  }

  if(!function_b59276a4d44d2ae()) {
    breathheartbeatthreshold = function_a3260f48c4477dca(breathholdtime);
    childthread function_f95aeb0b4b682367(breathholdtime * (breath - breathheartbeatthreshold) / 100, &function_7af8a667e99a2c66);
  }

  if(!isbreathcritical()) {
    var_e1b700dd3740f51b = function_5982ea6f32c66988(var_603826bc448b1a88, breathholdtime);
    childthread function_f95aeb0b4b682367(breathholdtime * (breath - var_e1b700dd3740f51b) / 100, &function_aa4da60311f14d56);
  }
}

function private function_f95aeb0b4b682367(delay, func) {
  if(delay > 0) {
    wait delay;
  }

  [[func]]();
}

function private function_aa4da60311f14d56() {
  setbreathcritical();
  function_4727604a0716839e();
}

function swim_drown(wasgodmode) {
  self endon(#"hash_47ece7455bc73279");
  self notify(#"hash_a93387f346e415d1");
  drownweaponobj = undefined;
  var_3c529cd205d0b655 = function_200fe28d960dffe1();

  if(wasgodmode) {
    wait 0.5;
  } else {
    function_b33a9e53761fdba6();

    if(var_3c529cd205d0b655 > 0) {
      self setclienttriggeraudiozone("underwater_deathsdoor", 0);

      if(isDefined(level.drownvisionoverride)) {
        vision = level.drownvisionoverride;
      } else {
        vision = "drowning";
      }

      self[[level.swim.visionsetfunc]](vision, var_3c529cd205d0b655 * 0.9);
      childthread function_4b7313381aa55bb0(var_3c529cd205d0b655);
    }

    starttime = gettime();

    while(true) {
      waitframe();

      if(gettime() - starttime > var_3c529cd205d0b655 * 1000) {
        break;
      }
    }

    if(level.swim.var_a7044bb949bba588 && self[[level.swim.var_a7044bb949bba588]]()) {
      return true;
    }

    function_f1e3d269b34bb66();
    drownweaponobj = self[[level.swim.drownfunc]]();
  }

  self dodamage(self.health + 10000, self.origin, self, self, "MOD_SUICIDE", drownweaponobj, "torso_upper");
  return true;
}

function function_858b92a50d1c824b(isdisable) {
  if(!isDefined(self.swim)) {
    return;
  }

  self.swim.var_401e9f3c6e4789da = isdisable ? 1 : undefined;
}

function function_7e1e4556b3a0f2c9() {
  if(!isDefined(self.swim)) {
    return false;
  }

  return istrue(self.swim.var_401e9f3c6e4789da);
}

function function_4b7313381aa55bb0(timer) {
  self endon(#"death_or_disconnect");
  level endon(#"mission_fail");
  level endon(#"game_ended");

  for(waittimeplus = 0.6; true; waittimeplus = clamp(waittimeplus, 0, 1)) {
    function_84fa65e8abdf91b7();
    waittime = randomfloatrange(0.8, 1.15) + waittimeplus;
    wait waittime;
    timer -= waittime;

    if(self getclientomnvar(o "swim_breath_meter_critical") == 3 || !self.swim.drowning || timer <= 0) {
      break;
    }

    waittimeplus -= 0.3;
  }
}

function swim_drown_stop() {
  if(function_72cf1914334a83de()) {
    if(true) {
      childthread function_ee1cc9f6e50affdb();
    }

    self.swim.drowning = 0;
    self notify(#"hash_47ece7455bc73279");
  }
}

function function_ee1cc9f6e50affdb() {
  self endon(#"hash_a93387f346e415d1");
  self[[level.swim.visionsetfunc]]("drowning_cleared", 1);
  wait 1.05;
  self[[level.swim.visionsetfunc]]("", 1);
}

function function_d47496a4474c3fc7() {
  if(level.gametypebundle.var_27bc4bceae135078 && level.gametypebundle.var_27bc4bceae135078 > 0) {
    wait level.gametypebundle.var_27bc4bceae135078;
  }

  while(self.swim.breath < 100) {
    self.swim.breath += 0.05 / [[level.swim.var_96154933dff85312]]() * 100;
    self.swim.breath = clamp(self.swim.breath, 1, 100);
    self setclientomnvar(o "swim_breath_meter_percent", int(self.swim.breath));
    self function_e8f0149d8d8e76de(int(self.swim.breath));
    wait 0.05;
  }

  self setclientomnvar(o "swim_breath_meter_hide", 1);
}

function function_e59f9853946b5d19(amount, var_75693b72331513fa) {
  self endon(#"hash_3030751fd4115249");
  breathfunc = level.swim.var_96154933dff85312;

  if(isDefined(var_75693b72331513fa)) {
    breathfunc = var_75693b72331513fa;
  }

  while(self.swim.breath <= amount) {
    self.swim.breath += 0.05 / [[breathfunc]]() * amount;
    self.swim.breath = clamp(self.swim.breath, 1, 100);
    self setclientomnvar(o "swim_breath_meter_percent", int(self.swim.breath));
    self function_e8f0149d8d8e76de(int(self.swim.breath));
    var_e1b700dd3740f51b = function_949715f5eceb122b();

    if(self.swim.breath > var_e1b700dd3740f51b && isbreathcritical()) {
      clearbreathcritical();
      self clearsoundsubmix("iw9_player_drowning", 0);
      self setclienttriggeraudiozone("underwater", 5);
    }

    heartbeatthreshold = function_63e6119e865570a7();

    if(self.swim.breath > heartbeatthreshold && function_b59276a4d44d2ae()) {
      function_e3e50f394caf650d();
    }

    wait 0.05;
  }
}

function function_4727604a0716839e() {
  if(!function_52f40f2f133ccb1d()) {
    return;
  }

  function_f14426225c903665();
  function_8471c9d328a1b33a();
}

function lightbubbles() {
  function_25d266e9fea068c0();
  function_9881b5e592ce081d();
}

function function_84fa65e8abdf91b7() {
  if(!function_52f40f2f133ccb1d()) {
    return;
  }

  function_83bd848dd2631b82();
  function_61f0eb6cf8e8aa81();
}

function updateswimoverlaycolor() {
  var_e1b700dd3740f51b = function_949715f5eceb122b();

  if(isDefined(level.var_6eeb39c05788e049) && [[level.var_6eeb39c05788e049]](#"player", #"updateswimoverlaycolor")) {
    colorfunc = [[level.var_5129ad3fc87067ba]](#"player", #"updateswimoverlaycolor");
    color = [[colorfunc]](self.swim.breath, isbreathcritical(), var_e1b700dd3740f51b, 100);
    self.swim.swimoverlay.color = color;
    return;
  }

  if(isbreathcritical()) {
    colormax = (0.2, 0.1, 0.1);
    colormin = (0.25, 0.05, 0.05);
    factor = math::normalize_value(0, var_e1b700dd3740f51b, self.swim.breath);
  } else {
    colormax = (0.2, 0.2, 0.2);
    colormin = (0.1, 0.1, 0.1);
    factor = math::normalize_value(var_e1b700dd3740f51b, 100, self.swim.breath);
  }

  color = math::factor_value(colormin, colormax, factor);
  self.swim.swimoverlay.color = color;
}

function function_21fa96f8fd9e0c57() {
  var_e1b700dd3740f51b = function_949715f5eceb122b();

  if(!isDefined(self.heartbeat)) {
    assertmsg("<dev string:x24>");
  }

  if(isbreathcritical()) {
    minminalpha = 0.1;
    minmaxalpha = 0.2;
    maxminalpha = 0.5;
    maxmaxalpha = 0.75;
    factor = math::normalize_value(0, var_e1b700dd3740f51b, self.swim.breath);
  } else {
    minminalpha = 0;
    minmaxalpha = 0.3;
    maxminalpha = 0.2;
    maxmaxalpha = 0.6;
    factor = math::normalize_value(var_e1b700dd3740f51b, 100, self.swim.breath);
  }

  maxalpha = math::factor_value(maxmaxalpha, maxminalpha, factor);
  minalpha = math::factor_value(minmaxalpha, minminalpha, factor);
  self.swim.swimoverlay.alpha = math::factor_value(minalpha, maxalpha, self.heartbeat.pulsetime);
}

function function_65b1171cbe9502ee() {
  if(!isDefined(self.swim)) {
    return 0;
  }

  return function_b59276a4d44d2ae();
}

function isbreathcritical() {
  return self.swim.breathcritical;
}

function function_72cf1914334a83de() {
  return self.swim.drowning;
}

function function_b59276a4d44d2ae() {
  return self.swim.heartbeat;
}

function function_79e1ee77c514b2cc() {
  if(!isDefined(self.swim)) {
    return false;
  }

  var_e1b700dd3740f51b = function_949715f5eceb122b();
  return self.swim.breath < var_e1b700dd3740f51b;
}

function function_55f41a46c8508ab(var_980f4a83e08f7a27) {
  if(!isDefined(self.swim)) {
    return false;
  }

  lightbubblesthreshold = function_58336245d6dc0e54(var_980f4a83e08f7a27);
  return self.swim.breath < lightbubblesthreshold;
}

function clearbreathcritical() {
  self setclientomnvar(o "swim_breath_meter_critical", 0);

  if(isDefined(self.swim)) {
    self.swim.breathcritical = 0;
    swim_drown_stop();
  }
}

function setbreathcritical() {
  self setclienttriggeraudiozone("underwater_drowning", 0);
  self.swim.breathcritical = 1;
  self setclientomnvar(o "swim_breath_meter_critical", 1);
}

function function_e3e50f394caf650d() {
  self.swim.heartbeat = 0;
}

function function_7af8a667e99a2c66() {
  self.swim.heartbeat = 1;
  self notify(#"hash_8a4f2396a57e506e");
}

function function_b33a9e53761fdba6() {
  self.swim.drowning = 1;
  self setclientomnvar(o "swim_breath_meter_critical", 2);
}

function function_f1e3d269b34bb66() {
  self setclientomnvar(o "swim_breath_meter_critical", 3);
}

function function_12335dccfc07df6e() {
  if(!isDefined(self.swim)) {
    return false;
  }

  heartbeatthreshold = function_63e6119e865570a7();
  return self.swim.breath < heartbeatthreshold;
}

function function_63e6119e865570a7() {
  breathholdtime = [[function_3e7ee06878dfe96a()]]();
  return function_a3260f48c4477dca(breathholdtime);
}

function private function_a3260f48c4477dca(breathholdtime) {
  var_d0f3b0cdae23d7c5 = breathholdtime - 6;
  return var_d0f3b0cdae23d7c5 / breathholdtime * 100;
}

function function_949715f5eceb122b() {
  breathholdtime = [[function_3e7ee06878dfe96a()]]();
  var_603826bc448b1a88 = [[level.swim.var_91e79c1e5d912497]]();
  return function_5982ea6f32c66988(var_603826bc448b1a88, breathholdtime);
}

function private function_5982ea6f32c66988(var_603826bc448b1a88, breathholdtime) {
  return var_603826bc448b1a88 / breathholdtime * 100;
}

function function_58336245d6dc0e54(var_980f4a83e08f7a27) {
  breathholdtime = [[function_3e7ee06878dfe96a()]]();
  var_603826bc448b1a88 = [[level.swim.var_91e79c1e5d912497]]();
  return function_27a5aadfdc43940f(var_980f4a83e08f7a27, breathholdtime, var_603826bc448b1a88);
}

function private function_27a5aadfdc43940f(var_980f4a83e08f7a27, breathholdtime, var_603826bc448b1a88) {
  lightbubblestime = var_603826bc448b1a88 + var_980f4a83e08f7a27 * (breathholdtime - var_603826bc448b1a88);
  return lightbubblestime / breathholdtime * 100;
}

function function_200fe28d960dffe1() {
  if(self.var_fc6aabccd52538ed) {
    return self.var_fc6aabccd52538ed;
  }

  return 4;
}

function function_e17d5a8ae0a27da8() {
  breathholdtime = [[function_3e7ee06878dfe96a()]]();
  return breathholdtime * self.swim.breath / 100;
}

function createswimoverlay() {
  swimoverlay = newclienthudelem(self);
  swimoverlay.sort = 1;
  swimoverlay.x = 0;
  swimoverlay.y = 0;
  swimoverlay.alignx = "left";
  swimoverlay.aligny = "top";
  swimoverlay.foreground = 0;
  swimoverlay.lowresbackground = 1;
  swimoverlay.horzalign = "fullscreen";
  swimoverlay.vertalign = "fullscreen";
  swimoverlay.alpha = 0;
  swimoverlay setshader("hud_swim_vignette", 640, 480);
  self.swim.swimoverlay = swimoverlay;
}

function function_bd47027c4d3e9288(msg1, msg2, timer) {
  self endon(msg1);
  self endon(msg2);
  wait timer;
}

function function_52f40f2f133ccb1d() {
  return !isDefined(self.usingremote);
}

function function_3e7ee06878dfe96a() {
  if(isDefined(self.var_87ca408e836d56cf)) {
    return self.var_87ca408e836d56cf;
  }

  return level.swim.var_87ca408e836d56cf;
}