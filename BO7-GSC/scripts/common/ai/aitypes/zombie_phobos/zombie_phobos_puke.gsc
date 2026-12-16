/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_puke.gsc
**************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spithose.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_747233989e7e890d;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_2d0a57ffee9b23a0;

function function_f252f41a4c0efa0a(var_4b4d72d84afd1ebd) {}

function function_b688e1b873f45f93() {
  function_9fae9accbe0fd1ef();
}

function function_b9c24965924a2f8d(taskid, params) {
  var_9fc358fae8286538 = gettime() - (self.var_9e4f0a94ce2542ca ?? self.birthtime);
  var_41a56ae8b462ba1a = clamp(math::remap(var_9fc358fae8286538, 0, utility::function_4b74c15943231980(120), 0, 1), 0, 1);
  return var_41a56ae8b462ba1a;
}

function function_f190c572c2d540d3(taskid, params) {
  return 0.6;
}

function function_2689cd4de3a67e54(taskid, params) {
  return 0.35;
}

function function_90503d708f1a5b0f(taskid, params) {
  var_defb0cc400ac09a0 = zombie_phobos_metabones::function_d106078919e7275f() / 8;
  return var_defb0cc400ac09a0;
}

function function_4fddfc6d93c86d7e(taskid, params) {
  var_5ca3cc62ad480151 = gettime() - (self.var_994139ce3c3cecf1 ?? 0);
  var_7e953d5d70f88d13 = gettime() - (self.var_e93cc47a6f947ce5 ?? 0);
  var_6fd8a4cdd854978b = min(var_5ca3cc62ad480151, var_7e953d5d70f88d13);
  var_8126c50c555965d3 = clamp(math::remap(var_6fd8a4cdd854978b, 0, utility::function_4b74c15943231980(15), 1, 0.5), 0.5, 1);
  return var_8126c50c555965d3;
}

function function_e98d9fbc0a020c3a(taskid, params) {
  targets = self function_f017e352a29a57a1(self.origin, 3000, 1);
  var_183a89e9b23e8aed = 0;

  foreach(target in targets) {
    if(self cansee(target)) {
      var_183a89e9b23e8aed += 1;
    }
  }

  var_36d3d3b0b3981883 = 0;

  if(var_183a89e9b23e8aed > 0) {
    var_36d3d3b0b3981883 = math::remap(var_183a89e9b23e8aed / targets.size, 0, 1, 0.5, 1);
  }

  return var_36d3d3b0b3981883;
}

function function_cb89691e559a27c0(taskid, params) {
  var_755b44fafdba522f = self.origin + anglesToForward(self.angles) * 200;
  hit_wall = navtrace(self.origin, var_755b44fafdba522f, self);

  if(hit_wall) {
    return anim.failure;
  }

  return anim.success;
}

function function_806096f05c885258() {
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  thread function_944d16118376ec87();
}

function function_130b5d712402d7e3() {
  namespace_e35cf5e19cb4a348::function_51e38bfee277eed1();
}

function private function_72dec4b341ebbbc8() {
  self.var_9e4f0a94ce2542ca = gettime();
  var_4ecbecea68f9f02a = function_280534335219c0e5();
  level callback::callback("phobos_puke_vo");
  self function_786bb6aa1b76c7ee("puke_end_time", gettime() + getdvarfloat(@ "hash_1209a3be87827aa", 1000) * var_4ecbecea68f9f02a + 1000);
  thread utility::thread_on_notify("puke_zombies", &function_9464570ccdf080fd, self, self, ["death", "puke_end"]);
}

