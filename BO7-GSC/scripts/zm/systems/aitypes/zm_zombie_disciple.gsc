/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\zm\systems\aitypes\zm_zombie_disciple.gsc
*************************************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\callbacks;
#using scripts\zm\systems\zone_manager;
#using scripts\zm\zm_utility;

#namespace zm_zombie_disciple;

function precache(classname, aitypescriptbundle) {
  var_e79e2709aadecfd = agent_utils::function_a1bcd6f672257d86("zombie_base");
  var_86378c265bd6b3c6 = undefined;

  foreach(aitype in var_e79e2709aadecfd) {
    strlen = aitype.size;

    if(!isDefined(var_86378c265bd6b3c6) || var_86378c265bd6b3c6.size > strlen) {
      var_86378c265bd6b3c6 = aitype;
    }
  }

  var_53d1e26e735f3bc4 = var_86378c265bd6b3c6;
  level.var_c9fa5883a2c15ba5 = var_53d1e26e735f3bc4;

  if(!isDefined(level.var_10208ef92cb393b5)) {
    callback::add("on_zombie_disciple_skoll_spawned", &function_1940b732b387aaca);
    callback::add("on_zombie_disciple_skoll_hvt_spawned", &function_1940b732b387aaca);
    callback::add("disciple_check_passive_spawn_location", &disciple_check_passive_spawn_location);
    level.var_10208ef92cb393b5 = 1;
  }
}

function function_1940b732b387aaca(params) {
  callback::add("disciple_check_round_spawn_limits_requested", &function_5092ebdaa9629cf2);
}

function function_5092ebdaa9629cf2(params) {
  var_a45189ff1e34f63c = 0;

  if(zm_utility::function_cf67225ad7a03071() < level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
    self.var_a45189ff1e34f63c = 1;
  }
}

function disciple_check_passive_spawn_location(params) {
  zone = zone_manager::function_90e5c3e2272b0130(params.location);
  return isDefined(zone) && zone.is_active;
}