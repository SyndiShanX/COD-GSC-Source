/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5947021b8fc5d40c.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\gamelogic;
#using scripts\mp\utility\player;
#using scripts\mp\weapons;

#namespace namespace_2083ca87d9ad626;

function autoexec function_5ce30b7540ec6c89() {
  var_2e7ca9cbfd7ebd17 = utility::function_d0cb6b33aff40a94(#"ballisticknife");

  if(!isDefined(var_2e7ca9cbfd7ebd17)) {
    return;
  }

  rootname = weapon::getweaponrootname(var_2e7ca9cbfd7ebd17);
  weapons::function_e143510ea2d98f60(rootname, &function_5753eb14fbd9057a);
  callback::add(#"prematch_cleanup", &function_70343f821c2b90fc);
}

function function_5753eb14fbd9057a(projectile, objweapon) {
  self endon(#"disconnect");
  projectile endon(#"death");
  projectile.var_3b4d937c732cb3c9 = 1;
  projectile waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);

  if(isPlayer(stuckto)) {
    projectile.owner thread gamelogic_mp::threadedsetweaponstatbyname(objweapon, 1, "special_hits");
  }

  if(isDefined(position) && objweapon.var_727203abf46db6d1) {
    foreach(player in level.players) {
      if(player != projectile.owner && player::isinlaststand(player) && distancesquared(player.origin, position) < 6400 && player damageconetrace(position) > 0) {
        projectile.owner utility::callsharedfunc(#"weapon", #"hash_d69e4c0c46754e0e", objweapon, player);
      }
    }
  }

  if(stuckto && stuckto isscriptable() && !isPlayer(stuckto) && !isagent(stuckto) && position) {
    self radiusdamage(position, 2, 5, 5, self, "MOD_IMPACT", objweapon, 1);

    if(projectile islinked()) {
      projectile unlink();
    }
  }

  projectile makepickup();
}

function private function_859f48a905e4b139() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_e50b8c40b03d37fc", ai);

    if(!isDefined(ai)) {
      continue;
    }

    if(isDefined(self.owner)) {
      self.owner playsoundtoplayer(#"hash_19f6d9c85402ec89", self.owner, self);
    }

    foreach(player in getplayersinradius(self.origin, 1500)) {
      if(player != self.owner) {
        player playsoundtoplayer(#"hash_4c64eec87022f8c8", player, self);
      }
    }
  }
}

function private makepickup() {
  self makeunusable();
  trigger = spawn("trigger_radius", self.origin, 0, 50, 100);
  trigger enablelinkTo();
  trigger linkTo(self);
  self.var_8247eff9ecdc0f21 = trigger;
  trigger thread watchgrenadedeath(self);

  if(!isDefined(level.var_6c86233e5bca7570)) {
    level.var_6c86233e5bca7570 = [];
  }

  temparr = [self];
  var_bac8bc7032b57cfe = 0;

  foreach(var_7415c57d9c20a4a3 in level.var_6c86233e5bca7570) {
    if(isDefined(var_7415c57d9c20a4a3)) {
      if(var_7415c57d9c20a4a3.owner == self.owner) {
        var_bac8bc7032b57cfe++;
      }

      if(temparr.size >= 12 || var_bac8bc7032b57cfe >= 12) {
        var_7415c57d9c20a4a3 function_9d8f65a089e1b61();
        continue;
      }

      temparr[temparr.size] = var_7415c57d9c20a4a3;
    }
  }

  level.var_6c86233e5bca7570 = temparr;
  self hudoutlineenableforclient(self.owner, "outlinefill_friendly_hvt");
  thread watchpickup();
  thread function_ed4a74b58a9de900();
  utility::function_969f9f5596dba07a(self, &function_9d8f65a089e1b61);
}

function private function_70343f821c2b90fc(params) {
  if(!isDefined(level.var_6c86233e5bca7570)) {
    return;
  }

  foreach(var_7415c57d9c20a4a3 in level.var_6c86233e5bca7570) {
    if(isDefined(var_7415c57d9c20a4a3)) {
      var_7415c57d9c20a4a3 function_9d8f65a089e1b61();
    }
  }

  level.var_6c86233e5bca7570 = [];
}

function private watchplayerdeath() {
  self endon(#"death");
  self.owner waittill(#"death");
  function_9d8f65a089e1b61();
}

function private watchpickup() {
  self endon(#"death");

  while(true) {
    self.var_8247eff9ecdc0f21 waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(player != self.owner) {
      continue;
    }

    if(!player hasweapon(self.weapon_object)) {
      continue;
    }

    player_eye_pos = player getEye();

    if(player_eye_pos[2] >= self.origin[2]) {
      offset = (0, 0, 10);
    } else {
      offset = (0, 0, -6);
    }

    trace = trace::ray_trace(player_eye_pos, self.origin + offset, self, undefined, 1);

    if(trace["hittype"] != "hittype_entity") {
      if(trace["hittype"] != "hittype_none") {
        continue;
      }
    }

    if(player function_32f8765cbd65a026(self.weapon_object)) {
      if(!level.damagefeedbacknosound) {
        self setscriptablepartstate("onPickup", "active", 0);
      }

      waitframe();
      function_9d8f65a089e1b61();
    }
  }
}

function private function_32f8765cbd65a026(weapon) {
  stockammo = self getweaponammostock(weapon);
  var_482e9999b75ed3d8 = istrue(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_z_mod", #"z_mod_pack_mule"));
  maxammo = utility::get_max_stock_ammo(weapon, var_482e9999b75ed3d8);

  if(stockammo < maxammo) {
    self setweaponammostock(weapon, stockammo + 1);
    thread function_cec60ff7c3125975();
    return true;
  }

  return false;
}

function private function_cec60ff7c3125975() {
  self endon(#"disconnect");
  damagefeedback::hudicontype("throwingknife");
  waitframe();
  self setclientomnvar("damage_feedback_other", "standard");
}

function private function_ed4a74b58a9de900() {
  self endon(#"death");
  wait 20;
  function_9d8f65a089e1b61();
}

function function_9d8f65a089e1b61() {
  if(self.var_8247eff9ecdc0f21) {
    self.var_8247eff9ecdc0f21 delete();
  }

  if(self) {
    self delete();
  }
}

function private watchgrenadedeath(grenade) {
  self endon(#"death");
  grenade waittill(#"death");
  self delete();
}