/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47b67c6c86f923dc.gsc
**********************************************/

#using script_6995a3eb7d571a9f;
#using scripts\common\utility;

#namespace namespace_2ac038cd00d2651e;

function private ReturnSuccess(taskid) {
  return anim.success;
}

function private function_a7c10bc219394e5(taskid) {
  targetid = self._blackboard.var_274aa2462ec53058;
  targetplayer = undefined;

  if(targetid >= 0) {
    foreach(player in level.players) {
      if(targetid == player getentitynumber()) {
        targetplayer = player;
        break;
      }
    }
  }

  if(!isDefined(targetplayer)) {
    return anim.failure;
  }

  profilestart();
  thread function_3c3906656c0a2b6b(targetplayer);
  profilestop();
  return anim.success;
}

function private function_5b49a3d7cd7ec286(taskid) {
  var_9fbe00c42f04c34d = undefined;
  var_78ee275fe6709bbd = function_9429ae53be0ec5d5();

  if(function_42c378e9609b41c5()) {
    var_9fbe00c42f04c34d = anim.failure;
  } else if(var_78ee275fe6709bbd) {
    var_9fbe00c42f04c34d = anim.running;
  } else {
    var_9fbe00c42f04c34d = anim.success;
  }

  return var_9fbe00c42f04c34d;
}

function private function_156e06b35680a87e(taskid) {
  self.var_cdff81c62a064440 = undefined;
  self._blackboard.var_274aa2462ec53058 = -1;

  if(isDefined(self.var_ab5e5de088614676)) {
    self botsetflag("ignore_script_weapon", self.var_ab5e5de088614676);
    self.var_ab5e5de088614676 = undefined;
  }

  self botlookatpoint(undefined);
  self botpressbutton("ADS");
  return anim.success;
}

function private function_42c378e9609b41c5() {
  starttime = self.var_cdff81c62a064440 ?? 0;
  return gettime() > starttime + 5000;
}

function private function_9429ae53be0ec5d5() {
  return isDefined(self.triggeringstreak);
}

function private function_d26ee658db8e05a9(target) {
  waittime = 2 * randomfloatrange(0.7, 1);
  starttime = gettime();
  self botpressbutton("ADS", 5);

  while(true) {
    wait randomfloatrange(0.6, 1);

    if(function_42c378e9609b41c5()) {
      return;
    }

    function_f9669a165ee686c6(target);

    if(gettime() < starttime + waittime * 1000) {
      continue;
    }

    if(!function_9429ae53be0ec5d5()) {
      return;
    }

    if(isalive(self)) {
      self botpressbutton("attack");
    }
  }
}

function private function_f9669a165ee686c6(target) {
  rangemin = level.var_d4909c0acc55763c.var_1b106e05a589facc;
  rangemax = level.var_d4909c0acc55763c.var_1aed7c05a563d1de;
  offsetvalue = randomintrange(rangemin, rangemax);

  if(isDefined(target)) {
    var_905c0b75b13e4854 = (offsetvalue * utility::array_random([-1, 1]), offsetvalue * utility::array_random([-1, 1]), 0);
    kstargetlocation = target.origin + var_905c0b75b13e4854;
  } else {
    forwardvec = anglesToForward(self.angles);
    kstargetlocation = self.origin + forwardvec * offsetvalue;
  }

  self botlookatpoint(kstargetlocation, 2, "script_forced");
}

function private function_3c3906656c0a2b6b(target) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  function_f9669a165ee686c6(target);
  self.var_ab5e5de088614676 = self function_aaad5ae04c1e5224("ignore_script_weapon");
  self botsetflag("ignore_script_weapon", 0);
  self.var_cdff81c62a064440 = gettime();
  killstreaks::dokillstreakaction(undefined, 1);
  function_d26ee658db8e05a9(target);
}

function private function_45ac90d140d05897(taskid) {
  thread function_8982c588d0412d01();

  logstring("<dev string:x24>" + self.name + "<dev string:x31>");

  return anim.success;
}

function private function_422ef7a8f5e2adcc(taskid) {
  var_9fbe00c42f04c34d = undefined;
  var_78ee275fe6709bbd = isDefined(self.triggeringstreak) || !isnullweapon(self getheldoffhand());

  if(var_78ee275fe6709bbd) {
    var_9fbe00c42f04c34d = anim.running;
  } else {
    var_9fbe00c42f04c34d = anim.success;
  }

  return var_9fbe00c42f04c34d;
}

