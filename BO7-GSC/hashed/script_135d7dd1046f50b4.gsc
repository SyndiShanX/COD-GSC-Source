/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_135d7dd1046f50b4.gsc
**********************************************/

#using script_451a85c4240fcc59;
#using script_489951dd86bc3532;
#using script_7574fdd29cd7dec6;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e884d12a81114c3c;

function private autoexec __init__system__() {
  system::register(#"hash_fa393f5532630815", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"rats_horde", #"create", &function_f0b3ec01744f2f46);
}

function function_f0b3ec01744f2f46(var_e29a4a801c37071a, var_d8cb42de70d3ce43) {
  namespace_294e47607279758a::function_748a05ca5065be6(var_e29a4a801c37071a);
  thread function_d7d5c6da944dee0a(var_e29a4a801c37071a);
}

function private function_d7d5c6da944dee0a(var_e29a4a801c37071a) {
  speed = var_e29a4a801c37071a.speed ?? 150;
  scriptable_name = var_e29a4a801c37071a.scriptable_name ?? "ztron_rats_horde";
  trigger_radius = var_e29a4a801c37071a.trigger_radius ?? 30;
  trigger_height = var_e29a4a801c37071a.trigger_height ?? 30;

  if(isDefined(var_e29a4a801c37071a.script_parameters)) {
    args = strtok(var_e29a4a801c37071a.script_parameters, ";");

    if(args.size >= 1) {
      speed = float(args[0]);
    }

    if(args.size >= 2) {
      scriptable_name = args[1];
    }

    if(args.size >= 3) {
      trigger_radius = float(args[2]);
    }

    if(args.size >= 4) {
      trigger_height = float(args[3]);
    }
  }

  var_1906e4379a84e034 = var_e29a4a801c37071a;
  angles = vectortoangles(var_1906e4379a84e034.var_88163dd40ed18fac.origin - var_1906e4379a84e034.origin);
  scriptable = spawnscriptable(scriptable_name, var_e29a4a801c37071a.origin, angles);
  var_e29a4a801c37071a.scriptable = scriptable;
  mover = spawn("script_model", var_e29a4a801c37071a.origin);
  mover.angles = angles;
  mover setModel("tag_origin");
  var_e29a4a801c37071a.mover = mover;
  mover.script_noteworthy = "hazard_rat";
  waitframe();
  scriptable scriptablesetparententity(mover);
  trigger = spawn("trigger_radius", (0, 0, 0), 0, trigger_radius, trigger_height);
  trigger.owner = mover;
  trigger enablelinkTo();
  trigger.angles = angles;
  trigger.origin = var_1906e4379a84e034.origin;
  trigger linkTo(mover, "tag_origin");
  var_e29a4a801c37071a.trigger = trigger;
  var_e29a4a801c37071a thread function_dedf2c0e06a84c21();
  trigger thread function_7dab09eef0930ebe();
  var_4e8d6a50d83d5156 = var_e29a4a801c37071a.var_4e8d6a50d83d5156 ?? 1.5;
  mover thread namespace_294e47607279758a::function_4811e78db44c94bf(var_1906e4379a84e034.var_88163dd40ed18fac, speed, trigger, var_4e8d6a50d83d5156);
  var_e29a4a801c37071a thread function_65b907ef2d061d81();
}

function private function_7dab09eef0930ebe() {
  self endon(#"death");

  thread namespace_294e47607279758a::function_7e0838d6457f971e(self);

  while(true) {
    self waittill(#"trigger", ent);

    if(namespace_294e47607279758a::function_d60ffeed22d339f6(ent)) {
      continue;
    }

    if(isPlayer(ent) && isDefined(ent.ztron.vehicle)) {
      continue;
    }

    if(isagent(ent) || isPlayer(ent)) {
      ent thread namespace_716664f8e46a5c3f::function_bc65bed6aed12009(3);
    }
  }
}

function private function_dedf2c0e06a84c21() {
  mover = self.mover;
  scriptable = self.scriptable;
  mover endon(#"death");

  while(true) {
    msg = mover utility::waittill_any_return("start_mowing", "stop_mowing", "rotatedone");

    if(msg == "start_mowing" || msg == "rotatedone") {
      scriptable setscriptablepartstate("visual", "activated");
      continue;
    }

    if(msg == "stop_mowing") {
      scriptable setscriptablepartstate("visual", "hidden");
      continue;
    }
  }
}

function function_65b907ef2d061d81() {
  self notify(#"hash_1bd70aa69965fa75");
  self endon(#"hash_1bd70aa69965fa75");
  self.mover thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self.mover utility::waittill_any("destroy_hazard", "stop_mowing");
  wait 0.5;

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
    self.scriptable = undefined;
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.mover)) {
    self.mover delete();
    self.mover = undefined;
  }

  self.trigger_radius = undefined;
  self.trigger_height = undefined;
  self.speed = undefined;
}