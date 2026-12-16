/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\shock_buff.gsc
***********************************************/

#using script_2ca476d6cde2b048;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\hud_message;
#using scripts\mp\weapons;

#namespace shock_buff;

function function_642998694251794e() {
  level.shockbuff = spawnStruct();
  level.shockbuff.var_3860bfbe8b9430f5 = [];
  var_418bcd517a5e56dc = function_47da124b9bac9ec7();
  var_238c9b01ccf07945 = undefined;
  var_1878f8c32656bf67 = getDvar(@ "hash_7a6be53fa72e024d", "");

  if(var_1878f8c32656bf67 != "") {
    var_238c9b01ccf07945 = strtok(var_1878f8c32656bf67, ",");
  }

  numrows = tablelookupgetnumrows("mp/shock_buffs.csv");

  if(isDefined(numrows)) {
    for(index = 0; index < numrows; index++) {
      buffid = int(tablelookupbyrow("mp/shock_buffs.csv", index, 0));
      key = tablelookupbyrow("mp/shock_buffs.csv", index, 1);
      splash = tablelookupbyrow("mp/shock_buffs.csv", index, 3);
      duration = float(tablelookupbyrow("mp/shock_buffs.csv", index, 5));
      droprate = int(tablelookupbyrow("mp/shock_buffs.csv", index, 6));
      stack = int(tablelookupbyrow("mp/shock_buffs.csv", index, 7));
      value1 = int(tablelookupbyrow("mp/shock_buffs.csv", index, 8));
      value2 = int(tablelookupbyrow("mp/shock_buffs.csv", index, 9));
      value3 = int(tablelookupbyrow("mp/shock_buffs.csv", index, 10));

      if(isDefined(var_238c9b01ccf07945) && !isDefined(function_f02c63b99c9614c9(var_238c9b01ccf07945, key))) {
        continue;
      }

      if(isDefined(var_418bcd517a5e56dc[key])) {
        function_fec309b9e0bd54c5(buffid, key, var_418bcd517a5e56dc[key], splash, duration, droprate, stack, value1, value2, value3);
      }
    }
  }
}

function private function_fec309b9e0bd54c5(buffid, key, registerfuncs, splash, duration, droprate, stack, value1, value2, value3) {
  buffdata = spawnStruct();
  buffdata.id = buffid;
  buffdata.key = key;
  buffdata.initfunc = registerfuncs.initfunc;
  buffdata.splash = splash;
  buffdata.duration = duration;
  buffdata.droprate = droprate;
  buffdata.stack = stack;
  buffdata.values = [value1, value2, value3];
  level.shockbuff.var_3860bfbe8b9430f5[key] = buffdata;

  if(isDefined(registerfuncs.preloadfunc)) {
    thread[[registerfuncs.preloadfunc]]();
  }
}

function function_c0b6e5460acaa5c2(preloadfunc, initfunc) {
  bufffuncs = spawnStruct();
  bufffuncs.preloadfunc = preloadfunc;
  bufffuncs.initfunc = initfunc;
  return bufffuncs;
}

function function_c744a102cac71a09(buffkey) {
  return level.shockbuff.var_3860bfbe8b9430f5[buffkey];
}

function function_bac1dfda54ed1fc() {
  return level.shockbuff.var_3860bfbe8b9430f5;
}

function function_9d4bf23a66b6bbef() {
  self.var_83b79c5d7a6750f2 = [];
}

function function_bb948d60922e522(buffkey) {
  data = function_c744a102cac71a09(buffkey);

  if(!isDefined(data)) {
    return false;
  }

  if(data.stack > 0 && function_62e47099778ec3fd(buffkey) >= data.stack) {
    return false;
  }

  return true;
}

function function_190baf3bc469fb5e() {
  return self.var_83b79c5d7a6750f2;
}

function function_62e47099778ec3fd(buffkey) {
  if(!isDefined(self.var_83b79c5d7a6750f2)) {
    return 0;
  }

  count = 0;

  foreach(buff in self.var_83b79c5d7a6750f2) {
    if(buff.key == buffkey) {
      count++;
    }
  }

  return count;
}

