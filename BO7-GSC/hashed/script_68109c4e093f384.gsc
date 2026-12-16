/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68109c4e093f384.gsc
*********************************************/

#using scripts\common\utility;
#using scripts\mp\supers;
#using scripts\mp\supers\super_riotshield;
#using scripts\mp\utility\teams;

#namespace assault_shield;

function autoexec main() {
  supers_mp::function_adf2820d5daa2e81(getxhash("super_assault_shield"), &assault_shield_init);
}

function assault_shield_init() {
  super_riotshield::riotshield_init("super_assault_shield", "projectile_sat_me_riotshield");
  utility::registersharedfunc(#"super_riotshield", #"hash_5bc9402162a82eca", &function_d23b435db79b7cef);
  utility::registersharedfunc(#"super_riotshield", #"hash_1a2b1e2fa879fd26", &function_9ed9cfe9b3488d5f);
}

function function_d23b435db79b7cef() {
  superbundle = level.riotshieldglobals.superbundle;

  if(superbundle.assaultshieldhudoutline != % "") {
    thread function_3dbcee60ae28e091();
  }
}

function function_3dbcee60ae28e091() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_df941e17fc86f0d1");
  superbundle = level.riotshieldglobals.superbundle;

  while(true) {
    foreach(enemy in teams::getenemyplayers(self.team, 0)) {
      enemy hudoutlineenableforclients([self], superbundle.assaultshieldhudoutline);
    }

    waitframe();
  }
}

function function_9ed9cfe9b3488d5f() {
  self notify(#"hash_df941e17fc86f0d1");
  superbundle = level.riotshieldglobals.superbundle;

  if(superbundle.assaultshieldhudoutline != % "") {
    foreach(enemy in teams::getenemyplayers(self.team, 0)) {
      enemy hudoutlinedisableforclients([self]);
    }
  }
}