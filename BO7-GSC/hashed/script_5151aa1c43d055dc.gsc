/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5151aa1c43d055dc.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_1548e8035f3c2213;
#using scripts\mp\cash.gsc;
#using script_26449e17ccb5e71b;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_3aa63d236f429fc3;
#using script_3b32e3e71e24c738;
#using script_3d91366b290e8832;
#using script_407972ed40797fe5;
#using script_451a85c4240fcc59;
#using script_46a67238111daff0;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5441a11286579ddc;
#using script_54a05cbb2455bc6f;
#using script_678806a161fee2b3;
#using script_68fab5bc8899cd7c;
#using script_7390fc30ef0c4bdc;
#using script_75994df35243cb2a;
#using script_762e73cd6088bff;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using script_778531fe28c80026;
#using script_9b5f893c39bde3a;
#using script_fb7329659c768f6;
#using scripts\common\ae_utility;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_5dacfe5e65973b06;

function function_104577d25effaff() {
  profilestart();

  if(!isDefined(self.ztron)) {
    self.ztron = spawnStruct();
  }

  self.ztron.color = function_e3c7f85ade5940a2(self);
  self.ztron.var_ed1525b77df75588 = function_79922197e4989887();
  self.ztron.var_d61bb89c87582033 = 0;
  self.ztron.var_b6f09fd8df4d1bb = [];

  if(!isDefined(self.ztron.var_8a4455464a940cd9)) {
    self.ztron.var_8a4455464a940cd9 = 1;
  }

  function_97e771493199a2dd(1);
  namespace_9b1aa3bb57fcf203::debugmsg("Player(" + self.ztron.color + ") created.");
  thread function_1ade1607bdd74a7f();
  thread function_44eb94ac07970fee();
  thread namespace_388683a08a841bc8::function_2d65b5c5a52a3244();
  profilestop();
}

function function_79922197e4989887() {
  switch (self.ztron.color) {
    case #"hash_883ff07272b4f9c":
      return (0, 1, 0);
    case #"hash_778bb52ecd08072d":
      return (0, 0, 1);
    case #"hash_97430f6c58e61cbc":
      return (1, 0, 0);
    case #"hash_2ac407c1cd5943a9":
      return (1, 1, 0);
    default:
      return (0, 1, 0);
  }
}

function function_55e798aacb02a82f(origin) {
  sortedplayers = sortbydistance(level.players, origin);

  if(sortedplayers.size == 0) {
    return;
  }

  return sortedplayers[0];
}

function function_6c0182e951281eab(origin) {
  alive_players = [];

  foreach(player in level.players) {
    if(isalive(player) && !player.inlaststand) {
      alive_players[alive_players.size] = player;
    }
  }

  sortedplayers = sortbydistance(alive_players, origin);

  if(sortedplayers.size == 0) {
    return;
  }

  return sortedplayers[0];
}

