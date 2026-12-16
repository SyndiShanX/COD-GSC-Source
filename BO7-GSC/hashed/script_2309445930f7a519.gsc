/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2309445930f7a519.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\mp\equipment\haywire.gsc;
#using scripts\common\functionals_utility.gsc;
#using scripts\common\ae_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\weapons;

#namespace comm_scrambler;

function autoexec main() {
  utility::registersharedfunc("super_comm_scrambler", #"init", &commscrambler_init);
  utility::registersharedfunc("super_comm_scrambler", #"hash_dd5999d684fc5003", &function_581abb08863386f4);
}

function commscrambler_init() {
  level.var_a41e633b2dc63a7d = [];

  if(utility::issharedfuncdefined(#"team_utility", #"hash_88f640371045bcb9")) {
    [[utility::getsharedfunc(#"team_utility", #"hash_5de02d9395de8621")]](&function_872dbbf716687e5c);
  }

  utility::registersharedfunc("super_comm_scrambler", #"commscrambler_used", &commscrambler_used);
  utility::registersharedfunc("super_comm_scrambler", #"hash_82a81090faf777e0", &commscrambler_onhacked);
  weapons::registerusedcallback("comm_scrambler", &commscrambler_used);
}

function commscrambler_used(grenade) {
  grenade endon(#"death");
  level endon(#"game_ended");
  grenade.owner = self;
  grenade.issuper = 1;
  grenade.superid = level.superglobals.staticsuperdata["super_comm_scrambler"].id;
  grenade.bundle = supers::function_5ffd3dfa9cc1e8de("super_comm_scrambler");
  grenade setscriptablepartstate("visibility", "show", 0);
  grenade thread function_3be5dcbc76b02ed6();
  grenade thread function_731911d4e2146f9e();
  grenade thread function_6976d1f712b37244(self);
  grenade waittill(#"missile_stuck", stuckto);
  grenade commscrambler_handlemovingplatforms(stuckto);

  if(utility::issharedfuncdefined(#"weapons", #"onequipmentplanted")) {
    self[[utility::getsharedfunc(#"weapons", #"onequipmentplanted")]](grenade, "equip_comm_scrambler", &commscrambler_destroy);
  }

  grenade setscriptablepartstate("activate", "activate", 0);
  level.var_a41e633b2dc63a7d[grenade getentitynumber()] = grenade;
  grenade emp_debuff::set_apply_emp_callback(&commscrambler_empapplied);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &commscrambler_empapplied;
  }

  grenade emp_debuff::set_clear_emp_callback(&commscrambler_empcleared);

  if(level.killstreak_emp_initialized) {
    grenade.ksempclearcallback = &commscrambler_empcleared;
  }

  grenade haywire::function_7f69a1eb3d590f76(&function_be22421f707bd9aa);
  grenade function_31ecc4d75306a5f5();
  grenade.isactive = 1;
  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
  grenade.minimapid = grenade objidpoolmanager::createobjective("jup_hud_icon_minimap_fieldupgrade_commscrambler", grenade.team, 0, 1, 1);
  triggerradius = getdvarfloat(@ "hash_304ea9c01d3fa58b", grenade.bundle.var_5ed9c9b0103dc151);
  grenade game_utility::questcircle_create("TestCircle", grenade.origin, triggerradius);
  grenade game_utility::questcircle_showtoall();
  grenade function_79d24ca87d3ac811();
  grenade setscriptablepartstate("enemies_present", "not_present", 0);
  grenade childthread function_e9c73ecad230b647();
  grenade childthread function_5d11755086113923();

  if(!isai(self) && grenade.bundle.var_2a67ab57b6a60bdb && utility::issharedfuncdefined(#"player", #"doscoreevent")) {
    grenade childthread function_7ed6a6508a198b46();
    grenade.var_a57706f38444d58c = 0;
    grenade.var_6e91df3d5b8d4e09 = [];
    grenade childthread function_64ca789d3414977f();
    grenade childthread function_e895aba9f8e9912b();
    grenade childthread function_26b87ba87c34e8d();
  }

  challenges::function_a0936b0e5b4550f3("super_comm_scrambler", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function commscrambler_destroy(wasdestroyed) {
  deletiondelay = 0.1;
  moving_platform = undefined;
  fxoriginoffset = undefined;
  thread commscrambler_delete(deletiondelay, wasdestroyed);

  if(isDefined(self)) {
    fxorigin = self.origin;
    var_6978ba6f62479219 = self getlinkedparent();

    if(isDefined(var_6978ba6f62479219)) {
      moving_platform = var_6978ba6f62479219;
      fxoriginoffset = moving_platform.origin - fxorigin;
    }

    self setscriptablepartstate("destroy", "active", 0);

    if(isent(moving_platform)) {
      fxorigin = moving_platform.origin - fxoriginoffset;
    }
  }
}

function commscrambler_delete(deletiondelay, wasdestroyed) {
  self notify(#"death");
  wait deletiondelay;

  if(!isDefined(self)) {
    return;
  }

  self.isdestroyed = 1;
  self setCanDamage(0);
  self.exploding = 1;

  if(isDefined(self.owner) && utility::issharedfuncdefined(#"weapons", #"removeequip")) {
    self.owner[[utility::getsharedfunc(#"weapons", #"removeequip")]](self);
  }

  function_1a0b1ddffac869e5();
  functionals_utility::clearminimapid();
  game_utility::questcircle_delete();

  if(utility::issharedfuncdefined(#"dlog", #"hash_b3a02403c5fa01b2")) {
    [[utility::getsharedfunc(#"dlog", #"hash_b3a02403c5fa01b2")]](self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
  }

  function_d946e94bf90057aa();
  level.var_a41e633b2dc63a7d[self getentitynumber()] = undefined;
  self.owner challenges::function_a0936b0e5b4550f3("super_comm_scrambler", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
  self delete();
}

function function_d946e94bf90057aa() {
  if(!isDefined(self.trigger)) {
    return;
  }

  foreach(id, player in self.trigger.playersintrigger) {
    player function_8bfd81814783eec(self, id);
  }

  self.trigger delete();
}

function function_79d24ca87d3ac811() {
  triggerradius = getdvarint(@ "hash_304ea9c01d3fa58b", self.bundle.var_5ed9c9b0103dc151);
  triggerheight = getdvarint(@ "hash_d9d5ba0482f401a", self.bundle.var_721cea07eb73a0ac);
  spawnpoint = (self.origin[0], self.origin[1], self.origin[2] - triggerheight / 2);
  self.trigger = spawn("trigger_radius", spawnpoint, 0, triggerradius, triggerheight);
  self.trigger.playersintrigger = [];
  self.trigger.var_5b460b317b70085e = [];
  self.trigger.var_cec13317732947c3 = [];
  self.trigger enablelinkTo();
  self.trigger linkTo(self);

  if(getdvarint(@ "hash_7a6de10a710dbdbe", 0) == 1) {
    end = (self.origin[0], self.origin[1], self.origin[2] + triggerheight / 2);
    lifetime = getdvarint(@ "hash_2467b36602d82d7f", self.bundle.maxlifetime);
    cylinder(spawnpoint, end, triggerradius, (1, 0, 0), 0, 20 * lifetime);
  }
}

function function_e9c73ecad230b647() {
  while(true) {
    self.trigger waittill(#"trigger");
    var_af75573ca791efe3 = self.trigger getistouchingentities(level.players);

    foreach(player in var_af75573ca791efe3) {
      if(!isalive(player)) {
        continue;
      }

      entitynumber = player getentitynumber();

      if(!isDefined(self.trigger.playersintrigger[entitynumber])) {
        self.trigger.playersintrigger[entitynumber] = player;

        if(self.isactive) {
          player function_467653ea8bdd80df(self, entitynumber);
        }
      }
    }
  }
}

function function_467653ea8bdd80df(grenade, id) {
  if(player_utility::isenemy(grenade.owner)) {
    if(grenade.trigger.var_cec13317732947c3.size == 0) {
      grenade setscriptablepartstate("enemies_present", "present", 0);
    }

    grenade.trigger.var_cec13317732947c3 = arraycombineunique(grenade.trigger.var_cec13317732947c3, [id]);

    if(!isDefined(self.var_ba321cc2bbfdb66a)) {
      self.var_ba321cc2bbfdb66a = [];
    }

    self.var_ba321cc2bbfdb66a = arraycombineunique(self.var_ba321cc2bbfdb66a, [grenade]);
    self setclientomnvar("ui_gameplay_comm_scrambler_active", 1);
    self playsoundtoplayer("eqp_comm_scrambler_ui_enemyscrambled_transient", self);
    return;
  }

  grenade.trigger.var_5b460b317b70085e = arraycombineunique(grenade.trigger.var_5b460b317b70085e, [id]);
  self setplayerghost(1);
  self setplayeradvanceduavdot(1);
  self.var_82e5268591e32cb2 = 1;
}

function function_5d11755086113923() {
  while(true) {
    foreach(id, player in self.trigger.playersintrigger) {
      if(!isDefined(player)) {
        self.trigger.playersintrigger[id] = undefined;
        self.trigger.var_5b460b317b70085e = arrayremove(self.trigger.var_5b460b317b70085e, id);
        self.trigger.var_cec13317732947c3 = arrayremove(self.trigger.var_cec13317732947c3, id);
        continue;
      }

      if(!player istouching(self.trigger) || !player player::isreallyalive()) {
        self.trigger.playersintrigger[id] = undefined;

        if(self.isactive) {
          player function_8bfd81814783eec(self, id);
        }
      }
    }

    waitframe();
  }
}

function function_8bfd81814783eec(grenade, id, owner = grenade.owner) {
  if(player_utility::isenemy(owner)) {
    grenade.trigger.var_cec13317732947c3 = arrayremove(grenade.trigger.var_cec13317732947c3, id);

    if(grenade.trigger.var_cec13317732947c3.size == 0) {
      grenade setscriptablepartstate("enemies_present", "not_present", 0);
    }

    if(isDefined(self.var_ba321cc2bbfdb66a)) {
      self.var_ba321cc2bbfdb66a = arrayremove(self.var_ba321cc2bbfdb66a, grenade);
    } else {
      assertmsg("<dev string:x24>");
    }

    self setclientomnvar("ui_gameplay_comm_scrambler_active", 0);
    return;
  }

  grenade.trigger.var_5b460b317b70085e = arrayremove(grenade.trigger.var_5b460b317b70085e, id);
  self setplayerghost(0);
  self setplayeradvanceduavdot(0);
  self.var_82e5268591e32cb2 = 0;
}

function function_581abb08863386f4(streakitem) {
  if(self.var_ba321cc2bbfdb66a.size > 0) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"super_mp/comm_scrambler_killstreak_blocked_message");
    }

    self playsoundtoplayer("eqp_comm_scrambler_ui_killstreak_disabled", self);

    foreach(commscrambler in self.var_ba321cc2bbfdb66a) {
      commscrambler notify(#"hash_442251f4dc654850", self);
    }

    return 1;
  }

  return 0;
}

function function_7ed6a6508a198b46() {
  self.var_31a670aad381de8c = [];

  while(true) {
    self waittill(#"hash_442251f4dc654850", playerblocked);
    playerentitynum = playerblocked getentitynumber();
    currenttime = gettime();
    mintime = self.bundle.var_9635885f17644e75 * 1000;

    if(!isDefined(self.var_31a670aad381de8c[playerentitynum]) || currenttime - self.var_31a670aad381de8c[playerentitynum] > mintime) {
      self.var_31a670aad381de8c[playerentitynum] = currenttime;
      self.owner thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"super_comm_scrambler_killstreak_blocked");
    }
  }
}

function function_64ca789d3414977f() {
  var_51d02b0ea09e3638 = self.bundle.var_f95ec52455ca3e4d * 1000;

  while(true) {
    var_17bb25d0a5511d48 = gettime() - self.var_a57706f38444d58c;

    if(var_17bb25d0a5511d48 < var_51d02b0ea09e3638) {
      wait(var_51d02b0ea09e3638 - var_17bb25d0a5511d48) / 1000;
    }

    if(self.isactive) {
      var_bd6783b86e945141 = 0;

      if(level.teambased) {
        if(level.var_f3d1cde89907a07a) {
          var_bd6783b86e945141 = level.activeuavs[self.owner.sessionsquadid] ?? 0;
        } else {
          var_bd6783b86e945141 = level.activeuavs[self.owner.team] ?? 0;
        }
      } else {
        var_bd6783b86e945141 = level.activeuavs[self.owner.guid] ?? 0;
      }

      hasuav = level.totalactiveuavs - var_bd6783b86e945141 > 0;

      if(!hasuav) {
        var_d824015f4d7b43b6 = 0;

        if(level.teambased) {
          if(level.var_f3d1cde89907a07a) {
            var_d824015f4d7b43b6 = level.activeadvanceduavs[self.owner.sessionsquadid] ?? 0;
          } else {
            var_d824015f4d7b43b6 = level.activeadvanceduavs[self.owner.team] ?? 0;
          }
        } else {
          var_d824015f4d7b43b6 = level.activeadvanceduavs[self.owner.guid] ?? 0;
        }

        hasuav = level.activeadvanceduavcount - var_d824015f4d7b43b6 > 0;
      }

      if(hasuav) {
        var_158048cfe9550627 = arrayremove(self.trigger.var_5b460b317b70085e, self.var_6e91df3d5b8d4e09);

        if(var_158048cfe9550627.size > 0) {
          function_234e4e27b836c556(var_158048cfe9550627);
        }
      }
    }

    wait 0.5;
  }
}

function function_e895aba9f8e9912b() {
  while(true) {
    level waittill(#"hash_bee82b6419665d82", pingposition, pingplayer, pingradius);

    if(self.isactive && pingplayer player_utility::isenemy(self.owner)) {
      function_9370361ac77720a5(pingposition, pingradius);
    }
  }
}

function function_26b87ba87c34e8d() {
  while(true) {
    level waittill(#"hash_a933076aaaf7d216", pingindex, pingposition, pingteam, pingradius, sweeptime, squadid);

    if(isint(pingposition) && isvector(pingteam) && isstring(pingradius)) {
      temp = pingteam;
      pingteam = pingradius;
      pingradius = pingposition;
      pingposition = temp;
    }

    if(self.isactive && pingteam != self.owner.team) {
      function_9370361ac77720a5(pingposition, pingradius);
    }
  }
}

function function_9370361ac77720a5(pingposition, pingradius) {
  var_51d02b0ea09e3638 = self.bundle.var_f95ec52455ca3e4d * 1000;
  var_17bb25d0a5511d48 = gettime() - self.var_a57706f38444d58c;

  if(var_17bb25d0a5511d48 < var_51d02b0ea09e3638) {
    return;
  }

  var_c649482225966f26 = arrayremove(self.trigger.var_5b460b317b70085e, self.var_6e91df3d5b8d4e09);
  var_aa426d51f8d4c0f7 = [];

  foreach(var_b50fbb34db8a1d75 in var_c649482225966f26) {
    var_71b325b53a6bdb02 = self.trigger.playersintrigger[var_b50fbb34db8a1d75];
    var_404bb131e5459958 = distancesquared(var_71b325b53a6bdb02.origin, pingposition);
    var_a711dc250e09ce5 = float(pingradius * pingradius);

    if(var_404bb131e5459958 < var_a711dc250e09ce5) {
      var_aa426d51f8d4c0f7 = arraycombineunique(var_aa426d51f8d4c0f7, [var_b50fbb34db8a1d75]);
    }
  }

  if(var_aa426d51f8d4c0f7.size > 0) {
    function_234e4e27b836c556(var_aa426d51f8d4c0f7);
  }
}

function function_234e4e27b836c556(var_158048cfe9550627) {
  self.owner thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"super_comm_scrambler_ghost");
  self.var_a57706f38444d58c = gettime();
  self.var_6e91df3d5b8d4e09 = arraycombine(self.var_6e91df3d5b8d4e09, var_158048cfe9550627);
}

function function_cf04775c2ed9db45(isactive) {
  if(isactive == self.isactive) {
    return;
  }

  if(isactive) {
    self.isactive = 1;

    foreach(id, player in self.trigger.playersintrigger) {
      player function_467653ea8bdd80df(self, id);
    }

    return;
  }

  self.isactive = 0;

  foreach(id, player in self.trigger.playersintrigger) {
    player function_8bfd81814783eec(self, id);
  }
}

function function_31ecc4d75306a5f5() {
  if(utility::issharedfuncdefined(#"damage", #"monitordamage")) {
    self thread[[utility::getsharedfunc(#"damage", #"monitordamage")]](self.bundle.maxhealth, "hitequip", &function_1959531c8c4e8fff, &functionals_utility::function_cdfa6ea614436cc);
  }
}

function function_1959531c8c4e8fff(data) {
  function_2e3baabc391c4127(data.attacker);
  thread commscrambler_destroy(1);
}

function function_17f21f3085ed54d() {
  if(isDefined(self.outlineid)) {
    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](self.outlineid, self);
    }
  }
}

function function_1a0b1ddffac869e5() {
  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
    self.headiconid = undefined;
  }

  if(isDefined(self.headiconfaction)) {
    entityheadicons::setheadicon_deleteicon(self.headiconfaction);
    self.headiconfaction = undefined;
  }
}

function function_2e3baabc391c4127(attacker) {
  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"destroyed_equipment");
    }
  }
}

function function_a12001f10562d2c(data) {
  commscrambler_destroy(0);
}

function function_2cd1718422d0406d(data) {
  owner = self.owner;

  if(!isDefined(owner)) {
    return;
  }

  superinfo = undefined;

  if(utility::issharedfuncdefined(#"player", #"getcurrentsuper")) {
    superinfo = owner[[utility::getsharedfunc(#"player", #"getcurrentsuper")]]();
  }

  if(isDefined(superinfo) && level.allowsupers) {
    superinfo.wasrefunded = 1;

    if(utility::issharedfuncdefined(#"supers", #"getsuperpointsneeded") && utility::issharedfuncdefined(#"supers", #"setsuperbasepoints")) {
      owner[[utility::getsharedfunc(#"supers", #"setsuperbasepoints")]](owner[[utility::getsharedfunc(#"supers", #"getsuperpointsneeded")]]());
    }
  }

  commscrambler_destroy(0);
}

function commscrambler_handlemovingplatforms(stuckto) {
  data = spawnStruct();
  data.linkparent = stuckto;
  data.deathoverridecallback = &function_a12001f10562d2c;
  data.invalidparentoverridecallback = &function_2cd1718422d0406d;
  data.endonstring = "death";
  data.validateaccuratetouching = 1;

  if(isDefined(stuckto) && utility::function_c88d082fda96f51b(stuckto)) {
    data.var_f07590e06f628942 = 1;
    self setmissileantilagged(1);
  }

  if(utility::issharedfuncdefined(#"game", #"handlemovingplatforms")) {
    self thread[[utility::getsharedfunc(#"game", #"handlemovingplatforms")]](data);
  }
}

function function_6976d1f712b37244(player) {
  self endon(#"death");
  self endon(#"missile_stuck");
  player endon(#"disconnect");
  msg = utility::waittill_any_timeout(2, "touching_platform");

  if(msg == "timeout") {
    return;
  }

  groundentity = undefined;
  ignoreents = vehicle_getarrayinradius(self.origin, 500, 500);
  ignoreents[ignoreents.size] = self;
  tracecontents = trace::create_contents(0, 1, 1, 1, 0, 1, 1, 0, 1);
  tracestart = self.origin;
  var_fbaf852c9cb6dff8 = -2000;
  traceend = self.origin + (0, 0, var_fbaf852c9cb6dff8);
  traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents);

  if(traceresults["fraction"] < 1) {
    groundentity = traceresults["entity"];

    if(isDefined(groundentity)) {
      if(utility::function_c88d082fda96f51b(groundentity)) {
        self.origin = player.origin;
      }
    }
  }
}

function function_3be5dcbc76b02ed6() {
  self endon(#"death");

  if(utility::issharedfuncdefined(#"hostmigration", #"waitlongdurationwithpause")) {
    [[utility::getsharedfunc(#"hostmigration", #"waitlongdurationwithpause")]](getdvarfloat(@ "hash_2467b36602d82d7f", self.bundle.maxlifetime));
  }

  if(isDefined(self) && !self.isdestroyed) {
    thread commscrambler_destroy(0);
  }
}

function function_731911d4e2146f9e() {
  self endon(#"death");
  self endon(#"hash_f4da7a1e178ec1ca");
  self.owner utility::waittill_any_return_no_endon_death("disconnect", "joined_team", "joined_spectators");

  if(isDefined(self) && !self.isdestroyed) {
    thread commscrambler_destroy(0);
  }
}

function commscrambler_empapplied(data) {
  function_cf04775c2ed9db45(0);

  if(isDefined(data.attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("disabled_comm_scrambler", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
    }
  }
}

function commscrambler_empcleared(data) {
  function_cf04775c2ed9db45(1);
}

function function_be22421f707bd9aa(data) {
  attacker = data.attacker;
  function_2e3baabc391c4127(attacker);
  thread commscrambler_destroy(1);
}

function function_872dbbf716687e5c(player) {
  foreach(commscrambler in level.var_a41e633b2dc63a7d) {
    if(isDefined(commscrambler)) {
      commscrambler function_57b09a3ecd4bba88(player);
    }
  }
}

function function_465abbd879337c2b() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      return;
    }

    function_57b09a3ecd4bba88(player);
  }
}

function function_57b09a3ecd4bba88(player) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.owner)) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  idfaction = self.headiconfaction;

  if(!isDefined(idfaction)) {
    return;
  }

  isfriendly = player_utility::isfriendly(self.owner.team, player);
  isused = isDefined(self.playersused) && isDefined(self.playersused[player getentitynumber()]);

  if(isfriendly && !isused) {
    entityheadicons::setheadicon_removeclientfrommask(idfaction, player);
    return;
  }

  if(isfriendly) {
    entityheadicons::setheadicon_addclienttomask(idfaction, player);
    return;
  }

  entityheadicons::setheadicon_removeclientfrommask(idfaction, player);
}

function commscrambler_onhacked(newowner, oldowner) {
  functionals_utility::clearminimapid();
  self.minimapid = objidpoolmanager::createobjective("jup_hud_icon_minimap_fieldupgrade_commscrambler", self.team, 0, 1, 1);

  foreach(id, player in self.trigger.playersintrigger) {
    player function_8bfd81814783eec(self, id, oldowner);
  }

  self.trigger.playersintrigger = [];
  self.trigger.var_5b460b317b70085e = [];
  self.trigger.var_cec13317732947c3 = [];
  self notify(#"hash_f4da7a1e178ec1ca");
  thread function_731911d4e2146f9e();
}