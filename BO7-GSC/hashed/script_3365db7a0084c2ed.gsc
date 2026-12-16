/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3365db7a0084c2ed.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\playerhealth;

#namespace hand_to_hand;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_712a64a2016b7eaa);
}

function function_712a64a2016b7eaa(params) {
  bundle = level.perkbundles["specialty_hand_to_hand"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hand_to_hand", &sethandtohand, &unsethandtohand, undefined, &inithandtohand);
  }

  callback::add(#"hash_6a8a551945faab9", &function_5b96bda9101c3941);
}

function inithandtohand() {
  callback::add(#"player_death", &handtohandonkill);
}

function sethandtohand() {
  self.var_ab4d7cd5a6a3ee1b = 1;
}

function unsethandtohand() {
  self.var_ab4d7cd5a6a3ee1b = undefined;
}

function handtohandonkill(deathdata) {
  if(!deathdata.attacker.var_ab4d7cd5a6a3ee1b) {
    return;
  }

  function_a567900bd87dc30e(deathdata);
}

function private function_a567900bd87dc30e(deathdata) {
  attacker = deathdata.attacker;

  if(!isPlayer(attacker)) {
    return;
  }

  victim = deathdata.victim;

  if(!isPlayer(victim)) {
    return;
  }

  if(victim == attacker) {
    return;
  }

  ismeleekill = deathdata.meansofdeath === "MOD_MELEE";
  var_e2279129d3144144 = deathdata.meansofdeath === "MOD_EXECUTION";
  var_89a54915eae3f274 = deathdata.meansofdeath === "MOD_MEATSHIELD";
  var_db7a13eedede38ef = ismeleekill || var_e2279129d3144144 || var_89a54915eae3f274;

  if(!var_db7a13eedede38ef) {
    var_db7a13eedede38ef = istrue(deathdata.inflictor.bundle.var_edee58adb6e07c4f);
  }

  if(!var_db7a13eedede38ef) {
    return;
  }

  bundle = level.perkbundles["specialty_hand_to_hand"];

  if(ismeleekill && !bundle.var_c77bbf515b649026 && !deathdata.objweapon.ismelee) {
    return;
  }

  if(isxhash(bundle.var_d1a12be7d311c2b7)) {
    var_dbd43a8b925f566f = level.sharedfuncs[#"player"][#"doscoreevent"];

    if(isDefined(var_dbd43a8b925f566f)) {
      attacker thread[[var_dbd43a8b925f566f]](bundle.var_d1a12be7d311c2b7);
    }
  }

  attacker thread function_7b318b509ba9c0a7();
}

function function_7b318b509ba9c0a7() {
  self notify(#"hash_c252b5d12becf50");
  self endon(#"hash_c252b5d12becf50");
  self.var_2c28af7805c1ac38 = 1;
  bundle = level.perkbundles["specialty_hand_to_hand"];
  playerhealth::function_fd91e6d94cab77e7(#"hash_b448c4083e24f9a1", bundle.var_817edf22d8121745 ?? 0);
  result = utility::waittill_notify_or_timeout_return("death", bundle.var_68f9448610af10da);
  playerhealth::function_b1fb4d148779580e(#"hash_b448c4083e24f9a1");
  self.var_2c28af7805c1ac38 = undefined;
  self notify(#"hash_8020948371bface");
}

function function_5b96bda9101c3941(params) {
  if(!self.var_63490a14ef1618a3 && !self.var_7d107b7503b87ff5 && self.var_2c28af7805c1ac38) {
    bundle = level.perkbundles["specialty_hand_to_hand"];
    handtohandscalar = bundle.var_132c2b0ed28e4542 ?? 1.5;
    params.var_2b32a8de075bfd54 *= handtohandscalar;
  }
}