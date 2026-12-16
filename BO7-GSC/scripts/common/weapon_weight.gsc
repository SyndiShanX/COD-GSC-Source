/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\weapon_weight.gsc
********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\weapon;

#namespace weapon_weight;

function main() {
  if(!level.gamemodebundle.weaponweightenabled) {
    return;
  }

  if(common_inventory::inventory_isenabled()) {
    return;
  }

  if(utility::issharedfuncdefined(#"inventory", #"isbackpackinventoryenabled")) {
    if([[utility::getsharedfunc(#"inventory", #"isbackpackinventoryenabled")]]()) {
      return;
    }
  }

  if(getdvarint(@ "hash_627262dcb37d25cc", 1) == 1) {
    return;
  }

  if(function_4042d2fbe6237835(#"hash_b5e67d5d645fe7cf")) {
    return;
  }

  function_69377f91f68050ba();
  callback::add(#"player_spawned", &function_b7787b46a29386f7);
}

function function_69377f91f68050ba() {
  level.weaponweightdata = [];
  level.weaponweightdata["weapon_melee"] = 1;
  level.weaponweightdata["weapon_melee2"] = 1.2;
  level.weaponweightdata["none"] = 1.2;
  level.weaponweightdata["other"] = 1;
  level.weaponweightdata["weapon_pistol"] = 1;
  level.weaponweightdata["weapon_smg"] = 0.97;
  level.weaponweightdata["weapon_shotgun"] = 0.94;
  level.weaponweightdata["weapon_assault"] = 0.91;
  level.weaponweightdata["weapon_battle"] = 0.88;
  level.weaponweightdata["weapon_dmr"] = 0.85;
  level.weaponweightdata["weapon_lmg"] = 0.82;
  level.weaponweightdata["weapon_sniper"] = 0.8;
  level.weaponweightdata["weapon_projectile"] = 0.8;
  level.weaponweightdata["thrown_weapon"] = makeweapon("thrown_gun_mp");
}

function function_b7787b46a29386f7(params) {
  if(isbot(self)) {
    return;
  }

  while(!isDefined(self getcurrentweapon()) || isnullweapon(self getcurrentweapon())) {
    waitframe();
  }

  thread monitorstowedweapon();
}

function function_2581b822eb5995ce(currentweapon, stowedweapon) {
  assert(isDefined(currentweapon), "<dev string:x24>");
  assert(isDefined(stowedweapon), "<dev string:x24>");
  currentweapongroup = weapon::getweapongroup(currentweapon);
  stowedweapongroup = weapon::getweapongroup(stowedweapon);

  if(weapon::isfistweapon(currentweapon)) {
    currentweapongroup = "none";
  }

  if(weapon::isfistweapon(stowedweapon)) {
    stowedweapongroup = "none";
  }

  if(!isDefined(currentweapongroup)) {
    stowedweapongroup = "none";
  }

  if(!isDefined(stowedweapongroup)) {
    stowedweapongroup = "none";
  }

  stowedspeedscale = level.weaponweightdata[stowedweapongroup];
  currentspeedscale = level.weaponweightdata[currentweapongroup];
  assert(isDefined(stowedspeedscale) && isDefined(currentspeedscale), "<dev string:x7f>");
  return (stowedspeedscale + currentspeedscale) / 2;
}

function monitorstowedweapon() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self setmovespeedscale(1);

  while(true) {
    thread function_82ad22a6be6d74d9();
    thread monitorweapondrop();
    thread monitorweaponswitch();
    thread monitorweapontaken();
    self waittill(#"hash_1f86b41765b96a12");
  }
}

function function_d5815467fabcaf2d(currentweapon, stowedweapon) {
  if(function_36c4a8d1304f4e6(currentweapon, stowedweapon) && !function_75be82d698cb7348()) {
    function_47bfcb31cb08ffc3("light");
    self function_ba8b16da87122fda();
    return;
  }

  if(function_13eb9249b9e34fe1(currentweapon, stowedweapon) && !function_f860627878773a39()) {
    function_47bfcb31cb08ffc3("heavy");
    self function_2abd146d184f861d();
    return;
  }

  if(function_2443820bfb188bd1(currentweapon, stowedweapon) && !function_848d61bdd7f414cb()) {
    self function_35fa0c39ca92f465();
    function_47bfcb31cb08ffc3("normal");
  }
}

function function_2443820bfb188bd1(currentweapon, stowedweapon) {
  return !function_13eb9249b9e34fe1(currentweapon, stowedweapon) && !function_36c4a8d1304f4e6(currentweapon, stowedweapon);
}

function function_ca5198ddf83eb0c0(oldstate, newstate) {
  if(oldstate == "light") {
    if(isDefined(self.perks["specialty_weight_swift"])) {
      perk::removeperk("specialty_weight_swift");
    }
  } else if(oldstate == "heavy") {
    if(isDefined(self.perks["specialty_weight_encumbered"])) {
      perk::removeperk("specialty_weight_encumbered");
    }
  }

  if(newstate == "light") {
    perk::giveperk("specialty_weight_swift");
    return;
  }

  if(newstate == "heavy") {
    perk::giveperk("specialty_weight_encumbered");
  }
}

function function_47bfcb31cb08ffc3(newstate) {
  oldstate = self.var_35b5c86afd1d89eb;
  self.var_35b5c86afd1d89eb = newstate;
  function_ca5198ddf83eb0c0(oldstate, newstate);
}

function function_75be82d698cb7348() {
  return self.var_35b5c86afd1d89eb == "light";
}

function function_f860627878773a39() {
  return self.var_35b5c86afd1d89eb == "heavy";
}

function function_848d61bdd7f414cb() {
  return self.var_35b5c86afd1d89eb == "normal";
}

function function_36c4a8d1304f4e6(currentweapon, stowedweapon) {
  return function_f55536dad3881b54(currentweapon) && function_f55536dad3881b54(stowedweapon);
}

function function_13eb9249b9e34fe1(currentweapon, stowedweapon) {
  return function_902e613be120c8c4(currentweapon) && function_902e613be120c8c4(stowedweapon);
}

function function_f55536dad3881b54(weapon) {
  weapongroup = weapon::getweapongroup(weapon);

  switch (weapongroup) {
    case #"hash_34340d457a63e7f1":
    case #"hash_86b11ac21f992552":
    case #"hash_a1f27f97be15d620":
    case #"hash_db653a4972b3c13b":
      return 1;
    case #"hash_f4cd588fc5c3d2d5":
      if(weapon::isfistweapon(weapon)) {
        return 1;
      } else {
        return 0;
      }
    default:
      return 0;
  }
}

function function_902e613be120c8c4(weapon) {
  weapongroup = weapon::getweapongroup(weapon);

  switch (weapongroup) {
    case #"hash_bef5ec0b3e197ae":
    case #"hash_16cf6289ab06bd30":
    case #"hash_47368bc0d2ef1565":
    case #"hash_8af0086b038622b5":
    case #"hash_9d18adab1b65a661":
    case #"hash_ab10f9c080fe4faf":
    case #"hash_c095d67337b1f5a1":
    case #"hash_dd616da0b395a0b0":
      return 1;
    default:
      return 0;
  }
}

function monitorweapondrop() {
  self endon(#"hash_1f86b41765b96a12");
  self waittill(#"weapon_dropped");
  self notify(#"hash_1f86b41765b96a12");
}

function monitorweaponswitch() {
  self endon(#"hash_1f86b41765b96a12");
  self waittill(#"weapon_change");
  self notify(#"hash_1f86b41765b96a12");
}

function monitorweapontaken() {
  self endon(#"hash_1f86b41765b96a12");
  self waittill(#"weapon_taken");
  self notify(#"hash_1f86b41765b96a12");
}

function function_82ad22a6be6d74d9() {
  self notify(#"hash_358930b6c5a1a9ce");
  self endon(#"hash_358930b6c5a1a9ce");
  self endon(#"death_or_disconnect");
  self endon(#"hash_1f86b41765b96a12");
  wait 1;
  currentweapon = self getcurrentweapon();
  stowedweapon = function_d075734b7e1796fe(currentweapon);

  if(function_2a8a7e7172de3285(currentweapon, stowedweapon)) {
    function_d5815467fabcaf2d(currentweapon, stowedweapon);
  }
}

function function_2a8a7e7172de3285(currentweapon, stowedweapon) {
  return !function_274626703e8be7e1(currentweapon) && !function_274626703e8be7e1(stowedweapon);
}

function monitorweaponthrow() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_b26c227ce6749c3c");
  self endon(#"hash_b26c227ce6749c3c");

  while(true) {
    success = function_5edebffd1ee04768();

    if(!success) {
      continue;
    }

    if(!isalive(self)) {
      continue;
    }

    if(self isthrowinggrenade()) {
      continue;
    }

    fwdvelocity = getdvarint(@ "hash_f8a1a4bd815c29d6", 2300);
    upvelocity = getdvarint(@ "hash_c969401c8c8c438c", 900);
    rightvelocity = getdvarint(@ "hash_6ca568f473c39feb", 0);
    weaponobj = self.currentweapon;
    curweapon = self dropitem(weaponobj);
    nextweapon = function_d075734b7e1796fe(weaponobj);
    inventory_utility::forcevalidweapon(nextweapon);

    if(!isDefined(curweapon)) {
      continue;
    }

    itemcenterofmass = curweapon physics_getentitycenterofmass();

    if(isDefined(itemcenterofmass)) {
      itemcenterofmass = itemcenterofmass["unscaled"];
    } else {
      itemcenterofmass = curweapon.origin;
    }

    velocityvector = (0, 0, 0);
    velocityvector += anglesToForward(self getplayerangles()) * fwdvelocity;
    velocityvector += anglestoup(self getplayerangles()) * upvelocity;
    velocityvector += anglestoright(self getplayerangles()) * rightvelocity;
    weaponangles = curweapon gettagangles("tag_flash", 1);

    if(!isDefined(weaponangles)) {
      weaponangles = curweapon.angles;
    }

    weaponangles = vectortoangles(anglestoleft(weaponangles));
    curweapon.angles = weaponangles;
    curweapon physicslaunchserveritem(itemcenterofmass, velocityvector);
    reductionamount = getdvarfloat(@ "hash_c114337411a669ce", 0.4);
    bodyid = curweapon physics_getbodyid(0);
    bodyangvel = physics_getbodyangvel(bodyid) * reductionamount;
    physics_setbodyangvel(bodyid, bodyangvel[0], bodyangvel[1], bodyangvel[2]);
    curweapon.owner = self;
    curweapon.isweaponent = 1;
    curweapon thread function_1422a0e609164fcb();
    curweapon thread function_329acf2d40a4169d();

    curweapon thread function_527431dbab63070f();
  }
}

function function_1422a0e609164fcb() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_493c3be42ca77ec3");
  self endon(#"hash_b26c227ce6749c3c");
  setDvar(@ "hash_951759aeea8e4651", self getentitynumber());
  self.var_1751c24f154e61e9 = 0;
  self.velocity = (0, 0, 0);

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    if(!isDefined(self.lastorigin)) {
      self.lastorigin = self.origin;
    }

    if(self.lastorigin == self.origin) {
      self.var_1751c24f154e61e9++;
    } else {
      self.var_1751c24f154e61e9 = 0;
      self.velocity = self.origin - self.lastorigin;
      self.lastorigin = self.origin;
    }

    waitframe();
  }
}

function weaponent_ismoving() {
  if(!isDefined(self.velocity)) {
    self.velocity = (0, 0, 0);
  }

  if(!isDefined(self.var_1751c24f154e61e9)) {
    self.var_1751c24f154e61e9 = 0;
  }

  return self.var_1751c24f154e61e9 < 3;
}

function function_329acf2d40a4169d() {
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_493c3be42ca77ec3");
  self endon(#"hash_b26c227ce6749c3c");

  while(true) {
    self waittill(#"touch", ent);
    print(ent);

    if(!weaponent_ismoving()) {
      return;
    }

    if(player_utility::playersareenemies(ent, self.owner)) {
      ent dodamage(1, self.origin, self.owner, self, "MOD_RIFLE_BULLET", level.weaponweightdata["thrown_weapon"]);
      thread function_1f9aa14f6efedd97(ent);
      self notify(#"hash_493c3be42ca77ec3");
    }
  }
}

function function_1f9aa14f6efedd97(victim) {
  itemcenterofmass = self physics_getentitycenterofmass();

  if(isDefined(itemcenterofmass)) {
    itemcenterofmass = itemcenterofmass["unscaled"];
  } else {
    itemcenterofmass = self.origin;
  }

  velocityvector = (0, 0, 0);
  var_68b4d61823e0eb55 = utility::flatten_vector(victim.origin - self.origin);
  horizontaldir = vectorNormalize(var_68b4d61823e0eb55) * -1;
  verticaldir = (0, 0, 1);
  directionvec = vectorcross(horizontaldir, verticaldir);
  fwdvelocity = getdvarint(@ "hash_80fc8b66727e455b", 575);
  upvelocity = getdvarint(@ "hash_5fe48f197d41a48b", 450);
  rightvelocity = getdvarint(@ "hash_6aba3378104e2482", 0);
  velocityvector = (directionvec[0] * fwdvelocity, directionvec[1] * rightvelocity, directionvec[2] * upvelocity);
  weaponangles = self gettagangles("tag_flash", 1);

  if(!isDefined(weaponangles)) {
    weaponangles = self.angles;
  }

  weaponangles = vectortoangles(anglestoleft(weaponangles));
  self.angles = weaponangles;
  self physicslaunchserveritem(itemcenterofmass, velocityvector);
  reductionamount = getdvarfloat(@ "hash_c114337411a669ce", 0.4);
  bodyid = self physics_getbodyid(0);
  bodyangvel = physics_getbodyangvel(bodyid) * reductionamount;
  physics_setbodyangvel(bodyid, bodyangvel[0], bodyangvel[1], bodyangvel[2]);
}

function function_d075734b7e1796fe(curweapon) {
  if(!isDefined(self.equippedweapons)) {
    return;
  }

  if(!isDefined(curweapon)) {
    return;
  }

  retweapon = undefined;

  foreach(weapon in self.equippedweapons) {
    if(!isDefined(weapon)) {
      continue;
    }

    if(!weapon::iscacprimaryorsecondary(weapon) && !weapon::isfistweapon(weapon)) {
      continue;
    }

    if(curweapon.basename == weapon.basename) {
      continue;
    }

    if(function_274626703e8be7e1(weapon)) {
      continue;
    }

    retweapon = weapon;
    break;
  }

  if(!isDefined(retweapon) || isnullweapon(retweapon)) {
    retweapon = level.defaultfist;
    inventory_utility::_giveweapon(retweapon);
  }

  return retweapon;
}

function function_274626703e8be7e1(objweapon) {
  if(!isDefined(objweapon)) {
    return false;
  }

  if(weapon::isunderwaterweapon(objweapon) || weapon::isclimbweapon(objweapon)) {
    return true;
  }

  return false;
}

function function_5edebffd1ee04768() {
  childthread function_931d9e9c0553c884();
  childthread function_bab335091acfdaa0();
  self waittill(#"weaponThrowCmd", msg);
  self notifyonplayercommandremove("weaponThrowController", "+actionslot 2");
  self notifyonplayercommandremove("weaponThrowKBM", "weapon_inspect");
  return msg == "success";
}

function function_931d9e9c0553c884() {
  self endon(#"weaponThrowCmd");
  self notifyonplayercommand("weaponThrowKBM", "weapon_inspect");
  self waittill(#"weaponThrowKBM");
  self notify(#"weaponThrowCmd", "success");
}

function function_bab335091acfdaa0() {
  self endon(#"weaponThrowCmd");
  self notifyonplayercommand("weaponThrowController", "+actionslot 2");
  msg = utility::function_f87fb88f9c5add54(["weaponThrowController"], ["weaponThrowCmd"], 0.75);
  self notify(#"weaponThrowCmd", msg);
}

function function_59e580eaf8854be2(var_ab9ec058017ae13, var_2d0993b24a32cf26, time) {
  level endon(#"game_ended");
  ent = spawnStruct();
  ent.threads = 0;

  foreach(endonnotify in var_2d0993b24a32cf26) {
    self endon(endonnotify);
  }

  foreach(stringnotify in var_ab9ec058017ae13) {
    childthread utility::waittill_string_no_endon_death(stringnotify, ent);
    ent.threads++;
  }

  while(ent.threads) {
    if(ent.threads == 1) {
      if(isDefined(time)) {
        ent childthread utility::timeout_struct(time);
        ent waittill(#"returned", msg);

        if(msg == "timeout") {
          self notify(#"hash_c3884f38d7f57aaf", "timeout");
        } else {
          self notify(#"hash_c3884f38d7f57aaf", "success");
        }

        ent.threads--;
      }

      continue;
    }

    ent waittill(#"returned", message);
    ent.threads--;
  }

  ent notify(#"die");
}

function function_527431dbab63070f() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"hash_b26c227ce6749c3c");

  setdevdvarifuninitialized(@ "hash_5b1da1bb2986067d", 0);

  cacheddvarvalue = 0;

  while(true) {
    if(!weaponent_ismoving()) {
      return;
    }

    currentdvarval = getdvarint(@ "hash_5b1da1bb2986067d", 0);

    if(currentdvarval != cacheddvarvalue) {
      if(currentdvarval == 1) {
        self.owner dodamage(10, self.origin, self.owner, self, "<dev string:xd4>", level.weaponweightdata["<dev string:xe5>"]);
      }

      cacheddvarvalue = currentdvarval;
    }

    wait 0.25;
  }
}

# /