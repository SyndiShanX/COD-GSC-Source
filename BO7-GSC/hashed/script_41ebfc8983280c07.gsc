/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_41ebfc8983280c07.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3d2c5588152a774f;

function private autoexec __init__system__() {
  system::register(#"hash_123d5a5b0ea951c0", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_270838ed4fd5716e", #"explosive", &function_a3e10cb868818fa8);
  utility::registersharedfunc(#"hash_9977cea9e8e46540", #"explosive", &utility::always_true);
  utility::registersharedfunc(#"hash_c0543f4480543c68", #"explosive", &function_c5b39721baa42b17);
}

function private function_a3e10cb868818fa8(var_43afd42204b001ce) {}

function private function_c5b39721baa42b17(var_43afd42204b001ce, dropposition, dropdestination, dropangles, initialvelocity, var_e9a9d186782e327b = 1) {
  level endon(#"game_ended");
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  assert(isDefined(var_9515ae8f5098529b.packagemodel), "<dev string:x24>");
  var_34c4831ed7ed76cf = spawn("script_model", dropposition);
  var_34c4831ed7ed76cf.angles = dropangles ?? (0, 0, 0);
  var_34c4831ed7ed76cf setModel(var_9515ae8f5098529b.packagemodel);
  var_34c4831ed7ed76cf.spawnorigin = dropposition;
  launchvelocity = initialvelocity ?? (0, 0, 0);

  if(!var_e9a9d186782e327b) {
    var_34c4831ed7ed76cf.var_fe2a17068a3c0fa6 = &function_e9cf037fbca20abb;
    var_34c4831ed7ed76cf.var_1967d030207bed9d = launchvelocity;
    var_34c4831ed7ed76cf.var_2282b030b6510534 = 0;
    var_34c4831ed7ed76cf.var_2282b130b6510767 = 0;
    var_34c4831ed7ed76cf.var_2282b230b651099a = 0;
  } else {
    var_34c4831ed7ed76cf physicslaunchserver((0, 0, 0), launchvelocity);
    var_34c4831ed7ed76cf physics_registerforcollisioncallback();
  }

  var_34c4831ed7ed76cf thread namespace_9f3964457e09acb7::function_4c121ea2c29854e8(var_43afd42204b001ce);
  var_34c4831ed7ed76cf namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_f35f0e2b6123474f", var_43afd42204b001ce);
  var_34c4831ed7ed76cf thread function_8a4927e9ae203aaf(var_43afd42204b001ce);
  return var_34c4831ed7ed76cf;
}

function private function_e9cf037fbca20abb() {
  launchvelocity = self.var_1967d030207bed9d;
  var_2bcba263e70c41db = self.var_2282b030b6510534;
  var_2bcba163e70c3fa8 = self.var_2282b130b6510767;
  var_2bcba463e70c4641 = self.var_2282b230b651099a;
  self.var_fe2a17068a3c0fa6 = undefined;
  self.var_1967d030207bed9d = undefined;
  self.var_2282b030b6510534 = undefined;
  self.var_2282b130b6510767 = undefined;
  self.var_2282b230b651099a = undefined;
  self unlink();
  self physicslaunchserver((0, 0, 0), launchvelocity);
  self physics_registerforcollisioncallback();
  bodyid = self physics_getbodyid(0);
  physics_setbodyangvel(bodyid, var_2bcba263e70c41db, var_2bcba163e70c3fa8, var_2bcba463e70c4641);
}

function private function_8a4927e9ae203aaf(var_43afd42204b001ce) {
  var_34c4831ed7ed76cf = self;
  level endon(#"game_ended");
  var_34c4831ed7ed76cf endon(#"death");
  var_34c4831ed7ed76cf function_af20b74bbd0b55f5();
  var_34c4831ed7ed76cf utility::function_7c10ea82c1e305b8("explosion", "exploding");
  waitframe();
  var_34c4831ed7ed76cf delete();
}

function private function_af20b74bbd0b55f5() {
  utility::waittill_any_timeout(8, "collision");
}