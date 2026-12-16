/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\geiger_counter.gsc
**********************************************************/

#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\hud_util;
#using scripts\mp\weapons;

#namespace geiger_counter;

function autoexec geigercounter_init() {
  utility::flag_wait("equipment_initialized");

  if(isDefined(level.var_b21df2d44bea6f09)) {
    return;
  }

  level.var_b21df2d44bea6f09 = 1;
  level.var_70b59a1dc2f563d2 = spawnStruct();
  level.var_70b59a1dc2f563d2.partition = utility::create_partition([], 4000);
  level.var_70b59a1dc2f563d2.radiationmaxdist = getdvarint(@ "hash_e4a881a4b29b1041", 1000);
  level.var_70b59a1dc2f563d2.radiationradius = getdvarint(@ "hash_37124040df88eccb", 4000);
  level.var_70b59a1dc2f563d2.var_27049bd920ed4c01 = [];
  level.var_70b59a1dc2f563d2.var_d3766b198217281a = [];
  level.var_70b59a1dc2f563d2.var_a722591d9c5baf8e = [];
  weapons::registerusedcallback("geiger_counter", &geigercounter_used);
  function_bf789e175884e11c("geiger_counter", "equip_geigercounter");
  function_bf789e175884e11c(undefined, "equip_rfid");
  function_ad1903e0154bb327();
  utility::flag_set("geiger_counter_initialized");
}

