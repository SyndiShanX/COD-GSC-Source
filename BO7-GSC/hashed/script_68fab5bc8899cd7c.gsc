/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68fab5bc8899cd7c.gsc
**********************************************/

#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_407972ed40797fe5;
#using script_4f9ce8d249a99f4a;
#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using script_778531fe28c80026;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damage;
#using scripts\mp\laststand;

#namespace namespace_35772cf9bc46fc84;

function init() {
  level.callbackplayerlaststand = &callback_playerlaststand;
}

function function_ce4362928eb7b0c3() {
  var_de4d455009d9522a = namespace_bb872699c4855b6e::function_4f2852a8848fa4ce();

  if(var_de4d455009d9522a > 0) {
    return true;
  }

  var_d05160ecdad98c5 = 0;

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    var_d05160ecdad98c5 = 1;
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    var_d05160ecdad98c5 = 0;
  } else if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    if(isDefined(level.ztron.var_8a9067aa4cd65369) && level.ztron.var_8a9067aa4cd65369.var_4eaf327a7cf50e64) {
      var_d05160ecdad98c5 = 1;
    }
  }

  if(!var_d05160ecdad98c5) {
    return true;
  }

  foreach(player in level.players) {
    if(self == player) {
      continue;
    }

    var_de4d455009d9522a = player namespace_bb872699c4855b6e::function_4f2852a8848fa4ce();

    if(var_de4d455009d9522a > 0) {
      return true;
    }

    if(player player::isreallyalive()) {
      return true;
    }
  }

  return false;
}

