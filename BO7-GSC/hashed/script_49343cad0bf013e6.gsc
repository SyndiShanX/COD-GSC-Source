/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49343cad0bf013e6.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_1646b3e6cd65adbc;

function private autoexec main() {
  vehicle::register_vehicle_init(%"hash_1ffb8dc1bc638508", &function_5e5b1cdc7ade8b60);
}

function private function_5e5b1cdc7ade8b60() {
  utility::registersharedfunc(%"hash_1ffb8dc1bc638508", #"spawn", &function_4919dc74a72cac01);
}

function private function_4919dc74a72cac01(spawndata, faildata) {
  if(self.classname == "script_vehicle") {
    vehicle = vehicle::function_66838ba16389a6cd(%"hash_1ffb8dc1bc638508", spawndata, self);
  } else {
    vehicle = vehicle::default_spawn(%"hash_1ffb8dc1bc638508", spawndata, faildata);
  }

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle.var_e2f56f41c8d24c59 = 1;
  vehicle vehicle_allowplayerstandon(0);
  return vehicle;
}