function function_ad1903e0154bb327() {
  utility::registersharedfunc(#"geiger_counter", #"hash_436274116a37009a", &_geigercounter_calculategeigercounterpulserate);
}

function function_ea6ce6ce5afa8889(weaponref) {
  if(weaponref) {
    level.var_70b59a1dc2f563d2.var_27049bd920ed4c01 = arraycombineunique(level.var_70b59a1dc2f563d2.var_27049bd920ed4c01, [weaponref]);
  }
}

function function_bf789e175884e11c(weaponref, equipref) {
  if(weaponref) {
    level.var_70b59a1dc2f563d2.var_d3766b198217281a = arraycombineunique(level.var_70b59a1dc2f563d2.var_d3766b198217281a, [weaponref]);
  }

  if(equipref) {
    level.var_70b59a1dc2f563d2.var_a722591d9c5baf8e = arraycombineunique(level.var_70b59a1dc2f563d2.var_a722591d9c5baf8e, [equipref]);
    equipment_mp::registercallback(equipref, "onGive", &function_8f0bc4026b901edc);
    equipment_mp::registercallback(equipref, "onTake", &function_317b3960e44440d6);
  }
}

function function_1a05f0abe89e076e(dist) {
  level.var_70b59a1dc2f563d2.radiationmaxdist = dist;
}

function function_8f0bc4026b901edc(equipmentref, equipmentslot, variantid, attachments) {
  if(!arraycontains(level.var_70b59a1dc2f563d2.var_a722591d9c5baf8e, equipmentref)) {
    return;
  }

  geigercounter_init();
  var_fa22040621cd6a75 = equipmentref == "equip_rfid" ? 1 : 0;
  self setclientomnvar("ui_geigercounter_type", var_fa22040621cd6a75);
  self notifyonplayercommand("pullout_gc", "+smoke");
  self notify(#"hash_aac1372fd78c7a38");
  thread geigercounter_watchfordevicepullout();
  function_a5d08eeb893fd2ab(-1);
}

function function_317b3960e44440d6(equipmentref, equipmentslot) {
  if(!arraycontains(level.var_70b59a1dc2f563d2.var_a722591d9c5baf8e, equipmentref)) {
    return;
  }

  self notifyonplayercommandremove("pullout_gc", "+smoke");
  self notify(#"hash_aac1372fd78c7a38");
  function_a5d08eeb893fd2ab(-1);
}

function geigercounter_used(grenade) {
  waitframe();

  if(isDefined(grenade)) {
    grenade delete();
  }

  self notify(#"hash_26a635c33d024ce2");
  function_aef2f788a34ca58();
}

function geigercounter_watchfordevicepullout() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"geigercounter_watchfordevicepullout");
  self endon(#"geigercounter_watchfordevicepullout");
  raceresult = spawnStruct();
  childthread function_180267d2eefe3680(raceresult);
  childthread function_13b704fca66c76f9(raceresult);
  childthread function_a4bd515bb90c7c3e();

  while(true) {
    death = istrue(raceresult.death);
    take = istrue(raceresult.take);

    if(death || take) {
      self notify(#"hash_21d8215f9a9e4324");
      return;
    }

    if(self.inlaststand) {
      waitframe();
      continue;
    }

    if(!isDefined(self.var_70b59a1dc2f563d2)) {
      self.var_70b59a1dc2f563d2 = spawnStruct();
    }

    outofrange = 1;
    self.var_70b59a1dc2f563d2.var_cb6b3c508e10d1ae = function_90d03245a023c8c4();

    if(isDefined(self.var_70b59a1dc2f563d2.var_cb6b3c508e10d1ae)) {
      var_3fe15562914a53f1 = function_b1314e2195eaf056(self.var_70b59a1dc2f563d2.var_cb6b3c508e10d1ae);

      if(function_102c06acd9bb12bc(self, var_3fe15562914a53f1)) {
        outofrange = 0;
        function_7c6820fab551a94b(var_3fe15562914a53f1);
      } else {
        outofrange = function_e09f579b02559fdc();
      }
    } else {
      outofrange = function_e09f579b02559fdc();
    }

    if(outofrange) {
      function_a5d08eeb893fd2ab(-1);
    }

    waitframe();
  }
}

function function_e09f579b02559fdc() {
  if(utility::issharedfuncdefined(#"radiation", #"radiation_isinit") && utility::issharedfuncdefined(#"radiation", #"hash_8300a31c9383dd01")) {
    if([[utility::getsharedfunc(#"radiation", #"radiation_isinit")]]()) {
      var_90e10079802f5e8a = [[utility::getsharedfunc(#"radiation", #"hash_8300a31c9383dd01")]](self.origin);

      if(var_90e10079802f5e8a < level.var_70b59a1dc2f563d2.radiationmaxdist) {
        function_7c6820fab551a94b(99999999999);
        return false;
      }
    }
  }

  return true;
}

function function_7c6820fab551a94b(dist) {
  if(function_a1e83f713f4e2259()) {
    self.var_70b59a1dc2f563d2.var_614b9fd2d29223e4 = gettime();
    self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3 = utility::callsharedfunc(#"geiger_counter", #"hash_436274116a37009a", dist, self.var_70b59a1dc2f563d2.var_cb6b3c508e10d1ae);

    if(!isDefined(self.var_70b59a1dc2f563d2.timesincetick)) {
      self.var_70b59a1dc2f563d2.timesincetick = 0;
    }

    if(isDefined(self.var_70b59a1dc2f563d2.var_cb6b3c508e10d1ae)) {
      object = self.var_70b59a1dc2f563d2.var_cb6b3c508e10d1ae;

      if(isDefined(object.var_e2760f8e538afda0) && isDefined(self.team) && !arraycontains(object.var_f991203116e8f59e, self.team)) {
        minvalue = object.var_179f328895bfca39;

        if(!isDefined(minvalue) || minvalue <= 1.4 - self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3) {
          challenges::function_37e945722d6497f3(self, object.var_e2760f8e538afda0, 1);
          object.var_f991203116e8f59e[object.var_f991203116e8f59e.size] = self.team;
        }
      }
    }

    function_a5d08eeb893fd2ab(clamp(1.4 - self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3, 0, 1.4));

    if(self.var_70b59a1dc2f563d2.timesincetick >= self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3) {
      function_1c7a27f983de7d83();
      self.var_70b59a1dc2f563d2.timesincetick = 0;
    }

    self.var_70b59a1dc2f563d2.timesincetick += level.framedurationseconds;
    return;
  }

  function_a5d08eeb893fd2ab(-0.25);
}

function function_a1e83f713f4e2259() {
  weaponbasename = getweaponbasename(self getheldoffhand());
  var_c98ae19c594d382b = issubstr(weaponbasename, "geiger_counter") && !arraycontains(level.var_70b59a1dc2f563d2.var_27049bd920ed4c01, weaponbasename);
  var_c98ae19c594d382b = var_c98ae19c594d382b || arraycontains(level.var_70b59a1dc2f563d2.var_d3766b198217281a, weaponbasename);
  return var_c98ae19c594d382b;
}

function function_180267d2eefe3680(raceresult) {
  self endon(#"hash_21d8215f9a9e4324");
  self waittill(#"death");
  raceresult.death = 1;
  self notify(#"hash_48b9b2cfbaddec5d");
}

function function_13b704fca66c76f9(raceresult) {
  self endon(#"hash_21d8215f9a9e4324");
  self waittill(#"hash_aac1372fd78c7a38");
  raceresult.take = 1;
  self notify(#"hash_48b9b2cfbaddec5d");
}

function function_a4bd515bb90c7c3e() {
  self endon(#"hash_aac1372fd78c7a38");

  if(getdvarint(@ "hash_9f3f608c5d144762", 0)) {
    thread function_b5d1e23479c0928();
  }

  while(true) {
    self waittill(#"pullout_gc", weapon);

    while(true) {
      if(function_a1e83f713f4e2259()) {
        if(isDefined(self.var_70b59a1dc2f563d2)) {
          self.var_70b59a1dc2f563d2.pulledout = 1;
          break;
        }
      }

      waitframe();
    }
  }

  self notify(#"hash_48b9b2cfbaddec5d");
}

function function_58b314b7f64ec440(raceresult) {
  self endon(#"hash_21d8215f9a9e4324");

  while(true) {
    if(function_a1e83f713f4e2259()) {
      break;
    }
  }

  raceresult.putaway = 1;
  self notify(#"hash_21d8215f9a9e4324");
}

function function_aef2f788a34ca58() {
  self notify(#"hash_26a635c33d024ce2");

  if(isDefined(self.var_70b59a1dc2f563d2)) {
    self.var_70b59a1dc2f563d2.pulledout = undefined;
    self.var_70b59a1dc2f563d2 = undefined;
    function_b353fa5f309dec29();
    function_c65b43a697f525e7();
  }
}

function function_e5e80425969fd34e() {
  return isDefined(self.var_70b59a1dc2f563d2) && self.var_70b59a1dc2f563d2.pulledout;
}

function function_c65b43a697f525e7() {
  self setclientomnvar("ui_geigercounter_meter", 0);
}

function function_1a64095864bb8ae(data) {
  self setclientomnvar("ui_geigercounter_meter", data);
}

function function_1c7a27f983de7d83() {
  var_33dd4c6d897ee2f1 = self getclientomnvar("ui_geigercounter_type");

  if(var_33dd4c6d897ee2f1 == 1) {
    self playlocalsound("rfid_tick");
    return;
  }

  self playlocalsound("iw9_geiger_counter_tick");
}

function function_b353fa5f309dec29() {
  var_33dd4c6d897ee2f1 = self getclientomnvar("ui_geigercounter_type");

  if(var_33dd4c6d897ee2f1 == 1) {
    self stoplocalsound("rfid_tick");
    return;
  }

  self stoplocalsound("iw9_geiger_counter_tick");
}

function function_a5d08eeb893fd2ab(overridevalue) {
  if(isDefined(overridevalue)) {
    function_1a64095864bb8ae(overridevalue);
    return;
  }

  function_1a64095864bb8ae(self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3);
}

function function_69cfcbb5ee5bfc98(object) {
  level.var_70b59a1dc2f563d2.partition utility::add_to_partition(object);
}

function function_54886797fcd30128(object) {
  level.var_70b59a1dc2f563d2.partition utility::function_a4a8a4c917fab476(object);
}

function function_8a07072174c53bf8(object) {
  if(!isDefined(object) || isstruct(object)) {
    return false;
  }

  has_parts = isent(object) && object isscriptable() || !isent(object) && object isscriptableinstance();
  return has_parts && object isscriptableinstance() && object getscriptablehaspart("brloot_valuable_fuelrods") && object getscriptablepartstate("brloot_valuable_fuelrods", 1) == "hidden";
}

function function_90d03245a023c8c4() {
  object = level.var_70b59a1dc2f563d2.partition utility::function_93d8eea713f8560d(self.origin);

  while(function_8a07072174c53bf8(object)) {
    function_54886797fcd30128(object);
    object = level.var_70b59a1dc2f563d2.partition utility::function_93d8eea713f8560d(self.origin);

    if(!isDefined(object)) {
      return;
    }
  }

  return object;
}

function function_b1314e2195eaf056(var_91fcc3fa762321dd) {
  radiationpos = var_91fcc3fa762321dd.origin;
  var_3fe15562914a53f1 = distancesquared(radiationpos, self.origin);
  return var_3fe15562914a53f1;
}

function function_102c06acd9bb12bc(player, var_3fe15562914a53f1) {
  return var_3fe15562914a53f1 < level.var_70b59a1dc2f563d2.radiationradius * level.var_70b59a1dc2f563d2.radiationradius;
}

function _geigercounter_calculategeigercounterpulserate(var_3fe15562914a53f1, object) {
  self notify(#"_geigercounter_calculategeigercounterpulserate");
  self endon(#"_geigercounter_calculategeigercounterpulserate");
  self endon(#"disconnect");
  minwait = 0.25;
  maxwait = 1.4;
  mindist = 0;
  maxdist = level.var_70b59a1dc2f563d2.radiationradius;
  dist = sqrt(var_3fe15562914a53f1);
  waittime = minwait;
  total_factor = 0;
  dist_factor = clamp(-1 * (dist - mindist) / (maxdist - mindist) + 1, 0, 1);
  radiation_factor = 0;

  if(utility::issharedfuncdefined(#"radiation", #"radiation_isinit") && utility::issharedfuncdefined(#"radiation", #"hash_8300a31c9383dd01")) {
    if([[utility::getsharedfunc(#"radiation", #"radiation_isinit")]]()) {
      var_90e10079802f5e8a = [[utility::getsharedfunc(#"radiation", #"hash_8300a31c9383dd01")]](self.origin);
      in_radiation = var_90e10079802f5e8a <= 0;

      if(in_radiation) {
        radiation_factor = 1;
      } else {
        radiation_factor = clamp(-1 * var_90e10079802f5e8a / level.var_70b59a1dc2f563d2.radiationmaxdist + 1, 0, 1);
      }
    }
  }

  angle_factor = 0;

  if(isDefined(object)) {
    player_forward = anglesToForward(self getplayerangles());
    var_1a49ca5049ba6346 = vectorNormalize(object.origin - self.origin);
    dot_vec = vectordot(player_forward, var_1a49ca5049ba6346);
    angle_factor = clamp(20 * dist_factor, 0, 1) * (dot_vec + 1) / 2;
  }

  total_factor = clamp(dist_factor * 0.8 + angle_factor * 0.2 + radiation_factor * 1, 0, 1);

  if(isDefined(object) && isDefined(object.var_d288c2304107a71d)) {
    total_factor *= object.var_d288c2304107a71d;
  }

  waittime = (-1 * total_factor + 1) * maxwait;
  return waittime;
}

function function_7ef758bd5eb9817b() {
  if(function_e5e80425969fd34e() && isnumber(self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3)) {
    return (clamp(1.4 - self.var_70b59a1dc2f563d2.var_43cb1c27a49e2dd3, 0, 1.4) / 1.4 * 10);
  }

  return 0;
}

function private function_9b65ad8083a4a0f2() {
  var_9f1ae1de20fe6ef7 = hud_util::createbar((0, 1, 0), 180, 12, 0.75);
  var_9f1ae1de20fe6ef7 hud_util::setpoint("<dev string:x24>", "<dev string:x2b>", 0, -100);
  var_9f1ae1de20fe6ef7.archived = 0;
  var_9f1ae1de20fe6ef7.hidewheninmenu = 1;
  var_9f1ae1de20fe6ef7.alpha = 0;
  var_9f1ae1de20fe6ef7.bar.archived = 0;
  var_9f1ae1de20fe6ef7.bar.hidewheninmenu = 1;
  var_9f1ae1de20fe6ef7.bar.alpha = 0;
  var_9f1ae1de20fe6ef7 fadeovertime(0.4);
  var_9f1ae1de20fe6ef7.alpha = 1;
  var_9f1ae1de20fe6ef7.bar fadeovertime(0.4);
  var_9f1ae1de20fe6ef7.bar.alpha = 1;
  var_9f1ae1de20fe6ef7.bar thread hud_util::flashthread();
  var_9a6a508315f6c006 = hud_util::createfontstring("<dev string:x32>", 1.1);
  var_9a6a508315f6c006 settext("<dev string:x3a>");
  var_9a6a508315f6c006 hud_util::setpoint("<dev string:x24>", "<dev string:x2b>", 0, -126);
  var_9a6a508315f6c006.archived = 0;
  var_9a6a508315f6c006.hidewheninmenu = 1;
  var_9a6a508315f6c006.color = (0.7, 1, 0.7);
  var_9a6a508315f6c006.alpha = 0;
  var_9a6a508315f6c006 fadeovertime(0.4);
  var_9a6a508315f6c006.alpha = 1;
  var_3c6c14a72c7cea47 = hud_util::createfontstring("<dev string:x32>", 1.1);
  var_3c6c14a72c7cea47 hud_util::setpoint("<dev string:x24>", "<dev string:x2b>", 0, -113);
  var_3c6c14a72c7cea47.archived = 0;
  var_3c6c14a72c7cea47.hidewheninmenu = 1;
  var_3c6c14a72c7cea47.color = (1, 1, 1);
  var_3c6c14a72c7cea47.alpha = 0;
  var_3c6c14a72c7cea47 fadeovertime(0.4);
  var_3c6c14a72c7cea47.alpha = 1;

  if(!isDefined(self.var_b3f65f96ccbd7135)) {
    self.var_b3f65f96ccbd7135 = spawnStruct();
  }

  self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7 = var_9f1ae1de20fe6ef7;
  self.var_b3f65f96ccbd7135.var_9a6a508315f6c006 = var_9a6a508315f6c006;
  self.var_b3f65f96ccbd7135.var_3c6c14a72c7cea47 = var_3c6c14a72c7cea47;
}

function private function_2ef546174b16d94a() {
  var_9f1ae1de20fe6ef7 = self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7;
  var_9a6a508315f6c006 = self.var_b3f65f96ccbd7135.var_9a6a508315f6c006;
  var_3c6c14a72c7cea47 = self.var_b3f65f96ccbd7135.var_3c6c14a72c7cea47;
  thread function_f91acdea99d869f5(var_9f1ae1de20fe6ef7, 0.4);
  thread function_f91acdea99d869f5(var_9f1ae1de20fe6ef7.bar, 0.4);
  thread function_f91acdea99d869f5(var_9a6a508315f6c006, 0.4);
  thread function_f91acdea99d869f5(var_3c6c14a72c7cea47, 0.4);
  self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7 = undefined;
  self.var_b3f65f96ccbd7135.var_9a6a508315f6c006 = undefined;
  self.var_b3f65f96ccbd7135.var_3c6c14a72c7cea47 = undefined;
}

function private function_f91acdea99d869f5(hud_elem, duration) {
  hud_elem hud_util::transitionfadeout(duration);
  wait duration;
  hud_elem hud_util::destroyelem();
}

function private function_b5d1e23479c0928() {
  self notify(#"hash_b92cdf7fd816f744");
  self endon(#"hash_b92cdf7fd816f744");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_e3fa14fa4f1a731b = 0;

  while(true) {
    if(function_e5e80425969fd34e()) {
      if(!isDefined(self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7)) {
        function_9b65ad8083a4a0f2();
        var_e3fa14fa4f1a731b = 1;
      }

      var_5ed917867f5b3fe7 = function_7ef758bd5eb9817b();
      current_frac = clamp(var_5ed917867f5b3fe7 / 10, 0, 1);
      self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7 hud_util::updatebar(current_frac, 0);
      self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7.bar.color = function_ce8a657011339e33(current_frac);

      if(var_5ed917867f5b3fe7 <= 0) {
        self.var_b3f65f96ccbd7135.var_3c6c14a72c7cea47 settext("<dev string:x49>");
      } else {
        self.var_b3f65f96ccbd7135.var_3c6c14a72c7cea47 setvalue(var_5ed917867f5b3fe7);
      }

      self.var_b3f65f96ccbd7135.var_9a6a508315f6c006.color = vectorlerp((0.7, 1, 0.7), (1, 0, 0), current_frac * current_frac);
    } else if(var_e3fa14fa4f1a731b && isDefined(self.var_b3f65f96ccbd7135.var_9f1ae1de20fe6ef7)) {
      function_2ef546174b16d94a();
      var_e3fa14fa4f1a731b = 0;
    }

    wait 0.1;
  }
}

function private function_ce8a657011339e33(frac) {
  if(frac < 0.5) {
    return vectorlerp((0, 1, 0), (1, 0.75, 0), frac * 2);
  }

  return vectorlerp((1, 0.75, 0), (1, 0, 0), (frac - 0.5) * 2);
}

# /