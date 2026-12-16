/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cc7edad3d14d7bf.gsc
*********************************************/

#using script_26449e17ccb5e71b;
#using script_380ce71bf263d28b;
#using scripts\mp\zm\zm_utility.gsc;
#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using script_489951dd86bc3532;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_350e41717c58f4d1;

function private autoexec __init__system__() {
  system::register(#"ztron_hazard_electric", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"elec_pole", #"create", &function_5af93e037365b05e);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"elec_pole", #"hash_8cebbcca8d2f6a77", &function_69787e8ad98dba91);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pole_warning", "evt_ztron_hazard_pole_warning");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pole_lp", "evt_ztron_hazard_pole_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pole_on", "evt_ztron_hazard_pole_on");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pole_off", "evt_ztron_hazard_pole_off");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_pole_impact", "evt_ztron_hazard_pole_impact");
}

function function_732223363bd67390() {
  self notify(#"hash_3e0d9dc33e9d5097");
  self endon(#"hash_3e0d9dc33e9d5097");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  utility::waittill_any_ents(self, "destroy_hazard", level, "destroy_hazard_pole");
  self.var_55df108f2dacbc35 = 1;

  if(self.var_d8cb42de70d3ce43) {
    level.ztron.var_2112ccb034c41d2c = arrayremove(level.ztron.var_2112ccb034c41d2c, self);
  }

  if(isDefined(self.script_models)) {
    foreach(model in self.script_models) {
      model notify(#"destroy_hazard");

      if(isDefined(model)) {
        if(isDefined(model.trigger)) {
          model.trigger delete();
        }

        stopFXOnTag(model.var_2b250b983872f1b2, model, "tag_origin");
        stopFXOnTag(model.var_7c6c1fd5e7ec0b2, model, "tag_origin");
        stopFXOnTag(model.var_1dba663bc5f6951d, model, "tag_origin");
        namespace_c6844df2197438db::function_7f6675ec960961b3(model);
        waitframe();
        model delete();
      }
    }

    self.script_models = undefined;
  }

  self.var_55df108f2dacbc35 = undefined;
}

function function_5af93e037365b05e(trap, page = 0, origin, angles) {
  if(page) {
    level.ztron.var_2112ccb034c41d2c[level.ztron.var_2112ccb034c41d2c.size] = trap;
    return;
  }

  var_f9cd5cbcdb7bf574 = function_26b48882ff839ed7(trap, 0, origin, angles);

  if(isDefined(var_f9cd5cbcdb7bf574)) {
    level.ztron.var_ff5202686403351d[level.ztron.var_ff5202686403351d.size] = var_f9cd5cbcdb7bf574;
    return var_f9cd5cbcdb7bf574;
  }
}

function function_52058b3337155884() {
  level.ztron.var_ff5202686403351d = function_5713d46873b29625(level.ztron.var_ff5202686403351d);
  return level.ztron.var_ff5202686403351d.size;
}

function function_69787e8ad98dba91() {
  level.ztron.var_2112ccb034c41d2c = [];
  level.ztron.var_ff5202686403351d = [];

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_1b3355af7191771 = level.ztron.roundnumber;

    if(level.ztron.var_821569a51a0437ae) {
      var_1b3355af7191771 = level.ztron.roundnumber * 4;
    }

    if(var_1b3355af7191771 < 5) {
      return;
    }

    var_bcd141dd4c00004 = clamp(1 + randomint(2 + int((var_1b3355af7191771 - 4) / 5)), 1, 40);
    var_bcd141dd4c00004 = int(var_bcd141dd4c00004);
    var_118838b2087a4957 = level.ztron.var_9b6f9b0f3846ad94.var_74dcc18e9abdfa37;

    if(var_bcd141dd4c00004 > var_118838b2087a4957) {
      var_bcd141dd4c00004 = var_118838b2087a4957;
    }

    if(var_bcd141dd4c00004 <= 0) {
      return;
    }
  }

  var_97b7d72700b3b67b = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("elec_pole");

  if(var_97b7d72700b3b67b.size == 0) {
    return;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    while(var_bcd141dd4c00004) {
      trap = var_97b7d72700b3b67b[randomint(var_97b7d72700b3b67b.size)];

      if(trap.var_55df108f2dacbc35) {
        waitframe();
        continue;
      }

      var_bcd141dd4c00004--;
      radius = isDefined(trap.radius) ? int(trap.radius) : 85;
      origin = trap.origin + (randomintrange(radius * -1, radius), randomintrange(radius * -1, radius), 0);

      if(isDefined(origin)) {
        function_5af93e037365b05e(trap, 0, origin);
      }
    }
  }
}

function function_26b48882ff839ed7(trap, var_d8cb42de70d3ce43 = 0, origin = trap.origin, angles) {
  if(!isDefined(angles)) {
    if(isDefined(trap)) {
      angles = trap.angles;
    }

    if(!isDefined(angles)) {
      angles = (0, 0, 0);
    }
  }

  var_4d080f710fb8349e = utility::spawn_model(%"sat_zm_ztron_props_electrical_pole", origin, angles);

  if(isDefined(var_4d080f710fb8349e)) {
    var_4d080f710fb8349e notsolid();
    var_4d080f710fb8349e.isoneshot = 1;
    var_4d080f710fb8349e.var_2b250b983872f1b2 = utility::getfx("ztron_hazard_electric_trap_red");
    var_4d080f710fb8349e.var_7c6c1fd5e7ec0b2 = utility::getfx("ztron_hazard_electric_trap_green");
    var_4d080f710fb8349e.var_1dba663bc5f6951d = utility::getfx("ztron_hazard_electric_trap_active");
    var_4d080f710fb8349e thread function_a0f9049cde7e10aa(trap);

    if(isDefined(trap)) {
      if(!isDefined(trap.script_models)) {
        trap.script_models = [];
      }

      trap.script_models[trap.script_models.size] = var_4d080f710fb8349e;
    }
  } else {
    return;
  }

  if(isDefined(trap)) {
    trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
    trap thread function_732223363bd67390();
  }

  return var_4d080f710fb8349e;
}

function function_a0f9049cde7e10aa(trap) {
  self endon(#"death", #"destroy_hazard");
  self.active = 0;
  stopFXOnTag(self.var_2b250b983872f1b2, self, "tag_origin");
  playFXOnTag(self.var_7c6c1fd5e7ec0b2, self, "tag_origin");

  while(true) {
    wait randomfloatrange(5, 15);
    stopFXOnTag(self.var_7c6c1fd5e7ec0b2, self, "tag_origin");
    playFXOnTag(self.var_2b250b983872f1b2, self, "tag_origin");
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pole_warning", undefined, self);
    wait 2;
    stopFXOnTag(self.var_2b250b983872f1b2, self, "tag_origin");
    playFXOnTag(self.var_1dba663bc5f6951d, self, "tag_origin");
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pole_on", undefined, self);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pole_lp", undefined, self);
    self.active = 1;
    thread function_d45a1859f2009909(trap);
    wait randomfloatrange(4, 10);
    self.active = 0;
    namespace_c6844df2197438db::function_7f6675ec960961b3(self);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pole_off", undefined, self);
    stopFXOnTag(self.var_1dba663bc5f6951d, self, "tag_origin");
    playFXOnTag(self.var_7c6c1fd5e7ec0b2, self, "tag_origin");
  }
}

function function_d45a1859f2009909(trap) {
  self endon(#"death", #"destroy_hazard");

  while(isDefined(self) && self.active) {
    if(!isDefined(self.trigger)) {
      trigger_radius = trap.trigger_radius ?? 32;
      trigger_height = trap.trigger_height ?? 150;
      self.trigger = spawn("noent_volume_trigger_rotatable_radius", self.origin, 0, trigger_radius, trigger_height);
      self.trigger.angles = trap.angles ?? (0, 0, 0);
      self.trigger thread namespace_52aba2f352ef9408::function_36239518d8da65f0(self, "death");

      if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
        self.trigger thread namespace_9b1aa3bb57fcf203::drawtrigger();
      }
    }

    result = self.trigger zm_utility::function_1c9c2fe2e9936f90(0.25);

    if(isstring(result) && result == "timeout") {
      continue;
    }

    if(isDefined(result)) {
      if(!isDefined(result.ztron)) {
        continue;
      }

      if(result.var_3729e99427f12e73) {
        continue;
      }

      if(result.var_c74f88d55ddb2df0) {
        continue;
      }

      if(!isDefined(result.ztron.var_94870e86c4278904)) {
        result.ztron.var_94870e86c4278904 = 0;
      }

      curtime = gettime();

      if(curtime < result.ztron.var_94870e86c4278904) {
        continue;
      }

      playFXOnTag(utility::getfx("ztron_hazard_electric"), result, "tag_origin");

      if(result.ztron.var_1bcec1b9cd2716d8) {
        continue;
      }

      if(isPlayer(result) && result.ztron.var_2588c7465d7536b2 & 1024) {
        if(result issprintsliding()) {
          continue;
        }
      }

      result.ztron.var_94870e86c4278904 = curtime + 1500;
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_pole_impact", self.origin);

      if(isPlayer(result) || result vehicle::is_vehicle()) {
        result dodamage(result.health + 100, result.origin, self, self, "MOD_ELEMENTAL_ELEC");
        continue;
      }

      if(result tagexists("j_spine4")) {
        namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("ztron_hazard_electric_shock"), result, "j_spine4");
      }

      if(result tagexists("j_eyeball_le")) {
        namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("ztron_hazard_electric_shock_eyes"), result, "j_eyeball_le");
      }

      namespace_b477ed59276103f8::function_a2884eba34f8ea6b(utility::getfx("ztron_hazard_electric_shock_ground"), result, "tag_origin");
      result zombie_stun::stun_ai(1);
      result thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(1, undefined, "MOD_ELEMENTAL_ELEC", 0);
    }
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }
}