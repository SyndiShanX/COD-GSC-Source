/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment_interact.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment;

#namespace equipment_interact;

function equipmentinteract_init() {
  level.destroyableequipment = [];
  level.useobjs = [];
  utility::registersharedfunc(#"equipment", #"hash_b0dcaa437d101b9f", &deployhacktablet);
  utility::registersharedfunc(#"equipment", #"hash_de4a7a4f81d8dfb4", &function_118d674a5c947537);
  scriptable::scriptable_addusedcallbackbypart("hack_usable", &equipmentscriptableused);
  level callback::add(#"hash_39a9a72113bceee6", &function_9dd37d22184cd039);
  level callback::add(#"player_connect", &on_player_connect);
  thread function_2e6f6c899a7de48c();
}

function equipmentscriptableused(instance, part, state, player, bautouse, usestring) {
  assert(part == "<dev string:x24>");
  equipmentuse(instance.entity, player);
}

function equipmentuse(instance, player) {
  equipment = instance;
  equipment.isbeingused = 1;

  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(player.var_7afda1fa7c32fa57)) {
    assert("<dev string:x30>");
    return;
  }

  player.iscapturingcrate = 0;
  player.ishacking = 1;
  streakinfo = player killstreak_utility::createstreakinfo("", player);
  streakinfo.interactstate = 0;
  player thread deployhacktablet(function_ca921a139af9fcc(equipment), equipment, streakinfo);
}

function function_118d674a5c947537() {
  object = self;
  var_e17ed604686cfef6 = object.isbeingused || level.gameended;

  foreach(player in level.players) {
    if(player.var_20a1ce1b710b99d8 && distancesquared(object.origin, player.origin) < squared(player.var_20a1ce1b710b99d8)) {
      if(var_e17ed604686cfef6 || !player_utility::playersareenemies(player, object.owner) || !isDefined(player.perks["specialty_hack"]) || player emp_debuff::is_empd() || player namespace_9d8e359c3b1041e5::isjuggernautsharedfunc()) {
        object disablescriptableplayeruse(player);
        continue;
      }

      object enablescriptableplayeruse(player);
    }
  }
}

function private function_2e6f6c899a7de48c() {
  level endon(#"game_ended");
  var_800ec7f2af0f5cb = 1000;
  frameduration = level.frameduration;
  var_508d69692d3b2918 = floor(var_800ec7f2af0f5cb / frameduration);

  while(true) {
    objects = level.useobjs;
    var_4bedf0a8167e4989 = ceil(objects.size / var_508d69692d3b2918);
    var_bc08d5aeb3279bf5 = 0;
    framesprocessed = 0;

    foreach(object in objects) {
      if(isDefined(object)) {
        assert(object isscriptable(), "<dev string:xb4>");
        object function_118d674a5c947537();
        var_bc08d5aeb3279bf5++;

        if(var_bc08d5aeb3279bf5 >= var_4bedf0a8167e4989) {
          var_bc08d5aeb3279bf5 = 0;
          framesprocessed++;
          waitframe();
        }
      }
    }

    waittime = max(0, var_800ec7f2af0f5cb - framesprocessed * frameduration) / 1000;
    wait waittime;
  }
}

function remoteinteractsetup(var_bc3be370eac48043, allowdefuse, allowhack) {
  if(allowhack) {
    thread _hacksetup(var_bc3be370eac48043);
  }
}

function _hacksetup(remotedefusecallback) {
  if(level.perkbundles["specialty_gearhead"].var_75c23be56964e043) {
    return;
  }

  level.useobjs[self getentitynumber()] = self;
  assert(self isscriptable(), "<dev string:xfa>");
  self setscriptablepartstate("hack_usable", "on");

  foreach(player in level.players) {
    self disablescriptablepartplayeruse("hack_usable", player);
  }
}

function _processusethink(equipment) {
  level endon(#"game_ended");

  if(isDefined(equipment)) {
    equipment endon(#"death");
    equipment endon(#"hash_a849f29c25ca6c9c");
  }

  self endon(#"death_or_disconnect");
  self endon(#"emp_started");
  self endon(#"hash_3e03a37aa1e7bc3f");
  interactduration = (getdvarfloat(@ "perk_hack_equipment_time", 3) - getdvarfloat(@ "perk_hack_equipment_success_time", 0.5)) * 1000;
  var_7de431099925489a = gettime() + (equipment.var_43b04a5d0aa434aa ?? interactduration);

  while(var_7de431099925489a > gettime()) {
    if(!self useButtonPressed()) {
      return false;
    }

    waitframe();
  }

  return true;
}

function _startusethink(equipment, streakinfo) {
  if(isDefined(equipment)) {
    equipment.isbeingused = 1;
  }

  self.iscapturingcrate = 1;
  self.ishacking = 1;
  streakinfo.interactstate = 0;
  self notify(#"hash_ce949bf02e8fe3dd");
  result = istrue(_processusethink(equipment));

  if(result) {
    streakinfo.interactstate = 2;
  } else {
    self notify(#"interact_cancelled");
  }

  self notify(#"interact_finished");

  if(isDefined(equipment)) {
    equipment.isbeingused = 0;
  }

  if(isDefined(self)) {
    self.iscapturingcrate = 0;
    self.ishacking = undefined;

    if(!result) {
      return;
    }

    if(isDefined(equipment)) {
      equipment equipment_mp::hackequipment(self);
    }
  }
}

function function_ca921a139af9fcc(equipment) {
  index = -1;

  if(isDefined(equipment.equipmentref)) {
    equipmentinfo = equipment_mp::getequipmenttableinfo(equipment.equipmentref);

    if(isDefined(equipmentinfo)) {
      index = equipmentinfo.id;
    }
  } else if(isDefined(equipment.streakinfo)) {
    index = killstreak_utility::getkillstreakindex(equipment.streakinfo.streakname);
  }

  assert(index != -1, "<dev string:x13d>");
  return index;
}

function deployhacktablet(index, equipment, streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  weaponobj = makeweapon(self.var_7afda1fa7c32fa57);
  childthread function_e0170999677c381c(equipment);
  thread function_b3051fbfb2e26ba(index);
  self playlocalsound("iw9_ks_tablet_foly_raise_plr");
  switchresult = killstreakdeploy::switchtodeployweapon(weaponobj, streakinfo, &_waituntilinteractfinished, &_ontabletgiven, undefined, undefined, &_ontabletputaway);

  if(switchresult) {
    thread _startusethink(equipment, streakinfo);
    return;
  }

  self notify(#"interact_cancelled");

  if(isDefined(equipment)) {
    equipment.isbeingused = 0;
  }
}

function function_d5794740325fbfd4() {
  level.useobjs[self getentitynumber()] = undefined;
  assert(self isscriptable(), "<dev string:x157>");
  self setscriptablepartstate("hack_usable", "off");
}

function function_2e1b95de8d0440b9() {
  level.destroyableequipment[self getentitynumber()] = undefined;
  self makeunusable();
  self notify(#"hash_5684470fa67bd062");
}

function function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, equipmentteam, var_a3b9646adc323c10) {
  self endon(#"death");
  level endon(#"game_ended");
  self.owner endon(#"disconnect");

  if(!var_a3b9646adc323c10) {
    var_167fdb444304f531 = 0;

    foreach(teamname in level.teamnamelist) {
      if(equipmentteam == teamname) {
        var_167fdb444304f531 = 1;
        break;
      }
    }

    assert(var_167fdb444304f531, "<dev string:x19d>" + equipmentteam);
  }

  level.destroyableequipment[self getentitynumber()] = self;
  duration = int(utility::function_4b74c15943231980(var_aacb78da5016573c));
  self makeusable();
  self setusepriority(-1);
  self enablemissilehint(1);
  self setCursorHint("HINT_NOICON");
  self setHintString(hintstring);
  self setuserange(destroyrange);
  self sethintdisplayrange(destroyrange);
  self sethintdisplayfov(360);
  self setusefov(360);
  self setuseholdduration(duration);
  self sethinttag("tag_use");

  if(!self.isdestroyed) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(!player_utility::isfriendly(equipmentteam, player) && !isDefined(player.perks["specialty_hack"])) {
        self enableplayeruse(player);
        continue;
      }

      self disableplayeruse(player);
    }
  }

  childthread function_7f060835e49221a9(equipmentteam);

  while(true) {
    self waittill(#"trigger", attacker);

    if(!player_utility::isfriendly(equipmentteam, attacker)) {
      break;
    }
  }

  function_2e1b95de8d0440b9();
  self dodamage(10000, self.origin, attacker, undefined, "MOD_UNKNOWN");
}

function private function_7f060835e49221a9(equipmentteam) {
  self notify(#"hash_58b1382b28afe159");
  self endon(#"hash_58b1382b28afe159");
  self endon(#"hash_5684470fa67bd062");

  while(true) {
    level waittill(#"player_joined_team", player);

    if(self) {
      if(!player.team || player.team == "spectator" || player.team == "codcaster") {
        self disableplayeruse(player);
        continue;
      }

      if(!player_utility::isfriendly(equipmentteam, player) && !isDefined(player.perks["specialty_hack"])) {
        self enableplayeruse(player);
        continue;
      }

      self disableplayeruse(player);
    }
  }
}

function function_9dd37d22184cd039(params) {
  level thread function_396fa12954806da9();

  if(params.var_73170ac9d3839351) {
    return;
  }

  foreach(equipment in level.destroyableequipment) {
    if(isDefined(equipment)) {
      equipment disableplayeruse(self);
    }
  }
}

function function_396fa12954806da9() {
  self notify(#"hash_48be8b88db594dfa");
  self endon(#"hash_48be8b88db594dfa");
  wait 0.5;
  level.destroyableequipment = function_5713d46873b29625(level.destroyableequipment);
}

function function_e0170999677c381c(equipment) {
  self endon(#"interact_cancelled");
  self endon(#"interact_finished");

  if(!equipment) {
    return;
  }

  equipment utility::waittill_any("death", "makeExplosiveUnusable");
  self notify(#"cancel_all_killstreak_deployments");
}

function function_b3051fbfb2e26ba(hackindex) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self setclientomnvar("ui_hack_index", hackindex);
  self playlocalsound("iw9_spotter_perk_tablet_ui");
  _updatehackprogressomnvar();
  self stoplocalsound("iw9_spotter_perk_tablet_ui");
  self setclientomnvar("ui_hack_progress", 0);
  wait 0.1;
  self setclientomnvar("ui_hack_index", 0);
}

function _updatehackprogressomnvar() {
  self endon(#"interact_cancelled");
  self waittill(#"hash_ce949bf02e8fe3dd");
  var_2127bdd64fad8f2b = 1000;
  var_d5331451e2d51b11 = 500;
  var_ff9cb466d1d7bcb9 = getdvarfloat(@ "perk_hack_equipment_time", 3) * 1000;
  successduration = getdvarfloat(@ "perk_hack_equipment_success_time", 0.5) * 1000;
  barduration = var_ff9cb466d1d7bcb9 - var_2127bdd64fad8f2b - successduration;
  var_7de431099925489a = gettime() + var_ff9cb466d1d7bcb9 + var_d5331451e2d51b11;
  var_16eda8c42a8ba276 = gettime() + var_2127bdd64fad8f2b;

  while(true) {
    barprogress = (gettime() - var_16eda8c42a8ba276) / barduration;
    barprogress = clamp(barprogress, 0, 1);
    self setclientomnvar("ui_hack_progress", barprogress);
    wait 0.05;

    if(gettime() > var_7de431099925489a) {
      break;
    }
  }
}

function _ontabletgiven(streakinfo, switchresult) {
  _toggletabletallows(1);
  thread _cleanuptabletallows();
  return true;
}

function _cancelputawayonuseend(streakinfo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  streakinfo endon(#"hash_98ad369312642743");

  while(true) {
    if(!self useButtonPressed()) {
      break;
    }

    waitframe();
  }

  self notify(#"cancel_all_killstreak_deployments");
}

function _ontabletputaway(streakinfo) {
  self notify(#"tabletPutAway");
}

function _waituntilinteractfinished(streakinfo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"interact_cancelled");

  if(streakinfo.interactstate != 0) {
    return;
  }

  self waittill(#"interact_finished");

  if(streakinfo.interactstate == 2) {
    successtime = getdvarfloat(@ "perk_hack_equipment_success_time", 0.5);
    wait successtime;
  }
}

function _cleanuptabletallows() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::waittill_any("death", "tabletPutAway", "interact_cancelled");
  _toggletabletallows(0);
}

function _toggletabletallows(var_69288d68276170de) {
  force = var_69288d68276170de ? undefined : 1;
  player::_freezelookcontrols(var_69288d68276170de, force);

  if(isalive(self)) {
    if(var_69288d68276170de) {
      val::set("tablet", "allow_movement", 0);
      val::set("tablet", "allow_jump", 0);
      val::set("tablet", "usability", 0);
      val::set("tablet", "melee", 0);
      val::set("tablet", "offhand_weapons", 0);
      return;
    }

    val::reset_all("tablet");
  }
}

function private on_player_connect(params) {
  foreach(useobj in level.useobjs) {
    useobj disablescriptableplayeruse(self);
  }
}