/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5017f9a55394829.gsc
*********************************************/

#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\utility\player_utility;

#namespace namespace_5a508f0651dd1d8f;

function private autoexec __init__system__() {
  system::register(#"hash_8ff6567773775c6a", undefined, &function_4a12e3c7e2138634, undefined);
}

function private function_4a12e3c7e2138634() {
  utility::registersharedfunc(#"spatial_zone", #"getplayersinspatialzonesphere", &getplayersinspatialzonesphere);
  utility::registersharedfunc(#"spatial_zone", #"couldplayersbenearspatialzonesphere", &couldplayersbenearspatialzonesphere);
}

function getplayersinspatialzonesphere(sphereorigin, sphereradius, excludedplayers = []) {
  return player_utility::script_getplayersinradius(sphereorigin, sphereradius, undefined, excludedplayers);
}

function couldplayersbenearspatialzonesphere(sphereorigin, sphereradius) {
  var_26c7eafc008d19c0 = getdvarfloat(@ "hash_7cea12faaeb9d47");
  var_d82471ebe160fb46 = 500;
  var_5747cb0cf9173bbe = 150;

  if(!isvector(sphereorigin)) {
    return false;
  }

  if(sphereradius > var_26c7eafc008d19c0) {
    return true;
  }

  var_dc6e9a378cdaf910 = getinfluencedistanceatposition(sphereorigin);
  radiusdistance = max(sphereradius, var_d82471ebe160fb46);
  radiusdistance += var_5747cb0cf9173bbe;

  if(var_dc6e9a378cdaf910 <= radiusdistance) {
    return true;
  }

  return false;
}