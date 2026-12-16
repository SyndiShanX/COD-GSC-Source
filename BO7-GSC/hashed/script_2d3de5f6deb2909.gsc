/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d3de5f6deb2909.gsc
*********************************************/

#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\mp\flags;

#namespace specialty_outline_enemy_vehicles;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_outline_enemy_vehicles", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  self.var_1d3c49652b764335 = {
    #hudoutline: self.var_9842326056fd7207.var_bfc4e2286570f78d, #var_c10a6de729f0e4e4: self.var_9842326056fd7207.var_7c6b448f5058f43
  };
  thread function_81750e775da7ad4b();
}

function function_eff5d9a49fdbc5cd() {
  self notify(#"hash_fa7d1f4bb4203a01");
  self.var_1d3c49652b764335 = undefined;
  function_85e9a5de0b65f845();
}

function function_81750e775da7ad4b() {
  self notify(#"hash_81311b1649d3e367");
  self endon(#"hash_81311b1649d3e367");
  level endon(#"game_ended");
  self endon(#"hash_fa7d1f4bb4203a01");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");
  self.var_e8a78c1731b49279 = [];

  while(true) {
    var_a4b8ba057e8c7245 = function_a870dcfd8f3eda2d();

    foreach(vehicle in var_a4b8ba057e8c7245) {
      entnum = vehicle getentitynumber();

      if(!self.var_e8a78c1731b49279[entnum]) {
        id = outline::outlineenableforplayer(vehicle, self, self.var_1d3c49652b764335.hudoutline ?? "sat_mp_engineer", "perk");
        self.var_e8a78c1731b49279[entnum] = {
          #vehicle: vehicle, #id: id
        };
      }
    }

    foreach(entnum, data in self.var_e8a78c1731b49279) {
      if(!arraycontains(var_a4b8ba057e8c7245, data.vehicle)) {
        outline::outlinedisable(id, data.vehicle);
        self.var_e8a78c1731b49279[entnum] = undefined;
      }
    }

    wait 1;
  }
}

function private function_a870dcfd8f3eda2d() {
  vehiclesinrange = function_c44b31a67523b336(level.vehicle.all, self.origin, self.var_1d3c49652b764335.var_c10a6de729f0e4e4);
  validvehicles = [];

  foreach(vehicle in vehiclesinrange) {
    if(!vehicle.isempty && vehicle.ownerteam && vehicle.ownerteam != self.team) {
      validvehicles[validvehicles.size] = vehicle;
    }
  }

  return validvehicles;
}

function private function_85e9a5de0b65f845() {
  foreach(data in self.var_e8a78c1731b49279) {
    outline::outlinedisable(data.id, data.vehicle);
  }

  self.var_e8a78c1731b49279 = undefined;
}