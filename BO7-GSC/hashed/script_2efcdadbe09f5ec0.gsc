/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2efcdadbe09f5ec0.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_380ce71bf263d28b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_f86b25f4d21dbe1a;

function private autoexec __init__system__() {
  system::register(#"hash_59943509a12090d9", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"hash_ab3fc7de6867148e", #"create", &function_7375ea046d9b3754);
  utility::add_fx("fuel_tank_explosion", "vfx_sat_zm_tank_impacts_exp_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("fuel_tank_destroyed", "evt_ztron_hazard_redbarrel_explosion");
}

function function_7375ea046d9b3754(trap, var_d8cb42de70d3ce43 = 0) {
  if(!isDefined(level.ztron.var_d7f680212889f013)) {
    level.ztron.var_d7f680212889f013 = [];
  }

  if(var_d8cb42de70d3ce43) {
    level.ztron.var_d7f680212889f013[level.ztron.var_d7f680212889f013.size] = trap;
    return;
  }

  function_761e54a005456a7a(trap);
}

function private function_761e54a005456a7a(trap, var_d8cb42de70d3ce43 = 0) {
  if(!isDefined(trap)) {
    return;
  }

  fuelTank = utility::spawn_model("t10_hed_propane_tank_large_01", trap.origin, trap.angles);

  if(!isDefined(fuelTank)) {
    return;
  }

  fuelTank.var_2195964c8e7ab55e = "fuelTank";
  fuelTank setCanDamage(1);
  fuelTank.health = 300;
  fuelTank.maxhealth = 300;
  fuelTank solid();
  fuelTank enableaimassist();
  fuelTank disconnectPaths();
  fuelTank.var_d62ad5bfd64ba592 = "tag_origin";
  trap.script_model = fuelTank;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  trap thread function_f9c8e3093c254937(fuelTank);
  return trap;
}

function private function_f9c8e3093c254937(var_4d080f710fb8349e) {
  self notify(#"hash_dcf5c4e5c6ecf9c8");
  self endon(#"hash_dcf5c4e5c6ecf9c8");
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  self endon(#"destroy_hazard");
  thread function_39ec2ecdeae1bea(var_4d080f710fb8349e);
  thread function_38b9633cd59a9b4b(var_4d080f710fb8349e);
}

function private function_38b9633cd59a9b4b(var_4d080f710fb8349e) {
  self notify(#"hash_70b6700b8d1e2471");
  self endon(#"hash_70b6700b8d1e2471");
  self endon(#"death");
  self endon(#"destroy_hazard");

  while(true) {
    var_4d080f710fb8349e waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isDefined(attacker) && damage >= 0) {
      var_3f23721405e49c19 = damage > var_4d080f710fb8349e.maxhealth ? var_4d080f710fb8349e.maxhealth : damage;
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(attacker, var_4d080f710fb8349e, "none", meansofdeath, objweapon, var_3f23721405e49c19, point, undefined, undefined, 0, 0);
    }

    if(var_4d080f710fb8349e.health <= 0) {
      var_4d080f710fb8349e.health = 0;
      attacker namespace_c6844df2197438db::function_877f67a87f79e14d("fuel_tank_destroyed");
      playFX(utility::getfx("fuel_tank_explosion"), var_4d080f710fb8349e.origin);
      self notify(#"destroy_hazard");
    }
  }
}

function private function_39ec2ecdeae1bea(var_4d080f710fb8349e) {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");

  if(var_4d080f710fb8349e.health == 0) {
    thread function_c8a7e0943b8f5d2e();
  }

  if(isDefined(self.script_model)) {
    self.script_model notsolid();
    self.script_model setCanDamage(0);
    self.script_model disableaimassist();
    self.script_model thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
  }
}

function private function_c8a7e0943b8f5d2e() {
  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(self.origin) + (0, 0, 100);
  spawnoptions = common_item::function_bc5ff2958b71a708(origin);
  params = spawnStruct();

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    params.overridelifetime = 9999;
  }

  var_1a9f174c7b10df42 = namespace_bf36a39c10a995db::function_71e133b37011bee6("ztron_vehicle_fuel");

  foreach(var_ab65fe8941370d88 in level.players) {
    item = namespace_bf36a39c10a995db::spawnitem(var_1a9f174c7b10df42, origin, 0, spawnoptions, params);
    item.owner = var_ab65fe8941370d88;

    if(item) {
      item hide();
      item showtoplayer(var_ab65fe8941370d88);
    }
  }
}