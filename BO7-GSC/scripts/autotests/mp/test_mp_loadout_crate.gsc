/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_loadout_crate.gsc
**********************************************************/

#using script_117af1647d87ca8e;
#using script_400030cfadc03f31;
#using scripts\mp\airdrop_loadout_crate.gsc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\ui;
#using scripts\common\weapon;
#using scripts\mp\class;

#namespace test_mp_loadout_crate;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_loadout_crate.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed?");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 31);
  autotests::function_6bea76bb2060a98a("Prematch completed?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Loadout Crate opens?");
  var_e0643153a905428 = function_ea3a5caedc1237d0(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Loadout Crate opens?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 33);
  autotests::function_6bea76bb2060a98a("Loadout Crate opens?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_34b316327f9ee3b8();
  autotests::function_4ddb63d6ba60493b("Crate Gives Loadout (bot's choice)?");
  var_e0643153a905428 = function_8b9d9417e8663030(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crate Gives Loadout (bot's choice)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 36);
  autotests::function_6bea76bb2060a98a("Crate Gives Loadout (bot's choice)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_34b316327f9ee3b8();
  autotests::function_4ddb63d6ba60493b("Crate Gives Loadout (custom choice)?");
  var_e0643153a905428 = function_ea2c2e6089f18ee0(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crate Gives Loadout (custom choice)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 39);
  autotests::function_6bea76bb2060a98a("Crate Gives Loadout (custom choice)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_34b316327f9ee3b8();
  return false;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 53);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(level.autotests.var_2d8db9854390eecd.standbyposition);
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_loadout_crate.gsc", 58);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  level.autotests.var_2d8db9854390eecd.bundle = bundle;
  autotests::function_236bde2f214dc486(@ "hash_307fc239dc43be41", 1);
  autotests::function_236bde2f214dc486(@ "hash_d900b0b7e15cc522", 1);
  autotests::function_236bde2f214dc486(@ "hash_175e0eab9b488806", 1);
  autotests::function_236bde2f214dc486(@ "unlockallitems", 0);
  level autotests_utility::function_4104f641c0755805(#"hash_202df9e08f5ae960", "crate_used");
  level autotests_utility::function_4104f641c0755805(#"loadout_given", "loadout_given");
  return 1;
}

function private cleanup() {
  function_34b316327f9ee3b8();
  namespace_7f6baf0172616aef::kick_all_bots();
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
  level autotests_utility::function_d7024dbc3f1b86f5(#"hash_202df9e08f5ae960", "crate_used");
  level autotests_utility::function_d7024dbc3f1b86f5(#"loadout_given", "loadout_given");
}

function private function_34b316327f9ee3b8() {
  crate = level.autotests.var_2d8db9854390eecd.crate;
  crate airdrop::deletecrate(0);
  namespace_5f49e8ddde5637af::function_92d66ed1629b0979(level.autotests.var_2d8db9854390eecd.testposition, 150);
  autotests_utility::flag_clear("crate_used");
  autotests_utility::flag_clear("loadout_given");

  if(level.autotests.var_2d8db9854390eecd.var_c768e9499f365b09) {
    level.bot_funcs["select_class_from_airdrop"] = level.autotests.var_2d8db9854390eecd.var_c768e9499f365b09;
    level.autotests.var_2d8db9854390eecd.var_c768e9499f365b09 = undefined;
  }

  player = autotests_utility_player::get_player();

  if(level.autotests.var_2d8db9854390eecd.classstruct) {
    player class::trytocacheclassstruct(level.autotests.var_2d8db9854390eecd.classstruct, "custom2", "custom");
    level.autotests.var_2d8db9854390eecd.classstruct = undefined;
  }
}

function private function_ea3a5caedc1237d0(player) {
  level.autotests.var_2d8db9854390eecd.var_c768e9499f365b09 = level.bot_funcs["select_class_from_airdrop"];
  level.bot_funcs["select_class_from_airdrop"] = undefined;
  crate = function_14636dda950c4a75(player);
  function_34cae224ec533d96(player);
  waittime = 1;
  player ui::lui_notify_callback("exit_loadout_bag");
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Crate use stopped?", player, ["crate_use_end"], waittime, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 129);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Crate is still usable?", crate.isusable, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 130);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_14636dda950c4a75(player) {
  crate = airdrop_loadout_crate::function_ba3ac6785ab3bf3a(player, level.autotests.var_2d8db9854390eecd.testposition + (20, 0, 250), 1, 1);
  level.autotests.var_2d8db9854390eecd.crate = crate;
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Crate hit the floor?", crate, ["crate_dropped"], 3, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 137);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player setOrigin(level.autotests.var_2d8db9854390eecd.testposition);
  targetangles = vectortoangles(crate.destination - player.origin);
  player setplayerangles(targetangles);
  return crate;
}

function private function_34cae224ec533d96(player) {
  player botpressbutton("use", 1);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Crate used?", level, ["crate_used"], 1, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 149);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_8b9d9417e8663030(player) {
  crate = function_14636dda950c4a75(player);
  function_34cae224ec533d96(player);
  given = autotests_utility::flag_wait_or_timeout(#"loadout_given", 1) != "msg";
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Loadout given?", given, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 158);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  classstruct = player.classstruct;
  function_38a79d82392f55f8(player, classstruct);
  function_af4039e6c1cda68e(player, crate);
}

function private function_ea2c2e6089f18ee0(player) {
  level.autotests.var_2d8db9854390eecd.var_c768e9499f365b09 = level.bot_funcs["select_class_from_airdrop"];
  level.bot_funcs["select_class_from_airdrop"] = undefined;
  crate = function_14636dda950c4a75(player);
  function_34cae224ec533d96(player);
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  classstruct = class::loadout_getclassstruct();
  classstruct = player class::loadout_updateclass(classstruct, "custom2");
  level.autotests.var_2d8db9854390eecd.classstruct = structcopy(classstruct);
  classstruct.loadoutprimary = bundle.var_d84cce15e01e8ba9;
  classstruct.loadoutprimaryobject = undefined;
  classstruct.loadoutsecondary = bundle.var_7359e49532eaff1;
  classstruct.loadoutsecondaryobject = undefined;
  classstruct.loadouttertiary = bundle.var_83b5abfeab7a9911;
  classstruct.var_9dcef9a8722c3abb = undefined;
  classstruct.loadoutperks = [bundle.var_4dcd06b7b41bce0a, bundle.var_7a761672db595af9, bundle.var_5a29768616ba08d8];
  classstruct.loadoutequipmentprimary = bundle.var_d05be7233d64f859;
  classstruct.loadoutequipmentsecondary = bundle.var_cc2fe22fadba8d81;
  player class::loadout_updateclassfinalweapons(classstruct, 1);
  player class::trytocacheclassstruct(classstruct, "custom2", "custom");
  wait 1;
  player ui::lui_notify_callback("class_select", 1);
  given = autotests_utility::flag_wait_or_timeout(#"loadout_given", 1) != "msg";
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Loadout given?", given, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 203);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_38a79d82392f55f8(player, classstruct);
  function_af4039e6c1cda68e(player, crate);
}

function private function_38a79d82392f55f8(player, classstruct) {
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Loadout gives primary (" + classstruct.loadoutprimary + ")?", weapon::getweaponassetname(classstruct.loadoutprimary), player.primaryweaponobj.basename, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 211);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Loadout gives secondary (" + classstruct.loadoutsecondary + ")?", weapon::getweaponassetname(classstruct.loadoutsecondary), player.secondaryweaponobj.basename, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 212);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Loadout gives tertiary (" + classstruct.loadouttertiary + ")?", weapon::getweaponassetname(classstruct.loadouttertiary), player.var_cc1262e66dbb1c79.basename, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 213);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Loadout gives lethal (" + classstruct.loadoutequipmentprimary + ")?", classstruct.loadoutequipmentprimary, player.equipment["primary"], "scripts/autotests/mp/test_mp_loadout_crate.gsc", 214);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Loadout gives tactical (" + classstruct.loadoutequipmentsecondary + ")?", classstruct.loadoutequipmentsecondary, player.equipment["secondary"], "scripts/autotests/mp/test_mp_loadout_crate.gsc", 215);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_a1775d2c749f41bc = 0;

  foreach(idx, perk in classstruct.loadoutperks) {
    if(perk != "none" && perk != "specialty_null") {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6("Loadout gives perk " + string(idx) + " (" + perk + ")?", isDefined(player.perks[perk]), "scripts/autotests/mp/test_mp_loadout_crate.gsc", 222);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      var_a1775d2c749f41bc = 1;
    }
  }

  if(!var_a1775d2c749f41bc) {
    autotests::function_9b1a7c6c9511053d("No perks were given as none were specified");
  }
}

function function_af4039e6c1cda68e(player, crate) {
  deletiondelay = airdrop::getleveldata(crate.cratetype).capturevisualsdeletiondelay;
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Crate cleaned up?", crate, ["death"], deletiondelay + 0.1, "scripts/autotests/mp/test_mp_loadout_crate.gsc", 236);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}