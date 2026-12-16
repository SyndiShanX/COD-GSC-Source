/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76a610ddd325d831.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;

#namespace namespace_34a92e38d48a5cd;

function autoexec main() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  bundle = level.perkbundles["specialty_damage_radar"];

  if(!isDefined(bundle)) {
    return;
  }

  specialties = [];

  if(isDefined(bundle.specialties)) {
    foreach(specialty in bundle.specialties) {
      specialties[specialties.size] = specialty.bundle;
    }
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_damage_radar", &function_1fcd4e4255326665, &function_8e3be796ca0219de, specialties, &function_1c7fc389520dbe37);
  }
}

function function_1c7fc389520dbe37() {}

function private function_1fcd4e4255326665() {
  bundle = level.perkbundles["specialty_damage_radar"];

  if(!bundle) {
    return;
  }

  self.var_c36269996253c559 = {
    #var_84f1289ab8e8b033: bundle.var_d283a32fb018ed4c ?? #"self", #var_1e2805287bfef690: bundle.var_1e2805287bfef690 ?? 0, #var_4e19a63d008c835b: bundle.var_4e19a63d008c835b ?? 0, #var_c4edaf982d93da33: bundle.var_c4edaf982d93da33 ?? 0, #var_89b066062ed2af10: bundle.var_d5bad0c2aa357009 ?? 1, #var_e8586dda0c8912a1: bundle.var_6095c743f5a1703e ?? 5, #var_11a45d4b82e41038: &pingvictim, #var_4e0caacb60f9e217: &function_a310a421089135
  };

  if(isDefined(bundle.specialties)) {
    foreach(specialty in bundle.specialties) {
      perk::giveperk(specialty);
    }
  }
}

function private function_8e3be796ca0219de() {
  bundle = level.perkbundles["specialty_damage_radar"];

  if(!bundle) {
    return;
  }

  self.var_c36269996253c559 = undefined;

  if(isDefined(bundle.specialties)) {
    foreach(specialty in bundle.specialties) {
      perk::removeperk(specialty);
    }
  }
}

function function_a310a421089135(weaponobj, attacker, meansofdeath, damage) {
  victim = self;

  if(!player_utility::playersareenemies(victim, attacker)) {
    return false;
  }

  if(attacker.var_c36269996253c559.var_1e2805287bfef690 && (!player::isreallyalive(self) || damage >= self.health)) {
    return false;
  }

  var_42d28022726a799f = attacker.var_c36269996253c559.var_c4edaf982d93da33 && isexplosivedamagemod(meansofdeath);

  if(!var_42d28022726a799f) {
    return false;
  }

  var_479df90b918cb380 = victim.var_b96a2725710c9481.var_479df90b918cb380 ?? -1;

  if(var_479df90b918cb380 > 0) {
    var_80af201340498a0f = gettime() / 1000 - var_479df90b918cb380;

    if(var_80af201340498a0f < attacker.var_c36269996253c559.var_89b066062ed2af10) {
      return false;
    }
  }

  var_ef52274dc1fa3e5 = utility::getsharedfunc(#"jamming_system", #"hash_f3a152be2dbc14b9");

  if(isDefined(var_ef52274dc1fa3e5) && victim[[var_ef52274dc1fa3e5]]()) {
    return false;
  }

  if(victim isplayerghost()) {
    return false;
  }

  if(attacker.var_c36269996253c559.var_4e19a63d008c835b && equipment_mp::function_65ff545a795c7f55(weaponobj)) {
    equipmentname = equipment_mp::getequipmentreffromweapon(weaponobj);

    if(equipment_mp::isequipmenttactical(equipmentname)) {
      return false;
    }
  }

  return true;
}

function pingvictim(attacker, inflictor) {
  if(!isDefined(attacker.var_c36269996253c559)) {
    return;
  }

  victim = self;
  victim endon(#"disconnect");

  if(!isDefined(victim.var_b96a2725710c9481)) {
    victim.var_b96a2725710c9481 = {};
  }

  victim.var_b96a2725710c9481.var_479df90b918cb380 = gettime() / 1000;
  attacker callback::callback(#"hash_bdda5c524eb0eb00");

  if(isDefined(inflictor)) {
    if(!isDefined(inflictor.var_3642ac04db718b4d)) {
      inflictor.var_3642ac04db718b4d = {};
    }

    if(!inflictor.var_3642ac04db718b4d.var_ea0abd26665f4c64) {
      inflictor.var_3642ac04db718b4d.var_ea0abd26665f4c64 = 1;
      attacker thread points::doscoreevent(#"hash_1a3f021e21caf186");
    }
  }

  millisecondsrevealed = int(attacker.var_c36269996253c559.var_e8586dda0c8912a1 * 1000);

  switch (attacker.var_c36269996253c559.var_84f1289ab8e8b033) {
    case #"self":
      function_367ca543df797e71(victim, attacker, 0, millisecondsrevealed);
      break;
    case #"hash_4e8e1551cf0ffa0b":
      if(level.teambased) {
        function_367ca543df797e71(victim, attacker, 1, millisecondsrevealed);
      } else {
        function_367ca543df797e71(victim, attacker, 0, millisecondsrevealed);
      }

      break;
  }

  victim.var_4395a821533743e7[attacker.team] = gettime();
}

function function_367ca543df797e71(victim, attacker, var_709ac30a7320fb20, millisecondsrevealed) {
  if(var_709ac30a7320fb20) {
    attacker function_7b4f73a93178f87d(5, [attacker.team], victim, 1);
    waitframe();
    victim function_71c7c5be98d11198([attacker.team], millisecondsrevealed);
    attacker function_7b4f73a93178f87d(5, [attacker.team], victim, 0);
    return;
  }

  attacker setplayercompassoriginstoclient(5, victim, 1);
  waitframe();
  victim pingplayerforplayer(attacker, millisecondsrevealed);
  attacker setplayercompassoriginstoclient(5, victim, 0);
}