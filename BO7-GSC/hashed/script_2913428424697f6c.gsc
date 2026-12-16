/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2913428424697f6c.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_27f04264fa1bb0cd;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_4e36c859ad6a5d59;

function private autoexec __init__system__() {
  system::register(#"hash_967d3f854aebc3ea", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"egg", #"hash_1f119304435ec399", &function_f68125cfa52c596b);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"golden_egg", #"hash_1f119304435ec399", &function_7fab9278098b5d75);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"big_egg", #"hash_1f119304435ec399", &function_c6756d39b8b8298a);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"egg", #"canautouse", &function_c76acc85010f00dc);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"golden_egg", #"canautouse", &function_c76acc85010f00dc);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"big_egg", #"canautouse", &function_c76acc85010f00dc);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"egg", #"hash_3836c356bfe5bc30", &function_3329baeeb894491b);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"golden_egg", #"hash_3836c356bfe5bc30", &function_3329baeeb894491b);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"big_egg", #"hash_3836c356bfe5bc30", &function_3329baeeb894491b);
  utility::add_fx("ztron_egg_hatching_fireworks", "vfx_sat_zm_hatching_fireworks_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_egg_hatch_OS", "evt_ztron_egg_hatch");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_egg_died_OS", "evt_ztron_egg_death");
}

function private function_3329baeeb894491b(params) {
  params.var_5325ac948384b241 = 0;
  params.var_f87cdf3e2f326c56 = 20;
  return params;
}

function private function_c76acc85010f00dc(params) {
  return false;
}

function private function_147225f2560e00a4(item, params) {
  egg = item;
  egg.team = level.players[0].team;
  egg solid();
  egg setCanDamage(1);

  if(isDefined(egg.team)) {
    egg makeentitysentient(egg.team);
  }

  egg.var_98fbb2d39da5c7ef = 1;
  egg.health = 200;
  egg.curhealth = egg.health;
  egg.maxhealth = egg.health;
  egg.var_eab20ff8fe631626 = [];
  egg.var_8d30c9983768991 = params.var_8d30c9983768991;
  egg.var_d3159f3b100d13d1 = params.var_d3159f3b100d13d1;
  egg.takedamage = 1;
  egg.collide_with_ai = 1;
  radius = params.var_8112c2cb42fc763c ?? 256;
  egg.attractor = zombie_attractor_manager::add_attractor(egg, 0, radius, 1, &function_c8c3aa5f3586e574, &function_f7dd6a51b272751f, 0, undefined, 1);
  egg.attractor.egg = egg;
  return egg;
}

function private function_c8c3aa5f3586e574(attractor, zombie) {
  dir = vectorNormalize(attractor.source.origin - zombie.origin);
  return attractor.source.origin - 24 * dir;
}

function private function_f7dd6a51b272751f(attractor, zombie) {
  count = 0;

  foreach(guy in level.ztron.zombies) {
    if(guy.target_attractor == attractor) {
      count++;
    }
  }

  if(count > 5) {
    return 0;
  }

  return zombie.ztron.Basic;
}

function private function_c6756d39b8b8298a(item, params) {
  egg = function_147225f2560e00a4(item, params);
  egg.health += 1250;
  egg.curhealth = egg.health;
  egg.maxhealth = egg.health;
  egg.var_cfbd36844d0bb17d = 1;
  egg.var_5063d9be8b49fffd = randomfloatrange(20, 30);
  egg thread function_8b8d9917912f1105();
}

function private function_7fab9278098b5d75(item, params) {
  egg = function_147225f2560e00a4(item, params);
  egg.var_98fbb2d39da5c7ef = 1;
  egg.health += 250;
  egg.curhealth = egg.health;
  egg.maxhealth = egg.health;
  egg.Golden = 1;
  egg.var_5063d9be8b49fffd = randomfloatrange(20, 30);
  egg thread function_8b8d9917912f1105();
}

function private function_f68125cfa52c596b(item, params) {
  egg = function_147225f2560e00a4(item, params);
  egg.var_98fbb2d39da5c7ef = 1;
  egg.var_5063d9be8b49fffd = randomfloatrange(15, 25);
  egg thread function_8b8d9917912f1105();
}

function private function_6a35ff743d2efd23(hop, strength = 50) {
  if(hop) {
    dir = (randomfloatrange(-40, 40), randomfloatrange(-40, 40), strength * 3);
    function_603df85088cdf11f(dir);
  }
}

function private function_cdc54ed30341c4a() {
  self notify(#"hash_eebd5ee5f5ee21b8");
  self endon(#"hash_eebd5ee5f5ee21b8");
  self endon(#"explode", #"hash_ec5e261ce682ff95");

  for(i = 0; i < 40; i++) {
    if(!isDefined(self)) {
      break;
    }

    function_6a35ff743d2efd23(!(i % 3), i * 4 + 20);

    if(i < 5) {
      wait randomfloatrange(0.5, 1.25);
      continue;
    }

    if(i < 8) {
      wait randomfloatrange(0.25, 0.75);
      continue;
    }

    wait randomfloatrange(0.25, 0.5);
  }
}

function private function_603df85088cdf11f(dir) {
  self physicslaunchserver(self.origin, dir);
}

function private function_fe11ae11573452c(timesec) {
  self endon(#"explode", #"hash_ec5e261ce682ff95");
  wait timesec;
  thread function_cdc54ed30341c4a();
}

function private function_8b8d9917912f1105() {
  self notify(#"hash_ce1f6527b08d694f");
  self endon(#"hash_ce1f6527b08d694f");
  self endon(#"hash_ec5e261ce682ff95");
  wait 0.1;

  if(!self.var_d3159f3b100d13d1) {
    function_603df85088cdf11f((0, 0, 5));
  }

  thread function_b37d0f13e3503339();
  thread function_4d9ba37c011360b5();

  if(!self.var_8d30c9983768991) {
    thread function_11b925d295f56c6(self.var_5063d9be8b49fffd);
  }
}

function function_11b925d295f56c6(var_5063d9be8b49fffd) {
  self endon(#"explode", #"hash_ec5e261ce682ff95");
  thread function_fe11ae11573452c(var_5063d9be8b49fffd - 9);
  var_e899bbe5ec1ca029 = gettime() + var_5063d9be8b49fffd * 1000;
  var_36f1c7eedaf9ffeb = self.origin;

  while(var_e899bbe5ec1ca029 > gettime()) {
    if(isDefined(self)) {
      var_36f1c7eedaf9ffeb = self.origin;
    }

    wait 0.1;
  }

  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(var_36f1c7eedaf9ffeb, 10) + (0, 0, 12);

  if(utility::issharedfuncdefined(#"egg", #"hash_700cc6f35f4590a8")) {
    utility::callsharedfunc(#"egg", #"hash_700cc6f35f4590a8", origin);
  } else {
    if(isDefined(self.var_ab11c629789b279a)) {
      var_ab11c629789b279a = self.var_ab11c629789b279a;
    } else if(self.Golden) {
      var_ab11c629789b279a = namespace_bf36a39c10a995db::function_71e133b37011bee6("ztron_extra_life");
    } else if(self.var_cfbd36844d0bb17d) {
      var_ab11c629789b279a = % "hash_15f9ca363930826e";
    } else {
      spawnlist = utility::callsharedfunc(#"egg", #"hash_2f2bdeb16c282fae");

      if(isDefined(spawnlist)) {
        var_ab11c629789b279a = common_item::function_e36125b8d87d8baf(spawnlist, 1)[0];
      } else {
        var_ab11c629789b279a = namespace_bf36a39c10a995db::function_f3613b119900d057(#"egg");
      }
    }

    params = spawnStruct();
    params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 500);

    if(level.ztron.var_291105dfc6b5a9b8 == 3 || var_ab11c629789b279a == % "hash_15f9ca363930826e") {
      params.overridelifetime = 9999;
    }

    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(var_ab11c629789b279a, origin, undefined, undefined, params);
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_egg_hatch_OS", origin);

  if(gettime() < level.ztron.var_29c73ec85b0cb9c6) {
    spawnoptions = namespace_bf36a39c10a995db::function_41854e96b8bf4a06(origin + (0, 0, 28));
    namespace_bf36a39c10a995db::function_d3d82aa8c393b166(origin, randomint(8) + 1, 60, spawnoptions);
  }

  playFX(utility::getfx("ztron_egg_hatching_fireworks"), origin);
  self notify(#"hatched");
  function_6fe6459f9d496b05();
}

function private function_4d9ba37c011360b5() {
  self notify(#"hash_4179f3efc8af5a53");
  self endon(#"hash_4179f3efc8af5a53");
  self endon(#"hash_ec5e261ce682ff95");

  while(true) {
    level waittill(#"hash_faea262b570bd868", param);
    function_603df85088cdf11f((0, 0, 200));
  }
}

function private function_b37d0f13e3503339() {
  self notify(#"hash_2468c496bc684b71");
  self endon(#"hash_2468c496bc684b71");
  self endon(#"hatched");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, vpoint);

    if(isDefined(attacker.team) && attacker.team != "team_two_hundred") {
      self.health += damage;

      if(self.health > self.maxhealth) {
        self.health = self.maxhealth;
      }
    } else {
      self.curhealth -= damage;
    }

    var_a2c5e94f8aae8fcc = 1;

    if(isDefined(attacker) && attacker function_98fbb2d39da5c7ef()) {
      var_a2c5e94f8aae8fcc = 0;
    }

    if(var_a2c5e94f8aae8fcc) {
      dir = vectorNormalize((direction_vec[0], direction_vec[1], 0));
      dir = dir * 70 + (0, 0, 100);
      function_603df85088cdf11f(dir);
    }

    if(self.curhealth < 0) {
      self notify(#"explode");
      playFX(utility::getfx("ztron_egg_explode"), self.origin);
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_egg_died_OS", self.origin);
      radiusdamage(self.origin, 72, 2000, 1000, self, "MOD_EXPLOSIVE");
      function_6fe6459f9d496b05();
    }
  }
}

function function_6fe6459f9d496b05() {
  profilestart();
  zombie_attractor_manager::remove_attractor(self.attractor);
  thread function_e7bbe21000471cba();
  profilestop();
}

function function_98fbb2d39da5c7ef() {
  return self.var_cfbd36844d0bb17d || self.var_98fbb2d39da5c7ef;
}

function private function_e7bbe21000471cba(time = 0.1) {
  if(time < 0.1) {
    time = 0.1;
  }

  wait time;
  thread namespace_bf36a39c10a995db::function_80170eb99c373718(self);
}