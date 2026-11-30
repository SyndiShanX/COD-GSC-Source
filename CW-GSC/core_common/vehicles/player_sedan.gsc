/*************************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: core_common\vehicles\player_sedan.gsc
*************************************************/

#using scripts\core_common\callbacks_shared;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;
#using scripts\core_common\vehicle_shared;

#namespace player_sedan;

function private autoexec __init__system__() {
  system::register(#"player_sedan", &preinit, undefined, undefined, #"player_vehicle");
}

function private preinit() {
  vehicle::add_main_callback("player_sedan", &function_3ca3e81e);
}

function private function_3ca3e81e() {
  self setmovingplatformenabled(1, 0);
  callback::function_d8abfc3d(#"on_player_vehicle_enter", &function_9c00eeec);
  callback::function_d8abfc3d(#"on_player_vehicle_exit", &function_9303f902);
  self.var_84fed14b = 40;
  self.var_d6691161 = 175;
  self.var_5d662124 = 2;
}

function function_9c00eeec(params) {
  player = params.player;

  if(!isDefined(player)) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  occupants = self getvehoccupants();

  if(!isDefined(occupants) || occupants.size <= 1) {
    self playSound(#"fly_car_door_window");
    self vehicle::toggle_control_bone_group(1, 1);
  }
}

function function_9303f902(params) {
  player = params.player;

  if(!isDefined(player)) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  occupants = self getvehoccupants();

  if(!isDefined(occupants) || occupants.size == 0) {
    self playSound(#"fly_car_door_window");
    self vehicle::toggle_control_bone_group(1, 0);
  }
}