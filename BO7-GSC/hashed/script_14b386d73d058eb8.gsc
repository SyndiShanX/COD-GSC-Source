/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14b386d73d058eb8.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_wound.gsc;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_5a283ea68822d457;

function function_3cd74bdaae85e38e() {}

function function_4eeaa134daf012cd(asmname, statename, params) {
  thread function_c9a193c76f740494();
}

function function_64f7797108c4cdb5(asmname, statename, params) {
  self notify(#"hash_afc19f69235448e8");
  self clearpath();
  self function_786bb6aa1b76c7ee("in_claw_attack", 0);
}

function private function_c9a193c76f740494() {
  self endon(#"death");
  self endon(#"hash_afc19f69235448e8");
  utility::waittill_notify_or_timeout("claw_swipe", 2);
  var_83375f06d3401ad6 = self getcentroid();
  var_6a3ed47c831456bc = anglesToForward(self.angles);
  var_36eaed1e692833c6 = self.var_72438d00bd2b6b24;
  radius = var_36eaed1e692833c6 / 1.5;
  radiussqrd = radius * radius;
  var_fe1835d593e50c25 = var_83375f06d3401ad6 + var_6a3ed47c831456bc * radius;
  targets = getplayersandaiarrayinradius(var_fe1835d593e50c25, radius * 1.5);

  if(getdvarint(@ "hash_76626df25007facd")) {
    debug_color = targets.size == 0 ? (1, 1, 1) : (1, 0, 0);
    sphere(var_fe1835d593e50c25, radius, (1, 1, 1), 1, 60);
  }

  self radiusdamage(var_fe1835d593e50c25, radius, self.var_914beca7a88407ae, self.var_914beca7a88407ae, self, "MOD_MELEE");

  foreach(target in targets) {
    if(!target || distancesquared(var_fe1835d593e50c25, target getcentroid()) > radiussqrd) {
      continue;
    }

    if(target.team == self.team) {
      target notify(#"hash_a0c8fe3d0fbe8d85");
      continue;
    }

    if(target isvehicleactive()) {
      continue;
    }

    namespace_21febee0fcc93708::function_86914c233a243532(target);

    if(isPlayer(target)) {
      target utility::knockback_flat(target.origin - var_83375f06d3401ad6, 900);
    }
  }

  vehicles = vehicle_getarrayinradius(var_fe1835d593e50c25, radius * 3);
  var_3b76cacbe27598f3 = 0;

  foreach(vehicle in vehicles) {
    var_74fb34ab3942d3f = vehicle getboundshalfsize();
    closestpoint = math::function_1243a6cc6a030f2a(self.origin, vehicle getcentroid(), var_74fb34ab3942d3f, vehicle.angles);

    if(distancesquared(closestpoint, var_fe1835d593e50c25) <= radiussqrd) {
      if(!var_3b76cacbe27598f3) {
        self setscriptablepartstate(#"clawvfx", #"on_veh", 0);
        var_3b76cacbe27598f3 = 1;
      }

      namespace_21febee0fcc93708::function_afb37cb1e8cf8ab8(var_fe1835d593e50c25, vehicle);
    }
  }
}