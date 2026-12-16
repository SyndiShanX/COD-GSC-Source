/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_loom\zombie_loom_web.gsc
*********************************************************************/

#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_c6084db90b8ef4fd;

function function_a1e961123aed1e16() {
  function_b200a1f3cdd6ea9();

  if(!val::is_registered("webbed")) {
    val::register("webbed", 0, 1, "$self");
  }

  if(!val::is_registered("recently_webbed")) {
    val::register("recently_webbed", 0, 1, "$self");
  }

  level function_ad17c486899ccb99();
}

function function_af4a916af25428d0() {
  self.var_697845a75531a531 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_697845a75531a531;
  self.var_77b43222d017d38a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_77b43222d017d38a;
  self.var_ef3477be63009176 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ef3477be63009176;
  self.var_ad4d2bf5a002f6b0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ad4d2bf5a002f6b0;
  self.var_a50a053bdb31b613 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a50a053bdb31b613;
  self.var_c3fd9516649eb3e = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c3fd9516649eb3e;
  callback::add("on_web_projectile_impact_player", &function_36f8b5a17be7df65);
  callback::add("on_web_projectile_impact_ai", &function_c63c7433964523fe);
  callback::add("on_web_projectile_impact_world", &function_32226b1894de37b4);
}

function function_15c14c3d0d22aac2(ent) {
  return ent val::get("webbed") ?? 0;
}

function private function_36f8b5a17be7df65(params) {
  function_1ea17e59d3264519(params.player);
}

function private function_c63c7433964523fe(params) {
  function_1ea17e59d3264519(params.ai);
}

function private function_32226b1894de37b4(params) {
  thread function_81d9b77dff26b441(params.position);
}

function function_81d9b77dff26b441(position) {
  position = utility::drop_to_ground(position, 0);
  web = spawn("script_model", position);
  web setModel(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f28e33a2e1e8a6df);
  web.spawntime = gettime();
  web.owner = self;
  web.team = self.team;
  web.var_bba5db50e1875a1 = self.var_ad4d2bf5a002f6b0 * self.var_ad4d2bf5a002f6b0;
  web.var_ad4d2bf5a002f6b0 = self.var_ad4d2bf5a002f6b0;
  web.var_a50a053bdb31b613 = self.var_a50a053bdb31b613;
  web.entnum = web getentitynumber();
  web endon(#"death");
  web thread function_d7097c91159bc302(self.var_c3fd9516649eb3e);
  web.var_4c2b05bfc260fa53 = [];

  while(true) {
    potential_targets = getplayersandaiarrayinradius(position, self.var_ad4d2bf5a002f6b0);

    if(getdvarint(@ "hash_32e70ac7c4846668", 0) > 0) {
      sphere(position, self.var_ad4d2bf5a002f6b0, (255, 0, 0), 0, 30);
    }

    foreach(target in potential_targets) {
      if(target.team == self.team) {
        continue;
      }

      if(!isDefined(target.entnum)) {
        target.entnum = target getentitynumber();
      }

      if(web.var_4c2b05bfc260fa53[target.entnum]) {
        continue;
      }

      if(target function_a76b284e8414acbb()) {
        continue;
      }

      target val::set("webbed_area_" + web.entnum, "webbed", 1);
      target utility::function_32b24db3127bff40("web_fx", "web_on");
      web.var_4c2b05bfc260fa53[target.entnum] = target;
      target callback::callback(#"hash_abdf98ae1ea92589", {
        #owner: self, #web: web
      });
      target thread function_292015d9893cacf0(web, self.var_c3fd9516649eb3e);
    }

    wait 0.3;
  }
}

function private function_644bdf1298dd5dcb(var_a5e24bcd1d07edd2, target) {
  if(!isDefined(target)) {
    return;
  }

  id = "webbed_area_" + var_a5e24bcd1d07edd2;
  target effect_slow::function_80a4bd13b5ba303a(id);
  target val::reset(id, "webbed");
  target callback::callback(#"hash_95831f433eaeb889", {
    #owner: self.owner, #web: self
  });

  if(!target val::get("webbed")) {
    target utility::function_32b24db3127bff40("web_fx", "web_off");
  }
}

function private function_c56003a2409a610d(params) {
  thread function_f488096a6ee17f69(params);
}

function private function_f488096a6ee17f69(value_id) {
  self notify(value_id);
  self endon(value_id);
  wait 5;

  if(self && isalive(self)) {
    val::reset(value_id, "recently_webbed");
  }
}

