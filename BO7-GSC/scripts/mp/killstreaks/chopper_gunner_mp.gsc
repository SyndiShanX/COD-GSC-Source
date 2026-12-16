/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\chopper_gunner_mp.gsc
********************************************************/

#using scripts\mp\killstreaks\chopper_support.gsc;
#using scripts\mp\killstreaks\chopper_gunner.gsc;
#using scripts\common\targetmarkergroups;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\killstreaks\killstreaks;

#namespace chopper_gunner_mp;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("chopper_gunner"), &init);
}

function init() {
  killstreaks::registerkillstreak("chopper_gunner", &chopper_gunner::tryusechoppergunnerfromstruct);
  utility::registersharedfunc(#"chopper_gunner", #"set_vehicle_hit_damage_data", &chopper_gunner_set_vehicle_hit_damage_data);
  utility::registersharedfunc(#"chopper_gunner", #"findtargetstruct", &chopper_gunner_findtargetstruct);
  utility::registersharedfunc(#"chopper_gunner", #"assigntargetmarkers", &chopper_gunner_assigntargetmarkers);
  utility::registersharedfunc(#"chopper_gunner", #"attachxrays", &chopper_gunner_attachxrays);
  utility::registersharedfunc(#"chopper_gunner", #"hash_93ec348982dfe136", &function_ba712e43f47e3db7);
  utility::registersharedfunc(#"chopper_gunner", #"hash_f3394fa941d2f2c8", &function_244581340ccd51af);
  chopper_gunner::init();
}

function chopper_gunner_set_vehicle_hit_damage_data(ref, hitstokill) {
  vehicle_damage::set_vehicle_hit_damage_data(ref, hitstokill);
}

function chopper_gunner_findtargetStruct(structlinkname, var_a421ae2a63911fea) {
  return chopper_support::choppersupport_findtargetStruct(structlinkname, var_a421ae2a63911fea);
}

function chopper_gunner_assigntargetmarkers() {
  var_361a7ab2055af3a = [];
  var_55dee18287c32af9 = [];
  character_array = level.players;

  foreach(player in character_array) {
    if(level.teambased && player.team == self.team || player == self.owner) {
      var_55dee18287c32af9[var_55dee18287c32af9.size] = player;
      continue;
    }

    if(isDefined(player.perks["specialty_noscopeoutline"])) {
      continue;
    }

    var_361a7ab2055af3a[var_361a7ab2055af3a.size] = player;
  }

  self.enemytargetmarkergroup = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerenemy", self.owner, var_361a7ab2055af3a, self.owner, 0, 1, 1);
  self.friendlytargetmarkergroup = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerfriendly", self.owner, var_55dee18287c32af9, self.owner, 1, 1);
}

function chopper_gunner_attachxrays(choppergunner) {
  choppergunner setentityhudoutlinedata(3, choppergunner.team);
  return choppergunner;
}

function function_ba712e43f47e3db7(thirdperson) {
  chopper_gunner::choppergunner_handlethermalswitch(thirdperson);
}

function function_244581340ccd51af(thirdperson) {
  chopper_gunner::function_72ebf2213d77c3d6(thirdperson);
}