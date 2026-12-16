/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1a7a046d8c150ec.gsc
*********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_301c1c47ac7cc7e6;

function private autoexec __init__system__() {
  system::register(#"hash_8e84f63d42f235dd", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"lava_pool", #"create", &function_ce8c749c8a5098a);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"lava_pool", #"hash_8cebbcca8d2f6a77", &function_c7236459bbcac7eb);
}

function function_c7236459bbcac7eb() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("lava_pool");

  foreach(hazard in var_20eee2a5921c6537) {
    function_ce8c749c8a5098a(hazard);
  }
}

function function_ce8c749c8a5098a(trap, var_d8cb42de70d3ce43) {
  if(!isDefined(trap.radius)) {
    trap.radius = 30;
  }

  if(!isDefined(trap.pitch)) {
    trap.pitch = 45;
  }

  if(!isDefined(trap.var_de3b8203c9fca52c)) {
    trap.var_de3b8203c9fca52c = 10;
  }

  if(!isDefined(trap.weapon)) {
    trap.weapon = makeweapon("sat_la_ztron_lava_pool");
  }

  trap.debug = getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1;

  trap thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(0);
  trap thread function_751be4312e0d507f();
}

function function_751be4312e0d507f() {
  self endon(#"destroy_hazard");
  minwait = 5;
  maxwait = 10;

  while(true) {
    thread lava_pool_burst();
    interval = randomfloatrange(minwait, maxwait);
    level utility::waittill_notify_or_timeout("lava_pool_burst", interval);
  }
}

function lava_pool_burst() {
  level endon(#"lava_pool_burst");
  self endon(#"destroy_hazard");
  radius = self.radius;
  pitch = self.pitch;
  origin = self.origin;
  weapon = self.weapon;
  var_de3b8203c9fca52c = self.var_de3b8203c9fca52c;

  while(var_de3b8203c9fca52c > 0) {
    var_225c47ed965eb1ef = vectorNormalize(anglesToForward((pitch * -1 + randomfloatrange(-5, 5), randomfloatrange(0, 360), 0)));
    var_3dd459468dd60be2 = origin + vectornormalize2(var_225c47ed965eb1ef) * randomfloatrange(0, radius);

    if(self.debug) {
      level thread namespace_9b1aa3bb57fcf203::drawline(var_3dd459468dd60be2, var_3dd459468dd60be2 + var_225c47ed965eb1ef * radius, 5, (1, 0, 0));
      level thread namespace_9b1aa3bb57fcf203::drawsphere(var_3dd459468dd60be2, 10, 5, (1, 1, 0));
    }

    magicbullet(weapon, var_3dd459468dd60be2, var_3dd459468dd60be2 + var_225c47ed965eb1ef * 1000);
    var_de3b8203c9fca52c--;
    wait 0.1;
  }
}