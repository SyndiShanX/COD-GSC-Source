/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10d84a2959f61ddf.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\entityheadicons;

#namespace sat_sl_nembus;

function autoexec function_ba9cc09594731c0e() {
  nembusweaponname = utility::function_d0cb6b33aff40a94(#"nembus");

  if(!isDefined(nembusweaponname)) {
    return;
  }

  level.nembusweaponname = nembusweaponname;
  level callback::add(#"grenade_fire", &nembus_used);
  level callback::add(#"player_weapon_change", &function_2c7b97aebd27d132);
  level.var_a177b2baa36179c9 = throttle::throttle_initialize("nembus_detonation");
}

function nembus_used(grenadedata) {
  grenade = grenadedata.grenade;

  if(grenade.weapon_name != level.nembusweaponname) {
    return;
  }

  if(!isDefined(self.nembusgrenades)) {
    self.nembusgrenades = [];
  }

  grenade.var_808ece62b3a01215 = 0;
  grenade.var_4f49e9e8607f622e = 0;
  self.nembusgrenades[self.nembusgrenades.size] = grenade;

  if(self.nembusgrenades.size > 4) {
    var_614ccd4a0ccc1b4b = self.nembusgrenades[0];
    self.nembusgrenades[0] = undefined;
    function_cdc669dbc8ea2101(self.nembusgrenades);

    if(!var_614ccd4a0ccc1b4b.var_4f49e9e8607f622e && !var_614ccd4a0ccc1b4b.var_808ece62b3a01215) {
      var_614ccd4a0ccc1b4b thread function_c24b05c041748215();
    }
  }

  grenade.headiconid = grenade entityheadicons::setheadicon_factionimage(0, 5, 1, 10000, 0, 0, 0, 0, undefined, 0, undefined, "icon_small");

  if(level.var_ccae9ce6e34ea885) {
    entityheadicons::function_57b1edf6f2986e84(grenade.headiconid, self.team);
    entityheadicons::setheadicon_addclienttomask(grenade.headiconid, self);
  }

  grenade setCanDamage(1);
  grenade.health = 9999;
  grenade thread function_4d62503f21de901b();
  grenade thread function_4999b5cdb6213c7a();
  grenade thread function_a0b7889caf9a48ad();

  if(!self.nembusused) {
    thread watch_nembus_detonation();
    thread function_10a4b0435dae6e63();
    self.nembusused = 1;
  }

  utility::function_969f9f5596dba07a(grenade, &function_8c62fe50ce0d0541);
}

function private function_2c7b97aebd27d132(params) {
  if(params.weapon.basename == level.nembusweaponname) {
    function_9bfd433507cf0531("nembus_tutorial_equip_has_displayed");
  }
}

function private function_9bfd433507cf0531(key) {
  if(!utility::ent_flag(key)) {
    utility::ent_flag_set(key);

    if(utility::issharedfuncdefined(#"ww_shared", #"show_hud_tutorial_message")) {
      self thread[[utility::getsharedfunc(#"ww_shared", #"show_hud_tutorial_message")]](&"SAT_WEAPON/ZM_SL_NEMBUS_TUTORIAL_MESSAGE", 4);
    }
  }
}

function private watch_nembus_detonation() {
  self endon(#"nembus_cleanup");
  self endon(#"death_or_disconnect");
  self notifyonplayercommand("nembus_detonation", "+speed_throw");

  while(true) {
    self waittill(#"nembus_detonation");

    if(self.currentweapon.basename != level.nembusweaponname) {
      continue;
    }

    if(self.currentweapon hasattachment("sat_mag_extmag_sl_nembus")) {
      activationdelay = 30;
      var_7c700a4f4609375d = 0;
    } else {
      activationdelay = 300;
      var_7c700a4f4609375d = 1;
    }

    self playsoundtoplayer("wpn_sl_nembus_fcg_detonate_plr", self);
    detonatedgrenades = [];
    self.nembusgrenades = function_5713d46873b29625(self.nembusgrenades);

    foreach(grenade in self.nembusgrenades) {
      if(grenade.var_808ece62b3a01215 || grenade.var_4f49e9e8607f622e) {
        continue;
      }

      shoulddetonate = 0;

      if(var_7c700a4f4609375d) {
        if(isDefined(grenade.stucktime) && gettime() >= grenade.stucktime + activationdelay) {
          shoulddetonate = 1;
        }
      } else if(isDefined(grenade.birthtime) && gettime() >= grenade.birthtime + activationdelay) {
        shoulddetonate = 1;
      }

      if(shoulddetonate) {
        detonatedgrenades[detonatedgrenades.size] = grenade;
      }
    }

    foreach(grenade in detonatedgrenades) {
      self.nembusgrenades = arrayremove(self.nembusgrenades, grenade);
      grenade thread function_d4d714c62bee024();
    }

    if(!self.nembusgrenades.size) {
      function_6e93301ecf5cc993();
      return;
    }
  }
}

function private function_4999b5cdb6213c7a() {
  self endon(#"death");
  self endon(#"hash_619b485845417ba4");
  self endon(#"hash_1d7fbf737f3e8a63");
  self waittill(#"missile_stuck");
  self.stucktime = gettime();
}

function private function_10a4b0435dae6e63() {
  self endon(#"nembus_cleanup");
  self waittill(#"death_or_disconnect");

  foreach(grenade in self.nembusgrenades) {
    if(isDefined(grenade)) {
      grenade thread function_c24b05c041748215();
    }
  }

  function_6e93301ecf5cc993();
}

function private function_4d62503f21de901b() {
  self endon(#"hash_619b485845417ba4");
  self endon(#"hash_1d7fbf737f3e8a63");

  while(true) {
    self waittill(#"damage", amount, attacker, direction, point, damage_type, modelname, tagname, partname, idflags, objweapon);

    if(self.owner == attacker && self.weapon_object == objweapon) {
      if(damage_type == "MOD_IMPACT") {
        continue;
      }

      self.var_808ece62b3a01215 = 1;
      function_9d90cb0617580f5c();
      thread function_d4d714c62bee024();
      return;
    }

    thread function_8c62fe50ce0d0541();
  }
}

function private function_a0b7889caf9a48ad() {
  self endon(#"hash_619b485845417ba4");
  self endon(#"hash_1d7fbf737f3e8a63");
  self waittill(#"death");
  function_9d90cb0617580f5c();
}

function private function_d4d714c62bee024() {
  self endon(#"death");
  self notify(#"hash_1d7fbf737f3e8a63");
  self.var_808ece62b3a01215 = 1;
  throttle::throttle_wait_in_queue(level.var_a177b2baa36179c9, self);
  self notify(#"hash_619b485845417ba4");
  self detonate();
}

function private function_8c62fe50ce0d0541() {
  function_9d90cb0617580f5c();
  thread function_c24b05c041748215();
}

function private function_9d90cb0617580f5c() {
  if(isDefined(self.owner.nembusgrenades)) {
    self.owner.nembusgrenades = arrayremove(self.owner.nembusgrenades, self);

    if(!self.owner.nembusgrenades.size) {
      self.owner function_6e93301ecf5cc993();
    }
  }
}

function private function_6e93301ecf5cc993() {
  if(!isDefined(self)) {
    return;
  }

  self.nembusused = undefined;
  self.nembusgrenades = [];
  self notifyonplayercommandremove("nembus_detonation", "+speed_throw");
  self notify(#"nembus_cleanup");
}

function private function_c24b05c041748215() {
  if(!self) {
    return;
  }

  if(self.var_4f49e9e8607f622e) {
    return;
  }

  self.var_4f49e9e8607f622e = 1;
  self notify(#"hash_619b485845417ba4");
  self setscriptablepartstate("destroy", "active", 0);
  wait 0.1;

  if(isDefined(self)) {
    self delete();
  }
}