/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30b9616be05303bb.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_a53b139e84e26e3a;

function firing_range_target_init() {
  if(!isDefined(level.var_904399428c749bf6) || isDefined(level.var_904399428c749bf6) && !level.var_904399428c749bf6) {
    return;
  }

  s_dest = utility::getStruct(self.target, "targetname");
  var_53f024008686ce5b = spawn("script_model", self.origin);
  var_53f024008686ce5b.angles = self.angles;
  var_970364aa455c50ce = spawnscriptable("t10_machinery_shooting_target_01", self.origin);
  var_970364aa455c50ce.angles = self.angles;
  var_970364aa455c50ce scriptablesetparententity(var_53f024008686ce5b);

  if(isDefined(s_dest)) {
    var_53f024008686ce5b thread firing_range_target(s_dest, var_970364aa455c50ce);
  }
}

function private firing_range_target(s_dest, var_970364aa455c50ce) {
  var_90e54e8000c22e94 = vectorNormalize(s_dest.origin - self.origin);
  var_1d1ab4cffa109e01 = 0;
  n_move_time = 8;

  if(!isDefined(s_dest)) {
    return;
  }

  var_1d1ab4cffa109e01 = distance(self.origin, s_dest.origin);

  if(isDefined(s_dest.script_parameters) && 0) {
    n_move_time = float(s_dest.script_parameters);
  }

  for(var_119917d4bedc568d = var_970364aa455c50ce getscriptablepartstate("pelvis", 1); var_119917d4bedc568d == "visible"; var_119917d4bedc568d = var_970364aa455c50ce getscriptablepartstate("pelvis", 1)) {
    self moveTo(self.origin + var_90e54e8000c22e94 * var_1d1ab4cffa109e01, n_move_time, 0, 0);
    wait n_move_time;
    self moveTo(self.origin + var_90e54e8000c22e94 * var_1d1ab4cffa109e01 * -1, n_move_time, 0, 0);
    wait n_move_time;
  }
}