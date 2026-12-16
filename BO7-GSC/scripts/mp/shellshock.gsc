/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\shellshock.gsc
**************************************/

#using script_6549c4611bbb9960;
#using scripts\mp\common\equipment\flash_grenade.gsc;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\common\concussion_utility;
#using scripts\common\shellshock_utility;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace shellshock;

function init() {
  level._effect["slide_dust"] = loadfxasset("vfx_core_screen_scrnfx_tocam_slidedust_m");
  level._effect["hit_left"] = loadfxasset("vfx_core_screen_blood_hit_left");
  level._effect["hit_right"] = loadfxasset("vfx_core_screen_blood_hit_right");
  utility::registersharedfunc(#"shellshock", #"flashinterruptdelayfunc", &flash_grenade::calculateinterruptdelay);
  utility::registersharedfunc(#"shellshock", #"concussioninterruptdelayfunc", &concussion_utility::calculateinterruptdelay);
  utility::registersharedfunc(#"shellshock", #"gasinterruptdelayfunc", &gas_grenade::gas_getblurinterruptdelayms);
  utility::registersharedfunc(#"shellshock", #"laststandinterruptdelayfunc", &laststand::getshellshockinterruptdelayms);
}

function shellshockondamage(cause, damage) {
  if(gettime() < self.flashendtime) {
    return;
  }

  switch (cause ?? "") {
    case #"hash_3c20f39c73a1422b":
    case #"hash_571e46e17a3cf2e3":
    case #"hash_66cb246f3e55fbe2":
    case #"hash_a86d8c43482948a4":
    case #"hash_a911a1880d996edb":
    case #"hash_c22b13f81bed11f0":
      if(damage > 10) {
        shellshock_utility_cpmp::_shellshock(level.gamemodebundle.var_7046c658b890ac2c ?? % "light_damage_mp", #"damage", self.shellshockreduction ?? 0.5);
      }

      break;
    default:
      break;
  }
}

function endondeath() {
  self waittill(#"death");
  waittillframeend();
  self notify(#"end_explode");
}

function grenade_earthquake(scale, var_c8ae7a834efc10c0, duration) {
  assert(!isDefined(scale) || scale > 0, "<dev string:x24>");
  self notify(#"hash_22511834ce73957b");
  self endon(#"hash_22511834ce73957b");
  thread endondeath();
  self endon(#"end_explode");
  position = undefined;

  if(!isDefined(var_c8ae7a834efc10c0) || var_c8ae7a834efc10c0) {
    self waittill(#"explode", position);
  } else {
    position = self.origin;
  }

  grenade_earthquakeatposition_internal(position, scale, duration);
}

function grenade_earthquakeatposition(position, scale, duration) {
  grenade_earthquakeatposition_internal(position, scale, duration);
}

function grenade_earthquakeatposition_internal(position, scale = 1, duration = 0.7) {
  playrumbleonposition("grenade_rumble", position);
  sca = 0.45 * scale;
  rad = 800;
  earthquake(sca, duration, position, rad);
  _screenshakeonposition(position, 600);
}

function bloodmeleeeffect(objweapon, var_9b424b00420338b4) {
  shellshock_utility::bloodmeleeeffect(objweapon, var_9b424b00420338b4);
}

function c4_earthquake() {
  thread endondeath();
  self endon(#"end_explode");
  self waittill(#"explode", position);
  playrumbleonposition("grenade_rumble", position);
  earthquake(0.4, 0.75, position, 512);
}

function generic_earthquake(duration, scalemin, scalemid, scalemax, rangemin, rangemid, rangemax, screenshakerange, rumbletype, waitnotify, var_3ad138cd8205b8f2) {
  self notify(#"hash_f8c1f11c51b8c995");
  self endon(#"hash_f8c1f11c51b8c995");
  level endon(#"game_ended");
  thread endondeath();
  self endon(#"end_explode");

  if(!isDefined(duration)) {
    duration = 0.7;
  }

  if(!isDefined(scalemin)) {
    scalemin = 0.45;
  }

  if(!isDefined(scalemid)) {
    scalemid = 0.45;
  }

  if(!isDefined(scalemax)) {
    scalemax = 0.45;
  }

  if(!isDefined(rangemin)) {
    rangemin = 800;
  }

  if(!isDefined(rangemid)) {
    rangemid = 800;
  }

  if(!isDefined(rangemax)) {
    rangemax = 800;
  }

  if(!isDefined(screenshakerange)) {
    screenshakerange = 600;
  }

  if(!isDefined(rumbletype)) {
    rumbletype = "grenade_rumble";
  }

  position = undefined;

  if(!isDefined(waitnotify) || waitnotify) {
    self waittill(#"explode", position);
  } else {
    position = self.origin;
  }

  if(var_3ad138cd8205b8f2) {
    scalemin *= 0.45;
    scalemid *= 0.45;
    scalemax *= 0.45;
  }

  earthquakeadvanced(scalemax, scalemid, scalemin, duration, position, rangemax, rangemid, rangemin);
  playrumbleonposition(rumbletype, position);
  _screenshakeonposition(position, screenshakerange);
}

function artillery_earthquake(position, duration = 1, scalemax = 0.35, scalemid = 0.15, scalemin = 0.05, radiusmax = 800, radiusmid = 2500, radiusmin = 10000, ignoreclients, playrumble = 1, var_ca144b5ca4279c98 = 1) {
  earthquakeadvanced(scalemax, scalemid, scalemin, duration, position, radiusmax, radiusmid, radiusmin);

  if(playrumble) {
    playrumbleonposition("artillery_rumble", position);
  }

  if(var_ca144b5ca4279c98) {
    _screenshakeonposition(position, radiusmax, ignoreclients);
  }
}

function stealthairstrike_earthquake(position) {
  playrumbleonposition("grenade_rumble", position);
  earthquake(1, 0.6, position, 2000);
}

function airstrike_earthquake(position) {
  playrumbleonposition("artillery_rumble", position);
  earthquake(0.5, 0.65, position, 1000);
  _screenshakeonposition(position, 900);
}

function function_64cd1fd2d72df2a7(position, duration = 1, scalemax = 0.35, scalemid = 0.15, scalemin = 0.05, radiusmax = 800, radiusmid = 2500, radiusmin = 10000, ignoreclients) {
  earthquakeadvanced(scalemax, scalemid, scalemin, duration, position, radiusmax, radiusmid, radiusmin);
  playrumbleonposition("artillery_rumble", position);
  _screenshakeonposition(position, radiusmax, ignoreclients);
}

function pulsegrenade_earthquake(var_c8ae7a834efc10c0) {
  self notify(#"hash_d42763cbb20d174c");
  self endon(#"hash_d42763cbb20d174c");
  thread endondeath();
  self endon(#"end_explode");
  position = undefined;

  if(!isDefined(var_c8ae7a834efc10c0) || var_c8ae7a834efc10c0) {
    self waittill(#"explode", position);
  } else {
    position = self.origin;
  }

  playrumbleonposition("grenade_rumble", position);
  earthquake(0.3, 0.35, position, 800);
}

function engineerdrone_earthquake(var_c8ae7a834efc10c0) {
  self notify(#"hash_d42763cbb20d174c");
  self endon(#"hash_d42763cbb20d174c");
  thread endondeath();
  self endon(#"end_explode");
  position = undefined;

  if(!isDefined(var_c8ae7a834efc10c0) || var_c8ae7a834efc10c0) {
    self waittill(#"explode", position);
  } else {
    position = self.origin;
  }

  playrumbleonposition("grenade_rumble", position);
  earthquake(0.3, 0.35, position, 800);
}

function _screenshakeonposition(position, radius, ignoreclients) {}