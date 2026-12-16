/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b806732a6f5fa85.gsc
**********************************************/

#using script_76c2201325c4a523;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_625b03302b7a113f;

function private autoexec __init__system__() {
  system::register(#"hash_532fa4e7bf71092c", undefined, undefined, &function_cbf3141dd279a30b);
}

function private function_cbf3141dd279a30b() {
  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_e1fc422378aacf82();
}

function function_e1fc422378aacf82() {
  level thread function_ea589612afaf2bf5();
}

function function_ea589612afaf2bf5() {
  if(!getdvarint(@ "hash_53e8929882e78ac6", 1)) {
    return;
  }

  if(getdvarint(@ "hash_6dfc320987b819", 0)) {
    var_f09144086aa2c9e3 = ["vehicle_group_a", "vehicle_group_b", "vehicle_group_c", "vehicle_group_d", "vehicle_group_e", "vehicle_group_f", "vehicle_group_g", "vehicle_group_h", "vehicle_group_i"];
    var_c04fe6401200c960 = [];

    foreach(var_e814baa69305ee8a in var_f09144086aa2c9e3) {
      var_4b4699a6304e100f = utility::getStructArray(var_e814baa69305ee8a, "script_noteworthy");
      var_c04fe6401200c960 = arraycombine(var_c04fe6401200c960, namespace_bd84f01aeefe9bd9::function_9e9164d9466ec5be(var_4b4699a6304e100f));
      waitframe();
    }
  } else {
    var_c04fe6401200c960 = namespace_bd84f01aeefe9bd9::function_afb3d1d504450ff2();
  }

  if(var_c04fe6401200c960.size > 0 && isDefined(level.var_37ee95c5464d47be)) {
    [[level.var_37ee95c5464d47be]]("vehicle", var_c04fe6401200c960, &namespace_bd84f01aeefe9bd9::spawn_vehicle);
  }

  callback::callback("ob_vehicles_create_script_done");
}