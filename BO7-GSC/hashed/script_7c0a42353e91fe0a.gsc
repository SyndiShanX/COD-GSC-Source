/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c0a42353e91fe0a.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_3bfb44b9a43a83f8;
#using script_3c73e783818a9a01;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\challenges;
#using scripts\mp\playerhealth;
#using scripts\mp\supers;

#namespace namespace_b59f0f232e15b39b;

function autoexec main() {
  function_7ae8d1f36d4c40b7();
}

function function_7ae8d1f36d4c40b7() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_trauma_kit", &function_e93e2f175526397f, &function_a9c8c516b0dc6ed6, &function_64a6993ac39454d5, &function_da854f6fc90b3aa9, undefined, undefined, undefined, undefined, undefined);
  supers_mp::function_48aaa60b2ce7b8a1("super_med_kit", &function_e93e2f175526397f, &function_a9c8c516b0dc6ed6, &function_f585e6584ca58cad, &function_da854f6fc90b3aa9, undefined, undefined, undefined, undefined, undefined);
  level callback::add(#"hash_87cda323aeaa1d00", &function_a00e3dc24c91eb);
}

function private function_a00e3dc24c91eb(params) {
  if(params.objweapon.basenamehash == % "sat_trauma_kit_wz") {
    thread function_2d0ebe76a0e96bc9();
  }
}

function function_e93e2f175526397f() {
  if(!isbot(self)) {
    foreach(command in ["+weapnext", "+weapprev", "selectweapon1", "selectweapon2", "selectweapon3", "select_melee_weapon", "-special"]) {
      self notifyonplayercommand("trauma_kit_use_stopped", command);
    }
  }

  function_9dd7fc502293e44b();
}

