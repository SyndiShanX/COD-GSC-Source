/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b86b7ae0a3ab923.gsc
**********************************************/

#using script_260830c4068c44eb;

#namespace corpse;

function corpse_init_entity() {
  assert(isDefined(self.stealth));
  self.stealth.corpse = spawnStruct();
}

function corpse_init_level() {
  if(isDefined(level.stealth) && isDefined(level.stealth.corpse)) {
    return;
  }

  level.stealth.corpse = spawnStruct();
  level.stealth.corpse.reset_time = 30;
  level utility::set_stealth_func("saw_corpse", &corpse_seen);
  level utility::set_stealth_func("found_corpse", &corpse_found);
  set_corpse_ranges_default();
}

function set_corpse_ranges_default() {
  array["sight_dist"] = 768;
  array["detect_dist"] = 256;
  array["found_dist"] = 32;
  set_corpse_ranges(array);
}

function set_corpse_ranges(array) {
  array = arraycopy(array);

  if(!isDefined(array["shadow_dist"])) {
    array["shadow_dist"] = array["found_dist"];
  }

  setstealthcorpsedistances(array);
}

function set_corpse_ignore() {
  assert(isent(self));
  setcorpseignored(self, 1);
}

function corpse_check_shadow(origin) {
  if(!isDefined(self.in_shadow_origin) || distancesquared(self.in_shadow_origin, origin) > 1) {
    self.in_shadow = undefined;

    if(isDefined(level.trigger_stealth_shadow)) {
      foreach(trigger in level.trigger_stealth_shadow) {
        if(isDefined(trigger) && ispointinvolume(origin, trigger)) {
          self.in_shadow = 1;
          break;
        }
      }
    }

    self.in_shadow_origin = origin;
  }

  return istrue(self.in_shadow);
}

function corpse_found(event) {
  self notify(#"corpse_found");
  self endon(#"corpse_found");
  self endon(#"death");

  if(isDefined(level.battlechatter)) {
    addbattlechatternotify(self, undefined, "corpse_found");
  }

  corpse = event.entity;
  corpseorigin = getcorpseorigin(corpse);

  if(isDefined(self.var_12d5685d122fc3d4) && self.var_12d5685d122fc3d4 != corpse) {
    setcorpseseen(self.var_12d5685d122fc3d4, 0);
  }

  self.var_12d5685d122fc3d4 = corpse;

  if(!isDefined(self.var_bfe4af4a56df4654) || self.var_bfe4af4a56df4654 == "small") {
    self.bexaminerequested = 1;
  }

  corpse setcorpseforceremovetimer(level.stealth.corpse.reset_time);
}

function corpse_seen(event) {
  if(isDefined(level.battlechatter)) {
    addbattlechatternotify(self, undefined, "corpse_seen");
  }

  corpse = event.entity;
  corpseorigin = getcorpseorigin(corpse);
  self.stealth.corpse.origin = corpseorigin;

  if(!isDefined(self.var_bfe4af4a56df4654) || self.var_bfe4af4a56df4654 == "small") {
    self.bexaminerequested = 1;
  }

  self notify(#"corpse_seen_claim");

  if(isDefined(self.var_12d5685d122fc3d4) && self.var_12d5685d122fc3d4 != corpse) {
    setcorpseseen(self.var_12d5685d122fc3d4, 0);
  }

  setcorpseseen(corpse, 1);
  self.var_12d5685d122fc3d4 = corpse;
}