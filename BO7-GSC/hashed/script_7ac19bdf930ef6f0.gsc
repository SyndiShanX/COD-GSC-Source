/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ac19bdf930ef6f0.gsc
**********************************************/

#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace namespace_415b9206a2930add;

function private autoexec __init__system__() {
  system::register(#"hash_fe25642fd4a42a84", "nowhere_but_there", &pre_main, undefined);
}

function private pre_main() {
  utility::registersharedfunc("nowhere_but_there", #"hash_9433bcdb1c6b88c0", &function_4bb819aa26adb5ed);
  utility::registersharedfunc("nowhere_but_there", #"hash_9434ac5105f596cf", &function_4424de78367bac9e);
  level.var_a5075772bb06b565 = &function_fd0bac65e140209a;
}

function private function_4bb819aa26adb5ed(e_player) {
  var_283b52cb73b75f6e = e_player.origin + anglesToForward(e_player.angles) * 64;
  var_283b52cb73b75f6e = getrandomnavpoint(var_283b52cb73b75f6e, 110);

  for(n_count = 0; n_count < 5 && (!isDefined(var_283b52cb73b75f6e) || positionwouldtelefrag(var_283b52cb73b75f6e) || !zone_manager::function_65305a611c6226d9(var_283b52cb73b75f6e)); n_count++) {
    var_283b52cb73b75f6e = getrandomnavpoint(e_player.origin, 110);
  }

  if(isDefined(var_283b52cb73b75f6e) && !positionwouldtelefrag(var_283b52cb73b75f6e)) {
    v_dir = vectorNormalize(e_player.origin - var_283b52cb73b75f6e + (0, 0, 32));
    v_angles = vectortoangles(v_dir);
    var_3efd316f3946501d = spawnStruct();
    var_3efd316f3946501d.var_f5d1e3de510e4346 = 1;
    var_3efd316f3946501d.origin = var_283b52cb73b75f6e;
    var_3efd316f3946501d.angles = v_angles;
    self.var_860f55942efed674 = var_283b52cb73b75f6e;

    if(zone_manager::function_65305a611c6226d9(var_283b52cb73b75f6e)) {
      return var_3efd316f3946501d;
    }
  }

  self.var_860f55942efed674 = e_player.origin;
  var_7d2a636b261c6545 = [];

  if(isDefined(level.var_9980bb185b6144a5)) {
    var_7d2a636b261c6545 = [[level.var_9980bb185b6144a5]](var_7d2a636b261c6545);
  }

  var_a87104a582b02a9e = undefined;
  var_7d2a636b261c6545 = utility::get_array_of_closest(self.var_860f55942efed674, var_7d2a636b261c6545);

  foreach(var_670db601def3a0d0 in var_7d2a636b261c6545) {
    if(!positionwouldtelefrag(var_670db601def3a0d0.origin) && zone_manager::function_65305a611c6226d9(var_670db601def3a0d0.origin)) {
      return var_670db601def3a0d0;
    }
  }
}

function private function_4424de78367bac9e(var_1e4139ca72a33905) {
  a_players = getplayersinradius(var_1e4139ca72a33905.origin, 220);

  foreach(player in a_players) {
    if(player != self && player.inlaststand) {
      player laststand::function_75e6bc3d39e1f2bb(self, "last_stand_bgb");
    }
  }
}

function function_fd0bac65e140209a() {
  zone_manager::function_fc479cad41a1ae1d();
}