/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26f6d13ef5209bb4.gsc
**********************************************/

#namespace render_utility;

function function_2636a65c7f96feff(aberration, radius, strength, distortion) {
  assert(isDefined(self));
  assert(isPlayer(self));

  if(isDefined(aberration)) {
    self setclientomnvar("chromatic_aberration_override", aberration);
  }

  if(isDefined(radius)) {
    self setclientomnvar("chromatic_aberration_radius_override", radius);
  }

  if(isDefined(strength)) {
    self setclientomnvar("chromatic_aberration_strength_override", strength);
  }

  if(isDefined(distortion)) {
    self setclientomnvar("chromatic_aberration_distortion_override", distortion);
  }
}

function function_7d5ac95f0cd3294a() {
  assert(isDefined(self));
  assert(isPlayer(self));
  self setclientomnvar("chromatic_aberration_override", 0);
  self setclientomnvar("chromatic_aberration_radius_override", 0);
  self setclientomnvar("chromatic_aberration_strength_override", 0);
  self setclientomnvar("chromatic_aberration_distortion_override", 0);
}