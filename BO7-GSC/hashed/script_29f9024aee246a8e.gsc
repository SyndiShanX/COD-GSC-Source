/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29f9024aee246a8e.gsc
**********************************************/

#using script_2bf5529af94c9a0;
#using script_2d110487966779fc;
#using script_376710f138a3aae7;
#using script_3c8ea7f78632414c;
#using scripts\mp\common\equipment\tactical_cover.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_7b1e082b2533e255;
#using script_7cbfe210db707399;
#using scripts\common\callbacks;
#using scripts\common\interactive;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\gameobjects;
#using scripts\mp\supers;

#namespace super_riotshield;

function riotshield_init(supername, plantedmodelname) {
  if(utility::function_9e8f69121ec4b65d(#"super_riotshield")) {
    return;
  }

  function_babfdd0048702449("rs_top");
  function_babfdd0048702449("rs_mid");
  function_babfdd0048702449("rs_bottom");
  function_babfdd0048702449("riotShield");
  tactical_cover::function_8d8713d52d006b82(supername, 31, 54, 5, plantedmodelname, &riotshield_destroy, &function_580840f00e72f93, &riotshield_onspawn);
  coverdata = tactical_cover::function_311c5721c8f0b0c9(supername);
  coverdata.var_b1e197b670cbb18e = 1;

  if(!isDefined(level.riotshieldcollision)) {
    collisionarr = getEntArray("riotshield_col", #targetname);

    if(isDefined(collisionarr)) {
      level.riotshieldcollision = collisionarr[0];
    }
  }

  level.riotshieldglobals.var_5e19ffcf3ef6920e = spawnStruct();
  level.riotshieldglobals.var_5e19ffcf3ef6920e.volumes = getnoentvolumearray("dcover_invalid_noent", #targetname);
  level.riotshieldglobals.var_5e19ffcf3ef6920e.triggers = getEntArray("dcover_invalid", #targetname);
  level.riotshieldglobals.var_5e19ffcf3ef6920e.structs = utility::getStructArray("dcover_invalid_struct", "targetname");

  if(isDefined(level.superglobals.staticsuperdata[supername])) {
    level.superglobals.staticsuperdata[supername].var_1836be75d110dd2f = &function_2914ca1012ca1c;
  }

  level.riotshieldglobals.supername = supername;
  level.riotshieldglobals.superbundle = supers_mp::function_5ffd3dfa9cc1e8de(level.riotshieldglobals.supername);
  level.riotshieldglobals.weaponobj = weapon::buildweapon(level.riotshieldglobals.superbundle.useweapon);
  level thread function_992baf7dfe84a906();
  level.riotshieldglobals.var_d56f09c2a666a952 = [0.75, 0.58, 0.42, 0.25, 0];
  level.riotshieldglobals.maxhealth = level.riotshieldglobals.superbundle.maxhealth ?? getdvarint(@ "hash_9b4b38e240e19210", 1500);
  function_b1517a0d4bbbae07();
  utility::registersharedfunc(#"super_riotshield", #"hash_dd3226361f17fd81", &riotshield_ondamage, 1);
  utility::registersharedfunc(#"super_riotshield", #"hash_6d54acc12b075f40", &function_a56c34b9a48c2917, 1);
  level callback::add(#"hash_752d3e269a84d3f5", &function_9cffc28af25bd374);
  utility::flag_set("super_riotshield_initialized");

  level thread function_7ed9d2f13789486a();
}

function function_fb218b9439dcc2f0() {
  superbundle = level.riotshieldglobals.superbundle;
  assert(isDefined(superbundle), "<dev string:x24>");
  return istrue(superbundle.canpickupriotshield);
}

function function_4013f0059e7227c4() {
  self notify(#"riotshield_unset");
  superinfo = supers_mp::getcurrentsuper();

  if(isDefined(superinfo.riotshielddata) && isDefined(superinfo.riotshielddata.plantedshield)) {
    superinfo.riotshielddata.plantedshield riotshield_destroy(0, 1, 0, 0);
  }

  self setclientomnvar("ui_riot_shield_active", 0);
  return true;
}

function function_2914ca1012ca1c() {
  return isDefined(self.super) && isDefined(self.super.riotshielddata);
}

function function_a1ab803568688813(ison) {
  if(ison) {
    var_a849cca60280e7ff = level.superglobals.var_da0d0ae8681f98ba["super_riot_shield"];
    supers_mp::function_2ea603a86a682ab0(var_a849cca60280e7ff);
    return;
  }

  supers_mp::function_2ea603a86a682ab0(0, 1);
}

function function_63697c915283b5d8(hintobj, player, var_14546e102fa89f0a) {
  if(player isswitchingweapon()) {
    return;
  }

  function_2d1e41d3a46c264(hintobj, player);
}

function function_7539d19b473e5d97(params) {
  if(!(isDefined(params.usestring) && isDefined(params.instance) && isDefined(params.instance.entity))) {
    return;
  }

  if(!function_c0a2d41a39bef42a(params.player)) {
    params.player function_40f7417422e3f78a();
    return;
  }

  if(params.instance.entity.var_fc746a5bf85a02aa) {
    var_c574b9896a2bb13b = params.player function_46f881629e190d94();

    if(var_c574b9896a2bb13b == "using" || var_c574b9896a2bb13b == "stowed") {
      params.player function_40f7417422e3f78a();
      return;
    }

    params.player supers_mp::givesuper("super_riot_shield", 0, 1);
    params.player supers_mp::setsuperbasepoints(0);
    params.player function_175e6038df3bc98e();
  }

  function_5c4e969d1aadee2(params.instance.entity, params.player);
}

function riotshield_enableplayeruse(cover) {
  assert(isDefined(level.riotshieldglobals.superbundle));

  if(level.riotshieldglobals.superbundle.var_70dc92e0d534d8bf == #"scriptable") {
    foreach(player in level.players) {
      cover disablescriptableplayeruse(player);
    }

    if(function_fb218b9439dcc2f0()) {
      cover enablescriptableplayeruse(self);
    }

    return;
  }

  if(function_fb218b9439dcc2f0()) {
    hintobj = cover gameobjects::createhintobject(cover.origin, "HINT_BUTTON", undefined, &"equipment_hints/riotshield_cover_pickup", undefined, undefined, "show", 128, 90, 128, 90);
    hintobj usability::setselfusable(self);
    hintobj enableplayeruse(self);
    hintobj interactive::interactive_addusedcallbacktoentity(level.riotshieldglobals.supername);
    hintobj linkTo(cover);
    cover.hintobj = hintobj;
  }
}

function riotshield_onspawn(cover) {
  superinfo = supers_mp::getcurrentsuper();
  assert(isDefined(superinfo), "<dev string:x89>");
  rsdata = superinfo.riotshielddata;
  assert(isDefined(rsdata), "<dev string:xf0>");
  startstate = rsdata.parts["riotShield"].state;
  riotshield_enableplayeruse(cover);
  rsdata.plantedshield = cover;
  cover thread function_62cff8f567834715(startstate);
  thread function_e1c4cd8f7a405a29(cover);
  thread function_1abb98c3cf09a44(cover);
  collision = riotshield_spawncollision(cover);
  cover validatecollision(collision, level.riotshieldcollision);
  cover setscriptablepartstate("plant", "on", 1);
  cover setscriptablepartstate("riotShield", rsdata.var_b4e85bfa98abc78, 0);
  collision.var_dca5218fd6116164 = cover;
  cover.collision = collision;
  cover.isriotshield = 1;
  cover.deletefunc = &riotshield_destroy;
  cover.var_df7a1b82191a68cf = &riotshield_destroy;
  cover.elevatordoorsclosecallback = &riotshield_destroy;
  cover weapon::registermine();
  cover.weapon_object = level.riotshieldglobals.weaponobj;
  cover utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_34f9d09235c7b7df", &function_7539d19b473e5d97);
  cover emp_debuff::function_6e0986f750cd4259(&function_b6b1ee17f840647e);
  cover.superref = "super_riot_shield";
  cover.headiconid = entityheadicons::setheadicon_fieldupgrade(cover);
  cover enableplayermarks(#"equipment");

  if(level.teambased) {
    cover filteroutplayermarks(self.team);
  } else {
    cover filteroutplayermarks(self);
  }

  collision.moverdoesnotkill = 1;
  cover thread function_6e85f33b6992916f();

  foreach(var_82da2cbf0836ec19 in rsdata.var_27cd438b634fbb69) {
    grenade = var_82da2cbf0836ec19.grenade;
    bonename = cover tagexists(var_82da2cbf0836ec19.bonename) ? var_82da2cbf0836ec19.bonename : #"hash_2e2d3c3065ba96c2";

    if(isDefined(grenade)) {
      grenade unlink();
      grenade dontinterpolate();
      grenade.origin = cover gettagorigin(bonename) + anglesToForward(cover.angles) * 6;
      grenade linkTo(cover, bonename);
      grenade.var_caf8ecadb8b4bebe = 1;

      if(grenade.bundle.equipmenttype && grenade.bundle.equipmenttype == "lethal") {
        function_866d37f5a18f02c4(rsdata);
      }
    }
  }

  rsdata.var_27cd438b634fbb69 = [];
  self setstance("crouch");
}

function function_f350c33a57a4da3(avgpos, dims, ang) {
  orientedbox(avgpos, dims, ang, (1, 0, 0), 0, 1000);
}

function function_992baf7dfe84a906() {
  utility::flag_wait("train_moving");
  utility::callsharedfunc(#"train", #"hash_2edafff898b3de81", #"riotshield", &function_d5f977cbf6315313);
}

function function_6e85f33b6992916f() {
  var_937f1d4b49ca9a3 = getdvarfloat(@ "hash_d953f09c93a066aa", 15);
  var_937f0d4b49ca770 = getdvarfloat(@ "hash_d953f19c93a068dd", 36);
  var_937f3d4b49cae09 = getdvarfloat(@ "hash_d953ee9c93a06244", 45);
  dims = (var_937f1d4b49ca9a3, var_937f0d4b49ca770, var_937f3d4b49cae09);
  ang = vectortoangles(self.angles);
  neworigin = self.origin + anglesToForward(self.angles) * var_937f1d4b49ca9a3 / 3 + anglestoup(self.angles) * var_937f3d4b49cae09 / 2;
  self.var_df466664efb0f715 = createnavbadplacebybounds(neworigin, dims, ang);

  if(getdvarint(@ "hash_6cd46b09aedbc36c", 0)) {
    level thread function_f350c33a57a4da3(neworigin, dims, ang);
  }
}

function function_1abb98c3cf09a44(plantedshield) {
  self waittill(#"disconnect");
  plantedshield riotshield_destroy(1, 0, 0, 1);
}

function function_2d1e41d3a46c264(hintobj, player, cover = hintobj getlinkedparent(), var_3c583cc5c011216d) {
  if(isDefined(cover)) {
    cover riotshield_destroy(1, 0, 0, 1);
  } else {
    hintobj delete();
  }

  if(!var_3c583cc5c011216d) {
    player function_13aa3f3ec2e98b17("stowed");
    player function_1f861534eaef5adc();
  }
}

function function_5c4e969d1aadee2(cover, player) {
  if(cover.var_fc746a5bf85a02aa && isDefined(cover.var_3ba224b3bddf3819)) {
    cover.var_3ba224b3bddf3819 notify(#"hash_44061e291cb03b1a");
  }

  player function_1f861534eaef5adc(0, cover, 1);
}

function riotshield_spawncollision(shield) {
  if(!isDefined(level.riotshieldcollision)) {
    return;
  }

  collision = spawn("script_model", shield.origin);
  collision dontinterpolate();
  collision.angles = shield.angles;
  collision clonebrushmodeltoscriptmodel(level.riotshieldcollision);
  collision linkTo(shield);
  collision setentityowner(shield);
  collision disconnectPaths();
  coverdir = anglesToForward(shield.angles);
  var_72425a4a8d49ae02 = shield.origin + coverdir * 25;
  var_7242594a8d49abcf = shield.origin + coverdir * -25;
  shield.var_75ceb94d9876d59c = function_658173c37a66f11();
  shield.var_75cebc4d9876dc35 = function_658173c37a66f11();
  createnavlink(shield.var_75ceb94d9876d59c, var_72425a4a8d49ae02, var_7242594a8d49abcf, "traverse_warp_across", 1920);
  createnavlink(shield.var_75cebc4d9876dc35, var_7242594a8d49abcf, var_72425a4a8d49ae02, "traverse_warp_across", 1920);
  return collision;
}

function function_658173c37a66f11() {
  if(!isDefined(level.riotshieldglobals.var_2f9a2668fe07fb55)) {
    level.riotshieldglobals.var_2f9a2668fe07fb55 = 0;
  }

  var_cced52aed52fa58e = "riotshield_navlink_" + level.riotshieldglobals.var_2f9a2668fe07fb55;
  level.riotshieldglobals.var_2f9a2668fe07fb55++;
  return var_cced52aed52fa58e;
}

function riotshield_watchdeath() {
  level endon(#"game_ended");
  self endon(#"riotshield_unset");
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"disconnect");
  self waittill(#"death");
  shieldstate = function_46f881629e190d94();

  if(shieldstate != "planted") {
    thread function_521c44e6024a9626();
  }
}

function function_62cff8f567834715(startstate) {
  self endon(#"death");
  self setscriptablepartstate("riotShield", startstate, 0);
}

function function_baf293b63a3b2965() {
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"weapon_taken", weaponobj);
    var_61ce144f2ce7ceab = function_8e63adad4eb02a65();

    if(var_61ce144f2ce7ceab.shieldstate == "using" && weapon_utility::isriotshield(weaponobj)) {
      if(isDefined(self.lastdroppableweaponobj)) {
        self dropitem(self.lastdroppableweaponobj);
      }
    }
  }
}

function function_13aa3f3ec2e98b17(newstate) {
  superinfo = supers_mp::getcurrentsuper();

  if(!isDefined(superinfo)) {
    return;
  }

  riotshielddata = superinfo.riotshielddata;

  if(!isDefined(riotshielddata)) {
    return;
  }

  oldstate = riotshielddata.shieldstate;
  riotshielddata.shieldstate = newstate;
  function_e086cc2a94db1ac(oldstate, newstate);
}

function function_e086cc2a94db1ac(oldstate, newstate) {
  superinfo = supers_mp::getcurrentsuper();
  riotshielddata = superinfo.riotshielddata;

  if(oldstate == newstate) {
    return;
  }

  if(newstate == "using") {
    val::set("riotshield_supers", "supers", 0);
    thread function_47fb2eed15dc2650();
  } else {
    val::reset("riotshield_supers", "supers");
    self notify(#"hash_7a30d06bd075573");
  }

  self setclientomnvar("ui_riot_shield_active", level.riotshieldglobals.var_94f77b63b96a6952[newstate]);

  if(newstate == "using") {
    if(utility::issharedfuncdefined(#"super_riotshield", #"hash_5bc9402162a82eca")) {
      self[[utility::getsharedfunc(#"super_riotshield", #"hash_5bc9402162a82eca")]]();
    }

    function_a1ab803568688813(1);

    if(isDefined(riotshielddata) && isDefined(riotshielddata.canslide)) {
      self allowslide(riotshielddata.canslide);
    }

    return;
  }

  if(newstate == "stowed") {
    val::set("riotshield_stow", "prone", 0);
    thread function_df41478f05ae17b2();
  } else {
    val::reset("riotshield_stow", "prone");
  }

  if(oldstate == "using" && newstate != "using") {
    if(utility::issharedfuncdefined(#"super_riotshield", #"hash_1a2b1e2fa879fd26")) {
      self[[utility::getsharedfunc(#"super_riotshield", #"hash_1a2b1e2fa879fd26")]]();
    }

    if(newstate != "stowed") {
      function_a1ab803568688813(0);
    }
  }

  if(isDefined(riotshielddata) && riotshielddata.canslide == 0) {
    self allowslide(!riotshielddata.canslide);
  }
}

function private function_df41478f05ae17b2() {
  self notify(#"hash_bb50f91c8ffc3b9e");
  self endon(#"hash_bb50f91c8ffc3b9e");
  self endon(#"hash_a68c227d9c2b3050");
  self notifyonplayercommand("riotshield_prone_attempt", "+prone");

  while(true) {
    self waittill(#"riotshield_prone_attempt");

    if(function_46f881629e190d94() != "stowed") {
      self notifyonplayercommandremove("riotshield_prone_attempt", "+prone");
      return;
    }

    thread print::tutorialprint(&"rex_hints/riotshield_prone_blocked", 1.5);
  }
}

function function_46f881629e190d94() {
  superinfo = supers_mp::getcurrentsuper();

  if(!isDefined(superinfo)) {
    return;
  }

  riotshielddata = superinfo.riotshielddata;

  if(!isDefined(riotshielddata)) {
    return;
  }

  assert(isDefined(riotshielddata.shieldstate), "<dev string:x160>");
  return riotshielddata.shieldstate;
}

function function_e1c4cd8f7a405a29(cover) {
  superinfo = supers_mp::getcurrentsuper();
  assert(isDefined(superinfo), "<dev string:x89>");
  rsdata = superinfo.riotshielddata;
  assert(isDefined(rsdata), "<dev string:xf0>");
  currenthealth = rsdata.health;
  cover damage::monitordamage(currenthealth, "hitequip", &function_d5f977cbf6315313, &function_f1fc98f3370fddcc);
}

function function_f1fc98f3370fddcc(data) {
  if(isDefined(self.owner)) {
    return (self.owner riotshield_ondamage(data, undefined, 1) ?? data.damage);
  }

  return data.damage;
}

function function_a96046a4e4134b93(damagedata) {
  idamage = damagedata.damage;
  objweapon = damagedata.objweapon;
  bundle = level.riotshieldglobals.superbundle;

  if(isDefined(bundle.var_9cbab7f6458d089)) {
    foreach(struct in bundle.var_9cbab7f6458d089) {
      if(objweapon.basename == struct.weaponname) {
        idamage *= struct.damagescalar;
        break;
      }
    }
  }

  if(isexplosivedamagemod(damagedata.meansofdeath) && idamage > 10) {
    idamage = max(idamage, level.riotshieldglobals.maxhealth / 3);
  }

  return idamage;
}

function function_d5f977cbf6315313(data) {
  attacker = data.attacker;

  if(isDefined(attacker) && player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_riot_shield");
  }

  thread riotshield_destroy(0, 1);
}

function riotshield_destroy(immediate, wasdestroyed, destroyedbyexplosive, waspickedup, var_74bb514eae81d) {
  if(!isDefined(self) || self.isdestroyed) {
    return;
  }

  self.isdestroyed = 1;
  owner = self.owner;

  if(isDefined(self.hintobj)) {
    self.hintobj makeunusable();
    self.hintobj delete();
  }

  if(isDefined(self.collision)) {
    self.collision connectpaths();
    self.collision delete();
  }

  if(isDefined(self.blockeddoor)) {
    self.blockeddoor val::reset_all("tac_cover_door");
    self.blockeddoor.blockingcover = undefined;
  }

  if(isDefined(self.blockeddoubledoor)) {
    self.blockeddoubledoor val::reset_all("tac_cover_door");
    self.blockeddoubledoor.blockingcover = undefined;
  }

  if(!waspickedup && !var_74bb514eae81d) {
    superinfo = self.owner supers_mp::getcurrentsuper();

    if(isDefined(superinfo.riotshielddata)) {
      self.owner thread function_521c44e6024a9626();
    }
  }

  destroynavlink(self.var_75ceb94d9876d59c);
  destroynavlink(self.var_75cebc4d9876dc35);
  destroynavobstacle(self.var_df466664efb0f715);
  self notify(#"death");

  if(!waspickedup && !var_74bb514eae81d) {
    self setscriptablepartstate("riotShield", "destroyed", 1);
    wait 0.25;
  }

  weapon::deregistermine();
  self delete();

  if(isDefined(owner) && var_74bb514eae81d) {
    superinfo = owner supers_mp::getcurrentsuper();

    if(isDefined(superinfo.riotshielddata)) {
      owner supers_mp::refundsuper();
    }
  }
}

function function_580840f00e72f93(isdoorblocked) {
  errormessage = isdoorblocked ? % "mp/tac_cover_place_in_doorway" : % "mp/tac_cover_cannot_place";

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](errormessage);
  }

  self playsoundtoplayer(#"iw9_deployable_cover_plant_fail", self);
}

function function_babfdd0048702449(partname) {
  if(!isDefined(level.riotshieldglobals)) {
    level.riotshieldglobals = spawnStruct();
  }

  if(!isDefined(level.riotshieldglobals.partdata)) {
    level.riotshieldglobals.partdata = [];
  }
}

function function_8496bf4b36d42cb3(var_b2e625e39c968112, currenthealth, prevhealth) {
  maxhealth = level.riotshieldglobals.maxhealth;
  var_111576cd766b02d0 = prevhealth / maxhealth;
  var_e36cb3fdacf46edc = currenthealth / maxhealth;
  var_51a8ccb26cf11a66 = undefined;
  var_c71f51d5ca0e2d92 = undefined;

  for(i = 0; i < level.riotshieldglobals.var_d56f09c2a666a952.size; i++) {
    threshold = level.riotshieldglobals.var_d56f09c2a666a952[i];

    if(var_e36cb3fdacf46edc >= threshold && !isDefined(var_51a8ccb26cf11a66)) {
      var_51a8ccb26cf11a66 = i;
    }

    if(var_111576cd766b02d0 >= threshold && !isDefined(var_c71f51d5ca0e2d92)) {
      var_c71f51d5ca0e2d92 = i;
    }
  }

  assert(isDefined(var_51a8ccb26cf11a66) && isDefined(var_c71f51d5ca0e2d92), "<dev string:x1c1>");
  return var_51a8ccb26cf11a66 - var_c71f51d5ca0e2d92;
}

function function_50b18ed0d697df0b(var_b2e625e39c968112, var_5fb67a6b1494700f) {
  currentstate = var_b2e625e39c968112 getscriptablepartstate("riotShield", 1);
  var_6f30f321853c0504 = currentstate;

  for(i = 0; i < var_5fb67a6b1494700f; i++) {
    switch (var_6f30f321853c0504) {
      case #"hash_4082266c2c059af1":
        var_6f30f321853c0504 = "lgt_dmg_a";
        break;
      case #"hash_6e6b82b6f09f6553":
        var_6f30f321853c0504 = "lgt_dmg_ab";
        break;
      case #"hash_6e6b83b6f09f66e6":
        var_6f30f321853c0504 = utility::array_random(["lgt_dmg_ab", "lgt_dmg_bc"]);
        break;
      case #"hash_6e6b84b6f09f6879":
        var_6f30f321853c0504 = utility::array_random(["lgt_dmg_ac", "lgt_dmg_bc"]);
        break;
      case #"hash_72a3f5fccaec4a90":
      case #"hash_72a3f6fccaec4c23":
      case #"hash_72a6ddfccaee635f":
        var_6f30f321853c0504 = "lgt_dmg_abc";
        break;
      case #"hash_646a0ff371fc08c0":
        var_6f30f321853c0504 = "med_dmg";
        break;
      case #"hash_301399597149864e":
        var_6f30f321853c0504 = "destroyed";
        break;
      case #"hash_c2661c1be510479d":
        var_6f30f321853c0504 = "destroyed";
        break;
      case #"hash_f2b431c975ba652c":
        var_6f30f321853c0504 = "destroyed";
        break;
    }
  }

  assert(isDefined(var_6f30f321853c0504), "<dev string:x206>");

  iprintlnbold("<dev string:x23e>" + currentstate + "<dev string:x260>" + var_6f30f321853c0504);

  var_479a71e1d34ab158 = isPlayer(var_b2e625e39c968112) ? var_b2e625e39c968112 : var_b2e625e39c968112.owner;
  var_61ce144f2ce7ceab = var_479a71e1d34ab158 function_8e63adad4eb02a65();
  var_61ce144f2ce7ceab.var_b4e85bfa98abc78 = var_6f30f321853c0504;
  var_b2e625e39c968112 setscriptablepartstate("riotShieldFX", var_6f30f321853c0504, 0);
  var_b2e625e39c968112 setscriptablepartstate("riotShield", var_6f30f321853c0504, 0);
}

function function_dfbc6fda7a5bf02() {
  if(!isDefined(self.super)) {
    return 0;
  }

  if(!isDefined(self.super.staticdata.useweapon)) {
    return 0;
  }

  return weapon_utility::isriotshield(self.super.staticdata.useweapon);
}

function function_f85ccdb9dd216133(partname, statename, damagethreshold) {
  struct = spawnStruct();
  struct.scriptablestatename = statename;
  struct.damagethreshold = damagethreshold;
  return struct;
}

function function_175e6038df3bc98e(canslide, var_9eb81559fd412929) {
  superinfo = supers_mp::getcurrentsuper();

  if(isDefined(superinfo.riotshielddata)) {
    riotshielddata = superinfo.riotshielddata;
    shieldstate = function_46f881629e190d94();

    if(isDefined(riotshielddata.plantedshield)) {
      function_2d1e41d3a46c264(undefined, self, riotshielddata.plantedshield, 1);
    }
  }

  riotshielddata = spawnStruct();
  riotshielddata.maxhealth = level.riotshieldglobals.maxhealth;
  riotshielddata.health = riotshielddata.maxhealth;
  riotshielddata.parts = [];
  riotshielddata.var_b4e85bfa98abc78 = "new";
  riotshielddata.parts["top"] = spawnStruct();
  riotshielddata.parts["top"].damagetaken = 0;
  riotshielddata.parts["top"].state = "new";
  riotshielddata.parts["mid"] = spawnStruct();
  riotshielddata.parts["mid"].damagetaken = 0;
  riotshielddata.parts["mid"].state = "new";
  riotshielddata.parts["bottom"] = spawnStruct();
  riotshielddata.parts["bottom"].damagetaken = 0;
  riotshielddata.parts["bottom"].state = "new";
  riotshielddata.parts["riotShield"] = spawnStruct();
  riotshielddata.parts["riotShield"].damagetaken = 0;
  riotshielddata.parts["riotShield"].state = "new";
  riotshielddata.var_cf9b60c8c7588105 = getdvarint(@ "hash_5cfe68cbbd93bf1d", 0);
  riotshielddata.canslide = canslide;
  riotshielddata.var_9eb81559fd412929 = var_9eb81559fd412929;

  if(var_9eb81559fd412929) {
    riotshieldbundle = level.riotshieldglobals.superbundle;
    riotshielddata.var_f5fe006d633134bc = riotshieldbundle.var_f5fe006d633134bc ?? 0.5;
    riotshielddata.var_2a985f8909c778e = riotshieldbundle.var_215365f758ef9660;
  }

  superinfo.riotshielddata = riotshielddata;
  riotshielddata.owner = self;
  self setscriptablepartstate("riotShield", "new", 0);
  self setscriptablepartstate("riotShieldFX", "off", 1);
  function_13aa3f3ec2e98b17("using");
  thread function_3ac070f688498996();
  thread function_1b1c64b4aecab3ba();
  thread riotshield_watchdeath();
  thread function_baf293b63a3b2965();
  challenges::function_4fd386d590e901d8(riotshielddata, #"hash_c50cf868c6994df3", #"use");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_riot_shield", #var_36b1322197cbf723: riotshielddata, #var_ed563b14e3256429: riotshielddata.owner
  };
  callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);
  assert(isDefined(level.riotshieldglobals.superbundle));

  if(level.riotshieldglobals.superbundle.var_70dc92e0d534d8bf == #"scriptable") {
    thread function_f04b47166c103042();
  }

  return true;
}

function private function_9cffc28af25bd374(params) {
  rsdata = function_8e63adad4eb02a65();

  if(!isDefined(rsdata)) {
    return;
  }

  if(rsdata.shieldstate == "planted" && rsdata.plantedshield) {
    function_9ddfddd6f1ce947d(rsdata.plantedshield, 0);
    return;
  }

  function_521c44e6024a9626(rsdata, 1);
}

function private function_932bbfa0d3adf5a0(params) {
  rsdata = function_8e63adad4eb02a65();

  if(rsdata.shieldstate == "planted" && rsdata.plantedshield) {
    function_9ddfddd6f1ce947d(rsdata.plantedshield, 1);
  }
}

function function_9ddfddd6f1ce947d(plantedshield, canuse) {
  if(canuse) {
    plantedshield enablescriptableplayeruse(self);
    return;
  }

  plantedshield disablescriptableplayeruse(self);
}

function function_3c28d213ba726ba1() {
  self endon(#"death_or_disconnect");
  wait 0.71;
  spot = self getEye();
  self earthquakeforplayer(0.47, 0.477, spot, 5000);
  self playRumbleOnEntity("damage_heavy");
}

function function_17f15fd33e43b6f3() {
  self notify(#"hash_1d6f06023c1490e0");
  self endon(#"hash_1d6f06023c1490e0");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a68c227d9c2b3050");
  useweapon = self.currentweapon;

  while(isDefined(self.super) && isDefined(self.super.riotshielddata)) {
    self waittill(#"weapon_change", newweapon);
    weapon = self getcurrentweapon();

    if(supers_mp::function_9ac5eb9572fa3a0a(useweapon, newweapon)) {
      supers_mp::switchandtakesuperuseweapon(1);
      return;
    }
  }
}

function function_1b1c64b4aecab3ba() {
  self endon(#"disconnect");
  self endon(#"game_ended");
  self endon(#"super_ready");
  self endon(#"hash_a68c227d9c2b3050");

  while(isDefined(self.super) && isDefined(self.super.riotshielddata)) {
    success = supers_mp::function_99c6158d329ad896();

    if(!success) {
      continue;
    }

    if(!function_c0a2d41a39bef42a(self)) {
      continue;
    }

    function_1f861534eaef5adc();
  }
}

function function_521c44e6024a9626(riotshielddata, immediate) {
  self notify(#"hash_a68c227d9c2b3050");
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"disconnect");
  superinfo = supers_mp::getcurrentsuper();
  self setclientomnvar("ui_riot_shield_active", 0);
  val::reset("riotshield_supers", "supers");
  val::reset("riotshield_stow", "prone");

  if(isDefined(riotshielddata)) {
    if(riotshielddata.isdestroyed) {
      return;
    }

    riotshielddata.isdestroyed = 1;
  }

  if(superinfo.riotshielddata.var_9eb81559fd412929) {
    function_f233cc6a59bc237b();
  }

  self setscriptablepartstate("riotShield", "destroyed", 1);
  currentweapon = self getcurrentweapon();
  riotshieldwpn = superinfo.staticdata.useweapon;

  if(!immediate) {
    if(currentweapon == riotshieldwpn) {
      self setalternatemode(currentweapon, 1);
      waitframe();
      val::set("riotShieldDropping", "weapon_switch", 0);
      waitseconds = getdvarfloat(@ "hash_d209b2f83b675bb3", 0.7);
      wait waitseconds;
      val::reset("riotShieldDropping", "weapon_switch");
    } else if(riotshielddata.shieldstate == "stowed") {
      wait 0.5;
    }

    thread inventory_utility::getridofweapon(riotshieldwpn, 0);
  } else {
    inventory_utility::_takeweapon(riotshieldwpn);
  }

  if(isDefined(superinfo.riotshielddata)) {
    superinfo.riotshielddata = undefined;
  }

  function_a1ab803568688813(0);
}

function function_36fc4219c6d8fae6() {}

function function_3ac070f688498996() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"riotshield_unset");

  while(isDefined(self.super) && isDefined(self.super.riotshielddata)) {
    msg = utility::waittill_any_return("weapon_switch_started", "weapon_change", "weapon_switch_canceled", "grenade_fire", "offhand_end");
    superinfo = self.super;

    if(!isDefined(superinfo)) {
      break;
    }

    shieldstate = function_46f881629e190d94();

    if(msg == "weapon_switch_started" && shieldstate != "planted") {
      superinfo.riotshielddata.switchingweapons = 1;
      continue;
    }

    superinfo.riotshielddata.switchingweapons = 0;

    if(shieldstate == "planted") {
      continue;
    }

    if(msg == "weapon_change") {
      heldwpn = self.currentweapon;

      if(weapon_utility::isriotshield(heldwpn)) {
        function_13aa3f3ec2e98b17("using");
        continue;
      }

      function_13aa3f3ec2e98b17("stowed");
    }
  }
}

function function_d7aadf292727fed0(var_11a782884c575e09, isblocked, doorother, door, deployposition, deployangles) {
  if(var_11a782884c575e09 == "equip_deploy_succeeded" && isDefined(deployposition) && isDefined(deployangles)) {
    var_1f5d041d614cc263 = function_b8a118a5aee7b1db(deployposition);

    if(var_1f5d041d614cc263) {
      shieldplanted = 0;
    } else {
      shieldplanted = tactical_cover::function_81ce766528080691(1, level.riotshieldglobals.supername, door, doorother, !isblocked);

      if(!isDefined(shieldplanted)) {
        shieldplanted = tactical_cover::function_7389707b3775a997(deployposition, deployangles, 1, level.riotshieldglobals.supername);
      }
    }
  } else if(var_11a782884c575e09 == "weapon_deploy_requested") {
    shieldplanted = tactical_cover::function_833ed4e3d5304b27(1, level.riotshieldglobals.supername);
  } else if(var_11a782884c575e09 == "equip_deploy_failed") {
    if(isDefined(door)) {
      shieldplanted = tactical_cover::function_81ce766528080691(1, level.riotshieldglobals.supername, door, doorother, !isblocked);

      if(!isDefined(shieldplanted)) {
        shieldplanted = tactical_cover::function_7389707b3775a997(deployposition, deployangles, 1, level.riotshieldglobals.supername);
      }
    } else {
      shieldplanted = 0;
    }
  }

  if(!shieldplanted) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/tac_cover_cannot_place");
    }

    return;
  }

  if(weapon_utility::isriotshield(self.currentweapon)) {
    inventory_utility::_takeweapon(self.currentweapon);
  }

  inventory::switchtolastweapon();
  function_13aa3f3ec2e98b17("planted");
  level thread battlechatter_mp::trysaylocalsound(self, #"hash_60bb19eb4239891");
}

function function_f04b47166c103042() {
  self endon(#"disconnect");
  self endon(#"hash_a68c227d9c2b3050");

  while(isDefined(self.super) && isDefined(self.super.riotshielddata)) {
    var_9a9d450c5bc5c5f1 = function_5c57f6e5a5c6089e();

    if(!function_c0a2d41a39bef42a(self)) {
      continue;
    }

    shieldstate = function_46f881629e190d94();

    if(shieldstate == "planted") {
      continue;
    }

    if(shieldstate == "using") {
      function_d7aadf292727fed0(var_9a9d450c5bc5c5f1.notifystring, var_9a9d450c5bc5c5f1.isblocked, var_9a9d450c5bc5c5f1.doorother, var_9a9d450c5bc5c5f1.door, var_9a9d450c5bc5c5f1.deployposition, var_9a9d450c5bc5c5f1.deployangles);
    }
  }
}

function function_5c57f6e5a5c6089e() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a68c227d9c2b3050");
  ent = spawnStruct();
  childthread function_d9fccd5379d4e4e0("equip_deploy_succeeded", ent);
  childthread function_d9fccd5379d4e4e0("equip_deploy_failed", ent);
  childthread function_d9fccd5379d4e4e0("weapon_deploy_requested", ent);
  ent waittill(#"returned", isblocked, doorother, door, deployoffset, deployweapon, deployposition, deployangles, hitent, notifystring);
  ent notify(#"die");
  returninfo = spawnStruct();
  returninfo.isblocked = isblocked;
  returninfo.doorother = doorother;
  returninfo.door = door;
  returninfo.deployposition = deployposition;
  returninfo.deployangles = deployangles;
  returninfo.notifystring = notifystring;
  return returninfo;
}

function function_d9fccd5379d4e4e0(notifystring, ent) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a68c227d9c2b3050");
  ent endon(#"die");
  self waittill(notifystring, deployoffset, deployweapon, deployposition, deployangles, hitent, isblocked, doorother, door);
  ent notify(#"returned", isblocked, doorother, door, deployoffset, deployweapon, deployposition, deployangles, hitent, notifystring);
}

function function_3818b1da1550e9b() {
  assert(isDefined(level.riotshieldglobals.superbundle));

  if(level.riotshieldglobals.superbundle.var_70dc92e0d534d8bf == #"scriptable") {
    return;
  }

  shieldplanted = tactical_cover::function_833ed4e3d5304b27(1, level.riotshieldglobals.supername);

  if(!shieldplanted) {
    return 0;
  }

  inventory::switchtolastweapon();
  function_13aa3f3ec2e98b17("planted");
}

function function_1f861534eaef5adc(forcestand, cover, var_f11881d6138f0cc) {
  superinfo = supers_mp::getcurrentsuper();

  if(!isDefined(superinfo)) {
    return false;
  }

  riotshieldbundle = level.riotshieldglobals.superbundle;

  if(!function_c0a2d41a39bef42a(self)) {
    return false;
  }

  riotshielddata = superinfo.riotshielddata;

  if(riotshielddata.switchingweapons || riotshielddata.isdestroyed) {
    return false;
  }

  shieldstate = function_46f881629e190d94();

  if(shieldstate == "planted" && !var_f11881d6138f0cc) {
    return false;
  } else if(shieldstate == "using" && !var_f11881d6138f0cc) {
    function_3818b1da1550e9b();
  } else {
    success = supers_mp::function_a456d0290912f49(riotshieldbundle.skipfirstraise, riotshieldbundle.useimmediate, 1);

    if(success) {
      if(cover) {
        cover hide();
      }

      startstate = riotshielddata.var_b4e85bfa98abc78;
      self setscriptablepartstate("riotShield", startstate, 0);
      function_13aa3f3ec2e98b17("using");

      if(isDefined(cover)) {
        cover riotshield_destroy(1, 0, 0, 1);
      }

      if(forcestand) {
        self setstance("stand");
      }
    } else {
      if(cover) {
        cover show();
      }

      if(var_f11881d6138f0cc) {
        self function_40f7417422e3f78a();
      }

      return false;
    }
  }

  return true;
}

function function_6116dcfff97c70f2() {
  if(hasomnvar("ui_riot_shield_active")) {
    self setclientomnvar("ui_riot_shield_active", 1);
  }
}

function function_b36283ce5ac00c61(cover) {
  self endon(#"death_or_disconnect");
  waittime = getdvarfloat(@ "hash_788317f0ff91feaf", 0.05);
  wait waittime;

  if(isDefined(cover)) {
    cover hide();
  }
}

function function_8858eabaddf0ecdb(superinfo) {
  while(!superinfo.isinuse) {
    waitframe();
  }

  superinfo.usepercent -= 0.001;
  supers_mp::updatesuperuiprogress();
  supers_mp::updatesuperuistate();
}

function function_8e63adad4eb02a65() {
  superinfo = supers_mp::getcurrentsuper();
  return superinfo.riotshielddata;
}

function riotshield_ondamage(damagedata, bonename, var_b655cd50a1b3c4ff) {
  riotshielddata = function_8e63adad4eb02a65();

  if(!isDefined(riotshielddata)) {
    return;
  }

  var_b2e625e39c968112 = damagedata.victim;
  idamage = function_a96046a4e4134b93(damagedata);

  if(var_b2e625e39c968112.isdestroyed) {
    return;
  }

  var_7261570af9133bf5 = riotshielddata.health;
  riotshielddata.health = max(0, riotshielddata.health - idamage);

  if(riotshielddata.health > 0 && riotshielddata.shieldstate == "using") {
    var_7028512267d3d4e8 = damagedata.meansofdeath == "MOD_IMPACT" && weapon_utility::isgrenadeweapon(damagedata.inflictor.weapon_object);

    if(var_7028512267d3d4e8) {
      thread function_c29618bb038166ef(damagedata.inflictor, bonename);
    }
  }

  var_1fef3f0875662791 = riotshielddata.health / riotshielddata.maxhealth;
  self setclientomnvar("ui_riot_shield_health", var_1fef3f0875662791);

  print("<dev string:x265>" + riotshielddata.health);
  print("<dev string:x27a>" + var_1fef3f0875662791);

  part = riotshield_getpartname(bonename, "player");
  function_5d9b4ab3098211f9(var_b2e625e39c968112, riotshielddata.health, var_7261570af9133bf5);
  var_c8a42ec698c03055 = riotshielddata.health <= 0;

  if(!var_b655cd50a1b3c4ff) {
    if(isPlayer(damagedata.attacker)) {
      damagedata.attacker damagefeedback::updatedamagefeedback("hitequip", var_c8a42ec698c03055);
    } else if(isPlayer(damagedata.attacker.owner)) {
      damagedata.attacker.owner damagefeedback::updatedamagefeedback("hitequip", var_c8a42ec698c03055);
    }
  }

  if(var_c8a42ec698c03055 && !riotshielddata.isdestroyed && !var_b655cd50a1b3c4ff) {
    thread function_521c44e6024a9626(riotshielddata);
    level thread battlechatter_mp::trysaylocalsound(self, #"hash_ec571e69466d1969");
  }

  if(var_b655cd50a1b3c4ff) {
    return idamage;
  }
}

function function_39e93dcfc7f5099f() {
  self endon(#"riotshield_unset");
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"disconnect");
  level waittill(#"game_ended");
  shieldstate = function_46f881629e190d94();

  if(shieldstate != "planted") {
    thread function_521c44e6024a9626();
  }
}

function private function_b6b1ee17f840647e(data) {
  data.damage = 1000;
  self dodamage(data.damage, data.attacker.origin, data.attacker, data.objweapon, "MOD_EXPLOSIVE", data.objweapon, "none", undefined, 524288, undefined);
}

function private function_47fb2eed15dc2650() {
  self notify(#"hash_c34eab416e0db96f");
  self endon(#"hash_c34eab416e0db96f");
  self endon(#"riotshield_unset");
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"death_or_disconnect");
  self endon(#"hash_7a30d06bd075573");
  superinfo = supers_mp::getcurrentsuper();
  riotshieldweapon = superinfo.staticdata.useweapon;
  assert(riotshieldweapon, "<dev string:x28a>");

  while(true) {
    self waittill(#"hash_cb446cb1c895467d", victim, einflictor, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir);
    shieldstate = function_46f881629e190d94();
    var_fc5446afbd20b232 = self == einflictor && issameweapon(objweapon, riotshieldweapon) && shieldstate == "using" && player::isreallyalive(victim) && !victim.inlaststand;

    if(!var_fc5446afbd20b232) {
      continue;
    }

    if(victim function_d077af3e85c71b68(idflags)) {
      victim function_d7d6915942fa25cf(vdir);
      rsdata = function_8e63adad4eb02a65();
      challenges::function_4fd386d590e901d8(rsdata, #"hash_c50cf868c6994df3", #"hash_46db65f65cc012a4");
      var_d688e00f6cfaa9e5 = {
        #var_5d07cd20f83ad137: "super_riot_shield", #var_36b1322197cbf723: rsdata, #victim: victim, #attacker: self
      };
      callback::callback(#"hash_bc9881286e7ea276", var_d688e00f6cfaa9e5);
      continue;
    }

    var_a719a2403374919 = getdvarfloat(@ "hash_48a13c106272e865", 250);

    if(!isDefined(vdir)) {
      vdir = einflictor.angles;
    }

    victim utility::knockback_flat(vdir, var_a719a2403374919);
  }
}

function private function_c29618bb038166ef(grenade, bonename) {
  self notify(#"hash_fca829c499da3393");
  self endon(#"hash_fca829c499da3393");
  self endon(#"riotshield_unset");
  self endon(#"hash_a68c227d9c2b3050");
  self endon(#"death_or_disconnect");
  self endon(#"hash_7a30d06bd075573");
  grenade endon(#"death");

  if(!grenade.riotshieldhit) {
    self waittill(#"hash_f87944a3f6b5abe3", grenade);
  }

  var_b75c7d291a65eb1d = {
    #bonename: bonename, #grenade: grenade
  };
  rsdata = function_8e63adad4eb02a65();

  if(!isDefined(rsdata.var_27cd438b634fbb69)) {
    rsdata.var_27cd438b634fbb69 = [];
  }

  rsdata.var_27cd438b634fbb69[rsdata.var_27cd438b634fbb69.size] = var_b75c7d291a65eb1d;

  if(isDefined(grenade) && isPlayer(grenade.owner)) {
    equipmentref = undefined;

    if(isDefined(grenade.equipmentref)) {
      equipmentref = grenade.equipmentref;
    } else if(isDefined(grenade.weapon_name)) {
      equipmentref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
    }

    if(isDefined(equipmentref)) {
      callbackparams = {
        #var_8df1180983085de3: "super_riot_shield", #stuckto: self, #equipmentref: equipmentref, #attacker: grenade.owner
      };
      grenade.owner callback::callback(#"equipment_stuck", callbackparams);
    }
  }
}

function private function_d077af3e85c71b68(idflags) {
  if(!getdvarint(@ "hash_e4e4dadaf3cbb08", 1)) {
    return false;
  }

  if(!(idflags & 131072)) {
    return false;
  }

  if(self.inlaststand) {
    return false;
  }

  return true;
}

function riotshield_getpartname(bonenamehash, riotshieldtype) {
  partname = "";

  if(riotshieldtype == "player") {
    partname = "riotShield";
  } else {
    switch (bonenamehash) {
      case #"hash_1c22f9305b4f0c3b":
      case #"hash_26721430619d71ea":
      case #"hash_2e2d3c3065ba96c2":
      case #"hash_3fb99c306fbb0d7d":
        partname = "rs_top";
      case #"hash_29f6d16e10bf47e":
      case #"hash_17ab4d8bda8ead1b":
      case #"hash_35c1f7af47525564":
      case #"hash_3fa4b44003127c63":
        partname = "rs_mid";
      case #"hash_16f1d3b86e137aa7":
      case #"hash_1a818317f8049c78":
      case #"hash_bb4f515b3987cc1d":
      case #"hash_eb7755bc77313f10":
        partname = "rs_bottom";
        break;
    }
  }

  return partname;
}

function function_5d9b4ab3098211f9(var_b2e625e39c968112, currenthealth, var_7261570af9133bf5) {
  var_396b9878b01ec7ce = function_8496bf4b36d42cb3(var_b2e625e39c968112, currenthealth, var_7261570af9133bf5);

  if(var_396b9878b01ec7ce < 1) {
    return;
  }

  function_50b18ed0d697df0b(var_b2e625e39c968112, var_396b9878b01ec7ce);
}

function function_e68729c449289baf(partname) {
  assert(isDefined(level.riotshieldglobals) && isDefined(level.riotshieldglobals.partdata), "<dev string:x2be>");
  return level.riotshieldglobals.partdata[partname];
}

function function_f233cc6a59bc237b() {
  superinfo = supers_mp::getcurrentsuper();

  if(!(isDefined(superinfo) && isDefined(superinfo.riotshielddata))) {
    return;
  }

  if(superinfo.riotshielddata.var_9eb81559fd412929) {
    self shellshock(superinfo.riotshielddata.var_2a985f8909c778e, superinfo.riotshielddata.var_f5fe006d633134bc);
  }
}

function private function_b1517a0d4bbbae07() {
  table = [];
  table["using"] = 2;
  table["planted"] = 3;
  table["stowed"] = 4;
  level.riotshieldglobals.var_94f77b63b96a6952 = table;
}

function private function_c0a2d41a39bef42a(player) {
  state = player function_46f881629e190d94();

  if(!isnullweapon(player getheldoffhand())) {
    return false;
  } else if(player playermount() >= 0.1) {
    return false;
  } else if(player::function_b74144f42a797c3(player)) {
    return false;
  } else if(!player val::get("supers") && state != "using") {
    return false;
  } else if(!player isonground()) {
    return false;
  } else if(player issprintsliding()) {
    return false;
  } else if(player isswimming()) {
    return false;
  } else if(!player::isreallyalive(player)) {
    return false;
  }

  return true;
}

function private function_b8a118a5aee7b1db(targetpos) {
  foreach(volume in level.riotshieldglobals.var_5e19ffcf3ef6920e.volumes) {
    if(ispointinvolume(targetpos + (0, 0, 8), volume)) {
      return true;
    }
  }

  foreach(trigger in level.riotshieldglobals.var_5e19ffcf3ef6920e.triggers) {
    if(ispointinvolume(targetpos + (0, 0, 8), trigger)) {
      return true;
    }
  }

  foreach(struct in level.riotshieldglobals.var_5e19ffcf3ef6920e.structs) {
    if(!(isDefined(struct.radius) && isDefined(struct.height) && isDefined(struct.origin))) {
      continue;
    }

    radiussquared = squared(struct.radius);
    zmin = struct.origin[2] - 8;
    zmax = zmin + struct.height;
    var_8f9009e7fe87802 = targetpos[2] >= zmin && targetpos[2] <= zmax;

    if(var_8f9009e7fe87802 && distance2dsquared(struct.origin, targetpos) < radiussquared) {
      return true;
    }
  }

  return false;
}

function function_70e2467b3bae012d(struct) {
  shield = spawn("script_model", struct.origin);
  shield.angles = struct.angles;
  shield setModel("projectile_rex_me_riotshield");
  shield.var_fc746a5bf85a02aa = 1;
  collision = riotshield_spawncollision(shield);
  shield validatecollision(collision, level.riotshieldcollision);
  shield setscriptablepartstate("plant", "on", 1);
  shield setscriptablepartstate("riotShield", "new", 0);
  shield utility::callsharedfunc(#"hash_e47b78903231fa83", #"hash_34f9d09235c7b7df", &function_7539d19b473e5d97, 1);
  collision.var_dca5218fd6116164 = shield;
  shield.collision = collision;
  shield.isriotshield = 1;
  shield.deletefunc = &riotshield_destroy;
  shield.var_df7a1b82191a68cf = &riotshield_destroy;
  shield.elevatordoorsclosecallback = &riotshield_destroy;
  shield weapon::registermine();
  shield.weapon_object = level.riotshieldglobals.weaponobj;
  shield enableplayermarks(#"equipment");
  shield function_6e85f33b6992916f();
  shield.var_3ba224b3bddf3819 = struct;
}

function function_a56c34b9a48c2917(vehicle) {
  bundle = level.riotshieldglobals.superbundle;
  vehicleref = vehicle vehicle::get_ref();

  foreach(struct in bundle.var_726f06a086414ea4) {
    if(getxhashasset(struct.vehicleref) == vehicleref) {
      return false;
    }
  }

  return true;
}

function private function_7ed9d2f13789486a() {
  setdvarifuninitialized(@ "hash_a4749d7e740142b2", 0);

  while(true) {
    var_fdf145b769f00166 = getdvarint(@ "hash_a4749d7e740142b2");

    if(var_fdf145b769f00166 != 0) {
      foreach(player in level.players) {
        if(player ishost()) {
          riotshielddata = player.super.riotshielddata;

          if(isDefined(riotshielddata)) {
            player function_521c44e6024a9626(riotshielddata);
          }
        }
      }

      setDvar(@ "hash_a4749d7e740142b2", 0);
    }

    waitframe();
  }
}

function private function_866d37f5a18f02c4(riotshielddata) {
  if(!riotshielddata.owner challenges::challengesenabledforplayer() || !isPlayer(riotshielddata.owner)) {
    return;
  }

  challenges::function_4fd386d590e901d8(riotshielddata, #"hash_c50cf868c6994df3", #"hash_dcb6d24229296bd3");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_riot_shield", #var_36b1322197cbf723: riotshielddata, #var_ed563b14e3256429: riotshielddata.owner
  };
  callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);
}