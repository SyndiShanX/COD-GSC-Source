/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper\zombie_viper_leap_attack.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_d3d2247fc4b502f7;

function function_dac9152f7581d586() {
  namespace_f0563419ebc8af00::function_a546b564e51125f();
}

function init() {
  namespace_f0563419ebc8af00::function_6d2fd2ce4f250de7();
  thread function_85140bf7907cff79();
  thread function_df19c57a27d37868();
}

function function_442ca7a890390ccb(taskid, params) {
  assert(self.enemy);

  foreach(player in level.players) {
    if(player vehicle::is_in_vehicle()) {
      if(distancesquared(player.origin, self.enemy.origin) < 4000000) {
        return false;
      }
    }
  }

  var_f69827bbfb33eb2b = self.enemy getentityvelocity();
  gravity = getgravity();
  var_3ebd6449f93036c3 = (var_f69827bbfb33eb2b[0], var_f69827bbfb33eb2b[1], 0);
  var_9b2074841dc5ff3f = self.enemy.origin + var_3ebd6449f93036c3 * 1.167;
  var_4b2ce735265d99f8 = var_9b2074841dc5ff3f - self.origin;
  var_40e646eff3a1011a = (var_4b2ce735265d99f8[0], var_4b2ce735265d99f8[1], 0);
  var_68e2834572008705 = length(var_4b2ce735265d99f8);
  var_7460036ecf97c1ad = clamp(var_68e2834572008705, self._blackboard.var_7a0ed1d8a025653, self._blackboard.var_6dc50e9edbfedf79);
  range = self._blackboard.var_6dc50e9edbfedf79 - self._blackboard.var_7a0ed1d8a025653;
  fraction = (var_7460036ecf97c1ad - self._blackboard.var_7a0ed1d8a025653) / range;
  var_b8abe4a54b492360 = math::lerp(self._blackboard.var_ed8e43492e9992f3, self._blackboard.var_93c0b68a5d2543c5, fraction);
  var_56824d0cdb420bc5 = function_7c5e5df2de8967bf(var_40e646eff3a1011a, var_3ebd6449f93036c3, var_b8abe4a54b492360);
  var_b9c1820fa83d0c2e = var_9b2074841dc5ff3f + var_f69827bbfb33eb2b * var_56824d0cdb420bc5;
  var_b7ed01cdc20ed8cf = navtrace(self.enemy.origin, var_b9c1820fa83d0c2e, self, 1);
  var_b9c1820fa83d0c2e = var_b7ed01cdc20ed8cf["position"];
  angle = math::anglebetweenvectorsunit(vectornormalize2(self.origin - self.enemy.origin), vectornormalize2(var_3ebd6449f93036c3));
  var_37fa6688249e2016 = math::remap(angle, 0, 180, 100, 200);
  var_273d5beb82f57260 = var_b9c1820fa83d0c2e - self.origin;
  var_51cc1f09d2a6f12c = length2d(var_273d5beb82f57260);
  var_8715145d4d2d1b09 = min(var_51cc1f09d2a6f12c - var_37fa6688249e2016, self._blackboard.var_6dc50e9edbfedf79);
  var_78b9f9eaceced753 = var_51cc1f09d2a6f12c - var_8715145d4d2d1b09;
  var_81fb3094c65c6b09 = var_b9c1820fa83d0c2e - vectornormalize2(var_273d5beb82f57260) * var_78b9f9eaceced753;
  var_7cc25b1fa79f682b = var_81fb3094c65c6b09 - self.origin;

  if(vectordot(var_7cc25b1fa79f682b, anglesToForward(self.angles)) <= 0) {
    return false;
  }

  var_b7ed01cdc20ed8cf = navtrace(var_b9c1820fa83d0c2e, var_81fb3094c65c6b09, self, 1);
  var_81fb3094c65c6b09 = var_b7ed01cdc20ed8cf["position"];

  if(var_b7ed01cdc20ed8cf["fraction"] < 1) {
    var_de25f678797ad8a3 = distance2dsquared(var_81fb3094c65c6b09, var_b9c1820fa83d0c2e);

    if(var_de25f678797ad8a3 < var_37fa6688249e2016 * var_37fa6688249e2016) {
      return false;
    }
  }

  vehicles = vehicle_getarrayinradius(var_81fb3094c65c6b09, 750, 500);

  if(vehicles.size > 0) {
    return false;
  }

  var_81fb3094c65c6b09 = self function_351cbae8705f818b(var_81fb3094c65c6b09, (0, 0, 0), 0);

  if(!isDefined(var_81fb3094c65c6b09) || self function_115ace7999b27fd4(var_81fb3094c65c6b09)) {
    return false;
  }

  self._blackboard.var_497e751941b50bed = var_81fb3094c65c6b09;
  return true;
}

