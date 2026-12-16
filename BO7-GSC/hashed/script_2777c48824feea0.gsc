/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2777c48824feea0.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\damagefeedback;
#using scripts\mp\perks\perks;
#using scripts\mp\utility\game;
#using scripts\mp\utility\player_utility;

#namespace specialty_stun_resistance;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
  utility::registersharedfunc(#"specialty_stun_resistance", #"applystunresistence", &applystunresistence);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_stun_resistance", &setstunresistance, &unsetstunresistance, ["specialty_hard_shell"]);
  }
}

function setstunresistance() {
  perks::function_70e4256c5fb41ada("specialty_stun_resistance");
  power = self.var_9842326056fd7207.var_d099cc5afc82d970 ?? 4;
  power = int(power);
  self.stunscalar = 1 - power / 10;
}

function unsetstunresistance() {
  self.stunscalar = 1;
}

function applystunresistence(attacker, victim, time) {
  if(isDefined(attacker)) {
    var_b660048a0793257a = attacker == victim;
  } else {
    var_b660048a0793257a = 0;
  }

  if(!var_b660048a0793257a && isDefined(victim.perks["specialty_stun_resistance"])) {
    if(isDefined(victim.stunscalar) && isDefined(time)) {
      time *= victim.stunscalar;
    }

    attackerowner = attacker.owner ?? attacker;
    victimowner = victim.owner ?? victim;

    if(isPlayer(attackerowner) && attackerowner != victim) {
      attacker damagefeedback::updatedamagefeedback("hittacresist", undefined, undefined, undefined, 1);
    }

    if(player_utility::playersareenemies(attackerowner, victimowner)) {
      if(isDefined(victim.var_773b81cf576594e5["specialty_stun_resistance"])) {
        victim perks::function_ef056eae4d523635(victim.var_773b81cf576594e5["specialty_stun_resistance"], 1);
      } else if(isDefined(victim.perks["specialty_veteran"])) {
        victim namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
      }
    }
  } else if(!victim val::get("stunned")) {
    time = 0;
  }

  if(victim game_utility_mp::ismatchstartprotected()) {
    time *= 0.1;
  }

  return time;
}