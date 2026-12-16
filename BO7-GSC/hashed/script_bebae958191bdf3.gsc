/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bebae958191bdf3.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace namespace_e7fa5e4c729395a9;

function init() {
  level.StatLimits = [];
  disabled = getdvarint(@ "hash_52a5dffcb887f372", 0) != 0;
  level.StatLimits[#"hash_354a8bd48a879532"] = disabled ? 0 : getmatchrulesdata("statLimits", "rankXP");
  level.StatLimits[#"hash_6a64ead6b4d2d135"] = disabled ? 0 : getmatchrulesdata("statLimits", "kills");
  level.StatLimits[#"hash_30e13322b4e775d7"] = disabled ? 0 : getmatchrulesdata("statLimits", "headshots");
  level callback::add(#"player_connect", &onplayerconnect);
}

function onplayerconnect(params) {
  if(!isDefined(self.pers[#"hash_354a8bd48a879532"])) {
    self.pers[#"hash_354a8bd48a879532"] = 0;
  }

  if(!isDefined(self.pers[#"hash_6a64ead6b4d2d135"])) {
    self.pers[#"hash_6a64ead6b4d2d135"] = 0;
  }

  if(!isDefined(self.pers[#"hash_30e13322b4e775d7"])) {
    self.pers[#"hash_30e13322b4e775d7"] = 0;
  }
}

function function_786dbe2a266243b2(stat, value) {
  assert(isDefined(level.StatLimits[stat]));

  if(level.StatLimits[stat] == 0) {
    return value;
  }

  return min(value, level.StatLimits[stat]);
}

function function_608486f90656f2f7(stat) {
  assert(isDefined(level.StatLimits[stat]));

  if(level.StatLimits[stat] == 0) {
    return false;
  }

  value = self.pers[stat];
  return level.StatLimits[stat] < value;
}