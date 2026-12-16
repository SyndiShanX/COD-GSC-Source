/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\cruise_predator_mp.gsc
*********************************************************/

#using scripts\mp\killstreaks\cruise_predator.gsc;
#using scripts\common\utility;
#using scripts\mp\events;
#using scripts\mp\killstreaks\killstreaks;

#namespace cruise_predator_mp;

function init() {
  killstreaks::registerkillstreak("cruise_predator", &cruise_predator::tryusecruisepredatorfromstruct);
  utility::registersharedfunc("cruise_predator", #"registervo", &cruisepredator_registervo);
  utility::registersharedfunc("cruise_predator", #"eventrecord", &cruisepredator_eventrecord);
  utility::registersharedfunc("cruise_predator", #"assigntargetmarkers", &cruisepredator_assigntargetmarkers);
}

function cruisepredator_registervo() {
  game["dialog"]["cruise_predator" + "_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"]["cruise_predator" + "_hit_target"] = "killstreak_remote_operator" + "_hit_target";
  game["dialog"]["cruise_predator" + "_miss_target"] = "killstreak_remote_operator" + "_miss_target";
}

function cruisepredator_eventrecord(explodepos) {
  if(isDefined(explodepos)) {
    events::predatormissileimpact(explodepos);
  }
}

function cruisepredator_assigntargetmarkers(user) {
  var_361a7ab2055af3a = [];
  var_d79ad8c4fb866425 = [];
  characterarray = level.players;
  groupsstruct = spawnStruct();

  foreach(player in characterarray) {
    if(level.teambased && player.team == user.team || player == user) {
      var_d79ad8c4fb866425[var_d79ad8c4fb866425.size] = player;
      continue;
    }

    if(isDefined(player.perks["specialty_noscopeoutline"])) {
      continue;
    }

    var_361a7ab2055af3a[var_361a7ab2055af3a.size] = player;
  }

  if(isDefined(level.killstreak_additional_targets)) {
    foreach(target in level.killstreak_additional_targets) {
      var_361a7ab2055af3a[var_361a7ab2055af3a.size] = target;
    }
  }

  groupsstruct.enemytargetmarkergroup = var_361a7ab2055af3a;
  groupsstruct.friendlytargetmarkergroup = var_d79ad8c4fb866425;
  return groupsstruct;
}