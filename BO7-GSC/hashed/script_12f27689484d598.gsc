/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12f27689484d598.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_2d7afcaab397c334;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_5560f3066718e34c;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\hostmigration;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace namespace_bd369e5c649bd92b;

function private autoexec function_6f63b22a31b0140f() {
  level callback::add("init_grenade", &init);
}

function init(params) {
  weapons::registerusedcallback("super_combat_link", &used);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");
  var_150e76ca567f8c26 = bundle.var_4c58474cb52c5ee8 ?? 100;
  var_1881547f29bb8cf8 = max(bundle.var_88ec14ff3115a94d ?? 100, var_150e76ca567f8c26);
  level.var_64f11627e2d5dc7d = var_150e76ca567f8c26;
  level.var_b5ce9dd7bbb6b612 = var_1881547f29bb8cf8;
  utility::registersharedfunc(#"combat_link", #"hack", &hack);
  level callback::add(#"hash_244314ef9125e636", &playerkilled);
  level callback::add(#"on_ai_killed", &playerkilled);
}

function used(grenade) {
  grenade endon(#"death");
  self endon(#"disconnect");
  grenade.superref = "super_combat_link";
  grenade.bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");
  grenade setscriptablepartstate(#"visibility", #"show", 0);
  grenade setotherent(self);
  grenade setnodeploy(1);
  grenade.issuper = isDefined(self.super) && self.super.staticdata.ref == "super_combat_link";
  grenade.superid = level.superglobals.staticsuperdata["super_combat_link"].id;
  var_94307bf62370a4ee = grenade.bundle.var_607bf1c2901db31d ?? 0.1;
  health = grenade.bundle.maxhealth ?? 50;
  grenade.var_5fc9f9bcb532c207 = [];

  foreach(index, var_5fc9f9bcb532c207 in grenade.bundle.var_ed9dff87ad932997) {
    grenade.var_5fc9f9bcb532c207[index] = var_5fc9f9bcb532c207.assetref;
  }

  grenade.var_ef105a25445c6b40 = [];
  grenade.var_71ad810529949096 = [];
  grenade emp_debuff::set_apply_emp_callback(&empapplycallback);
  emp_debuff::add_emp_ent(grenade);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &empapplycallback;
  }

  utility::callsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672", grenade, &function_f2fdd019aa1d97a6, &function_655bd8caffa5d850);
  namespace_9d8e359c3b1041e5::onequipmentplantedsharedfunc(grenade, "super_combat_link", &function_2591addd453cc91d, 1);
  thread namespace_9d8e359c3b1041e5::monitordisownedequipmentsharedfunc(self, grenade);
  grenade.headiconid = entityheadicons::setheadicon_fieldupgrade(grenade);

  if(!function_74b6e2ef5d892fe5()) {
    grenade.empremovecallback = &empremovecallback;

    if(level.killstreak_emp_initialized) {
      grenade.ksempclearcallback = &empremovecallback;
    }
  }

  if(grenade.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = grenade.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = grenade.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = grenade.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    grenade thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, grenade.team);
  }

  damagefeedback = "hitequip";
  grenade thread weapons::function_6f087ec2ebe4f6a4(&function_3f9c5c45dbce4ea6);
  grenade thread damage::monitordamage(health, damagefeedback, &function_2591addd453cc91d, &function_6777f2e3f84e34f0);
  grenade thread DEPLOY(var_94307bf62370a4ee);
  grenade thread equipment_mp::function_81b73085ebfc1bd(&function_3d71cf188e9de252);
}

function function_3d71cf188e9de252() {
  thread function_3f9c5c45dbce4ea6();
}

function DEPLOY(var_94307bf62370a4ee) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"emp_disable");
  self waittill(#"missile_stuck", stuckto);

  if(outofbounds::istouchingoobtrigger()) {
    thread function_3f9c5c45dbce4ea6();
  }

  if(isent(stuckto) && stuckto ismovingplatform()) {
    self linkTo(stuckto);
  }

  wait var_94307bf62370a4ee;

  if(!self.var_7568cab78e4268cc) {
    self setscriptablepartstate(#"active", #"active", 0);
  }

  if(!isDefined(level.var_80c6e313f9c36e80)) {
    level.var_80c6e313f9c36e80 = [];
  }

  level.var_80c6e313f9c36e80[level.var_80c6e313f9c36e80.size] = self;

  if(!isDefined(self.owner.var_baf79d3142befc88)) {
    self.owner.var_baf79d3142befc88 = [];
  }

  self.owner.var_baf79d3142befc88[self.owner.var_baf79d3142befc88.size] = self;
  thread function_9cf41ffb771297ed();
  function_ad3e0e075559103();
  function_b98aaf47929af30f();
  utility::function_969f9f5596dba07a(self, &function_3f9c5c45dbce4ea6);
  self.owner challenges::function_a0936b0e5b4550f3("super_combat_link", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function function_9cf41ffb771297ed() {
  self notify(#"hash_e97288c53d84d109");
  self endon(#"hash_e97288c53d84d109");
  self endon(#"death");
  level endon(#"game_ended");
  timeout = self.bundle.maxlifetime ?? 300;
  hostmigration::waitlongdurationwithhostmigrationpause(timeout);
  thread function_3f9c5c45dbce4ea6(0.1, 1);
}

function function_b98aaf47929af30f() {
  if(!isDefined(self.var_ecd8bcca87eb3ef)) {
    self.var_ecd8bcca87eb3ef = {};
  }

  if(!isDefined(self.friendlycircle)) {
    self.friendlycircle = {};
  }

  self.var_ecd8bcca87eb3ef game_utility::questcircle_create("CombatLinkOwned", self.origin, self.var_5f0f8910ed996728);
  self.friendlycircle game_utility::questcircle_create("CombatLinkFriendly", self.origin, self.var_5f0f8910ed996728);
  var_47d168859f338642 = teams::getteamdata(self.team, "players");

  foreach(player in var_47d168859f338642) {
    if(player == self.owner) {
      self.var_ecd8bcca87eb3ef game_utility::questcircle_showtoplayer(player);
      continue;
    }

    self.friendlycircle game_utility::questcircle_showtoplayer(player);
  }
}

function function_828173dab997990a() {
  if(self.var_ecd8bcca87eb3ef) {
    self.var_ecd8bcca87eb3ef game_utility::questcircle_delete();
    self.var_ecd8bcca87eb3ef = undefined;
  }

  if(self.friendlycircle) {
    self.friendlycircle game_utility::questcircle_delete();
    self.friendlycircle = undefined;
  }
}

function function_58516515c05c3ff0() {
  if(self.var_ecd8bcca87eb3ef && (self.var_ecd8bcca87eb3ef.mapcircle.origin[0] != self.origin[0] || self.var_ecd8bcca87eb3ef.mapcircle.origin[1] != self.origin[1])) {
    self.var_ecd8bcca87eb3ef game_utility::questcircle_move(self.origin);
  }

  if(self.friendlycircle && (self.friendlycircle.mapcircle.origin[0] != self.origin[0] || self.friendlycircle.mapcircle.origin[1] != self.origin[1])) {
    self.friendlycircle game_utility::questcircle_move(self.origin);
  }
}

function function_e8b4f7f663929b46(var_56d7233e3f7fb0b) {
  if(var_56d7233e3f7fb0b.objid) {
    return;
  }

  if(!self.team) {
    return;
  }

  minimapicon = var_56d7233e3f7fb0b.bundle.minimapicon;

  if(minimapicon) {
    objid = var_56d7233e3f7fb0b objidpoolmanager::createobjective(minimapicon, self.team, 1, 0, "icon_small");
    objidpoolmanager::function_586b631e7bbb592a(objid, 1);
    objidpoolmanager::update_objective_onentity(objid, var_56d7233e3f7fb0b);
    var_56d7233e3f7fb0b.objid = objid;
  }

  var_56d7233e3f7fb0b waittill(#"death");
  function_4970ffac4423e5ea(var_56d7233e3f7fb0b);
}

function function_4970ffac4423e5ea(var_56d7233e3f7fb0b) {
  if(isDefined(var_56d7233e3f7fb0b.objid)) {
    objidpoolmanager::returnobjectiveid(var_56d7233e3f7fb0b.objid);
    var_56d7233e3f7fb0b.objid = undefined;
  }
}

function function_ad3e0e075559103() {
  if(level.gameended) {
    return;
  }

  thread function_c75fcd64c15d953f();
  thread function_cd191feec79c0df1();
}

function function_c75fcd64c15d953f() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_74204d23249ffac5 = [];
  self.var_9d41a5332c5a2f4b = [];
  var_150e76ca567f8c26 = level.var_64f11627e2d5dc7d;
  var_1881547f29bb8cf8 = level.var_b5ce9dd7bbb6b612;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");
  self.var_3b396ddf6e314681 = 1;
  self.var_352099d9d2836866 = 1;

  if(self.owner) {
    if(bundle.var_c7709714d768097c && self.owner supers_mp::function_d45945781d29204a("super_combat_link", bundle.var_c7709714d768097c)) {
      radiusscalar = bundle.var_70638c3547faafa9 ?? 1.5;
      var_150e76ca567f8c26 *= radiusscalar;
      var_1881547f29bb8cf8 *= radiusscalar;
    }

    if(bundle.var_e36b84555e7df1d3 && self.owner supers_mp::function_d45945781d29204a("super_combat_link", bundle.var_e36b84555e7df1d3)) {
      self.var_3b396ddf6e314681 = bundle.var_f3c44af5cb202d9d ?? 2.5;
      self.var_352099d9d2836866 = bundle.var_d1938d96f45cca1a ?? 2;
    }
  }

  self.var_8f87d86bdd5b3a19 = var_150e76ca567f8c26 * var_150e76ca567f8c26;
  self.var_6fa9894e26609396 = var_1881547f29bb8cf8 * var_1881547f29bb8cf8;
  self.var_5f0f8910ed996728 = var_150e76ca567f8c26;
  self.var_689e33d695453755 = var_1881547f29bb8cf8;

  if(!isDefined(level.var_df5751b109d68dfb)) {
    level.var_df5751b109d68dfb = [];
  }

  level.var_df5751b109d68dfb[level.var_df5751b109d68dfb.size] = self;

  while(self) {
    function_10990f3a0a70f6b5();
    function_ef75ba8fc08ea0fd();
    function_aacd62dc3f24fccb();
    waitframe();
  }
}

function private playerkilled(params) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  if(!level.var_df5751b109d68dfb.size || !params.victim || !params.attacker || player_utility::function_51a0c300008ab56b(params.victim, params.attacker)) {
    return;
  }

  foreach(combatlink in level.var_df5751b109d68dfb) {
    combatlink function_f2d69f9488796da4(params);
  }
}

function private function_f2d69f9488796da4(params) {
  attacker = params.attacker;
  victim = params.victim;

  if(!self.owner || self.var_7568cab78e4268cc || !self.var_74204d23249ffac5) {
    return;
  }

  if(!arraycontains(self.var_74204d23249ffac5, attacker)) {
    return;
  }

  if(player_utility::function_51a0c300008ab56b(victim, self.owner)) {
    return;
  }

  objweapon = params.objweapon;

  if(!weapon_utility::isbulletweapon(objweapon) && !weapon::function_1344ad15d2d7bd21(objweapon)) {
    if(weapon::iskillstreakweapon(objweapon)) {
      return;
    }

    if(weapon_utility::function_c1972d0d01397a22(objweapon) || weapon_utility::function_186e07887b6bbeb1(objweapon)) {
      return;
    }

    isthrowingknife = weapon::function_e1a6c47f66c6de20(objweapon);

    if((weapon_utility::isgrenadeweapon(objweapon) || weapon_utility::isoffhandweapon(objweapon)) && !isthrowingknife) {
      return;
    }

    switch (params.meansofdeath) {
      case #"hash_19fbc34dda39832e":
      case #"hash_1b5395c651f95456":
      case #"hash_61e42661ac27b9f2":
      case #"hash_a5123f4d02745600":
        break;
      default:
        if(!isthrowingknife) {
          return;
        }

        break;
    }
  }

  if(attacker == self.owner) {
    function_46b22598204646ca();
    self.owner thread function_8b74c2138864714(victim.guid, self);
    return;
  }

  if(level.teambased && attacker.team == self.team) {
    function_46b22598204646ca();
    self.owner thread function_12bd28589dc2b787(victim.guid, self);
    scoremultiplier = min(self.var_74204d23249ffac5.size ?? 1, 6);
    basepoints = rank::getscoreinfovalue(#"hash_b6594ca78dc69f65") ?? 0;
    attacker thread function_59ac21ba57b50934(victim.guid, basepoints * scoremultiplier, self.weapon_object);
  }
}

function private function_59ac21ba57b50934(victimguid, points, objweapon) {
  if(self.var_7da539d257c68138[victimguid]) {
    return;
  }

  thread points::doscoreevent(#"hash_b6594ca78dc69f65", objweapon, points);

  if(!isDefined(self.var_7da539d257c68138)) {
    self.var_7da539d257c68138 = [];
  }

  self.var_7da539d257c68138[victimguid] = 1;
  waittillframeend();

  if(self.var_7da539d257c68138) {
    self.var_7da539d257c68138 = undefined;
  }
}

function private function_8b74c2138864714(victimguid, combatlink) {
  if(self.var_ee6799720a3a8f9c[victimguid]) {
    return;
  }

  basepoints = rank::getscoreinfovalue(#"hash_1795ee9c9a372642") ?? 0;
  thread points::doscoreevent(#"hash_1795ee9c9a372642", combatlink.weapon_object, basepoints * combatlink.var_352099d9d2836866);

  if(!isDefined(self.var_ee6799720a3a8f9c)) {
    self.var_ee6799720a3a8f9c = [];
  }

  self.var_ee6799720a3a8f9c[victimguid] = 1;
  waittillframeend();

  if(self.var_ee6799720a3a8f9c) {
    self.var_ee6799720a3a8f9c = undefined;
  }
}

function private function_12bd28589dc2b787(victimguid, combatlink) {
  if(self.var_43e842120378ce83[victimguid]) {
    return;
  }

  basepoints = rank::getscoreinfovalue(#"hash_71a7d6c7ef1ee5a1") ?? 0;
  thread points::doscoreevent(#"hash_71a7d6c7ef1ee5a1", combatlink.weapon_object, basepoints * combatlink.var_352099d9d2836866);

  if(!isDefined(self.var_43e842120378ce83)) {
    self.var_43e842120378ce83 = [];
  }

  self.var_43e842120378ce83[victimguid] = 1;
  waittillframeend();

  if(self.var_43e842120378ce83) {
    self.var_43e842120378ce83 = undefined;
  }
}

function private function_46b22598204646ca(objweapon) {
  if(!isDefined(self.var_6c1003c19eeb94c0)) {
    self.var_6c1003c19eeb94c0 = 0;
  }

  self.var_6c1003c19eeb94c0++;

  if(self.var_6c1003c19eeb94c0 == 5) {
    basepoints = rank::getscoreinfovalue(#"combat_link_high_score") ?? 0;
    self.owner thread points::doscoreevent(#"combat_link_high_score", objweapon, basepoints * self.var_352099d9d2836866);
  }
}

function function_cd191feec79c0df1() {
  level endon(#"game_ended");
  self endon(#"death", #"emp_disable", #"hacked");

  while(true) {
    while(self.var_ef105a25445c6b40.size == 0) {
      waitframe();
    }

    self setscriptablepartstate(#"deactivate", #"neutral", 0);
    self setscriptablepartstate(#"inactive", #"neutral", 0);
    self setscriptablepartstate(#"active", #"active", 0);

    while(self.var_ef105a25445c6b40.size > 0) {
      waitframe();
    }

    function_1cf7ce607bf56f2c();
  }
}

function function_1cf7ce607bf56f2c() {
  self setscriptablepartstate(#"objective", #"neutral", 0);
  self setscriptablepartstate(#"deactivate", #"neutral", 0);
  self setscriptablepartstate(#"active", #"active", 0);
}

function function_164ba822fb0776d(player) {
  if(player.ishvt) {
    return;
  }

  if(!isarray(player.var_30656af96b2ac2a4)) {
    player.var_30656af96b2ac2a4 = [];
  }

  player.var_30656af96b2ac2a4[player.var_30656af96b2ac2a4.size] = self;
  var_3364358a270b367 = self getentitynumber();
  telemetry_mp::function_80a95f340a7c8f67(self.owner, player, self.weapon_object, var_3364358a270b367);

  if(player.var_30656af96b2ac2a4.size > 0) {
    player.headiconid = player entityheadicons::setheadicon_singleimage(self.var_74204d23249ffac5, level.gamemodebundle.var_e97695a9b0081fa0, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, "icon_small", 1);

    foreach(linkedplayer in self.var_74204d23249ffac5) {
      if(linkedplayer == player) {
        continue;
      }

      entityheadicons::setheadicon_addclienttomask(linkedplayer.headiconid, player);
    }
  }
}

function function_cb915e186ee918aa(player) {
  if(isarray(player.var_30656af96b2ac2a4)) {
    if(arraycontains(player.var_30656af96b2ac2a4, self)) {
      player.var_30656af96b2ac2a4 = arrayremove(player.var_30656af96b2ac2a4, self);
      var_3364358a270b367 = self getentitynumber();
      telemetry_mp::function_c4080f7bf60d4131(player, self.weapon_object, var_3364358a270b367);

      if(player.var_30656af96b2ac2a4.size <= 0 && isDefined(player.headiconid)) {
        foreach(linkedplayer in self.var_74204d23249ffac5) {
          entityheadicons::setheadicon_removeclientfrommask(linkedplayer.headiconid, player);
        }

        entityheadicons::setheadicon_deleteicon(player.headiconid);
        player.headiconid = undefined;
      }
    }
  }
}

function function_3a9ef3d5a4d0d600() {
  var_de302feef869d040 = self.owner ?? undefined;
  var_3bf06f77964fd65c = player_utility::script_getplayersinradius(self.origin, self.var_689e33d695453755, self.team);
  var_726d33884138285d = arrayremove(self.var_74204d23249ffac5, var_3bf06f77964fd65c);

  if(var_726d33884138285d.size > 0) {
    function_675672e0e2ec3668(var_726d33884138285d);
  }
}

function private function_675672e0e2ec3668(var_726d33884138285d) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");

  foreach(player in var_726d33884138285d) {
    self.var_74204d23249ffac5 = arrayremove(self.var_74204d23249ffac5, player);
    player perk::removeperk("specialty_forwardintel");
    function_cb915e186ee918aa(player);

    if(player == self.owner) {
      continue;
    }

    var_4059ccd1b010c299 = bundle.var_e36b84555e7df1d3 && self.owner supers_mp::function_d45945781d29204a("super_combat_link", bundle.var_e36b84555e7df1d3);

    if(!var_4059ccd1b010c299) {
      continue;
    }

    if(player.var_6a2d9548aeda69ae["super_combat_link"]) {
      player.var_6a2d9548aeda69ae["super_combat_link"] = function_46f9072493651dc9(player.var_6a2d9548aeda69ae["super_combat_link"]);
      player.var_6a2d9548aeda69ae["super_combat_link"] = arrayremove(player.var_6a2d9548aeda69ae["super_combat_link"], self);
    }

    if(player.var_6a2d9548aeda69ae["super_combat_link"].size == 0) {
      player val::reset("super_combat_link", "field_upgrade_recharge_mult");
      player perk::removeperk("specialty_faster_field_upgrade");
      player.var_6a2d9548aeda69ae["super_combat_link"] = undefined;
    }
  }

  if(self.var_74204d23249ffac5) {
    self.var_74204d23249ffac5 = function_46f9072493651dc9(self.var_74204d23249ffac5);
  }
}

function function_34dd512bd473fbe3() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");
  var_de302feef869d040 = self.owner ?? undefined;
  var_1ca3f0673ab14217 = player_utility::script_getplayersinradius(self.origin, self.var_5f0f8910ed996728, self.team);
  var_5025545ee3b09b34 = arrayremove(var_1ca3f0673ab14217, self.var_74204d23249ffac5);

  if(var_5025545ee3b09b34.size > 0) {
    self.var_74204d23249ffac5 = arraycombineunique(self.var_74204d23249ffac5, var_5025545ee3b09b34);
    var_4059ccd1b010c299 = bundle.var_e36b84555e7df1d3 && self.owner supers_mp::function_d45945781d29204a("super_combat_link", bundle.var_e36b84555e7df1d3);

    if(var_4059ccd1b010c299) {
      foreach(player in var_5025545ee3b09b34) {
        if(player == self.owner) {
          continue;
        }

        if(!isDefined(player.var_6a2d9548aeda69ae)) {
          player.var_6a2d9548aeda69ae = [];
        }

        if(!isDefined(player.var_6a2d9548aeda69ae["super_combat_link"])) {
          player.var_6a2d9548aeda69ae["super_combat_link"] = [];
        }

        if(player.var_6a2d9548aeda69ae["super_combat_link"].size == 0) {
          player perk::giveperk("specialty_faster_field_upgrade");
          player val::set("super_combat_link", "field_upgrade_recharge_mult", self.var_3b396ddf6e314681);
        }

        player.var_6a2d9548aeda69ae["super_combat_link"] = arraycombineunique(player.var_6a2d9548aeda69ae["super_combat_link"], [self]);
      }
    }

    foreach(player in var_5025545ee3b09b34) {
      if(!isDefined(player.perks["specialty_forwardintel"])) {
        player perk::giveperk("specialty_forwardintel");
        function_164ba822fb0776d(player);
      }

      if(!isDefined(currtime)) {
        currtime = gettime();
      }

      if(!isDefined(player.var_57fa68dfcf92a6b6) || currtime - player.var_57fa68dfcf92a6b6 > 1000) {
        player playsoundtoplayer(#"fup_combat_link_connect_plr", player);
        player.var_57fa68dfcf92a6b6 = currtime;
      }

      if(var_de302feef869d040) {
        if(!isDefined(var_de302feef869d040.var_57fa68dfcf92a6b6) || currtime - var_de302feef869d040.var_57fa68dfcf92a6b6 > 1000) {
          var_de302feef869d040 playsoundtoplayer(#"fup_combat_link_connect_plr", var_de302feef869d040);
          var_de302feef869d040.var_57fa68dfcf92a6b6 = currtime;
        }
      }
    }
  }

  var_e89bda6949485d40 = arrayremove(var_1ca3f0673ab14217, self.var_9d41a5332c5a2f4b);

  if(var_e89bda6949485d40.size > 0) {
    foreach(player in var_e89bda6949485d40) {
      if(self.owner) {
        if(player == self.owner) {
          continue;
        }

        basepoints = rank::getscoreinfovalue(#"hash_be9fe6dffa22482b") ?? 0;
        self.owner thread points::doscoreevent(#"hash_be9fe6dffa22482b", self.weapon_object, basepoints * self.var_352099d9d2836866);
      }

      player thread points::doscoreevent(#"hash_7fb0d9ee3d1021a", self.weapon_object);
    }

    self.var_9d41a5332c5a2f4b = arraycombineunique(self.var_74204d23249ffac5, var_e89bda6949485d40);
  }
}

function function_4914ba6d779a11d8() {
  var_a818ad1d199153c5 = [];

  foreach(var_853e40d798e727b3 in self.var_ef105a25445c6b40) {
    if(!isDefined(var_853e40d798e727b3)) {
      var_a818ad1d199153c5[var_a818ad1d199153c5.size] = var_853e40d798e727b3;
      continue;
    }

    if(distancesquared(var_853e40d798e727b3.origin, self.origin) > self.var_6fa9894e26609396) {
      var_a818ad1d199153c5[var_a818ad1d199153c5.size] = var_853e40d798e727b3;
    }
  }

  if(var_a818ad1d199153c5.size > 0) {
    function_6b4e74acda72ed51(var_a818ad1d199153c5);

    foreach(var_93abb590294fa59e in var_a818ad1d199153c5) {
      self.var_ef105a25445c6b40 = arrayremove(self.var_ef105a25445c6b40, var_93abb590294fa59e);
    }
  }

  self.var_ef105a25445c6b40 = function_46f9072493651dc9(self.var_ef105a25445c6b40);
}

function function_c5c7c0937295263f() {
  partition = function_d61c2d865b3d0d9();

  foreach(targetarray in partition utility::function_92fef8fe5211a388(self.origin)) {
    targetarray = function_46f9072493651dc9(targetarray);

    foreach(var_56d7233e3f7fb0b in targetarray) {
      if(!isDefined(var_56d7233e3f7fb0b)) {
        continue;
      }

      if(!isDefined(var_56d7233e3f7fb0b.superref) && !isDefined(var_56d7233e3f7fb0b.equipmentref) && !isDefined(var_56d7233e3f7fb0b.streakinfo)) {
        continue;
      }

      if(arraycontains(self.var_ef105a25445c6b40, var_56d7233e3f7fb0b)) {
        continue;
      }

      if(arraycontains(self.var_71ad810529949096, var_56d7233e3f7fb0b)) {
        continue;
      }

      if(var_56d7233e3f7fb0b.exploding) {
        continue;
      }

      if(var_56d7233e3f7fb0b == self) {
        self.var_71ad810529949096[self.var_71ad810529949096.size] = var_56d7233e3f7fb0b;
        continue;
      }

      var_dd3923e15cacf70e = var_56d7233e3f7fb0b.owner;

      if(!isDefined(var_dd3923e15cacf70e)) {
        if(isDefined(var_56d7233e3f7fb0b.vehicle)) {
          var_dd3923e15cacf70e = var_56d7233e3f7fb0b.vehicle.owner;
        } else if(isDefined(var_56d7233e3f7fb0b.weapon_name) && weaponclass(var_56d7233e3f7fb0b.weapon_name) == "grenade") {
          var_dd3923e15cacf70e = getmissileowner(var_56d7233e3f7fb0b);
        }
      }

      if(isDefined(var_dd3923e15cacf70e) && player_utility::playersareenemies(self.owner, var_dd3923e15cacf70e)) {
        self.var_71ad810529949096[self.var_71ad810529949096.size] = var_56d7233e3f7fb0b;
        continue;
      }

      if(function_5d70c0143984dde0(var_56d7233e3f7fb0b)) {
        if(distancesquared(var_56d7233e3f7fb0b.origin, self.origin) <= self.var_8f87d86bdd5b3a19) {
          self.var_ef105a25445c6b40[self.var_ef105a25445c6b40.size] = var_56d7233e3f7fb0b;
          params = spawnStruct();
          params.combatlink = self;
          params.bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");
          var_56d7233e3f7fb0b[[var_56d7233e3f7fb0b.add_buff]](params);
          var_56d7233e3f7fb0b playSound("fup_combat_link_linking");
          thread function_e8b4f7f663929b46(var_56d7233e3f7fb0b);
        }

        continue;
      }

      if(isDefined(var_56d7233e3f7fb0b.superref) || isDefined(var_56d7233e3f7fb0b.equipmentref) || isDefined(var_56d7233e3f7fb0b.streakinfo)) {
        self.var_71ad810529949096[self.var_71ad810529949096.size] = var_56d7233e3f7fb0b;
      }
    }
  }
}

function function_ef75ba8fc08ea0fd() {
  function_3a9ef3d5a4d0d600();

  if(!self.var_7568cab78e4268cc) {
    function_34dd512bd473fbe3();
  }
}

function function_10990f3a0a70f6b5() {
  function_4914ba6d779a11d8();

  if(!self.var_7568cab78e4268cc) {
    function_c5c7c0937295263f();
  }
}

function private function_a5ba33b356add5e1(target) {
  if(target.superref && arraycontains(self.var_5fc9f9bcb532c207, target.superref)) {
    return true;
  } else if(target.equipmentref && arraycontains(self.var_5fc9f9bcb532c207, target.equipmentref)) {
    return true;
  } else if(target.streakinfo && target.streakname && arraycontains(self.var_5fc9f9bcb532c207, target.streakname)) {
    return true;
  }

  return false;
}

function private function_5d70c0143984dde0(target) {
  if(!function_a5ba33b356add5e1(target)) {
    return false;
  }

  InvalidOpCode(0x5e, isDefined(target.remove_buff), isDefined(target.add_buff), "<dev string:x24>");

  if(!isfunction(target.remove_buff)) {
    return false;
  }

  if(!isfunction(target.add_buff)) {
    return false;
  }

  return true;
}

function function_6b4e74acda72ed51(var_a818ad1d199153c5) {
  foreach(var_93abb590294fa59e in var_a818ad1d199153c5) {
    if(!isDefined(var_93abb590294fa59e)) {
      continue;
    }

    if(function_5d70c0143984dde0(var_93abb590294fa59e)) {
      params = {
        #bundle: supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link"), #combatlink: self
      };
      var_93abb590294fa59e[[var_93abb590294fa59e.remove_buff]](params);
      function_4970ffac4423e5ea(var_93abb590294fa59e);
    }
  }
}

function function_e416df64d2765695() {
  function_675672e0e2ec3668(self.var_74204d23249ffac5);
  function_6b4e74acda72ed51(self.var_ef105a25445c6b40);
  self.var_ef105a25445c6b40 = [];

  if(self.owner.var_baf79d3142befc88) {
    self.owner.var_baf79d3142befc88 = arrayremove(self.owner.var_baf79d3142befc88, self);
  }
}

function function_2591addd453cc91d(data) {
  attacker = isPlayer(data) ? data : data.attacker;
  objweapon = isPlayer(data) ? undefined : data.objweapon;
  self notify(#"hash_59d20f63d8740ef8", attacker);

  if(player_utility::playersareenemies(self.owner, attacker)) {
    self.owner thread equipment_utility::function_72a91d0610eb601c(self.superref, #"destroyed", #"destroyed_multiple");
    thread supers_mp::function_579d273895a60bdb(attacker, objweapon);
  }

  thread function_3f9c5c45dbce4ea6(0.1, 1);
}

function function_6777f2e3f84e34f0(data) {
  return data.damage;
}

function function_74b6e2ef5d892fe5() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_combat_link");
  var_a1ef7b68f56cabb4 = bundle.var_fd54cbce204253b8 ?? 1;
  return var_a1ef7b68f56cabb4;
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  self notify(#"hacked");

  if(self.owner) {
    if(utility::issharedfuncdefined(#"weapons", #"removeequip")) {
      self.owner[[utility::getsharedfunc(#"weapons", #"removeequip")]](self);
    }
  }

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    [[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, 0);
  }

  function_e416df64d2765695();
  equipment_interact::function_2e1b95de8d0440b9();
  function_828173dab997990a();
  self.owner = attacker;
  self.team = attacker.team;
  self.pers["team"] = attacker.team;
  self setentityowner(attacker);
  self setotherent(attacker);
  self setscriptablepartstate(#"hacked", #"stolen", 0);

  if(self.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = self.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = self.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = self.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, self.team);
  }

  thread function_9cf41ffb771297ed();
  utility::callsharedfunc(#"jamming_system", #"hash_bdfef7c0d312ab04", self);

  if(level.teambased) {
    self filteroutplayermarks(self.owner.team);
  } else {
    self filteroutplayermarks(self.owner);
  }

  function_b98aaf47929af30f();
}

function private function_a2e263ee0a04a97d(var_4bd50080cf091b94) {
  if(var_4bd50080cf091b94.var_7568cab78e4268cc) {
    var_4bd50080cf091b94 notify(#"emp_disable");
    var_4bd50080cf091b94 function_e416df64d2765695();
    var_4bd50080cf091b94 function_1cf7ce607bf56f2c();
    return;
  }

  var_4bd50080cf091b94 setscriptablepartstate(#"jammed", #"off", 0);
  var_4bd50080cf091b94 setscriptablepartstate(#"emped", #"off", 0);
}

function private function_f2fdd019aa1d97a6(var_4bd50080cf091b94) {
  if(!isDefined(var_4bd50080cf091b94.var_7568cab78e4268cc)) {
    var_4bd50080cf091b94.var_7568cab78e4268cc = 0;
  }

  var_4bd50080cf091b94.var_7568cab78e4268cc++;
  var_4bd50080cf091b94 setscriptablepartstate(#"jammed", #"on", 0);
  function_a2e263ee0a04a97d(var_4bd50080cf091b94);
}

function private function_655bd8caffa5d850(var_4bd50080cf091b94) {
  var_4bd50080cf091b94.var_7568cab78e4268cc--;
  function_a2e263ee0a04a97d(var_4bd50080cf091b94);
}

function empapplycallback(data) {
  var_a1ef7b68f56cabb4 = function_74b6e2ef5d892fe5();

  if(var_a1ef7b68f56cabb4) {
    function_206cacbbecbac4f2(data);
    return;
  }

  self setscriptablepartstate(#"emped", #"on", 0);
  function_93f7153ed2625594(data);
}

function function_206cacbbecbac4f2(data) {
  self notify(#"hash_59d20f63d8740ef8", data.attacker);

  if(player_utility::playersareenemies(self.owner, data.attacker)) {
    thread supers_mp::function_579d273895a60bdb(data.attacker, data.objweapon);
  }

  thread function_3f9c5c45dbce4ea6(0.1, 1);
}

function function_93f7153ed2625594(data) {
  if(!isDefined(self.var_7568cab78e4268cc)) {
    self.var_7568cab78e4268cc = 0;
  }

  self.var_7568cab78e4268cc++;
  function_a2e263ee0a04a97d(self);
}

function empremovecallback(data) {
  assert(!function_74b6e2ef5d892fe5(), "<dev string:x69>");
  self.var_7568cab78e4268cc--;
  function_a2e263ee0a04a97d(self);
}

function function_3f9c5c45dbce4ea6(deletiondelay, wasdestroyed) {
  self notify(#"death");

  if(self.isdestroyed) {
    return;
  }

  self setscriptablepartstate(#"destroy", #"active", 0);
  self.isdestroyed = 1;

  if(level.var_df5751b109d68dfb) {
    level.var_df5751b109d68dfb = arrayremove(level.var_df5751b109d68dfb, self);
  }

  if(!level.var_df5751b109d68dfb.size) {
    level.var_df5751b109d68dfb = undefined;
  }

  wait deletiondelay ?? 0.1;
  utility::callsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d", self);

  if(isDefined(self.owner)) {
    if(utility::issharedfuncdefined(#"weapons", #"removeequip")) {
      self.owner[[utility::getsharedfunc(#"weapons", #"removeequip")]](self);
    }
  }

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    [[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
  }

  function_e416df64d2765695();

  if(isDefined(self.owner) && self.bundle.var_1de70947c71270ec) {
    self.owner setclientomnvar(self.bundle.var_1de70947c71270ec, 0);
  }

  self.owner.var_5fa518a6c5ba513a = undefined;
  function_aacd62dc3f24fccb();
  function_828173dab997990a();
  self delete();
}

function function_d61c2d865b3d0d9() {
  if(level.var_8ea021a8f6ed266e == gettime()) {
    return level.var_1494d2888f45183a;
  }

  return function_8884314bc0f6447f();
}

function private function_8884314bc0f6447f() {
  var_e7ada01e5a5e08e8 = function_be0dd53539a68b65(level.grenades, level.missiles, weapon::function_3aafcaf7ff6dea9e(), level.projectilekillstreaks, level.activekillstreaks);
  level.var_1494d2888f45183a = utility::create_partition(var_e7ada01e5a5e08e8, 500, 1);
  level.var_8ea021a8f6ed266e = gettime();
  return level.var_1494d2888f45183a;
}

function function_aacd62dc3f24fccb() {
  level endon(#"game_ended");
  self.owner endon(#"disconnect");

  if(!self.owner || self.owner.var_5fa518a6c5ba513a) {
    return;
  }

  self.owner.var_5fa518a6c5ba513a = 1;

  if(self.bundle.var_c96ce6e38e64ccf9) {
    assert(isDefined(self.bundle.var_22b9b7a586dfc524), "<dev string:xb5>");
    self.owner setclientomnvar(self.bundle.var_c96ce6e38e64ccf9, self.bundle.var_22b9b7a586dfc524);
  }

  if(self.bundle.var_1de70947c71270ec) {
    if(self.owner.var_baf79d3142befc88 && self.owner.var_baf79d3142befc88.size > 0) {
      var_7f131fc6779fd630 = [];

      foreach(var_bd369e5c649bd92b in self.owner.var_baf79d3142befc88) {
        if(var_bd369e5c649bd92b.var_ef105a25445c6b40 && var_bd369e5c649bd92b.var_ef105a25445c6b40.size > 0) {
          var_7f131fc6779fd630 = arraycombineunique(var_7f131fc6779fd630, var_bd369e5c649bd92b.var_ef105a25445c6b40);
        }

        if(var_bd369e5c649bd92b.var_74204d23249ffac5 && var_bd369e5c649bd92b.var_74204d23249ffac5.size > 0) {
          var_7f131fc6779fd630 = arraycombineunique(var_7f131fc6779fd630, var_bd369e5c649bd92b.var_74204d23249ffac5);
        }
      }

      self.owner setclientomnvar(self.bundle.var_1de70947c71270ec, 1 + (var_7f131fc6779fd630.size ? int(min(var_7f131fc6779fd630.size, 11)) : 0));
    } else {
      self.owner setclientomnvar(self.bundle.var_1de70947c71270ec, 0);
    }
  }

  function_58516515c05c3ff0();
  waitframe();

  if(self.owner) {
    self.owner.var_5fa518a6c5ba513a = undefined;
  }
}