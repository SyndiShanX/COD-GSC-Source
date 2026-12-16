/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3da093960d7c3252.gsc
**********************************************/

#using script_117af1647d87ca8e;
#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\class;

#namespace namespace_aabd6228b6ceec55;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_loadout_crate.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed?");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 23);
  autotests::function_6bea76bb2060a98a("Prematch completed?");
  autotests::function_fd908a9139754710(var_e0643153a905428);

  if(!function_489015e9b406cc50()) {
    autotests::function_4ddb63d6ba60493b("Loadout Crate opens?");
    var_e0643153a905428 = function_ea3a5caedc1237d0(player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Loadout Crate opens?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 27);
    autotests::function_6bea76bb2060a98a("Loadout Crate opens?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_34b316327f9ee3b8();
  }

  wait 0.5;
  autotests::function_4ddb63d6ba60493b("Crate Gives Loadout?");
  var_e0643153a905428 = function_ca4d8dbf5f6fec08(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crate Gives Loadout?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 33);
  autotests::function_6bea76bb2060a98a("Crate Gives Loadout?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_34b316327f9ee3b8();
  return false;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 47));
  player setOrigin(level.autotests.var_2d8db9854390eecd.standbyposition);
  player function_ffb0711adb6d8d0d();
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_loadout_crate.gsc", 52));
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  level.autotests.var_2d8db9854390eecd.bundle = bundle;
  autotests::function_236bde2f214dc486(@ "hash_307fc239dc43be41", 1);
  autotests::function_236bde2f214dc486(@ "hash_d900b0b7e15cc522", 1);
  autotests::function_236bde2f214dc486(@ "hash_175e0eab9b488806", 1);
  autotests::function_236bde2f214dc486(@ "unlockallitems", 0);
  return true;
}

function private cleanup() {
  function_34b316327f9ee3b8();
  namespace_7f6baf0172616aef::kick_all_bots();
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
}

function private function_b7fe294dce67ca66(droplocation) {
  dropstart = droplocation + (0, 0, 100);
  return airdrop::dropbrloadoutcrate("neutral", dropstart, droplocation);
}

function private function_34b316327f9ee3b8() {
  crate = level.autotests.var_2d8db9854390eecd.crate;
  crate airdrop::deletecrate(0);
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
}

function private function_489015e9b406cc50() {
  return level.bot_funcs["select_class_from_airdrop"];
}

function private function_ea3a5caedc1237d0(player) {
  crate = function_b7fe294dce67ca66(level.autotests.var_2d8db9854390eecd.testposition + (20, 0, 0));
  level.autotests.var_2d8db9854390eecd.crate = crate;
  player setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  targetangles = vectortoangles(crate.destination - player.origin);
  player setplayerangles(targetangles);
  wait 1;
  autotests::function_9b1a7c6c9511053d("Interacting with crate");
  usetime = 2;
  player botpressbutton("use", usetime);
  wait usetime;
  waittime = 1;
  thread function_c13f4282d2302615(crate, waittime);
  player ui::lui_notify_callback("exit_loadout_bag");
  wait waittime;
  var_8d0906ded2e31b8e = level.autotests.var_2d8db9854390eecd.var_8d0906ded2e31b8e;
  return var_8d0906ded2e31b8e ? 0 : 1;
}

function private function_c13f4282d2302615(crate, timeout) {
  var_76e2bf7bf762eb71 = crate utility::waittill_any_timeout(timeout, "brLoadoutCapture");
  var_8d0906ded2e31b8e = var_76e2bf7bf762eb71 == "brLoadoutCapture";
  level.autotests.var_2d8db9854390eecd.var_8d0906ded2e31b8e = var_8d0906ded2e31b8e;
}

function private function_ca4d8dbf5f6fec08(player) {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  crate = function_b7fe294dce67ca66(level.autotests.var_2d8db9854390eecd.testposition + (20, 0, 0));
  level.autotests.var_2d8db9854390eecd.crate = crate;
  player setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  targetangles = vectortoangles(crate.destination - player.origin);
  player setplayerangles(targetangles);
  wait 0.5;

  if(!function_489015e9b406cc50()) {
    classstruct = class::loadout_getclassstruct();
    classstruct = player class::loadout_updateclass(classstruct, "custom2");
    classstruct.loadoutprimary = bundle.var_d84cce15e01e8ba9;
    classstruct.loadoutsecondary = bundle.var_7359e49532eaff1;
    classstruct.loadouttertiary = bundle.var_83b5abfeab7a9911;
    classstruct.loadoutperks = [bundle.var_4dcd06b7b41bce0a, bundle.var_7a761672db595af9, bundle.var_5a29768616ba08d8];
    classstruct.loadoutequipmentprimary = bundle.var_d05be7233d64f859;
    classstruct.loadoutequipmentsecondary = bundle.var_cc2fe22fadba8d81;
    player class::loadout_updateclassfinalweapons(classstruct, 0);
    player class::trytocacheclassstruct(classstruct, "custom2", "custom");
  }

  autotests::function_9b1a7c6c9511053d("Interacting with crate");
  usetime = 2;
  player botpressbutton("use", usetime);
  wait usetime + 0.5;

  if(!function_489015e9b406cc50()) {
    player ui::lui_notify_callback("class_select", 1);
  } else {
    classstruct = player.classstruct;
  }

  wait 0.5;
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Loadout gives primary (" + classstruct.loadoutprimary + ")?", weapon::getweaponassetname(classstruct.loadoutprimary), player.primaryweaponobj.basename, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 192));
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Loadout gives secondary (" + classstruct.loadoutsecondary + ")?", weapon::getweaponassetname(classstruct.loadoutsecondary), player.secondaryweaponobj.basename, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 193));
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Loadout gives tertiary (" + classstruct.loadouttertiary + ")?", weapon::getweaponassetname(classstruct.loadouttertiary), player.var_cc1262e66dbb1c79.basename, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 194));
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Loadout gives lethal (" + classstruct.loadoutequipmentprimary + ")?", classstruct.loadoutequipmentprimary, player.equipment["primary"], "scripts/autotests/mp/test_mp_loadout_crate.gsc", 195));
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Loadout gives tactical (" + classstruct.loadoutequipmentsecondary + ")?", classstruct.loadoutequipmentsecondary, player.equipment["secondary"], "scripts/autotests/mp/test_mp_loadout_crate.gsc", 196));
  var_a1775d2c749f41bc = 0;

  foreach(idx, perk in classstruct.loadoutperks) {
    if(perk != "none" && perk != "specialty_null") {
      autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Loadout gives perk " + string(idx) + " (" + perk + ")?", isDefined(player.perks[perk]), "scripts/autotests/mp/test_mp_loadout_crate.gsc", 203));
      var_a1775d2c749f41bc = 1;
    }
  }

  if(!var_a1775d2c749f41bc) {
    autotests::function_9b1a7c6c9511053d("No perks were given as none were specified");
  }

  return false;
}