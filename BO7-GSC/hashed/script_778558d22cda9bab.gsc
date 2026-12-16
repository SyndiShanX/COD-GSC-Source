/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_778558d22cda9bab.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_e79808b1b7f1ca7f;

function autoexec init() {
  utility::registersharedfunc(#"scorpio", #"hash_3104426a6e22a460", &function_7a04ec1a7b64ddd4);
  waittillframeend();

  if(level.var_f101738a21c4e19) {
    return;
  }

  function_7a04ec1a7b64ddd4();
}

function private function_6ea883a716590a21() {
  var_6af9eb55dc6272f7 = ["J_Ankle_LE_Geo_high", "J_Ankle_RI_Geo_high", "J_Elbow_LE_Geo_high", "J_Elbow_RI_Geo_high", "J_Head_Geo_high", "J_Hip_Geo_high", "J_Hip_LE_Geo_high", "J_Hip_RI_Geo_high", "J_Knee_LE_Geo_high", "J_Knee_RI_Geo_high", "J_Leg_Compress_LE_Geo_high", "J_Leg_Compress_RI_Geo_high", "J_Shoulder_LE_Geo_high", "J_Shoulder_RI_Geo_high", "J_Torso_01_Geo_high", "J_Torso_02_Geo_high", "J_Torso_03_Geo_high", "J_Wrist_LE_Geo_high", "J_Wrist_RI_Geo_high"];
  return var_6af9eb55dc6272f7;
}

function private function_e946f45d5b49a29() {
  var_65ed3f6f3bb83344 = [];
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("ob_scorpio_interior_plate_01_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("ob_scorpio_interior_plate_02_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("ob_scorpio_interior_plate_03_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("scorpio_interior_portal_head_entrance", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("scorpio_interior_capacity_trigger", #targetname);
  var_65ed3f6f3bb83344[var_65ed3f6f3bb83344.size] = getEnt("scorpio_interior_entrance_trigger", #targetname);
  return var_65ed3f6f3bb83344;
}

function private function_7a04ec1a7b64ddd4() {
  var_6af9eb55dc6272f7 = function_6ea883a716590a21();

  foreach(value in var_6af9eb55dc6272f7) {
    var_276e0e225b4705eb = getEntArray(tolower(value), #script_noteworthy);

    foreach(var_c56d251fe3f8651a in var_276e0e225b4705eb) {
      var_c56d251fe3f8651a delete();
    }
  }

  var_65ed3f6f3bb83344 = function_e946f45d5b49a29();

  foreach(var_d38f8cf694e917f1 in var_65ed3f6f3bb83344) {
    var_d38f8cf694e917f1 delete();
  }

  var_a0afda31cafd96c4 = getEntArray("scorpio_foot_portal_entrance", #targetname);

  foreach(var_d38f8cf694e917f1 in var_a0afda31cafd96c4) {
    var_d38f8cf694e917f1 delete();
  }
}