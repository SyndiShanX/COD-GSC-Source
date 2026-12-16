/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto_roar.gsc
********************************************************************/

#using script_7edf952f8921aa6b;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_2e1125f8d944324d;

function function_2add3f1f5708b07c() {
  function_1ec425f3f92d8f8f();
}

function function_314c7501d0310b82() {
  thread function_8bc369299fe3deff();
}

function private function_8bc369299fe3deff() {
  self endon(#"death");

  while(true) {
    self waittill(#"roar_start");
    thread function_22ad31757b57f22c();
  }
}

function private function_22ad31757b57f22c() {
  self endon(#"death");
  self endon(#"hash_7dbc9f5c8454f7cb");
  thread function_309faa2542e3e11e();
  self waittill(#"roar_end");
  self function_786bb6aa1b76c7ee("in_roar", 0);
}

function private function_309faa2542e3e11e() {
  self endon(#"death");
  self endon(#"hash_7dbc9f5c8454f7cb");
  var_899f13d46cd7e7c8 = 600;

  while(self getaiblackboarddynamic("in_roar")) {
    earthquake(0.28, 2.3, self.origin, var_899f13d46cd7e7c8);
    players = getplayersinradius(self.origin, var_899f13d46cd7e7c8);

    foreach(player in players) {
      if(!player utility::ent_flag("callisto_roar_rumble")) {
        thread function_2fe2987a0e0b51d2(player, var_899f13d46cd7e7c8);
      }
    }

    wait 1;
  }
}

function private function_2fe2987a0e0b51d2(player, var_899f13d46cd7e7c8) {
  player endon(#"death_or_disconnect");
  assert(!player utility::ent_flag("<dev string:x24>"));
  player utility::ent_flag_set("callisto_roar_rumble");
  player playrumblelooponentity("steady_rumble");

  while(true) {
    var_6406b411db6be5c4 = isalive(self);
    var_142023f7e745d008 = 0;
    var_7eb7e23ce7ac5e38 = 0;

    if(var_6406b411db6be5c4) {
      var_48607cfdb87ffbae = distance2dsquared(self.origin, player.origin);
      var_142023f7e745d008 = var_48607cfdb87ffbae > squared(var_899f13d46cd7e7c8);
      var_7eb7e23ce7ac5e38 = !self getaiblackboarddynamic("in_roar");
    }

    if(!var_6406b411db6be5c4 || var_7eb7e23ce7ac5e38 || var_142023f7e745d008) {
      player utility::ent_flag_clear("callisto_roar_rumble");
      player stoprumble("steady_rumble");
      return;
    }

    waitframe();
  }
}

function function_1ec425f3f92d8f8f() {
  devgui::function_9082edeb5db93280("<dev string:x39>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x53>", "<dev string:x5e>", &function_6167bd4dd082d22);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72>", "<dev string:x7d>", &function_7491d81ce5b766d3);
  devgui::function_77df7fe7dd273e10();
}

function private function_6167bd4dd082d22() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x91>");

  if(isDefined(var_708b855859e4538b)) {
    asm::function_7256f5ba459c840b("<dev string:xa1>");
  }
}

function private function_7491d81ce5b766d3(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xa9>", @ "hash_2355de33292cc664");
}

function private function_d8e8286414ef3f72() {
  return getdvarint(@ "hash_2355de33292cc664", 0) > 0;
}

# /