function private function_944d16118376ec87() {
  self endon(#"death");

  while(true) {
    self waittill(#"puke_start");
    function_72dec4b341ebbbc8();
    self waittill(#"puke_end");
  }
}

function function_9464570ccdf080fd() {
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("vomit", "straight_down");
  var_4ecbecea68f9f02a = function_280534335219c0e5();
  var_342976f572f635d7 = function_1429567d6a7418fd();
  spawn_point = function_fec5fb82cf63a71e();

  if(!isDefined(spawn_point)) {
    return;
  }

  zombie_phobos_metabones::function_2b7c1d11b4ee6412(self);
  var_23785c82e407b454 = 0;

  while(var_23785c82e407b454 < var_4ecbecea68f9f02a) {
    zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_342976f572f635d7, spawn_point, self.angles, self.team);

    if(isDefined(zombie)) {
      zombie.no_powerups = self.var_3ba3e94c66925be3;
      zombie.var_7a679e69584d580c = &namespace_7e1f292ab5d9b01c::function_de99d28d05984f96;
      function_29b311dc224829f8(zombie, self);
      zombie namespace_5ab1d264026f6371::function_24f16fda82b04529(anglesToForward(self.angles) + (randomfloatrange(-0.5, 0.5), 0 + randomfloatrange(-0.5, 0.5), -1.5), 200, namespace_5ab1d264026f6371::function_7675d8c512712a21(1, 0, 0), "intentional_drop");
      wait 1;
    }

    var_23785c82e407b454 += 1;
  }

  utility::function_7c10ea82c1e305b8("vomit", "off");
}

function function_29b311dc224829f8(zombie, phobos) {
  zombie zombie_utils::function_b9f07a39b299f9d6(zombie_utils::function_4bf8f8029470b1a() + 10);
  zombie zombie_utils::function_a8ce00e0448cb6f0("run", "phobos_spawn_base", 6);
  zombie zombie_utils::function_a8ce00e0448cb6f0("sprint", "phobos_spawn", 30);
  zombie utility::function_32b24db3127bff40("phobos_empowered", "on");
  zombie utility::ent_flag_set("phobos_empowered");
  zombie.var_6c41e8e873b7594e *= 2;
  var_1a4c1db1bacef40a = 5;
  zombie thread utility::delaythread(var_1a4c1db1bacef40a, &zombie_utils::function_a8ce00e0448cb6f0, undefined, "phobos_spawn", 30);
  zombie thread val::set_for_time(var_1a4c1db1bacef40a, "phobos_empowered_run_away", "ignore_ai_collision", 1);
  zombie zombie_utils::function_dfae6a5bd222c586(&function_302c0e6242d3f6d);
  zombie.owner = phobos;
  zombie.forceannihilate = 1;
  zombie.var_2f19a8c77bc6bb8d = "roar_end";
  params = spawnStruct();
  params.zombie = zombie;
  zombie callback::callback("on_zombie_phobos_spawn_empowered", params);
}

function private function_302c0e6242d3f6d(params) {
  if(params.smeansofdeath != "MOD_MELEE" && params.sweapon.damagemodcategory != #"melee") {
    if(params.smeansofdeath == "MOD_ELEMENTAL_DARK" || params.var_5e5a2456deacd236 == "dark") {
      params.var_ff33243f5be1fe3b = min(params.var_ff33243f5be1fe3b, 0.3);
    } else {
      params.var_ff33243f5be1fe3b = min(params.var_ff33243f5be1fe3b, 0.1);
    }
  }

  return params.idamage;
}

function function_fec5fb82cf63a71e() {
  var_2f56d7b314ebf9fd = self gettagorigin("j_jaw") + (0, 0, -20);
  var_755b44fafdba522f = (var_2f56d7b314ebf9fd[0], var_2f56d7b314ebf9fd[1], self.origin[2]);
  var_df3368937a615ae9 = getrandomnavpoint(var_755b44fafdba522f, 5, undefined, undefined, 1);

  if(!isDefined(var_df3368937a615ae9)) {
    return;
  }

  spawn_point = (var_df3368937a615ae9[0], var_df3368937a615ae9[1], var_df3368937a615ae9[2] + 100);
  return spawn_point;
}

function function_1429567d6a7418fd() {
  aitype = function_b3988325430ce242("zombie_base_toxic");
  return aitype;
}

function function_280534335219c0e5() {
  var_4ecbecea68f9f02a = 1;
  var_20e35377fb0057f7 = zombie_phobos_metabones::function_d106078919e7275f();

  if(var_20e35377fb0057f7 <= 2) {
    var_4ecbecea68f9f02a = 1;
  } else if(var_20e35377fb0057f7 <= 4) {
    var_4ecbecea68f9f02a = 2;
  } else if(var_20e35377fb0057f7 <= 6) {
    var_4ecbecea68f9f02a = 3;
  } else if(var_20e35377fb0057f7 <= 8) {
    var_4ecbecea68f9f02a = 4;
  }

  return var_4ecbecea68f9f02a;
}

function private function_9fae9accbe0fd1ef() {
  devgui::function_9082edeb5db93280("<dev string:x98>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb0>", "<dev string:xbb>", &function_cef50504e27b2469);
  devgui::function_77df7fe7dd273e10();
}

function private function_cef50504e27b2469(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xcd>");

  if(isDefined(phobos)) {
    phobos function_130b5d712402d7e3();
  }
}

# /