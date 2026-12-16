/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_404931e7da63a26f.gsc
**********************************************/

#namespace namespace_37c3603ce17d623a;

function function_f52dc1fe2728d92a(radius, height) {
  if(!isDefined(self.var_a86781dcbe906872)) {
    self.var_a86781dcbe906872 = [];
  }

  if(isDefined(height)) {
    vehicles = vehicle_getarrayinradius(self.origin, radius, height);
  } else {
    vehicles = vehicle_getarrayinradius(self.origin, radius);
  }

  var_a5f2452b2a00aff9 = sortbydistance(vehicles, self.origin);

  foreach(vehicle in var_a5f2452b2a00aff9) {
    if(isDefined(vehicle.var_5b4cf7bb85e1db29) && !isDefined(self.var_a86781dcbe906872[vehicle getentitynumber()])) {
      vehicle thread[[vehicle.var_5b4cf7bb85e1db29]](self);
      self.var_a86781dcbe906872[vehicle getentitynumber()] = 1;
      return;
    }
  }
}

function function_1e22c5dde3d1a4d1(ent, callbackfn) {
  ent.var_5b4cf7bb85e1db29 = callbackfn;
}