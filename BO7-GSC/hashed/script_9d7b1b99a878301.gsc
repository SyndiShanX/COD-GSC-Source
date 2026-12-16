/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9d7b1b99a878301.gsc
*********************************************/

#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_7164796b1424405f;

function private autoexec __init__system__() {
  system::register(#"hash_e705c564175ac688", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"moving_platform", #"create", &function_6da16b59b27b1d28);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"moving_platform", #"hash_8cebbcca8d2f6a77", &function_3e5edc472bf2fc26);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_moving_platform_lp", "evt_ztron_hazard_moving_platform_lp", 1);
}

function function_6da16b59b27b1d28(trap, page = 0) {
  if(page) {
    level.ztron.var_b76839bcabb566c4[level.ztron.var_b76839bcabb566c4.size] = trap;
    return;
  }

  function_1e2210d0aea2cda9(trap);
  function_5aff0f6748b42c3f(trap);
}

function function_3e5edc472bf2fc26() {
  level.ztron.var_b76839bcabb566c4 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("moving_platform");

  foreach(trap in traps) {
    function_6da16b59b27b1d28(trap);
  }
}

function function_208b616a4eeeb967() {
  self notify(#"hash_46a8388bf4127377");
  self endon(#"hash_46a8388bf4127377");
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  namespace_c6844df2197438db::function_7f6675ec960961b3(self);
  wait 0.5;
  self delete();
}

function function_1e2210d0aea2cda9(trap) {
  var_2c5099d703c7da38 = [];
  args = strtok(trap.script_label, ";");
  trap.var_6ca9922b7bb47752 = 0;

  if(args.size > 0) {
    if(args[0] == "loop") {
      trap.var_6ca9922b7bb47752 = 0;
    } else if(args[0] == "reverse") {
      trap.var_6ca9922b7bb47752 = 1;
    }
  }

  if(args.size > 1) {
    trap.model = args[1];
  }

  if(args.size > 2) {
    trap.var_596fca30c9dbe1d4 = float(args[2]);
  }

  for(var_8eb4e8e8198e4341 = trap; true; var_8eb4e8e8198e4341 = next_node) {
    if(!isDefined(var_8eb4e8e8198e4341) || arraycontains(var_2c5099d703c7da38, var_8eb4e8e8198e4341)) {
      assert(0, "<dev string:x24>");
      break;
    }

    var_2c5099d703c7da38[var_2c5099d703c7da38.size] = var_8eb4e8e8198e4341;
    args = strtok(var_8eb4e8e8198e4341.script_parameters, ";");
    assert(args.size < 4, "<dev string:x3f>");
    var_8eb4e8e8198e4341.var_c6db5c05a5f1e16e = float(args[0]);

    if(!isDefined(trap.var_596fca30c9dbe1d4)) {
      var_8eb4e8e8198e4341.var_9b703e3ad83159ff = float(args[1]);
    }

    if(!isDefined(var_8eb4e8e8198e4341.target)) {
      break;
    }

    next_node = utility::getStruct(var_8eb4e8e8198e4341.target, "targetname");

    if(!isDefined(next_node)) {
      break;
    }

    next_node.var_2f239d4b89d29994 = var_8eb4e8e8198e4341;
    var_8eb4e8e8198e4341.next_node = next_node;
  }
}

function function_5aff0f6748b42c3f(trap, var_d8cb42de70d3ce43 = 0) {
  trap.var_f024299ab90c2c36 = 0;
  modelname = trap.model ?? % "decor_dock_platform_64x128_ztron";
  hazard = trap function_6d8d0bed3d9f36cd(modelname, trap.origin, trap.angles);
  trap.script_model = hazard;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  return trap;
}

function function_6d8d0bed3d9f36cd(modelname, origin, angles) {
  hazard = utility::spawn_model(modelname, origin, angles);

  if(isDefined(hazard)) {
    hazard.var_2195964c8e7ab55e = "moving_platform";
    hazard setCanDamage(0);
    hazard solid();
    thread function_ab7a138d5123d51e(hazard);
  }

  return hazard;
}

function function_fa55b91e30114fe7(var_8eb4e8e8198e4341, var_d300066df6a9a7ae = 1) {
  if(self.var_f024299ab90c2c36 == 0) {
    next_node = var_8eb4e8e8198e4341.next_node;
  } else {
    next_node = var_8eb4e8e8198e4341.var_2f239d4b89d29994;
  }

  if(!isDefined(next_node) && var_d300066df6a9a7ae) {
    if(self.var_6ca9922b7bb47752 == 1) {
      if(isDefined(self.var_4dad26fd4d8d5082)) {
        self[[self.var_4dad26fd4d8d5082]]();
      }

      self.var_f024299ab90c2c36 = self.var_f024299ab90c2c36 == 0 ? 1 : 0;
      next_node = function_fa55b91e30114fe7(var_8eb4e8e8198e4341, 0);
    } else if(self.var_6ca9922b7bb47752 == 0) {
      next_node = self;
    }
  }

  return next_node;
}

function function_ab7a138d5123d51e(moving_platform) {
  self notify(#"hash_3524e304917bd7b3");
  self endon(#"hash_3524e304917bd7b3");
  moving_platform endon(#"death");
  moving_platform thread function_208b616a4eeeb967();

  for(var_8eb4e8e8198e4341 = self; true; var_8eb4e8e8198e4341 = next_node) {
    if(!isDefined(var_8eb4e8e8198e4341)) {
      break;
    }

    next_node = function_fa55b91e30114fe7(var_8eb4e8e8198e4341);

    if(!next_node) {
      break;
    }

    wait var_8eb4e8e8198e4341.var_c6db5c05a5f1e16e;
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_moving_platform_lp", undefined, moving_platform);
    nextorigin = next_node.origin;
    move_time = undefined;

    if(isDefined(self.var_596fca30c9dbe1d4)) {
      move_time = length(nextorigin - moving_platform.origin) / self.var_596fca30c9dbe1d4;
    } else {
      move_time = var_8eb4e8e8198e4341.var_9b703e3ad83159ff;
    }

    moving_platform moveTo(nextorigin, move_time);
    moving_platform waittill(#"movedone");
    namespace_c6844df2197438db::function_7f6675ec960961b3(moving_platform);
  }
}