function private function_7c5e5df2de8967bf(var_53fbcf1a49783ec0, var_f69827bbfb33eb2b, var_c48250f39231b640) {
  var_eeb1c9ff86bfe35e = vectordot(var_53fbcf1a49783ec0, var_53fbcf1a49783ec0);
  var_eeb1cdff86bfec2a = vectordot(var_53fbcf1a49783ec0, var_f69827bbfb33eb2b);
  vv = vectordot(var_f69827bbfb33eb2b, var_f69827bbfb33eb2b);
  a = vv - var_c48250f39231b640 * var_c48250f39231b640;
  b = 2 * var_eeb1cdff86bfec2a;
  c = var_eeb1c9ff86bfe35e;

  if(abs(a) < 0.001) {
    if(abs(b) < 0.001) {
      return 0;
    }

    t = c * -1 / b;

    if(t > 0.001) {
      return t;
    }

    return 0;
  }

  d = b * b - 4 * a * c;

  if(d < 0) {
    return 0;
  }

  var_cb3a6dba2ce4e037 = sqrt(d);
  t1 = (b * -1 - var_cb3a6dba2ce4e037) / 2 * a;
  t2 = (b * -1 + var_cb3a6dba2ce4e037) / 2 * a;

  if(t1 > 0.001 && t2 > 0.001) {
    return min(t1, t2);
  } else if(t1 > 0.001) {
    return t1;
  } else if(t2 > 0.001) {
    return t2;
  }

  return 0;
}

function private function_85140bf7907cff79() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_ae62ee347dfb1207");

    if(isPlayer(self.enemy)) {
      self.var_43acac8796301e81 = self.enemy;
    }

    self.var_542134bab16723fb = self.var_a13bed1ac47e1b2c;
    self.var_a13bed1ac47e1b2c = 1;
    val::set("viper_leap_attack", "disallow_stun", 1);
    val::set("viper_leap_attack", "stunned", 0);
    val::set("viper_leap_attack", "pain", 0);
    val::set("viper_leap_attack", "special_pain", 0);
    utility::function_32b24db3127bff40("thruster", "on");
    thread function_1987d50560eafec5();
  }
}

function private function_df19c57a27d37868() {
  self endon(#"death");

  while(true) {
    self waittill(#"leap_attack_end");
    self.var_43acac8796301e81 = undefined;
    self.var_a13bed1ac47e1b2c = self.var_542134bab16723fb;
    self.var_542134bab16723fb = undefined;
    val::reset_all("viper_leap_attack");
  }
}

function private function_1987d50560eafec5() {
  self endon(#"death");
  var_4d2f69921a511cef = self.origin[2];
  timeout = gettime() + 3000;

  while(self.origin[2] >= var_4d2f69921a511cef && gettime() <= timeout) {
    var_4d2f69921a511cef = self.origin[2];
    wait 0.1;
  }

  utility::function_32b24db3127bff40("thruster", "off");
  self waittill(#"leap_landed");
  utility::function_32b24db3127bff40("thruster", "landed");
}