function callback_playerlaststand(einflictor, attacker, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration) {
  if(!isDefined(self.var_b53104638561a651)) {
    self.var_b53104638561a651 = 0;
  }

  self.var_b53104638561a651++;

  if(player::isinlaststand(self)) {
    return false;
  }

  if(!function_ce4362928eb7b0c3()) {
    self.ztron.dead = 1;
    return false;
  }

  self notify(#"laststand");
  deathdata = damage::playerkilled_initdeathdata(einflictor, attacker, self, idamage, 0, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, 0);
  damage::playerkilled_parameterfixup(deathdata);
  damage::playerkilled_precalc(deathdata);
  deathdata.laststandkill = 1;
  thread enter(deathdata);
  return true;
}

function function_7612381720074a92() {
  if(isarray(level.gametypebundle.var_74449a611af9eda2)) {
    foreach(fx in level.gametypebundle.var_74449a611af9eda2) {
      pbgpostfxbundlestart(self, fx.laststandpbgpostfxbundle);
    }
  }
}

function enter(params) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  self endon(#"last_stand_exit");
  self.inlaststand = 1;
  val::group_set("laststand", 0);
  val::set("zm_laststand", "ignoreme", 1);

  if(!self.ztron.var_a4c2f70bbc713f98) {
    namespace_50e888b3bf11cfc3::function_c84d3066c4f2d6fc();
  } else {
    thread function_7612381720074a92();
  }

  self notify(#"last_stand_enter");
  level notify(#"last_stand_enter", self);
  self setsolid(0);
  function_4cc4db36852a8494();
  callback::callback(#"player_laststand", params);
  var_58a7e1a40730a170 = 1;
  bleedouttime = 60;

  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6)) {
    bleedouttime = 40;
  }

  if(namespace_bb872699c4855b6e::function_4f2852a8848fa4ce() > 0) {
    bleedouttime = 5;

    if(self.ztron.var_e8793226fd034639 > 1) {
      bleedouttime = 3;
    }

    var_58a7e1a40730a170 = 0;
  } else if(!level.ztron.var_95d8c7a469393957) {
    foreach(player in level.players) {
      if(player == self) {
        continue;
      }

      if(player.inlaststand) {
        continue;
      }

      if(player.ztron.score.lives < 2) {
        continue;
      }

      if(gettime() < player.ztron.var_21d2be38b2ea20ae) {
        continue;
      }

      player namespace_a9612201fa22447e::function_787d89891b886acf("LIFEDONATE_HINT");
    }
  }

  if(isDefined(level.ztron.var_ffe07d19d8b6c7b)) {
    bleedouttime = level.ztron.var_ffe07d19d8b6c7b;
  }

  if(var_58a7e1a40730a170 && self.ztron.var_2588c7465d7536b2 & 32) {
    bleedouttime = int(bleedouttime * 0.75);
  }

  thread function_f7a2cc8dd5b4011(bleedouttime, var_58a7e1a40730a170);
}

function exit(reason, reviver) {
  if(!player::isinlaststand(self)) {
    return;
  }

  self notify(#"last_stand_exit");
  level notify(#"last_stand_exit", self);
  self.inlaststand = 0;
  val::group_reset("laststand");
  val::reset("zm_laststand", "ignoreme");
  self setsolid(1);

  if(!self.ztron.var_a4c2f70bbc713f98) {
    namespace_50e888b3bf11cfc3::function_28677b8eaecd3c2d();
  }

  thread damage_effects::onexitdeathsdoor(1);
  thread laststand::function_868e31a5bb6baef();
  params = {
    #reason: reason, #revived: 1
  };
  callback::callback(#"player_laststand_exit", params);
  self laststandrevive();
  thread function_7ee2bc98c2a16455();
  self.ztron.var_70fade37a9dbadde = 0;
  self.ztron.var_5e35ed3218334afd = 0;
  self.ztron.var_d5794f93408dfdd = 0;
  function_51e4dcf6ec6aaf61();
  self.ztron.var_ee46dbdcbbcd7fef = 0;
  setomnvar("ui_ztron_current_medics_count_" + self.sessionuimemberindex, 0);

  if(self isconnected()) {
    self setclientomnvar("ui_ztron_zombie_killer_ent_num", -1);
  }
}

function function_7ee2bc98c2a16455() {
  self endon(#"death_or_disconnect");
  waitframe();
  function_4cc4db36852a8494();
}

function function_4cc4db36852a8494() {
  if(!isDefined(level.gamemodebundle)) {
    self setstance("stand");
    return;
  }

  var_a4f7e55cfe3459e2 = level.gamemodebundle.var_48ba75867c5a20d2 ?? "NONE";

  switch (var_a4f7e55cfe3459e2) {
    case #"hash_b5d4f2ac1b263b63":
      self setstance("stand");
      break;
    case #"hash_a8f9e4a698fa0eeb":
      self setstance("crouch");
      break;
    case #"hash_e85597ec7477d565":
      self setstance("prone");
      break;
    default:
      break;
  }
}

function function_e769b0385238b86e(var_58a7e1a40730a170 = 0) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  self endon(#"last_stand_exit");
  self.ztron.var_ee46dbdcbbcd7fef = 0;

  while(self.ztron.respawning) {
    var_b4e106c66b15fd6 = 0;
    self.ztron.var_d5794f93408dfdd = 0;
    players = level.players;

    foreach(player in players) {
      if(player.ztron.respawning) {
        continue;
      }

      if(isDefined(player.ztron.vehicle) || player namespace_5dacfe5e65973b06::function_32883fa42c326520()) {
        continue;
      }

      if(!isalive(player)) {
        continue;
      }

      if(!isDefined(player.ztron.var_eeeeba1fb45eb3ce)) {
        continue;
      }

      distsq = distancesquared(self.origin, player.origin);
      var_f8c53468a442d2b6 = player namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6) ? 5184 : 2304;

      if(distsq > var_f8c53468a442d2b6) {
        continue;
      }

      if(var_58a7e1a40730a170 && player namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6) && player.ztron.var_2588c7465d7536b2 & 268435456) {
        diff = self.ztron.var_70fade37a9dbadde - self.ztron.var_5e35ed3218334afd;

        if(diff <= 10000 && self.ztron.var_5e35ed3218334afd > 0) {
          self.ztron.var_5e35ed3218334afd = self.ztron.var_70fade37a9dbadde;
        }

        self.ztron.var_d5794f93408dfdd += 0.5;
      }

      if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6) && player namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6)) {
        self.ztron.var_d5794f93408dfdd += 1;
      } else {
        self.ztron.var_d5794f93408dfdd += player.ztron.var_eeeeba1fb45eb3ce;
      }

      var_b4e106c66b15fd6 += 1;
    }

    if(self.ztron.var_ee46dbdcbbcd7fef != var_b4e106c66b15fd6) {
      self.ztron.var_ee46dbdcbbcd7fef = var_b4e106c66b15fd6;
      setomnvar("ui_ztron_current_medics_count_" + self.sessionuimemberindex, var_b4e106c66b15fd6);
    }

    wait 0.25;
  }
}

function function_51e4dcf6ec6aaf61() {
  var_cae096b328e4a875 = 10;
  var_e134e291615409f0 = int(min(1048576 * var_cae096b328e4a875, 4096000));
  assert(self.ztron.var_70fade37a9dbadde <= var_e134e291615409f0);
  self.ztron.var_70fade37a9dbadde = clampint(self.ztron.var_70fade37a9dbadde, 0, var_e134e291615409f0);

  var_2798f51f35bafe01 = 0.1;
  index = self.sessionuimemberindex;
  var_debb2eb9d3bc343f = (int(self.ztron.var_5e35ed3218334afd * var_2798f51f35bafe01) << 12) + int(self.ztron.var_70fade37a9dbadde * 0.001);
  setomnvar("ui_ztron_respawn_timer_" + index, var_debb2eb9d3bc343f);
}

function function_180feaf95b100a5e(progress, total) {
  if(total <= 0) {
    return;
  }

  self.health = int(clamp(progress / total * self.maxhealth, 0, self.maxhealth));
}

function function_c1ca07e53e9e4607() {
  level endon(#"ztron_game_is_over");
  var_4042ccc2ce78e9ee = createnavbadplacebyent(self, 10);
  v_origin = self.origin;
  var_b053cf64ee757d88 = gettime();
  check_time = var_b053cf64ee757d88;
  var_6787895101874fb4 = 0;

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] == self) {
      var_6787895101874fb4 = i;
      break;
    }
  }

  repulsor_name = "player_" + var_6787895101874fb4 + "_laststand_repulsor";
  createnavrepulsor(repulsor_name, -1, self, 64);

  while(player::isinlaststand(self)) {
    waitframe();

    if(!isPlayer(self)) {
      break;
    }

    curr_time = gettime();

    if(curr_time - check_time > 500) {
      check_time = curr_time;
      dist_sqr = distance2dsquared(v_origin, self.origin);

      if(dist_sqr > 64 || dist_sqr > 2 && gettime() - var_b053cf64ee757d88 > 2000) {
        var_4042ccc2ce78e9ee = function_793ef7e253521eac(self, 10);
        v_origin = self.origin;
        var_b053cf64ee757d88 = curr_time;
      }
    }
  }

  if(isDefined(var_4042ccc2ce78e9ee)) {
    destroynavobstacle(var_4042ccc2ce78e9ee);
  }

  destroynavrepulsor(repulsor_name);
}

