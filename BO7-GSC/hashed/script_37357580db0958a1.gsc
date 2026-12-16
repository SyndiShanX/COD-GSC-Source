/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_37357580db0958a1.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\vehicle_damage;

#namespace specialty_repair_occupied_vehicle;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  level callback::add(#"player_vehicle_enter", &function_74955eeb0cd63e85);
  level callback::add(#"player_vehicle_exit", &function_471060c8e7d5933d);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_repair_occupied_vehicle", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  bundle = self.var_9842326056fd7207;

  if(!isDefined(bundle.var_ea0d2fc924adf611)) {
    return;
  }

  if(!isDefined(bundle.var_6c2ade758ec6bfc0)) {
    return;
  }

  self.var_9979f16cb2458ebb = {
    #repairinterval: bundle.var_6c2ade758ec6bfc0, #repairamount: bundle.var_ea0d2fc924adf611
  };

  if(self.vehicle) {
    thread function_a135f6bf7c78b020(self.vehicle);
  }
}

function function_eff5d9a49fdbc5cd() {
  self notify("specialty_repair_occupied_vehicle" + "_unset");
  self.var_9979f16cb2458ebb = undefined;
}

function private function_74955eeb0cd63e85(params) {
  if(!isDefined(params)) {
    return;
  }

  vehicle = params.vehicle;
  player = params.player;

  if(isDefined(player.perks["specialty_repair_occupied_vehicle"])) {
    player thread function_a135f6bf7c78b020(vehicle);
  }
}

function private function_471060c8e7d5933d(params) {
  if(!isDefined(params)) {
    return;
  }

  player = params.player;
  player notify(#"exit_vehicle");
}

function private function_a135f6bf7c78b020(vehicle) {
  self notify(#"hash_b69f2b1735d868eb");
  self endon(#"hash_b69f2b1735d868eb");

  if(!isDefined(vehicle)) {
    return;
  }

  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon("specialty_repair_occupied_vehicle" + "_unset");
  self endon(#"exit_vehicle");
  var_575fa5fcfb8b6b1c = self.var_9979f16cb2458ebb.repairamount;
  interval = self.var_9979f16cb2458ebb.repairinterval;

  while(true) {
    if(vehicle.health < vehicle.maxhealth) {
      vehicle vehicle_damage::add_health(var_575fa5fcfb8b6b1c);
    }

    wait interval;
  }
}