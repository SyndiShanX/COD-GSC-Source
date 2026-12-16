/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\chill_common.gsc
***************************************************/

#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace chill_common;

function chill_init() {
  chill_data = spawnStruct();
  chill_data.blindparts = [];
  chill_data.blindstates = [];
  chill_data.blinddurations = [];
  chill_data.blindparts[0] = "chilledInit";
  chill_data.blindstates[0] = "activeWeak";
  chill_data.blinddurations[0] = 2;
  chill_data.blindparts[1] = "chilledInit";
  chill_data.blindstates[1] = "active";
  chill_data.blinddurations[1] = 2;
  level.chill_data = chill_data;
}

function chill(id, duration) {
  if(!isDefined(self.chill_data)) {
    self.chill_data = spawnStruct();
  }

  struct = self.chill_data;
  thread chill_blind();

  if(!isDefined(struct.active)) {
    self notify(#"chill");
    struct.active = 1;
    struct.speedmod = 0;
    struct.times = [];
    duration *= 1000;
    starttime = gettime();
    endtime = starttime + duration;
    struct.times[id] = (starttime, endtime, duration);
    chill_impair();
    self setscriptablepartstate("chilled", "active", 0);
    thread chill_update();
    return;
  }

  if(!isDefined(struct.times[id])) {
    struct.active++;
  }

  duration *= 1000;
  starttime = gettime();
  endtime = starttime + duration;
  struct.times[id] = (starttime, endtime, duration);
}

function chillend(id) {
  struct = self.chill_data;
  assert(isDefined(struct));
  assert(isDefined(struct.active));
  assert(isDefined(struct.times[id]));
  struct.active--;
  struct.times[id] = undefined;

  if(struct.active == 0) {
    self notify(#"chillEnd");
    chill_impairend();
    self setscriptablepartstate("chilled", "neutral", 0);
    self.chill_data = undefined;

    if(common::function_8ff835bf23198a0("chill_data")) {
      common::function_d85a92c557ea5a52("chill_data");
    }

    weapons::updatemovespeedscale();
  }
}

function ischilled() {
  struct = self.chill_data;
  return isDefined(struct) && isDefined(struct.active);
}

function chill_resetdata() {
  self notify(#"hash_cd2a2f82de70a6c0");
  self.chill_data = undefined;
}

function chill_resetscriptable() {
  self setscriptablepartstate("chilled", "neutral", 0);

  foreach(blindpart in level.chill_data.blindparts) {
    self setscriptablepartstate(blindpart, "neutral", 0);
  }
}

function chill_impair() {
  val::set("chill_impair", "sprint", 0);
  val::set("chill_impair", "slide", 0);
  val::set("chill_impair", "wallrun", 0);
  val::set("chill_impair", "mantle", 0);
}

function chill_impairend() {
  val::reset_all("chill_impair");
}

function chill_blind() {
  self endon(#"death_or_disconnect");
  var_a3109bec910603ae = self.chill_data;
  var_d1b0deb678b16ea = level.chill_data;
  var_10fd772eecb60093 = var_a3109bec910603ae.blindid;
  var_5f403d8c56ac9b36 = isDefined(self.perks["specialty_stun_resistance"]) ? 0 : 1;
  var_d30ddefa4e3d2916 = var_d1b0deb678b16ea.blindparts[var_5f403d8c56ac9b36];
  var_83281604cde8355c = var_d1b0deb678b16ea.blindstates[var_5f403d8c56ac9b36];
  var_6c20aaf0291b1d1f = var_d1b0deb678b16ea.blinddurations[var_5f403d8c56ac9b36];

  if(!isDefined(var_10fd772eecb60093)) {
    self setscriptablepartstate(var_d30ddefa4e3d2916, var_83281604cde8355c, 0);
    var_a3109bec910603ae.blindid = var_5f403d8c56ac9b36;
  } else {
    if(var_10fd772eecb60093 > var_5f403d8c56ac9b36) {
      return;
    }

    var_d86a12564af5cd87 = var_d1b0deb678b16ea.blindparts[var_10fd772eecb60093];

    if(var_d86a12564af5cd87 != var_d30ddefa4e3d2916) {
      self setscriptablepartstate(var_d86a12564af5cd87, "neutral", 0);
    }

    self setscriptablepartstate(var_d30ddefa4e3d2916, var_83281604cde8355c, 0);
    var_a3109bec910603ae.blindid = var_5f403d8c56ac9b36;
  }

  self notify(#"hash_c0cd693bb0401434");
  self endon(#"hash_c0cd693bb0401434");
  utility::waittill_any_timeout(var_6c20aaf0291b1d1f, "chillEnd");
  self setscriptablepartstate(var_d30ddefa4e3d2916, "neutral", 0);
  var_a3109bec910603ae.blindid = undefined;
}

function chill_update() {
  self endon(#"disconnect");
  self endon(#"hash_cd2a2f82de70a6c0");
  self endon(#"chillEnd");
  struct = self.chill_data;

  if(!common::function_8ff835bf23198a0("chill_data")) {
    common::function_ac4bf3256b2545e3("chill_data", self.chill_data.speedmod);
    common::function_11a0a06c67c80f4d("chill_data", 2);
  }

  while(true) {
    time = gettime();
    bestratio = 0;

    foreach(id, arr in struct.times) {
      start = arr[0];
      end = arr[1];
      duration = arr[2];

      if(time < end) {
        elapsed = time - start;
        ratio = 1 - elapsed / duration;

        if(ratio > bestratio) {
          bestratio = ratio;
        }

        continue;
      }

      thread chillend(id);
    }

    struct.speedmod = bestratio * -0.55;
    common::function_a0f5c85d465c5f0a("chill_data", struct.speedmod);
    weapons::updatemovespeedscale();
    wait 0.1;
  }
}