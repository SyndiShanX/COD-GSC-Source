/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_765e03d786b4ec4.gsc
*********************************************/

#using script_380ce71bf263d28b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b707a42eddfb6cf4;

function private autoexec __init__system__() {
  system::register(#"hash_5a6d7094e41a1d3d", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"fireball", #"create", &function_f8b3e1f72186d094);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"fireball", #"hash_8cebbcca8d2f6a77", &function_5efc8ea63b8db9bb);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_fireball_emit", "zmb_ztron_fireball_emit");
}

function function_307b74ef26cc307f() {
  self notify(#"hash_e46ff54a43f0c4d8");
  self endon(#"hash_e46ff54a43f0c4d8");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  waitframe();

  if(isDefined(self.var_4d080f710fb8349e)) {
    self.var_4d080f710fb8349e delete();
  }
}

function function_f8b3e1f72186d094(trap, var_d8cb42de70d3ce43) {
  trap.weapon = level.ztron.var_68a7c3d3b3fe12a7;

  if(isDefined(trap.script_parameters)) {
    toks = strtok(trap.script_parameters, ";");

    if(toks.size > 0) {
      trap.model = toks[0];

      if(toks[1] == "gravity") {
        trap.weapon = level.ztron.var_f8817e403683ca16;
      }
    }
  }

  if(!isDefined(trap.model)) {
    trap.model = "ztron_fireball_trap";
  }

  var_4d080f710fb8349e = utility::spawn_model(trap.model, trap.origin, trap.angles);
  trap.var_4d080f710fb8349e = var_4d080f710fb8349e;
  trap.velocity = 200;
  trap thread function_2ddd57986a26b331();
  return trap;
}

function function_5efc8ea63b8db9bb() {
  level.ztron.var_803907f9bdaeaa4d = [];
  level.ztron.var_68a7c3d3b3fe12a7 = makeweapon("sat_la_ztron_fireball");
  level.ztron.var_f8817e403683ca16 = makeweapon("sat_la_ztron_fireball_gravity");

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("fireball");
  }

  foreach(trap in traps) {
    function_f8b3e1f72186d094(trap);
  }
}

function function_2ddd57986a26b331() {
  self notify(#"hash_4e0249c75e956ac1");
  self endon(#"hash_4e0249c75e956ac1");
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  thread function_307b74ef26cc307f();

  if(!isDefined(self.var_4d080f710fb8349e)) {
    self notify(#"destroy_hazard");
    return;
  }

  self.var_4d080f710fb8349e endon(#"death");
  waitframe();

  if(self.var_4d080f710fb8349e tagexists("tag_flash_lvl3_le")) {
    origin = self.var_4d080f710fb8349e gettagorigin("tag_flash_lvl3_le");
    angles = self.var_4d080f710fb8349e gettagangles("tag_flash_lvl3_le");
  } else {
    origin = self.var_4d080f710fb8349e.origin;
    angles = self.var_4d080f710fb8349e.angles;
  }

  var_c7db39bca2952410 = self.velocity;
  var_f0a2b14fc71f0183 = self.velocity * 0.08;
  minwait = 5;
  maxwait = 10;

  while(true) {
    closestplayer = namespace_52aba2f352ef9408::function_5daccb5b5c655ae5(origin, 1800);

    if(!isDefined(closestplayer)) {
      wait 2;
      continue;
    }

    for(rounds = randomint(3) + 1; rounds > 0; rounds--) {
      launchvector = 10000 * anglesToForward(angles);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_fireball_emit", undefined, self.var_4d080f710fb8349e);
      magicbullet(self.weapon, origin, origin + launchvector);
      wait randomfloatrange(1, 4);
    }

    wait randomfloatrange(minwait, maxwait);
  }
}