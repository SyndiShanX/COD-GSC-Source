/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\aitype.gsc
**************************************/

#using scripts\aitypes\assets;
#using scripts\common\ai_settings;

#namespace aitype;

function main(aitype, aitypescriptbundle, selectedcharacter, weaponstruct) {
  self.aitypeid = function_43b5ed5a14a56573(#"aitype", getxhashasset(aitype));

  if(aitypescriptbundle.subclass != "") {
    self.subclass_scriptbundle = getscriptbundle(hashcat(%"hash_138dab78b1b28a0f", aitypescriptbundle.subclass));
    self.subclass = self.subclass_scriptbundle.name;
  }

  if(aitypescriptbundle.healthbarsettings != "") {
    self.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", aitypescriptbundle.healthbarsettings);
    healthbarbundle = getscriptbundle(aitypescriptbundle.healthbarsettings);

    if(isDefined(healthbarbundle)) {
      if(healthbarbundle.supporthealthbar) {
        self.var_24954f14e27b448d = 1;
      }

      if(healthbarbundle.supportnameplate) {
        self.var_80bfd8beda20e707 = 1;
      }

      if(!healthbarbundle.hidedisplayname && healthbarbundle.randomdisplayname && healthbarbundle.displaynamelist.size > 0) {
        self.nameindex = randomintrange(1, healthbarbundle.displaynamelist.size);
      }

      self.var_6f21c22a420f0038 = healthbarbundle.var_6f21c22a420f0038;
    }
  }

  self.behaviortreeasset = getxhashasset(aitypescriptbundle.behaviortreeasset);

  if(aitypescriptbundle.var_383c189719f73ccf != "") {
    self.aishootstyle = aitypescriptbundle.var_383c189719f73ccf;
  }

  self.asmasset = aitypescriptbundle.animationstatemachine;

  if(aitypescriptbundle.zombieaisetting != "") {
    self.zombieaisetting = aitypescriptbundle.zombieaisetting;
  }

  assign_weapons(aitypescriptbundle, weaponstruct);

  if(aitypescriptbundle.var_aab5beb67c1704ec) {
    self.var_aab5beb67c1704ec = 1;

    if(isDefined(aitypescriptbundle.var_2a0bcfaae7400f6f) && isDefined(aitypescriptbundle.var_959d9bf0d800e404)) {
      self.var_2a0bcfaae7400f6f = aitypescriptbundle.var_2a0bcfaae7400f6f;
      self.var_959d9bf0d800e404 = aitypescriptbundle.var_959d9bf0d800e404;
    }
  }

  assert(isDefined(selectedcharacter) && isDefined(level.fncharacter[selectedcharacter]), "<dev string:x24>" + (isDefined(selectedcharacter) ? getxhashsourcename(selectedcharacter) : "<dev string:x76>") + "<dev string:x80>");
  [[level.fncharacter[selectedcharacter]]]();

  if(aitypescriptbundle.aisettingsbundle != "") {
    ai_settings::init_ai_settings(aitypescriptbundle.aisettingsbundle);
  }
}

function assign_weapons(aitypescriptbundle, weaponstruct) {
  grenadeweaponhash = undefined;

  if(aitypescriptbundle.grenadeweapon && aitypescriptbundle.grenadeweapon != "") {
    grenadeweaponhash = getxhash(aitypescriptbundle.grenadeweapon);
  }

  if(isDefined(grenadeweaponhash) && isDefined(level.var_f01c6045bb80112f[grenadeweaponhash])) {
    self.grenadeweapon = level.var_f01c6045bb80112f[grenadeweaponhash];
    self.grenadeammo = aitypescriptbundle.grenadeammo;
  } else {
    self.grenadeweapon = nullweapon();
    self.grenadeammo = 0;
  }

  if(isDefined(weaponstruct.primaryweaponhash) && isDefined(level.var_f01c6045bb80112f[weaponstruct.primaryweaponhash])) {
    self.weapon = level.var_f01c6045bb80112f[weaponstruct.primaryweaponhash];
  } else {
    self.weapon = nullweapon();
  }

  if(isDefined(weaponstruct.secondaryweaponhash) && isDefined(level.var_f01c6045bb80112f[weaponstruct.secondaryweaponhash])) {
    self.secondaryweapon = level.var_f01c6045bb80112f[weaponstruct.secondaryweaponhash];
  } else {
    self.secondaryweapon = nullweapon();
  }

  if(isDefined(weaponstruct.sidearmweaponhash) && isDefined(level.var_f01c6045bb80112f[weaponstruct.sidearmweaponhash])) {
    self.sidearm = level.var_f01c6045bb80112f[weaponstruct.sidearmweaponhash];
    return;
  }

  self.sidearm = nullweapon();
}

function precache(aitype, aitypescriptbundle, weaponstruct) {
  foreach(charactertype in aitypescriptbundle.charactertypes) {
    if(charactertype.character == "") {
      continue;
    }

    assert(isDefined(level.fncharacterprecache[getxhashasset(charactertype.character)]), "<dev string:x83>" + charactertype.character + "<dev string:x80>");
    [[level.fncharacterprecache[getxhashasset(charactertype.character)]]]();
  }

  foreach(characterlist in aitypescriptbundle.characterlists) {
    if(characterlist.characterlistname == "" || !isDefined(characterlist.charactertypes)) {
      continue;
    }

    foreach(charactertype in characterlist.charactertypes) {
      if(charactertype.character == "") {
        continue;
      }

      assert(isDefined(level.fncharacterprecache[getxhashasset(charactertype.character)]), "<dev string:x83>" + charactertype.character + "<dev string:x80>");
      [[level.fncharacterprecache[getxhashasset(charactertype.character)]]]();
    }
  }

  assets::setup_asset(aitypescriptbundle.unittype);
  thread setup_weapons(weaponstruct, aitypescriptbundle, aitype);
}

function validate_weapon(aitype, rootname, attachments, camo, reticle, variantid) {
  if(![[level.aivalidateweapon]](rootname, attachments, camo, reticle, variantid)) {
    assertmsg("<dev string:xd7>" + aitype + "<dev string:xe0>" + rootname);
    return false;
  }

  return true;
}

function setup_weapons(weaponstruct, aitypescriptbundle, aitype) {
  if(aitypescriptbundle.validmode != "SP") {
    while(!(isDefined(level.weaponmapdata) && isDefined(level.aibuildweapon))) {
      waitframe();
    }
  }

  if(!isDefined(level.var_f01c6045bb80112f)) {
    level.var_f01c6045bb80112f = [];
  }

  foreach(weapon in weaponstruct.weaponlist) {
    if(!isDefined(level.var_f01c6045bb80112f[weapon.weaponhash])) {
      if(isDefined(weapon.attachments)) {
        attachments = weapon.attachments;
      } else if(aitypescriptbundle.validmode == "SP") {
        attachments = [];
      } else {
        attachments = ["none", "none", "none", "none", "none", "none"];
      }

      if(aitypescriptbundle.validmode == "SP") {
        level.var_f01c6045bb80112f[weapon.weaponhash] = makeweapon(weapon.weaponname, attachments);
        continue;
      }

      if(validate_weapon(aitype, weapon.weaponname, attachments, "camo_none", "none")) {
        level.var_f01c6045bb80112f[weapon.weaponhash] = [[level.aibuildweapon]](weapon.weaponname, attachments, "camo_none", "none");
      }
    }
  }

  if(isDefined(aitypescriptbundle.grenadeweapon)) {
    grenadeweaponhash = getxhash(aitypescriptbundle.grenadeweapon);

    if(!isDefined(level.var_f01c6045bb80112f[grenadeweaponhash])) {
      defaultattachments = aitypescriptbundle.grenadeweapon == "" ? undefined : getweapondefaultattachments(aitypescriptbundle.grenadeweapon);
      level.var_f01c6045bb80112f[grenadeweaponhash] = makeweapon(aitypescriptbundle.grenadeweapon, defaultattachments);
    }
  }
}