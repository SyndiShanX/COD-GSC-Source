/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_271fba8ee976dfce.gsc
**********************************************/

#using script_17ecb46df92fab1;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damage;
#using scripts\mp\mp_agent_damage;

#namespace namespace_5de3ad267e3fd237;

function function_8b56cedb720d230c() {
  level namespace_afd630c962d60666::function_a04a87ce2edcdd82();
}

function function_37c842ffd11cc4a0(var_e39f05514bc5a668, activity_instance) {
  var_3aa6f02606391e5a = spawn("script_model", var_e39f05514bc5a668.origin);
  var_3aa6f02606391e5a.angles = var_e39f05514bc5a668.angles;
  var_3aa6f02606391e5a setModel("wc::t10_electronics_satellite_uplink_station_router_big_01_ob_scriptable");
  var_3aa6f02606391e5a setCanDamage(0);
  var_3aa6f02606391e5a.var_802e5cc2ac5910f1 = 1;
  var_3aa6f02606391e5a.maxhealth = var_e39f05514bc5a668.health;
  var_3aa6f02606391e5a.var_ff41aba15eadee14 = var_e39f05514bc5a668.var_ff41aba15eadee14;
  var_3aa6f02606391e5a setscriptablepartstate(#"body", #"idle");
  var_3aa6f02606391e5a.var_c7896a0e87e22039 = activity_instance;

  var_3aa6f02606391e5a thread function_215b66d6f4f0275d();

  if(!isDefined(level.ob.cysts)) {
    level.ob.cysts = [];
  }

  level.ob.cysts[level.ob.cysts.size] = var_3aa6f02606391e5a;
  return var_3aa6f02606391e5a;
}

function function_6670c8de4d0bed14() {
  if(!function_7fdd36701255c7f7()) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(self.var_5d734959ab304d53) {
    self.var_5d734959ab304d53 namespace_afd630c962d60666::function_a08f109bc062fffe();
    self.var_5d734959ab304d53 = undefined;
  }

  if(level.ob.cysts && arraycontains(level.ob.cysts, self)) {
    level.ob.cysts = arrayremove(level.ob.cysts, self);
  }

  function_a1700068a70913a2();
  damage::monitordamageend();
  calloutmarkerping::function_608710c894185549();
  self delete();
}

function function_3369c062236b8a16(callback, activity_instance) {
  if(!isDefined(activity_instance.var_70768078873213e8)) {
    activity_instance.var_70768078873213e8 = [];
  }

  activity_instance.var_70768078873213e8 = arraycombineunique(activity_instance.var_70768078873213e8, [callback]);
}

function function_dae173aeb1a50001(callback, activity_instance) {
  if(!activity_instance.var_70768078873213e8) {
    return;
  }

  activity_instance.var_70768078873213e8 = arrayremove(activity_instance.var_70768078873213e8, callback);
}

function function_1b3295e0d1284b54() {
  if(!function_7fdd36701255c7f7()) {
    assertmsg("<dev string:x4e>");
    return;
  }

  if(!self.var_5acc8d3f9541a9e4) {
    utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "locked_in_firewall");
    self.var_5acc8d3f9541a9e4 = 1;
  }

  if(!self.var_157e39728edf76ee) {
    level utility::callsharedfunc(#"vision_pulse", #"hash_73baeda3c430f3b3", self);
    self.var_157e39728edf76ee = 1;
  }

  self.is_active = 1;
  self.var_66a78d4707b60b51 = undefined;
  thread damage::monitordamage(self.maxhealth, "hitequip", &function_b266d61b865ee2bc, &function_6432b8679955eeba);
  self setscriptablepartstate(#"body", #"active");
}

function function_7c7ddc535d76d0ab() {
  if(!function_7fdd36701255c7f7()) {
    assertmsg("<dev string:x7a>");
    return 0;
  }

  return self.is_active;
}

function function_a08f109bc062fffe() {
  if(!function_7fdd36701255c7f7()) {
    assertmsg("<dev string:x7a>");
    return 0;
  }

  if(!self.var_5d734959ab304d53) {
    return;
  }

  self.var_5d734959ab304d53 namespace_afd630c962d60666::function_a08f109bc062fffe();
}

function function_8babea4f625910ad() {
  function_ce6374e74b5e267f(1);
}

function function_9a9e820bb3bf9112(b_show) {
  if(!function_7fdd36701255c7f7()) {
    assertmsg("<dev string:x7a>");
    return;
  }

  state = b_show ? #"show" : #"hide";
  self setscriptablepartstate(#"outline", state);
}

function private function_7fdd36701255c7f7() {
  return self.var_802e5cc2ac5910f1;
}

function private function_b266d61b865ee2bc(damage_data) {
  function_ce6374e74b5e267f(0);
}

function private function_ce6374e74b5e267f(var_46159e2772b2df4) {
  self.is_active = undefined;
  self.var_66a78d4707b60b51 = undefined;
  function_a1700068a70913a2();
  function_9a9e820bb3bf9112(0);

  if(level.ob.cysts && arraycontains(level.ob.cysts, self)) {
    level.ob.cysts = arrayremove(level.ob.cysts, self);
  }

  damage::monitordamageend();
  self setscriptablepartstate(#"body", #"destroyed");
  calloutmarkerping::function_608710c894185549();

  if(self.var_c7896a0e87e22039.var_70768078873213e8) {
    foreach(callback in self.var_c7896a0e87e22039.var_70768078873213e8) {
      self[[callback]](self.var_c7896a0e87e22039, var_46159e2772b2df4);
    }
  }
}

function private function_a1700068a70913a2() {
  if(self.var_5acc8d3f9541a9e4) {
    utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
    self.var_5acc8d3f9541a9e4 = undefined;
  }

  if(self.var_157e39728edf76ee) {
    level utility::callsharedfunc(#"vision_pulse", #"hash_38470c19fcaf5542", self);
    self.var_157e39728edf76ee = undefined;
  }
}

function private function_6432b8679955eeba(var_fde66ed81def4412) {
  damage = damage::modifydamage(var_fde66ed81def4412);
  var_874df1d395fe4aa0 = var_fde66ed81def4412.objweapon.var_25b0062cbe4d9c99 == #"black_hat_sat_mp";

  if(var_874df1d395fe4aa0) {
    return damage;
  }

  if(damage > 0 && mp_agent_damage::function_dc9f82a74577dbd9()) {
    mp_agent_damage::function_eb8ba16055d6da7c(var_fde66ed81def4412.attacker, self, "none", var_fde66ed81def4412.var_99c3515eb9f97ce0, var_fde66ed81def4412.objweapon, damage, var_fde66ed81def4412.point, 0, undefined, 0, 0);
  }

  if(!self.var_66a78d4707b60b51) {
    function_b6314e90da277a0b(var_fde66ed81def4412.attacker);
    self.var_66a78d4707b60b51 = 1;
  }

  return damage;
}

function private function_b6314e90da277a0b(attacker) {
  var_6a8d4a050bec2b5a = ["shock", "turret", "explosive"];
  count = function_1af7ff603fe4c1fe();

  for(i = 0; i < count; i++) {
    var_cdffe119ed60d14d = utility::array_random(var_6a8d4a050bec2b5a);
    spawn_target = self;
    spawn_points = self.var_ff41aba15eadee14;

    if(spawn_points.size) {
      spawn_target = spawn_points[i % spawn_points.size];
    }

    path_array = [spawn_target.origin];

    if(!isDefined(self.var_5d734959ab304d53)) {
      self.var_5d734959ab304d53 = spawnStruct();
    }

    self.var_5d734959ab304d53 thread namespace_afd630c962d60666::function_b6314e90da277a0b(var_cdffe119ed60d14d, spawn_target, path_array, undefined, undefined, 0);
  }
}

function private function_1af7ff603fe4c1fe() {
  return 2;
}

function private function_215b66d6f4f0275d() {
  self notify(#"hash_d02f2a6ef758d864");
  self endon(#"hash_d02f2a6ef758d864");

  if(!getdvarint(@ "hash_c2105dfb5c840eff", 0)) {
    return;
  }

  self endon(#"death");

  if(self.var_c7896a0e87e22039) {
    self.var_c7896a0e87e22039 endon(#"all_firewalls_destroyed");
  }

  while(!level.players[0]) {
    wait 1;
  }

  me = level.players[0];
  me endon(#"death_or_disconnect");

  while(true) {
    waitframe();
    var_af90626db0b1871d = isDefined(self.damagetaken) ? self.maxhealth - self.damagetaken : 0;
    var_6406b411db6be5c4 = var_af90626db0b1871d > 0;
    color = self.is_active ? var_6406b411db6be5c4 ? (0, 1, 0) : (1, 0, 0) : (0.75, 0.75, 0.75);
    line(me.origin, self.origin, color);
    sphere(self.origin, 10, color);

    if(self.is_active) {
      print3d(self.origin + (0, 0, 20), var_af90626db0b1871d, color, 1, 0.5, 1, 1);
    }
  }
}

# /