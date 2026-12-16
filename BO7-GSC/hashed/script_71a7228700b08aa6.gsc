/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71a7228700b08aa6.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_d77bf41d44d11cb4;

function private autoexec __init__system__() {
  system::register(#"hash_f18c10ed4e1c87b7", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"crate", #"create", &function_7ada25466eadacf6);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"crate", #"hash_8cebbcca8d2f6a77", &function_4008b3c7f3fcee35);
  utility::add_fx("ztron_crate_reward", "vfx_sat_zm_racing_shooting_fireworks_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_sound_crate_reward", "evt_ztron_pickup_giftbox_fireworks");
}

function function_4008b3c7f3fcee35() {
  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    return;
  }

  level.ztron.var_f3ec6a2c4160617d = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("crate");

  foreach(trap in traps) {
    function_7ada25466eadacf6(trap);
  }
}

function function_7ada25466eadacf6(trap, var_d8cb42de70d3ce43 = 0) {
  if(var_d8cb42de70d3ce43) {
    level.ztron.var_f3ec6a2c4160617d[level.ztron.var_f3ec6a2c4160617d.size] = trap;
    return;
  }

  function_71a2fa06c78812d4(trap);
}

function private function_bec4564a081f2228() {
  models = ["sat_zm_ztron_props_crate24x32", "sat_zm_ztron_props_crate24x32x48", "sat_zm_ztron_props_crate24x32x64"];
  return models[randomintrange(0, models.size)];
}

function private function_71a2fa06c78812d4(trap, var_d8cb42de70d3ce43 = 0) {
  if(!isDefined(trap)) {
    return;
  }

  trap.var_d9906d678f78a3fa = trap.script_parameters ?? % "hash_d8df79ceee86ed7";
  model = function_bec4564a081f2228();
  var_4d080f710fb8349e = trap function_f8fe90c9a0e9b29a(model, trap.origin, trap.angles);
  trap.script_model = var_4d080f710fb8349e;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  return trap;
}

function private function_f8fe90c9a0e9b29a(model, origin, angles) {
  var_4d080f710fb8349e = utility::spawn_model(model, origin, angles);

  if(!isDefined(var_4d080f710fb8349e)) {
    return;
  }

  var_4d080f710fb8349e.var_2195964c8e7ab55e = "crate";
  var_4d080f710fb8349e setCanDamage(1);
  var_4d080f710fb8349e.health = 1000;
  var_4d080f710fb8349e.maxhealth = 1000;
  var_4d080f710fb8349e solid();
  var_4d080f710fb8349e enableaimassist();
  var_4d080f710fb8349e disconnectPaths();
  var_4d080f710fb8349e.var_d62ad5bfd64ba592 = "tag_origin";
  thread function_15a4f170b867714d(0, var_4d080f710fb8349e);
  return var_4d080f710fb8349e;
}

function private function_15a4f170b867714d(damaged, var_4d080f710fb8349e) {
  self notify(#"hash_381eeb688d1477f8");
  self endon(#"hash_381eeb688d1477f8");
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  self endon(#"destroy_hazard");
  thread function_39ec2ecdeae1bea(var_4d080f710fb8349e);
  thread function_38b9633cd59a9b4b(var_4d080f710fb8349e);
}

function private function_38b9633cd59a9b4b(var_4d080f710fb8349e) {
  self notify(#"hash_84bdd766e928fc19");
  self endon(#"hash_84bdd766e928fc19");
  self endon(#"death");
  self endon(#"destroy_hazard");

  while(true) {
    var_4d080f710fb8349e waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isDefined(attacker) && damage >= 0) {
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(attacker, var_4d080f710fb8349e, "none", meansofdeath, objweapon, damage, point, undefined, undefined, 0, 0);
    }

    if(var_4d080f710fb8349e.health <= 0) {
      var_4d080f710fb8349e.health = 0;
      self notify(#"destroy_hazard");
    }
  }
}

function private function_39ec2ecdeae1bea(var_4d080f710fb8349e) {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");

  if(var_4d080f710fb8349e.health == 0) {
    thread function_3d72a454dcc442e7();
    thread function_66c6302a133e4c32();
  }

  if(isDefined(self.script_model)) {
    self.script_model notsolid();
    self.script_model setCanDamage(0);
    self.script_model disableaimassist();
    self.script_model thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
  }
}

function private function_3d72a454dcc442e7() {
  playFX(utility::getfx("ztron_crate_reward"), self.origin);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_sound_crate_reward");
  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(self.origin);
  spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(origin);
  itemnames = common_item::function_e36125b8d87d8baf(self.var_d9906d678f78a3fa, 5);

  foreach(itemname in itemnames) {
    params = spawnStruct();
    type = getscriptbundlefieldvalue(itemname, #"hash_19d96f2896a51b3");

    if(type == #"gem") {
      if(!isDefined(params.launchforce)) {
        params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 200);
      }
    }

    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(itemname, origin, 52, spawnoptions, params);
  }
}

function private function_66c6302a133e4c32() {
  var_df30f0fb56850d9b = utility::getStructArray(self.target, "targetname");

  foreach(trap in var_df30f0fb56850d9b) {
    trap.var_4e8d6a50d83d5156 = 0;
    namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(#"rats_horde", #"create", trap, 0);
  }
}