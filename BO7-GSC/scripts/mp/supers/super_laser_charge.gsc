/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\super_laser_charge.gsc
****************************************************/

#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\equipment\temp_v;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\perks\perkpackage;
#using scripts\mp\supers;
#using scripts\mp\utility\debug_utility;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace super_laser_charge;

function autoexec main() {
  superlasercharge_init();
}

function superlasercharge_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_laser_charge", undefined, undefined, &function_d1d7ceb39ff6fc5, &function_c51b1308df24f809, undefined, undefined, undefined);
  val::group_register("laserRaise", ["allow_jump", "mantle", "melee", "usability", "killstreaks", "supers", "gesture", "allow_movement", "offhand_weapons", "crouch", "prone", "sprint", "execution_attack", "execution_victim"]);
  val::group_register("laserFire", ["allow_jump", "mantle", "melee", "usability", "killstreaks", "supers", "gesture", "weapon_switch", "allow_movement", "offhand_weapons", "crouch", "prone", "sprint", "execution_attack", "execution_victim"]);
  val::group_register("laserDrop", ["allow_jump", "mantle", "melee", "usability", "killstreaks", "supers", "gesture", "allow_movement", "offhand_weapons", "crouch", "prone", "sprint", "execution_attack", "execution_victim"]);
  utility::registersharedfunc("super_laser_charge", #"hash_9806ff2680e116e9", &function_29a006412329f579);
}

function function_d1d7ceb39ff6fc5() {
  result = function_29a006412329f579(undefined);

  if(!result) {
    return false;
  }

  return true;
}

function private function_29a006412329f579(killstreakbundle) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(self isswimming()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("SUPER_MP/SUPER_CANNOT_USE_SWIM");
    }

    return false;
  }

  if(!self isonground()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("SUPER_MP/SUPER_CANNOT_USE_AIR");
    }

    return false;
  }

  if(vehicle::is_in_vehicle(1)) {
    return false;
  }

  cannotstand = self getstanceblocked("stand");

  if(cannotstand) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("SUPER_MP/SUPER_CANNOT_USE_SPACE");
    }

    return false;
  }

  starttrace = self.origin + (0, 0, 5);
  endtrace = starttrace + (0, 0, 80);
  contentoverride = trace::create_contents(0, 0, 1, 1, 0, 1, 0, 0, 1, 0, 0);
  heighttrace = trace::ray_trace(starttrace, endtrace, self, contentoverride);

  if(isDefined(heighttrace)) {
    if(heighttrace["hittype"] != "hittype_none" || !trace::sphere_trace_passed(endtrace, endtrace, 15, self, contentoverride)) {
      level thread debug_utility::drawline(starttrace, endtrace, 10, (1, 0, 0));
      level thread debug_utility::drawsphere(endtrace, 20, 10, (1, 0, 0));
      level thread debug_utility::drawsphere(heighttrace["<dev string:x24>"], 5, 10, (1, 1, 0));

      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"super_mp/super_cannot_use_space");
      }

      return false;
    }
  }

  if(isbrgamemode()) {
    self setclientomnvar("ui_br_inventory_disabled", 1);
  }

  currentstance = self getstance();

  if(currentstance != "stand") {
    self setstance("stand");
  }

  laststancechange = self.laststancechangetime ?? 0;

  if(isDefined(laststancechange)) {
    stancetimediff = (gettime() - laststancechange) / 1000;
    remainingwait = 0;

    if(stancetimediff < 0.8) {
      remainingwait = 0.8 - stancetimediff;
    }

    if(remainingwait > 0) {
      wait remainingwait;
    }
  }

  val::group_set("laserRaise", 0);

  if(!isDefined(killstreakbundle)) {
    self setclientomnvar("ui_field_upgrade_use", 0);
  }

  perk::giveperk("specialty_super_protection");
  deployweapon = isDefined(killstreakbundle) && isDefined(killstreakbundle.var_834ff8e7d9def831) ? killstreakbundle.var_834ff8e7d9def831 : "super_laser_charge_mp";
  objweapon = makeweapon(deployweapon, ["lasercustom_super_laser"]);
  inventory_utility::_giveweapon(objweapon);
  thread function_a4c7b4121549b576();
  self setscriptablepartstate("superpowers", "laser_charge", 0);
  deploysuccess = inventory_utility::domonitoredweaponswitch(objweapon, 1, 1);

  if(!deploysuccess) {
    self setscriptablepartstate("superpowers", "off", 0);
    perk::removeperk("specialty_super_protection");
    val::group_reset("laserRaise");
    thread inventory_utility::getridofweapon(objweapon, 1);

    if(isbrgamemode()) {
      self setclientomnvar("ui_br_inventory_disabled", 0);
    }

    return false;
  }

  superlasercharge_fire(objweapon, killstreakbundle);
  return true;
}

