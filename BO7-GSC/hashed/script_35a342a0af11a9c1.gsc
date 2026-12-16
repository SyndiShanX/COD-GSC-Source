/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35a342a0af11a9c1.gsc
**********************************************/

#using scripts\mp\common\weapons\weap_jetgun.gsc;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_7c9376fb917a244d;

function private autoexec __init__system__() {
  system::register(#"hash_c3774db9d1012428", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"explo_barrel", #"create", &function_7aa6c319632dfb08);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"explo_barrel", #"hash_8cebbcca8d2f6a77", &function_4faea93ecf5fa77e);
  namespace_c6844df2197438db::function_4ac735395b173fe("barrel_explo", "evt_ztron_hazard_redbarrel_explosion");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_redbarrel_ignite", "evt_ztron_hazard_redbarrel_ignite");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_redbarrel_warning", "evt_ztron_hazard_redbarrel_warning");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_redbarrel_fuse_lp", "evt_ztron_hazard_redbarrel_fuse_lp", 1);
}

function function_4faea93ecf5fa77e() {
  level.ztron.var_95086e2475901c6a = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("explo_barrel");

  foreach(trap in traps) {
    function_7aa6c319632dfb08(trap);
  }
}

function function_7aa6c319632dfb08(trap, page = 0) {
  if(page) {
    level.ztron.var_95086e2475901c6a[level.ztron.var_95086e2475901c6a.size] = trap;
    return;
  }

  function_d7d7e597d487d1ed(trap);
}