function function_c1adf60b0d7bb249(buffkey) {
  if(!isDefined(self.var_83b79c5d7a6750f2)) {
    return false;
  }

  foreach(buff in self.var_83b79c5d7a6750f2) {
    if(buff.key == buffkey) {
      return true;
    }
  }

  return false;
}

function function_41848c552f45f2e4(buffdata, var_5cead1c9a7ae8b5f) {
  buff = spawnStruct();
  buff.key = buffdata.key;
  buff.owner = self;
  buff.data = buffdata;
  buff.packedid = function_2b14473a50204100(buffdata.id);
  buff[[buffdata.initfunc]]();
  slotindex = self.var_83b79c5d7a6750f2.size;
  self.var_83b79c5d7a6750f2[slotindex] = buff;

  if(isDefined(buff.data.splash)) {
    hud_message::showsplash(buff.data.splash);
  }

  if(isDefined(var_5cead1c9a7ae8b5f)) {
    buff.var_38f95963ab23221d = var_5cead1c9a7ae8b5f;
  }

  self setclientomnvar("ui_shock_buff_" + slotindex, buff.packedid);
  buff thread buffthread();
}

function function_2b14473a50204100(buffid) {
  var_d826ad34ac81a8cc = 26;
  tempid = buffid << var_d826ad34ac81a8cc;
  starttime = (1 << var_d826ad34ac81a8cc) - 1 &gettime();
  return tempid | starttime;
}

function function_a50225fd9d423cc5(buff) {
  if(isDefined(buff.var_42f5b51c5ec09d1f)) {
    buff[[buff.var_42f5b51c5ec09d1f]]();
  }

  self.var_83b79c5d7a6750f2 = arrayremove(self.var_83b79c5d7a6750f2, buff);
  function_9645ba1b092e9f7d();

  if(isDefined(buff.var_38f95963ab23221d)) {
    self[[buff.var_38f95963ab23221d]](buff);
  }
}

function function_a4aac4f8ccebe67b() {
  foreach(buff in self.var_83b79c5d7a6750f2) {
    if(isDefined(buff.var_42f5b51c5ec09d1f)) {
      buff[[buff.var_42f5b51c5ec09d1f]]();
    }

    if(isDefined(buff.var_38f95963ab23221d)) {
      self[[buff.var_38f95963ab23221d]](buff);
    }
  }

  self.var_83b79c5d7a6750f2 = [];
  function_9645ba1b092e9f7d();
}

function function_9645ba1b092e9f7d() {
  var_b27c593c9ed6221c = function_322bb369bc3160d4();

  for(i = 0; i < var_b27c593c9ed6221c; i++) {
    packedid = 0;

    if(i < self.var_83b79c5d7a6750f2.size) {
      packedid = self.var_83b79c5d7a6750f2[i].packedid;
    }

    self setclientomnvar("ui_shock_buff_" + i, packedid);
  }
}

function function_322bb369bc3160d4() {
  return min(getdvarint(@ "hash_7818c82e6897919e", 5), 5);
}

