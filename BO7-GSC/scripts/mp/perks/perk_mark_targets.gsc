/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\perks\perk_mark_targets.gsc
**************************************************/

#using scripts\common\utility;
#using scripts\mp\utility\player;

#namespace perk_mark_targets;

function marktarget_init() {}

function marktarget_run(victim, objweapon, smeansofdeath) {
  if(utility::isbulletdamage(smeansofdeath) && isPlayer(victim) && player::isreallyalive(victim) && victim.team != self.team && isDefined(objweapon) && !objweapon.isalternate) {
    thread marktarget_execute(victim);
  }
}

function marktarget_execute(target) {
  target notify(#"hash_2b8c057d3c7b3088");
  target endon(#"hash_2b8c057d3c7b3088");
  target.healthregendisabled = 1;
  tagmarkedplayer(target);

  if(isDefined(target)) {
    target removemarkfromtarget();
  }
}

function tagmarkedplayer(target) {
  self endon(#"death_or_disconnect");
  target endon(#"death_or_disconnect");
  var_928612c5ea399b56 = utility::callsharedfunc(#"specialty_frangible_resist", #"hash_e03a171fd81a1b93") ?? 1;
  timemarked = gettime() + 3500 * var_928612c5ea399b56;

  while(gettime() < timemarked) {
    waitframe();
  }
}

function removemarkfromtarget() {
  self.healthregendisabled = undefined;
}