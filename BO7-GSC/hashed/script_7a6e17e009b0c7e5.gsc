/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a6e17e009b0c7e5.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_194f8050b4a6d3a1;
#using scripts\mp\talking_gun.gsc;
#using script_2b51dca51198db31;
#using scripts\mp\scripted_weapons.gsc;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\gamescore;
#using scripts\mp\supers;

#namespace super_emp_pulse;

function autoexec main() {
  emppulse_init();
}

function emppulse_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_emp_pulse", undefined, &emppulse_unset, &function_4ecefc4435062dfe, &function_605654f2a971d056, undefined, &function_2d5aa4e57d43a802, undefined, undefined, undefined);
  utility::registersharedfunc(#"super_emp_pulse", #"hash_74c6903d2738b02c", &function_51c8c54769ba0adf);
  utility::registersharedfunc(#"super_emp_pulse", #"hash_443ff395a15388c5", &function_6d118e44521bcb66);

  if(!isDefined(level.superglobals.staticsuperdata["super_emp_pulse"])) {
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_emp_pulse");

  if(isDefined(bundle.var_db3f56495d27ecf7)) {
    level.superglobals.staticsuperdata["super_emp_pulse"].deployweapon = bundle.var_db3f56495d27ecf7;
  }

  level.superglobals.staticsuperdata["super_emp_pulse"].var_1836be75d110dd2f = &function_fbddc742ed0148cc;
  level.super_emp_pulse_throttle = throttle::throttle_initialize("super_emp_pulse_throttle", 1, 0.3);

  level thread function_9ab9f585c7f33526();
}

function function_9ab9f585c7f33526() {
  setDvar(@ "hash_65941c6cedcf813d", 0);

  while(true) {
    while(getdvarint(@ "hash_65941c6cedcf813d", 0) == 0) {
      wait 0.5;
    }

    foreach(player in level.players) {
      player function_77419f587f594a7d();
    }

    setDvar(@ "hash_65941c6cedcf813d", 0);
  }
}

function function_51c8c54769ba0adf() {
  var_dae0649b0fde1bae = level.superglobals.var_da0d0ae8681f98ba["super_emp_pulse"];
  supers_mp::function_2ea603a86a682ab0(var_dae0649b0fde1bae);
  function_6d118e44521bcb66(1);
}

function function_fbddc742ed0148cc() {
  return true;
}

function function_4ecefc4435062dfe() {
  result = function_3132cba20f34af14();
  return result;
}

function emppulse_unset() {
  function_6d118e44521bcb66(0);
  supers_mp::function_2ea603a86a682ab0(0);
  self notify(#"emppulse_unset");
}

function function_2d5aa4e57d43a802() {
  var_75be138ef6695394 = level.superglobals.var_da0d0ae8681f98ba["super_emp_pulse"];
  supers_mp::function_2ea603a86a682ab0(var_75be138ef6695394);
  function_6d118e44521bcb66(1);
  thread function_ea179c615d383845();
}

function function_ea179c615d383845() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"super_use_finished");
  self endon(#"emppulse_unset");

  while(true) {
    self waittill(#"hash_7f3b901e9f868aa2");

    if(supers_mp::issuperready()) {
      continue;
    }

    if(supers_mp::issuperinuse()) {
      continue;
    }

    emppulse_unset();
    break;
  }
}

function function_bd57fa9c352af2c8() {
  function_6d118e44521bcb66(0);
  supers_mp::function_29f357380e385305();
}

function function_3132cba20f34af14() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_emp_pulse");

  if(bundle.weapontype == "OFFHANDWEAPON") {
    return function_77419f587f594a7d(bundle);
  }

  objweapon = scripted_weapons::function_caecacdee1ff27f4(#"ddos_device");
  deploysuccess = weapon_utility::giveandfireoffhandreliable(objweapon);

  if(deploysuccess) {
    return function_77419f587f594a7d(bundle);
  }

  return supers_mp::refundsuper();
}

function function_77419f587f594a7d(bundle) {
  time = bundle.emppulsedelaytime ?? 0.65;
  self setclientomnvar("ui_super_ddos_screen_on", 1);
  wait time;
  function_bd57fa9c352af2c8();
  thread function_c3a57aa492347d02();
  thread function_9a34eb83c3d52ace();
  thread function_7a5076e8f9efc8c();
  var_3120c5bc08e91ea2 = {};
  var_3120c5bc08e91ea2.owner = self;
  challenges::function_4fd386d590e901d8(var_3120c5bc08e91ea2, #"hash_c50cf868c6994df3", #"use");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_emp_pulse", #var_36b1322197cbf723: var_3120c5bc08e91ea2, #var_ed563b14e3256429: self
  };
  var_3120c5bc08e91ea2 callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);
  talking_gun::talkinggun_event(self, #"equipment_deployed");
  return true;
}

function function_6d118e44521bcb66(isenabled) {
  if(isenabled) {
    self setclientomnvar("ui_emp_target_detector_on_give_widget", 1);
    thread function_ea42c0f9d36201cd();
    return;
  }

  self notify(#"hash_21f0faeea2558e01");
  self setclientomnvar("ui_emp_target_detector_on_give_widget", 0);
}

function function_ea42c0f9d36201cd() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_21f0faeea2558e01");
  maxdist = sqrt(4562500);

  while(true) {
    numents = function_7517ae25c89781f5(emp_debuff::empdebuff_get_emp_ents(self.origin, maxdist), self.origin, self.angles).size;
    numents = int(clamp(numents, 0, 5));
    widgetval = numents + 1;
    self setclientomnvar("ui_emp_target_detector_on_give_widget", widgetval);
    throttle::throttle_wait_in_queue(level.super_emp_pulse_throttle, self);
  }
}

function function_7a5076e8f9efc8c() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  wait 0.88;
  self setclientomnvar("ui_super_ddos_screen_on", 0);
}

function function_c3a57aa492347d02() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self setscriptablepartstate("DDoSPulse", "pulse", 0);
  utility::waittill_any("death", "scramble_clear");
  self setscriptablepartstate("DDoSPulse", "off", 0);
}

function function_d5177505a82d3af4(objweapon) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  level endon(#"round_end");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_emp_pulse");
  blastangles = self.angles;
  blastorigin = self.origin;
  step = 100;
  maxdist = 750;
  waittime = 0.1;
  currentdist = step;
  empdist = sqrt(4562500);
  possibleplayers = getplayersinradius(self.origin, empdist);
  possibleents = emp_debuff::empdebuff_get_emp_ents(self.origin, empdist);
  var_d0572c11f933f8de = function_84ba22850162ac73(possibleplayers, blastorigin, blastangles);
  var_96d56c64f9183496 = function_7517ae25c89781f5(possibleents, blastorigin, blastangles, 1);
  var_6b418d39b261a2dd = getEntArray("door_trigger", #targetname);

  while(currentdist <= maxdist) {
    currentdistsq = currentdist * currentdist;
    playersleft = [];

    for(i = 0; i < var_d0572c11f933f8de.size; i++) {
      victim = var_d0572c11f933f8de[i]["player"];

      if(!function_8a11d8f339c02617(self, victim)) {
        continue;
      }

      if(var_d0572c11f933f8de[i]["isPulsed"]) {
        continue;
      }

      horizdistsq = var_d0572c11f933f8de[i]["horizDistSq"];
      vertdistsq = var_d0572c11f933f8de[i]["vertDistSq"];

      if(horizdistsq + vertdistsq <= currentdistsq) {
        data = damage_utility::packdamagedata(self, victim, 1, objweapon, "MOD_EXPLOSIVE", self, self.origin);
        thread emppulse_apply_player(data, emppulse_getduration(victim));
        var_d0572c11f933f8de[i]["isPulsed"] = 1;
        continue;
      }

      playersleft[playersleft.size] = var_d0572c11f933f8de[i];
    }

    var_d0572c11f933f8de = playersleft;
    entsleft = [];

    for(j = 0; j < var_96d56c64f9183496.size; j++) {
      ent = var_96d56c64f9183496[j]["entity"];

      if(!function_8a11d8f339c02617(self, ent)) {
        continue;
      }

      if(var_96d56c64f9183496[j]["isPulsed"]) {
        continue;
      }

      if(var_96d56c64f9183496[j]["horizDistSq"] <= currentdistsq) {
        if(var_96d56c64f9183496[j]["vertDistSq"] <= 4000000) {
          if(isagent(ent)) {
            ent dodamage(1, ent.origin, self, self, "MOD_EXPLOSIVE");
            ent notify(#"flashbang", (0, 0, 0), 1, 1, self, self.team, 2);
          }

          data = damage_utility::packdamagedata(self, ent, 1, objweapon, "MOD_EXPLOSIVE", self, self.origin);
          data.var_4540f9188cfebe7e = bundle.var_79753068e4b78519;
          thread function_565a076eff3ce127(data, emppulse_getduration(ent));
          var_96d56c64f9183496[j]["isPulsed"] = 1;
        }

        continue;
      }

      entsleft[entsleft.size] = var_96d56c64f9183496[j];
    }

    var_96d56c64f9183496 = entsleft;

    if(currentdist < maxdist && currentdist + step >= maxdist) {
      currentdist = maxdist;
    } else {
      currentdist += step;
    }

    wait waittime;
  }
}

function function_8a11d8f339c02617(attacker, victim) {
  if(!isDefined(victim)) {
    return false;
  }

  if(level.var_5ee9a89b9f9b984b && isDefined(victim.towerstruct) && isDefined(victim.towerstruct.uav_station)) {
    if(!isDefined(victim.towerstruct.uav_station.activeteam)) {
      return true;
    } else {
      return (victim.towerstruct.uav_station.activeteam != attacker.team);
    }
  }

  if(level.var_f3618d8d14b87c3d) {
    if(victim.var_23a4986139aeac2c) {
      return true;
    }
  }

  if(level.var_19f47b06ad6b40a4) {
    if(victim.var_78ff42993c4d2fdf) {
      return true;
    }
  }

  if(isDefined(victim.type)) {
    if(level.var_c7c34c7053a29846) {
      if(victim.var_1c57fa0c3418118a) {
        return true;
      }
    }

    if(isDefined(level.deployablekiosks) && level.deployablekiosks.var_fe3437bbc52ad866) {
      if(victim.type == "portable_buy_drone") {
        return (victim.team != attacker.team);
      }
    }

    if(isDefined(level.br_armory_kiosk) && level.br_armory_kiosk.var_e253c9f921155d75) {
      if(issubstr(victim.type, "br_plunder_box")) {
        return true;
      }
    }

    if(isDefined(level.br_armory_trader) && level.br_armory_trader.var_d5ce984c3e990698) {
      if(issubstr(victim.type, "br_armory_trader")) {
        return true;
      }
    }
  }

  if(isDefined(level.holdprop) && isDefined(victim.stronghold) && level.holdprop.canemp) {
    if(!isDefined(victim.stronghold.capturedteam)) {
      return true;
    } else {
      return (victim.stronghold.capturedteam != attacker.team);
    }
  }

  if(victim.var_94dbe7695ac27ed7) {
    return true;
  }

  if(isagent(victim)) {
    return true;
  }

  if(isPlayer(victim)) {
    if(victim isplayerheadless()) {
      return false;
    }

    if(victim == attacker) {
      return false;
    }

    if(!player::isreallyalive(victim)) {
      return false;
    }

    if(!player_utility::playersareenemies(attacker, victim) && !getdvarint(@ "hash_58254c61de76bffe", 0)) {
      return false;
    }

    if(victim utility::isusingremote()) {
      return false;
    }

    if(isDefined(victim.var_7c7055c704fc70b8)) {
      return false;
    } else {
      return true;
    }
  } else {
    if(victim.isdestroyed) {
      return false;
    }

    entowner = victim.owner;

    if(isDefined(entowner)) {
      if(entowner == attacker && !getdvarint(@ "hash_58254c61de76bffe", 0)) {
        return false;
      }

      if(!player_utility::playersareenemies(attacker, entowner) && !getdvarint(@ "hash_58254c61de76bffe", 0)) {
        return false;
      }
    }

    team = victim.team;

    if(isDefined(team)) {
      if(team == attacker.team && !getdvarint(@ "hash_58254c61de76bffe", 0)) {
        return false;
      }
    }

    if(victim vehicle::is_vehicle() && !vehicle::function_8266feb1ae1c46bd(victim, attacker)) {
      return false;
    }

    if(isDefined(victim.vehicle) && victim.vehicle vehicle::is_vehicle() && !vehicle::function_8266feb1ae1c46bd(victim.vehicle, attacker)) {
      return false;
    }

    return true;
  }

  return false;
}

function private function_e083f60285fb9d4f(a, b) {
  if(a["horizDistSq"] < b["horizDistSq"]) {
    return 1;
  }

  return 0;
}

function function_84ba22850162ac73(sourcearray, reforigin, refangles) {
  filteredplayers = [];

  foreach(player in sourcearray) {
    if(!function_8a11d8f339c02617(self, player)) {
      continue;
    }

    sourceforward = anglesToForward(refangles);
    sourceup = anglestoup(refangles);
    var_9c8bd9d7fcdfc63b = player.origin - reforigin;
    vertdist = vectordot(var_9c8bd9d7fcdfc63b, sourceup);
    horizdist = vectordot(var_9c8bd9d7fcdfc63b, sourceforward);

    if(abs(vertdist) > 2000) {
      continue;
    }

    if(abs(horizdist) > 750) {
      continue;
    }

    var_49e5d679a0c24c84 = anglesToForward(refangles);
    anglediff = math::anglebetweenvectorssigned(var_49e5d679a0c24c84, var_9c8bd9d7fcdfc63b, (0, 0, 1));

    if(abs(anglediff) > 110) {
      continue;
    }

    index = filteredplayers.size;
    filteredplayers[index]["player"] = player;
    filteredplayers[index]["vertDistSq"] = vertdist * vertdist;
    filteredplayers[index]["horizDistSq"] = horizdist * horizdist;
    filteredplayers[index]["isPulsed"] = 0;
  }

  filteredplayers = arraysort(filteredplayers, undefined, &function_e083f60285fb9d4f);
  return filteredplayers;
}

function function_7517ae25c89781f5(sourcearray, reforigin, refangles, sort) {
  filteredents = [];
  sourceforward = anglesToForward(refangles);
  sourceup = anglestoup(refangles);
  sourceside = anglestoright(refangles);

  foreach(ent in sourcearray) {
    if(!function_8a11d8f339c02617(self, ent)) {
      continue;
    }

    var_9c8bd9d7fcdfc63b = ent.origin - reforigin;
    vertdist = vectordot(var_9c8bd9d7fcdfc63b, sourceup);

    if(abs(vertdist) > 2000) {
      continue;
    }

    horizdistsq = pow(vectordot(var_9c8bd9d7fcdfc63b, sourceforward), 2) + pow(abs(vectordot(var_9c8bd9d7fcdfc63b, sourceside)), 2);

    if(abs(horizdistsq) > 562500) {
      continue;
    }

    anglediff = math::anglebetweenvectorssigned(sourceforward, var_9c8bd9d7fcdfc63b, (0, 0, 1));

    if(abs(anglediff) > 110) {
      continue;
    }

    index = filteredents.size;
    filteredents[index]["entity"] = ent;
    filteredents[index]["horizDistSq"] = horizdistsq;
    filteredents[index]["vertDistSq"] = vertdist * vertdist;
    filteredents[index]["isPulsed"] = 0;
  }

  if(sort) {
    filteredents = arraysort(filteredents, undefined, &function_e083f60285fb9d4f);
  }

  return filteredents;
}

function function_9a34eb83c3d52ace() {
  self endon(#"disconnect");
  objweapon = scripted_weapons::function_caecacdee1ff27f4(#"emp_pulse");
  thread function_ac6456974c2f73b();
  self earthquakeforplayer(0.2, 1, self.origin, 2000);
  thread function_7714c47290d5a290(objweapon);
  function_d5177505a82d3af4(objweapon);
  function_605654f2a971d056();
}

function function_ac6456974c2f73b() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self setscriptablepartstate("DDoSBlast", "initial_blast", 0);
  utility::waittill_any_timeout(1, "death", "scramble_clear");
  self setscriptablepartstate("DDoSBlast", "off", 0);
}

function function_7714c47290d5a290(objweapon) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self notify(#"hash_59d4487dd37c5b77");
  self endon(#"hash_59d4487dd37c5b77");
  var_48133723fe631cc = gettime() + 6000;
  waittime = 0.1;

  while(gettime() < var_48133723fe631cc && !level.gameended) {
    players = getplayersinradius(self.origin, 500);

    foreach(player in players) {
      if(!function_8a11d8f339c02617(self, player)) {
        continue;
      }

      if(!isDefined(player.var_7c7055c704fc70b8)) {
        data = damage_utility::packdamagedata(self, player, 1, objweapon, "MOD_EXPLOSIVE", self, self.origin);
        player thread emppulse_apply_player(data, emppulse_getduration(player));
      }
    }

    wait waittime;
  }

  self notify(#"scramble_clear");
}

function function_ba09c24ad8a35c48(target) {
  if(!isDefined(self.var_d63e1c5704eb4fe0)) {
    self.var_d63e1c5704eb4fe0 = [];
  }

  entitynum = target getentitynumber();
  lifeindex = self.matchdatalifeindex ?? 0;

  if(!isDefined(self.var_d63e1c5704eb4fe0[entitynum]) || self.var_d63e1c5704eb4fe0[entitynum] > lifeindex) {
    self.var_d63e1c5704eb4fe0[entitynum] = lifeindex;

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      self thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"emped_player");
    }

    if(isDefined(self.super)) {
      if(!isDefined(self.super.hitcount)) {
        self.super.hitcount = 1;
      }

      self.super.hitcount++;
    }
  }
}

function function_565a076eff3ce127(data, time) {
  var_6dc1a273e8093071 = 0;

  if(getdvarint(@ "hash_10320e52e3e9ab5c", 0)) {
    var_6dc1a273e8093071 = 1;
  }

  attacker = self;
  var_35133ea1d74d7e08 = function_9f2d28ab468acb9a(self);
  victim = data.victim;

  if(!(isDefined(attacker) && isDefined(victim))) {
    return;
  }

  if(victim.var_d3e808f0b14d5c69 > 0) {
    time = victim.var_d3e808f0b14d5c69;
  }

  data.time = time;

  if(isDefined(victim.type) && (victim.type == "scriptable_uav_tower" || victim.type == "scriptable_br_plunder_box" || victim.var_1c57fa0c3418118a)) {} else if(isDefined(var_35133ea1d74d7e08) && victim.classname != "trigger_radius") {
    bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_emp_pulse");
    outlineasset = bundle.var_6cd54f04586d28cc ?? "ddos_target_non_player";
    thread outline::function_67e3226e79560595([victim], self, var_35133ea1d74d7e08, time, outlineasset, "perk_superior");
  }

  if(isDefined(attacker.perks["specialty_traceback"]) && utility::issharedfuncdefined(#"traceback", #"hash_7140a67203ede013")) {
    attacker[[utility::getsharedfunc(#"traceback", #"hash_7140a67203ede013")]](victim);
  }

  thread emp_debuff::function_1fdeda386a85c7c7(data, time, var_6dc1a273e8093071);
}

function function_9f2d28ab468acb9a(attacker) {
  var_a3535380b20178ff = getdvarint(@ "hash_8863a21e430252d5", 0) == 1;

  if(!isagent(attacker)) {
    if(!level.teambased || var_a3535380b20178ff) {
      return [attacker];
    }

    if(squad_utility::shouldmodesetsquads()) {
      return level.squaddata[attacker.team][attacker.sessionsquadid].players;
    }

    return teams::getteamdata(attacker.team, "players");
  }
}

function emppulse_apply_player(data, overridetime) {
  data.victim notify(#"emppulse_apply_player");
  data.victim endon(#"emppulse_apply_player");
  emp_debuff::apply_emp_struct(data, 0);
  self setddosjammed(1);
  data.victim thread function_4e8674591123c8d8(data.attacker);
  data.attacker thread function_ba09c24ad8a35c48(data.victim);
  gamescore::trackdebuffassist(data.attacker, data.victim, data.objweapon.basename);

  if(isDefined(data.attacker.perks["specialty_traceback"]) && utility::issharedfuncdefined(#"traceback", #"hash_7140a67203ede013")) {
    data.attacker[[utility::getsharedfunc(#"traceback", #"hash_7140a67203ede013")]](data.victim);
  }

  data.victim function_2193180d128dc4bc(1);
  msg = function_cab2b1bc3693b4f0(data, overridetime);
  data.victim function_2193180d128dc4bc(0);

  if(isDefined(data.victim)) {
    data.victim emp_debuff::remove_emp();

    if(player::isreallyalive(data.attacker)) {
      gamescore::untrackdebuffassist(data.attacker, data.victim, data.objweapon.basename);
    }

    self setddosjammed(0);
  }
}

function function_2193180d128dc4bc(var_a1e3628c9fcf02f8) {
  if(!utility::function_2a082dafe6f4bd5b()) {
    return;
  }

  assert(isDefined(var_a1e3628c9fcf02f8), "<dev string:x24>");

  if(var_a1e3628c9fcf02f8) {
    self visionsetnightforplayer("iw9_mp_nvg_base_color_ddos");
    return;
  }

  self visionsetnightforplayer("iw9_mp_nvg_base_color");
}

function function_cab2b1bc3693b4f0(data, overridetime) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  time = 6;

  if(isDefined(overridetime)) {
    time = overridetime;
  }

  msg = utility::waittill_notify_or_timeout_return("emp_cleared", time);
  return msg;
}

function emppulse_getduration(victim) {
  defaulttime = getdvarfloat(@ "hash_44c4511516eafbbe", 6);

  if(victim vehicle::is_vehicle()) {
    defaulttime = getdvarint(@ "hash_10320e52e3e9ab5c", 0) ? defaulttime : getdvarfloat(@ "hash_820929aec8056e07", 3.5);
  }

  if(!supers_mp::getcurrentsuper().isinuse) {
    return defaulttime;
  }

  return clamp(supers_mp::getcurrentsuper().usepercent * defaulttime, 0, defaulttime);
}

function function_4e8674591123c8d8(jammerent) {
  self endon(#"disconnect");
  self endon(#"hash_b9aa406df4ebc333");

  if(isDefined(self.var_7c7055c704fc70b8)) {
    function_a6f9d4d51436866e();
  }

  self.var_7c7055c704fc70b8 = jammerent;
  thread function_86b06ca575eaff4b(jammerent);
  function_745c1fb8cf6fd41(jammerent);
  function_a6f9d4d51436866e(jammerent);
}

function function_745c1fb8cf6fd41(jammerent) {
  level endon(#"game_ended");
  jammerent endon(#"disconnect");
  self endon(#"disconnect");
  jammerent childthread function_837d5a7ed6c31dd2(self);
  childthread function_936a9c3ccce283f9();
  utility::waittill_any_timeout(6, "empPulse_ownerDeath", "empPulse_victimDeath", "ddos_ended_early");
}

function function_a6f9d4d51436866e(jammerent) {
  self.var_7c7055c704fc70b8 = undefined;
  emp_debuff::clear_emp_scramble();
}

function function_837d5a7ed6c31dd2(victim) {
  self waittill(#"death");
  victim notify(#"empPulse_ownerDeath");
}

function function_936a9c3ccce283f9() {
  self waittill(#"death");
  self notify(#"empPulse_victimDeath");
}

function function_86b06ca575eaff4b(jammerent) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b9aa406df4ebc333");
  jammerent endon(#"death_or_disconnect");
  previousstrength = 0;
  scramblerstrength = 0;

  while(true) {
    scramblerstrength = function_df2fd805a1c99cc8(jammerent);
    var_7c07fabfd38bcdf3 = scramblerstrength != previousstrength;

    if(previousstrength == 0 || var_7c07fabfd38bcdf3) {
      emp_debuff::stop_emp_scramble(previousstrength);
      emp_debuff::play_emp_scramble(scramblerstrength);
      previousstrength = scramblerstrength;
    }

    waitframe();
  }
}

function function_df2fd805a1c99cc8(jammerent) {
  scramblerradius = 500;
  var_bb2d4f1c40bafd12 = scramblerradius * scramblerradius;
  distancechecksq = distance2dsquared(jammerent.origin, self.origin);
  scramblerstrength = 0;

  if(distancechecksq > var_bb2d4f1c40bafd12) {
    scramblerstrength = 0;
  } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.8) {
    scramblerstrength = 1;
  } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.6) {
    scramblerstrength = 2;
  } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.4) {
    scramblerstrength = 3;
  } else if(distancechecksq >= var_bb2d4f1c40bafd12 * 0.2) {
    scramblerstrength = 4;
  } else {
    scramblerstrength = 5;
  }

  return scramblerstrength;
}

function function_605654f2a971d056(fromdeath, attacker) {
  if(isDefined(self.super) && isDefined(self.super.hitcount)) {
    challenges::function_a0936b0e5b4550f3("super_emp_pulse", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.super.hitcount);
    self.super.hitcount = undefined;
  }

  self.var_d63e1c5704eb4fe0 = undefined;
}