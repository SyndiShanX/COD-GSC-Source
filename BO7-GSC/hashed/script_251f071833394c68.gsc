/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_251f071833394c68.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_a2c34b6f27e5d4c0;

function autoexec function_2ef3aea04ea8b661() {
  if(!isDefined(level.var_4cc1197dd650913a)) {
    level.var_4cc1197dd650913a = [];
  }

  level.var_4cc1197dd650913a[level.var_4cc1197dd650913a.size] = &function_a37e9d415e584466;
}

function function_a37e9d415e584466() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");

  if(self.model != "body_opforce_juggernaut_basebody") {
    return;
  }

  if(isDefined(level.var_ff3f2f5b40e913e)) {
    [[level.var_ff3f2f5b40e913e]](self);
  }

  function_3d43db1b4ec4ec95("left_arm", 100, ["left_arm_upper", "left_arm_lower", "left_hand"]);
  function_3d43db1b4ec4ec95("right_arm", 100, ["right_arm_upper", "right_arm_lower", "right_hand"]);

  if(!isDefined(self.var_85111bb9ad8b0dba)) {
    self.var_85111bb9ad8b0dba = [];
  }

  self.var_85111bb9ad8b0dba[self.var_85111bb9ad8b0dba.size] = &function_6fa1aea24290f3de;
}

function private function_6fa1aea24290f3de(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname) {
  function_fc4a7aeb5190a46f(self.damagelocation, idamage);
}

function private function_3d43db1b4ec4ec95(name, health, parts) {
  data = spawnStruct();
  data.health = health;
  data.var_dbf6a757b9c79abd = 0;

  if(!isDefined(self.damagedata)) {
    self.damagedata = [];
  }

  self.damagedata[name] = data;

  if(!isDefined(self.var_31f42eb699b146dd)) {
    self.var_31f42eb699b146dd = [];
  }

  foreach(part in parts) {
    self.var_31f42eb699b146dd[part] = name;
  }
}

function private function_fc4a7aeb5190a46f(location, dmg) {
  if(!isDefined(self.var_31f42eb699b146dd[location])) {
    return;
  }

  name = self.var_31f42eb699b146dd[location];
  data = self.damagedata[name];
  data.health -= dmg;

  if(data.health <= 0 && !data.var_dbf6a757b9c79abd) {
    self setscriptablepartstate(name, "dmg", 1);
    data.var_dbf6a757b9c79abd = 1;
  }
}