function private function_292015d9893cacf0(web, duration) {
  self endon(#"death_or_disconnect");
  web endon(#"death");
  spawntime = web.spawntime;
  entnum = web.entnum;
  var_32722edf6c37e423 = duration - utility::function_6f5d2e1f1ff70482(gettime() - spawntime);

  if(var_32722edf6c37e423 > 0) {
    id = "webbed_area_" + entnum;
    val::set(id, "recently_webbed", 1);
    effect_slow::slow(id, web.var_a50a053bdb31b613, var_32722edf6c37e423, web.owner, &function_c56003a2409a610d, undefined, undefined, id);

    while(self && web && distancesquared(self.origin, web.origin) < web.var_bba5db50e1875a1 && !function_a76b284e8414acbb()) {
      wait 0.3;
    }

    if(self) {
      web function_644bdf1298dd5dcb(entnum, self);

      if(web.var_4c2b05bfc260fa53 && self) {
        web.var_4c2b05bfc260fa53[self.entnum] = undefined;
      }
    }
  }
}

function private function_d7097c91159bc302(duration) {
  if(self.owner) {
    self.owner utility::waittill_any_timeout(duration, "death");

    if(self) {
      foreach(target in self.var_4c2b05bfc260fa53) {
        if(!target) {
          continue;
        }

        function_644bdf1298dd5dcb(self.entnum, target);
      }

      self notify(#"death");
    }
  }

  if(self) {
    utility::function_32b24db3127bff40("web", "off");
  }

  wait 0.2;
  playworldsound(self.origin + (0, 0, 45), #"evt_ai_loom_webbing_ground_end");
  self delete();
}

function private function_1ea17e59d3264519(hitent) {
  if(isalive(hitent) && !hitent function_a76b284e8414acbb()) {
    self.var_865aafa52f1e6798 = 1;
    hitent val::set("webbed_projectile", "recently_webbed", 1);
    hitent effect_slow::slow("webbed_projectile", self.var_697845a75531a531, self.var_77b43222d017d38a, self, &function_c56003a2409a610d, undefined, undefined, "webbed_projectile");
    hitent val::set("webbed_projectile", "webbed", 1);
    hitent utility::function_32b24db3127bff40("web_fx", "web_on");
    hitent thread function_55ce571066cf5b31(self.var_ef3477be63009176);
    thread function_81d9b77dff26b441(hitent.origin);
  }
}

function private function_55ce571066cf5b31(delay) {
  self notify(#"hash_f9f432438eb9db1d");
  self endon(#"hash_f9f432438eb9db1d");
  self endon(#"death");
  wait delay;

  if(self) {
    val::reset("webbed_projectile", "webbed");

    if(!val::get("webbed")) {
      utility::function_32b24db3127bff40("web_fx", "web_off");
    }
  }
}

function private function_ad17c486899ccb99() {
  callback::add(#"player_damaged", &function_74aba2c9e0c82d18);
  callback::add(#"on_used_super", &function_f6857bf535618581);
  callback::add("usurped_power_deploying", &function_cf765afc7357fd63);
  callback::add("on_healingaura_healed", &function_cf765afc7357fd63);
  callback::add(#"hash_91e20fc675ced952", &function_cf765afc7357fd63);
  callback::add("lightray_healing", &function_cf765afc7357fd63);
}

function function_a76b284e8414acbb() {
  var_a486f1d1629803ac = isPlayer(self) && self.var_6df713f21e9075d1.var_73e37bf886655ce7.ref == "zmloot_scarab_loom_ride_ee_mask";
  return var_a486f1d1629803ac || utility::ent_flag("wiley_fox_active") || utility::ent_flag("is_usurped_power_grabbed");
}

function private function_74aba2c9e0c82d18(params) {
  if(params.smeansofdeath == "MOD_BURNED" || params.smeansofdeath == "MOD_FIRE") {
    function_cf765afc7357fd63();
  }
}

function private function_f6857bf535618581(params) {
  if(isPlayer(params.player)) {
    super_ref = params.superinfo.staticdata.ref;

    if(super_ref == "super_healing_aura" || super_ref == "super_wiley_fox") {
      params.player function_cf765afc7357fd63();
    }
  }
}

function private function_cf765afc7357fd63(params) {
  if(function_15c14c3d0d22aac2(self) && effect_slow::function_6fab6266b5f636c3("webbed_projectile")) {
    effect_slow::function_80a4bd13b5ba303a("webbed_projectile");
  }
}

function function_b200a1f3cdd6ea9() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3a>", "<dev string:x4d>", &function_40ed0c886d273747);
  devgui::function_77df7fe7dd273e10();
}

function private function_40ed0c886d273747() {
  devgui::function_3f8a26ec96988e80("<dev string:x4d>", @ "hash_32e70ac7c4846668");
}

# /