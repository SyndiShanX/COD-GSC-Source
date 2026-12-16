/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\quaked\script_struct_sat_mil_tank_fmbt.gsc
**************************************************************/

#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_b6f16a9deda62c88;

function private autoexec main() {
  vehicle::register_vehicle_init(%"hash_5efdddfa8f702be2", &function_469fa1a2923b8ae4);
}

function function_469fa1a2923b8ae4() {
  if(!vehicle::should_init(%"hash_5efdddfa8f702be2")) {
    return;
  }

  vehicle::generic_init(%"hash_5efdddfa8f702be2");
  utility::registersharedfunc(%"hash_5efdddfa8f702be2", #"spawn", &function_17e05611c164b8bd);
}

function function_17e05611c164b8bd(spawndata, faildata) {
  vehicle = vehicle::default_spawn(%"hash_5efdddfa8f702be2", spawndata, faildata);

  if(!isDefined(vehicle)) {
    return;
  }

  println("<dev string:x24>");
  var_b3dcdadf2bb5e985 = vehicle gettagorigin("tag_turret");
  var_23db8de495c48712 = vehicle gettagangles("tag_turret");
  collision = spawn("script_model", var_b3dcdadf2bb5e985);
  collision.angles = var_23db8de495c48712;
  collision setModel(%"veh_sat_mil_tank_fmbt_turret_hmh");
  collision linkTo(vehicle, "tag_turret");
  collision.parent = vehicle;
  collision hideallparts();
  vehicle.var_9ef21f94769c2de0 = collision;
  vehicle thread function_d041234dab436269();
  return vehicle;
}

function private function_d041234dab436269() {
  level endon(#"game_ended");
  self endon(#"vehicle_deleted");
  self waittill(#"death");
  self.var_9ef21f94769c2de0 delete();
}