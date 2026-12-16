/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d5d9f0ae0c15f06.gsc
**********************************************/

#using script_35a342a0af11a9c1;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_764cab28b23ab290;
#using scripts\common\system;

#namespace namespace_4285c5b23a8f58a6;

function private autoexec __init__system__() {
  system::register(#"hash_a1441c7bb7f8059f", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"oil_tank", #"create", &function_93cd6ca71dc217bf);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"oil_tank", #"hash_8cebbcca8d2f6a77", &function_57bda777bf0205e1);
}

function function_57bda777bf0205e1() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("oil_tank");

  foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
    function_93cd6ca71dc217bf(var_4d080f710fb8349e);
  }
}

function private function_93cd6ca71dc217bf(trap, var_d8cb42de70d3ce43) {
  toks = strtok(trap.script_parameters, ";");
  assert(toks.size >= 2);
  trap.var_580ae9dd05ea6be6 = int(toks[0]);
  trap.spawninterval = int(toks[1]);
  trap.var_5c7045e7177d7a6f = namespace_52aba2f352ef9408::function_95ca81ff822c3de4(trap.target, #targetname);
  trap thread function_e3fee0d34101fa43();

  thread function_479d3bb29828dc90(trap.var_5c7045e7177d7a6f);
}

function private function_e3fee0d34101fa43() {
  level waittill(#"round_begin");
  level endon(#"round_over");
  wait self.var_580ae9dd05ea6be6;

  while(true) {
    function_523b5f47349fbb5e(self.origin, self.angles);
    wait self.spawninterval;
  }
}

function private function_523b5f47349fbb5e(origin, angles) {
  barrel = namespace_7c9376fb917a244d::function_e0487994b82811eb("decor_barrels_gameplay_flammable_ztron", undefined, origin, angles, 1, 1, 8, 1);
  barrel physicslaunchserver(barrel.origin, (0, 0, 0));
  barrel thread function_b0cac7cfb2f1aeda();
  barrel thread function_860972ff8abce409(self.var_5c7045e7177d7a6f);
}

function private function_860972ff8abce409(var_5c7045e7177d7a6f) {
  self notify(#"hash_3c5969c4c467e45e");
  self endon(#"hash_3c5969c4c467e45e");
  self endon(#"death");

  if(!isDefined(var_5c7045e7177d7a6f)) {
    return;
  }

  while(true) {
    if(self istouching(var_5c7045e7177d7a6f)) {
      halfsize = function_decb653c5689e4ca(self.model);
      var_bee4ee0748f25a22 = self.origin + rotatevector((0, 0, halfsize[2]), self.angles);
      forward = anglesToForward(var_5c7045e7177d7a6f.angles);
      self physicslaunchserver(var_bee4ee0748f25a22, function_db83cdd1ef7e7f4c(forward));
      self setscriptablepartstate(#"rotate", #"on");
      break;
    }

    waitframe();
  }
}

function private function_db83cdd1ef7e7f4c(var_6f33643872b0dbe7) {
  force = randomfloatrange(1500, 2000);
  var_7c21cdf8c2ea49a = randomfloatrange(-45, 45);
  var_9732cd3a88ee5678 = rotatevector(var_6f33643872b0dbe7, (0, var_7c21cdf8c2ea49a, 0));
  var_9732cd3a88ee5678 *= force;
  return var_9732cd3a88ee5678;
}

function private function_b0cac7cfb2f1aeda() {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");
  waitframe();
  self delete();
}

function private delete_trigger(barrel) {
  self endon(#"death");
  thread namespace_52aba2f352ef9408::function_f7544bfa701db406(barrel);
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");
  self delete();
}

function private function_e27f90a4bb069b21(barrel) {
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(isDefined(barrel)) {
      barrel dodamage(100, barrel.origin);
    }
  }
}

function private function_479d3bb29828dc90(trigger) {
  trigger endon(#"death");

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /