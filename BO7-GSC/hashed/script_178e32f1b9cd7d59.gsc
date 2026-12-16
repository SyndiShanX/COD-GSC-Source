/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_178e32f1b9cd7d59.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace skill_armor_upgrade;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"armor_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"armor_upgrade", #"hash_8b7b39470f2518c2", &function_c0b208094095448);
  utility::registersharedfunc(#"armor_upgrade", #"hash_4aa03f4559ac50a5", &function_6c74751fd7faec6f);
}

function function_c0b208094095448(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0) {
    if(utility::issharedfuncdefined(#"ob_armor", #"give_armor")) {
      self[[utility::getsharedfunc(#"ob_armor", #"give_armor")]](var_337abaf6a67108d0.var_4b73c136896b176b);
    } else {
      self.platecarrierlevel = var_337abaf6a67108d0.var_4b73c136896b176b;
      self.maxarmorhealth = self.platecarrierlevel * level.var_1bfbe247e8d32b1b;
      armor::setarmorhealth(self.maxarmorhealth);
    }

    return true;
  }

  return false;
}

function function_6c74751fd7faec6f(var_337abaf6a67108d0) {
  var_cd17cbf06d9d82db = 1;

  if(level.var_1e9e024bcfca2274) {
    var_cd17cbf06d9d82db = level.var_1e9e024bcfca2274.var_794dfc5af7dde3a0;
  } else if(isDefined(level.var_b53174d3e41fb5da)) {
    var_cd17cbf06d9d82db = level.var_b53174d3e41fb5da;
  }

  if(utility::issharedfuncdefined(#"ob_armor", #"give_armor")) {
    self[[utility::getsharedfunc(#"ob_armor", #"give_armor")]](var_cd17cbf06d9d82db);
  } else {
    self.platecarrierlevel = var_cd17cbf06d9d82db;
    self.maxarmorhealth = self.platecarrierlevel * level.var_1bfbe247e8d32b1b;

    if(self.armorhealth > self.maxarmorhealth) {
      armor::setarmorhealth(self.maxarmorhealth);
    }
  }

  return true;
}