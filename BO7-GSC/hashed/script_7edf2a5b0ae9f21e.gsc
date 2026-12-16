/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7edf2a5b0ae9f21e.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zm_bgb_nowhere_but_there;

function private autoexec __init__system__() {
  system::register("nowhere_but_there", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("nowhere_but_there", "activated", 1, undefined, undefined, &validation, &activation);
  bgb::function_dbfbba0189f602fa("nowhere_but_there", 1);
  bgb::function_ecc4426f6a3d4e88("nowhere_but_there");
  level._effect["teleport_splash"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb");
  level._effect["teleport_splash_3p"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
  level._effect["teleport_aoe"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_aoe_zmb");
  level._effect["teleport_aoe_kill"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_aoe_kill_zmb");
}

function validation() {
  if(isDefined(level.var_867001b4f0460070)) {
    return [[level.var_867001b4f0460070]]();
  }

  if(self.var_c6a9cd2bec13ed03) {
    return 0;
  }

  foreach(player in level.players) {
    if(player != self && player.var_44c8fd4fb28eb652 === "nowhere_but_there") {
      return 0;
    }

    if(function_59fb39487166f319(player)) {
      var_a87104a582b02a9e = function_4bb819aa26adb5ed(player);

      if(isDefined(var_a87104a582b02a9e)) {
        return 1;
      }
    }
  }

  return 0;
}

function activation() {
  self endon(#"death_or_disconnect");
  val::set("zm_bgb_nowhere_but_there", "ignoreme", 1);
  val::set("nowhere_but_there", "vehicle_use", 0);
  self.var_a633b562d5641d38 = 1;
  playFX(level._effect["teleport_splash_3p"], self.origin);
  playsoundatpos(self.origin, #"evt_bgb_awbh_teleport_out");
  wait 0.5;

  if(ispointonnavmesh(self.origin)) {
    playsoundatpos(self.origin, #"hash_c8ac8cac881a85ab");
  }

  if(isDefined(level.var_b6de8c8c99553b86)) {
    var_1e4139ca72a33905 = self[[level.var_b6de8c8c99553b86]]();
  } else {
    var_1e4139ca72a33905 = function_e4de538b40e54fdd();
  }

  if(!isDefined(var_1e4139ca72a33905)) {
    var_1e4139ca72a33905 = spawnStruct();
    var_1e4139ca72a33905.origin = self.origin;
    var_1e4139ca72a33905.angles = self.angles;
    self.var_860f55942efed674 = self.origin;
  }

  if(self.var_348fdbfcc7d0f6eb) {
    var_2e45e938bae052b6 = utility::spawn_model("tag_origin", var_1e4139ca72a33905.origin, var_1e4139ca72a33905.angles);
    self.angles = var_1e4139ca72a33905.angles;
    self linkTo(var_2e45e938bae052b6);
  } else {
    parent = self getlinkedparent();

    if(isDefined(parent)) {
      self unlink();
    }

    if(self.sessionstate != "playing") {
      if(isDefined(var_2e45e938bae052b6)) {
        var_2e45e938bae052b6 delete();
      }

      return;
    }

    self setOrigin(var_1e4139ca72a33905.origin);
    self setplayerangles(var_1e4139ca72a33905.angles);
  }

  val::set("zm_bgb_nowhere_but_there", "freezecontrols", 1);
  var_f7c8613ca0f514de = self.origin + (0, 0, 60);

  if(isDefined(level.var_a5075772bb06b565)) {
    self[[level.var_a5075772bb06b565]]();
  }

  wait 0.1;

  if(self.var_348fdbfcc7d0f6eb) {
    self unlink();
    self.var_348fdbfcc7d0f6eb = undefined;
    var_2e45e938bae052b6 delete();
  }

  self show();
  self playSound("evt_bgb_nwbt_teleport_in");
  playFX(level._effect["teleport_splash"], self.origin);
  playFX(level._effect["teleport_aoe"], self.origin);
  a_ai = getaiarray();
  var_efb9ed6a0e9e4824 = utility::get_array_of_closest(self.origin, a_ai, undefined, undefined, 200);

  foreach(ai in var_efb9ed6a0e9e4824) {
    if(isai(ai)) {
      playFX(level._effect["teleport_aoe_kill"], ai.origin);
      ai.ignore_enemy_count = 1;
      ai dodamage(ai.health + 1000, self.origin, undefined, undefined, "MOD_UNKNOWN");

      if(!isalive(ai)) {
        ai callback::callback(#"hash_7ffe271d1b78be18", {
          #player: self
        });
      }
    }
  }

  wait 0.2;
  val::reset("zm_bgb_nowhere_but_there", "freezecontrols");
  self.var_a633b562d5641d38 = undefined;
  thread function_4424de78367bac9e(var_1e4139ca72a33905);
  wait 3;
  val::reset("zm_bgb_nowhere_but_there", "ignoreme");
  val::reset("nowhere_but_there", "vehicle_use");
  self.var_860f55942efed674 = undefined;
  self notify(#"zm_bgb_nowhere_but_there_complete");
}

function function_59fb39487166f319(e_player) {
  if(!isDefined(e_player)) {
    return 0;
  }

  if(isDefined(level.var_f385a9cde106823)) {
    return [[level.var_f385a9cde106823]](e_player);
  }

  if(self.team != e_player.team) {
    return 0;
  }

  if(e_player.var_107a85bc107517bf) {
    return 0;
  }

  if(e_player.var_1946560132e8d336) {
    return 0;
  }

  if(!e_player isonground()) {
    return 0;
  }

  if(e_player != self && player::isinlaststand(e_player) && !e_player.var_d1c4c78b9fb7d153) {
    return 1;
  }

  return 0;
}

function private function_e4de538b40e54fdd() {
  var_dd40a76259b2b36f = [];

  foreach(player in level.players) {
    if(function_59fb39487166f319(player)) {
      var_dd40a76259b2b36f[var_dd40a76259b2b36f.size] = player;
    }
  }

  if(var_dd40a76259b2b36f.size) {
    var_dd40a76259b2b36f = utility::get_array_of_closest(self.origin, var_dd40a76259b2b36f, undefined, undefined, undefined, undefined, 1);
  } else {
    var_dd40a76259b2b36f[var_dd40a76259b2b36f.size] = self;
  }

  foreach(player in var_dd40a76259b2b36f) {
    var_a87104a582b02a9e = function_4bb819aa26adb5ed(player);

    if(isDefined(var_a87104a582b02a9e)) {
      return var_a87104a582b02a9e;
    }
  }
}

function function_4bb819aa26adb5ed(e_player) {
  return utility::callsharedfunc("nowhere_but_there", #"hash_9433bcdb1c6b88c0", e_player);
}

function function_3b81adc120845bcd(var_f1fbc291f2430b1e = 1) {
  if(var_f1fbc291f2430b1e) {
    level.var_9980bb185b6144a5 = level.var_49cffb88839d53c8;
    level.var_49cffb88839d53c8 = undefined;
    return;
  }

  level.var_49cffb88839d53c8 = level.var_9980bb185b6144a5;
  level.var_9980bb185b6144a5 = &function_4e08799d93b6fa6;
}

function function_4e08799d93b6fa6(var_293f21d34d2bcea8) {
  return [];
}

function function_4424de78367bac9e(var_1e4139ca72a33905) {
  utility::callsharedfunc("nowhere_but_there", #"hash_9434ac5105f596cf", var_1e4139ca72a33905);
}