function function_f7a2cc8dd5b4011(duration, var_58a7e1a40730a170 = 0) {
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");
  self endon(#"last_stand_exit");
  var_eb92d04b516bf7a9 = duration > 5 && !isDefined(level.ztron.var_ffe07d19d8b6c7b);
  self.ztron.respawning = 1;
  self.ztron.var_70fade37a9dbadde = duration * 1000;
  self.ztron.var_5e35ed3218334afd = 0;
  self.ztron.var_d5794f93408dfdd = 0;
  function_51e4dcf6ec6aaf61();
  thread function_c1ca07e53e9e4607();
  thread function_e769b0385238b86e(var_58a7e1a40730a170);
  var_274ecc0bebb433e6 = level.frameduration;
  var_d6c55fb8302628ef = 0;

  while(self.ztron.var_5e35ed3218334afd < self.ztron.var_70fade37a9dbadde) {
    if(var_eb92d04b516bf7a9 && namespace_bb872699c4855b6e::function_4f2852a8848fa4ce() > 0) {
      break;
    }

    waitframe();
    progress = var_274ecc0bebb433e6;

    if(self.ztron.var_d5794f93408dfdd > 0) {
      progress += var_274ecc0bebb433e6 * self.ztron.var_d5794f93408dfdd;
      time = gettime();

      if(time > var_d6c55fb8302628ef) {
        playFXOnTag(utility::getfx("ztron_player_reviving"), self, "tag_origin");
        var_d6c55fb8302628ef = time + 2200;
      }
    } else {
      var_d6c55fb8302628ef = 0;
    }

    self.ztron.var_5e35ed3218334afd += progress;
    function_180feaf95b100a5e(self.ztron.var_5e35ed3218334afd, self.ztron.var_70fade37a9dbadde);
    function_51e4dcf6ec6aaf61();
  }

  if(isDefined(level.ztron.var_71e541b75fbd7ce5)) {
    self thread[[level.ztron.var_71e541b75fbd7ce5]]();
    return;
  }

  thread namespace_5dacfe5e65973b06::function_5c03f61d421cb3ef();
}