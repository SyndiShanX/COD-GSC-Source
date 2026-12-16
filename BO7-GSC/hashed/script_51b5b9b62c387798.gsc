/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51b5b9b62c387798.gsc
**********************************************/

#using script_260830c4068c44eb;
#using script_7540b06028fffa17;
#using script_7980b6b79a1821a0;
#using script_cb233a7d6343014;
#using scripts\common\utility;

#namespace friendly;

function main() {
  if(!isDefined(level.stealth)) {
    stealth_manager::main();
  }

  init_settings();
  self.stealth_groupname = self.script_stealthgroup;
  thread spotted_thread();

  thread debug::debug_friendly();
}

function init_settings() {
  assert(!isDefined(self.stealth), "<dev string:x24>");
  self.stealth = spawnStruct();
  self.stealth.funcs = [];
  utility::ent_flag_init("stealth_enabled");
  utility::ent_flag_set("stealth_enabled");
  utility::ent_flag_init("stealth_in_shadow");
  utility::group_flag_init("stealth_spotted");
  utility::group_add();
  self.stealth_bsmstate = 0;
}

function spotted_thread() {
  self endon(#"death");
  self notify(#"spotted_thread");
  self endon(#"spotted_thread");

  while(true) {
    utility::ent_flag_wait("stealth_enabled");
    utility::group_flag_waitopen("stealth_spotted");

    if(!utility::ent_flag("stealth_enabled")) {
      utility::ent_flag_wait("stealth_enabled");
    }

    thread state_hidden();
    utility::ent_flag_wait("stealth_enabled");
    utility::group_flag_wait("stealth_spotted");

    if(!utility::ent_flag("stealth_enabled")) {
      utility::ent_flag_wait("stealth_enabled");
    }

    thread state_spotted();
  }
}

function state_hidden() {
  thread utility::setbattlechatter(0);
  self.stealth.oldgrenadeammo = self.grenadeammo;
  self.grenadeammo = 0;
  self.forcesidearm = 0;
  self.dontevershoot = 1;
  self.dontattackme = 1;

  if(isDefined(self.stealth.funcs["hidden"])) {
    callbacks::stealth_call_thread("hidden");
  }
}

function state_spotted() {
  assert(!isPlayer(self));
  thread utility::setbattlechatter(1);

  if(isDefined(self.stealth.oldgrenadeammo)) {
    self.grenadeammo = self.stealth.oldgrenadeammo;
  } else {
    self.grenadeammo = 3;
  }

  self.dontevershoot = 0;
  self.dontattackme = 0;
  self pushplayer(0);

  if(isDefined(self.stealth.funcs["spotted"])) {
    callbacks::stealth_call_thread("spotted");
  }
}

function getup_from_prone() {
  self endon(#"death");
}

function visibility_thread() {
  self endon(#"death");
  self endon(#"long_death");

  while(true) {
    utility::ent_flag_wait("stealth_enabled");

    if(!isDefined(self.stealth.ignore_visibility)) {
      self.maxvisibledist = get_detect_range();
    }

    wait 0.05;
  }
}

function get_detect_range() {
  stance = self.currentpose;

  if(stance == "back") {
    stance = "prone";
  }

  if(utility::group_spotted_flag()) {
    detection = "spotted";
  } else {
    detection = "hidden";
  }

  range = getstealthdetectrange(detection, stance);

  if(utility::ent_flag("stealth_in_shadow")) {
    range = max(getstealthdetectrange("hidden", "prone"), range * 0.5);
  }

  return range;
}