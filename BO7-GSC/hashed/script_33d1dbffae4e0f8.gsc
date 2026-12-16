/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33d1dbffae4e0f8.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace frozen;

function autoexec main() {
  level thread function_c2253dfd8d56959b();
}

function private function_c2253dfd8d56959b(var_a53a6962d153065f) {
  system::function_eca4bddb3f37e51b();

  if(!powerups::function_66b5c6704004966d("frozen")) {
    return;
  }

  powerups::register_powerup("frozen", &function_903320fd0eec0f7c);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2e>", "<dev string:x5b>", &function_3509a96866f81e5e);
  devgui::function_cd4e263c1f3018ae("<dev string:x71>", "<dev string:x9c>", &function_3509a96866f81e5e);
  devgui::function_77df7fe7dd273e10();
}

function function_3509a96866f81e5e(params) {
  foreach(player in level.players) {
    if(player.team != params[0]) {
      player thread function_8e36ab348c76f469();
      return;
    }
  }

  level.players[0].var_e39ab0a9685d6e03 = level.players;
  level.players[0] thread function_8e36ab348c76f469();
}

function function_8e36ab348c76f469() {
  thread function_903320fd0eec0f7c("frozen");
  params = {
    #splash: "zm_griefstreak_frozen", #owner: self
  };
  utility::callsharedfunc(#"zm_grief", #"hash_efd919bddb0f5974", params);
}

function function_903320fd0eec0f7c(str_powerup, ent_powerup) {
  str_team = self.team;
  a_players = self.var_e39ab0a9685d6e03 ?? powerups::function_d9e236f6cd5a99a4(str_powerup);
  self.var_e39ab0a9685d6e03 = undefined;
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = powerups::function_f379817a62e3850c("frozen", 1);

  foreach(player in a_players) {
    player thread function_b08a4dbc8695c17d(n_lifetime, root);
  }
}

function private function_b08a4dbc8695c17d(n_lifetime, root) {
  self notify("53a8c661a5385617");
  self endon("53a8c661a5385617");
  self endon(#"disconnect");
  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("frozen", n_lifetime);
  utility::function_7c10ea82c1e305b8(#"hash_16d07db72ed95939", #"hash_742ea9a28835a045");
  utility::ent_flag_set("powerup_frozen");
  self notify(#"hash_b4d05534452c225e");

  if(n_lifetime > 4) {
    weapons::function_4512b7715789e4cf("powerup_frozen", 0);
    common::function_1f09590404e452e4("powerup_frozen", 0);
    weapons::updatemovespeedscale();
    utility::waittill_any_timeout(4, "death");

    if(isalive(self)) {
      var_37a5384dd599905d = root.powerups["frozen"].var_630df38d69e9d245 ?? 0.5;
      thread function_7617bb66bb19f507(var_37a5384dd599905d);
      utility::waittill_any_timeout(6, "death");
      self notify(#"hash_b4d05534452c225e");

      if(isalive(self)) {
        weapons::function_4512b7715789e4cf("powerup_frozen", var_37a5384dd599905d);
        common::function_1f09590404e452e4("powerup_frozen", var_37a5384dd599905d);
        weapons::updatemovespeedscale();
        var_e8c172d5738dfbb9 = n_lifetime - 4 - 6;
        utility::waittill_any_timeout(var_e8c172d5738dfbb9, "death");
      }
    }
  } else {
    var_37a5384dd599905d = root.powerups["frozen"].var_630df38d69e9d245 ?? 0.5;
    weapons::function_4512b7715789e4cf("powerup_frozen", var_37a5384dd599905d);
    common::function_1f09590404e452e4("powerup_frozen", var_37a5384dd599905d);
    weapons::updatemovespeedscale();
    utility::waittill_any_timeout(n_lifetime, "death");
  }

  utility::ent_flag_clear("powerup_frozen");
  utility::function_7c10ea82c1e305b8(#"hash_16d07db72ed95939", #"hash_a105922d733634c1");
  common::function_1f09590404e452e4("powerup_frozen", 1);
  weapons::function_986fc44dada307f4("powerup_frozen");
  weapons::updatemovespeedscale();
  wait 1;
  utility::function_7c10ea82c1e305b8(#"hash_16d07db72ed95939", #"hash_5c9916195fedcff9");
}

function private function_7617bb66bb19f507(var_37a5384dd599905d) {
  self endon(#"disconnect", #"hash_b4d05534452c225e");
  var_cc878742b8145aef = var_37a5384dd599905d / 6;
  var_49d2493a8f2b5595 = 0.05;
  var_25c66570ed708c8f = 0;

  while(isalive(self) && var_25c66570ed708c8f <= var_37a5384dd599905d) {
    var_25c66570ed708c8f += var_cc878742b8145aef * var_49d2493a8f2b5595;
    weapons::function_4512b7715789e4cf("powerup_frozen", var_25c66570ed708c8f);
    common::function_1f09590404e452e4("powerup_frozen", var_25c66570ed708c8f);
    weapons::updatemovespeedscale();
    wait var_49d2493a8f2b5595;
  }
}