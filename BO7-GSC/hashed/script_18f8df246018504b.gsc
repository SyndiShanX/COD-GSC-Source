/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18f8df246018504b.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_4f9ce8d249a99f4a;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_4b3d6a3674393369;

function private autoexec __init__system__() {
  system::register(#"hash_65a0faf619f2173a", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"air_fan", #"create", &function_434b82700ce15fdf);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"air_fan", #"hash_8cebbcca8d2f6a77", &function_620ec41d724b1d52);
}

function function_620ec41d724b1d52() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("air_fan");

  foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
    function_434b82700ce15fdf(var_4d080f710fb8349e);
  }
}

function function_434b82700ce15fdf(trap, var_d8cb42de70d3ce43) {
  thread function_57c3401e17500000(trap);
}

function function_57c3401e17500000(trap) {
  level endon(#"ztron_game_is_over");
  trap endon(#"destroy_hazard");
  trap.angles = trap.angles ?? (0, 0, 0);
  trap.var_f10a1ef64108a753 = 5;
  trap.var_c6ae880940d41def = 3;

  if(isDefined(trap.script_parameters)) {
    toks = strtok(trap.script_parameters, ";");

    if(toks.size > 0) {
      trap.var_f10a1ef64108a753 = float(toks[0]);

      if(toks.size > 1) {
        trap.var_c6ae880940d41def = float(toks[1]);
      }
    }
  }

  fxscriptable = spawnscriptable(%"ztron_air_fan", trap.origin, trap.angles);
  trap.fxscriptable = fxscriptable;
  trap.fxscriptable setscriptablepartstate("air_fan", "off");
  dir = vectorNormalize(anglesToForward(trap.angles));
  start = trap.origin;
  end = trap.origin + dir * 180;
  center = start + (end - start) / 2;
  size = (distance(start, end) / 2, 35, 35);
  trigger = spawn("trigger_box", center, 0, size, size);
  trigger.owner = trap;
  trigger.angles = trap.angles;
  trigger.dir = dir;
  trap.trigger = trigger;
  trap thread function_620bdefd07960c6d();
  trap thread function_dd16eda9f06ed675();

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    trigger thread namespace_9b1aa3bb57fcf203::drawtrigger();
  }
}

function function_620bdefd07960c6d() {
  self endon(#"death", #"destroy_hazard");

  while(isDefined(self)) {
    wait self.var_c6ae880940d41def;
    self.fxscriptable setscriptablepartstate("air_fan", "on");
    trigger::makeenterexittrigger(self.trigger, &function_6f5b29731d137c1f, undefined, undefined, undefined, &function_d1b8781a5a9c9025);
    wait self.var_f10a1ef64108a753;
    self.fxscriptable setscriptablepartstate("air_fan", "off");
    self.trigger notify(#"hash_73537c07898a047a");
  }
}

function function_d1b8781a5a9c9025(enteringentity, trigger, payload) {
  if(!isPlayer(enteringentity)) {
    return true;
  }

  if(enteringentity.var_3729e99427f12e73 || enteringentity.ztron.boss) {
    return true;
  }

  if(player::isinlaststand(enteringentity)) {
    return true;
  }

  return false;
}

function function_6f5b29731d137c1f(enteringentity, trigger, payload) {
  enteringentity utility::knockback_flat(trigger.dir, 800);
}

function function_dd16eda9f06ed675() {
  self notify(#"hash_856f957f3ff53092");
  self endon(#"hash_856f957f3ff53092");
  level endon(#"ztron_game_is_over");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");

  if(isDefined(self.fxscriptable)) {
    self.fxscriptable freescriptable();
    self.fxscriptable = undefined;
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }
}