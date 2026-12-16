/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14523b40a2d895a.gsc
*********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\mp\zm\systems\zm_powerups;

#namespace namespace_df09f5c39781abb6;

function private autoexec __init__system__() {
  system::register(#"hash_d85ae51e3409e6f7", undefined, &function_84fad588721a7fb7, undefined);
}

function function_84fad588721a7fb7() {
  level thread function_db7924ea8c747980();
}

function function_db7924ea8c747980() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_acba3614e31e9fa1", &function_2394190d0b8c6e5e, &function_3c8763b3951fa7d);
}

function function_2394190d0b8c6e5e() {
  level.var_3a5df7fe8796442e = powerups::function_8ee77fc699f9d8c3();
  level.var_59618732456349e9 = structcopy(level.var_3a5df7fe8796442e, 1);

  foreach(var_80666b216a7f972 in level.var_59618732456349e9.powerups) {
    var_80666b216a7f972.func_grab_powerup = &function_247cc552f54e3a03;
  }

  level.powerups_root = level.var_59618732456349e9;
  level.powerups_root.var_2bdbb0ac4a86c6b4 = 0.45;
  level.powerups_root.var_84a9df6d63d255dc = 1;

  if(level.var_65cedb384457695e) {
    level.var_65cedb384457695e.var_55fa97ff4c8976a3 = 1;
  }

  powerups::function_ec104e299cd2d1(&function_ac8b95bb5965f259);
  level.var_db574ba71bb3d2ef = level.powerups_root.dropped_callbacks.size - 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_3c8763b3951fa7d() {
  level.var_59618732456349e9.powerups = undefined;
  level.var_59618732456349e9 = undefined;
  level.var_dd2c075dc0f70fe9 = undefined;

  if(level.var_65cedb384457695e) {
    level.var_65cedb384457695e.var_55fa97ff4c8976a3 = undefined;
  }

  level.powerups_root = level.var_3a5df7fe8796442e;
  level.powerups_root.dropped_callbacks[level.var_db574ba71bb3d2ef] = undefined;
  wait 1;

  iprintlnbold("<dev string:x55>");
}

function function_247cc552f54e3a03(str_powerup, ent_powerup) {
  if(!isPlayer(self)) {
    return;
  }

  self earthquakeforplayer(0.5, 1, self.origin, 100);
  self dodamage(self.maxhealth * 0.6, self.origin, ent_powerup, ent_powerup, "MOD_UNKNOWN");
}

function function_ac8b95bb5965f259(powerup) {
  if(level.var_59618732456349e9) {
    level.powerups_root.var_2bdbb0ac4a86c6b4 = 0.45;
    namespace_c0d2b08434f47155::function_d3e1d0b1946abaa5(0);

    if(!isDefined(level.var_dd2c075dc0f70fe9)) {
      level.var_dd2c075dc0f70fe9 = [];
    }

    level.var_dd2c075dc0f70fe9[level.var_dd2c075dc0f70fe9.size] = powerup;
    level.var_dd2c075dc0f70fe9 = function_5713d46873b29625(level.var_dd2c075dc0f70fe9);

    if(level.var_dd2c075dc0f70fe9.size > 15) {
      var_642783d696d9acaf = level.var_dd2c075dc0f70fe9[0];
      var_642783d696d9acaf powerups::powerup_delete();
    }
  }
}