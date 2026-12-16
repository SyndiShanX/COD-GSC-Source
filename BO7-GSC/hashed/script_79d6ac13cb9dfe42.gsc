/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_79d6ac13cb9dfe42.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_380ce71bf263d28b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_47c07e1713f6efbc;

function private autoexec __init__system__() {
  system::register(#"hash_a94a6c2827e4f6e3", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"physicsbox", #"create", &function_efa2782f3fc50aa);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"physicsbox", #"hash_8cebbcca8d2f6a77", &function_d594f00c7a9ee250);
  namespace_c6844df2197438db::function_4ac735395b173fe("zmb_physicsBoxVelocity", "evt_ztron_physics_box_launcher");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_springboard", "evt_ztron_springboard");
  namespace_c6844df2197438db::function_4ac735395b173fe("zmb_ragdoll_launched", "zmb_ragdoll_launched");
}

function function_d594f00c7a9ee250() {
  level.ztron.var_5f5cdb0cde32dcc9 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("physicsbox");

  foreach(trap in traps) {
    function_efa2782f3fc50aa(trap);
  }
}

function function_efa2782f3fc50aa(trap, page = 0) {
  if(page) {
    level.ztron.var_5f5cdb0cde32dcc9[level.ztron.var_5f5cdb0cde32dcc9.size] = trap;
    return;
  }

  function_2d48b73f18001723(trap);
}

function function_2d48b73f18001723(trap, var_d8cb42de70d3ce43 = 0) {
  assert(isDefined(trap.script_parameters), "<dev string:x24>");
  args = strtok(trap.script_parameters, ";");
  trap.angles = trap.angles ?? (0, 0, 0);

  switch (args[0]) {
    case #"hash_afde2b1f38637992":
      trap.velocityvector = (float(args[1]), float(args[2]), float(args[3]));
      trap.type = 0;
      break;
    default:
      assert(0);
      break;
  }

  if(!isDefined(trap.script_model)) {
    trap.script_model = utility::spawn_model(args[4] ?? "sat_zm_ztron_props_spring_platform", trap.origin, trap.angles);
    trap.script_model notsolid();
  }

  if(!isDefined(trap.var_c795db181976af48) && function_518c04e62644e496(trap.script_model.model)) {
    trap.var_c795db181976af48 = spawnscriptable("ztron_physics_box", trap.origin, trap.angles);
    waitframe();
    trap.var_c795db181976af48 scriptablesetparententity(trap.script_model);
  }

  if(isDefined(trap.script_model)) {
    trap.script_model.targetname = "hazard";
    trap.script_model.var_2195964c8e7ab55e = "physicsbox";
  }

  trap.var_1b500357fd27cba9 = args[5] ?? 0;
  trap.var_2c7a9f218454e18b = isDefined(args[6]) ? float(args[6]) : 5;
  trap.var_5a4820dfd7687c22 = isDefined(args[7]) ? float(args[6]) : 3;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap thread function_9102b1de9cc41726();
  return trap;
}

function function_9102b1de9cc41726() {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  thread function_65a782557cc0f4c4();

  if(!isDefined(self.script_model)) {
    self notify(#"destroy_hazard");
  }

  var_ceb4f48c38ed1bd3 = self.origin;
  up = anglestoup(self.angles);
  upposition = var_ceb4f48c38ed1bd3 + up * function_1cde9093b8fb3fed(self.script_model.model, "upPositionOffset");

  while(self) {
    waitframe();

    if(!isDefined(self.trigger)) {
      var_c453e4e801d0deb2 = function_decb653c5689e4ca(self.script_model.model);
      self.trigger = spawn("trigger_box", self.origin, undefined, var_c453e4e801d0deb2, var_c453e4e801d0deb2);
      self.trigger.origin += function_1cde9093b8fb3fed(self.script_model.model, "zTriggerOffset") * up;
      self.trigger.angles = self.angles;
      self.trigger.owner = self;

      thread function_d158f087a5fa8bfe(self.trigger);

      continue;
    }

    if(self.var_c795db181976af48) {
      self.var_c795db181976af48 setscriptablepartstate("ztron_physics_box", "idle");
    }

    while(self) {
      self.trigger waittill(#"trigger", guy);

      if(guy vehicle::is_vehicle()) {
        continue;
      }

      var_f22852abb7870dfd = self.var_5a4820dfd7687c22;

      switch (self.type) {
        default:
          if(isPlayer(guy)) {
            namespace_c6844df2197438db::function_877f67a87f79e14d("zmb_physicsBoxVelocity", undefined, self.script_model);

            if(isDefined(guy)) {
              var_31f517062c2f64fc = guy getvelocity();
              guy setOrigin(guy.origin + up * 20);
              var_c81d13662d3575ad = (self.velocityvector[0] != 0 ? self.velocityvector[0] : var_31f517062c2f64fc[0], self.velocityvector[1] != 0 ? self.velocityvector[1] : var_31f517062c2f64fc[1], self.velocityvector[2] != 0 ? self.velocityvector[2] : var_31f517062c2f64fc[2]);
              guy setvelocity(var_c81d13662d3575ad);

              if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 1) {
                guy thread namespace_5dacfe5e65973b06::function_a6f524867f63c5cc();
              }

              namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_springboard", undefined, guy);
            }
          } else if(isagent(guy)) {
            if(isDefined(guy.launched)) {
              continue;
            }

            if(!issentient(guy)) {
              continue;
            }

            if(!guy.takedamage) {
              continue;
            }

            if(guy.var_3729e99427f12e73 || guy.ztron.boss || self.var_1b500357fd27cba9) {
              continue;
            }

            if(!guy.no_ragdoll) {
              guy.launched = 1;
              guy thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(self.velocityvector, 200000);
              namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_springboard", undefined, guy);
              namespace_c6844df2197438db::function_877f67a87f79e14d("zmb_ragdoll_launched", undefined, guy);
            }
          }

          break;
      }

      break;
    }

    var_2c7a9f218454e18b = self.var_2c7a9f218454e18b;

    if(isDefined(guy.ztron.var_2588c7465d7536b2) && guy.ztron.var_2588c7465d7536b2 & 64) {
      var_f22852abb7870dfd *= 0.5;
      var_2c7a9f218454e18b *= 0.5;
    }

    if(self.var_c795db181976af48) {
      self.var_c795db181976af48 setscriptablepartstate("ztron_physics_box", "hide");
    }

    self.script_model moveTo(upposition, 0.1);
    playFX(utility::getfx("ztron_boxing_stars"), upposition + function_1cde9093b8fb3fed(self.script_model.model, "zVfxOffset") * up);
    wait var_2c7a9f218454e18b;
    self.script_model moveTo(var_ceb4f48c38ed1bd3, var_f22852abb7870dfd);
    wait var_f22852abb7870dfd;
  }
}

function function_65a782557cc0f4c4() {
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");

  if(self.var_d8cb42de70d3ce43) {
    arrayremove(level.ztron.var_5f5cdb0cde32dcc9, self);
    namespace_9b1aa3bb57fcf203::debugmsg("Deleting physics box trap permenently at:" + self.origin);
  }

  waitframe();

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.script_model)) {
    self.script_model delete();
    self.script_model = undefined;
  }

  if(isDefined(self.var_c795db181976af48)) {
    self.var_c795db181976af48 freescriptable();
  }
}