function function_1ade1607bdd74a7f() {
  self notify(#"hash_f5a3a024f273c65c");
  self endon(#"hash_f5a3a024f273c65c");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  while(true) {
    self waittill(#"vehicle_enter", vehicle);

    if(!vehicle.var_835720ad72ea8a37) {
      continue;
    }

    namespace_50e888b3bf11cfc3::function_4cb0fb44c3e8f6ed(-1, 1, 0);
    self waittill(#"vehicle_exit");

    if(self.ztron.var_a4c2f70bbc713f98) {
      self notify(#"ztron_playerDumpFPS", {
        #var_d38865d683cb596a: 1
      });
    }
  }
}

function function_d08c8b05a9bb063d() {
  self.ztron.var_c5c31e76e1c42198 = "";
  self.ztron.weaponLevel = 0;
  self.ztron.var_18fa818f9cc3998f = 0;
  self.ztron.var_dcf9ab22b803b383 = 0;
  self.ztron.var_6fe8ea86c8758aec = 0;
  namespace_a9612201fa22447e::function_38a72e402dc87ace();
  self.ztron.var_8487be91b45f17c5 = undefined;
  self.ztron.var_ee12821b601e753a = level.var_5ac542875a6578d7 ? self.ztron.var_ee12821b601e753a : undefined;
  self.ztron.var_ccae92f84b4e34b2 = 0;
  self.ztron.var_ab917cce8153980e = 0;

  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(1)) {
    self.ztron.var_ab917cce8153980e += 1;
  }
}

function function_37e3b28a6a000dda() {
  self notify(#"hash_2d7c7a048e3e2297");
  self endon(#"hash_2d7c7a048e3e2297");
  self endon(#"disconnect");

  while(true) {
    level waittill(#"enter_vehicle", vehicle, player);

    if(player == self) {
      self notify(#"enter_vehicle");
    }
  }
}

function function_fad5d5ac4a2fa7ec() {
  self notify(#"hash_b09ba81ab23cd5b1");
  self endon(#"hash_b09ba81ab23cd5b1");
  self endon(#"disconnect");

  while(true) {
    level waittill(#"exit_vehicle", vehicle, player);

    if(player == self) {
      self notify(#"exit_vehicle");
    }
  }
}

function function_97e771493199a2dd(var_62c5ddb7a29af585 = 0) {
  profilestart();

  if(var_62c5ddb7a29af585) {
    if(level.ztron.var_3ec5e0368fd535e4) {
      namespace_4f98d1d7dc3196d::function_52dc9580e315dc05();
      namespace_a9612201fa22447e::function_e4c6bb291268e9d5();
    }

    self.ztron.initialized = 1;
    self.ztron.dead = 0;
    player::_setsuit("sat_defaultsuit_ztron");
    utility::function_7c10ea82c1e305b8("ztron_player_trail_fx", self.ztron.color);
    utility::function_7c10ea82c1e305b8("ztron_player_heads_up", "off");
    namespace_bb872699c4855b6e::initplayer();
    namespace_8ab6993a2b4bab2::function_a0f4e201932db40e();
    namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(level.ztron.var_a5e45f5a9ac421d7);
    val::set("ztron", "weapon_switch", 0);
    perk::giveperk("specialty_quickswap");
    namespace_50e888b3bf11cfc3::flipTopdownCamera(level.ztron.var_8b805d05c346798f);
    self.ztron.var_41622d4a61117eb5 = % "hash_28daa78760241031";
    self.ztron.var_e8793226fd034639 = 1;
    function_2c9ea3b797f22c77(getdvarfloat(@ "hash_b84c9488d420c7d3", 1));
    self.armorhealth = 0;
    self.ztron.checkpoint = spawnStruct();
    self.ztron.checkpoint.valid = 0;
    self.ztron.checkpoint.origin = (0, 0, 0);
    self.ztron.var_e408ebe45ed1ae3d = undefined;
    self.var_5812f44cd938ce65 = 0;
    self.ztron.ArmorVest = 0;
    self.ztron.var_6fe8ea86c8758aec = 0;
    self.ztron.var_21d2be38b2ea20ae = 0;
    self.var_d9f82b082e1118d3 = 0;
    self.ztron.var_a2dfad0f9eaffed3 = 0;
    self.ztron.var_1d3f9f191add52a8 = 0;
    self.ztron.var_3e458591a47a8d16 = 0;
    self.ztron.var_2588c7465d7536b2 = 0;
    self.ztron.var_60b8f0134c416ecf = [];
    self.ztron.var_3d619759e5ad2705 = 3;
    namespace_bb872699c4855b6e::function_1274c7ff344280d8();
    thread namespace_bb872699c4855b6e::function_7cefb98972a39f08();
    self.ztron.var_eeeeba1fb45eb3ce = 1;
    namespace_716664f8e46a5c3f::function_9be045fd327cab44();
    thread function_ee455a0fc54e29fb();
    thread namespace_eef853ad4be91b48::function_e3d2dc1ba03e14e3();
    thread namespace_eef853ad4be91b48::function_1ebb7cfeb9967ff6();
    thread function_a6bd4d3b32a06a5f();

    if(!isDefined(self.ztron.var_575c05e759c7104d)) {
      self.ztron.var_575c05e759c7104d = spawn("trigger_radius", self.origin, 1, 60, 72);
      self.ztron.var_575c05e759c7104d.activetime = 0;
      self.ztron.var_575c05e759c7104d thread namespace_52aba2f352ef9408::function_1544885c712921f8(self);
      self.ztron.var_575c05e759c7104d thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "game_reset");
      self.ztron.var_575c05e759c7104d thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "ztron_game_is_over");
      self.ztron.var_575c05e759c7104d.targetname = "turnPlayerShieldOn";
      self.ztron.var_575c05e759c7104d enablelinkTo();
      self.ztron.var_575c05e759c7104d linkTo(self);
      self.ztron.var_575c05e759c7104d thread function_6a4a8b99a74657bb(self);
    }

    if(level.ztron.var_821569a51a0437ae) {
      self.ztron.var_821569a51a0437ae = spawnStruct();
      self.ztron.var_821569a51a0437ae.var_5c68ef607a79b127 = 0;
      self.ztron.var_821569a51a0437ae.var_9e1b039eb653064f = 0;
      self.ztron.var_821569a51a0437ae.var_bb5d405632cf9df8 = 0;
      self.ztron.var_821569a51a0437ae.var_c1602c8627eaecf8 = 0;
      self.ztron.var_821569a51a0437ae.var_f46ce1edc06a1312 = 0;
    }

    thread namespace_fc6a66b92e03bbb8::function_71715e0f568a17c();
    thread function_af4808ad87d6d3a();
    thread function_37e3b28a6a000dda();
    thread function_fad5d5ac4a2fa7ec();
    thread function_e16c5064f5621594();
  }

  thread namespace_f5a3f143f7162f51::function_8571318e6b50e284(var_62c5ddb7a29af585);
  function_d08c8b05a9bb063d();
  namespace_388683a08a841bc8::function_bc64ca2e375587c();
  self.ztron.var_7edbd86a0f44be7b = 0;
  self.ztron.var_90b71b483dd76492 = 0;
  function_206220818cd503b8();
  function_7f458cb3544acb6b();
  profilestop();
}

function private function_206220818cd503b8() {
  self.ztron.var_70fade37a9dbadde = 0;
  self.ztron.var_5e35ed3218334afd = 0;
  self.ztron.var_d5794f93408dfdd = 0;
  namespace_35772cf9bc46fc84::function_51e4dcf6ec6aaf61();
}

function function_2c9ea3b797f22c77(speedscale) {
  self.movespeedscaler = speedscale;
  common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
  weapons::updatemovespeedscale();
}

function function_7f458cb3544acb6b() {
  if(!(getdvarint(@ "hash_855920521a29a8de", 0) == 1)) {
    return;
  }

  var_2a530d2f744946bd = 1;

  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6)) {
    var_2a530d2f744946bd = 2.5;
  }

  self.ztron.var_e8793226fd034639 = var_2a530d2f744946bd * (1 + 0.1 * namespace_4f98d1d7dc3196d::function_996793ae2b9b6a3c(self, "secondWind"));
  var_d192b31513fe1e14 = 1 + 0.07 * namespace_4f98d1d7dc3196d::function_996793ae2b9b6a3c(self, "fleetFeet");

  if(self.movespeedscaler < var_d192b31513fe1e14) {
    function_2c9ea3b797f22c77(var_d192b31513fe1e14);
  }

  basehealth = 150;
  var_7a0d2800aca3a50a = int(basehealth * (1 + 0.15 * namespace_4f98d1d7dc3196d::function_996793ae2b9b6a3c(self, "thickSkin")));

  if(var_7a0d2800aca3a50a != self.maxhealth) {
    healthratio = self.health / self.maxhealth;
    self.maxhealth = var_7a0d2800aca3a50a;
    self.health = int(var_7a0d2800aca3a50a * healthratio);

    if(self.health < 1) {
      self.health = 1;
    }
  }
}

function function_2ce403b2be5072e9() {
  var_59ccda7ffb366960 = self.equipment["primary"];
  var_4f04ea83a5a356ed = self.equipment["secondary"];

  if(var_59ccda7ffb366960) {
    equipment_mp::setequipmentammo(var_59ccda7ffb366960, 0);
  }

  if(var_4f04ea83a5a356ed) {
    equipment_mp::setequipmentammo(var_4f04ea83a5a356ed, 0);
  }
}

function function_1bb9b2e327c29632(player) {
  profilestart();

  if(isDefined(player)) {
    player.health = player.maxhealth;
    profilestop();
    return;
  }

  foreach(player in level.players) {
    player.health = player.maxhealth;
  }

  profilestop();
}

function function_44eb94ac07970fee() {
  self notify(#"hash_f432da1df24ded2b");
  self endon(#"hash_f432da1df24ded2b");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  while(isDefined(self)) {
    if(self.ztron.respawning) {
      wait 1;
      continue;
    }

    if(self.health < self.maxhealth) {
      if(gettime() > self.var_5812f44cd938ce65) {
        var_2a530d2f744946bd = getdvarint(@ "hash_4ec7b0c1c7aacc11", 2);

        if(self.ztron.var_2588c7465d7536b2 & 8) {
          var_2a530d2f744946bd = int(var_2a530d2f744946bd * 1.5);
        }

        rate = int(var_2a530d2f744946bd * self.ztron.var_e8793226fd034639);

        if(self.health + rate <= self.maxhealth) {
          self.health += rate;
        } else {
          self.health = self.maxhealth;
        }
      }
    }

    if(!player::isinlaststand()) {
      healthratio = self.health / self.maxhealth;

      if(healthratio > self.var_b487d47112fa93d) {
        thread damage_effects::onexitdeathsdoor(1);
      }
    }

    wait 1;
  }
}

function function_6a4a8b99a74657bb(player, Boosting) {
  self notify(#"hash_73a37563fbbeb6cb");
  self endon(#"hash_73a37563fbbeb6cb");
  self endon(#"death");

  if(getdvarint(@ "hash_96b7465214c5a3e6", 0) == 1) {
    thread function_eb7cc29e5b5b27a8(player);
  }

  self.player = player;
  throttle = 10;

  while(isDefined(player)) {
    self waittill(#"trigger", guy);

    if(self.activetime < gettime()) {
      continue;
    }

    if(!isDefined(player.team)) {
      continue;
    }

    if(!isDefined(guy)) {
      continue;
    }

    if(isPlayer(guy)) {
      continue;
    }

    if(!issentient(guy)) {
      continue;
    }

    if(!guy.takedamage) {
      continue;
    }

    if(guy.ztron.var_92c6ba80d44e900c || guy.ztron.boss) {
      continue;
    }

    if(!isDefined(guy.team)) {
      continue;
    }

    if(guy.team === player.team) {
      continue;
    }

    if(gettime() < guy.ztron.var_4a93660c9368f90b) {
      continue;
    }

    guy function_7f8988ce63c1623d(0);
    player thread function_9dbd11353321b474("booster", guy.var_945ef487faad2413);
    guy dodamage(guy.maxhealth, guy.origin, player, player, "MOD_EXPLOSIVE", "<explicitweaponnone>");
    dir = vectorNormalize(guy.origin - player.origin + (0, 0, 64));
    guy namespace_52aba2f352ef9408::function_b9c77e54af91a636(dir, 8000);
    throttle--;

    if(throttle <= 0) {
      throttle = 10;
      waitframe();
    }
  }

  self delete();
}

function function_e914a81b9f8ce0c8(origin) {
  assert(isDefined(self.ztron.checkpoint), "<dev string:x24>");
  self.ztron.checkpoint.valid = 1;
  self.ztron.checkpoint.origin = origin;
}

function function_d078263c76543d67() {
  assert(self.ztron.checkpoint.valid, "<dev string:x55>");
  namespace_52aba2f352ef9408::teleport_player(self.ztron.checkpoint.origin, self.angles);
}

function function_b22546586c836fe9() {
  if(self.takedamage == 0) {
    return false;
  }

  if(self.ztron.takedamage == 0) {
    return false;
  }

  if(function_826c7b60e2aeb3c0()) {
    return false;
  }

  if(isingodmode(self)) {
    return false;
  }

  return true;
}

function function_eb7cc29e5b5b27a8(player) {
  self endon(#"death");
  level endon(#"ztron_game_is_over");

  while(true) {
    if(player function_826c7b60e2aeb3c0()) {
      level thread namespace_9b1aa3bb57fcf203::drawcylinder(self.origin, 60, 72, level.framedurationseconds, (1, 0, 0));
    }

    waitframe();
  }
}

function function_826c7b60e2aeb3c0() {
  return isDefined(self.ztron.var_575c05e759c7104d) && self.ztron.var_575c05e759c7104d.activetime >= gettime();
}

function function_f7e934186e91b71e() {
  if(isDefined(self.ztron.var_575c05e759c7104d)) {
    self.ztron.var_575c05e759c7104d.activetime = 0;
  }

  thread namespace_b477ed59276103f8::function_f1048dd5d33090f8();
  level thread namespace_9b1aa3bb57fcf203::debugmsg(" Player shield off");
}

function turnPlayerShieldOn(var_356a23d4f0b4c4c0 = 1) {
  profilestart();

  if(!isPlayer(self)) {
    profilestop();
    return;
  }

  if(!isDefined(self.ztron) || isDefined(self.ztron.vehicle)) {
    profilestop();
    return;
  }

  var_f548a5c3215d81da = var_356a23d4f0b4c4c0 ? 3500 : 9500;

  if(!var_356a23d4f0b4c4c0 && self.ztron.var_2588c7465d7536b2 & 2) {
    var_f548a5c3215d81da = int(var_f548a5c3215d81da * 1.5);
  }

  activetime = gettime() + var_f548a5c3215d81da;

  if(self.ztron.var_575c05e759c7104d.activetime > activetime) {
    profilestop();
    return;
  }

  thread function_d043fe1ade00898d(var_f548a5c3215d81da, var_356a23d4f0b4c4c0);
  profilestop();
}

function function_a7362524677cd11e(var_23e50f2fb5c19f75, var_7b841f93aac1ea3f = 1) {
  self notify(#"hash_b23d2afbe89526a7");
  self endon(#"hash_b23d2afbe89526a7");
  self endon(#"disconnect");
  utility::waittill_any(var_23e50f2fb5c19f75, "shield_vfx_done");
  thread namespace_b477ed59276103f8::function_f1048dd5d33090f8();

  if(var_7b841f93aac1ea3f) {
    function_f7e934186e91b71e();
  }
}

function private function_d043fe1ade00898d(var_f548a5c3215d81da, var_5adcc7d01ad8b4d1) {
  self notify(#"hash_be7467f73d95c9e2");
  self endon(#"hash_be7467f73d95c9e2");
  self endon(#"disconnect");
  self endon(#"enter_vehicle");
  function_f7e934186e91b71e();
  level thread namespace_9b1aa3bb57fcf203::debugmsg("Player shield on.Radius: " + 60);

  if(isDefined(self.ztron.var_575c05e759c7104d)) {
    self.ztron.var_575c05e759c7104d.activetime = gettime() + var_f548a5c3215d81da;
  }

  if(!self.ztron.isboosting) {
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_start", undefined, self);
  }

  if(!var_5adcc7d01ad8b4d1) {
    var_c0a0269c84d92f58 = (var_f548a5c3215d81da - 500) / 1000 - 3;
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_full", undefined, self);
    thread namespace_b477ed59276103f8::function_b63ffc146fbe05b5(0);
    thread function_a7362524677cd11e("enter_vehicle", 0);
    wait var_c0a0269c84d92f58;
    self notify(#"shield_vfx_done");
    waitframe();
  }

  thread namespace_b477ed59276103f8::function_b63ffc146fbe05b5(1);
  thread function_a7362524677cd11e("enter_vehicle");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_half", undefined, self);
  wait 3;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_shield_stop", undefined, self);
  self notify(#"shield_vfx_done");
}

function function_a6f524867f63c5cc(value = 450) {
  self endon(#"disconnect");
  self.ztron.var_7edbd86a0f44be7b += value;
  Dec = 6;

  while(self.ztron.var_7edbd86a0f44be7b > 0) {
    waitframe();
    self.ztron.var_7edbd86a0f44be7b = clamp(self.ztron.var_7edbd86a0f44be7b - Dec, 0, self.ztron.var_7edbd86a0f44be7b);
  }
}

function function_cfec1a67cabe8e3e(on, clear = 0) {
  if(!isDefined(self) || !isDefined(self.ztron)) {
    return;
  }

  if(!isDefined(self.ztron.var_91e07ff4b3a33b14)) {
    self.ztron.var_91e07ff4b3a33b14 = 0;
  }

  if(clear) {
    self.ztron.var_91e07ff4b3a33b14 = 0;
  }

  if(on) {
    self.ztron.var_91e07ff4b3a33b14++;
  } else {
    self.ztron.var_91e07ff4b3a33b14--;
  }

  if(self.ztron.var_91e07ff4b3a33b14 > 0) {
    self.ztron.takedamage = 0;
    return;
  }

  self.ztron.var_91e07ff4b3a33b14 = 0;
  self.ztron.takedamage = 1;
}

function function_afac1199d03801b2() {
  var_be4f500b14219ad8 = self.ztron.var_91e07ff4b3a33b14 || self.inlaststand;

  var_be4f500b14219ad8 |= isingodmode(self);
  var_be4f500b14219ad8 |= function_c24dbc26b2caf4a5(self);

  return var_be4f500b14219ad8;
}

function function_e3c7f85ade5940a2(player) {
  i = player.sessionuimemberindex;
  i %= 4;

  switch (i) {
    case 0:
      return "green";
    case 1:
      return "blue";
    case 2:
      return "red";
    case 3:
      return "yellow";
    default:
      assert(0, "<dev string:x84>");
      break;
  }
}

function function_5c03f61d421cb3ef(var_62c5ddb7a29af585 = 0, spot = undefined, var_bfbd9359a89fd241 = -1, var_913ae0491a46259e = 1) {
  self.ztron.respawning = 0;

  if(isDefined(self.revivetrigger)) {
    self.revivetrigger delete();
  }

  namespace_35772cf9bc46fc84::exit("last_stand_revived", self);
  self setOrigin(spot ?? self.origin);
  self.health = self.maxhealth;
  function_cfec1a67cabe8e3e(1);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_player_respawn", undefined, self);
  thread function_97e771493199a2dd(var_62c5ddb7a29af585);
  thread br_public::setplayerdownedextrainfo(0);
  level.ztron.var_bef4ae0ef8ed4c9f = function_bc138bbc1c54c35b();

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    var_bfbd9359a89fd241 = 0;
  }

  if(!var_62c5ddb7a29af585) {
    namespace_bb872699c4855b6e::function_1d7ca8001b3b1282(var_bfbd9359a89fd241);
  }

  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6)) {
    thread function_8ee472666b217faf();
  }

  thread function_a010ad496283b361(var_62c5ddb7a29af585, spot, var_bfbd9359a89fd241, var_913ae0491a46259e);
}

function private function_a010ad496283b361(var_62c5ddb7a29af585, spot, var_bfbd9359a89fd241, var_913ae0491a46259e) {
  self notify(#"hash_eac6680a454bf12a");
  self endon(#"hash_eac6680a454bf12a");
  self endon(#"disconnect");
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  playFXOnTag(utility::getfx("ztron_player_respawn_" + self.ztron.color), self, "tag_origin");

  if(!var_62c5ddb7a29af585 && var_913ae0491a46259e) {
    thread turnPlayerShieldOn(0);
  }

  function_cfec1a67cabe8e3e(0, 1);
  self notify(#"self_respawned");
}

function function_f39a4b7692450805() {
  players = [];

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player.inlaststand) {
      continue;
    }

    if(isDefined(player.ztron)) {
      players[players.size] = player;
    }
  }

  return players;
}

function function_bc138bbc1c54c35b() {
  var_bef4ae0ef8ed4c9f = [];

  foreach(player in level.players) {
    if(!player.inlaststand) {
      continue;
    }

    if(player.ztron.score.lives > 0) {
      continue;
    }

    var_bef4ae0ef8ed4c9f[var_bef4ae0ef8ed4c9f.size] = player;
  }

  return var_bef4ae0ef8ed4c9f;
}

function freezeplayercontrols(frozen = 1) {
  self.ztron.var_d7d14e7f8296da4d = frozen;
  self freezecontrols(frozen);
}

function private function_4a58d49c13fdf620() {
  if(self.ztron) {
    if(!isDefined(self.ztron.prevstate)) {
      self.ztron.prevstate = spawnStruct();
    }

    self.ztron.prevstate.var_8a46e28ad02229a8 = self.ztron.var_8a46e28ad02229a8;
    self.ztron.prevstate.var_54df4fa299d172d2 = self.ztron.var_54df4fa299d172d2;
    self.ztron.prevstate.var_6cfa99f2d797699d = self.ztron.var_6cfa99f2d797699d;
    self.ztron.prevstate.var_557a2e6d2ffa015c = self.ztron.var_557a2e6d2ffa015c;
  }
}

function private function_b1c6a4ea03884a13() {
  if(self.ztron.prevstate) {
    self.ztron.var_8a46e28ad02229a8 = self.ztron.prevstate.var_8a46e28ad02229a8;
    self.ztron.var_54df4fa299d172d2 = self.ztron.prevstate.var_54df4fa299d172d2;
    self.ztron.var_6cfa99f2d797699d = self.ztron.prevstate.var_6cfa99f2d797699d;
    self.ztron.var_557a2e6d2ffa015c = self.ztron.prevstate.var_557a2e6d2ffa015c;
    self.ztron.prevstate = undefined;
    return true;
  }

  return false;
}

function function_dac9f20d4461a130() {
  profilestart();
  self.ztron.var_8a46e28ad02229a8 = 0;
  self.ztron.var_54df4fa299d172d2 = 0;
  self.ztron.var_6cfa99f2d797699d = 0;
  self.ztron.var_557a2e6d2ffa015c = 0;
  profilestop();
}

function private function_48d9c10d9b0730f8(frozen = 1, origin, angles, var_10f747b9854d39dd = 0) {
  self notify(#"hash_48f7962ca874e71f");
  self endon(#"hash_48f7962ca874e71f");
  self endon(#"disconnect");

  if(frozen) {
    namespace_50e888b3bf11cfc3::function_79d64be315aa51c9(5, var_10f747b9854d39dd);
    level utility::flag_set("ztron_cutscene");
    self notify(#"ztron_player_dump_vehicle");
    self notify(#"cutscene_played");

    while(function_32883fa42c326520() || self.ztron.vehicle) {
      waitframe();
    }

    function_4a58d49c13fdf620();
    self.ztron.var_8a46e28ad02229a8 = 1;
    self.ztron.var_54df4fa299d172d2 = 1;
    self.ztron.var_6cfa99f2d797699d = 1;
    self.ztron.var_557a2e6d2ffa015c = 1;
    self freezecontrols(1);
    self freezelookcontrols(1);
    namespace_52aba2f352ef9408::teleport_player(origin, angles);
    val::set("ztron_cutscene", "show_hud", 0);
    return;
  }

  level utility::flag_clear("ztron_cutscene");
  val::reset("ztron_cutscene", "show_hud");
  namespace_50e888b3bf11cfc3::function_9d2ce447580a6290();

  if(function_b1c6a4ea03884a13() == 0) {
    function_dac9f20d4461a130();
  }

  self freezecontrols(0);
  self freezelookcontrols(0);
}

function function_a9dd68a6d53566b0(frozen = 1, origin, angles, var_10f747b9854d39dd = 0) {
  thread function_48d9c10d9b0730f8(frozen, origin, angles, var_10f747b9854d39dd);
}

function private function_80c059c3398e8b92(var_d9947a03645a5763) {
  if(isDefined(self.var_e5996377e9a13e32)) {
    foreach(var_b39e5fef59c72627 in self.var_e5996377e9a13e32) {
      var_d9947a03645a5763 *= var_b39e5fef59c72627;
    }
  }

  return var_d9947a03645a5763;
}

function private function_ceebc3871e0019d0() {
  self notify(#"hash_467801f3ed0d9cfb");
  self endon(#"hash_467801f3ed0d9cfb");
  self endon(#"disconnect");

  while(true) {
    if(getdvarint(@ "hash_b5517d1e0b124f30", 0) == 1) {
      var_f489add3d22c2712 = function_80c059c3398e8b92(1);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(200, 300, "<dev string:xa5>" + string(self.ztron.speedoverride), (1, 1, 1), level.framedurationseconds);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(200, 320, "<dev string:xba>" + string(var_f489add3d22c2712), (1, 1, 1), level.framedurationseconds);
      namespace_9b1aa3bb57fcf203::function_7a494955e7b24aa3(200, 340, "<dev string:xcc>" + string(self.movespeedscaler), (1, 1, 1), level.framedurationseconds);
    }

    waitframe();
  }
}

function function_2ba72a066a86b89d() {
  thread function_ceebc3871e0019d0();

  if(self.ztron.speedoverride) {
    rate = function_80c059c3398e8b92(self.ztron.speedoverride);
    val::set("ztron_speed_change", "move_speed_scale", rate);
    return;
  }

  val::reset("ztron_speed_change", "move_speed_scale");
  function_2c9ea3b797f22c77(self.movespeedscaler);
}

function private function_5a3561bb8c9a7107(rate, timeout) {
  self notify(#"hash_1557322e713f17b3");
  self endon(#"hash_1557322e713f17b3");
  self endon(#"disconnect");
  self.ztron.speedoverride = rate;
  function_2ba72a066a86b89d();
  msg = utility::waittill_any_timeout(timeout, "last_stand_enter", "force_reset_speed");
  self notify(#"speed_reset");
  self.ztron.speedoverride = undefined;
  function_2ba72a066a86b89d();
}

function function_1dc834c65d7c8ea(time, rate, var_f259de7c32a24fb1 = #"hash_224993daa27ff4a9") {
  if(function_826c7b60e2aeb3c0() || function_afac1199d03801b2()) {
    return;
  }

  if(gettime() < self.ztron.var_3e458591a47a8d16) {
    return;
  }

  self notify(#"force_reset_speed");
  self setscriptablepartstate(#"hash_aee506503c7bd942", var_f259de7c32a24fb1, 0);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_playerNovaPoisonedOS", undefined, self);
  self.ztron.var_3e458591a47a8d16 = gettime() + 500;
  thread function_5a3561bb8c9a7107(rate, time);
  thread function_a12d3aecd2b31eb0("speed_reset");
}

function function_8ee472666b217faf(time = 25, rate = getdvarfloat(@ "hash_b84c9488d420c7d3", 1) * getdvarfloat(@ "hash_8bc9aeb7a354b719", 1.65)) {
  self notify(#"force_reset_speed");
  self setscriptablepartstate(#"hash_aee506503c7bd942", #"speed_up", 0);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_playerSpeedFeetOS", undefined, self);
  thread function_5a3561bb8c9a7107(rate, time);
  thread function_a12d3aecd2b31eb0("speed_reset");
}

function private function_a12d3aecd2b31eb0(msg) {
  self notify(#"hash_f8aa7afad7a18c17");
  self endon(#"hash_f8aa7afad7a18c17");
  self endon(#"disconnect");
  self waittill(msg);
  self setscriptablepartstate(#"hash_aee506503c7bd942", #"normal", 0);
}

function function_a4f2178e61908c66() {
  profilestart();
  profilestop();
  return !self.ztron.var_8103a5c573d38485;
}

function function_9abc64ef2cb9cbd() {
  profilestart();

  if(!level.onlinegame) {
    profilestop();
    return false;
  }

  if(level.ztron.var_1228c567770e4580) {
    profilestop();
    return false;
  }

  profilestop();
  return function_a4f2178e61908c66();
}

function function_8e1155bcebb3b7b3(amount, pickup = 0, var_c33684ac63b5dfae = 1, issplit = 0) {
  profilestart();

  if(pickup && amount > 0 && namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(2, 2)) {
    amount = int(amount * 1.25);
  }

  if(amount > 0) {
    amount = int((amount + 24) / 25) * 25;
  } else {
    amount = int((amount - 24) / 25) * 25;
  }

  if(!isDefined(self.currency[#"plunder"])) {
    self.currency[#"plunder"] = 0;
  }

  self.currency[#"plunder"] = int(clamp(self.currency[#"plunder"] + amount, 0, getdvarint(@ "hash_35512059a8602abd", 130000)));

  if(self isconnected()) {
    cash::playersetplunderomnvar(self.currency[#"plunder"]);
  }

  if(amount > 0 && !issplit) {
    if(!isDefined(self.ztron.var_71483ab64fc14eb4)) {
      self.ztron.var_71483ab64fc14eb4 = 0;
    }

    self.ztron.var_71483ab64fc14eb4 += amount;

    if(var_c33684ac63b5dfae) {
      if(!isDefined(self.ztron.var_b9361a06e37de074)) {
        self.ztron.var_b9361a06e37de074 = 0;
      }

      self.ztron.var_b9361a06e37de074 += amount;
    }
  }

  function_c2b330b498256506();

  if(namespace_a9612201fa22447e::function_c0e9929809a7d942() == 0) {
    namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1, 3);
  }

  profilestop();
}

function function_da0857c472c9dc5e() {
  profilestart();

  if(!isDefined(self.currency[#"plunder"])) {
    self.currency[#"plunder"] = 0;
  }

  profilestop();
  return self.currency[#"plunder"];
}

function function_402a17b12b263a82(delay = 2, duration = 3) {
  self notify(#"hash_c6a2ed342399b0d6");
  self endon(#"hash_c6a2ed342399b0d6");
  self endon(#"disconnect");
  self waittill(#"round_begin");
  wait delay;

  if(namespace_a9612201fa22447e::function_c0e9929809a7d942() == 0) {
    namespace_a9612201fa22447e::function_f7e6c4641e827bf8(1, duration);
  }
}

function isplayerspectating() {
  if(self.sessionstate === "spectator") {
    return 1;
  }

  return self isspectatinganyone();
}

function function_28d3a926aa4df460(var_e75b6e047bd409ac = 1, var_57f7c35a5694115b = 0) {
  foreach(player in level.players) {
    if(!player function_a120489ddd3aa5ce()) {
      continue;
    }

    if(player isplayerspectating()) {
      continue;
    }

    if(!isalive(player) || player.ztron.respawning) {
      player function_5c03f61d421cb3ef();
    }

    if(var_e75b6e047bd409ac) {
      player function_8be6001f06970a15();
    }

    if(var_57f7c35a5694115b) {
      player function_57f7c35a5694115b();
    }
  }
}

function function_ee455a0fc54e29fb() {
  self notify(#"hash_46c5c98eaaea400d");
  self endon(#"hash_46c5c98eaaea400d");
  self endon(#"disconnect");
  self.ztron.superid = undefined;
  superinfo = supers_mp::getcurrentsuper();

  if(isDefined(superinfo)) {
    while(superinfo.isinuse) {
      superinfo = supers_mp::getcurrentsuper();
      waitframe();
    }

    supers_mp::function_78d95dc7f8d14c64(supers_mp::function_e48058725c0c163a());
    supers_mp::setsuperbasepoints(0, 0);
    perkpackage::perkpackage_giveoverridefieldupgrades();
    supers_mp::clearsuper();
  }

  waitframe();
  self notify(#"hash_2462cea404e8e164");
}

function function_64952a50eba73135(superid, var_511d114f17a5e9ac = 1) {
  self endon(#"disconnect");

  if(!isDefined(superid)) {
    var_9aa974a76b9a6486 = level.ztron.var_f8dd7f00b18f4e69;

    if(isDefined(self.ztron.superid)) {
      var_9aa974a76b9a6486 = arrayremove(var_9aa974a76b9a6486, self.ztron.superid);
    }

    superid = var_9aa974a76b9a6486[randomint(var_9aa974a76b9a6486.size)];
  }

  assert(arraycontains(level.ztron.var_f8dd7f00b18f4e69, superid), "<dev string:xde>");
  thread function_ee455a0fc54e29fb();
  self waittill(#"hash_2462cea404e8e164");
  self.ztron.superid = superid;
  perkpackage::perkpackage_giveoverridefieldupgrades(superid);
  waitframe();

  if(var_511d114f17a5e9ac) {
    function_21f8005dcd5af7f9();
  }

  thread function_a45c0d0e27c8febe();
}

function function_a45c0d0e27c8febe() {
  self notify(#"hash_e418d679c9d17ce3");
  self endon(#"hash_e418d679c9d17ce3");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"super_started");

    if(self.ztron.var_2588c7465d7536b2 & 536870912) {
      if(randomint(100) < 20) {
        thread namespace_725ac80c95cdb365::function_550ae9a8369eea25(self, 30);
      }
    }
  }
}

function function_ba9d8c3e2b4f18ad(hash) {
  if(isDefined(hash)) {
    keys = getarraykeys(level.ztron.var_6c96caea03d7b13c);

    foreach(key in keys) {
      if(key == hash) {
        return level.ztron.var_6c96caea03d7b13c[key];
      }
    }
  }
}

function function_57f7c35a5694115b() {
  if(isDefined(self.ztron.superid)) {
    thread function_64952a50eba73135(self.ztron.superid);
  }
}

function function_21f8005dcd5af7f9() {
  var_c0c4324d255baab3 = supers_mp::getcurrentsuper();

  if(!isalive(self) || !isDefined(var_c0c4324d255baab3)) {
    return;
  }

  thread supers_mp::function_235acb90dc5ccdbe();
  thread function_33e6a52cd856a38();
}

function function_9dbd11353321b474(selement = "", var_98352e99c0c11004) {
  if(!isDefined(self.ztron.superid)) {
    return;
  }

  if(!isDefined(var_98352e99c0c11004)) {
    var_98352e99c0c11004 = 0;
  }

  if(!isDefined(self.ztron.var_945ef487faad2413)) {
    self.ztron.var_945ef487faad2413 = 0;
  }

  self.ztron.var_945ef487faad2413 += var_98352e99c0c11004;

  switch (selement) {
    case #"hash_a7c76a8f41a40e13":
      if(self.ztron.superid == "super_tesla_storm") {
        self.ztron.var_945ef487faad2413 += 0.2;
      }

      break;
    case #"hash_388125c3427822bb":
      if(self.ztron.superid == "super_frost_blast") {
        self.ztron.var_945ef487faad2413 += 1.5;
      }

      break;
    case #"hash_f246c1c876db5240":
      if(self.ztron.superid == "super_aether_shroud") {
        self.ztron.var_945ef487faad2413 += 1.2;
      }

      break;
    case #"hash_953280ba7c867997":
      if(self.ztron.superid == "super_mary_paris") {
        self.ztron.var_945ef487faad2413 += 1.2;
      }

      break;
    case #"hash_195360490caa3220":
      if(self.ztron.superid == "super_energy_mine") {
        self.ztron.var_945ef487faad2413 += 0.2;
      }

      break;
    case #"hash_9535ce45708366b9":
      if(self.ztron.superid == "super_dark_flare") {
        self.ztron.var_945ef487faad2413 += 1;
      }

      break;
  }
}

function function_33e6a52cd856a38(var_912335f1ac2617b4) {
  self notify(#"hash_609c4d11a51d8197");
  self endon(#"hash_609c4d11a51d8197");
  self endon(#"disconnect", #"hash_2462cea404e8e164");
  level endon(#"ztron_game_is_over");
  self.ztron.var_945ef487faad2413 = var_912335f1ac2617b4 ?? 0;

  while(true) {
    var_8c14cc573b0eea8c = int(self.ztron.var_945ef487faad2413 ?? 0);

    if(var_8c14cc573b0eea8c > 0) {
      self.ztron.var_945ef487faad2413 -= var_8c14cc573b0eea8c;

      if(!supers_mp::issuperready()) {
        thread supers_mp::givesuperpoints(var_8c14cc573b0eea8c, undefined, 1);
      }
    }

    wait 2;
  }
}

function function_a120489ddd3aa5ce() {
  if(!isPlayer(self)) {
    return false;
  }

  if(!self.ztron.initialized) {
    return false;
  }

  if(self.sessionstate != "playing") {
    return false;
  }

  if(!self isconnected()) {
    return false;
  }

  return true;
}

function function_10777122eee28fa8(time, isshield = 0) {
  if(!isPlayer(self) && isPlayer(self.owner)) {
    return time;
  }

  if(isbot(self) || self.bsoldier) {
    return time;
  }

  assert(isPlayer(self), "<dev string:xef>");

  if(isDefined(self.ztron.var_930cb6796e836ff7)) {
    time *= self.ztron.var_930cb6796e836ff7;
    self.ztron.var_930cb6796e836ff7 = undefined;
  }

  if(!isshield) {
    return namespace_8ab6993a2b4bab2::function_ae31dc85d3cf758(time);
  }

  return max(namespace_8ab6993a2b4bab2::function_ae31dc85d3cf758(time), namespace_8ab6993a2b4bab2::function_6ddf81aedfabc3d6(time));
}

function function_8be6001f06970a15() {
  var_933a6ab5f3af6a0 = self.ztron.score.var_59f1f1595961cbe;

  if(level.ztron.var_821569a51a0437ae) {
    if(self.ztron.var_2588c7465d7536b2 & 4398046511104) {
      var_933a6ab5f3af6a0 = int(max(var_933a6ab5f3af6a0, 2));
    }
  } else if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(4)) {
    var_933a6ab5f3af6a0 = int(max(var_933a6ab5f3af6a0, 2));

    if(namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(4, 1)) {
      var_933a6ab5f3af6a0 = int(max(var_933a6ab5f3af6a0, 4));
    }
  } else {
    var_933a6ab5f3af6a0 = int(max(var_933a6ab5f3af6a0, 1));

    if(level.ztron.var_95d8c7a469393957 || !level.ztron.var_c4ec2f93f5481420) {
      namespace_a9612201fa22447e::function_545666b11d318ade(2);
    }
  }

  namespace_33e886a9a5b55137::function_992dffefa33a9534(var_933a6ab5f3af6a0);

  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(5)) {
    ztron_fate_shield::activate();
  }

  var_59e152b4863fedbe = self.ztron.score.bombs;

  if(level.ztron.var_821569a51a0437ae) {
    var_59e152b4863fedbe = int(max(var_59e152b4863fedbe, 0));
  } else if(namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(1, 1)) {
    var_59e152b4863fedbe = int(max(var_59e152b4863fedbe, 3));
  } else {
    var_59e152b4863fedbe = int(max(var_59e152b4863fedbe, 1));
  }

  namespace_a6a7fe92789f4ad9::function_8cab6adef8e1bef2(var_59e152b4863fedbe);
  self.health = self.maxhealth;
  self.ignoreme = 0;
}

function function_3b4a0889108ecc3b(player, timeout = 4, var_9ce79023a4e6e827 = 0) {
  if(isent(self)) {
    self hudoutlineenable("outline_nodepth_red");
    utility::waittill_any_timeout(timeout, "death");

    if(isDefined(self)) {
      self hudoutlinedisable();
    }

    return;
  }

  if(var_9ce79023a4e6e827) {
    self setscriptablepartstate("outline", "on");
    utility::waittill_any_timeout(timeout, "death");

    if(isDefined(self)) {
      self setscriptablepartstate("outline", "off");
    }
  }
}

function function_30f35ee2f851e68c(player, timeout = 4) {
  if(!isalive(self)) {
    return;
  }

  if(player isconnected()) {
    player setclientomnvar("ui_ztron_zombie_killer_ent_num", self getentitynumber());
  }

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    level thread namespace_9b1aa3bb57fcf203::draw_circle(self.origin, 36, (1, 0, 0), undefined, undefined, 5);
  }

  utility::waittill_any_timeout(timeout, "death");

  if(isDefined(player) && player isconnected()) {
    player setclientomnvar("ui_ztron_zombie_killer_ent_num", -1);
  }
}

function function_1a1ce727b34f0721(eattacker) {
  if(issentient(eattacker)) {
    eattacker thread function_30f35ee2f851e68c(self);
  }

  if(isDefined(eattacker) && getdvarint(@ "hash_d8ef6547a4c77e77", 1) == 1) {
    if(isai(eattacker)) {
      if(getdvarint(@ "hash_13f98f6871353096", 0) == 1) {
        eattacker thread function_3b4a0889108ecc3b(self, 4);
      }

      return;
    }

    if(getdvarint(@ "hash_e3878c9421f14f50", 1) == 1) {
      var_9ce79023a4e6e827 = 0;

      if(isDefined(eattacker.owner) && eattacker.owner != self) {
        eattacker = eattacker.owner;
      }

      if(isDefined(eattacker.script_model)) {
        eattacker = eattacker.script_model;
      }

      if(isDefined(eattacker.scriptable)) {
        eattacker = eattacker.scriptable;
        modelent = eattacker function_f911103fc8a0b6e7();

        if(isDefined(modelent)) {
          eattacker = modelent;
        }

        var_9ce79023a4e6e827 = 1;
      }

      eattacker thread function_3b4a0889108ecc3b(self, 4, var_9ce79023a4e6e827);
    }
  }
}

function function_a805ab71bab33406(var_30724b89d0da81b3) {
  self endon(#"disconnect");

  if(isDefined(var_30724b89d0da81b3)) {
    self waittill(var_30724b89d0da81b3);
  }

  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(1)) {
    self.ztron.var_41622d4a61117eb5 = % "hash_38aaa6806435d580";
  } else {
    self.ztron.var_41622d4a61117eb5 = % "hash_28daa78760241031";
  }

  namespace_388683a08a841bc8::function_596b8bb19981e412();
  namespace_388683a08a841bc8::function_bc64ca2e375587c(1, 0, 1);
}

function function_c957d7ce1000405e() {
  return !self.ztron.var_8103a5c573d38485;
}

function getplayersinradius(origin, radiussq) {
  players = [];

  foreach(player in level.players) {
    distsq = distancesquared(player.origin, origin);

    if(distsq < radiussq) {
      players[players.size] = player;
    }
  }

  return players;
}

function function_9137f806254e5d71(player, timexp) {
  profilestart();
  aeeventname = #"zm_round_end";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  var_7924c4217cee5320 = game_utility::function_67138bc0fb9151ff();

  if(isDefined(aeeventid)) {
    eventparams = [];
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_f3034aff9c9a5f6e")] = timexp;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gobblegum_earn_rate_multiplier")] = int(getdvarfloat(@ "hash_a4bd3657b64a4479", 1) * 100);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gametype")] = level.challengeandeventglobals.game_type_col[var_7924c4217cee5320];

    if(level.ztron.var_f8ed1f37b6e13f4c) {
      eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_f3034aff9c9a5f6e")] = 1800;
    }

    player function_2e45314624fdfdb8(aeeventid, eventparams);
  }

  profilestop();
}

function function_c797d87f64b625c0() {
  self.ztron.var_d0fa1c02675f0d94 = 0;
}

function function_a6bd4d3b32a06a5f() {
  self notify(#"hash_fa8d626ee8b84057");
  self endon(#"hash_fa8d626ee8b84057");
  self endon(#"disconnect");
  function_c797d87f64b625c0();

  while(true) {
    wait 1;
    self.ztron.var_d0fa1c02675f0d94++;
  }
}

function function_baf22e7b5779b533(ent) {
  entnum = ent getentitynumber();
  return arraycontains(level.ztron.var_909f9ee392414e7, entnum);
}

function function_c2b330b498256506() {
  var_e22bd8a529218987 = function_da0857c472c9dc5e();

  if(!isDefined(var_e22bd8a529218987)) {
    var_e22bd8a529218987 = 0;
  }

  stats::setextrascore0(var_e22bd8a529218987 & 32767);
  function_4a2fd6493a314ea6();
}

function function_9aa1bbdc9d266832(var_14302c663b3236bc) {
  self.ztron.var_241754ec74436d4f = var_14302c663b3236bc;
  function_4a2fd6493a314ea6();
}

function function_d7abc710eea84af2() {
  function_4a2fd6493a314ea6();
}

function function_4a2fd6493a314ea6() {
  var_e22bd8a529218987 = function_da0857c472c9dc5e();

  if(!isDefined(var_e22bd8a529218987)) {
    var_e22bd8a529218987 = 0;
  }

  var_ab2a65ad1abd54b4 = 0;

  if(self.ztron.var_241754ec74436d4f) {
    var_ab2a65ad1abd54b4 = 16384;
  }

  if(level.ztron.roundnumber > 255) {
    level.ztron.roundnumber = 255;
  }

  var_ab2a65ad1abd54b4 |= level.ztron.roundnumber << 6;
  var_ab2a65ad1abd54b4 |= var_e22bd8a529218987 >> 15;
  stats::setextrascore1(var_ab2a65ad1abd54b4);
}

function function_af4808ad87d6d3a() {
  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    self notify(#"hash_70a8eb4e9c044f99");
    level notify(#"hash_70a8eb4e9c044f99");
    function_1a460ed0c0d7c466();
    function_1a460fd0c0d7c699();
  }
}

function function_1a460ed0c0d7c466() {
  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    self notify(#"clearScript0Hint");
    level notify(#"clearScript0Hint");
    self.ztron.var_8a4193f4617d0b03 = undefined;
    self clearpredictedstreampos();
  }
}

function function_1a460fd0c0d7c699() {
  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    self notify(#"clearScript1Hint");
    level notify(#"clearScript1Hint");
    self.ztron.var_b295bd57c4838574 = undefined;
    self clearadditionalstreampos();
  }
}

function function_ca24a1915072ab29(hintpos, lightstate = 0) {
  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    if(isDefined(self.ztron)) {
      self.ztron.var_8a4193f4617d0b03 = hintpos;
    }

    self predictstreamposuntilcleared(hintpos, 3, undefined, lightstate);

    if(getdvarint(@ "hash_761c860994ef4569", 0) == 1) {
      level thread namespace_9b1aa3bb57fcf203::drawsphere(hintpos, 24, 18, (0, 1, 0), "<dev string:x10e>", "<dev string:x117>");
      thread namespace_9b1aa3bb57fcf203::function_cadec874ded26d36("<dev string:x128>" + lightstate + "<dev string:x142>", (0, 1, 0), undefined, undefined, 18, "<dev string:x117>");
    }
  }
}

function function_ca24a0915072a8f6(hintpos, lightstate = 0) {
  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    if(isDefined(self.ztron)) {
      self.ztron.var_b295bd57c4838574 = hintpos;
    }

    self setadditionalstreamposuntilcleared(hintpos, 3, undefined, lightstate);

    if(getdvarint(@ "hash_761c860994ef4569", 0) == 1) {
      level thread namespace_9b1aa3bb57fcf203::drawsphere(hintpos, 28, 18, (0, 0, 1), "<dev string:x144>", "<dev string:x14d>");
      thread namespace_9b1aa3bb57fcf203::function_cadec874ded26d36("<dev string:x15e>" + lightstate + "<dev string:x142>", (0, 0, 1), (0, 0, 130), undefined, 18, "<dev string:x14d>");
    }
  }
}

function function_fa760210c6b56964(hintpos, durations = -1, lightstate = 0) {
  self notify(#"hash_9706888771c3969d");
  self endon(#"hash_9706888771c3969d");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    if(durations == -1) {
      while(true) {
        thread function_ca24a1915072ab29(hintpos, lightstate);
        msg = utility::waittill_any_timeout(18, "clearScript0Hint");

        if(msg == "clearScript0Hint") {
          return;
        }
      }

      return;
    }

    var_76fb484824dcfae9 = gettime() + durations * 1000;

    while(gettime() < var_76fb484824dcfae9) {
      thread function_ca24a1915072ab29(hintpos, lightstate);
      msg = utility::waittill_any_timeout(18, "clearScript0Hint");

      if(msg == "clearScript0Hint") {
        return;
      }
    }
  }
}

function function_53a479766e307885(hintpos, durations = -1, lightstate = 0) {
  self notify(#"hash_3343b5aa950892b1");
  self endon(#"hash_3343b5aa950892b1");
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    if(durations == -1) {
      while(true) {
        thread function_ca24a0915072a8f6(hintpos, lightstate);
        msg = utility::waittill_any_timeout(18, "clearScript1Hint");

        if(msg == "clearScript1Hint") {
          return;
        }
      }

      return;
    }

    var_76fb484824dcfae9 = gettime() + durations * 1000;

    while(gettime() < var_76fb484824dcfae9) {
      thread function_ca24a0915072a8f6(hintpos);
      msg = utility::waittill_any_timeout(18, "clearScript1Hint");

      if(msg == "clearScript1Hint") {
        return;
      }
    }
  }
}

function function_32883fa42c326520() {
  return self.ztron.var_2ef5d1deee23fc89 || self.ztron.var_c516f6d55a2165b4;
}

function function_f0bf0ac112ebf51(timeout = 3.5) {
  endtime = gettime() + timeout * 1000;

  while(gettime() < endtime) {
    var_760bc5a39f4f9e79 = 0;

    foreach(player in level.players) {
      if(player function_32883fa42c326520()) {
        var_760bc5a39f4f9e79 = 1;
        break;
      }
    }

    if(var_760bc5a39f4f9e79) {
      waitframe();
      continue;
    }

    break;
  }
}

function function_456345b11e49d982() {
  self notify(#"hash_627266c59163af61");
  self endon(#"hash_627266c59163af61");
  self endon(#"disconnect", #"hash_e1ce4515826b49f");
  self.ztron.var_8409be8518d63b8 = 0;

  if(!isDefined(level.ztron.var_5e1d2aba28bb0316)) {
    level.ztron.var_5e1d2aba28bb0316 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("riser_zombie");
  }

  if(!isDefined(level.ztron.var_5534e9d8f8a1c97b)) {
    level.ztron.var_5534e9d8f8a1c97b = namespace_652a29c8f9370278::function_96eea0d09d5640d1("heavy_armored_zombie");
  }

  var_bc837c2e4cfe0498 = [];
  var_bed1ca724d5578b4 = 0;

  if(level.ztron.var_eb927027004f4817) {
    var_bc837c2e4cfe0498 = level.ztron.var_eb927027004f4817;
    var_bed1ca724d5578b4 = 1;
  }

  if(var_bc837c2e4cfe0498.size == 0) {
    var_bc837c2e4cfe0498[var_bc837c2e4cfe0498.size] = level.ztron.var_5e1d2aba28bb0316;

    if(arraycontains(level.ztron.var_6fdc39ee25e5365e, level.ztron.var_5534e9d8f8a1c97b)) {
      var_bc837c2e4cfe0498[var_bc837c2e4cfe0498.size] = level.ztron.var_5534e9d8f8a1c97b;
    }
  }

  while(true) {
    wait 1;
    self.ztron.var_8409be8518d63b8++;
    self.ztron.var_8409be8518d63b8 %= 10;

    if(self.ztron.var_8409be8518d63b8 == 0) {
      var_d91670033bbce75 = var_bc837c2e4cfe0498[0];

      if(var_bc837c2e4cfe0498.size > 1) {
        var_d91670033bbce75 = var_bc837c2e4cfe0498[randomint(var_bc837c2e4cfe0498.size)];
      }

      if(var_bed1ca724d5578b4) {
        var_4491d6c5a5d1f8c6 = 1;
      } else {
        var_4491d6c5a5d1f8c6 = randomintrange(3, 7);
      }

      while(var_4491d6c5a5d1f8c6) {
        level thread namespace_9b1aa3bb57fcf203::draw_circle(self.ztron.var_fd19592f005fa8ce + (0, 0, 24), 48, self.ztron.var_ed1525b77df75588, 1);

        if(var_bed1ca724d5578b4) {
          targetloc = self.ztron.var_fd19592f005fa8ce;
        } else {
          targetloc = namespace_52aba2f352ef9408::function_78a5b128a3e32460(self.ztron.var_fd19592f005fa8ce, 48, 12);
        }

        ai = namespace_652a29c8f9370278::function_acee91c445fafd29(var_d91670033bbce75, targetloc, self, undefined, 1, 1, var_bed1ca724d5578b4);

        if(isDefined(ai)) {
          level.ztron.var_91517987ca332e2a++;
        }

        var_4491d6c5a5d1f8c6--;
        wait 0.1;
      }
    }
  }
}

function function_e16c5064f5621594() {
  if(!(getdvarint(@ "hash_8e9b11f2bb5de3e5", 1) == 1)) {
    return;
  }

  self endon(#"disconnect");
  function_50a1a910c1fe2db();
  var_25dd4e268de51e17 = getdvarint(@ "hash_727982273088a057", 3);

  while(true) {
    if(level.players.size >= var_25dd4e268de51e17) {
      var_e35c8d9038126255 = self.ztron.var_5188b933c11a93c9;
      function_9f1f198495631ca6(0.25);

      if(var_e35c8d9038126255 != self.ztron.var_5188b933c11a93c9) {
        if(self.ztron.var_5188b933c11a93c9) {
          thread function_456345b11e49d982();
        } else {
          self notify(#"hash_e1ce4515826b49f");
        }
      }

      wait 0.25;
      continue;
    }

    wait 4;
  }
}

function function_8d8fa7a5daa6620d() {
  if(!isalive(self)) {
    return true;
  }

  if(self.ztron.inlaststand) {
    return true;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 1) {
    return true;
  }

  if(!level utility::flag("ztron_round_spawning")) {
    return true;
  }

  if(level.ztron.roundnumber < 20) {
    return true;
  }

  if(isDefined(self.ztron.vehicle)) {
    return true;
  }

  return false;
}

function function_50a1a910c1fe2db() {
  self.ztron.var_5188b933c11a93c9 = 0;
  self.ztron.var_fd19592f005fa8ce = undefined;
  self.ztron.var_97486b9fcc3c443a = undefined;
  self.ztron.var_1b40e19dbb2a63ad = 0;
  self.ztron.lastpos = self.origin;
  self.ztron.setcount = 0;
  self.ztron.var_45aa17741287f290 = 0;
}

function function_9f1f198495631ca6(tickrate) {
  profilestart();

  if(function_8d8fa7a5daa6620d()) {
    if(self.ztron.var_5188b933c11a93c9) {
      function_50a1a910c1fe2db();
    }

    profilestop();
    return;
  }

  var_1f46953acc8a45ae = distance2dsquared(self.origin, self.ztron.lastpos);
  self.ztron.lastpos = self.origin;

  if(!isDefined(self.ztron.var_fd19592f005fa8ce)) {
    self.ztron.var_fd19592f005fa8ce = self.origin;
  }

  anchor = self.ztron.var_fd19592f005fa8ce;
  var_9398d43294791384 = distance2dsquared(self.origin, anchor);

  if(var_9398d43294791384 <= 10000) {
    self.ztron.var_1b40e19dbb2a63ad += tickrate;
  } else if(var_9398d43294791384 < 18496) {
    self.ztron.var_1b40e19dbb2a63ad -= 1 * tickrate;

    if(self.ztron.var_1b40e19dbb2a63ad < 0) {
      self.ztron.var_1b40e19dbb2a63ad = 0;
    }

    if(var_9398d43294791384 <= 15184) {
      alpha = 0.05;
      AX = anchor[0] + alpha * (self.origin[0] - anchor[0]);
      var_b972801f5c179e8 = anchor[1] + alpha * (self.origin[1] - anchor[1]);
      self.ztron.var_fd19592f005fa8ce = (AX, var_b972801f5c179e8, 0);
      anchor = self.ztron.var_fd19592f005fa8ce;
    }
  } else {
    self.ztron.var_1b40e19dbb2a63ad = 0;
    self.ztron.var_fd19592f005fa8ce = self.origin;
    anchor = self.ztron.var_fd19592f005fa8ce;
  }

  var_753001f3e93f81eb = self.ztron.var_1b40e19dbb2a63ad >= 30;

  if(!self.ztron.var_5188b933c11a93c9) {
    self.ztron.setcount = var_753001f3e93f81eb ? self.ztron.setcount + 1 : 0;

    if(self.ztron.setcount >= 3) {
      self.ztron.var_5188b933c11a93c9 = 1;
      self.ztron.var_97486b9fcc3c443a = anchor;
      self.ztron.var_45aa17741287f290 = 0;
      self.ztron.setcount = 0;
    }
  } else {
    var_61e8547bc4dea8a9 = distance2dsquared(self.origin, self.ztron.var_97486b9fcc3c443a);
    var_94c41521c4f9ba49 = var_61e8547bc4dea8a9 >= 18496;
    self.ztron.var_45aa17741287f290 = var_94c41521c4f9ba49 ? self.ztron.var_45aa17741287f290 + 1 : 0;

    if(self.ztron.var_45aa17741287f290 >= 3) {
      function_50a1a910c1fe2db();
    }
  }

  profilestop();
}