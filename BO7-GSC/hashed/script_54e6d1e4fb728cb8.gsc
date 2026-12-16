/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54e6d1e4fb728cb8.gsc
**********************************************/

#using scripts\common\math;

#namespace ftue_camera;

function function_7c311fa7c48e8381(lookatposition, delta, var_26c020ac116fc9fa) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(!function_3f07ff567ee093a8(lookatposition, delta)) {
    waitframe();
  }

  if(isDefined(var_26c020ac116fc9fa)) {
    self[[var_26c020ac116fc9fa]]();
  }
}

function function_9e46e8b4ec3a1434(entity, delta, mindistance) {
  return function_3f07ff567ee093a8(entity.origin, delta, mindistance);
}

function function_3f07ff567ee093a8(position, delta, mindistance) {
  if(distance2d(self.origin, position) > mindistance) {
    return false;
  }

  forward = anglesToForward(self getplayerangles(0));
  normalized = vectorNormalize(position - self getEye());
  return math::anglebetweenvectorsunit(forward, normalized) <= delta;
}