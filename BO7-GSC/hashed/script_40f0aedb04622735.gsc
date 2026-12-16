/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40f0aedb04622735.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\gametypes\common;
#using scripts\mp\utility\player;
#using scripts\mp\weapons;

#namespace specialty_plateless_speed;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_plateless_speed", &function_4a3b60d6dff35432, &function_47b8d37fdb73c56f, []);
  }
}

function function_4a3b60d6dff35432() {
  thread function_4a1b92af6c9ef6ca();
}

function function_47b8d37fdb73c56f() {
  self notify(#"hash_7f5ee4b27b7bf737");
}

function function_da131cf0a990cce9() {
  var_6d7cd151fbd9a9c0 = self.armorhealth >= self.maxarmorhealth;
  speedmod = getdvarfloat(@ "hash_92b99fca4785273", 0.1);
  var_8327890ff4f1a28 = player::isreallyalive(self);

  if(!var_6d7cd151fbd9a9c0) {
    if(!common::function_8ff835bf23198a0("platelessSpeedMod")) {
      common::function_ac4bf3256b2545e3("platelessSpeedMod", speedmod);
    }
  } else if(common::function_8ff835bf23198a0("platelessSpeedMod")) {
    common::function_d85a92c557ea5a52("platelessSpeedMod");
  }

  if(var_8327890ff4f1a28) {
    weapons::updatemovespeedscale();
  }
}

function function_4a1b92af6c9ef6ca() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_7f5ee4b27b7bf737");

  while(true) {
    function_da131cf0a990cce9();
    self waittill(#"hash_800da8403a24e215");
  }
}