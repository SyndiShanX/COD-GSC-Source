/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6386400ab764805e.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_73bee75e23f6ad38;

function private autoexec __init__system__() {
  system::register(#"hash_eeeb7b242f502567", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"conveyor_belt", #"create", &function_a20f047ce129dc07);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"conveyor_belt", #"hash_8cebbcca8d2f6a77", &function_4a94df93a5d17d9d);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_conveyor_belt_lp", "amb_ztron_conveyor_belt_lp", 1);
}

function function_a20f047ce129dc07(trap, page = 0) {
  if(page) {
    level.ztron.var_a736e6b117a099c9[level.ztron.var_a736e6b117a099c9.size] = trap;
    return;
  }

  target = utility::getStruct(trap.target, "targetname");
  trap.target_point = target.origin;
  trap.var_e713c83a557be5e0 = float(trap.script_parameters);
  function_a514f11da84ae618(trap, page);
}

function function_4a94df93a5d17d9d() {
  level.ztron.var_a736e6b117a099c9 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("conveyor_belt");

  foreach(trap in traps) {
    function_a20f047ce129dc07(trap);
  }
}

function function_a514f11da84ae618(trap, var_d8cb42de70d3ce43 = 0) {
  var_4d080f710fb8349e = spawnStruct();
  var_4d080f710fb8349e.start_point = trap.origin;
  var_4d080f710fb8349e.end_point = trap.target_point;
  dir = vectorNormalize(var_4d080f710fb8349e.end_point - var_4d080f710fb8349e.start_point);
  var_4d080f710fb8349e.angles = vectortoangles(dir);
  var_4d080f710fb8349e.var_6a802d00fef30e24 = length(var_4d080f710fb8349e.end_point - var_4d080f710fb8349e.start_point) / trap.var_e713c83a557be5e0;
  var_4d080f710fb8349e.interval = 128 / length(var_4d080f710fb8349e.end_point - var_4d080f710fb8349e.start_point) * var_4d080f710fb8349e.var_6a802d00fef30e24;
  var_4d080f710fb8349e.var_34813431888c812b = [];
  count = floor(length(var_4d080f710fb8349e.end_point - var_4d080f710fb8349e.start_point) / 128);

  for(i = 0; i <= count; i++) {
    spawn_point = trap.origin + 128 * i * dir;
    var_4d080f710fb8349e thread function_a9dfaab8de20f2a5(spawn_point);
  }

  trap thread function_2b9b6e25729a49b5(var_4d080f710fb8349e);
  trap.script_model = var_4d080f710fb8349e;
  trap.tag_origin = utility::spawn_model("tag_origin", trap.origin, trap.angles);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_conveyor_belt_lp", undefined, trap.tag_origin);
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
}

function function_a9dfaab8de20f2a5(spawnpoint) {
  self endon(#"destroy_hazard");
  var_6a802d00fef30e24 = length(self.end_point - spawnpoint) / length(self.end_point - self.start_point) * self.var_6a802d00fef30e24;
  model = utility::spawn_model(%"decor_dock_platform_64x128_ztron", spawnpoint, self.angles);
  self.var_34813431888c812b[self.var_34813431888c812b.size] = model;
  model moveTo(self.end_point, var_6a802d00fef30e24);
  wait var_6a802d00fef30e24;
  self.var_34813431888c812b = arrayremove(self.var_34813431888c812b, model);
  model delete();
}

function function_820c09fa705342de(trap) {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  namespace_c6844df2197438db::function_7f6675ec960961b3(trap.tag_origin);
  wait 0.5;

  foreach(model in self.var_34813431888c812b) {
    model delete();
  }

  trap.script_model = undefined;
  trap.tag_origin delete();
}

function function_2b9b6e25729a49b5(var_4d080f710fb8349e) {
  var_4d080f710fb8349e endon(#"destroy_hazard");
  var_4d080f710fb8349e thread function_820c09fa705342de(self);

  while(true) {
    wait var_4d080f710fb8349e.interval;
    var_4d080f710fb8349e thread function_a9dfaab8de20f2a5(var_4d080f710fb8349e.start_point);
  }
}