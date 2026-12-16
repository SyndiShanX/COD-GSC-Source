/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39f1cf2fa4014d8b.gsc
**********************************************/

#using scripts\mp\ammomods\shatterblast.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_256188b6dc8fa0cc;

function private autoexec __init__system__() {
  system::register(#"hash_4cfc3ebce4efa58d", undefined, &function_7fd10d7afb9d2475, undefined);
}

function function_7fd10d7afb9d2475() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level thread function_ed497c200b3535f1();
  callback::add("shatterblast_destroyed_armor", &function_c34d1e5814553929);
  callback::add("shatterblast_begin_blast_shield", &shatterblast_begin_blast_shield);
  utility::registersharedfunc(#"shatterblast", #"hash_4086acd0fbc92388", &function_9d29217e182429e1);
}

function function_ed497c200b3535f1() {
  level endon(#"game_ended");
  utility::flag_wait("shatterblast_ready");
  shatterblast::function_35b212fc84fd06aa(&function_9d29217e182429e1);
}

function function_9d29217e182429e1(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_11e304524b039190 = 0, var_9f3ca9dcada2e0ef = 0) {
  level endon(#"game_ended");

  if(isPlayer(attacker) && (var_11e304524b039190 || attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_chain"))) {
    thread function_b0b1cee35b62c0df(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef);
  }

  if(isPlayer(attacker)) {
    attacker.var_72df153bbe9683e7 = 0;
  }

  shatterblast::function_2160cd1e98996a4f(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef);
}

function function_b0b1cee35b62c0df(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef = 0) {
  if(!isPlayer(attacker)) {
    return;
  }

  attacker endon(#"death_or_disconnect");
  count = 0;
  var_c6b8fd193b822f2c = level.zombie_augments[#"shatterblast_blast_chain"].var_192518d909e3d07 ?? 3;
  radius = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["shatterblast"].var_d208127147eabcce ?? 128;
  var_2381e5d26b152cac = radius;
  origin = vpoint;

  if(isDefined(self.origin)) {
    origin = (self.origin[0], self.origin[1], self.origin[2] + 48);
  }

  waittime = level.zombie_augments[#"shatterblast_blast_chain"].var_f51cc1dec98e18f6 ?? 1;
  var_fe17bddae84f1589 = randomfloatrange(waittime - 0.5, waittime + 0.5);
  wait var_fe17bddae84f1589;

  if(isPlayer(attacker)) {
    while(count < var_c6b8fd193b822f2c) {
      if(isPlayer(attacker)) {
        damagecenter = utility::function_8ae0ea62537eafc5(origin, var_2381e5d26b152cac);
        damagecenter = (damagecenter[0], damagecenter[1], origin[2]);
        count++;
        playFX(utility::getfx("shatterblast_explosion_effect"), damagecenter);
        attacker shatterblast::shatterblast_explosion(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_9f3ca9dcada2e0ef, damagecenter);
      } else {
        return;
      }

      var_fe17bddae84f1589 = randomfloatrange(waittime - 0.5, waittime + 0.5);
      wait waittime;
    }
  }
}

function shatterblast_begin_blast_shield(sparams) {
  duration = level.zombie_augments[#"shatterblast_blast_shield"].var_54800d43dcb7182e;
  self.var_bd752fd42b2e2193[#"shatterblast_blast_shield"] = 1;
  thread utility::callsharedfunc(#"zombie", #"hash_d654f8d8c48840f", duration, #"shatterblast_blast_shield", "b_shield");
}

function function_c34d1e5814553929(sparams) {
  if(sparams.var_9f3ca9dcada2e0ef) {
    return;
  }

  if(isPlayer(sparams.eattacker) && sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shatterblast_blast_repair")) {
    sparams.eattacker.var_72df153bbe9683e7++;
    var_b5c8109adb37c9d4 = level.zombie_augments[#"shatterblast_blast_repair"].var_3237d29efaf14e76 ?? 25;
    var_59ca1c48554e4340 = level.zombie_augments[#"shatterblast_blast_repair"].var_9ed3fa79eb45aece ?? 150;

    if(sparams.eattacker.var_72df153bbe9683e7 * var_b5c8109adb37c9d4 <= var_59ca1c48554e4340) {
      var_2dd7c88bb63c3ced = sparams.eattacker.armorhealth + var_b5c8109adb37c9d4;
      sparams.eattacker armor::setarmorhealth(var_2dd7c88bb63c3ced);
      sparams.eattacker playlocalsound(#"hash_747daaa054e58e48");
    }
  }
}