/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_499133a45fe46e24.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_9a205f631c55686e;

function private autoexec __init__system__() {
  system::register(#"hash_63480513eeb36b55", undefined, undefined, &init);
}

function private init() {
  level callback::add(#"player_weapon_change", &on_weapon_change);
}

function private on_weapon_change(params) {
  if(!isDefined(params.weapon) || isbot(self)) {
    return;
  }

  if(params.weapon.basename == "sat_la_fangexotic_mp") {
    thread function_344258784f38b9b6();
    return;
  }

  self notify(#"hash_be774b1daea3363");
}

function private function_344258784f38b9b6() {
  self notify(#"hash_34daa533eb66ee39");
  self endon(#"hash_34daa533eb66ee39");
  self endon(#"hash_be774b1daea3363");
  self endon(#"death");

  while(true) {
    self waittill(#"missile_fire", missile, objweapon);

    if(objweapon.basename == "sat_la_fangexotic_mp") {
      if(missile.angles[0] >= 45 && missile.angles[0] <= 90) {
        missile thread function_ce9da24499d78798(self);
      }
    }
  }
}

function private function_ce9da24499d78798(player) {
  self notify(#"hash_478fc19e9c675cef");
  self endon(#"hash_478fc19e9c675cef");
  player endon(#"death");
  self endon(#"entity_deleted");
  player endon(#"hash_4e14c7c4e0480753");
  result = utility::waittill_notify_or_timeout_return("explode", 0.5);

  if(self && result == "explode") {
    distance2dsquared = distance2dsquared(self.origin, player.origin);

    if(distance2dsquared <= 40000) {
      player thread function_e0819e386887d43b(self.origin, distance2dsquared);
    }
  }
}

function private function_bd790c3961966c6a() {
  if(vehicle::is_in_vehicle()) {
    return false;
  }

  contentoverride = trace::create_contents(0, 1, 0, 0, 0, 0, 0);
  ignoreents = [self];
  trace = trace::ray_trace(self.origin, self.origin + (0, 0, 20), ignoreents, contentoverride);

  if(trace["fraction"] < 0.99) {
    return false;
  }

  return true;
}

function private function_e0819e386887d43b(explodeorigin, distance2dsquared) {
  if(!function_bd790c3961966c6a()) {
    iprintlnbold("Player is not in a valid position to launch");
    return;
  }

  self notify(#"hash_4e14c7c4e0480753");
  neworigin = (self.origin[0], self.origin[1], self.origin[2] + 20);
  self setOrigin(neworigin);
  verticalvelocity = getdvarint(@ "hash_72a602c5dd19bdb0", 1000);
  launchvelocity = (0, 0, verticalvelocity);

  if(distance2dsquared >= 2500) {
    var_59e02b2b1bfbc212 = vectorNormalize(neworigin - explodeorigin);
    var_59e02b2b1bfbc212 *= 450;
    var_59e02b2b1bfbc212 = (var_59e02b2b1bfbc212[0], var_59e02b2b1bfbc212[1], 0);
    launchvelocity += var_59e02b2b1bfbc212;
  }

  var_c8ace45c42548f78 = self getvelocity() * 2;
  var_6e5c0e4df4acab09 = clamp(var_c8ace45c42548f78[0], -200, 200);
  var_6e5c0d4df4aca8d6 = clamp(var_c8ace45c42548f78[1], -200, 200);
  launchvelocity = (launchvelocity[0] + var_6e5c0e4df4acab09, launchvelocity[1] + var_6e5c0d4df4aca8d6, launchvelocity[2]);
  self setvelocity(launchvelocity);
}