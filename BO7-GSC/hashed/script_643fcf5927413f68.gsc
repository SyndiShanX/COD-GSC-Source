/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_643fcf5927413f68.gsc
**********************************************/

#using script_2b51dca51198db31;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace namespace_3d4acc5f773cf23c;

function autoexec main() {
  if(!getdvarint(@ "hash_9e466fa03585c99e", 0)) {
    init();
  }
}

function private init() {
  level.headshotDamageMultiplier = getmatchrulesdata("commonOption", "headshotDamageMultiplier");
  level.var_f219426184fb2530 = getmatchrulesdata("commonOption", "nonHeadshotDamageMultiplier");

  if(!(level.headshotDamageMultiplier || !level.nonHeadshotDamageMultiplier)) {
    return;
  }

  if(level.headshotDamageMultiplier != 1 || level.var_f219426184fb2530 != 1) {
    damage::function_53c615e576394a8e(&function_ce357f8f084a634a);
  }

  if(level.var_f219426184fb2530 < 1) {
    damage::function_231589aee53ae064(&function_4aae200be06f56ae);
  }
}

function private function_4aae200be06f56ae(var_13365d95d2d286cd) {
  str_means_of_death = var_13365d95d2d286cd.meansofdeath;
  var_a531c067af82927a = var_13365d95d2d286cd.hitlocation;

  if(!utility::isbulletdamage(str_means_of_death)) {
    return;
  }

  if(damage_utility::isheadshot(var_a531c067af82927a, str_means_of_death)) {
    return;
  }

  return "hitarmorlight";
}

function private function_ce357f8f084a634a(e_inflictor, e_attacker, n_damage, var_297317756948ee3b, str_means_of_death, var_f02dcbbb028482e0, var_5fb4fe43f49ba675, v_dir, var_a531c067af82927a, var_10a6b9eadfe28ee1) {
  if(!isDefined(level.headshotDamageMultiplier)) {
    level.headshotDamageMultiplier = 1;
  }

  if(!isDefined(level.var_f219426184fb2530)) {
    level.var_f219426184fb2530 = 1;
  }

  if(utility::isbulletdamage(str_means_of_death)) {
    var_dda424c349037c52 = damage_utility::isheadshot(var_a531c067af82927a, str_means_of_death, e_attacker) ? level.headshotDamageMultiplier : level.var_f219426184fb2530;
  } else {
    var_dda424c349037c52 = 1;
  }

  return var_dda424c349037c52 * n_damage;
}