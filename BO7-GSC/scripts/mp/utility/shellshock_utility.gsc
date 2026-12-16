/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\shellshock_utility.gsc
*****************************************************/

#using scripts\common\shellshock_utility;

#namespace shellshock_utility_cpmp;

function _shellshock(name, category, duration, animationresponse, interruptdelayms) {
  shellshock_utility::_shellshock(name, category, duration, animationresponse, interruptdelayms);
}

function function_23ab5b3faeff3613(name, duration) {
  if(name === self.shockname) {
    self function_801f1f2c5f789ae1(name, duration);
    return true;
  }

  return false;
}

function _stopshellshock(fromdeath) {
  shellshock_utility::_stopshellshock();
}

function shellshock_artilleryearthquake(position, scale, duration, radius, ignoreclients) {
  playrumbleonposition("artillery_rumble", position);

  if(!isDefined(scale)) {
    scale = 0.7;
  }

  if(!isDefined(duration)) {
    duration = 0.5;
  }

  if(!isDefined(radius)) {
    radius = 800;
  }

  earthquake(scale, duration, position, radius);
}