function function_a9c8c516b0dc6ed6() {
  self notify(#"hash_243d28baf43be10e");
  self.var_96a334a30f17d55f = undefined;

  if(!isbot(self)) {
    foreach(command in ["+weapnext", "+weapprev", "selectweapon1", "selectweapon2", "selectweapon3", "select_melee_weapon", "-special"]) {
      self notifyonplayercommandremove("trauma_kit_use_stopped", command);
    }
  }

  function_1950d32887244671();
}

function private function_2d0ebe76a0e96bc9() {
  self notify(#"hash_e52177e8c88346e0");
  self endon(#"hash_e52177e8c88346e0");
  thread function_4a60780f18895261();
  self endon(#"death_or_disconnect");
  self endon(#"hash_243d28baf43be10e");
  self endon(#"trauma_kit_use_stopped");
  self.var_96a334a30f17d55f = undefined;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trauma_kit");
  useduration = bundle.var_73e59f040d7dd557 ?? 1;
  wait useduration;
  self.var_96a334a30f17d55f = 1;
  self releaseoffhand();
}

function private function_4a60780f18895261() {
  self notify(#"hash_6926f0392d1d0ed8");
  self endon(#"hash_6926f0392d1d0ed8");

  if(isbot(self)) {
    return;
  }

  self endon(#"disconnect");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trauma_kit");
  useduration = bundle.var_73e59f040d7dd557 ?? 1;
  function_dad33b3551c41a2(useduration);
  self setclientomnvar("ui_health_kit_progress", 0);
}

function private function_dad33b3551c41a2(useduration) {
  self endon(#"hash_243d28baf43be10e");
  self endon(#"trauma_kit_use_stopped");
  childthread function_d01d322312c3b4e4();
  function_9d0e2c4f70a6d211(useduration);
}

function private function_d01d322312c3b4e4() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trauma_kit");

  while(true) {
    if(self getheldoffhand().basenamehash != bundle.offhandweapon) {
      break;
    }

    waitframe();
  }

  self notify(#"trauma_kit_use_stopped");
}

function function_64a6993ac39454d5() {
  self endon(#"death_or_disconnect");
  self notify(#"trauma_kit_use_stopped");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trauma_kit");

  if(!function_fc0621d3a552b077(bundle)) {
    return false;
  }

  if(!isDefined(self.var_96a334a30f17d55f)) {
    return false;
  }

  thread function_f989c36d2827231e(bundle);
  challenges::function_a0936b0e5b4550f3("super_trauma_kit", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  self.var_96a334a30f17d55f = undefined;
  self notify(#"hash_243d28baf43be10e");
  return true;
}

function function_da854f6fc90b3aa9(fromdeath, attacker) {}

function private function_9dd7fc502293e44b() {
  if(!isDefined(self) || !getdvarint(@ "hash_f9997a881c7c12d2", 1)) {
    return;
  }

  function_1ac0d40590b906dd();
  function_d6d5955e618644dd(1);
  self notifyonplayercommand("trauma_kit_super_button_pressed", "+special");
}

function private function_1950d32887244671() {
  if(!getdvarint(@ "hash_f9997a881c7c12d2", 1)) {
    return;
  }

  self notifyonplayercommandremove("trauma_kit_super_button_pressed", "+special");
  function_d6d5955e618644dd(0);
  function_465636a5135ca636(1);
}

function private function_1ac0d40590b906dd(params) {
  canuse = 1;
  superref = namespace_9d8e359c3b1041e5::getcurrentsuperrefsharedfunc();

  if(superref == "super_trauma_kit" && function_1a3211e5ef678595(supers_mp::function_5ffd3dfa9cc1e8de(superref)) == #"health_full") {
    canuse = 0;
  }

  function_465636a5135ca636(canuse);
}

function private function_465636a5135ca636(canuse) {
  if(canuse) {
    val::reset_all("super_traumaKit_canUseSupers");
    callback::remove(#"player_damaged", &function_1ac0d40590b906dd);
    return;
  }

  val::set("super_traumaKit_canUseSupers", "supers", 0);

  if(!callback::exists(#"player_damaged", &function_1ac0d40590b906dd)) {
    callback::add(#"player_damaged", &function_1ac0d40590b906dd);
  }
}

function private function_d6d5955e618644dd(var_270f57bb6eb04bec) {
  self notify(#"hash_da3e2a180849a5c5");
  self endon(#"hash_da3e2a180849a5c5");

  if(!var_270f57bb6eb04bec) {
    return;
  }

  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    message = utility::waittill_any_return("healed", "trauma_kit_super_button_pressed");

    switch (message) {
      case #"hash_72607be1d457a73a":
        function_1ac0d40590b906dd();
        break;
      case #"hash_1e4369f6345dcc58":
        function_2a2fb7edb20e964b();
        break;
    }
  }
}

function private function_2a2fb7edb20e964b() {
  if(namespace_9d8e359c3b1041e5::getcurrentsuperrefsharedfunc() == "super_trauma_kit" && supers_mp::issuperready() && player::isaliveandnotinlaststand(self) && val::get("supers") == 0) {
    self playlocalsound("fly_pickup_deny");

    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"hash_19fc512ff8952bf3");
    }
  }
}

function function_712a3c3caa4ef0a7() {
  return "super_trauma_kit";
}

function function_f585e6584ca58cad() {
  return beginuse("super_med_kit");
}

function private function_fc0621d3a552b077(bundle) {
  var_80ac516348e38afd = function_1a3211e5ef678595(bundle);

  if(var_80ac516348e38afd == #"health_full") {
    self playlocalsound("fly_pickup_deny");

    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"hash_19fc512ff8952bf3");
    }
  }

  return !isDefined(var_80ac516348e38afd);
}

function private function_1a3211e5ef678595(bundle) {
  if(!player::isaliveandnotinlaststand(self)) {
    return #"hash_fdb1912063c976c7";
  }

  var_50acf0dea2a82e8e = bundle.var_fbc919d450461f96 > 0 && self.health < self.maxhealth;
  var_868a2ee681d7898b = bundle.var_6e2a29421bc22548 > 0 && (self.var_dc25f38845adc28a ?? 0) < bundle.var_6e2a29421bc22548;

  if(!var_50acf0dea2a82e8e && !var_868a2ee681d7898b) {
    return #"health_full";
  }
}

function private beginuse(supername) {
  self endon(#"death_or_disconnect");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de(supername);

  if(!function_fc0621d3a552b077(bundle)) {
    return false;
  }

  useduration = bundle.var_73e59f040d7dd557 ?? 1;
  function_8889d5fcc0ae296();
  thread pickups::playerplaygestureweaponanim("iw8_ges_plyr_self_revive", useduration);
  thread function_9d0e2c4f70a6d211(useduration);
  wait useduration;
  challenges::function_a0936b0e5b4550f3(supername, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  function_c502142c8e38766d();
  thread function_f989c36d2827231e(bundle);
  return true;
}

function private function_9d0e2c4f70a6d211(durationseconds) {
  self notify(#"hash_a204b7ad33510bf");
  self endon(#"hash_a204b7ad33510bf");
  self setclientomnvar("ui_health_kit_progress", 0);
  starttimems = gettime();
  endtimems = starttimems + durationseconds * 1000;

  while(gettime() < endtimems) {
    if(!isDefined(self) || !player::isreallyalive(self)) {
      break;
    }

    self setclientomnvar("ui_health_kit_progress", (gettime() - starttimems) / (endtimems - starttimems));
    waitframe();
  }

  if(isDefined(self)) {
    self setclientomnvar("ui_health_kit_progress", 0);
  }
}

function private function_f989c36d2827231e(bundle) {
  var_575fa5fcfb8b6b1c = bundle.var_fbc919d450461f96 ?? 0;
  var_bba1abd6b6e8005b = bundle.var_1d4e79acfac62dfd ?? 0;
  var_35a846a6bc3711bd = bundle.var_4adaaa9a0ab1c9d3 ?? 0;
  var_1cd15acbddb54186 = bundle.var_6e2a29421bc22548 ?? 0;
  var_ac2192c213bb9582 = bundle.var_c800833cf3039be8 ?? 1;

  if(getdvarint(@ "hash_71cacccd4ab39d5b", 1)) {
    namespace_2ea00bc8db8e2b91::function_91c904a55dd47b6a(var_35a846a6bc3711bd);
  }

  playerhealth::function_ed81022bf9702b0a(self, var_1cd15acbddb54186);
  var_478ec9584780ac6e = var_575fa5fcfb8b6b1c + var_1cd15acbddb54186;

  if(var_bba1abd6b6e8005b > 0) {
    thread playerhealth::function_e32a83bf4c298600(undefined, 3, {
      #amount: var_478ec9584780ac6e, #var_97c708515ebd0b28: 1
    });
  }

  waittillframeend();
  self[[utility::getsharedfunc(#"supers", #"superusefinished")]]();
}

function private function_8889d5fcc0ae296() {
  if(!function_478231ebea935bee()) {
    var_1479f07b528e4ff7 = "offhand_1h_wm_stim_v0";
    self attach(var_1479f07b528e4ff7, "tag_accessory_left");
    self.var_cc53b164d9ca6852 = var_1479f07b528e4ff7;
  }
}

function private function_6885379789fd02bc() {
  if(!function_478231ebea935bee()) {
    self attach("misc_wm_stim_pistol_v0", "tag_accessory_left");
    self.var_cc53b164d9ca6852 = "misc_wm_stim_pistol_v0";
  }
}

function function_c502142c8e38766d() {
  if(function_478231ebea935bee()) {
    self detach(self.var_cc53b164d9ca6852, "tag_accessory_left");
    self.var_cc53b164d9ca6852 = undefined;
  }
}

function private function_478231ebea935bee() {
  return isDefined(self.var_cc53b164d9ca6852);
}