function private function_8982c588d0412d01() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  killstreaks::dokillstreakaction(undefined, 1);
}

function private function_6565b60958cd5fb2() {
  wait 2;
  forwardloc = self.origin + anglesToForward(self.angles) * 100;
  self notify(#"hash_e49a7b8c9327dc86");
  self notify(#"place_ims");
  self notify(#"placeplaceable");
  self notify(#"equip_deploy_succeeded", undefined, undefined, forwardloc, self.angles);
}

function private function_f65797b249173297() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();
  self.var_ab5e5de088614676 = self function_aaad5ae04c1e5224("ignore_script_weapon");
  self botsetflag("ignore_script_weapon", 0);
  killstreaks::dokillstreakaction(undefined, 1);
  function_6565b60958cd5fb2();
}

function private function_af0498317a0429e7(taskid) {
  self.var_9c0a813c52d50675 = 0;
  thread function_f65797b249173297();
  return anim.success;
}

function private killstreakweapon(taskid) {
  var_9fbe00c42f04c34d = undefined;
  var_78ee275fe6709bbd = isDefined(self.triggeringstreak) || !isnullweapon(self getheldoffhand());

  if(var_78ee275fe6709bbd) {
    var_9fbe00c42f04c34d = anim.running;
  } else {
    var_9fbe00c42f04c34d = anim.success;
  }

  return var_9fbe00c42f04c34d;
}

function private function_12d82c1ca0e93080(taskid) {
  if(isDefined(self.var_ab5e5de088614676)) {
    self botsetflag("ignore_script_weapon", self.var_ab5e5de088614676);
    self.var_ab5e5de088614676 = undefined;
  }

  return anim.success;
}

function private function_981fa3d24aa35a2c(killstreakname) {
  var_32ab36767a435e37 = undefined;

  switch (killstreakname) {
    case #"directional_uav":
    case #"uav":
    case #"scrambler_drone_guard":
      var_32ab36767a435e37 = [ &function_45ac90d140d05897, &function_422ef7a8f5e2adcc, &ReturnSuccess];
      break;
    case #"drill_charge_bomb":
    case #"sticky_artillery":
    case #"napalm_strike":
    case #"airdrop":
    case #"toma_strike":
    case #"bunker_buster":
    case #"precision_airstrike":
    case #"ground_drone_unit":
    case #"hash_cdb60e9926a5c925":
    case #"turret_drone":
    case #"minijugg":
      var_32ab36767a435e37 = [ &function_a7c10bc219394e5, &function_5b49a3d7cd7ec286, &function_156e06b35680a87e];
      break;
    case #"railgun":
    case #"sentry_gun":
      var_32ab36767a435e37 = [ &function_af0498317a0429e7, &killstreakweapon, &function_12d82c1ca0e93080];
      break;
    default:
      assert(0, "<dev string:x3b>" + killstreakname);
      break;
  }

  return var_32ab36767a435e37;
}

function killstreak_init(taskid) {
  ref = self._blackboard.var_f04e4feb1665635c;
  callbacks = function_981fa3d24aa35a2c(ref);

  if(!isDefined(callbacks)) {
    assert(0, "<dev string:x55>" + ref + "<dev string:x8a>");
    return anim.failure;
  }

  self.var_a1c518619af22864 = callbacks[0];
  self.var_828ab45a40fd8ea7 = callbacks[1];
  self.var_ca5cc16244f94517 = callbacks[2];

  if(!isDefined(self.var_a1c518619af22864)) {
    assert(0, "<dev string:x8c>" + ref + "<dev string:x8a>");
    return anim.failure;
  }

  return self[[self.var_a1c518619af22864]](taskid);
}

function killstreak(taskid) {
  if(!isDefined(self.var_828ab45a40fd8ea7)) {
    return anim.failure;
  }

  return self[[self.var_828ab45a40fd8ea7]](taskid);
}

function function_fc59628e1893fc14(taskid) {
  if(!isDefined(self.var_ca5cc16244f94517)) {
    return anim.failure;
  }

  result = self[[self.var_ca5cc16244f94517]](taskid);
  self.var_9c0a813c52d50675 = undefined;
  self._blackboard.var_df360557262445bf = 0;
  self._blackboard.var_f04e4feb1665635c = "";
  self._blackboard.var_7771b1827f422917 = "";
  self.var_a1c518619af22864 = undefined;
  self.var_828ab45a40fd8ea7 = undefined;
  self.var_ca5cc16244f94517 = undefined;
  return result;
}