/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\palfa_shared.gsc
************************************************/

#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\vehicle_spawn;

#namespace palfa_shared;

function private function_ee61432efa96749() {
  return !self vehicle_isphysveh() || self vehicle_isonground();
}

function palfa_onstartriding(player) {
  if(!function_ee61432efa96749()) {
    player vehicle_occupancy::function_19e78a15b22e4a8c();
  }

  if(isDefined(self.onstartriding)) {
    self[[self.onstartriding]](player);
  }

  if(!self.var_ce834c472e64bb2) {
    vehicle_omnvar::function_fc8e70f33a941b3d(self, player);
  }

  if(!isDefined(level.var_4b263c373306ff4a)) {
    level.var_4b263c373306ff4a = getdvarint(@ "hash_dee18061c0d4dfe", isbrgamemode() ? 0 : 1) == 1;
  }

  if(!level.var_4b263c373306ff4a) {
    return;
  }

  vehicleteam = vehicle_occupancy::function_88fc32afbd317644(self);

  if(isDefined(vehicleteam) && isDefined(player.team) && vehicleteam != "neutral" && vehicleteam != player.team && utility::issharedfuncdefined(#"game", #"onenteroobtrigger")) {
    player.var_70e37e5990b40f2a = 1;
    self[[utility::getsharedfunc(#"game", #"onenteroobtrigger")]](self, player);
  } else {
    player.var_70e37e5990b40f2a = undefined;
  }

  vehicle_spawn::stop_watching_abandoned();
}

function palfa_onendriding(player) {
  if(isDefined(player)) {
    player vehicle_occupancy::function_998629932390cbc4();

    if(!isDefined(player.vehicle)) {
      vehicle_omnvar::function_a9e60d4916911fc6(self, player);
    }

    if(isDefined(self.onendriding)) {
      self[[self.onendriding]](player);
    }

    if(player.var_70e37e5990b40f2a && isDefined(player.oob) && player.oob > 0 && utility::issharedfuncdefined(#"game", #"onexitoobtrigger")) {
      self[[utility::getsharedfunc(#"game", #"onexitoobtrigger")]](self, player);
    }
  }

  thread vehicle_spawn::watch_abandoned();
}

function function_2849f767e6e3ccf0(player) {
  player setclienttriggeraudiozonepartial("iw9_palfa_interior", "reverb", "weapon_reflection");
  player notify(#"hash_9c165dc0f6d3f244");
}

function function_3a9e6e9a1f6f10ce(player) {
  if(isDefined(player)) {
    player clearclienttriggeraudiozone(0.5);
    player notify(#"hash_484cc306af1c29dc");
  }
}

function function_60cb083f9ca6b804(player) {
  if(!isalive(self) || !(isDefined(self.origin) && isDefined(player) && isDefined(player.origin))) {
    return 0;
  }

  return function_2f4a28086a3dcef2(player.origin);
}

function function_2f4a28086a3dcef2(origin) {
  transform = coordtransformtranspose(origin, self.origin, self.angles);
  forwarddist = transform[0];
  sidedist = transform[1];
  verticaldist = transform[2];
  withinforward = forwarddist > -225 && forwarddist < 225;
  withinside = sidedist > -60 && sidedist < 60;
  withinvertical = verticaldist > -235 && verticaldist < -115;
  return withinforward && withinside && withinvertical;
}