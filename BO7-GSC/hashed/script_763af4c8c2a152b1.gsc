/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_763af4c8c2a152b1.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_3ca070ee1ba8337c;
#using script_5151aa1c43d055dc;
#using script_52b2d6abd048104c;
#using script_6137b1347e4f3445;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ad66d454a539231c;

function private autoexec __init__system__() {
  system::register(#"hash_682a7401208313b5", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"arcade", #"use", &function_97105fd70f9dfc81);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"arcade", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"arcade", #"canspawn", &function_2e2835fa3b5c2a9e);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_arcade_active_lp", "evt_ztron_pickup_arcade_active_lp", 1);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_lightning_bolt", "evt_ztron_lightning_bolt_large");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_arcade_takeoff_OS", "evt_ztron_pickup_sentry_land");
  level.ztron.var_dd31f3a7d2992ed1 = spawnStruct();
  level.ztron.var_dd31f3a7d2992ed1.current = 0;
  level.ztron.var_dd31f3a7d2992ed1.var_fc6dd378793df705 = ["side_scroller1", "side_scroller2", "side_scroller3", "eggxit", "fall_100", "duck_farm", "boom_room", "hangar", "armory"];
}

function function_f7fb12744fd95b5f() {
  return level.ztron.var_dd31f3a7d2992ed1.var_fc6dd378793df705[randomint(level.ztron.var_dd31f3a7d2992ed1.var_fc6dd378793df705.size)];
}

function private function_2e2835fa3b5c2a9e(params) {
  if(level.ztron.var_371903e5801e0e08) {
    return false;
  }

  if(level.ztron.var_313fbf434fa126e9) {
    return false;
  }

  var_bf9611110d3c96d6 = level.ztron.roundnumber - level.ztron.var_cd883d69dafbcaba;
  return var_bf9611110d3c96d6 > 3;
}

function private function_c2243f35e77648b2(params) {
  return true;
}

function private function_b372c1e99cf10b2c(var_49a16b1de56b2ad7 = 2, player) {
  self endon(#"death");
  level endon(#"game_over");

  while(var_49a16b1de56b2ad7 > 0) {
    var_4584e75693ff39cd = getaiarrayinradius(self.origin, 1000, zm_utility::function_bd2c15d9f0354e97());
    var_ca5f06479d22724f = sortbydistance(var_4584e75693ff39cd, self.origin);
    var_11944ce06143f651 = [];

    foreach(guy in var_ca5f06479d22724f) {
      if(guy.var_d30910d6dee056) {
        continue;
      }

      var_11944ce06143f651[var_11944ce06143f651.size] = guy;
    }

    foreach(guy in var_11944ce06143f651) {
      if(isDefined(guy)) {
        if(guy.ztron.boss) {
          continue;
        }

        if(guy.var_d30910d6dee056) {
          continue;
        }

        if(guy.var_3af784d9bcd0f8e4) {
          continue;
        }

        in_view = utility::within_fov(self.origin, self.angles, guy.origin, 0.9);

        if(!in_view) {
          continue;
        }

        var_49a16b1de56b2ad7--;
        guy.var_d30910d6dee056 = 1;
        self.org.origin = self.origin + (0, 0, 40);
        playFXOnTag(utility::getfx("ztron_tesla_trail"), self.org, "tag_origin");
        self.org moveTo(guy.origin + (0, 0, 40), 0.4);
        wait 0.4;
        stopFXOnTag(utility::getfx("ztron_tesla_trail"), self.org, "tag_origin");
        guy namespace_3b4a83e58739c229::function_f371fa9b0bab6a4a(player);
        wait randomfloatrange(0.4, 2);
      }
    }

    waitframe();
  }
}

function private function_97105fd70f9dfc81(params) {
  owner = params.player;
  origin = owner.origin;

  if(level.ztron.var_313fbf434fa126e9) {
    return;
  }

  if(isDefined(level.ztron.var_8eb300b27e02f4)) {
    return;
  }

  spawnorigin = (origin[0], origin[1], origin[2]);

  if(utility::issharedfuncdefined(#"player", #"hash_9bc79685259c8dd2")) {
    safeorigin = owner utility::callsharedfunc(#"player", #"hash_9bc79685259c8dd2");

    if(isDefined(safeorigin)) {
      spawnorigin = safeorigin;
    }
  }

  var_f471fe400094f0fd = namespace_52aba2f352ef9408::function_3fe38741460a4a49(spawnorigin);
  spawnorigin = (spawnorigin[0], spawnorigin[1], var_f471fe400094f0fd[2] + 12);
  var_94200014b686b6e3 = utility::spawn_model("sat_zm_ztron_props_arcade", spawnorigin, owner.angles + (0, 180, 0));

  if(!isDefined(var_94200014b686b6e3)) {
    return;
  }

  var_94200014b686b6e3 endon(#"death");
  var_94200014b686b6e3 notsolid();
  var_94200014b686b6e3.org = utility::spawn_model("tag_origin", spawnorigin, (0, 0, 0));

  if(!isDefined(var_94200014b686b6e3.org)) {
    var_94200014b686b6e3 delete();
    return;
  }

  var_94200014b686b6e3.org thread namespace_52aba2f352ef9408::function_36239518d8da65f0(var_94200014b686b6e3, "death");
  var_94200014b686b6e3 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "game_over");
  level.ztron.slayer.var_bdaa8e9852b4ac59 = function_f7fb12744fd95b5f();
  namespace_296243f309bcb5e7::function_b018ee630661e155(level.ztron.slayer.var_bdaa8e9852b4ac59);
  level.ztron.var_8eb300b27e02f4 = var_94200014b686b6e3;
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_arcade_active_lp", undefined, var_94200014b686b6e3);
  var_94200014b686b6e3 thread namespace_52aba2f352ef9408::function_b59665f20a2dbee(1, 0);
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  timeout = gettime() + owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(itemdata.duration * 1000);

  while(timeout > gettime()) {
    if(utility::flag("ztron_round_over")) {
      break;
    }

    msg = utility::waittill_any_in_array_or_timeout(["exit_taken", "arena_completed"], randomfloatrange(1, 4));
    playFXOnTag(utility::getfx("lightningStrike"), var_94200014b686b6e3, "tag_origin");
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_lightning_bolt", undefined, var_94200014b686b6e3);
    var_94200014b686b6e3 thread function_b372c1e99cf10b2c(randomintrange(1, 5), owner);

    if(msg != "timeout") {
      break;
    }
  }

  var_94200014b686b6e3 notify(#"stoprotate");
  playFXOnTag(utility::getfx("turret_impact"), var_94200014b686b6e3, "tag_origin");
  namespace_c6844df2197438db::function_7f6675ec960961b3(var_94200014b686b6e3);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_arcade_takeoff_OS", undefined, var_94200014b686b6e3);
  var_94200014b686b6e3 moveTo(var_94200014b686b6e3.origin + (0, 0, 3000), 1);
  level.ztron.var_8eb300b27e02f4 = undefined;
  wait 1;
  var_94200014b686b6e3.org delete();
  var_94200014b686b6e3 delete();
}