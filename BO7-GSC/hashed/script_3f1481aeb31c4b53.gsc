/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f1481aeb31c4b53.gsc
**********************************************/

#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_7574fdd29cd7dec6;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace ztron_hazard_specter;

function private autoexec __init__system__() {
  system::register(#"ztron_hazard_specter", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"Specter", #"create", &function_1c556a55f19e0393);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"Specter", #"hash_8cebbcca8d2f6a77", &function_2d88870a791024cc);
}

function function_2d88870a791024cc() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("specter");

  foreach(hazard in var_20eee2a5921c6537) {
    function_1c556a55f19e0393(hazard);
  }
}

function function_1c556a55f19e0393(var_b5b4edd7d6b71efc, var_d8cb42de70d3ce43) {
  namespace_294e47607279758a::function_748a05ca5065be6(var_b5b4edd7d6b71efc);
  thread function_960e89041016978d(var_b5b4edd7d6b71efc);
}

function private function_960e89041016978d(var_b5b4edd7d6b71efc) {
  if(isDefined(var_b5b4edd7d6b71efc.var_433b0194464a5e86)) {
    return;
  }

  speed = 70;
  scriptable_name = "ztron_specter";
  trigger_radius = 30;
  trigger_height = 65;

  if(isDefined(var_b5b4edd7d6b71efc.script_parameters)) {
    args = strtok(var_b5b4edd7d6b71efc.script_parameters, ";");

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

  var_29248718bb8e8522 = var_b5b4edd7d6b71efc;
  angles = vectortoangles(var_29248718bb8e8522.var_88163dd40ed18fac.origin - var_29248718bb8e8522.origin);
  scriptable = spawnscriptable(scriptable_name, var_b5b4edd7d6b71efc.origin, angles);

  if(isDefined(scriptable)) {
    mover = spawn("script_model", var_b5b4edd7d6b71efc.origin);
    mover.angles = angles;
    mover setModel("tag_origin");
    mover.script_noteworthy = "ztron_hazard_specter";
    waitframe();
    scriptable scriptablesetparententity(mover);
    trigger = spawn("trigger_radius", (0, 0, 0), 0, trigger_radius, trigger_height);

    if(!isDefined(trigger)) {
      scriptable freescriptable();
      return;
    }

    trigger enablelinkTo();
    trigger.angles = angles;
    trigger.origin = var_b5b4edd7d6b71efc.origin;
    trigger.owner = mover;
    trigger.isoneshot = 1;
    var_b5b4edd7d6b71efc.trigger = trigger;
    scriptable.trigger = trigger;
    trigger linkTo(mover, "tag_origin");
    scriptable.mover = mover;
    mover namespace_294e47607279758a::function_6ae004ca2f6fdaca();
    mover thread function_87b1b49f2c6d2a4a(scriptable);
    trigger thread function_fb444350125677ff();
    mover thread namespace_294e47607279758a::function_3d2cb55c078cae40(var_29248718bb8e8522, speed, trigger, 1.5);
    scriptable thread function_9b80cfe651e2324a();
  }
}

function private function_87b1b49f2c6d2a4a(scriptable) {
  self endon(#"death");

  while(true) {
    msg = utility::waittill_any_return("start_mowing", "stop_mowing", "rotatedone");

    if(msg == "start_mowing" || msg == "rotatedone") {
      scriptable setscriptablepartstate("visual", "activated");
      objidpoolmanager::function_261f4cc9892df3d3(self.objective);
      continue;
    }

    if(msg == "stop_mowing") {
      scriptable setscriptablepartstate("visual", "hidden");
      objidpoolmanager::function_47538e88c008b84b(self.objective);
      continue;
    }
  }
}

function private function_fb444350125677ff() {
  self endon(#"death");

  thread namespace_294e47607279758a::function_7e0838d6457f971e(self);

  while(true) {
    self waittill(#"trigger", ent);

    if(namespace_294e47607279758a::function_d60ffeed22d339f6(ent)) {
      continue;
    }

    if(isPlayer(ent)) {
      ent dodamage(abs(ent.health) + 100, ent.origin, self);
      ent playRumbleOnEntity("damage_light");
      continue;
    }

    if(ent namespace_716664f8e46a5c3f::iszombie()) {
      stun_duration = randomfloatrange(2, 3);
      ent zombie_stun::stun_ai(stun_duration);
      ent thread function_b9e4e193b90b5777(stun_duration);
    }
  }
}

function private function_b9e4e193b90b5777(duration) {
  utility::function_32b24db3127bff40("stunned", "stunned_on");
  wait duration + 0.25;
  utility::function_32b24db3127bff40("stunned", "stunned_off");
}

function function_9b80cfe651e2324a() {
  self notify(#"hash_6bd02279b242b6e4");
  self endon(#"hash_6bd02279b242b6e4");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  thread function_920d811a13d34719();
  self waittill(#"destroy_hazard");
  wait 0.5;

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.mover.objective)) {
    objidpoolmanager::returnobjectiveid(self.mover.objective);
    self.mover.objective = undefined;
  }

  if(isDefined(self.mover)) {
    self.mover delete();
    self.mover = undefined;
  }

  if(isDefined(self)) {
    self freescriptable();
  }
}

function function_920d811a13d34719() {
  self notify(#"hash_5a8944053cbfff80");
  self endon(#"hash_5a8944053cbfff80");
  level endon(#"ztron_game_is_over");
  self endon(#"destroy_hazard");
  level waittill(#"round_over");
  self notify(#"destroy_hazard");
}