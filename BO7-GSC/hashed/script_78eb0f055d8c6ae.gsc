/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78eb0f055d8c6ae.gsc
*********************************************/

#using script_318bf1750f5608d0;
#using scripts\mp\zm\zm_utility.gsc;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_fb7329659c768f6;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_bd93c3eb70e92e54;

function private autoexec __init__system__() {
  system::register(#"hash_2295912ca0b2c8ff", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"enemy_spawner", #"create", &function_1191e667b4cfc026);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"enemy_spawner", #"hash_8cebbcca8d2f6a77", &function_32e9dc5ac240b43d);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_enemy_spawner_blow_up", "evt_ztron_hazard_beehive_explode");
}

function function_32e9dc5ac240b43d() {
  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    return;
  }

  level.ztron.var_a72952d4684b663d = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("enemy_spawner");

  foreach(trap in traps) {
    function_1191e667b4cfc026(trap);
  }
}

function function_1191e667b4cfc026(trap, var_d8cb42de70d3ce43 = 0) {
  if(var_d8cb42de70d3ce43) {
    level.ztron.var_a72952d4684b663d[level.ztron.var_a72952d4684b663d.size] = trap;
    return;
  }

  function_9bd296853bbdeb4(trap);
}

function private function_9bd296853bbdeb4(trap, var_d8cb42de70d3ce43 = 0) {
  if(!isDefined(trap)) {
    return;
  }

  assert(isDefined(trap.script_parameters), "<dev string:x24>");
  args = strtok(trap.script_parameters, ";");
  assert(args.size >= 3, "<dev string:x50>");
  spawnparams = spawnStruct();
  spawnparams.aitype = args[0];
  spawnparams.spawncount = int(args[1]);
  spawnparams.spawninterval = int(args[2]);
  spawnparams.spawnradius = args.size >= 4 ? int(args[3]) : 60;
  spawnparams.var_b4b3f1f4bbab5553 = args.size >= 5 ? int(args[4]) : 20;
  spawnparams.modelname = args.size >= 6 ? args[5] : "sat_zm_ztron_props_bee_hive_round";
  spawnparams.onnavmesh = args.size >= 7 ? int(args[6]) : 1;
  spawnparams.var_a05b3d8cfe246310 = spawnparams.modelname == "empty_model";

  if(spawnparams.var_b4b3f1f4bbab5553 >= spawnparams.spawnradius) {
    spawnparams.var_b4b3f1f4bbab5553 = 0;
  }

  trap.spawnparams = spawnparams;
  trap.var_396389b5f7ecfa1c = [];
  var_4d080f710fb8349e = trap function_12e1e4266eeef9ea(spawnparams.modelname, trap.origin, trap.angles);
  trap.script_model = var_4d080f710fb8349e;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  return trap;
}

function private function_12e1e4266eeef9ea(model, origin, angles) {
  var_4d080f710fb8349e = utility::spawn_model(model, origin, angles);

  if(!isDefined(var_4d080f710fb8349e)) {
    return;
  }

  var_4d080f710fb8349e.var_2195964c8e7ab55e = "enemy_spawner";

  if(!self.spawnparams.var_a05b3d8cfe246310) {
    var_4d080f710fb8349e setCanDamage(1);
    var_4d080f710fb8349e.health = 100000;
    var_4d080f710fb8349e.maxhealth = 100000;
    var_4d080f710fb8349e solid();
    var_4d080f710fb8349e enableaimassist();
    var_4d080f710fb8349e disconnectPaths();
    var_4d080f710fb8349e.team = zm_utility::function_bd2c15d9f0354e97();
    var_4d080f710fb8349e.var_d62ad5bfd64ba592 = "tag_origin";
    var_4d080f710fb8349e.objective = var_4d080f710fb8349e objidpoolmanager::createobjective("hud_icon_minimap_player_enemy_ai", zm_utility::function_bd2c15d9f0354e97(), undefined, 1, 1);
    objidpoolmanager::function_9d4895ed38151e46(var_4d080f710fb8349e.objective, 1);
    var_4d080f710fb8349e.var_8fae99d4bc641b29 = utility::spawn_model("empty_model", var_4d080f710fb8349e.origin, var_4d080f710fb8349e.angles);
    var_4d080f710fb8349e.var_8fae99d4bc641b29.health = 1000;
    var_4d080f710fb8349e.var_8fae99d4bc641b29.maxhealth = 1000;
    var_4d080f710fb8349e.var_8fae99d4bc641b29.var_63c94fe1b2260b34 = 1;
    var_4d080f710fb8349e.var_8fae99d4bc641b29.var_36dfdbd7ab796f0f = 4;
    var_4d080f710fb8349e.var_8fae99d4bc641b29.var_818c06f9a89fb0ba = 2;
    var_4d080f710fb8349e.var_8fae99d4bc641b29 thread namespace_52aba2f352ef9408::function_f7544bfa701db406(var_4d080f710fb8349e);
  }

  thread function_44b935fa75a34f25(0, var_4d080f710fb8349e);
  return var_4d080f710fb8349e;
}

function private function_b1dfc68bea18e3a3(params) {
  if(isDefined(params.eattacker) && params.eattacker.team == zm_utility::function_bd2c15d9f0354e97()) {
    return 0;
  }

  return params.idamage;
}