function private function_a4c7b4121549b576() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  oldsuit = self.suit;
  newsuit = "iw9_laser_eye_mp";
  player::_setsuit(newsuit);
  self waittill(#"hash_ce2ba60d941e8ae");
  player::_setsuit(oldsuit);
}

function private superlasercharge_fire(laserweapon, killstreakbundle) {
  if(!isDefined(killstreakbundle)) {
    self.super.isactive = 1;
  }

  perk::giveperk("specialty_third_person");
  function_fcf9f949070ed4c0();
  thread superlasercharge_watchforgameended(killstreakbundle);
  impactent = spawn("script_model", self gettagorigin("tag_eye"));
  impactent setModel("super_laser_charge_impact");
  impactent dontinterpolate();
  thread function_2ef235a6117cfb2f(laserweapon, impactent, killstreakbundle);
  thread superlasercharge_handleimpact(impactent);
}

function private function_2ef235a6117cfb2f(laserweapon, impactent, killstreakbundle) {
  self endon(#"disconnect");
  val::group_reset("laserRaise");
  val::group_set("laserFire", 0);
  thread function_b11aa72008e26312(impactent, killstreakbundle);
  thread function_870765e019c1ae10();
  shouldfinish = 0;
  var_54d33954a6007f15 = 0;
  startedfiring = 0;
  shouldrefund = 0;
  maxclipammo = weaponclipsize(laserweapon);

  while(!self.var_b748c9ef4aa807b0) {
    currentweapon = self getcurrentweapon();
    currentammo = self getweaponammoclip(laserweapon);

    if(currentweapon == laserweapon) {
      if(!startedfiring) {
        startedfiring = 1;
        self notify(#"hash_630d122add6ef62d");
      }
    }

    if(!function_65d78081f4aa0e93(currentweapon, laserweapon)) {
      var_54d33954a6007f15 = 1;

      if(!player::isreallyalive(self) || player::isinlaststand(self)) {
        shouldfinish = 1;
      }

      if(startedfiring) {
        dontclear = 0;
      } else {
        shouldrefund = 1;
      }

      break;
    }

    if(currentammo <= 10) {
      break;
    }

    waitframe();
  }

  self notify(#"superLaserCharge_stop_fire");

  if(var_54d33954a6007f15 || self.var_b748c9ef4aa807b0) {
    val::group_reset("laserFire");
    thread inventory_utility::getridofweapon(laserweapon, 1);
    self notify(#"hash_ce2ba60d941e8ae");
    perk::removeperk("specialty_third_person");
    perk::removeperk("specialty_super_protection");

    if(self.var_b748c9ef4aa807b0) {
      self.var_b748c9ef4aa807b0 = undefined;
      self stopforcedfire();
    }
  } else {
    val::group_reset("laserFire");
    val::group_set("laserDrop", 0);
    thread inventory_utility::getridofweapon(laserweapon);
    wait 1;
    self notify(#"hash_ce2ba60d941e8ae");
    perk::removeperk("specialty_third_person");
    perk::removeperk("specialty_super_protection");
    val::group_reset("laserDrop");
  }

  if(isbrgamemode()) {
    self setclientomnvar("ui_br_inventory_disabled", 0);
  }

  temp_v::function_6fde086c9d1330d9(shouldfinish, 0, undefined, isDefined(killstreakbundle));

  if(shouldrefund) {
    function_3815644fb2cdd141(killstreakbundle);
    return;
  }

  if(isDefined(killstreakbundle)) {
    self notify(#"hash_6cccf8d969a989ec");
  }
}

function private function_870765e019c1ae10() {
  self endon(#"disconnect");
  self endon(#"hash_630d122add6ef62d");
  self endon(#"superLaserCharge_stop_fire");
  wait 2;
  self.var_b748c9ef4aa807b0 = 1;
}

function private function_65d78081f4aa0e93(currentweapon, laserweapon) {
  hasgameended = istrue(level.gameended);
  var_564eb1ae6cb2df41 = currentweapon == laserweapon;
  return player::isreallyalive(self) && self isonground() && var_564eb1ae6cb2df41 && !player::isinlaststand(self) && !self isswimming() && !self isonladder() && !hasgameended;
}

function private function_fcf9f949070ed4c0() {
  traceoffset = 50;
  starttrace = self gettagorigin("j_spineupper");
  righttraceend = starttrace + anglestoright(self.angles) * traceoffset;
  var_57f0e8a41c6a5a08 = trace::ray_trace(starttrace, righttraceend, self, trace::create_default_contents(1));

  if(isDefined(var_57f0e8a41c6a5a08) && var_57f0e8a41c6a5a08["hittype"] != "hittype_none") {
    level thread debug_utility::drawline(starttrace, righttraceend, 10, (1, 0, 0));
    level thread debug_utility::drawsphere(var_57f0e8a41c6a5a08["<dev string:x24>"], 5, 10, (1, 0, 0));
  }

  lefttraceend = starttrace - anglestoright(self.angles) * traceoffset;
  var_67759f8b7ddbd499 = trace::ray_trace(starttrace, lefttraceend, self, trace::create_default_contents(1));

  if(isDefined(var_67759f8b7ddbd499) && var_67759f8b7ddbd499["hittype"] != "hittype_none") {
    level thread debug_utility::drawline(starttrace, lefttraceend, 10, (0, 1, 0));
    level thread debug_utility::drawsphere(var_67759f8b7ddbd499["<dev string:x24>"], 5, 10, (0, 1, 0));
  }
}

function private function_b11aa72008e26312(impactent, killstreakbundle) {
  self endon(#"disconnect");

  thread function_57a36da2a1d4feed();

  self startforcedfire();
  self playsoundtoplayer("weap_lasereyes_levitate", self);
  self playSound("weap_lasereyes_levitate_npc", self, self);
  raiseresult = utility::waittill_any_timeout(1.5, "superLaserCharge_stop_fire");

  if(raiseresult != "timeout") {
    self stopforcedfire();
    return;
  }

  if(!isDefined(killstreakbundle)) {
    thread supers_mp::updateusetimedecay();
  }

  self playsoundtoplayer("weap_laser_fire_start", self);
  self playSound("weap_laser_fire_start_npc", self, self);
  self waittill(#"superLaserCharge_stop_fire");
  self playsoundtoplayer("weap_laser_fire_stop", self);
  self playSound("weap_laser_fire_stop_npc", self, self);
  self stopforcedfire();

  if(isDefined(impactent)) {
    impactent delete();
  }
}

function superlasercharge_handleimpact(impactent) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(isDefined(impactent)) {
    var_a77c8f7af459c087 = player_utility::getplayerlookatpos(self);

    if(isDefined(var_a77c8f7af459c087)) {
      impactent.origin = var_a77c8f7af459c087;
    }

    wait 0.05;
  }
}

function function_c51b1308df24f809(fromdeath) {
  self.super.isactive = 0;

  if(utility::issharedfuncdefined(#"br", #"superslotcleanup")) {
    self[[utility::getsharedfunc(#"br", #"superslotcleanup")]]();
  }

  return false;
}

function superlasercharge_onkill() {
  if(game_utility::getgametype() != "infect") {
    supers_mp::combatrecordsuperkill("super_laser_charge");
    self.var_27577444079baae2++;
    var_3342c97ab2fbac3d = supers_mp::getcombatrecordsupermisc("super_laser_charge");

    if(self.var_27577444079baae2 > var_3342c97ab2fbac3d) {
      increment = self.var_27577444079baae2 - var_3342c97ab2fbac3d;
      supers_mp::combatrecordsupermisc("super_laser_charge", increment);
    }
  }
}

function private superlasercharge_watchforgameended(killstreakbundle) {
  self endon(#"death_or_disconnect");
  self endon(#"super_use_finished");
  self notify(#"superlasercharge_watchforgameended");
  self endon(#"superlasercharge_watchforgameended");
  level utility::waittill_any("game_ended", "prematch_cleanup");

  if(!isDefined(killstreakbundle)) {
    thread supers_mp::superusefinished();
  }
}

function private function_3815644fb2cdd141(killstreakbundle) {
  if(isDefined(killstreakbundle)) {
    self notify(#"hash_48bff0f90ffdfdd2");
    return;
  }

  if(isbrgamemode()) {
    br_pickups::_givebrsuper("equip_laser_charge", "super_laser_charge", 1);
    return;
  }

  perkpackage::perkpackage_giveimmediate("super_laser_charge");
}

function private function_57a36da2a1d4feed() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ce2ba60d941e8ae");
  level endon(#"game_ended");
}

# /