function function_15ada21adea99bfa() {
  self notify(#"hash_350249f54d4b8970");
  self endon(#"hash_350249f54d4b8970");
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  stopFXOnTag(utility::getfx("ztron_barrel_fire"), self, "tag_origin");
  stopFXOnTag(utility::getfx("ztron_barrel_fire_top"), self, "tag_origin");
  namespace_c6844df2197438db::function_7f6675ec960961b3(self);
  wait 0.5;
  self delete();
}

function private function_2b41fd5a66cc804() {
  level waittill(#"arena_round_leaving");
  self notify(#"destroy_hazard");
}

function function_e9ee3270d8320341(fusetime, var_aa2f6296a24a5adc = 1, var_6c1a138f995e6e8f) {
  self notify(#"hash_d6e4889725019f24");
  self endon(#"hash_d6e4889725019f24");
  self endon(#"death");
  self.var_57a7701cfdb52ab0 = 1;
  childthread function_2b41fd5a66cc804();
  playFXOnTag(utility::getfx("ztron_barrel_fire_top"), self, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_redbarrel_ignite", self.origin);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_redbarrel_fuse_lp", undefined, self);
  var_b83e873ca2013e32 = gettime() + fusetime * 1000;
  stage1 = var_b83e873ca2013e32 - 4500;
  var_6d7f0d0b96556ab3 = 0;

  while(true) {
    time = gettime();

    if(time >= var_b83e873ca2013e32) {
      break;
    }

    result = function_7feaf895937aebd(0.5);

    if(result.damage > 0) {
      if(result.meansofdeath == "MOD_EXPLOSIVE") {
        var_be810749c96d2cdd = 4000 * var_aa2f6296a24a5adc;
      } else {
        var_be810749c96d2cdd = 1000 * var_aa2f6296a24a5adc;
      }

      var_b83e873ca2013e32 -= var_be810749c96d2cdd;
      stage1 -= var_be810749c96d2cdd;
    }

    if(!var_6d7f0d0b96556ab3 && time > stage1) {
      var_6d7f0d0b96556ab3 = 1;
      playFXOnTag(utility::getfx("ztron_explosive_warning_light"), self, "tag_origin");
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_redbarrel_warning", undefined, self);
    }
  }

  wait randomfloatrange(0.1, 1);
  self notsolid();
  playFXOnTag(utility::getfx("ztron_explode_red_barrel"), self, "tag_origin");
  stopFXOnTag(utility::getfx("ztron_barrel_fire_top"), self, "tag_origin");
  stopFXOnTag(utility::getfx("ztron_explosive_warning_light"), self, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("barrel_explo", self.origin);
  namespace_c6844df2197438db::function_7f6675ec960961b3(self);
  self setCanDamage(0);
  namespace_52aba2f352ef9408::function_cb4bc3471c76788c(self.origin + (0, 0, 15), 60, 160, 200, 65 * level.ztron.roundnumber);
  physicsexplosionsphere(self.origin, 384, 256, 100);
  self disableaimassist();

  if(isDefined(self.var_44ebc53cfbe31ff8)) {
    self setModel(self.var_44ebc53cfbe31ff8);
    self solid();
    self physicslaunchserver(self.origin, (randomintrange(-10, 10), randomintrange(-10, 10), 5));
    wait 1;
    playFXOnTag(utility::getfx("ztron_barrel_fire"), self, "tag_origin");
    self notsolid();
    thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.5);
    return;
  }

  waitframe();
  self delete();
}

function function_7feaf895937aebd(timeout) {
  notifystruct = spawnStruct();
  var_e95de2f85c48d80a = spawnStruct();
  thread function_f2b2fda026d8da1b(notifystruct, var_e95de2f85c48d80a);
  thread function_f09bb1e1af653a99(notifystruct, timeout);
  notifystruct waittill(#"waittill_proc");
  return var_e95de2f85c48d80a;
}

function function_f2b2fda026d8da1b(notifystruct, var_e95de2f85c48d80a) {
  notifystruct endon(#"waittill_proc");
  self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);
  var_e95de2f85c48d80a.damage = damage;
  var_e95de2f85c48d80a.attacker = attacker;
  var_e95de2f85c48d80a.dir = direction_vec;
  var_e95de2f85c48d80a.meansofdeath = meansofdeath;
  notifystruct notify(#"waittill_proc");
}

function function_f09bb1e1af653a99(notifystruct, timeout) {
  notifystruct endon(#"waittill_proc");
  wait timeout;
  notifystruct notify(#"waittill_proc");
}

function private function_c11d3b31f28ff0ae(meansofdeath) {
  if(meansofdeath == "MOD_EXPLOSIVE" || meansofdeath == "MOD_GRENADE_SPLASH" || meansofdeath == "MOD_PROJECTILE_SPLASH") {
    return true;
  }

  return false;
}

function private function_bb700ca88180f1bd(attacker, meansofdeath, dir) {
  impulse = dir + (0, 0, 5);

  if(function_c11d3b31f28ff0ae(meansofdeath)) {
    return (impulse * 30);
  }

  var_87ea1567421eedd1 = 6;

  if(!isPlayer(attacker)) {
    return (impulse * var_87ea1567421eedd1);
  }

  currentweapon = attacker getcurrentweapon();

  if(!isnullweapon(currentweapon)) {
    impulse = (dir[0], dir[1], 0);

    switch (currentweapon.basenamehash) {
      case % "sat_la_ztronpable3_mp":
        var_87ea1567421eedd1 = 1500;
        break;
      case % "sat_ar_ztrondg2_mp":
      case % "sat_pi_ztronraygun_mp":
        var_87ea1567421eedd1 = 800;
        break;
      case % "sat_la_ztronwarmachine_mp":
        var_87ea1567421eedd1 = 1500;
        break;
      case % "sat_la_ztroncrossbow_mp":
        var_87ea1567421eedd1 = 1300;
        break;
      case % "sat_lm_ztronlmg_mp":
      case % "sat_lm_ztrondeathmachine_mp":
      case % "sat_sh_ztronshotgun_mp":
        var_87ea1567421eedd1 = 1200;
        break;
      default:
        var_87ea1567421eedd1 = 800;
        break;
    }
  }

  return impulse * var_87ea1567421eedd1;
}

function function_e589d3e643949b6(damaged = 0, barrel, fusetime = 8, var_aa2f6296a24a5adc = 1) {
  self notify(#"hash_43900fe3b62a15dd");
  self endon(#"hash_43900fe3b62a15dd");
  barrel endon(#"death");
  barrel thread function_15ada21adea99bfa();

  if(damaged && !barrel.var_57a7701cfdb52ab0) {
    barrel thread function_e9ee3270d8320341(fusetime, var_aa2f6296a24a5adc);
  }

  while(true) {
    barrel waittill(#"damage", amt, attacker, dir, point, meansofdeath);

    if(!damaged) {
      barrel connectpaths();

      if(!barrel.var_57a7701cfdb52ab0) {
        barrel thread function_e9ee3270d8320341(fusetime, var_aa2f6296a24a5adc);
      }
    }

    if(isDefined(dir)) {
      impulse = function_bb700ca88180f1bd(attacker, meansofdeath, vectorNormalize(dir));

      if(function_c11d3b31f28ff0ae(meansofdeath)) {
        fusetime -= 7;
      }

      barrel physicslaunchserver(barrel.origin, impulse);
    }
  }
}

function function_e0487994b82811eb(model, var_de87fc905c3dddb3, origin, angles, disconnect = 1, damage = 0, fusetime, var_aa2f6296a24a5adc = 1) {
  var_4d080f710fb8349e = utility::spawn_model(model, origin, angles);
  weap_jetgun::function_d997e6e75c25fc99(var_4d080f710fb8349e);

  if(isDefined(var_4d080f710fb8349e)) {
    var_4d080f710fb8349e.var_44ebc53cfbe31ff8 = var_de87fc905c3dddb3;
    var_4d080f710fb8349e.var_2195964c8e7ab55e = "barrel";
    var_4d080f710fb8349e setCanDamage(1);
    var_4d080f710fb8349e.health = 100000;
    var_4d080f710fb8349e solid();

    if(disconnect) {
      var_4d080f710fb8349e disconnectPaths();
    }

    var_4d080f710fb8349e enableaimassist();
    thread function_e589d3e643949b6(damage, var_4d080f710fb8349e, 8, var_aa2f6296a24a5adc);
  }

  return var_4d080f710fb8349e;
}

function function_d7d7e597d487d1ed(trap, var_d8cb42de70d3ce43 = 0, modelname = % "decor_barrels_gameplay_flammable_ztron") {
  if(isDefined(trap.script_string)) {
    args = strtok(trap.script_string, ";");

    if(isDefined(args[0])) {
      modelname = args[0];
    }

    if(isDefined(args[1])) {
      var_de87fc905c3dddb3 = args[1];
    }
  }

  var_4d080f710fb8349e = trap function_e0487994b82811eb(modelname, var_de87fc905c3dddb3, trap.origin, trap.angles);
  trap.script_model = var_4d080f710fb8349e;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  return trap;
}