function private function_38b9633cd59a9b4b(var_4d080f710fb8349e) {
  self notify(#"hash_466fd14c7132e24");
  self endon(#"hash_466fd14c7132e24");
  self endon(#"death");
  self endon(#"destroy_hazard");

  while(true) {
    var_4d080f710fb8349e waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, dflags, objweapon);
    var_4d080f710fb8349e.health = var_4d080f710fb8349e.maxhealth;

    if(attacker && var_4d080f710fb8349e.team == attacker.team) {
      continue;
    }

    if(damage > var_4d080f710fb8349e.var_8fae99d4bc641b29.health) {
      damage = var_4d080f710fb8349e.var_8fae99d4bc641b29.health;
    }

    if(isDefined(attacker) && damage >= 0) {
      var_4d080f710fb8349e.var_8fae99d4bc641b29.health -= damage;
      namespace_52aba2f352ef9408::function_eb8ba16055d6da7c(attacker, var_4d080f710fb8349e, "none", meansofdeath, objweapon, damage, point, undefined, undefined, 0, 0);
    }

    if(var_4d080f710fb8349e.var_8fae99d4bc641b29.health <= 0) {
      var_4d080f710fb8349e.health = 0;
      var_4d080f710fb8349e.var_8fae99d4bc641b29.health = 0;
      self notify(#"destroy_hazard");
    }
  }
}

function private function_44b935fa75a34f25(damaged, var_4d080f710fb8349e) {
  self notify(#"hash_809ff6882c28485");
  self endon(#"hash_809ff6882c28485");
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  self endon(#"destroy_hazard");
  thread function_336b074392cc657a();

  if(!self.spawnparams.var_a05b3d8cfe246310) {
    thread function_38b9633cd59a9b4b(var_4d080f710fb8349e);
  }

  namespace_52aba2f352ef9408::function_2f4d27d87e05d778();

  while(true) {
    if(function_edcb1f73a882dbfd()) {
      thread function_c8a41f2af9198553();
      self.var_2d8041df79adb2db = gettime() + self.spawnparams.spawninterval * 1000;
    }

    wait 1;
  }
}

function private function_c8a41f2af9198553() {
  self notify(#"hash_8af19cba3721985e");
  self endon(#"hash_8af19cba3721985e");
  self endon(#"death");
  params = self.spawnparams;
  var_410cf583d632eec7 = namespace_652a29c8f9370278::function_96eea0d09d5640d1(params.aitype);
  minradius = params.var_b4b3f1f4bbab5553;
  radius = params.spawnradius;
  assert(isDefined(var_410cf583d632eec7), "<dev string:x85>" + params.aitype + "<dev string:x8e>");

  for(i = 0; i < params.spawncount; i++) {
    pos = self.origin + anglesToForward((0, randomfloat(360), 0)) * (minradius + randomfloat(radius - minradius));

    if(params.onnavmesh > 0) {
      spawnpos = getclosestpointonnavmesh(pos);
    } else {
      spawnpos = pos;
    }

    enemy = namespace_652a29c8f9370278::function_acee91c445fafd29(var_410cf583d632eec7, spawnpos, undefined, undefined, 1, 1);
    enemy thread function_c6c9ee17531aecd4(self);
    self.var_396389b5f7ecfa1c[self.var_396389b5f7ecfa1c.size] = enemy;
  }
}

function private function_c6c9ee17531aecd4(trap) {
  self notify(#"hash_356001e2ab72aa5a");
  self endon(#"hash_356001e2ab72aa5a");
  level endon(#"ztron_game_is_over");
  trap endon(#"destroy_hazard");
  self waittill(#"death");
  trap.var_396389b5f7ecfa1c = arrayremove(trap.var_396389b5f7ecfa1c, self);
}

function private function_edcb1f73a882dbfd() {
  if(!isDefined(self.var_2d8041df79adb2db) || !isDefined(self.var_396389b5f7ecfa1c)) {
    return true;
  }

  self.var_396389b5f7ecfa1c = function_5713d46873b29625(self.var_396389b5f7ecfa1c);

  if(self.var_2d8041df79adb2db <= gettime() && self.var_396389b5f7ecfa1c.size == 0) {
    return true;
  }

  return false;
}

function private function_336b074392cc657a() {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(0);
  self waittill(#"destroy_hazard");

  if(isDefined(self.script_model)) {
    if(!self.spawnparams.var_a05b3d8cfe246310) {
      self.script_model notsolid();
      self.script_model setCanDamage(0);
      self.script_model disableaimassist();
      self.script_model.var_8fae99d4bc641b29.var_63c94fe1b2260b34 = 0;
      self.script_model.var_8fae99d4bc641b29 namespace_eef853ad4be91b48::function_9388be3599d2c7a9(self.script_model.var_8fae99d4bc641b29);

      if(isDefined(self.script_model.objective) && !objidpoolmanager::function_1eca7bd1a3a49a4d(self.script_model.objective)) {
        objidpoolmanager::function_47538e88c008b84b(self.script_model.objective);
        objidpoolmanager::returnobjectiveid(self.script_model.objective);
      }

      playFXOnTag(utility::getfx("ztron_hazard_enemy_spawner_explode"), self.script_model, "tag_origin");
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_enemy_spawner_blow_up", self.script_model.origin);
    }

    self.script_model thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(2);
  }
}