function function_1cde9093b8fb3fed(model_name, param_name) {
  if(model_name == "t10_zm_opal_dark_aether_mushroom_01_small") {
    switch (param_name) {
      case #"hash_7f4fa6c2b4cef48":
        return 64;
      case #"hash_4f038fac11d62b30":
        return 64;
      case #"hash_ac9f21110e5bd65c":
        return 128;
    }

    return;
  }

  if(model_name == "sat_zm_ztron_platform_spring") {
    switch (param_name) {
      case #"hash_7f4fa6c2b4cef48":
        return 8;
      case #"hash_4f038fac11d62b30":
        return 16;
      case #"hash_ac9f21110e5bd65c":
        return 8;
    }

    return;
  }

  switch (param_name) {
    case #"hash_7f4fa6c2b4cef48":
      return 8;
    case #"hash_4f038fac11d62b30":
      return 8;
    case #"hash_ac9f21110e5bd65c":
      return 16;
  }
}

function function_518c04e62644e496(model_name) {
  switch (model_name) {
    case #"hash_ac72b46aff3b4dc9":
    case #"hash_c0957f58d7ad29a5":
      return 0;
    case #"hash_1641468b187f4da4":
      return 1;
    default:
      return 0;
  }
}

function private function_d158f087a5fa8bfe(trigger) {
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");

  while(isDefined(trigger)) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      drawtrigger(trigger, (1, 0, 0), 0, 0, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /