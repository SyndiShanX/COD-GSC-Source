/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\rogue_perks.gsc
************************************************/

#using scripts\mp\common\equipment\snapshot_grenade.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using scripts\mp\common\equipment\smoke_grenade.gsc;
#using script_734dce84c468439b;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace rogue_perks;

function dohealing(amount) {
  health = self.health;
  health += int(amount);

  if(health > self.maxhealth) {
    health = self.maxhealth;
  }

  self.health = health;
  hud_message::function_32921bf72811da6e();
}

function function_c18cfe0308e7e51() {
  level utility::flag_wait("onStartGameTypeFinished");
  level.perksetfuncs["specialty_rogue_snapshotkills"] = &function_124d46716ccc63ae;
  level.perkunsetfuncs["specialty_rogue_snapshotkills"] = &function_56d755a09cd47fe3;
  level.perksetfuncs["specialty_rogue_shockstickkills"] = &function_b96338c6192f0238;
  level.perkunsetfuncs["specialty_rogue_shockstickkills"] = &function_13d222de5497df89;
  level.perksetfuncs["specialty_rogue_smokeheals"] = &function_f2b9d2a551c4e729;
  level.perkunsetfuncs["specialty_rogue_smokeheals"] = &function_663c9fcba9c7243e;
  level.perksetfuncs["specialty_rogue_infinitetacsprint"] = &function_431dbffdb5170be3;
  level.perkunsetfuncs["specialty_rogue_infinitetacsprint"] = &function_b4e563eb9b27d77a;
  level.perksetfuncs["specialty_rogue_instantsmoke"] = &function_ede3d75bcd648de3;
  level.perkunsetfuncs["specialty_rogue_instantsmoke"] = &function_6919b9801f9ce68c;
}

function function_124d46716ccc63ae() {
  level endon(#"game_ended");
  self endon(#"hash_504033799171a581");
  snapshotbundle = getscriptbundle(level.roguedata.var_d495ccc141e46f41);

  if(!isDefined(snapshotbundle)) {
    assertmsg("<dev string:x24>" + level.roguedata.var_d495ccc141e46f41);
  }

  while(true) {
    self waittill(#"killed_enemy", meansofdeath, victim);
    thread snapshot_grenade::snapshot_grenade_watch_flight(victim.origin, 0, 380, 1250, snapshotbundle);
  }
}

function function_56d755a09cd47fe3() {
  self notify(#"hash_504033799171a581");
}

function function_b96338c6192f0238() {
  level endon(#"game_ended");
  self endon(#"hash_728fc257659f89f7");
  var_81edb7e0c3a13a1c = getscriptbundle(level.roguedata.var_99d77ccaaaf05b57);

  if(!isDefined(var_81edb7e0c3a13a1c)) {
    assertmsg("<dev string:x24>" + level.roguedata.var_99d77ccaaaf05b57);
  }

  while(true) {
    self waittill(#"killed_enemy", meansofdeath, victim);
    grenade = weapon::_launchgrenade("shock_stick_mp", victim.origin, (0, 0, 0), 0, 1);
    grenade.bundle = var_81edb7e0c3a13a1c;
    grenade.owner = self;
    grenade.team = self.team;
    grenade.weapon_name = "shock_stick_mp";
    shock_stick::shockstick_use(grenade, 0);
  }
}

function function_13d222de5497df89() {
  self notify(#"hash_728fc257659f89f7");
}

function function_580385eacf65cd4c(origin, bundle) {
  self endon(#"hash_5dc34dff31ec4690");
  ticks = 10;

  for(k = 0; k < ticks; k++) {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      if(distance(origin, player.origin) > bundle.smokeradius) {
        continue;
      }

      if(player.team == self.team) {
        player dohealing(level.roguedata.var_84490aeb4f5977d);
        continue;
      }

      player dodamage(level.roguedata.var_de75f50db38b0dca, origin, player, undefined, "MOD_TRIGGER_HURT");
    }

    wait bundle.smokeduration / ticks;
  }
}

function function_f2b9d2a551c4e729() {
  level endon(#"game_ended");
  self endon(#"hash_5dc34dff31ec4690");

  while(true) {
    self waittill(#"hash_16149e56dde49598", origin, grenadebundle);
    thread function_580385eacf65cd4c(origin, grenadebundle);
  }
}

function function_663c9fcba9c7243e() {
  self notify(#"hash_5dc34dff31ec4690");
}

function function_431dbffdb5170be3() {
  level endon(#"game_ended");
  self endon(#"hash_7a24f60c09300b75");

  while(true) {
    wait 0.1;

    if(!isDefined(self)) {
      break;
    }

    self refreshsprinttime();
  }
}

function function_b4e563eb9b27d77a() {
  self notify(#"hash_7a24f60c09300b75");
}

function function_ede3d75bcd648de3() {
  level endon(#"game_ended");
  self endon(#"hash_c2e29497776a8d8d");
  smokebundle = getscriptbundle(level.roguedata.var_53963777b9fea260);

  if(!isDefined(smokebundle)) {
    assertmsg("<dev string:x24>" + level.roguedata.var_53963777b9fea260);
  }

  while(true) {
    self waittill(#"damage", damage, attacker, direction, damagelocation, meansofdeath, modelname, tagname, partname, flags, weapon);

    if(meansofdeath != "MOD_RIFLE_BULLET" && meansofdeath != "MOD_PISTOL_BULLET" && meansofdeath != "MOD_EXPLOSIVE_BULLET" && meansofdeath != "MOD_PROJECTILE") {
      continue;
    }

    if(attacker == self) {
      continue;
    }

    if(!isPlayer(attacker)) {
      continue;
    }

    grenade = weapon::_launchgrenade("smoke_grenade_mp", self.origin, (0, 0, 0), 0, 1);
    grenade.bundle = smokebundle;
    grenade.owner = self;
    smoke_grenade::smokegrenadeused(grenade, 0);
    break;
  }
}

function function_6919b9801f9ce68c() {
  self notify(#"hash_c2e29497776a8d8d");
}