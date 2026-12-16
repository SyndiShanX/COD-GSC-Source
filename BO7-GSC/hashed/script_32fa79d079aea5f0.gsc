/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32fa79d079aea5f0.gsc
**********************************************/

#using scripts\common\trace;

#namespace namespace_50b495c8d5e1c636;

function function_23b19f0f52f2a61e() {
  self endon(#"death");
  self endon(#"hash_748731ff8a12f2e1");
  var_f9263b500d2f17cb = 200;
  var_3d21eec29b566ffb = (0, 0, 1);
  var_6882915fbe83fb53 = self.origin[2];

  while(true) {
    var_64010ecfaf3b88e = (68.3456, 1.86572, 0);
    var_64010ecfaf3b88e = rotatepointaroundvector(var_3d21eec29b566ffb, var_64010ecfaf3b88e, self.angles[1]);
    var_64010ecfaf3b88e = self.origin + var_64010ecfaf3b88e;
    var_fce76671139699d8 = var_64010ecfaf3b88e + var_3d21eec29b566ffb * var_f9263b500d2f17cb;
    var_435031c0d74dddad = var_64010ecfaf3b88e + -1 * var_3d21eec29b566ffb * var_f9263b500d2f17cb;
    groundtrace = trace::ray_trace(var_fce76671139699d8, var_435031c0d74dddad, [self], trace::create_solid_ai_contents(1));

    if(groundtrace["hittype"] != "hittype_none") {
      var_64010ecfaf3b88e = groundtrace["position"];
    }

    var_c0959d1d6060ca36 = -1 * (var_6882915fbe83fb53 - var_64010ecfaf3b88e[2]);
    var_c0959d1d6060ca36 = clamp(var_c0959d1d6060ca36, -45, 45);
    self function_a8fe8d86843b9cee(var_c0959d1d6060ca36);
    waitframe();
  }
}