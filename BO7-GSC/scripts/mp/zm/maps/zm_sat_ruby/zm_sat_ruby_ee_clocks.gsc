/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_ee_clocks.gsc
********************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\asm\asm;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2ba105a196344a42;

function private autoexec __init__system__() {
  system::register(#"hash_eb04489f728eaf86", #"zm_quest", &function_ce1a4037eec2b93b, &function_65839db0bc8f4ed8);
}

function private function_ce1a4037eec2b93b() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_7c7bbd7842f01ed = zm_quest::get_quest(#"hash_eb04489f728eaf86");
  level.var_7c7bbd7842f01ed.var_3d5d489ed02fd410 = 0;
  zm_quest::register_quest_step(#"hash_eb04489f728eaf86", #"hash_b99d6113c80a4b38", &function_baf7bb051564facb, &function_fdd642995f8ab5d9);
}

function private function_65839db0bc8f4ed8() {
  if(!getdvarint(@ "hash_3a9ff30b9c2ea1f1", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_eb04489f728eaf86");
  level thread function_913768573ef1a0c4();
}

function private function_baf7bb051564facb(b_skipped, var_97787b06ac7d7c0f) {
  scriptable::scriptable_adddamagedcallback(&function_69ef87c28e315389);
  level utility::flag_wait("ruby_ee_all_ticking");
}

function private function_69ef87c28e315389(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(level utility::flag("ruby_ee_all_ticking") || level utility::flag("ruby_ee_tick_wait")) {
    return;
  }

  if(instance.type == "sat_zm_ruby_ee_grandfather_clock" && instance getscriptablepartstate("anim") == "off" && isPlayer(eattacker) && smeansofdeath == "MOD_MELEE") {
    instance setscriptablepartstate("anim", "on");
    instance thread function_a7af19ece58300d4();
  }
}

function private function_a7af19ece58300d4() {
  self notify(#"hash_657971d7700453c5");
  self endon(#"hash_657971d7700453c5");
  level.var_7c7bbd7842f01ed.var_3d5d489ed02fd410++;

  if(level.var_7c7bbd7842f01ed.var_3d5d489ed02fd410 == 5 && !level utility::flag("ruby_ee_all_ticking")) {
    level thread function_ca178db299ba8605();
  }

  wait 60;
  level utility::flag_waitopen("ruby_ee_all_ticking");
  level.var_7c7bbd7842f01ed.var_3d5d489ed02fd410--;
  self setscriptablepartstate("anim", "off");
}

function private function_fdd642995f8ab5d9(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped) {
    function_ca178db299ba8605();
  }
}

function private function_ca178db299ba8605() {
  level utility::flag_set("ruby_ee_all_ticking");
  level utility::flag_set("ruby_ee_tick_wait");

  if(isDefined(level.var_4a75d6f667fe29b1) && isDefined(level.var_d10ffa3495170564)) {
    level.var_4a75d6f667fe29b1 = 0;
    level.var_d10ffa3495170564 = 1;
  }

  iprintlnbold("<dev string:x24>");

  var_37a893b2cfbbfc5 = getentitylessscriptablearray("scriptable_sat_zm_ruby_ee_grandfather_clock", #classname);

  foreach(clock in var_37a893b2cfbbfc5) {
    clock setscriptablepartstate("anim", "on_time_warp");
  }

  foreach(player in level.players) {
    if(!player function_dbc073cab2b3231e()) {
      pbgpostfxbundlestart(player, %"sat_time_warp");
      player playsoundtoplayer("evt_ruby_ee_grandfather_clock_time_warping", player, player);
    }
  }

  var_dd40cf6520d59892 = gettime() + utility::function_4b74c15943231980(60);
  var_7c5d015b003daf9b = 0;
  var_b29ee84ff1629531 = 0.0166667;

  while(gettime() < var_dd40cf6520d59892) {
    var_7c5d015b003daf9b += var_b29ee84ff1629531;
    var_27d11395809a8019 = min(0.75, max(var_7c5d015b003daf9b, 0.1));
    function_d8b75b0a6f35296d(var_27d11395809a8019);
    function_8480c01544182a46(var_27d11395809a8019);
    physics_setgravityragdollscalar(var_27d11395809a8019);
    function_61bb4aaaa2e5a524(var_27d11395809a8019);
    a_ai = getaiarray();

    foreach(ai in a_ai) {
      if(isalive(ai) && !ai function_dbc073cab2b3231e()) {
        ai asm::function_d82cb83c9c260d49(min(1, var_27d11395809a8019));
        ai asm::function_24133a663bba593c();
      }
    }

    var_62c6c055eb53531b = gettime() >= var_dd40cf6520d59892 - 10000;

    foreach(player in level.players) {
      if(!player function_dbc073cab2b3231e()) {
        if(var_62c6c055eb53531b) {
          player playsoundtoplayer("ui_ruby_ee_grandfather_timer_countdown_10", player);
          continue;
        }

        player playsoundtoplayer("ui_ruby_ee_grandfather_timer_countdown", player);
      }
    }

    wait 1;
  }

  a_ai = getaiarray();

  foreach(ai in a_ai) {
    if(isalive(ai) && !ai function_dbc073cab2b3231e()) {
      ai asm::function_d82cb83c9c260d49(1);
      ai asm::function_24133a663bba593c();
    }
  }

  function_d8b75b0a6f35296d(1);
  function_8480c01544182a46(1);
  physics_setgravityragdollscalar(1);
  function_61bb4aaaa2e5a524(1);

  foreach(player in level.players) {
    pbgpostfxbundleend(player, %"sat_time_warp");
  }

  level utility::flag_clear("ruby_ee_all_ticking");

  if(isDefined(level.var_4a75d6f667fe29b1) && isDefined(level.var_d10ffa3495170564)) {
    level.var_4a75d6f667fe29b1 = 1;
    level.var_d10ffa3495170564 = 0;
  }

  level waittill(#"on_round_end");
  level utility::flag_clear("ruby_ee_tick_wait");
}

function private function_dbc073cab2b3231e() {
  if(!isalive(self)) {
    return false;
  }

  var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(self.origin);

  if(!var_8c4fe62d01999d1e) {
    return false;
  }

  var_4cdafb4532dd9de4 = zone_manager::function_2bcd755aabfd3cad(var_8c4fe62d01999d1e);

  if(var_4cdafb4532dd9de4 && issubstr(var_4cdafb4532dd9de4, "temple")) {
    return true;
  }

  return false;
}

function function_913768573ef1a0c4() {
  self notify(#"hash_41e6edb79798576f");
  self endon(#"hash_41e6edb79798576f");
  level utility::flag_wait_any("open_mars_portal", "survival_map_setup_finished");
  wait 45;
  var_80e3cbd4ac2fa949 = utility::getStruct("ruby_ee_pareidolia");

  if(!var_80e3cbd4ac2fa949) {
    var_80e3cbd4ac2fa949 = spawnStruct();
    var_80e3cbd4ac2fa949.origin = (1971, -40765, -11739);
  }

  while(var_80e3cbd4ac2fa949) {
    foreach(player in level.players) {
      if(player playerads() == 1 && player function_dbc073cab2b3231e() && player zm_utility::function_9a02825c59859e49(var_80e3cbd4ac2fa949.origin, -1, 5)) {
        var_38092e54c3f9b623 = [player];

        foreach(var_c07a695d3def9cda in level.players) {
          if(var_c07a695d3def9cda != player && var_c07a695d3def9cda function_dbc073cab2b3231e()) {
            var_38092e54c3f9b623[var_38092e54c3f9b623.size] = var_c07a695d3def9cda;
          }
        }

        level musicbank_utility::function_5aca66c390aa347d(var_38092e54c3f9b623, #"hash_f0e2f2a496a29a28");

        iprintlnbold("<dev string:x31>");

        wait 370;
        level waittill(#"on_round_end");
        level waittill(#"on_round_end");
        break;
      }
    }

    wait 2;
  }
}