function private buffthread() {
  level endon(#"game_ended");
  buff = self;
  buff.owner endon(#"death_or_disconnect");

  if(isDefined(buff.var_7adcde1e21282e23)) {
    buff[[buff.var_7adcde1e21282e23]]();
  }

  if(isDefined(buff.var_731eb949777976c9)) {
    buff[[buff.var_731eb949777976c9]]();
  }

  buff.owner function_a50225fd9d423cc5(buff);
}

function function_2b3c33445e63e7d(onbegin, onupdate, onend) {
  self.var_7adcde1e21282e23 = onbegin;
  self.var_42f5b51c5ec09d1f = onend;

  if(isDefined(onupdate)) {
    self.var_731eb949777976c9 = onupdate;
    return;
  }

  self.var_731eb949777976c9 = &function_74a9bd540a6c3182;
}

function function_74a9bd540a6c3182() {
  if(self.data.duration > 0) {
    wait self.data.duration;
  }
}

function private function_b017c65b8729963c() {
  return self.owner function_62e47099778ec3fd(self.key) == 1;
}

function private function_d87153c17f25a5bf() {
  level._effect["vfx_speed_boost_trail_fx"] = loadfxasset("vfx_iw8_br_gameplay_rumble_rum_speed_boost_trail");
}

function private function_ce94314d17708f34() {
  function_2b3c33445e63e7d(&function_782a220eae0c7bd8, undefined, &function_a9941df129ecfdd4);
  thread function_1b477eee849aa6e8();
}

function private function_1b477eee849aa6e8() {
  player = self.owner;
  player notify(#"hash_a78d5a6846a547d");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_a78d5a6846a547d");
  value = getdvarint(@ "hash_cd78976fdbfb9fc2", self.data.values[0]);
  movespeedscaler = 1 + value * 0.01;

  while(true) {
    player waittill(#"haywire_cleared");
    player.movespeedscaler = movespeedscaler;
    player common::function_a0f5c85d465c5f0a("moveSpeedScaler", player.movespeedscaler - 1);
    player weapons::updatemovespeedscale();
  }
}

function private function_782a220eae0c7bd8() {
  player = self.owner;

  if(function_b017c65b8729963c()) {
    playFXOnTag(utility::getfx("vfx_speed_boost_trail_fx"), player, "j_spine4");
  }
}

function private function_a9941df129ecfdd4() {
  player = self.owner;

  if(function_b017c65b8729963c()) {
    player.movespeedscaler = 1;

    if(player common::function_8ff835bf23198a0("moveSpeedScaler")) {
      player common::function_d85a92c557ea5a52("moveSpeedScaler");
    }

    player weapons::updatemovespeedscale();
    stopFXOnTag(utility::getfx("vfx_speed_boost_trail_fx"), player, "j_spine4");
    player notify(#"hash_a78d5a6846a547d");
  }
}

function private function_a84b78e15a9f751() {
  function_2b3c33445e63e7d(&function_ca303e11cf577407, undefined, &function_9b7cf4722b1a0def);
}

function private function_ca303e11cf577407() {
  if(function_b017c65b8729963c()) {
    player = self.owner;
    value = getdvarint(@ "hash_4efcc9fafe2395c7", self.data.values[0]);
    player setjumpheightscale(1 + value * 0.01);
    player skydive_autodeployoff();
  }
}

function private function_9b7cf4722b1a0def() {
  if(function_b017c65b8729963c()) {
    player = self.owner;
    player setjumpheightscale(1);
    player function_197ef48187159d23();
  }
}

function private function_f343b6f3b9ea9b45() {
  function_2b3c33445e63e7d(&function_fe5e8ab2d324168b, undefined, &function_56ee28a3915f0a53);
}

function private function_fe5e8ab2d324168b() {
  function_720847e80c74af41(self.owner, getuavstrengthlevelshowenemydirectional());

  if(function_b017c65b8729963c()) {
    self.owner thread function_b4cd667e7d20a303(self.key);
  }
}

function private function_56ee28a3915f0a53() {
  if(function_b017c65b8729963c()) {
    player = self.owner;
    function_720847e80c74af41(player, uav::function_c6b46bde3b7bc0a1(player.team));
    player notify(#"hash_456bc1b185ba426b");
  }
}

function private function_b4cd667e7d20a303(buffkey) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_456bc1b185ba426b");
  level endon(#"game_ended");
  var_d1aa45f933d6bd4 = getuavstrengthlevelshowenemydirectional();

  while(function_62e47099778ec3fd(buffkey) > 0) {
    level waittill(#"hash_83bc353153f9754f");

    if(!self.hasradar || self.radarstrength != var_d1aa45f933d6bd4) {
      function_720847e80c74af41(self, var_d1aa45f933d6bd4);
    }
  }
}

function private function_720847e80c74af41(player, override) {
  player.radarstrength = int(max(min(override, level.uavbestid), level.uavworstid));
  player.isradarblocked = player.radarstrength == level.uavworstid;
  player.hasradar = !player.isradarblocked;
  player.radarshowenemydirection = player.radarstrength >= level.uavdirectionalid;
  var_a3e3acd7517ccc35 = level.var_d3e0b46ab1c070f8[player.team];
  showconstant = player.radarstrength >= level.uavbestid || player.radarshowenemydirection || player.radarstrength == 1;

  if(player.radarstrength == level.uavnoneid) {
    radarmode = "normal_radar";
    player.hasradar = 0;
  } else if(showconstant) {
    radarmode = "constant_radar";
  } else if(player.radarstrength == level.uavfastsweepid || var_a3e3acd7517ccc35 && getdvarint(@ "hash_61964e46cab20802", 1) == 1) {
    radarmode = "fast_radar";
  } else {
    radarmode = "normal_radar";
  }

  player.radarmode = radarmode;
  player setclientomnvar("ui_radar_blocked", !player.hasradar);

  if(var_a3e3acd7517ccc35 || isDefined(player.perks["specialty_pc_comms"]) || isDefined(player.perks["specialty_overwatch"])) {
    player.radarshowenemydirection = 1;
  }

  var_ec86cf09b79859c3 = level.sharedfuncs[#"jamming_system"][#"hash_6ce58048ce76814e"];

  if(isDefined(var_ec86cf09b79859c3)) {
    level[[var_ec86cf09b79859c3]]([player]);
  }
}

function private function_16532e2a43522a09() {
  function_2b3c33445e63e7d(&function_806323fe993f9d7f, undefined, &function_889b877a900aadf7);
}

function private function_806323fe993f9d7f() {
  if(function_b017c65b8729963c()) {
    self.owner thread function_bd8947c7c7759ec9();
  }
}

function private function_889b877a900aadf7() {
  if(function_b017c65b8729963c()) {
    player = self.owner;
    player allowreload(1);
    player notify(#"hash_a4d4e8eb1bc5ee7");
  }
}

function private function_bd8947c7c7759ec9() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a4d4e8eb1bc5ee7");
  level endon(#"game_ended");
  function_30caa4c37f2539a5();

  while(true) {
    utility::waittill_any("weapon_fired", "weapon_change");
    function_30caa4c37f2539a5();
  }
}

function function_30caa4c37f2539a5() {
  objweapon = self getcurrentweapon();
  clipamount = weaponclipsize(objweapon);
  var_6844291706bf734c = clipamount == 1;
  var_af3c081092500077 = var_6844291706bf734c || objweapon.basename == "jup_jp26_la_mike32_mp";
  self allowreload(var_af3c081092500077);
  var_d39bc2a00f7e3dc9 = weaponmaxammo(objweapon);
  self setweaponammostock(objweapon, var_d39bc2a00f7e3dc9);

  if(!var_af3c081092500077) {
    self setweaponammoclip(objweapon, clipamount, "left");
    self setweaponammoclip(objweapon, clipamount, "right");
  }
}

function private function_47da124b9bac9ec7() {
  var_418bcd517a5e56dc = [];
  var_418bcd517a5e56dc["shock_speed_boost"] = function_c0b6e5460acaa5c2(&function_d87153c17f25a5bf, &function_ce94314d17708f34);
  var_418bcd517a5e56dc["shock_super_jump"] = function_c0b6e5460acaa5c2(undefined, &function_a84b78e15a9f751);
  var_418bcd517a5e56dc["shock_eyes_on"] = function_c0b6e5460acaa5c2(undefined, &function_f343b6f3b9ea9b45);
  var_418bcd517a5e56dc["shock_fire_boost"] = function_c0b6e5460acaa5c2(undefined, &function_16532e2a43522a09);
  return var_418bcd517a5e56dc;
}