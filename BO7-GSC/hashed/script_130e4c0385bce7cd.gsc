/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_130e4c0385bce7cd.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4f9ce8d249a99f4a;
#using script_6276e85e5a96fa38;
#using script_6995a3eb7d571a9f;
#using scripts\common\damage_effects;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace combat_bow;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"combat_bow", &init);
}

function init() {
  weaponname = utility::function_d0cb6b33aff40a94(#"combat_bow");

  if(!weaponname) {
    return;
  }

  killstreaks::registerkillstreak("combat_bow", &function_206a9486e227868f, &function_da30defaa0ef3896, undefined, &onend);
  killstreaks::registerkillstreakstowableweapon("combat_bow", weaponname, undefined, "launcherWeapon");
  killstreaks::registerkillstreakdamagedealingweapon("combat_bow", weaponname, #"low");
  var_b3d3f83b5d5388ae = level.streakglobals.streakbundles["combat_bow"];
  level.var_efe04b415d20bbee = {
    #tuning: {}, #var_f67a2b31caecb3d: []
  };
  level.var_efe04b415d20bbee.tuning.var_cbd4e751b0123b66 = var_b3d3f83b5d5388ae.var_cbd4e751b0123b66 ?? 35;
  level.var_efe04b415d20bbee.tuning.var_642ea3a57a1ff511 = var_b3d3f83b5d5388ae.var_642ea3a57a1ff511 ?? 100;
  level.var_efe04b415d20bbee.tuning.var_1694297001896a09 = var_b3d3f83b5d5388ae.var_1694297001896a09 ?? 10;
  level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[0] = var_b3d3f83b5d5388ae.var_a9fc91dc452cabc ?? 1;
  level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[1] = var_b3d3f83b5d5388ae.var_a9fcc1dc452d155 ?? 2;
  level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[2] = var_b3d3f83b5d5388ae.var_a9fcb1dc452cf22 ?? 3;
  level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[0] = var_b3d3f83b5d5388ae.var_5598dc0a616d2921 ?? 250;
  level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[1] = var_b3d3f83b5d5388ae.var_5598d90a616d2288 ?? 500;
  level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[2] = var_b3d3f83b5d5388ae.var_5598da0a616d24bb ?? 500;
  level.var_efe04b415d20bbee.tuning.var_396a8dae53778878 = trace::create_contents(0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
  utility::flag_set("combat_bow_initialized");
}

function function_206a9486e227868f(streakinfo) {
  self.streakname = "combat_bow";
  streakinfo.streakname = "combat_bow";
  weaponname = utility::function_d0cb6b33aff40a94(#"combat_bow");
  self.var_ec0bb630fbaa253a[weaponname] = streakinfo;
  var_b3d3f83b5d5388ae = level.streakglobals.streakbundles["combat_bow"];
  streakinfo.var_b7f22211336c491a = var_b3d3f83b5d5388ae.var_b7f22211336c491a ?? 0;
  childthread function_1b7cf54b4f161d63(streakinfo);
  childthread watchplayerdeath(streakinfo);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bace3d7e3e8f0b39"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hud"][#"teamplayercardsplash"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("used_combat_bow", self);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"addtoactivekillstreaklist"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname, "Killstreak_Ground", self);
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }
}

function function_da30defaa0ef3896(streakitem) {}

function watchplayerdeath(streakinfo) {
  self notify(#"hash_95b30c9ba559bc18");
  self endon(#"hash_95b30c9ba559bc18");
  self endon(#"hash_c27d2a1757474d38");
  self waittill(#"death", attacker);
  thread cleanup(streakinfo);
}

function onend(streakitem, streakinfo) {
  cleanup(streakinfo);
}

function cleanup(streakinfo) {
  self notify(#"streak_end");
  self notify(#"hash_c27d2a1757474d38");

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, "t10_ks_compound_mp")) {
    namespace_9d8e359c3b1041e5::recordkillstreakendstatssharedfunc(streakinfo);
  }

  self.streakname = undefined;
}

function private function_6e612f9e355a1ab7(streakinfo) {
  self notify(#"hash_a28b8d45c425823a");
  self endon(#"hash_a28b8d45c425823a");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  streakinfo waittill(#"killstreak_finished_with_deploy_weapon");
  wait 3;
  self notify(#"hash_264f5f264b2b4b67");
}

function private function_1b7cf54b4f161d63(streakinfo) {
  self notify(#"hash_74566d9be1a21bee");
  self endon(#"hash_74566d9be1a21bee");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_c43cf6466bff2ea8");
  thread function_6e612f9e355a1ab7(streakinfo);

  while(true) {
    self waittill(#"bullet_first_impact", impacts);

    if(impacts[0].weapon != streakinfo.weaponstruct) {
      continue;
    }

    if(impacts[0].hitent.var_aa82c7f64e626133) {
      continue;
    }

    function_58265476ec1cf83(impacts[0].weapon, impacts[0].hitent, impacts[0].hitpos, impacts[0].surfacenormal, impacts[0].surfacetype, impacts[0].hitdir);
  }
}

function private function_58265476ec1cf83(weaponobj, hitent, hitpos, surfacenormal, surfacetype, hitdir) {
  attacker = self;
  stuckto = undefined;
  scriptablename = % "equip_combat_bow_fire_pool_mp";

  if(isPlayer(hitent) || isagent(hitent)) {
    var_4927622b21cb2671 = trace::ray_trace(hitpos, hitpos - (0, 0, 130), [hitent], level.var_efe04b415d20bbee.tuning.var_396a8dae53778878);

    if(var_4927622b21cb2671["fraction"] >= 1 || !(isDefined(var_4927622b21cb2671["position"]) && isDefined(var_4927622b21cb2671["normal"]))) {
      if(getdvarint(@ "hash_6c65e774c991df1c", 0)) {
        sphere(hitpos, 130, (0, 0, 1), 0, int(utility::function_4b74c15943231980(0.25)));
      }

      return;
    }

    surfacenormal = var_4927622b21cb2671["normal"];
    hitpos = var_4927622b21cb2671["position"];
  }

  var_3dc0958623ca1749 = function_f349a2383e4a935(surfacenormal, hitdir);

  if(getdvarint(@ "hash_6c65e774c991df1c", 0)) {
    up = hitpos + anglestoup(var_3dc0958623ca1749) * 15;
    forward = hitpos + anglesToForward(var_3dc0958623ca1749) * 15;
    right = hitpos + anglestoright(var_3dc0958623ca1749) * 15;
    line(hitpos, up, (0, 1, 0), 1, 0, 500);
    line(hitpos, forward, (1, 0, 0), 1, 0, 500);
    line(hitpos, right, (0, 0, 1), 1, 0, 500);
  }

  var_24eb5c865d79d7b0 = vectordot(surfacenormal, (0, 0, 1));

  if(var_24eb5c865d79d7b0 <= -0.81915) {
    orientation = #"Ceil";
  } else if(var_24eb5c865d79d7b0 <= 0.5) {
    orientation = #"wall";
  } else {
    orientation = #"";
  }

  if(hitent && hitent vehicle::is_vehicle()) {
    stuckto = hitent;
  }

  var_f5390e78d0c2ecbc = function_2b6a5b4a6d3b1d28(hitpos, var_3dc0958623ca1749, stuckto, attacker, weaponobj, gettime(), scriptablename, orientation);
  level.var_efe04b415d20bbee.var_f67a2b31caecb3d[level.var_efe04b415d20bbee.var_f67a2b31caecb3d.size] = var_f5390e78d0c2ecbc;
}

function private function_f349a2383e4a935(surfacenormal, hitdir) {
  if(abs(surfacenormal[0]) + abs(surfacenormal[1]) + abs(surfacenormal[2]) < 0.1) {
    assertmsg("<dev string:x24>");
    surfacenormal = (0, 0, 1);
  }

  var_195e321e9dc9ec95 = hitdir * -1;
  right = vectorcross(surfacenormal, var_195e321e9dc9ec95);

  if(lengthsquared(right) < 0.01) {
    if(abs(surfacenormal[0]) > 0.95) {
      var_195e321e9dc9ec95 += (0, 0.25, 0);
    } else {
      var_195e321e9dc9ec95 += (0.25, 0, 0);
    }

    right = vectorcross(surfacenormal, var_195e321e9dc9ec95);
  }

  forward = vectorcross(surfacenormal, right);
  var_3dc0958623ca1749 = axistoangles(forward, right, surfacenormal);
  return var_3dc0958623ca1749;
}

function private function_2b6a5b4a6d3b1d28(origin, angles, stuckto, owner, inflictor, starttime, scriptablename, orientation) {
  if(!isDefined(level.var_efe04b415d20bbee.var_5ea22d62e5a29a50)) {
    level.var_efe04b415d20bbee.var_5ea22d62e5a29a50 = 0;
  }

  level.var_efe04b415d20bbee.var_5ea22d62e5a29a50++;
  var_8fd00ce814852031 = level.var_efe04b415d20bbee.var_5ea22d62e5a29a50;
  scriptable = function_dd50e32265419c61(origin, angles, stuckto, owner, inflictor, starttime, scriptablename, orientation);
  trigger = scriptable function_5f26d89dc71b6d0a(level.var_efe04b415d20bbee.tuning.var_cbd4e751b0123b66, owner, inflictor, stuckto, starttime, var_8fd00ce814852031);
  var_fa7188770db5b20d = {
    #trigger: trigger, #scriptable: scriptable, #owner: owner, #starttime: starttime
  };
  var_fa7188770db5b20d thread function_4109d5ef5c8f1c27();
  var_fa7188770db5b20d thread function_7c04ee3da8a394fd();
  return var_fa7188770db5b20d;
}

function private function_7c04ee3da8a394fd() {
  level endon(#"game_ended");
  wait level.var_efe04b415d20bbee.tuning.var_1694297001896a09;
  function_7e04f654db248b1();
}

function private function_7e04f654db248b1() {
  if(self.scriptable) {
    self.scriptable function_8e8c17ce34b50683();
  }

  if(self.trigger.var_7f406cb56e4d92a4) {
    self.trigger.var_7f406cb56e4d92a4 function_37d6eb1513439036();
  }

  level.var_efe04b415d20bbee.var_f67a2b31caecb3d = arrayremove(level.var_efe04b415d20bbee.var_f67a2b31caecb3d, self);
}

function private function_dd50e32265419c61(origin, angles, stuckto, owner, inflictor, starttime, scriptablename, orientation) {
  var_597e5cdae12a04c0 = inflictor.blueprintdefindex ? [#"genericblueprint", inflictor.blueprintdefindex] : undefined;
  scriptable = spawnscriptable(scriptablename, origin, angles, undefined, var_597e5cdae12a04c0);
  scriptable utility::function_8a74027bdea84771(&cleanupscriptable);
  scriptable.stuckto = stuckto;
  scriptable.owner = owner;
  scriptable.inflictor = inflictor;
  scriptable.starttime = starttime;
  scriptable.orientation = orientation;

  if(isent(stuckto)) {
    offset = rotatevectorinverted(origin - stuckto.origin, stuckto.angles);
    angleoffset = combineangles(invertangles(stuckto.angles), angles);
    scriptable utility::scriptable_setparententity(stuckto, offset, angleoffset);
  }

  scriptable function_2bbeefe37cb0c78a();
  return scriptable;
}

function private function_4109d5ef5c8f1c27() {
  movingplatforminfo = self.scriptable utility::function_7c45b71b8e0d3cff();

  if(isDefined(movingplatforminfo) && isDefined(movingplatforminfo.groundent) && isDefined(movingplatforminfo.localorigin) && isDefined(movingplatforminfo.localangles)) {
    self.scriptable scriptablesetparententity(movingplatforminfo.groundent, movingplatforminfo.localorigin, movingplatforminfo.localangles);
    thread function_a1d42603f07eb13e();
  }
}

function private function_a1d42603f07eb13e() {
  self.trigger endon(#"death");

  while(isDefined(self) && isDefined(self.trigger)) {
    self.trigger.origin = self.scriptable.origin;
    waitframe();
  }
}

function private function_8e8c17ce34b50683() {
  self.ended = 1;
  self.var_a34c4611dfb67c37 = 1;
  function_2bbeefe37cb0c78a();
  wait 1.5;
  cleanupscriptable();
}

function private function_2bbeefe37cb0c78a() {
  switch (self.orientation) {
    case #"":
      statename = self.var_a34c4611dfb67c37 ? #"corecenterdiedown" : #"corecenter";
      break;
    case #"wall":
      statename = self.var_a34c4611dfb67c37 ? #"corecenterdiedownwall" : #"corecenterwall";
      break;
    case #"Ceil":
      statename = self.var_a34c4611dfb67c37 ? #"corecenterdiedownceil" : #"corecenterceil";
      break;
    default:
      assertmsg("<dev string:x52>");
      statename = self.var_a34c4611dfb67c37 ? #"corecenterdiedown" : #"corecenter";
      break;
  }

  self setscriptablepartstate("effects", statename, 0);
}

function private cleanupscriptable() {
  self notify(#"death");
  self freescriptable();
}

function private function_5f26d89dc71b6d0a(radius, owner, inflictor, stuckto, starttime, var_8fd00ce814852031) {
  origin = self.origin;
  trigger = spawn("noent_volume_trigger_radius", origin, 0, radius, radius);
  trigger.angles = self.angles;
  trigger.scriptable = self;
  self.trigger = trigger;
  badplace = function_cbc3080f55363a4(origin, radius);
  trigger.var_7f406cb56e4d92a4 = {
    #var_8ad0f64e430211ee: [], #var_8fd00ce814852031: var_8fd00ce814852031, #starttime: starttime, #stuckto: stuckto, #inflictor: inflictor, #owner: owner, #badplace: badplace, #radius: radius, #trigger: trigger
  };
  trigger.var_7f406cb56e4d92a4 thread function_18ed6303cff2bfbf();
  trigger.var_7f406cb56e4d92a4 thread function_4bc1509093ed6a86();
  return trigger;
}

function private function_cbc3080f55363a4(origin, radius) {
  if(!bots_util::bot_bots_enabled_or_added() && !utility::level_supports_ai()) {
    return;
  }

  if(level.var_3d90777bfb7fc504) {
    badplace = function_30c25bea1909556f(origin, (radius, radius, radius), (0, 0, 0), level.var_3d90777bfb7fc504);
  } else {
    badplace = createnavbadplacebybounds(origin, (radius, radius, radius), (0, 0, 0));
  }

  return badplace;
}

function private function_18ed6303cff2bfbf() {
  level endon(#"game_ended");
  self.inflictor endon(#"death");
  self.trigger endon(#"death");
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");

  while(true) {
    self.trigger waittill(#"trigger", entity);

    if(!isPlayer(entity) && !isagent(entity)) {
      continue;
    }

    if(!player::isreallyalive(entity)) {
      continue;
    }

    entnum = entity getentitynumber();

    if(self.var_8ad0f64e430211ee[entnum]) {
      continue;
    }

    function_a2ba5c046c141ca7(entity);
    self.var_8ad0f64e430211ee[entnum] = entity;
  }
}

function private function_4bc1509093ed6a86() {
  level endon(#"game_ended");
  self.trigger endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_6c65e774c991df1c", 0)) {
      sphere(self.trigger.origin, self.radius, (1, 0, 0), 0, int(utility::function_4b74c15943231980(0.25)));
    }

    function_c1317ed5a687940();
    function_86e75e9079ab6e5a();
    wait 0.25;
  }
}

function private function_c1317ed5a687940() {
  foreach(var_c903000e27dcc036 in self.var_8ad0f64e430211ee) {
    function_a2ba5c046c141ca7(var_c903000e27dcc036);
  }
}

function private function_a2ba5c046c141ca7(var_c903000e27dcc036) {
  if(!var_c903000e27dcc036) {
    return;
  }

  if(isPlayer(var_c903000e27dcc036) && !player::isreallyalive(var_c903000e27dcc036)) {
    var_c903000e27dcc036.var_a87960e6ce4660d1 = undefined;
    return;
  }

  if(!var_c903000e27dcc036 isonground() && !var_c903000e27dcc036 isswimming()) {
    return;
  }

  if(var_c903000e27dcc036 isswimunderwater()) {
    return;
  }

  if(!isDefined(var_c903000e27dcc036.var_a87960e6ce4660d1)) {
    var_c903000e27dcc036.var_a87960e6ce4660d1 = [];
  }

  if(!isDefined(var_c903000e27dcc036.var_a87960e6ce4660d1[self.var_8fd00ce814852031])) {
    var_c903000e27dcc036.var_a87960e6ce4660d1[self.var_8fd00ce814852031] = {
      #var_d3553d0d95712a83: 0, #lastburntime: 0, #var_efcf65df4ecdb254: gettime()
    };
  }

  var_4a4967377a6f1547 = var_c903000e27dcc036.var_a87960e6ce4660d1[self.var_8fd00ce814852031];
  var_b2729116059877ba = function_d8aad00d1a3e1b36(var_4a4967377a6f1547.var_d3553d0d95712a83);

  while(function_fea945a060e2366b(var_4a4967377a6f1547.lastburntime, var_b2729116059877ba)) {
    var_4a4967377a6f1547.var_d3553d0d95712a83 = function_fb9d9000cb81e153(var_4a4967377a6f1547.var_efcf65df4ecdb254, var_4a4967377a6f1547.lastburntime);
    var_a77a7baed79d52a2 = function_4b2c1291db8968ba(var_4a4967377a6f1547.var_d3553d0d95712a83, var_c903000e27dcc036);
    var_c903000e27dcc036 dodamage(var_a77a7baed79d52a2, self.trigger.origin, self.owner, self.owner, "MOD_FIRE", self.inflictor, "torso_upper");

    if(var_4a4967377a6f1547.lastburntime == 0) {
      var_4a4967377a6f1547.lastburntime = var_4a4967377a6f1547.var_efcf65df4ecdb254;
      continue;
    }

    var_4a4967377a6f1547.lastburntime += var_b2729116059877ba;
  }

  if(!isai(var_c903000e27dcc036) && isPlayer(var_c903000e27dcc036)) {
    var_c903000e27dcc036 thread damage_effects::enableburnfxfortime(0.25);
  }
}

function private function_fb9d9000cb81e153(var_1cc3bada5ad0c0f8, var_f63122e6b94184da) {
  elapsedtimems = max(0, var_f63122e6b94184da - var_1cc3bada5ad0c0f8);

  if(elapsedtimems <= level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[0]) {
    var_d3553d0d95712a83 = 0;
  } else if(elapsedtimems <= level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[1]) {
    var_d3553d0d95712a83 = 1;
  } else {
    var_d3553d0d95712a83 = 2;
  }

  return var_d3553d0d95712a83;
}

function private function_4b2c1291db8968ba(var_d3553d0d95712a83, var_c903000e27dcc036) {
  if(var_d3553d0d95712a83 == 0) {
    damage = level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[0];
  } else if(var_d3553d0d95712a83 == 1) {
    damage = level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[1];
  } else if(var_d3553d0d95712a83 >= 2) {
    damage = level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[2];
  } else {
    assertmsg("<dev string:x67>");
    damage = level.var_efe04b415d20bbee.tuning.var_a9f8b1dc4524262[0];
  }

  if(var_c903000e27dcc036 ismeatshieldvictim() && level.meatshieldhealthscale) {
    damage *= level.meatshieldhealthscale;
  }

  return damage;
}

function private function_49e362f444012217(var_d3553d0d95712a83) {
  if(var_d3553d0d95712a83 == 0) {
    duration = level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[0];
  } else if(var_d3553d0d95712a83 == 1) {
    duration = level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[1];
  } else if(var_d3553d0d95712a83 >= 2) {
    duration = level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[2];
  } else {
    assertmsg("<dev string:x67>");
    duration = level.var_efe04b415d20bbee.tuning.var_b987c0fbc8e0b7ce[0];
  }

  return duration;
}

function private function_d8aad00d1a3e1b36(var_d3553d0d95712a83) {
  return level.var_efe04b415d20bbee.tuning.var_642ea3a57a1ff511;
}

function private function_fea945a060e2366b(lastburntime, var_3d15369638f48412) {
  currenttime = gettime();

  if(currenttime > lastburntime + var_3d15369638f48412) {
    return true;
  }

  return false;
}

function private function_86e75e9079ab6e5a() {
  foreach(entnum, entity in self.var_8ad0f64e430211ee) {
    if(isPlayer(entity) && !player::isreallyalive(entity)) {
      entity.var_a87960e6ce4660d1 = undefined;
      self.var_8ad0f64e430211ee[entnum] = undefined;
      continue;
    }

    if(entity istouching(self.trigger)) {
      continue;
    }

    entity.var_a87960e6ce4660d1 = undefined;
    self.var_8ad0f64e430211ee[entnum] = undefined;
  }

  function_5713d46873b29625(self.var_8ad0f64e430211ee);
}

function private function_37d6eb1513439036() {
  if(self.badplace) {
    destroynavobstacle(self.badplace);
  }

  if(self.trigger) {
    self.trigger delete();
  }
}