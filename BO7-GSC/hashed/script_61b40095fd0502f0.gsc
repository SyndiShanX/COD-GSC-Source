/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61b40095fd0502f0.gsc
**********************************************/

#using script_16555c1140262e45;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_28903b44edf078c7;
#using script_2b51dca51198db31;
#using script_3865eabfc59f0765;
#using scripts\mp\common\equipment\trophy_system.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\common\equipment\support_box.gsc;
#using script_6dcf9f54cbf3594f;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\anim\battlechatter;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\gameobjects;
#using scripts\mp\mp_agent;

#namespace dawg;

function function_3816177cd7f1739(params) {
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("dawg_melee", &function_c1ac996bc4b45607);
  function_a0fcf66315432512();

  function_2bcde3227166f85c();
}

function function_f4e1780409d9f6f5(taskid) {
  function_874ed259ed53e484(self);
  self.var_128d0f326e6e2418 = level.var_de0074d9320cc42f[function_8e41f13f8b7fd338()];
  callback::add("on_first_ai_init", &function_3816177cd7f1739);
  callback::add(#"on_ai_killed", &function_3da5bc18fd85ec6b);
  self.var_e404556cbd0d36fd = &function_44f4b62e38cf5f06;
  self.var_e8f6b03121a2f56d = [ &function_23d398915e828362];
  self.var_c5ccf9dff3b5e393 = &function_9f089068acd13af1;
  self.var_485899a46494a80f = &function_115a1f5c5af2816d;
  self.allowstrafe = 0;
  self setcanusecover(0);
  self.lookfordoorsalongpath = 1;
  self.var_27b2b7f3e5ca4eb6 = 0;
  self allowvehiclepredictiveragdoll(0);
  self.spawnorigin = self.origin;
  self pushplayer(1);

  if(!level.var_1094bbb6422bd39a) {
    self function_90b3ed62e6d125e9(3);
  }

  self.var_7bd2fc702f01b407 = 1;
  self.mode = "attack";
  self.script_team = self.team;
  self function_74b305f055e8341d("metal_thick");
  self.var_5b2c75a18725dcd9 = 1;
  createthreatbiasgroup("dawg");
  self setthreatbiasgroup("dawg");
  thread function_ce0ead9229477cd2();
  thread function_e737fc27e60d11d8();
  thread function_b75457573b23705b();
  thread function_da3f73cd3e6aca18();
  var_a6cc0e69a3ee461f = utility::callsharedfunc(#"dawg", #"hash_dcb19f7ac172bc76", self.team, self.var_128d0f326e6e2418);

  if(!isDefined(var_a6cc0e69a3ee461f)) {
    var_a6cc0e69a3ee461f = self.team == "axis" ? self.var_128d0f326e6e2418.var_6a7a70f3ad78ede2 : self.var_128d0f326e6e2418.var_a6cc0e69a3ee461f;
  }

  var_1e5b09e7ee3aa1ca = self.team == "axis" ? self.var_128d0f326e6e2418.var_8c93ab488fd24de5 : self.var_128d0f326e6e2418.var_1e5b09e7ee3aa1ca;
  bundle = level.streakglobals.streakbundles["dawg"];

  foreach(model_override in bundle.var_5aec7880d7929a2b) {
    if(getdvarint(model_override.dvarstring, 0)) {
      var_1e5b09e7ee3aa1ca = (self.team == "axis" ? model_override.var_8c93ab488fd24de5 : model_override.var_1e5b09e7ee3aa1ca) ?? var_1e5b09e7ee3aa1ca;
      break;
    }
  }

  dawg_turret::function_32b910e01be89a47(var_a6cc0e69a3ee461f, var_1e5b09e7ee3aa1ca);
  thread function_7271a02f20893a23();
  return anim.success;
}

function function_874ed259ed53e484(dawg) {
  aitype = dawg function_8e41f13f8b7fd338();

  if(!level.var_de0074d9320cc42f[aitype]) {
    var_faafbd977112553b = "";

    if(aitype == "sat_dawg_sm") {
      var_faafbd977112553b = "dawgsettings_mp_dawg_sm";
    } else {
      bundle = level.streakglobals.streakbundles["dawg"];
      var_faafbd977112553b = bundle.var_faafbd977112553b;
    }

    level.var_de0074d9320cc42f[aitype] = getscriptbundle("dawgaisettings:" + var_faafbd977112553b);
  }
}

function function_8e41f13f8b7fd338() {
  return getsubstr(self.classname, 6);
}

function private killstreak_cancel(params, dawg) {
  if(dawg) {
    dawg agent_utils::despawnagent();
  }
}

function private function_acf582343415af85(owner) {
  if(!level.gametypebundle.var_711e33239e4c9925 || !isPlayer(owner)) {
    return;
  }

  owner endon(#"disconnect");
  assert(!owner callback::exists(#"killstreak_cancel", &killstreak_cancel, self));
  owner callback::add(#"killstreak_cancel", &killstreak_cancel, self);
  self waittill(#"death");
  assert(owner callback::exists(#"killstreak_cancel", &killstreak_cancel, self));
  owner callback::remove(#"killstreak_cancel", &killstreak_cancel, self);
}

function function_870a7c5b157cdffb(owner, var_d519d283a3562852, streakinfo) {
  self.owner = owner;
  self setsafeguardent(owner);
  self setsafeguardrange(self.var_128d0f326e6e2418.safeguarddistance);
  thread dawg_turret::function_a75141665eb9c25d(owner);
  thread function_acf582343415af85(owner);
  bundle = streakinfo.bundle ?? level.streakglobals.streakbundles["dawg"];

  if(self.var_128d0f326e6e2418.dawglifetime >= 0) {
    thread function_71123d80c0fb4820(self.var_128d0f326e6e2418.dawglifetime);
  }

  if(var_d519d283a3562852.var_c4e26a8fd03fdeea) {
    self.var_c4e26a8fd03fdeea = 1;
  }

  if(isPlayer(owner)) {
    self setotherent(owner);
    self setentityowner(owner);
    thread function_7ceec3b4fb6cc99f();

    if(!level callback::exists(#"player_disconnect", &function_26c89526d5876e52)) {
      level callback::add(#"player_disconnect", &function_26c89526d5876e52);
    }

    self.outlineid = outline::outlineenableforplayer(self, owner, bundle.var_da203ef1b69207e0, "killstreak");

    if(self.turret) {
      self.turret.outlineid = outline::outlineenableforplayer(self.turret, owner, bundle.var_da203ef1b69207e0, "killstreak");
    }
  }

  battlechatter::broadcastnotify(self.origin, 1000, "deploy_equipment", "deploy_dawg", {
    #team: self.team, #otherent: self
  });
}

function DawgInSentryMode(taskid) {
  if(self.mode == "sentry") {
    return anim.success;
  }

  return anim.failure;
}

function DawgInAttackMode(taskid) {
  if(self.mode == "attack") {
    return anim.success;
  }

  return anim.failure;
}

function DawgInEMPMode(taskid) {
  if(self.mode == "emp") {
    return anim.success;
  }

  return anim.failure;
}

function DawgInInactiveMode(taskid) {
  if(self.mode == "inactive") {
    return anim.success;
  }

  return anim.failure;
}

function DawgMove(taskid) {
  function_d61f5ca688d8bda8();

  if(getdvarint(@ "hash_1ae638cab9d29912", 0) == 1) {
    return "DawgMoveIdle";
  }

  if(getdvarint(@ "hash_fd52b770bfc79d5d", 0)) {
    return "DawgMoveWander";
  }

  if(function_8dc0a25371774c48()) {
    return "DawgMoveEscort";
  }

  if(getdvarint(@ "hash_2bca332367faa5f8", 0) == 1) {
    if(!isalive(self.var_24700fd10a27b994)) {
      self.var_24700fd10a27b994 = undefined;
    }

    if(self.var_819553d091947617 && !self.var_24700fd10a27b994) {
      return "DawgMoveWander";
    }
  }

  if(function_3eee9b1d5aa6a905()) {
    return "DawgMoveMissile";
  }

  if(function_88942fc3a30e11f8()) {
    if(function_77d213cd96d58d54()) {
      return "DawgMoveRetreat";
    } else {
      return "DawgMoveStalk";
    }
  }

  if(function_5c4937bd24219170()) {
    return "DawgMoveIdle";
  }

  if(function_b088d49b49e6a92()) {
    return "DawgMoveIdle";
  }

  return "DawgMoveWander";
}

function function_ed15b29d6610083f(taskid) {
  var_3d10f557780e179d = randomfloatrange(self.var_128d0f326e6e2418.minidletime, self.var_128d0f326e6e2418.maxidletime);

  if(!self.var_1a552427a41b538d) {
    self.var_1a552427a41b538d = gettime() + var_3d10f557780e179d * 1000;
  }

  function_58c0d015f8ec4204();
  return anim.success;
}

function function_e38a23435065a940(taskid) {
  function_58c0d015f8ec4204();
  return anim.running;
}

function function_fd491a176ab68e07(taskid) {
  self.var_1a552427a41b538d = undefined;
  return anim.success;
}

function function_43cce5b0d25342f0(taskid) {
  self.var_c748084b6e1c2a6f = undefined;
  return anim.success;
}

function function_5f273f2855011db3(taskid) {
  if(function_b088d49b49e6a92()) {
    function_58c0d015f8ec4204();
  }

  enemy = function_3f8db38ff773ac8d();

  if(!self.var_c748084b6e1c2a6f && function_423bf4b43e52bf93(enemy)) {
    var_8f8aa81b08f49ad = function_f7cda3ee2f21f308(enemy.origin, self.var_128d0f326e6e2418.var_780d2bdaaffc4435, self.var_128d0f326e6e2418.var_780d2bdaaffc4435);

    if(var_8f8aa81b08f49ad && distancesquared(var_8f8aa81b08f49ad, enemy.origin) >= self.var_128d0f326e6e2418.var_914fa1dc7b9b80d2) {
      function_1a1c4403f9842fea(var_8f8aa81b08f49ad);
    }
  }

  return anim.running;
}

function function_da5b48862baf2bfc(taskid) {
  return anim.success;
}

function function_7e4187933ba31380(taskid) {
  return anim.success;
}

function function_4492470f7145643(taskid) {
  if(function_6ee09551739ee12f()) {
    return anim.running;
  }

  enemy = function_3f8db38ff773ac8d();
  canseeenemy = istrue(self.turret.visibletarget);
  reachedgoal = !self.var_c748084b6e1c2a6f || distance2dsquared(self.origin, self.var_c748084b6e1c2a6f) < squared(self.var_128d0f326e6e2418.var_a65bbf678ad9c625);
  var_b6b293c3c741aeee = distance2dsquared(self.origin, enemy.origin) < squared(self.var_128d0f326e6e2418.var_c7524ba3d5f8be26);

  if(canseeenemy || reachedgoal || var_b6b293c3c741aeee) {
    self.var_c748084b6e1c2a6f = self getclosestreachablepointonnavmesh(enemy.origin, 0) ?? enemy.origin;
  }

  var_70cc78291066166 = distance2dsquared(self.origin, self.var_c748084b6e1c2a6f) < squared(self.var_128d0f326e6e2418.var_2cd276a98accde7e) || function_b088d49b49e6a92();

  if(canseeenemy && (var_70cc78291066166 || !self.var_6b4d17f041d5c0b9)) {
    function_58c0d015f8ec4204();
    return anim.running;
  }

  if(var_70cc78291066166) {
    tagorigin = enemy gettagorigin("j_spine4", 1);

    if(tagorigin) {
      var_cea5208074fb1b4e = findclosestlospointwithinradius(self.origin, 512, tagorigin, self.origin);

      if(var_cea5208074fb1b4e && distance2dsquared(self.origin, var_cea5208074fb1b4e) <= squared(self.var_128d0f326e6e2418.var_2cd276a98accde7e && distance2dsquared(self.origin, var_cea5208074fb1b4e) > 1225)) {
        self.var_c748084b6e1c2a6f = self getclosestreachablepointonnavmesh(var_cea5208074fb1b4e, 0) ?? enemy.origin;
      }
    }
  }

  function_1a1c4403f9842fea(self.var_c748084b6e1c2a6f);
  return anim.running;
}

function function_721ce4e23d7be3ec(taskid) {
  if(!self.var_c748084b6e1c2a6f) {
    function_ebaaba4cbf630941();
  }

  return anim.success;
}

function function_43933e2f0e93eca2(taskid) {
  return anim.success;
}

function function_56948e7fdfe2dfa1(taskid) {
  if(getdvarint(@ "hash_fd52b770bfc79d5d", 0)) {
    goal_pos = self getclosestreachablepointonnavmesh(self.owner.origin ?? self.enemy.origin ?? self.origin, 0);
    function_1a1c4403f9842fea(goal_pos);
    return anim.running;
  }

  if(getdvarint(@ "hash_2bca332367faa5f8", 0) == 1 && self.var_819553d091947617) {
    goal_pos = self getclosestreachablepointonnavmesh(self.var_819553d091947617, 0);
    function_1a1c4403f9842fea(goal_pos);
    return anim.running;
  }

  if(self.var_c748084b6e1c2a6f) {
    function_1a1c4403f9842fea(self.var_c748084b6e1c2a6f);
    return anim.running;
  }

  goal_pos = function_f7cda3ee2f21f308(function_3d857c5bce8959be(), self.var_128d0f326e6e2418.var_e3c2d42dec6162c3, self.var_128d0f326e6e2418.var_85cd7980aee2f4e9);

  if(goal_pos && distance2dsquared(goal_pos, self.origin) < 1225) {
    goal_pos = undefined;
  }

  function_1a1c4403f9842fea(goal_pos);
  return anim.running;
}

function function_4855e816285ef0a(taskid) {
  return anim.success;
}

function DawgMoveEscort(taskid) {
  if(isvector(self.var_5450284b654f895f) && !self.var_a8b2e78bad2fcb6c) {
    goal_pos = self getclosestreachablepointonnavmesh(self.var_5450284b654f895f, 0);

    if(goal_pos) {
      self setbtgoalpos(3, goal_pos);
      self setbtgoalRadius(3, 32);
      self.var_a8b2e78bad2fcb6c = 1;
    }
  }

  return anim.success;
}

function function_bfea547b942cf0fd(taskid) {
  return anim.success;
}

function function_5f0325f80bab9542(taskid) {
  if(self.var_c748084b6e1c2a6f) {
    function_58c0d015f8ec4204();
  } else {
    asmstate = self asmgetcurrentstate(self.asmname);

    if(asmstate == "idle") {
      asm::function_7256f5ba459c840b("sentry_mode_in");
      self.var_8666a991e34bea40 = 1;
    }
  }

  return anim.running;
}

function function_7d3d5fdad07102f9(taskid) {
  asmstate = self asmgetcurrentstate(self.asmname);

  if(asmstate == "sentry_mode_in" || asmstate == "sentry_mode") {
    asm::function_7256f5ba459c840b("sentry_mode_out");
    self.var_8666a991e34bea40 = 0;
  }

  function_ebaaba4cbf630941();
  return anim.success;
}

function function_ac60ee8f3a8bf2d2(taskid) {
  return anim.success;
}

function function_4116ecc74a0e4d1a(taskid) {
  return anim.success;
}

function function_a1401a704fc57ad1(taskid) {
  function_1a1c4403f9842fea(self.var_8a939c72eeb43745);
  return anim.success;
}

function DawgEMPMode(taskid) {
  function_1a1c4403f9842fea();
  return anim.success;
}

function function_73dc731fb977a258(taskid) {
  asm::function_7256f5ba459c840b("inactive_mode_in");

  if(isPlayer(self.owner)) {
    outline::outlinedisable(self.outlineid, self);
    outline::outlinedisable(self.turret.outlineid, self.turret);
  }

  if(self.turret) {
    self.turret dawg_turret::function_d9ca94ef39061c53();
  }

  if(!self.var_e88e025ae79c116e) {
    self function_e8726d980fa12944();
  }

  self setCanDamage(0);
  return anim.success;
}

function function_38f7f5338026d324(taskid) {
  bundle = level.streakglobals.streakbundles["dawg"];
  asmstate = self asmgetcurrentstate(self.asmname);

  if(asmstate == "inactive_mode_in" || asmstate == "inactive_mode") {
    asm::function_7256f5ba459c840b("inactive_mode_out");
  }

  if(isPlayer(self.owner)) {
    self.outlineid = outline::outlineenableforplayer(self, self.owner, bundle.var_da203ef1b69207e0, "killstreak");
    self.turret.outlineid = outline::outlineenableforplayer(self.turret, self.owner, bundle.var_da203ef1b69207e0, "killstreak");
  }

  if(self.turret) {
    self.turret dawg_turret::function_609516267ed6c6b3();
  }

  self visiblesolid();
  self setCanDamage(1);

  thread function_489a303adb3c17e3();

  return anim.success;
}

function function_7163154ef40d2eab(taskid) {
  return anim.running;
}

function function_6370ac38d5ee2ad8(data) {
  self.mode = "emp";
  self notify(#"hash_6afd0377ed81ceeb");
  self notify(#"hash_3b24999c66a02ed5");

  if(isalive(self)) {
    asm::function_7256f5ba459c840b("stun_in");
  }

  if(data.reason == "hacked") {
    utility::function_32b24db3127bff40(#"hacked", #"hacked");
  } else {
    utility::function_32b24db3127bff40(#"emp", #"on");
  }

  if(self.streakinfo.bundle.empedscoreevent && data.attacker) {
    data.attacker thread utility::callsharedfunc(#"player", #"doscoreevent", self.streakinfo.bundle.empedscoreevent);
  }

  self.empdata = data;

  if(self.turret) {
    self.turret dawg_turret::function_d9ca94ef39061c53();
  }
}

function function_2fa2fb155fd9df11(fromdeath) {
  if(self.empcount > 0) {
    return;
  }

  self.mode = "attack";
  self notify(#"hash_3b24999c66a02ed5");

  if(isalive(self)) {
    asm::function_7256f5ba459c840b("stun_end");

    if(self.turret) {
      self.turret dawg_turret::function_609516267ed6c6b3();
    }
  }

  if(self.empdata.reason == "hacked") {
    utility::function_32b24db3127bff40(#"hacked", #"off");
  } else {
    utility::function_32b24db3127bff40(#"emp", #"off");
  }

  self.empdata = undefined;
}

function function_9f089068acd13af1(data) {
  thread function_f7ba99defdf16c62(data.attacker);
}

function function_115a1f5c5af2816d(portal) {
  self.turret setturrettargetlocalangles(self.angles, 0, 1);
}

function function_3f8db38ff773ac8d() {
  enemy = self.targetenemy;

  if(enemy.team == self.team) {
    return;
  }

  return enemy;
}

function function_1a1c4403f9842fea(dest) {
  if(!dest) {
    self.var_c748084b6e1c2a6f = undefined;
    self setbtgoalstationary(0);
    return false;
  }

  self.var_c748084b6e1c2a6f = dest;
  self setbtgoalpos(0, dest);
  path = self getpath(1);

  if(path[0] && function_3f99321e4f4437ac(path[0])) {
    self.var_c748084b6e1c2a6f = undefined;
    self setbtgoalstationary(0);
    return false;
  }

  return true;
}

function function_ebaaba4cbf630941() {
  function_1a1c4403f9842fea(self.origin);
}

function private function_7967b606bd03ebf0(params) {
  if(utility::ent_flag("burned")) {
    if(isDefined(params.body)) {
      params.body utility::function_32b24db3127bff40("burned", "burned_on");
      params.body thread function_fc12a24729ef4e67();
    }
  } else if(utility::ent_flag("napalm_burned")) {
    if(isDefined(params.body)) {
      params.body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      params.body thread function_a67c6606a684a2dd();
    }
  }

  thread death_explode(params);
}

function private function_fc12a24729ef4e67() {
  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("burned", "burned_off");
  }
}

function private function_a67c6606a684a2dd() {
  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
  }
}

function private death_explode(params) {
  body = params.body;
  attacker = params.eattacker;
  means_of_death = params.smeansofdeath;
  level endon(#"game_ended");
  body endon(#"hash_11f59b57b3cf7b4f");

  if(!isDefined(body)) {
    return;
  }

  var_128d0f326e6e2418 = self.var_128d0f326e6e2418;

  if(!isent(self.owner)) {
    self.owner = undefined;
  }

  if(self.owner) {
    body.owner = self.owner;
    body.team = self.owner.team;
    body setotherent(self.owner);

    if(isPlayer(self.owner)) {
      self.owner callback::remove(#"player_disconnect", &function_26c89526d5876e52);
    }
  }

  if(self.killcament) {
    self.killcament delete();
  }

  namespace_98d7cf583afd0f05::function_c9779b57c42e7d09();

  if(self.var_c4e26a8fd03fdeea || self.var_4e066f8aa40be1ae || means_of_death == "MOD_CRUSH") {
    body utility::function_32b24db3127bff40("death", "explode_instant");
  } else if(self.forceannihilate) {
    body utility::function_32b24db3127bff40("death", "explode_annihilate");
    body callback::callback("on_annihilated");
  } else {
    body enablelinkTo();
    body dawg_turret::function_6fde3b7a86fceb16(self);
    body utility::function_32b24db3127bff40("body_damage", "heavy");
    wait 1;
    body utility::function_32b24db3127bff40("burned", "burned_on");
    wait 2.5;
    body utility::function_32b24db3127bff40("burned", "burned_off");
    waitframe();
    body utility::function_32b24db3127bff40("death", "explode_on");
  }

  var_b7b609abde6844aa = body gettagorigin("tag_turret_null");
  var_b7b609abde6844aa = utility::groundpos(var_b7b609abde6844aa);
  radius = var_128d0f326e6e2418.deathexplosionradius;
  var_6a02108301e17dc = var_128d0f326e6e2418.var_4f0e23fceeabb3a;
  var_578d71b7c00fc4ba = var_128d0f326e6e2418.var_92796bc01b12c80;
  body function_5c56e2d2591ca372(var_b7b609abde6844aa, radius, var_6a02108301e17dc, var_578d71b7c00fc4ba, attacker);
  body function_30461691650a2a72(var_b7b609abde6844aa);
  wait 0.2;
  body hide();
  wait 0;
  body delete();
}

function private function_5c56e2d2591ca372(origin, radius, var_6a02108301e17dc, var_578d71b7c00fc4ba, attacker) {
  if(!attacker) {
    attacker = self.owner;
  }

  if(!isent(attacker)) {
    attacker = undefined;
  }

  self radiusdamage(origin, radius, var_6a02108301e17dc, var_578d71b7c00fc4ba, attacker);
}

function private function_30461691650a2a72(origin) {
  physicsexplosionsphere(origin, 250, 100, 1);
  earthquake(0.6, 1.5, origin, 300);
}

function private function_c1ac996bc4b45607(params) {
  if(isPlayer(params.var_2d2aab21299551f8)) {
    params.var_2d2aab21299551f8 utility::function_32b24db3127bff40("hellhoundMeleeVFX", "hit_fx");
  }
}

function function_44f4b62e38cf5f06(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir = (0, 0, 0), shitloc, timeoffset, modelindex, partname, objweapon) {
  bundle = level.streakglobals.streakbundles["dawg"];

  if(self.var_c4e26a8fd03fdeea && isDefined(einflictor) && einflictor vehicle::is_vehicle() && idamage >= 450) {
    idamage = self.health;
    self.var_4e066f8aa40be1ae = 1;
  }

  if(level.var_deb9d2b3de25799b && utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning")) {
    data = damage_utility::packdamagedata(eattacker, self, idamage, sweapon, smeansofdeath, einflictor, vpoint, vdir, modelindex, partname, undefined, idflags, undefined, shitloc);
    data.iskillstreak = 1;
    idamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](eattacker, sweapon, smeansofdeath, idamage, self.maxhealth, bundle.var_20cb8f4e47f3353e, data);
  }

  if(eattacker == self || eattacker == self.turret) {
    idamage = 0;
  }

  if(isDefined(sweapon) && sweapon.basename == "sat_remote_robot_arm_gun_mp") {
    idamage *= 2;
  }

  if(self.var_8666a991e34bea40) {
    idamage *= self.var_128d0f326e6e2418.sentrydamagemultiplier ?? 1;
    var_fae9911d4d463af8 = "hitextrahealth";
    self.var_bdc51be80cbeef82 = 1;
  } else {
    var_fae9911d4d463af8 = "hitequip";
    self.var_bdc51be80cbeef82 = undefined;
  }

  if(!mp_agent::is_friendly_damage(self, eattacker, smeansofdeath, sweapon)) {
    newhealth = self.health - idamage;
    var_1f79005287503a96 = newhealth <= 0;
    function_c0f8880408c1c565(newhealth);
    attackerplayer = isPlayer(eattacker) ? eattacker : eattacker.owner;

    if(isPlayer(attackerplayer)) {
      if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
        var_7731d58f6f82f082 = {
          #mod: smeansofdeath, #direction_vec: vdir, #point: vpoint, #objweapon: objweapon, #victim: self
        };
        attackerplayer[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]](var_fae9911d4d463af8, var_1f79005287503a96, 0, undefined, undefined, 1, undefined, undefined, undefined, var_7731d58f6f82f082, undefined, 3);
      }
    }

    if(self.streakinfo) {
      data = {
        #objweapon: sweapon, #idflags: idflags, #meansofdeath: smeansofdeath, #point: vpoint, #direction_vec: vdir, #attacker: eattacker, #damage: idamage, #victim: self
      };

      if(utility::issharedfuncdefined(#"killstreak", #"killstreakhit")) {
        [[utility::getsharedfunc(#"killstreak", #"killstreakhit")]](eattacker, sweapon, undefined, smeansofdeath, idamage, data);
      }
    }
  }

  return idamage;
}

function function_23d398915e828362(dmgstruct) {
  dmgstruct.idamage = function_44f4b62e38cf5f06(dmgstruct.einflictor, dmgstruct.eattacker, dmgstruct.idamage, dmgstruct.idflags, dmgstruct.smeansofdeath, dmgstruct.sweapon, dmgstruct.vpoint, dmgstruct.vdir, dmgstruct.shitloc, dmgstruct.timeoffset, dmgstruct.modelindex, dmgstruct.partname, dmgstruct.objweapon);
  return dmgstruct.idamage;
}

function function_c0f8880408c1c565(var_d0d96cbefa22f420) {
  bundle = level.streakglobals.streakbundles["dawg"];
  healthpercent = var_d0d96cbefa22f420 / self.maxhealth;

  if(healthpercent <= self.var_128d0f326e6e2418.heavydamagepercent) {
    utility::function_32b24db3127bff40("body_damage", "heavy");
    self.turret utility::function_32b24db3127bff40("body_damage", "heavy");
    return;
  }

  if(healthpercent <= self.var_128d0f326e6e2418.mediumdamagepercent) {
    utility::function_32b24db3127bff40("body_damage", "medium");
    self.turret utility::function_32b24db3127bff40("body_damage", "medium");
    return;
  }

  if(healthpercent <= self.var_128d0f326e6e2418.lightdamagepercent) {
    utility::function_32b24db3127bff40("body_damage", "light");
    self.turret utility::function_32b24db3127bff40("body_damage", "light");
    return;
  }

  utility::function_32b24db3127bff40("body_damage", "off");
  self.turret utility::function_32b24db3127bff40("body_damage", "off");
}

function function_3da5bc18fd85ec6b(params) {
  attacker = params.eattacker;

  if(!attacker) {
    return;
  }

  if(attacker != self.owner) {
    bundle = level.streakglobals.streakbundles["dawg"];

    if(attacker && !isPlayer(attacker) && isPlayer(attacker.owner)) {
      attacker = attacker.owner;
    }

    if(self.streakinfo) {
      if(utility::issharedfuncdefined(#"damage", #"onkillstreakkilled")) {
        self[[utility::getsharedfunc(#"damage", #"onkillstreakkilled")]]("dawg", attacker, params.sweapon, params.smeansofdeath, params.idamage, #"hash_aef0a943d796bae4", undefined);
      }
    } else {
      if(bundle.var_ef569b1163fc8188) {
        attacker thread points::doscoreevent(bundle.var_ef569b1163fc8188);
      }

      if(bundle.var_dbc89baed6f2798b) {
        foreach(player in self.var_57700436ec65d38c) {
          if(player != attacker) {
            player thread points::doscoreevent(bundle.var_dbc89baed6f2798b);
          }
        }
      }
    }
  }

  if(isPlayer(self.owner)) {
    outline::outlinedisable(self.outlineid, self);
    outline::outlinedisable(self.turret.outlineid, self.turret);
  }
}

function private function_c9660c6fd143f4bc(dawg, pos) {
  owner = dawg.owner;

  if(isDefined(owner) && distancesquared(pos, owner.origin) > self.var_128d0f326e6e2418.safeguarddistance * self.var_128d0f326e6e2418.safeguarddistance) {
    return true;
  }

  return false;
}

function private function_3dcf57d29877d660(target, var_4b2b38ad4b1a102e, clockwise) {
  if(!isDefined(target)) {
    return;
  }

  target_origin = target.origin;
  var_9edc2c801ef744f1 = self.origin - target_origin;
  var_f43464a4559d2419 = vectortoyaw(var_9edc2c801ef744f1);
  angle_offset = 60 * (clockwise ? -1 : 1);
  var_e2b7da73ffa49da9 = angleclamp180(var_f43464a4559d2419 + angle_offset);
  var_85325e6fe1ae7960 = anglesToForward((0, var_e2b7da73ffa49da9, 0));
  goal_pos = var_85325e6fe1ae7960 * var_4b2b38ad4b1a102e + target.origin;
  var_c0ef9aeed904223 = self getclosestreachablepointonnavmesh(goal_pos, 0);
  return var_c0ef9aeed904223;
}

function private function_f7cda3ee2f21f308(target_origin, min_distance, max_distance) {
  if(!isDefined(target_origin)) {
    return;
  }

  radius = sqrt(randomfloatrange(squared(min_distance / max_distance), 1)) * max_distance;
  theta = randomfloat(360);
  dir = (cos(theta), sin(theta), 0);
  pos = target_origin + dir * radius;
  var_e3c66d1e904b2b91 = radius + 40;
  projected_pos = target_origin + dir * (radius + 40);
  hit = navtrace(target_origin, projected_pos, undefined, 1);

  if(hit["fraction"] && hit["fraction"] < 1) {
    var_b3df7f88eaa626b8 = hit["fraction"] * var_e3c66d1e904b2b91;
    var_fc1d18fbc0976490 = var_b3df7f88eaa626b8 - 40;

    if(var_fc1d18fbc0976490 < min_distance) {
      return;
    }

    pos = target_origin + dir * var_fc1d18fbc0976490;
  }

  pos = self getclosestreachablepointonnavmesh(pos, 0);
  return pos;
}

function private function_91ee35cf02fa5dc(target_origin, var_4b2b38ad4b1a102e, check_owner) {
  if(!isDefined(target_origin)) {
    return;
  }

  var_ed720ccbffb6cf8e = [];
  var_9edc2c801ef744f1 = self.origin - target_origin;
  var_f43464a4559d2419 = vectortoyaw(var_9edc2c801ef744f1);
  angle_offset = 0;

  while(angle_offset < 360) {
    var_e2b7da73ffa49da9 = angleclamp180(var_f43464a4559d2419 + angle_offset);
    var_85325e6fe1ae7960 = anglesToForward((0, var_e2b7da73ffa49da9, 0));
    angle_offset += 30;
    goal_pos = target_origin + var_85325e6fe1ae7960 * var_4b2b38ad4b1a102e;
    var_c0ef9aeed904223 = self getclosestreachablepointonnavmesh(goal_pos, 0);

    if(isDefined(var_c0ef9aeed904223)) {
      if(check_owner && function_c9660c6fd143f4bc(self, var_c0ef9aeed904223)) {
        continue;
      }

      var_ed720ccbffb6cf8e[var_ed720ccbffb6cf8e.size] = var_c0ef9aeed904223;
    }

    waitframe();
  }

  var_1004aaa819b8dafe = undefined;
  var_e3eab751eefd3bd0 = -1;
  var_9c3a6e8444668cc1 = anglesToForward(self.angles);

  foreach(var_8c91fec822c6e869 in var_ed720ccbffb6cf8e) {
    var_f8812de38fec502f = vectorNormalize(var_8c91fec822c6e869 - self.origin);
    dot = vectordot(var_f8812de38fec502f, var_9c3a6e8444668cc1);

    if(dot > var_e3eab751eefd3bd0) {
      var_1004aaa819b8dafe = var_8c91fec822c6e869;
      var_e3eab751eefd3bd0 = dot;
    }
  }

  if(!isDefined(var_1004aaa819b8dafe) && var_ed720ccbffb6cf8e.size > 0) {
    var_1004aaa819b8dafe = var_ed720ccbffb6cf8e[randomint(var_ed720ccbffb6cf8e.size)];
  }

  return var_1004aaa819b8dafe;
}

function function_b088d49b49e6a92() {
  if(!isDefined(self.var_c748084b6e1c2a6f)) {
    return false;
  }

  return distance2dsquared(self.origin, self.var_c748084b6e1c2a6f) < 1225;
}

function function_58c0d015f8ec4204() {
  stoppos = self.movemode == "stop" ? undefined : function_9e69e54edba11c79();
  function_1a1c4403f9842fea(stoppos);
}

function function_9e69e54edba11c79() {
  path = self getpath(1);

  if(!path[0]) {
    return;
  }

  var_bb21302f10abf2fa = 0;

  if(self.var_7ebcfe2aa6620601 == "walk") {
    var_bb21302f10abf2fa = self.var_128d0f326e6e2418.var_9b3284ea6048afbf;
  } else if(self.var_7ebcfe2aa6620601 == "run") {
    var_bb21302f10abf2fa = self.var_128d0f326e6e2418.var_19f4686943d1e143;
  }

  nextnode = path[0];
  stopnode = self.origin + vectorNormalize(nextnode - self.origin) * var_bb21302f10abf2fa;
  return distancesquared(stopnode, self.origin) > distancesquared(nextnode, self.origin) ? nextnode : stopnode;
}

function private function_5c4937bd24219170() {
  return self.var_1a552427a41b538d && gettime() < self.var_1a552427a41b538d;
}

function private function_88942fc3a30e11f8() {
  if(!self.turret || !function_3f8db38ff773ac8d()) {
    return false;
  }

  if(!self.var_6b4d17f041d5c0b9 && !self.turret.visibletarget) {
    return false;
  }

  return distance2dsquared(self.owner.origin ?? self.spawnorigin, function_3f8db38ff773ac8d().origin) < squared(self.var_128d0f326e6e2418.var_43320c63df966406);
}

function private function_96bab656587a4cc7() {
  if(!function_3f8db38ff773ac8d()) {
    return false;
  }

  enemy = function_3f8db38ff773ac8d();
  enemypos = getclosestpointonnavmesh(enemy.origin, undefined, undefined, undefined, 0, 0, 1);

  if(!enemypos || distance2dsquared(enemypos, enemy.origin) > 10000) {
    return false;
  }

  var_7636a410ce02cae5 = self getclosestreachablepointonnavmesh(enemypos, 0);

  if(!var_7636a410ce02cae5 || distance2dsquared(var_7636a410ce02cae5, enemypos) > 20 || abs(enemypos[2] - var_7636a410ce02cae5[2]) > 50) {
    return false;
  }

  return true;
}

function private function_77d213cd96d58d54() {
  return self.var_128d0f326e6e2418.var_d8701b0053b5ba17 && function_3f8db38ff773ac8d() && self.var_6fe2a77127e33b06;
}

function private function_8dc0a25371774c48() {
  return istrue(self.var_efc101ac6633e69b);
}

function function_8f769ad7e90f97e2(var_3e36776f52c72cf) {
  self.var_efc101ac6633e69b = 1;
  self.var_5450284b654f895f = var_3e36776f52c72cf;
  self.var_a8b2e78bad2fcb6c = 0;
}

function function_84351a39df49afaa() {
  self clearbtgoal(3);
  self.var_a8b2e78bad2fcb6c = 0;
  self.var_efc101ac6633e69b = 0;
}

function private function_3eee9b1d5aa6a905() {
  return self.turret && self.turret dawg_turret::function_f1026959cc5e668e();
}

function private function_4ee841b285ea6ce(enemy) {
  var_754f0ffedcfe57c0 = distance2dsquared(self.origin, enemy.origin);
  var_2cd76410b0a08569 = var_754f0ffedcfe57c0 < squared(self.var_128d0f326e6e2418.var_5cd29d1a3002d4d1) && (!self.var_28285874a9370c89 || var_754f0ffedcfe57c0 < 10000 || self cansee(enemy));
  return var_2cd76410b0a08569;
}

function private function_ce0ead9229477cd2() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self function_fa32376aaa88a7a2(self.origin, self.var_128d0f326e6e2418.safeguarddistance);
    wait 5;
  }
}

function private function_78398226173c5e6() {
  level endon(#"game_ended");
  self endon(#"death");
  ChaseEnemy = undefined;
  hasspottedenemy = 0;
  self.var_f3bbba708665714d = undefined;

  while(true) {
    if(self.turret.visibletarget) {
      hasspottedenemy = 1;
    } else if(hasspottedenemy && !self.turret.visibletarget) {
      hasspottedenemy = 0;

      if(!ChaseEnemy) {
        ChaseEnemy = function_3f8db38ff773ac8d();
        self.var_f3bbba708665714d = gettime();
      }
    }

    if(ChaseEnemy && (!isalive(ChaseEnemy) || ChaseEnemy != function_3f8db38ff773ac8d() || self.mode != "attack")) {
      ChaseEnemy = undefined;
      self.var_f3bbba708665714d = undefined;
    }

    waitframe();
  }
}

function private function_e737fc27e60d11d8() {
  level endon(#"game_ended");
  self endon(#"death");
  self.targetenemy = undefined;
  self.var_6b4d17f041d5c0b9 = 0;

  while(true) {
    if(self.turret.var_b508c7d8b689b9bf) {
      self.targetenemy = undefined;
      wait 0.25;
      continue;
    }

    if(getdvarint(@ "hash_2bca332367faa5f8", 0) == 1 && self.var_24700fd10a27b994) {
      self.targetenemy = self.var_24700fd10a27b994;
    } else if(self.turret.force_target) {
      self.targetenemy = self.turret.force_target;
    } else if(isalive(self.turret.visibletarget) && self.turret dawg_turret::function_3d898a6e6245584()) {
      self.targetenemy = self.turret getturrettargetEnt(0);
    } else {
      self.targetenemy = self.enemy;
    }

    self.var_6b4d17f041d5c0b9 = self.var_128d0f326e6e2418.var_740595c527c98af9 || function_96bab656587a4cc7();
    wait 0.25;
  }
}

function private function_b75457573b23705b() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_7ebcfe2aa6620601 = "";

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_6080ba62e2bc0f6b", 0) == 1) {
      var_ef86f4ab9391d804 = "walk";
    } else if(getdvarint(@ "hash_6080ba62e2bc0f6b", 0) == 2) {
      var_ef86f4ab9391d804 = "run";
    } else if(getdvarint(@ "hash_6080ba62e2bc0f6b", 0) == 3) {
      var_ef86f4ab9391d804 = "sprint";
    } else if(self.var_f3bbba708665714d && self.var_f3bbba708665714d + self.var_128d0f326e6e2418.var_37b6a8d35d3d759c * 1000 < gettime()) {
      var_ef86f4ab9391d804 = "sprint";
    } else if(self.var_f3bbba708665714d && self.var_f3bbba708665714d + self.var_128d0f326e6e2418.var_4ee4e69b41e4cbed * 1000 < gettime()) {
      var_ef86f4ab9391d804 = "run";
    } else if(self.turret.visibletarget || self.var_6fe2a77127e33b06) {
      var_ef86f4ab9391d804 = "walk";
    } else if(function_3f8db38ff773ac8d() && distance2dsquared(function_3f8db38ff773ac8d().origin, self.origin) < squared(self.var_128d0f326e6e2418.var_9bd0d58bd640e038)) {
      var_ef86f4ab9391d804 = "walk";
    } else {
      var_ef86f4ab9391d804 = "run";
    }

    if(self.var_7ebcfe2aa6620601 != var_ef86f4ab9391d804) {
      namespace_aafbaa6bf95d91a9::function_a8ce00e0448cb6f0(var_ef86f4ab9391d804);
      self.var_7ebcfe2aa6620601 = var_ef86f4ab9391d804;
      wait self.var_128d0f326e6e2418.var_2b1ee04f8778d95d;
    }
  }
}

function private function_da3f73cd3e6aca18() {
  self endon(#"death");
  level endon(#"game_ended");

  if(!self.var_128d0f326e6e2418.var_d8701b0053b5ba17) {
    return;
  }

  var_402ce03852cc83a4 = undefined;
  var_6a91db3bd027047 = undefined;

  while(true) {
    enemy = function_3f8db38ff773ac8d();

    if(function_423bf4b43e52bf93(enemy)) {
      if(enemy != var_402ce03852cc83a4) {
        var_6a91db3bd027047 = gettime();
        var_402ce03852cc83a4 = enemy;
      }

      if(var_6a91db3bd027047 && gettime() - var_6a91db3bd027047 > self.var_128d0f326e6e2418.retreatdelay * 1000) {
        self.var_6fe2a77127e33b06 = 1;
      }
    } else if(function_77d213cd96d58d54() && self.var_c748084b6e1c2a6f && distance2dsquared(self.origin, enemy.origin) >= squared(self.var_128d0f326e6e2418.var_780d2bdaaffc4435)) {} else if(!function_77d213cd96d58d54() || !self.turret.visibletarget || distance2dsquared(self.origin, enemy.origin) >= squared(self.var_128d0f326e6e2418.var_30b8c7eebcf14266)) {
      var_402ce03852cc83a4 = undefined;
      var_6a91db3bd027047 = undefined;
      self.var_6fe2a77127e33b06 = undefined;
    }

    waitframe();
  }
}

function private function_3f99321e4f4437ac(target) {
  radius = self.var_128d0f326e6e2418.var_6810258f39627f4c;
  distance = self.var_128d0f326e6e2418.var_8282943b13eb8c62;

  if(radius <= 0 || distance <= 0) {
    return 0;
  }

  centroid = self getcentroid();
  target += centroid - self.origin;
  dir = vectorNormalize(target - centroid);
  startpos = centroid + dir * radius;
  endpos = centroid + dir * distance;
  contents = trace::create_vehicle_contents();
  ignorelist = [self.turret];
  hit = physics_spherecast(startpos, endpos, radius, contents, ignorelist, "physicsquery_any");
  return hit;
}

function private function_423bf4b43e52bf93(enemy) {
  if(!enemy) {
    return false;
  }

  if(isPlayer(enemy) && enemy isvehicleactive()) {
    return false;
  }

  return distance2dsquared(self.origin, enemy.origin) < squared(self.var_128d0f326e6e2418.var_914fa1dc7b9b80d2);
}

function private function_26c89526d5876e52(params) {
  if(self.dawg) {
    function_f98e1e6151761c09();
  }
}

function private function_7ceec3b4fb6cc99f() {
  self endon(#"death");
  level endon(#"game_ended");

  while(self.team === self.owner.team) {
    waitframe();
  }

  function_f98e1e6151761c09();
}

function private function_71123d80c0fb4820(duration) {
  self endon(#"death");
  level endon(#"game_ended");
  waitframe();
  self.lifetimeendtime = int(duration * 1000 + gettime());

  while(self.mode == "inactive") {
    waitframe();
  }

  wait duration;

  while(getdvarint(@ "hash_cc97bf9badc35748", 0) == 1) {
    waitframe();
  }

  function_f98e1e6151761c09();
}

function function_f98e1e6151761c09() {
  thread function_f7ba99defdf16c62();
}

function private function_f7ba99defdf16c62(attacker, instantdeath) {
  self endon(#"death");
  level endon(#"game_ended");

  if(self.mode == "inactive") {
    function_c0f8880408c1c565(0);
    instantdeath = 1;
  }

  while(self.crate.physicsactivated) {
    waitframe();
  }

  if(self.crate) {
    self.crate.dawg = undefined;
  }

  ai::function_f4bf821b19c5ec24();

  if(isDefined(self.var_79a425f0360d5a18)) {
    self.var_79a425f0360d5a18 delete();
  }

  if(instantdeath) {
    self kill(self.origin, attacker, undefined, "MOD_CRUSH");
    return;
  }

  self kill(self.origin, attacker);
}

function function_5a26b0e63b76ad76() {
  self notify(#"hash_15518f2b141dd1b7");
  self endon(#"hash_15518f2b141dd1b7");
  self endon(#"death");
  level endon(#"game_ended");
  self endon(#"hash_113a58c527121a17");
  hintpos = self gettagorigin("tag_ammunition_box");
  hintstring = &"killstreaks_hints/dawg_resupply";
  usedist = self.var_128d0f326e6e2418.var_15f6b248965d668;
  usefov = self.var_128d0f326e6e2418.var_171512efeee817a2;

  if(!self.var_79a425f0360d5a18) {
    self.var_79a425f0360d5a18 = gameobjects::createhintobject(hintpos, undefined, undefined, hintstring, undefined, undefined, "hide", usedist, usefov, usedist, usefov);
    self.var_79a425f0360d5a18 linkTo(self, "tag_ammunition_box", (0, 0, 0), (0, 0, 0));
    thread utility::delete_on_death(self.var_79a425f0360d5a18);
  }

  if(!self.var_3743c28ef9851ee1) {
    self.var_3743c28ef9851ee1 = [];
  }

  thread function_bb7473d03011438c();

  while(true) {
    self.var_79a425f0360d5a18 waittill(#"trigger", player);
    thread function_2827c71696489c86(player);
    waitframe();
  }
}

function private function_bb7473d03011438c() {
  self notify(#"hash_99d505384f64e10f");
  self endon(#"hash_99d505384f64e10f");
  self endon(#"death");
  level endon(#"game_ended");
  self endon(#"hash_113a58c527121a17");

  foreach(player in teams::getenemyplayers(self.team)) {
    self.var_79a425f0360d5a18 disableplayeruse(player);
  }

  while(true) {
    foreach(var_4c964ebd77b57b7b in self.var_3743c28ef9851ee1) {
      if(!isPlayer(var_4c964ebd77b57b7b["player"])) {
        continue;
      }

      if(var_4c964ebd77b57b7b["player"].deaths == var_4c964ebd77b57b7b["deaths"]) {
        self.var_79a425f0360d5a18 disableplayeruse(var_4c964ebd77b57b7b["player"]);
        continue;
      }

      self.var_79a425f0360d5a18 enableplayeruse(var_4c964ebd77b57b7b["player"]);
    }

    waitframe();
  }
}

function private function_2827c71696489c86(opener) {
  self endon(#"death");
  level endon(#"game_ended");
  self endon(#"hash_113a58c527121a17");
  var_4c964ebd77b57b7b = [];
  var_4c964ebd77b57b7b["player"] = opener;
  var_4c964ebd77b57b7b["deaths"] = opener.deaths;
  self.var_3743c28ef9851ee1[opener getentitynumber()] = var_4c964ebd77b57b7b;

  if(self.streakinfo) {
    self.streakinfo.RESTOCKS++;
  }

  opener support_box::refillplayer(opener, 0);

  if(isPlayer(self.owner) && opener != self.owner) {
    self.owner thread points::doscoreevent(#"hash_8d2fe8950c14566");
  }

  if(self.var_d2c86a9407021bc7) {
    utility::function_32b24db3127bff40("resupply", "interact");
    return;
  }

  self.var_d2c86a9407021bc7 = 1;
  utility::function_32b24db3127bff40("assault_pack", "open");
  self function_68f2f6fd8a4ffcae(0, 1);
}

function function_ff47adf878fb519d() {
  self notify(#"hash_113a58c527121a17");
  self endon(#"death");
  level endon(#"game_ended");

  if(self.var_79a425f0360d5a18) {
    self.var_79a425f0360d5a18 delete();
    self.var_79a425f0360d5a18 = undefined;
  }

  if(self.var_d2c86a9407021bc7) {
    self.var_d2c86a9407021bc7 = 0;
    utility::function_32b24db3127bff40("assault_pack", "close");
    self function_68f2f6fd8a4ffcae(0, 3);
    wait 1;

    if(!self.var_d2c86a9407021bc7) {
      self function_68f2f6fd8a4ffcae(0, 0);
    }
  }
}

function private function_2bcde3227166f85c() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x30>", "<dev string:x3e>", &function_2f80f29142a4b197);
  devgui::function_cd4e263c1f3018ae("<dev string:x51>", "<dev string:x69>", &function_41cb805117f8379f);
  devgui::function_cd4e263c1f3018ae("<dev string:x81>", "<dev string:x97>", &function_bd9419b35d49f31b);
  devgui::function_cd4e263c1f3018ae("<dev string:xaa>", "<dev string:xc0>", &function_bd9419b35d49f31b);
  devgui::function_cd4e263c1f3018ae("<dev string:xd3>", "<dev string:xe8>", &function_bd9419b35d49f31b);
  devgui::function_cd4e263c1f3018ae("<dev string:xfb>", "<dev string:x113>", &function_bd9419b35d49f31b);
  devgui::function_cd4e263c1f3018ae("<dev string:x126>", "<dev string:x140>", &function_dc344e54b0187bd9);
  devgui::function_cd4e263c1f3018ae("<dev string:x152>", "<dev string:x16f>", &function_dc344e54b0187bd9);
  devgui::function_cd4e263c1f3018ae("<dev string:x181>", "<dev string:x19f>", &function_dc344e54b0187bd9);
  devgui::function_cd4e263c1f3018ae("<dev string:x1b1>", "<dev string:x1cd>", &function_dc344e54b0187bd9);
  devgui::function_cd4e263c1f3018ae("<dev string:x1df>", "<dev string:x1f5>", &function_208725a60b520fb);
  devgui::function_cd4e263c1f3018ae("<dev string:x210>", "<dev string:x225>", &function_208725a60b520fb);
  devgui::function_cd4e263c1f3018ae("<dev string:x240>", "<dev string:x254>", &function_208725a60b520fb);
  devgui::function_cd4e263c1f3018ae("<dev string:x26f>", "<dev string:x28f>", &function_bb1e7c52c604a1fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x2a8>", "<dev string:x2cb>", &function_bb1e7c52c604a1fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e4>", "<dev string:x309>", &function_bb1e7c52c604a1fd);
  devgui::function_cd4e263c1f3018ae("<dev string:x322>", "<dev string:x333>", &function_b4711e68bb98fb6a);
  devgui::function_cd4e263c1f3018ae("<dev string:x345>", "<dev string:x359>", &function_b4711e68bb98fb6a);
  devgui::function_eaac4ba4b3caf621("<dev string:x36b>", @ "hash_5db66820fb05e65");
  devgui::function_eaac4ba4b3caf621("<dev string:x37f>", @ "hash_84cdc81175d56f82");
  devgui::function_cd4e263c1f3018ae("<dev string:x394>", "<dev string:x3af>", &function_3303cb8bf82cb9dc);
  devgui::function_eaac4ba4b3caf621("<dev string:x3cf>", @ "hash_cc97bf9badc35748");
  devgui::function_eaac4ba4b3caf621("<dev string:x3e4>", @ "hash_5322ee74d240eeb6");
  devgui::function_eaac4ba4b3caf621("<dev string:x3f8>", @ "hash_1ae638cab9d29912");
  devgui::function_eaac4ba4b3caf621("<dev string:x408>", @ "hash_fd52b770bfc79d5d");
  devgui::function_eaac4ba4b3caf621("<dev string:x41a>", @ "hash_354af68d1313857f");
  devgui::function_eaac4ba4b3caf621("<dev string:x432>", @ "hash_74ddabe695e8478");
  devgui::function_77df7fe7dd273e10();
}

function private function_2f80f29142a4b197(params) {
  player = level.players[0];
  ai_array = getaiarray(player.team);

  foreach(ai in ai_array) {
    if(!isalive(ai) || isDefined(ai.subclass) && !issubstr(ai.subclass, "<dev string:x447>")) {
      continue;
    }

    if(player.team == "<dev string:x44c>") {
      ai.team = "<dev string:x451>";
      continue;
    }

    ai.team = "<dev string:x44c>";
  }
}

function private function_bd9419b35d49f31b(params) {
  setDvar(@ "hash_6080ba62e2bc0f6b", params[0]);
}

function private function_208725a60b520fb(params) {
  setDvar(@ "hash_d4ff542145583a4b", params[0]);
}

function private function_dc344e54b0187bd9(params) {
  foreach(dawg in level.var_5e6217ef7ffd4108) {
    if(!isagent(dawg)) {
      continue;
    }

    switch (params[0]) {
      case #"hash_31100fbc01bd387c":
        newhealth = dawg.maxhealth * dawg.var_128d0f326e6e2418.lightdamagepercent;
        break;
      case #"hash_311012bc01bd3d35":
        newhealth = dawg.maxhealth * dawg.var_128d0f326e6e2418.mediumdamagepercent;
        break;
      case #"hash_311011bc01bd3ba2":
        newhealth = dawg.maxhealth * dawg.var_128d0f326e6e2418.heavydamagepercent;
        break;
      default:
        newhealth = dawg.maxhealth;
        break;
    }

    dawg.health = int(newhealth);
    dawg function_c0f8880408c1c565(dawg.health);
  }
}

function private function_41cb805117f8379f(params) {
  if(getdvarint(@ "hash_6c929b8ae922688f", 0) == 0) {
    setDvar(@ "hash_6c929b8ae922688f", 1);

    foreach(dawg in level.var_5e6217ef7ffd4108) {
      if(!isagent(dawg)) {
        continue;
      }

      dawg.owner thread dawg_mp::function_3e86a2718218face(dawg);
    }
  }
}

function private function_d61f5ca688d8bda8() {
  if(getdvarint(@ "hash_5db66820fb05e65", 0) == 1) {
    function_958e911f638aad06();
  }

  if(getdvarint(@ "hash_84cdc81175d56f82", 0) == 1) {
    function_91b6ba94bd9a58db();
  }
}

function private function_958e911f638aad06() {
  pathpoints = self getpath(1);
  pathcolor = (1, 0, 0);

  if(pathpoints.size > 0) {
    line(self.origin, pathpoints[0], pathcolor, 1, 0, 1);
    sphere(pathpoints[0], 5, pathcolor, 0, 1);
  } else if(self.var_c748084b6e1c2a6f) {
    sphere(self.var_c748084b6e1c2a6f, 5, pathcolor, 0, 1);
  }

  for(index = 1; index < pathpoints.size; index++) {
    line(pathpoints[index - 1], pathpoints[index], pathcolor, 1, 0, 1);
    sphere(pathpoints[index], 5, pathcolor, 0, 1);
  }
}

function private function_91b6ba94bd9a58db() {
  enemy = function_3f8db38ff773ac8d();

  if(enemy) {
    if(self.var_6b4d17f041d5c0b9) {
      sphere(enemy getcentroid(), 40, (0, 1, 0), 0, 1);
      return;
    }

    sphere(enemy getcentroid(), 40, (1, 0.25, 0), 0, 1);
  }
}

function private function_3303cb8bf82cb9dc(params) {
  if(getdvarint(@ "hash_2bca332367faa5f8", 0) == 0) {
    setDvar(@ "hash_2bca332367faa5f8", 1);
  } else {
    setDvar(@ "hash_2bca332367faa5f8", 0);
  }

  foreach(dawg in level.var_5e6217ef7ffd4108) {
    dawg thread function_489a303adb3c17e3();
  }
}

function private function_489a303adb3c17e3() {
  if(!isPlayer(self.owner)) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");

  while(getdvarint(@ "hash_2bca332367faa5f8", 0) == 1) {
    self.owner waittill(#"weapon_fired");

    if(getdvarint(@ "hash_2bca332367faa5f8", 0) == 1) {
      startpos = self.owner getEye();
      endpos = self.owner player_utility::getplayerlookatpos(self.owner);
      contents = trace::create_character_contents();
      ignorelist = [];
      hit = physics_raycast(startpos, endpos, contents, ignorelist, 0, "<dev string:x45e>");
      ent = hit[0]["<dev string:x473>"];

      if(isPlayer(ent)) {
        self.var_24700fd10a27b994 = ent;
        self.var_819553d091947617 = undefined;
        continue;
      }

      self.var_24700fd10a27b994 = undefined;
      self.var_819553d091947617 = endpos;
    }
  }
}

function private function_b4711e68bb98fb6a(params) {
  foreach(dawg in level.var_5e6217ef7ffd4108) {
    dawg ai::function_f4bf821b19c5ec24();

    if(params[0] == "<dev string:x47a>") {
      dawg kill(dawg.origin);
      continue;
    }

    if(params[0] == "<dev string:x458>") {
      dawg kill(dawg.origin, undefined, undefined, "<dev string:x47c>");
    }
  }
}

function private function_bb1e7c52c604a1fd(params) {
  foreach(dawg in level.var_5e6217ef7ffd4108) {
    dawg._blackboard.var_224d529c5512a171 = 0;
    dawg.var_df03542cdd7c5f0b = 0;
    dawg.var_2726e44ca10e0a06 = 0;
    dawg.var_341e9d7ba3a43621 = 0;
    dawg.var_89c52e4956afcca7 = 0;
    dawg.var_6d6b37b571f9093d = 0;

    if(params[0] == "<dev string:x458>") {
      dawg._blackboard.var_224d529c5512a171 = 1;
      continue;
    }

    if(params[0] == "<dev string:x45a>") {
      dawg.var_df03542cdd7c5f0b = 1;
      dawg.var_2726e44ca10e0a06 = 1;
      dawg.var_341e9d7ba3a43621 = 60;
      dawg.var_89c52e4956afcca7 = 0.2;
      dawg.var_6d6b37b571f9093d = 0;
    }
  }
}

function function_cf1744a0fe86c812() {
  prefab_brushmodel = getEnt("dawg_sentry_col", #targetname);

  if(!isDefined(prefab_brushmodel)) {
    return 0;
  }

  if(isDefined(self.var_b566b2d61a12539d)) {
    self.var_b566b2d61a12539d delete();
  }

  var_b566b2d61a12539d = spawn("script_model", self.origin);
  var_b566b2d61a12539d dontinterpolate();
  var_b566b2d61a12539d.angles = self.angles;
  var_b566b2d61a12539d clonebrushmodeltoscriptmodel(prefab_brushmodel);
  var_b566b2d61a12539d linkTo(self);
  self.var_b566b2d61a12539d = var_b566b2d61a12539d;
  thread utility::delete_on_death(var_b566b2d61a12539d);
}

function function_327d941fe1414e90() {
  if(!isDefined(self.trophycharges)) {
    self.trophycharges = 4;
  }

  if(!self.var_a09a369201eaecdc) {
    self.var_a09a369201eaecdc = spawn("script_model", self.origin);
    self.var_a09a369201eaecdc.killcament = self.killcament;
    self.var_a09a369201eaecdc.owner = self.owner;
    self.var_a09a369201eaecdc.team = self.team;
    self.var_a09a369201eaecdc setotherent(self.owner);
    self.var_a09a369201eaecdc setentityowner(self.owner);
    bundle = level.streakglobals.streakbundles["dawg"];
    self.var_a09a369201eaecdc setModel(bundle.var_2611279e66c6ff80);
    thread utility::delete_on_death(self.var_a09a369201eaecdc);
  }

  thread function_d41f54e81cb88b3();
  thread trophy_system::trophy_watchprotection(self.var_128d0f326e6e2418.trophyoffset, self.var_128d0f326e6e2418.trophyradius, &function_8b8b09562056490f, &function_ce522c0b5fb78aad);
}

function private function_8b8b09562056490f() {
  return self.mode == "sentry" && self.trophycharges > 0;
}

function private function_ce522c0b5fb78aad(trophytarget) {
  function_23cb4e7a4ef9a4f5(trophytarget);
  self.trophycharges--;
}

function function_23cb4e7a4ef9a4f5(trophytarget) {
  trophytarget setCanDamage(0);
  trophytarget stopsounds(0);
  self.owner damagefeedback::updatedamagefeedback("hitdawgtrophysystem", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 2);
  self.owner thread points::function_f8a0deb1a12da52e(#"dawg_trophy_defense", undefined, self.streakinfo.bundle.lootid);
  function_fab90126fd08d11a(trophytarget);

  if(!trophytarget equipment_mp::ondestroyedbytrophy()) {
    trophytarget delete();
  }
}

function function_fab90126fd08d11a(trophytarget) {
  self.var_a09a369201eaecdc dontinterpolate();
  self.var_a09a369201eaecdc.origin = vectorlerp(trophytarget.origin, self.origin, 0.2);
  self.var_a09a369201eaecdc.angles = combineangles(vectortoangles(self.origin - self.var_a09a369201eaecdc.origin), (-90, 0, 0));
  self.var_a09a369201eaecdc setscriptablepartstate("explode1", "activeDirectional", 0);
}

function private function_d41f54e81cb88b3() {
  self notify(#"hash_23a1038b6f163df8");
  self endon(#"hash_23a1038b6f163df8");
  level endon(#"game_ended");
  self endon(#"death");
  turret = self.turret;
  turret setscriptablepartstate("trophy", "open");
  wait 1;

  if(self.mode == "sentry") {
    turret setscriptablepartstate("trophy", "loop");
    self waittill(#"hash_3b24999c66a02ed5");
  }

  turret setscriptablepartstate("trophy", "close");
  wait 1;
  turret setscriptablepartstate("trophy", "off");
}

function private function_6ee09551739ee12f() {
  goalvol = self getgoalvolume();
  enemy = function_3f8db38ff773ac8d();

  if(isDefined(goalvol) && isalive(enemy)) {
    if(self.var_70cc78291066166 && self.turret dawg_turret::function_cbd07507a6ea7c13(enemy)) {
      function_1a1c4403f9842fea();
      return true;
    }

    if(!(gettime() < self.var_fa6c7215c74e59a0)) {
      self.var_fa6c7215c74e59a0 = gettime() + 350;
      var_f4315140528c4472 = enemy getEye();
      pos = findclosestlospointwithinvolume(goalvol, var_f4315140528c4472, var_f4315140528c4472);

      if(!isDefined(pos)) {
        pos = findclosestnonlospointwithinvolume(goalvol, var_f4315140528c4472, var_f4315140528c4472);
      }

      if(!pos || !function_1a1c4403f9842fea(pos)) {
        self function_dd3b2de3b28ea995(0, goalvol);
        self.var_c748084b6e1c2a6f = pos;
      }
    }

    return true;
  }

  return false;
}

function function_be8f466b087210a0(origin) {
  self.var_f9f0278fa61d5351 = origin;
}

function function_5c0b70f358c5637f() {
  self.var_f9f0278fa61d5351 = undefined;
}

function private function_4b8430fe0e9439bc() {
  return self.var_f9f0278fa61d5351;
}

function function_3d857c5bce8959be() {
  var_a12545833718aa9a = self getsafeguardent();

  if(var_a12545833718aa9a) {
    return var_a12545833718aa9a.origin;
  }

  if(function_4b8430fe0e9439bc()) {
    return function_4b8430fe0e9439bc();
  }

  if(self.spawnorigin) {
    return self.spawnorigin;
  }

  return self.origin;
}

function function_a0fcf66315432512() {
  bundle = level.streakglobals.streakbundles["dawg"];
  createthreatbiasgroup("dawg");

  if(bundle.var_5fc6fd0988afc650) {
    setthreatbias("dawg", "dawg", -2147483648);
  }

  if(bundle.var_a763d8622544acfd) {
    createthreatbiasgroup("remote_robot");
    setthreatbias("remote_robot", "dawg", -2147483648);
  }

  if(bundle.var_21cb6647111c8d0d) {
    createthreatbiasgroup("Lethal_Static");
    setthreatbias("Lethal_Static", "dawg", -2147483648);
  }

  if(bundle.var_622c5037520df09e) {
    createthreatbiasgroup("Tactical_Static");
    setthreatbias("Tactical_Static", "dawg", -2147483648);
  }
}

function private function_7271a02f20893a23() {
  self endon(#"death");
  waitframe();
  killcament = spawn("script_model", self.origin);
  killcament setModel("tag_origin");
  killcament namespace_9d8e359c3b1041e5::setscriptmoverkillcamsharedfunc("turret");
  self.turret.killcament = killcament;
  thread utility::delete_on_death(killcament);

  if(self.var_128d0f326e6e2418.var_dfe7fdfcf02dc1d6) {
    thread function_270e3f2f032d8745(killcament);
    return;
  }

  offset = (self.var_128d0f326e6e2418.var_1a367fe0892d6a98, self.var_128d0f326e6e2418.var_444207ac52627edb, self.var_128d0f326e6e2418.killcamzoffset);
  killcament linkTo(self, "tag_origin", offset, (self.var_128d0f326e6e2418.var_d547546c85764112, 0, 0));
}

function private function_270e3f2f032d8745(killcament) {
  self endon(#"death");

  while(true) {
    if(!isDefined(self.turret)) {
      break;
    } else if(self.turret.visibletarget) {
      dirvector = self.turret.visibletarget getcentroid() - killcament.origin;
      targetangles = vectortoangles(dirvector);
      targetangles = angleclamp180(targetangles);
      targetangles = (clamp(targetangles[0], -45, 45), targetangles[1], 0);
      killcament rotateTo(targetangles, self.var_128d0f326e6e2418.var_b472360d59079b8f);
    } else {
      targetangles = (self.var_128d0f326e6e2418.var_d547546c85764112, self.turret getturretworldangles(0)[1], 0);
      killcament rotateTo(targetangles, self.var_128d0f326e6e2418.var_3a4de92ddc2afda0);
    }

    zoffset = self.var_8666a991e34bea40 ? self.var_128d0f326e6e2418.var_939d25a776b6ec8e : self.var_128d0f326e6e2418.killcamzoffset;
    killcamoffset = (self.var_128d0f326e6e2418.var_1a367fe0892d6a98, self.var_128d0f326e6e2418.var_444207ac52627edb, zoffset);
    targetorigin = self.origin + rotatevector(killcamoffset, targetangles);
    killcament moveTo(targetorigin, self.var_128d0f326e6e2418.var_1277db0437d1b782);
    waitframe();
  }
}