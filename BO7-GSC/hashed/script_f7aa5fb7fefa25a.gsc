/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f7aa5fb7fefa25a.gsc
*********************************************/

#using script_2bf5529af94c9a0;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_7b1e082b2533e255;
#using script_d661692006989e6;
#using scripts\common\swim_common;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\entityheadicons;
#using scripts\mp\supers;

#namespace oxygenmask;

function init_oxygenmask() {
  level.var_12f1f03be8f8b4fa = spawnStruct();
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_oxygen_mask");
  level.var_12f1f03be8f8b4fa.holdweapon = bundle.useweapon;

  if(isDefined(level.var_12f1f03be8f8b4fa.holdweapon)) {
    level.var_12f1f03be8f8b4fa.holdweaponname = getweaponbasename(level.var_12f1f03be8f8b4fa.holdweapon);
  } else {
    level.var_12f1f03be8f8b4fa.holdweaponname = "iw9_oxygenmask";
  }

  level.var_12f1f03be8f8b4fa.var_cb7d292f69599e51 = 99;

  if(utility::issharedfuncdefined(#"oxygenmask", #"init")) {
    [[utility::getsharedfunc(#"oxygenmask", #"init")]]();
  }
}

function give_oxygenmask() {
  thread give_oxygenmask_internal();
  return true;
}

function has_oxygenmask() {
  return istrue(self.has_oxygenmask);
}

function oxygenmask_tryshowhint() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"hash_cfc7ef74650c5fbf");
  self endon(#"hash_cfc7ef74650c5fbf");

  if(!isDefined(level.var_12f1f03be8f8b4fa.hintsplayed)) {
    level.var_12f1f03be8f8b4fa.hintsplayed = [];
  }

  hintdata = level.var_12f1f03be8f8b4fa.hintsplayed;
  entnum = self getentitynumber();

  if(!isDefined(hintdata[entnum])) {
    hintdata[entnum] = 0;
  }

  nummsg = getdvarint(@ "hash_cfa01cde7d01c1e2", 1);

  if(nummsg <= hintdata[entnum]) {
    return;
  }

  lower_message::setlowermessageomnvar("rebreather_hint");
  wait 5;
  lower_message::setlowermessageomnvar("clear_lower_msg");
  hintdata[entnum]++;
  level.var_12f1f03be8f8b4fa.hintsplayed = hintdata;
}

function function_49904dd221cb7d6f() {
  if(self.has_oxygenmask) {
    announcement("<dev string:x24>");

    if(soundexists("cp_oxygenmask_hiss")) {
      playsoundatpos(self.origin, "cp_oxygenmask_hiss");
    }

    thread remove_oxygenmask();

    if(isDefined(self.var_2c91f06ac4e87201)) {
      self.var_2c91f06ac4e87201 delete();
    }

    return true;
  }

  return false;
}

function private give_oxygenmask_internal() {
  self endon(#"disconnect");
  self endon(#"game_ended");
  self endon(#"hash_b2b7e61d1c6c6bb9");
  self notify(#"hash_befa990a4537d5e9");
  self endon(#"hash_befa990a4537d5e9");
  currweapon = self getcurrentweapon();

  if(currweapon.basename != "none") {
    if(getdvarint(@ "hash_44f86dd3c04fba8f", 0)) {
      self forceplaygestureviewmodel("ges_visor_down");
    }
  }

  thread oxygenmask_tryshowhint();
  function_5d697a7440144d3b(0);

  if(utility::issharedfuncdefined(#"oxygenmask", #"ongive")) {
    self[[utility::getsharedfunc(#"oxygenmask", #"ongive")]]();
  }

  self.has_oxygenmask = 1;
  self.var_dc47f46a420fe9d5 = undefined;
  thread oxygenmask_handle_death();

  if(utility::issharedfuncdefined(#"oxygenmask", #"hash_121a2714f51209a4")) {
    [[utility::getsharedfunc(#"oxygenmask", #"hash_121a2714f51209a4")]]();
  }

  function_98a2a53ff041554d();
}

function function_98a2a53ff041554d() {
  self endon(#"disconnect");
  self endon(#"game_ended");
  self endon(#"hash_b2b7e61d1c6c6bb9");
  self endon(#"hash_befa990a4537d5e9");

  while(true) {
    wait 0.05;
    can_use = can_use_oxygenmask();
    trying = function_641ed061a0ccfbfc();
    var_4be03bc8cf6affd5 = isDefined(self getcurrentweapon()) && self getcurrentweapon().basename == level.var_12f1f03be8f8b4fa.holdweaponname;
    nonplayerstate = isDefined(self.vehicle) && vehicle_occupancy::get_driver(self.vehicle) == self || utility::isusingremote();

    if(!var_4be03bc8cf6affd5 && !nonplayerstate) {
      thread remove_oxygenmask();
    }

    if(trying && can_use) {
      function_9d3e4336af1805b(1);
      begin_oxygenmask();
      continue;
    }

    if(trying && !can_use) {
      function_9d3e4336af1805b(0);

      if(utility::issharedfuncdefined(#"oxygenmask", #"hash_4ee45bbe0fe3bcff")) {
        self thread[[utility::getsharedfunc(#"oxygenmask", #"hash_4ee45bbe0fe3bcff")]]();
      }

      continue;
    }

    if(can_use && !trying) {
      function_9d3e4336af1805b(1);
      continue;
    }

    function_9d3e4336af1805b(0);
  }
}

function function_c5fe7c2382c44c3b() {
  return give_oxygenmask();
}

function private function_4f00f5937c037283() {}

function private function_9d3e4336af1805b(toggle) {
  if(self.var_247e5edbb84ad6d6 == toggle) {
    return;
  }

  self.var_247e5edbb84ad6d6 = toggle;

  if(toggle) {
    val::reset_all("oxygenmask_canfire");
    return;
  }

  val::set("oxygenmask_canfire", "fire", 0);
}

function private function_5d697a7440144d3b(toggle) {
  if(self.var_12440e8c63caae3c == toggle) {
    return;
  }

  self.var_12440e8c63caae3c = toggle;

  if(toggle) {
    val::reset_all("oxygenmask_canads");
    return;
  }

  val::set("oxygenmask_canads", "ads", 0);
}

function private function_76c5af26aa8345b6(holdweapon) {
  self.oxygenmask_previousweapon = self getcurrentweapon();
  var_855e25783e0be36a = makeweapon(holdweapon);
  inventory_utility::_giveweapon(var_855e25783e0be36a);
  self switchtoweaponimmediate(var_855e25783e0be36a);
}

function private givedeployweapon(deployweaponname) {
  self endon(#"death_or_disconnect");

  if(self isgestureplaying()) {
    self stopgestureviewmodel();
  }

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }

  objweapon = makeweapon(deployweaponname);
  result = weapon_utility::giveandfireoffhandreliable(objweapon);
  return result;
}

function function_3c86081eff52f2e5(state) {
  if(self.oxygenmask_state != state) {
    self.oxygenmask_state = state;
    self notify(#"hash_79ba701f10c67ba7");
  }
}

function function_d9598d689a338a11() {
  if(!isDefined(self.oxygenmask_state)) {
    return "";
  }

  return self.oxygenmask_state;
}

function private oxygenmask_handle_death() {
  self endon(#"disconnect");
  self notify(#"hash_ec95e38dcc9e3365");
  self endon(#"hash_ec95e38dcc9e3365");
  self waittill(#"death");

  if(!self.has_oxygenmask) {
    return;
  }

  thread remove_oxygenmask();
  self waittill(#"spawned_player");
  wait 1;
  give_oxygenmask();
}

function remove_oxygenmask() {
  self notify(#"hash_b2b7e61d1c6c6bb9");
  val::reset_all("oxygenmask");
  val::reset_all("oxygenmask_canfire");
  val::reset_all("oxygenmask_canads");

  if(utility::issharedfuncdefined(#"oxygenmask", #"onremove")) {
    [[utility::getsharedfunc(#"oxygenmask", #"onremove")]]();
  }

  self.has_oxygenmask = undefined;
  self.using_oxygenmask = undefined;
  self.var_12440e8c63caae3c = undefined;
  self.var_247e5edbb84ad6d6 = undefined;
  currweapon = self getcurrentweapon();

  if(currweapon.basename != "none") {
    if(getdvarint(@ "hash_44f86dd3c04fba8f", 0)) {
      self forceplaygestureviewmodel("ges_visor_up");
    }
  }
}

function private function_641ed061a0ccfbfc() {
  if(self attackButtonPressed() || self buttonPressed("MOUSE1") || self.taking_oxygenmask && player_utility::isswimmingunderwater()) {
    return true;
  }

  return false;
}

function private can_use_oxygenmask() {
  if(!player::isreallyalive()) {
    return false;
  }

  if(self.inlaststand) {
    return false;
  }

  if(getdvarint(@ "hash_73621d9d9f54e301", 0)) {
    return true;
  }

  if(!self isswimunderwater()) {
    return false;
  }

  if(self isswimsprinting()) {
    return false;
  }

  if(self israisingweapon()) {
    return false;
  }

  if(!isnullweapon(self getheldoffhand())) {
    return false;
  }

  if(self.using_oxygenmask) {
    return false;
  }

  if(self.var_dc47f46a420fe9d5) {
    return false;
  }

  if(level.var_c29fe0e802e1dbf7) {
    return false;
  }

  if(self.var_3cc4f67abc216963) {
    return false;
  }

  if(isDefined(self.var_690b6d9c6af0eaf5)) {
    usetime = 4000;

    if(gettime() < self.var_690b6d9c6af0eaf5 + usetime) {
      return false;
    }
  }

  return true;
}

function private function_115349679abb7695() {
  return getdvarfloat(@ "hash_c5320528e750d996", 0.75);
}

function private begin_oxygenmask() {
  self endon(#"death");
  self endon(#"oxygenmask_fail");
  function_5d697a7440144d3b(1);

  if(utility::issharedfuncdefined(#"oxygenmask", #"ONUSE")) {
    [[utility::getsharedfunc(#"oxygenmask", #"ONUSE")]]();
  }

  self.using_oxygenmask = 1;
  self.taking_oxygenmask = undefined;
  self.var_690b6d9c6af0eaf5 = gettime();
  self playlocalsound("plr_breath_pain_init");
  thread function_560a22a4e5da7c7f();
  thread function_811e6e959117ab44();
  thread function_4f00f5937c037283();
  self notify(#"hash_dd254884e544564a");
  level notify(#"hash_dd254884e544564a", self);
  returnmsg = utility::waittill_notify_or_timeout_return("weapon_fired", 4);

  if(returnmsg == "weapon_fired") {
    thread function_16e1b53d31dcfba6();
  }

  self notify(#"oxygenmask_fired");
  cleanup_oxygenmask();

  if(utility::issharedfuncdefined(#"oxygenmask", #"onusecomplete")) {
    self[[utility::getsharedfunc(#"oxygenmask", #"onusecomplete")]]();
  }

  if(getdvarint(@ "hash_1280ac8ef0dd0e07", 0)) {
    self waittill(#"hash_24ac312579b091f9");
  }

  while(function_641ed061a0ccfbfc()) {
    wait 0.05;
  }
}

function function_560a22a4e5da7c7f() {
  self endon(#"oxygenmask_fail");
  self endon(#"hash_b2b7e61d1c6c6bb9");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait 3.32;
  thread function_9d3e4336af1805b(0);
}

function cleanup_oxygenmask() {
  self.using_oxygenmask = 0;
  function_5d697a7440144d3b(0);
}

function private function_957e87bcfe05b1f7() {
  self endon(#"death");
  delay = 1;

  if(self.var_dd5e6e8c9b46a45e) {
    delay = 0.1;
  }

  self.var_dd5e6e8c9b46a45e = 1;
  wait delay;
  self stopforcedfire();
}

function private enable_headicon() {
  icon = "hud_icon_equipment_oxygen";
  offset = 16;
  drawwalls = 1;
  toshowto = [];

  if(level.players.size == 1) {
    return;
  }

  for(i = 0; i < level.players.size; i++) {
    if(level.players[i] != self) {
      toshowto[toshowto.size] = level.players[i];
    }
  }

  self.oxygen_headicon = entityheadicons::setheadicon_singleimage(toshowto, icon, offset, 0, 512, 100, 0, 0, drawwalls, undefined, 1);
}

function private disable_headicon() {
  if(isDefined(self.oxygen_headicon)) {
    entityheadicons::setheadicon_deleteicon(self.oxygen_headicon);
    self.oxygen_headicon = undefined;
  }
}

function private debug_allow_shoot_while_ufoing() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_b2b7e61d1c6c6bb9");
  currentstate = 0;

  while(true) {
    if(self isufo() && currentstate == 0) {
      currentstate = 1;
      val::reset_all("debug_allow_shoot_while_ufoing");
    } else if(!self isufo() && currentstate == 1) {
      currentstate = 0;
      val::set("debug_allow_shoot_while_ufoing", "fire", 0);
    }

    wait 0.05;
  }
}

function private function_16e1b53d31dcfba6() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_befa990a4537d5e9");
  refreshamt = getdvarint(@ "hash_dbb8c128e4b02706", level.var_12f1f03be8f8b4fa.var_cb7d292f69599e51);
  swim_common::function_e59f9853946b5d19(refreshamt, &function_115349679abb7695);
}

function private function_811e6e959117ab44() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self startforcedfire();
  utility::waittill_any("oxygenmask_fail", "oxygenmask_fired");
  self stopforcedfire();
}