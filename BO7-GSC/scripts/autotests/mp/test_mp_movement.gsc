/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_movement.gsc
*****************************************************/

#using script_2bf5529af94c9a0;
#using script_4ca4a30b15eb95bb;
#using script_5560f3066718e34c;
#using script_762e73cd6088bff;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\equipment;

#namespace test_mp_movement;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_movement.gsc", #"GP", &function_fe57848fa83c781b, &setup, &cleanup);
}

function function_fe57848fa83c781b() {
  player = autotests_utility_player::get_player();
  function_aa691720f4e03bda(player);
}

function function_6ff77ed8475fd98d() {
  var_a5f5798266b2088 = getdvarint(@ "hash_f0534a600ec3839d", 0);
  player = autotests_utility_player::get_player();
  function_2d8292c4f519d510(player);

  if(var_a5f5798266b2088) {
    function_3e2828c9ac3a8e85();
  }
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  level autotests_utility::function_4104f641c0755805(#"reload", "reload_finished");
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_movement.gsc", 122);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 123);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_236bde2f214dc486(@ "hash_829c5a80bc42ed8a", 6);
  autotests::function_236bde2f214dc486(@ "hash_9e49766c62b3af0d", 360);

  if(getdvarint(@ "hash_66151aafc2c16025", 0)) {
    autotests::function_236bde2f214dc486(@ "hash_194e653c1be4c155", 1);
  }

  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_movement.gsc", 139);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::function_b080c2f496933394(player, 0);
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 1);
  level.autotests.var_2d8db9854390eecd.var_9ba9ad319d13f9f4 = player function_aaad5ae04c1e5224("enable_deploy_parachute");
  player botsetflag("enable_deploy_parachute", 0);
  var_e0aa576ad69f0b09 = function_1477122da9a71c3f(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has pistol?", player hasweapon(var_e0aa576ad69f0b09), "scripts/autotests/mp/test_mp_movement.gsc", 148);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  weapon = function_5c902fd43ab54868(player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has autotest fists?", player hasweapon(weapon), "scripts/autotests/mp/test_mp_movement.gsc", 151);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  groundposition = getgroundposition(player.origin, 100);
  level.autotests.var_2d8db9854390eecd.var_30ad434f9f0f4216 = groundposition[2];
  wait 1;
  thread function_14b4769a55572d01(player);
  return 1;
}

function private cleanup() {
  autotests_utility::cleanup();
  level autotests_utility::function_d7024dbc3f1b86f5(#"reload", "reload_finished");
  player = autotests_utility_player::get_player();

  if(isautopilot(player)) {
    player botsetflag("enable_deploy_parachute", level.autotests.var_2d8db9854390eecd.var_9ba9ad319d13f9f4);
    player botclearscriptgoal();
    player botsetscriptmove(0, 0);
    namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);
    namespace_7f6baf0172616aef::function_b080c2f496933394(player, 1);
    player playerexitautopilotmode();
  }

  weapon = function_73d0989a05135501();
  player takeweapon(weapon);

  if(level.autotests.var_2d8db9854390eecd.var_ca6497750afefcf2) {
    weapon = level.autotests.var_2d8db9854390eecd.var_486ea189e929b49b;
    player takeweapon(weapon);
  }

  player allowsupersprint(!level.disablesupersprint);
  player perk::removeperk("specialty_gungho");
  player perk::removeperk("specialty_outlander");
  player perk::removeperk("specialty_resolute");
  player perk::removeperk("specialty_athletics");
  player perk::removeperk("specialty_grenadier");
  level notify(#"hash_f79c20ca926405c1");
  level notify(#"hash_e3f58be7b533a87b");
}

function private function_4992a5c96668fadf(player) {
  level notify(#"stop_movement");
  player botsetscriptmove(0, 0);
  player botclearbutton("sprint");

  if(player isinfreefall()) {
    player skydive_setdeploymentstatus(1);
    player skydive_setbasejumpingstatus(1);

    while(!player isparachuting()) {
      player namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", undefined, 0.1, undefined, 1);
    }
  }

  player setOrigin(function_cec3cd2b8ed2a234());

  while(length(player getvelocity()) > 0) {
    waitframe();
  }

  player botsetstance("stand");
  wait 1;
}

function private function_4f65264cd8166eaa(position) {
  return (position[0], position[1], level.autotests.var_2d8db9854390eecd.var_30ad434f9f0f4216);
}

function private function_cec3cd2b8ed2a234() {
  position = autotests::function_1539d7ad95693374("test_location_movement_start");
  return (position[0], position[1], level.autotests.var_2d8db9854390eecd.var_30ad434f9f0f4216);
}

function private function_9c0b0da75c841684() {
  position = autotests::function_1539d7ad95693374("test_location_movement_start");
  return (position[0], position[1], level.autotests.var_2d8db9854390eecd.var_30ad434f9f0f4216 + 6000);
}

function private function_45a146424b61cfff() {
  position = autotests::function_1539d7ad95693374("test_location_movement_start");
  return (position[0], position[1], level.autotests.var_2d8db9854390eecd.var_30ad434f9f0f4216 + 1000);
}

function private function_a896d23061375467() {
  position = autotests::function_1539d7ad95693374("test_location_movement_start");
  return (position[0], position[1], level.autotests.var_2d8db9854390eecd.var_30ad434f9f0f4216 + 15000);
}

function private function_73d0989a05135501() {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  return weapon_utility::makedefaultweapon(bundle.var_e1b93152bf2510e3);
}

function private function_1477122da9a71c3f(player) {
  foreach(weapon in player.primaryweapons) {
    if(weapon.classname == "pistol" && !weapon::isbackuppistol(weapon)) {
      level.autotests.var_2d8db9854390eecd.var_486ea189e929b49b = weapon;
      return weapon;
    }
  }

  foreach(baseweapon, weaponstruct in level.commonitem.var_685573a854ce8718) {
    if(issubstr(baseweapon, "_pi_")) {
      bundlename = weaponstruct.bundles[0][0];
      weaponref = getscriptbundlefieldvalue(bundlename, #"ref");
      break;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Found pistol?", weaponref, "scripts/autotests/mp/test_mp_movement.gsc", 286);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  weapon = weapon::buildweapon(weaponref);
  player giveweapon(weapon);
  player inventory_utility::domonitoredweaponswitch(weapon, 1, 1, 1);
  level.autotests.var_2d8db9854390eecd.var_486ea189e929b49b = weapon;
  level.autotests.var_2d8db9854390eecd.var_ca6497750afefcf2 = 1;
  return weapon;
}

function private function_5c902fd43ab54868(player) {
  weapon = function_73d0989a05135501();
  player giveweapon(weapon);
  player inventory_utility::domonitoredweaponswitch(weapon, 1, 1, 1);
  return weapon;
}

function private function_afc91a82506c85dd(player) {
  weapon = function_73d0989a05135501();
  player inventory_utility::domonitoredweaponswitch(weapon, 1, 1, 1);
  return weapon;
}

function private function_e87d01151d788c41(player) {
  weapon = level.autotests.var_2d8db9854390eecd.var_486ea189e929b49b;
  player inventory_utility::domonitoredweaponswitch(weapon, 1, 1, 1);
  return weapon;
}

function private function_aa691720f4e03bda(player) {
  var_396757728673c88a = 2;
  lookangles = (0, 0, 0);
  var_c53db1378fd55a3b = function_6c01510e681b2a28(player.operatorcustomization.suit);
  autotests::function_4ddb63d6ba60493b("Crouching player forward?");
  var_e0643153a905428 = function_cb162fdf35c26f98(player, &function_b38ab4d2b3548520, (0, 0, 0), (0, 0, 0), 0, var_396757728673c88a) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crouching player forward?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 340);
  autotests::function_6bea76bb2060a98a("Crouching player forward?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Crawling player forward?");
  var_e0643153a905428 = function_a7e3a830887270f0(player, &function_b40079c14a48fc7b, (0, 0, 0), (0, 0, 0), 0, var_396757728673c88a) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crawling player forward?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 344);
  autotests::function_6bea76bb2060a98a("Crawling player forward?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);

  if(!function_9ab9761f98e7b330(player, var_c53db1378fd55a3b)) {
    autotests::function_4ddb63d6ba60493b("Tac sprint doesn't engage when disabled?");
    var_e0643153a905428 = function_332b775e55d6e503(player, &function_23c85fa56ddd2efa, (0, 0, 0), (0, 0, 0), 0, 5, 0, undefined, 0) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac sprint doesn't engage when disabled?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 350);
    autotests::function_6bea76bb2060a98a("Tac sprint doesn't engage when disabled?");
    autotests::function_fd908a9139754710(var_e0643153a905428);

    if(!var_c53db1378fd55a3b.var_7bdfe43bd1a2d90c && !isDefined(player.perks["specialty_athletics"])) {
      var_381f0e945303efd1 = 1;
      player perk::giveperk("specialty_athletics");
    }

    player allowsupersprint(1);
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Tac sprint enabled after forcing?", function_9ab9761f98e7b330(player, var_c53db1378fd55a3b), "scripts/autotests/mp/test_mp_movement.gsc", 362);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  autotests::function_4ddb63d6ba60493b("Tac sprint ran out?");
  var_e0643153a905428 = function_fa7cd85990484284(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac sprint ran out?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 366);
  autotests::function_6bea76bb2060a98a("Tac sprint ran out?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Tac sprint was unlimited with melee?");
  var_e0643153a905428 = function_c4f3f5d407b87716(player, 0) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac sprint was unlimited with melee?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 369);
  autotests::function_6bea76bb2060a98a("Tac sprint was unlimited with melee?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);

  if(!var_381f0e945303efd1) {
    autotests::function_4ddb63d6ba60493b("Tac sprint was unlimited with sprinter perk?");
    var_e0643153a905428 = function_c4f3f5d407b87716(player, 1) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac sprint was unlimited with sprinter perk?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 375);
    autotests::function_6bea76bb2060a98a("Tac sprint was unlimited with sprinter perk?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }

  autotests::function_4ddb63d6ba60493b("Can sprint while reloading?");
  var_e0643153a905428 = function_53129c64b675501a(player, &function_54fa30417988b87e, &is_sprinting, 0, 5, 0, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can sprint while reloading?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 380);
  autotests::function_6bea76bb2060a98a("Can sprint while reloading?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);

  if(!isDefined(player.perks["specialty_supersprintreload"])) {
    autotests::function_4ddb63d6ba60493b("Tac sprint interrupted by reload?");
    var_e0643153a905428 = function_53129c64b675501a(player, &function_332b775e55d6e503, &function_23c85fa56ddd2efa, 0, 5, 0, 0) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac sprint interrupted by reload?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 385);
    autotests::function_6bea76bb2060a98a("Tac sprint interrupted by reload?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }

  if(perks::function_ae69f867e887ac4a("specialty_gungho")) {
    autotests::function_4ddb63d6ba60493b("Can tac-sprint while reloading with gungho?");
    var_e0643153a905428 = function_53129c64b675501a(player, &function_332b775e55d6e503, &function_23c85fa56ddd2efa, 1, 5, 0, 1) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can tac-sprint while reloading with gungho?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 391);
    autotests::function_6bea76bb2060a98a("Can tac-sprint while reloading with gungho?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  } else if(var_381f0e945303efd1 && isDefined(player.perks["specialty_supersprintreload"])) {
    autotests::function_4ddb63d6ba60493b("Can tac-sprint while reloading with sprinter?");
    var_e0643153a905428 = function_53129c64b675501a(player, &function_332b775e55d6e503, &function_23c85fa56ddd2efa, 1, 5, 0, 1) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can tac-sprint while reloading with sprinter?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 396);
    autotests::function_6bea76bb2060a98a("Can tac-sprint while reloading with sprinter?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }

  if(perks::function_ae69f867e887ac4a("specialty_resolute") && level.perkbundles["specialty_resolute"].var_4ee89a57b15ba9d != 0) {
    autotests::function_4ddb63d6ba60493b("Move faster with resolute perk after being shot?");
    var_e0643153a905428 = function_3974e8f0122a54d0(player, var_396757728673c88a) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Move faster with resolute perk after being shot?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 403);
    autotests::function_6bea76bb2060a98a("Move faster with resolute perk after being shot?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }

  if(perks::function_ae69f867e887ac4a("specialty_outlander")) {
    var_69e6105cdad13539 = level.dev_activities["gas_pocket"].prefabstruct.origin;

    if(var_69e6105cdad13539) {
      autotests::function_4ddb63d6ba60493b("Move faster with irradiated perk in gas?");
      var_e0643153a905428 = function_decbedbff8fb083a(player, var_396757728673c88a) ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Move faster with irradiated perk in gas?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 413);
      autotests::function_6bea76bb2060a98a("Move faster with irradiated perk in gas?");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      function_4992a5c96668fadf(player);
    }
  }

  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_e42c15e1068efbff && perks::function_ae69f867e887ac4a("specialty_grenadier")) {
    autotests::function_4ddb63d6ba60493b("Move slower when hit with enemy grenade?");
    var_e0643153a905428 = function_91b18b7a0966818d(player, var_396757728673c88a) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Move slower when hit with enemy grenade?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 422);
    autotests::function_6bea76bb2060a98a("Move slower when hit with enemy grenade?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }

  if(perks::function_ae69f867e887ac4a("specialty_gungho")) {
    autotests::function_4ddb63d6ba60493b("Move faster when cooking grenade with gungho?");
    var_e0643153a905428 = function_f874d85e847747a9(player, var_396757728673c88a) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Move faster when cooking grenade with gungho?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 429);
    autotests::function_6bea76bb2060a98a("Move faster when cooking grenade with gungho?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }

  autotests::function_4ddb63d6ba60493b("Can parachute?");
  var_e0643153a905428 = function_6946fba5c43965ef(player, &function_1dba1b3e3a594721, (0, 0, 0), (0, 0, 0), var_396757728673c88a) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can parachute?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 434);
  autotests::function_6bea76bb2060a98a("Can parachute?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Can freefall?");
  var_e0643153a905428 = function_b5eb5bf3a5c394a5(player, &function_bfc90a57778862b1, (0, 0, 0), (0, 0, 0), undefined, var_396757728673c88a, 0, function_a896d23061375467()) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can freefall?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 437);
  autotests::function_6bea76bb2060a98a("Can freefall?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Can cut chute and freefall?");
  var_e0643153a905428 = function_bff47da03bfda668(player, &function_bfc90a57778862b1, (0, 0, 0), (0, 0, 0), undefined, var_396757728673c88a, 0, function_a896d23061375467()) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can cut chute and freefall?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 440);
  autotests::function_6bea76bb2060a98a("Can cut chute and freefall?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Does parachute auto deploy?");
  var_e0643153a905428 = function_1bafea5f97824c14(player, 1, 0, undefined, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does parachute auto deploy?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 445);
  autotests::function_6bea76bb2060a98a("Does parachute auto deploy?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Does parachute not autodeploy (autoDeploy = false, autoDeploySafe = false?");
  var_e0643153a905428 = function_1bafea5f97824c14(player, 0, 0, undefined, 0) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does parachute not autodeploy (autoDeploy = false, autoDeploySafe = false?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 449);
  autotests::function_6bea76bb2060a98a("Does parachute not autodeploy (autoDeploy = false, autoDeploySafe = false?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Does parachute not autodeploy at low height (autoDeploy = true, autoDeploySafe = false)?");
  var_e0643153a905428 = function_1bafea5f97824c14(player, 1, 0, function_45a146424b61cfff(), 0) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does parachute not autodeploy at low height (autoDeploy = true, autoDeploySafe = false)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 454);
  autotests::function_6bea76bb2060a98a("Does parachute not autodeploy at low height (autoDeploy = true, autoDeploySafe = false)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Does parachute autodeploy at low height (autoDeploy = true, autoDeploySafe = true)?");
  var_e0643153a905428 = function_1bafea5f97824c14(player, 1, 1, function_45a146424b61cfff(), 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does parachute autodeploy at low height (autoDeploy = true, autoDeploySafe = true)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 459);
  autotests::function_6bea76bb2060a98a("Does parachute autodeploy at low height (autoDeploy = true, autoDeploySafe = true)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  var_434354c168257ace = autotests::function_1539d7ad95693374("test_location_movement_mantle_small");
  endlocation = autotests::function_1539d7ad95693374("test_location_movement_mantle_end");
  autotests::function_4ddb63d6ba60493b("Does mantle work over small wall?");
  var_e0643153a905428 = function_6bdd6a618b503128(player, &function_1926dc1f7ff6bdc, var_434354c168257ace, endlocation, 2, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does mantle work over small wall?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 465);
  autotests::function_6bea76bb2060a98a("Does mantle work over small wall?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  var_7958ad284878d63f = autotests::function_1539d7ad95693374("test_location_movement_mantle_big");
  autotests::function_4ddb63d6ba60493b("Does hang and mantle work over big wall?");
  var_e0643153a905428 = function_6bdd6a618b503128(player, &function_1eb6c76ab64eb542, var_7958ad284878d63f, endlocation, 2, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does hang and mantle work over big wall?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 470);
  autotests::function_6bea76bb2060a98a("Does hang and mantle work over big wall?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  var_8e6e8759f022d769 = autotests::function_1539d7ad95693374("test_location_movement_mantle_too_big");
  autotests::function_4ddb63d6ba60493b("Does mantle not work over too big wall?");
  var_e0643153a905428 = function_6bdd6a618b503128(player, &function_2dd85eaaf1e712de, var_8e6e8759f022d769, endlocation, 2, 0) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does mantle not work over too big wall?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 474);
  autotests::function_6bea76bb2060a98a("Does mantle not work over too big wall?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);

  if(var_c53db1378fd55a3b.var_30550fdcb27cb179 && getdvarint(@ "hash_66151aafc2c16025", 0)) {
    function_e87d01151d788c41(player);
    autotests::function_4ddb63d6ba60493b("Does corner slicing left work?");
    var_e0643153a905428 = function_34467b70e5fed658(player, (0, 90, 0)) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does corner slicing left work?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 484);
    autotests::function_6bea76bb2060a98a("Does corner slicing left work?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
    autotests::function_4ddb63d6ba60493b("Does corner slicing right work?");
    var_e0643153a905428 = function_34467b70e5fed658(player, (0, 270, 0)) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does corner slicing right work?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 487);
    autotests::function_6bea76bb2060a98a("Does corner slicing right work?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
    function_afc91a82506c85dd(player);
  } else {
    autotests::function_9b1a7c6c9511053d("Corner slice tests skipped");
  }

  autotests::function_4ddb63d6ba60493b("Does sprint resume after sliding (enabled)?");
  var_e0643153a905428 = function_4989ecfa52884bde(player, (0, 0, 0), (0, 0, 0), 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does sprint resume after sliding (enabled)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 497);
  autotests::function_6bea76bb2060a98a("Does sprint resume after sliding (enabled)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Does sprint not resume after sliding (disabled)?");
  var_e0643153a905428 = function_4989ecfa52884bde(player, (0, 0, 0), (0, 0, 0), 0) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does sprint not resume after sliding (disabled)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 500);
  autotests::function_6bea76bb2060a98a("Does sprint not resume after sliding (disabled)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Can sprint bash through door (enabled)?");
  var_e0643153a905428 = function_3d629eb761b6d03a(player, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can sprint bash through door (enabled)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 503);
  autotests::function_6bea76bb2060a98a("Can sprint bash through door (enabled)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  autotests::function_4ddb63d6ba60493b("Can NOT sprint bash through door (disabled)?");
  var_e0643153a905428 = function_3d629eb761b6d03a(player, 0) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can NOT sprint bash through door (disabled)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 506);
  autotests::function_6bea76bb2060a98a("Can NOT sprint bash through door (disabled)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  function_4992a5c96668fadf(player);
  function_feca255249390518(player, lookangles, var_396757728673c88a, var_c53db1378fd55a3b);
}

function private function_feca255249390518(player, lookangles, var_396757728673c88a, var_c53db1378fd55a3b) {
  var_9f74b9a2a64df974 = [];

  if(var_c53db1378fd55a3b.var_370de931c7d93333) {
    var_9f74b9a2a64df974["forward_left"] = (0, 0, 0) + (0, 45, 0);
    var_9f74b9a2a64df974["forward"] = (0, 0, 0);
    var_9f74b9a2a64df974["left"] = (0, 90, 0);
    var_9f74b9a2a64df974["left_backward"] = (0, 90, 0) + (0, 45, 0);
    var_9f74b9a2a64df974["backward"] = (0, 180, 0);
    var_9f74b9a2a64df974["backward_right"] = (0, 180, 0) + (0, 45, 0);
    var_9f74b9a2a64df974["right"] = (0, 270, 0);
    var_9f74b9a2a64df974["right_forward"] = (0, 270, 0) + (0, 45, 0);
  } else {
    var_9f74b9a2a64df974["forward"] = (0, 0, 0);
    var_9f74b9a2a64df974["left"] = (0, 90, 0);
    var_9f74b9a2a64df974["right"] = (0, 270, 0);
    var_9f74b9a2a64df974["backward"] = (0, 180, 0);
  }

  foreach(name, var_dcc9bd26e4e6df53 in var_9f74b9a2a64df974) {
    autotests::function_4ddb63d6ba60493b("Sprinting player " + name + "?");
    var_e0643153a905428 = function_54fa30417988b87e(player, &is_sprinting, var_dcc9bd26e4e6df53, lookangles, undefined, var_396757728673c88a) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Sprinting player " + name + "?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 540);
    autotests::function_6bea76bb2060a98a("Sprinting player " + name + "?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
    var_59a5756abc30e310 = anglesToForward(var_dcc9bd26e4e6df53);
    var_f40547e1ff4abd72 = anglesToForward(lookangles);
    dot = vectordot(var_f40547e1ff4abd72, var_59a5756abc30e310);
    var_a15fbf07ce307e22 = dot < 0;
    var_5dc3346e36dad2c7 = dot == 0;

    if(var_a15fbf07ce307e22 || var_5dc3346e36dad2c7) {
      autotests::function_4ddb63d6ba60493b("Player cannot tac-sprint " + name + "?");
      var_e0643153a905428 = function_332b775e55d6e503(player, &function_23c85fa56ddd2efa, var_dcc9bd26e4e6df53, lookangles, undefined, var_396757728673c88a, undefined, undefined, 0) ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Player cannot tac-sprint " + name + "?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 551);
      autotests::function_6bea76bb2060a98a("Player cannot tac-sprint " + name + "?");
      autotests::function_fd908a9139754710(var_e0643153a905428);
    } else {
      var_defc3e34b56a50ec = abs(0.707106 - dot) < 1e-05;

      if(!var_defc3e34b56a50ec || 0) {
        autotests::function_4ddb63d6ba60493b("Tac-sprinting player " + name + "?");
        var_e0643153a905428 = function_332b775e55d6e503(player, &function_23c85fa56ddd2efa, var_dcc9bd26e4e6df53, lookangles, undefined, var_396757728673c88a) ?? 0;
        var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac-sprinting player " + name + "?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 561);
        autotests::function_6bea76bb2060a98a("Tac-sprinting player " + name + "?");
        autotests::function_fd908a9139754710(var_e0643153a905428);
      }
    }

    function_4992a5c96668fadf(player);
    autotests::function_4ddb63d6ba60493b("Diving player " + name + "?");
    var_e0643153a905428 = function_69854507d460df58(player, &function_78101ccaddb4a00a, var_dcc9bd26e4e6df53, lookangles, 1, var_396757728673c88a) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Diving player " + name + "?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 567);
    autotests::function_6bea76bb2060a98a("Diving player " + name + "?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
    autotests::function_4ddb63d6ba60493b("Sliding player " + name + "?");
    var_e0643153a905428 = function_7d2ab6ba8baba443(player, &function_f6c68b423a455057, var_dcc9bd26e4e6df53, lookangles, 1, var_396757728673c88a) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Sliding player " + name + "?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 570);
    autotests::function_6bea76bb2060a98a("Sliding player " + name + "?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    function_4992a5c96668fadf(player);
  }
}

function private function_2d8292c4f519d510(player, record) {
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  autotests::function_4ddb63d6ba60493b("Moving player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "walk_forward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Moving player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 582);
  autotests::function_6bea76bb2060a98a("Moving player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Moving player backward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 180, 0), "walk_backward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Moving player backward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 583);
  autotests::function_6bea76bb2060a98a("Moving player backward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Sprinting player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_54fa30417988b87e, &is_sprinting, (0, 0, 0), (0, 0, 0), "sprint_forward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Sprinting player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 584);
  autotests::function_6bea76bb2060a98a("Sprinting player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Sprinting player backward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_54fa30417988b87e, &is_sprinting, (0, 0, 0), (0, 180, 0), "sprint_backward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Sprinting player backward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 585);
  autotests::function_6bea76bb2060a98a("Sprinting player backward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Crouching player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_cb162fdf35c26f98, &function_b38ab4d2b3548520, (0, 0, 0), (0, 0, 0), "crouch_forward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crouching player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 586);
  autotests::function_6bea76bb2060a98a("Crouching player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Crouching player backward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_cb162fdf35c26f98, &function_b38ab4d2b3548520, (0, 0, 0), (0, 180, 0), "crouch_backward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Crouching player backward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 587);
  autotests::function_6bea76bb2060a98a("Crouching player backward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Prone crawling player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_a7e3a830887270f0, &function_b40079c14a48fc7b, (0, 0, 0), (0, 0, 0), "prone_forward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prone crawling player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 588);
  autotests::function_6bea76bb2060a98a("Prone crawling player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Prone crawling player backward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_a7e3a830887270f0, &function_b40079c14a48fc7b, (0, 0, 0), (0, 180, 0), "prone_backward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prone crawling player backward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 589);
  autotests::function_6bea76bb2060a98a("Prone crawling player backward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_c53db1378fd55a3b = function_6c01510e681b2a28(player.operatorcustomization.suit);

  if(!function_9ab9761f98e7b330(player, var_c53db1378fd55a3b)) {
    player allowsupersprint(1);
    player perk::giveperk("specialty_athletics");
    autotests::function_4ddb63d6ba60493b("Tac-sprinting player forward");
    var_e0643153a905428 = function_bd94145df6307f88(player, &function_332b775e55d6e503, &function_23c85fa56ddd2efa, (0, 0, 0), (0, 0, 0), "tac_sprint_forward") ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Tac-sprinting player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 598);
    autotests::function_6bea76bb2060a98a("Tac-sprinting player forward");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  autotests::function_4ddb63d6ba60493b("Sliding player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_7d2ab6ba8baba443, &function_f6c68b423a455057, (0, 0, 0), (0, 0, 0), "slide_forward", undefined, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Sliding player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 602);
  autotests::function_6bea76bb2060a98a("Sliding player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Sliding player backward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_7d2ab6ba8baba443, &function_f6c68b423a455057, (0, 0, 0), (0, 180, 0), "slide_backward", undefined, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Sliding player backward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 603);
  autotests::function_6bea76bb2060a98a("Sliding player backward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Diving player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_69854507d460df58, &function_78101ccaddb4a00a, (0, 0, 0), (0, 0, 0), "dive_forward", undefined, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Diving player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 606);
  autotests::function_6bea76bb2060a98a("Diving player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Diving player backward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_69854507d460df58, &function_78101ccaddb4a00a, (0, 0, 0), (0, 180, 0), "dive_backward", undefined, 1) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Diving player backward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 607);
  autotests::function_6bea76bb2060a98a("Diving player backward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Parachuting player in place");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_6946fba5c43965ef, &function_1dba1b3e3a594721, (0, 0, 0), (0, 0, 0), "parachute_in_place") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Parachuting player in place", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 610);
  autotests::function_6bea76bb2060a98a("Parachuting player in place");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Parachuting player forward");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_a917973180f10219, &function_1dba1b3e3a594721, (0, 0, 0), (0, 0, 0), "parachute_forward") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Parachuting player forward", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 611);
  autotests::function_6bea76bb2060a98a("Parachuting player forward");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Free fall player in place");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_bfc90a57778862b1, undefined, (0, 0, 0), "free_fall_in_place") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Free fall player in place", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 613);
  autotests::function_6bea76bb2060a98a("Free fall player in place");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Free fall player down");
  var_e0643153a905428 = function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_bfc90a57778862b1, (0, 0, 0), (85, 0, 0), "free_fall_down") ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Free fall player down", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_movement.gsc", 614);
  autotests::function_6bea76bb2060a98a("Free fall player down");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function private function_adf32b069b15ad3b(player, var_2f1b143da5a6098f) {
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  autotests_utility::flag_clear("stop_recording");
  level waittill(#"hash_a9e2cf5d71bf545b");
  autotests::function_9b1a7c6c9511053d("Recording started");
  var_239856786d737d39 = 0;
  averagespeed = 0;
  framecount = 1;
  starttime = gettime();

  while(true) {
    if(autotests_utility::flag("stop_recording")) {
      endtime = gettime();
      seconds = (endtime - starttime) / 1000;
      break;
    }

    speed = length(player getvelocity());
    averagespeed = (averagespeed * (framecount - 1) + speed) / framecount;
    framecount++;

    if(getdvarint(@ "hash_9ba60d8276f21e93", 0)) {
      println("<dev string:x24>" + speed + "<dev string:x47>" + averagespeed);
    }

    if(speed > var_239856786d737d39) {
      var_239856786d737d39 = speed;
    }

    waitframe();
  }

  averagespeed = round(averagespeed);
  var_239856786d737d39 = round(var_239856786d737d39);
  autotests::function_9b1a7c6c9511053d(var_2f1b143da5a6098f + " - " + "Average speed: " + averagespeed + ", Highest speed:" + var_239856786d737d39);
  autotests::function_9b1a7c6c9511053d("Seconds: " + seconds);
  function_b180831f84253854("average_speed_" + var_2f1b143da5a6098f, averagespeed);
  function_b180831f84253854("highest_speed_" + var_2f1b143da5a6098f, var_239856786d737d39);
}

function private function_b180831f84253854(var_f4a3f7407ab8c575, var_555b956c6153f5f7) {
  var_4c820e41a4a018e4 = level.autotests.var_2d8db9854390eecd.var_4c820e41a4a018e4 ?? [];
  level.autotests.var_2d8db9854390eecd.var_4c820e41a4a018e4[var_f4a3f7407ab8c575] = var_555b956c6153f5f7;
}

function private function_af2c90b242579a53(var_f4a3f7407ab8c575) {
  var_4c820e41a4a018e4 = level.autotests.var_2d8db9854390eecd.var_4c820e41a4a018e4;

  if(!var_4c820e41a4a018e4) {
    return [];
  }

  return var_4c820e41a4a018e4[var_f4a3f7407ab8c575];
}

function private function_bd94145df6307f88(player, var_afc45345556c8ab3, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_2f1b143da5a6098f, var_396757728673c88a, var_2e563682671db8cf, locationoverride) {
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  childthread[[var_afc45345556c8ab3]](player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, undefined, var_396757728673c88a, var_2e563682671db8cf, locationoverride, 1);
  function_adf32b069b15ad3b(player, var_2f1b143da5a6098f);
  function_4992a5c96668fadf(player);
}

function private function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570 = 1, var_396757728673c88a = 5, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d = 1) {
  self notify(#"hash_bacd75ce949f90bf");
  self endon(#"hash_bacd75ce949f90bf");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  level endon(#"stop_movement");

  if(!isDefined(startlocation)) {
    startlocation = function_cec3cd2b8ed2a234();
  }

  player setOrigin(startlocation);
  autotests_utility::flag_clear("movement_ended");
  player setplayerangles(lookangles);
  waitframe();
  player botclearscriptgoal();

  if(var_dcc9bd26e4e6df53) {
    player botsetscriptmove(var_dcc9bd26e4e6df53[1], var_396757728673c88a);
  }

  while(length(player getvelocity()) == 0) {
    waitframe();
  }

  level notify(#"hash_5f4a7011c68fff9e");

  if(var_df6f1081b2420570) {
    level notify(#"hash_a9e2cf5d71bf545b");
  }

  if(var_1eb21c6c806c259c) {
    thread function_b30ac8a8b4ef1af2(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, var_2e563682671db8cf, var_7cf9bdbc4bd15f1d);
  }

  wait var_396757728673c88a;

  if(var_1eb21c6c806c259c) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Movement condition met?", level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca, "scripts/autotests/mp/test_mp_movement.gsc", 765);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  player botclearscriptgoal();
  autotests_utility::flag_set("stop_recording");
  autotests_utility::flag_set("movement_ended");
}

function private function_54fa30417988b87e(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  player botpressbutton("sprint", var_396757728673c88a);
  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d);
}

function private function_332b775e55d6e503(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  thread function_d838cae49e31651c(player);
  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d);
  level notify(#"hash_dd44d963ef795eae");
}

function private function_cb162fdf35c26f98(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  player botsetstance("crouch");
  timeouttime = gettime() + 1000;

  while(gettime() < timeouttime && player getstance() != "crouch") {
    waitframe();
  }

  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d);
}

function private function_a7e3a830887270f0(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  player botsetstance("prone");
  timeouttime = gettime() + 1000;

  while(gettime() < timeouttime && player getstance() != "prone") {
    waitframe();
  }

  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d);
}

function private function_7d2ab6ba8baba443(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  thread function_caf9cbc6fcfda7c1(player, "slide", "on_slide_end", &function_dbf4d6b94d62ce93, var_2e563682671db8cf);
  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d);
  level notify(#"on_slide_end");
}

function private function_dbf4d6b94d62ce93(player) {
  return player issprintsliding();
}

function private function_69854507d460df58(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  thread function_caf9cbc6fcfda7c1(player, "dtp", "on_dive_end", &function_76f7c92a431759c, var_2e563682671db8cf);
  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d);
  level notify(#"on_dive_end");
}

function private function_76f7c92a431759c(player) {
  return player isdiving();
}

function private function_6946fba5c43965ef(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation, var_7cf9bdbc4bd15f1d) {
  level endon(#"stop_movement");

  if(!isDefined(startlocation)) {
    startlocation = function_9c0b0da75c841684();
  }

  player setOrigin(startlocation);
  player setplayerangles(lookangles);

  while(!player isparachuting()) {
    player namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", undefined, 0.1, undefined, 1);
  }

  level notify(#"hash_a9e2cf5d71bf545b");
  thread function_b30ac8a8b4ef1af2(player, var_1eb21c6c806c259c, var_2e563682671db8cf, var_dcc9bd26e4e6df53);
  wait var_396757728673c88a;
  autotests_utility::flag_set("stop_recording");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Movement condition met?", level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca, "scripts/autotests/mp/test_mp_movement.gsc", 858);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_a917973180f10219(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation = function_9c0b0da75c841684(), var_7cf9bdbc4bd15f1d) {
  player setOrigin(startlocation);

  if(!player isparachuting()) {
    player namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", undefined, 0.1, undefined, 1);
  }

  while(!player isparachuting()) {
    player namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", undefined, 0.1, undefined, 1);
  }

  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, player.origin, var_7cf9bdbc4bd15f1d);
}

function private function_bff47da03bfda668(player, var_1eb21c6c806c259c, var_dcc9bd26e4e6df53, lookangles, var_df6f1081b2420570, var_396757728673c88a, var_2e563682671db8cf, startlocation = function_9c0b0da75c841684(), var_7cf9bdbc4bd15f1d) {
  player setOrigin(startlocation);
  player setplayerangles(lookangles);

  while(!player isparachuting()) {
    player namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", undefined, 0.1, undefined, 1);
  }

  wait 1;

  while(player isparachuting()) {
    player namespace_7f6baf0172616aef::function_aaa2288bee31d766("cut_chute", undefined, 0.1, undefined, 1);
  }

  level notify(#"hash_a9e2cf5d71bf545b");

  if(var_1eb21c6c806c259c) {
    thread function_b30ac8a8b4ef1af2(player, var_1eb21c6c806c259c, var_2e563682671db8cf, var_dcc9bd26e4e6df53, var_7cf9bdbc4bd15f1d);
  }

  wait var_396757728673c88a;
  autotests_utility::flag_set("stop_recording");

  if(var_1eb21c6c806c259c) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Movement condition met?", level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca, "scripts/autotests/mp/test_mp_movement.gsc", 911);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_caf9cbc6fcfda7c1(player, var_e67114ae18d82fe1, endonstring, var_d4613e20ab6718ff, var_5b86f22c1ffdd268) {
  self notify(#"hash_4f0f62e400ba7214");
  self endon(#"hash_4f0f62e400ba7214");
  level endon(endonstring);
  level waittill(#"hash_5f4a7011c68fff9e");
  player botpressbutton("sprint", 1);
  var_5b51c2afc543a94 = undefined;
  var_c24027396ffa525a = 0;

  while(true) {
    velocity = length(player getvelocity());

    if(velocity > 0 && var_5b51c2afc543a94 == velocity) {
      var_c24027396ffa525a++;

      if(var_c24027396ffa525a >= 3) {
        println("<dev string:x58>" + var_e67114ae18d82fe1);
        break;
      }
    } else {
      var_c24027396ffa525a = 0;
    }

    var_5b51c2afc543a94 = velocity;
    waitframe();
  }

  player botpressbutton(var_e67114ae18d82fe1, 0.1);
  var_dc389cdf4f957745 = 0;

  while(true) {
    if(!var_dc389cdf4f957745 && [[var_d4613e20ab6718ff]](player)) {
      level notify(#"special_action_started");
      level notify(#"hash_a9e2cf5d71bf545b");
      var_dc389cdf4f957745 = 1;
      continue;
    }

    if(var_dc389cdf4f957745 && ![[var_d4613e20ab6718ff]](player)) {
      level notify(#"special_action_done");
      autotests_utility::flag_set("stop_recording");
      break;
    }

    waitframe();
  }

  if(var_5b86f22c1ffdd268) {
    level notify(#"stop_movement");
  }
}

function private function_b30ac8a8b4ef1af2(player, function, var_dcc9bd26e4e6df53, var_2e563682671db8cf, var_7cf9bdbc4bd15f1d = 1) {
  self notify(#"hash_f4b01ce21ee90df6");
  self endon(#"hash_f4b01ce21ee90df6");
  level endon(#"movement_ended");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca = !var_7cf9bdbc4bd15f1d;

  while(true) {
    result = [[function]](player, var_dcc9bd26e4e6df53);

    if(result) {
      level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca = var_7cf9bdbc4bd15f1d;

      if(var_2e563682671db8cf) {
        level notify(#"stop_movement");
        autotests_utility::flag_set("stop_recording");
        autotests_utility::flag_set("movement_ended");
      }

      break;
    }

    waitframe();
  }
}

function private function_d838cae49e31651c(player) {
  level endon(#"hash_dd44d963ef795eae");
  level waittill(#"hash_5f4a7011c68fff9e");
  player botpressbutton("sprint", 1);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Sprint began?", player, ["sprint_begin"], 1, "scripts/autotests/mp/test_mp_movement.gsc", 1020);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player botclearbutton("sprint");
  waitframe();
  player botpressbutton("sprint", 1);
}

function private function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53) {
  velocity = vectorNormalize(player getvelocity());

  if(velocity == (0, 0, 0)) {
    return false;
  }

  var_59a5756abc30e310 = vectorNormalize(anglesToForward(var_dcc9bd26e4e6df53));
  dot = vectordot(velocity, var_59a5756abc30e310);
  return dot > 0.98;
}

function private function_4254c1937289c072(player, var_dcc9bd26e4e6df53) {
  return player getstance() == "stand" && !player issupersprinting() && !player issprinting() && !player issprintsliding() && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private function_23c85fa56ddd2efa(player, var_dcc9bd26e4e6df53) {
  return player issupersprinting() && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private is_sprinting(player, var_dcc9bd26e4e6df53) {
  return player issprinting() && !player issupersprinting() && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private function_f6c68b423a455057(player, var_dcc9bd26e4e6df53) {
  return player issprintsliding() && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private function_b38ab4d2b3548520(player, var_dcc9bd26e4e6df53) {
  return player getstance() == "crouch" && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private function_b40079c14a48fc7b(player, var_dcc9bd26e4e6df53) {
  return player getstance() == "prone" && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private function_78101ccaddb4a00a(player, var_dcc9bd26e4e6df53) {
  return player isdiving() && function_b8d39983f98c8194(player, var_dcc9bd26e4e6df53);
}

function private function_1dba1b3e3a594721(player, var_dcc9bd26e4e6df53) {
  return player isparachuting();
}

function private function_bfc90a57778862b1(player, var_dcc9bd26e4e6df53) {
  return player isinfreefall();
}

function private function_a463a964e0bf9bed(player, var_dcc9bd26e4e6df53) {
  return player isonground();
}

function private function_fe6921ad66a74dfb(player, var_dcc9bd26e4e6df53) {
  return player ismantling();
}

function private function_1eb6c76ab64eb542(player, var_dcc9bd26e4e6df53) {
  return player ismantling() && player ishanging();
}

function private function_1926dc1f7ff6bdc(player, var_dcc9bd26e4e6df53) {
  return player ismantling() && !player ishanging();
}

function private function_2dd85eaaf1e712de(player, var_dcc9bd26e4e6df53) {
  return player ismantling() || player ishanging();
}

function private function_87264537c9609cf0(player, var_dcc9bd26e4e6df53) {
  return abs(player function_6549f6483c9b151f()) > 0;
}

function private function_14b4769a55572d01(player) {
  self notify(#"hash_4698ca96a0aade67");
  self endon(#"hash_4698ca96a0aade67");
  level endon(#"hash_f79c20ca926405c1");

  while(true) {
    player refreshsprinttime();
    wait 0.1;
  }
}

function private function_3e2828c9ac3a8e85(player) {}

function private function_c4f3f5d407b87716(player, var_336fdb9a6b543694) {
  level notify(#"hash_f79c20ca926405c1");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player has infinite tac sprint with melee perk?", isDefined(player.perks["specialty_melee_infinite_tac_sprint"]), "scripts/autotests/mp/test_mp_movement.gsc", 1146);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(var_336fdb9a6b543694) {
    function_e87d01151d788c41(player);
    player perk::giveperk("specialty_athletics");
  }

  var_396757728673c88a = player function_1c6d288085be8e40() / 1000 + 1;
  function_332b775e55d6e503(player, undefined, (0, 0, 0), (0, 0, 0), undefined, var_396757728673c88a);
  var_72d311de6e75f491 = player getsprintmeterfraction() == 0;

  if(var_336fdb9a6b543694) {
    player perk::removeperk("specialty_athletics");
    function_afc91a82506c85dd(player);
  }

  thread function_14b4769a55572d01(player);
  return var_72d311de6e75f491 ? 1 : 0;
}

function private function_fa7cd85990484284(player) {
  level notify(#"hash_f79c20ca926405c1");
  function_e87d01151d788c41(player);
  var_396757728673c88a = player function_1c6d288085be8e40() / 1000 + 1;
  function_332b775e55d6e503(player, &function_23c85fa56ddd2efa, (0, 0, 0), (0, 0, 0), undefined, var_396757728673c88a);
  var_72d311de6e75f491 = player getsprintmeterfraction() == 0;
  thread function_14b4769a55572d01(player);
  function_afc91a82506c85dd(player);
  return var_72d311de6e75f491 ? 0 : 1;
}

function private function_53129c64b675501a(player, var_afc45345556c8ab3, var_1eb21c6c806c259c, var_c673f187ce20dbe1, var_396757728673c88a, var_2e563682671db8cf, var_7cf9bdbc4bd15f1d) {
  if(var_c673f187ce20dbe1) {
    player perk::giveperk("specialty_gungho");
  }

  autotests_utility::flag_clear("reload_finished");
  weapon = function_e87d01151d788c41(player);
  thread[[var_afc45345556c8ab3]](player, undefined, (0, 0, 0), (0, 0, 0), undefined, var_396757728673c88a, var_2e563682671db8cf, undefined, var_7cf9bdbc4bd15f1d);
  level waittill(#"hash_5f4a7011c68fff9e");
  function_b30ac8a8b4ef1af2(player, var_1eb21c6c806c259c, (0, 0, 0), var_2e563682671db8cf, 1);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player started movement?", level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca, "scripts/autotests/mp/test_mp_movement.gsc", 1213);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  ammoclip = player getweaponammoclip(weapon);
  player setweaponammoclip(weapon, ammoclip - 1);
  player forcereloading();
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Reload started?", player, ["reload_start"], 1, "scripts/autotests/mp/test_mp_movement.gsc", 1218);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  while(true) {
    if(autotests_utility::flag("movement_ended") || autotests_utility::flag("reload_finished")) {
      break;
    }

    if(![[var_1eb21c6c806c259c]](player, (0, 0, 0))) {
      var_3927d7f5393a7cca = 1;
      break;
    }

    waitframe();
  }

  player perk::removeperk("specialty_gungho");
  var_c827cc0689553b79 = autotests_utility::flag("reload_finished");
  autotests_utility::flag_wait_or_timeout("reload_finished", 3);

  if(var_7cf9bdbc4bd15f1d) {
    return (!var_3927d7f5393a7cca && var_c827cc0689553b79 ? 0 : 1);
  }

  return var_3927d7f5393a7cca && !var_c827cc0689553b79 ? 0 : 1;
}

function private function_f874d85e847747a9(player, var_396757728673c88a) {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  player equipment_mp::giveequipment(bundle.fragref, "primary");
  function_62fbc236b98afdf5(player, var_396757728673c88a);
  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "without_gungho", var_396757728673c88a);
  player perk::giveperk("specialty_gungho");
  function_62fbc236b98afdf5(player, var_396757728673c88a);
  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "with_gungho", var_396757728673c88a);
  player perk::removeperk("specialty_gungho");
  var_69462aea15f2a349 = function_af2c90b242579a53("highest_speed_" + "without_gungho");
  var_3ce09847ff927f37 = function_af2c90b242579a53("highest_speed_" + "with_gungho");
  var_63a718d91714219d = autotests::function_e5040106e5cc1c59("Max speed higher with gungho?", var_3ce09847ff927f37, var_69462aea15f2a349, "scripts/autotests/mp/test_mp_movement.gsc", 1269);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_62fbc236b98afdf5(player, var_396757728673c88a) {
  self notify(#"hash_6fe6f223dc8b6011");
  self endon(#"hash_6fe6f223dc8b6011");
  player botpressbutton("lethal", var_396757728673c88a);
}

function private function_3974e8f0122a54d0(player, var_396757728673c88a, var_2e563682671db8cf) {
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);

  if(!isDefined(startlocation)) {
    startlocation = function_cec3cd2b8ed2a234();
  }

  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(startlocation + (1000, 1000, 0), (0, 90, 0));
  enemybot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Enemy bot spawned?", enemybot, "scripts/autotests/mp/test_mp_movement.gsc", 1287);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player perk::giveperk("specialty_resolute");
  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "without_resolute", var_396757728673c88a, var_2e563682671db8cf, undefined);
  player dodamage(1, enemybot.origin, enemybot, enemybot);
  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "with_resolute", var_396757728673c88a, var_2e563682671db8cf, undefined);
  namespace_7f6baf0172616aef::kick_all_bots();
  player perk::removeperk("specialty_resolute");
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 1);
  var_bceb66c3df9691c8 = function_af2c90b242579a53("highest_speed_" + "without_resolute");
  var_e4c2b0911b5fa882 = function_af2c90b242579a53("highest_speed_" + "with_resolute");
  var_63a718d91714219d = autotests::function_e5040106e5cc1c59("Max speed higher with resolute?", var_e4c2b0911b5fa882, var_bceb66c3df9691c8, "scripts/autotests/mp/test_mp_movement.gsc", 1301);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_decbedbff8fb083a(player, var_396757728673c88a, var_2e563682671db8cf) {
  autotests::function_236bde2f214dc486(@ "hash_5c784f7a2a4d3851", 0);
  var_69e6105cdad13539 = level.dev_activities["gas_pocket"].prefabstruct.origin;
  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "without_irradiated", var_396757728673c88a, var_2e563682671db8cf, var_69e6105cdad13539);
  player perk::giveperk("specialty_outlander");
  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "with_irradiated", var_396757728673c88a, var_2e563682671db8cf, var_69e6105cdad13539);
  player perk::removeperk("specialty_outlander");
  autotests::function_1f841b1eb655a0c3(@ "hash_5c784f7a2a4d3851");
  var_2c57e30b2b09cf92 = function_af2c90b242579a53("highest_speed_" + "without_irradiated");
  var_33a7611d8bf6e750 = function_af2c90b242579a53("highest_speed_" + "with_irradiated");
  var_63a718d91714219d = autotests::function_e5040106e5cc1c59("Max speed higher with irradiated?", var_33a7611d8bf6e750, var_2c57e30b2b09cf92, "scripts/autotests/mp/test_mp_movement.gsc", 1324);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_91b18b7a0966818d(player, var_396757728673c88a, var_2e563682671db8cf) {
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);

  if(!isDefined(startlocation)) {
    startlocation = function_cec3cd2b8ed2a234();
  }

  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(startlocation + (1000, 1000, 0), (0, 90, 0));
  enemybot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, botdata);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Enemy bot spawned?", enemybot, "scripts/autotests/mp/test_mp_movement.gsc", 1337);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 1;
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  equipmentinfo = weapon::getequipmenttableinfo(bundle.fragref);
  fusetime = getgrenadefusetime(equipmentinfo.objweapon) / 1000;
  player.health = player.maxhealth;
  player setOrigin(startlocation);
  enemybot setOrigin(startlocation - (0, 800, 0));
  targetangles = vectortoangles(player.origin - enemybot.origin - (0, 0, 100));
  enemybot setplayerangles(targetangles);
  player setplayerangles(targetangles * -1);
  enemybot equipment_mp::giveequipment(bundle.fragref, "primary");
  enemybot equipment_mp::setequipmentammo(bundle.fragref, 2);
  wait 0.5;
  enemybot botpressbutton("lethal", 0.1);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Grenade thrown?", enemybot, ["grenade_fire"], 1, "scripts/autotests/mp/test_mp_movement.gsc", 1357);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  totalhealth = player.health + player.armorhealth;
  wait fusetime;
  var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Grenade damaged player?", player.health + player.armorhealth, totalhealth, "scripts/autotests/mp/test_mp_movement.gsc", 1361);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "without_grenadier", var_396757728673c88a, var_2e563682671db8cf);
  player.health = player.maxhealth;
  player setOrigin(startlocation);
  enemybot setOrigin(startlocation - (0, 800, 0));
  enemybot setplayerangles(targetangles);
  player setplayerangles(targetangles * -1);
  enemybot perk::giveperk("specialty_grenadier");
  enemybot botpressbutton("lethal", 0.1);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Grenade thrown?", enemybot, ["grenade_fire"], 1, "scripts/autotests/mp/test_mp_movement.gsc", 1373);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  totalhealth = player.health + player.armorhealth;
  wait fusetime;
  var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Grenade damaged player?", player.health + player.armorhealth, totalhealth, "scripts/autotests/mp/test_mp_movement.gsc", 1377);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_bd94145df6307f88(player, &function_b5eb5bf3a5c394a5, &function_4254c1937289c072, (0, 0, 0), (0, 0, 0), "with_grenadier", var_396757728673c88a, var_2e563682671db8cf);
  namespace_7f6baf0172616aef::kick_all_bots();
  player perk::removeperk("specialty_grenadier");
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 1);
  var_2543b0d2069841c0 = function_af2c90b242579a53("highest_speed_" + "without_grenadier");
  var_dc7857c5ed83968a = function_af2c90b242579a53("highest_speed_" + "with_grenadier");
  var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Max speed lower with grenadier?", var_dc7857c5ed83968a, var_2543b0d2069841c0, "scripts/autotests/mp/test_mp_movement.gsc", 1386);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_6bdd6a618b503128(player, var_1eb21c6c806c259c, startlocation, endlocation, var_396757728673c88a, var_7cf9bdbc4bd15f1d) {
  direction = endlocation - startlocation;
  yaw = vectortoyaw(direction);
  angles = (yaw, 0, 0);
  player thread namespace_7f6baf0172616aef::function_aaa2288bee31d766("jump", 0, undefined, 1);
  function_b5eb5bf3a5c394a5(player, var_1eb21c6c806c259c, angles, angles, undefined, var_396757728673c88a, undefined, startlocation, var_7cf9bdbc4bd15f1d);
}

function private function_1bafea5f97824c14(player, var_66f5d9c453f000ce, var_1e49a42318a94e17, startlocation, var_7cf9bdbc4bd15f1d) {
  player function_349ee393ea6dba7e("parachute_auto_deploy_safe_jump", var_1e49a42318a94e17);
  player function_349ee393ea6dba7e("parachute_auto_deploy_disable", !var_66f5d9c453f000ce);

  if(!isDefined(startlocation)) {
    startlocation = function_9c0b0da75c841684();
  }

  thread function_b5eb5bf3a5c394a5(player, &function_1dba1b3e3a594721, (0, 0, 0), (85, 0, 0), undefined, 20, 1, startlocation, var_7cf9bdbc4bd15f1d);
  level waittill(#"hash_5f4a7011c68fff9e");

  while(true) {
    if(autotests_utility::flag("movement_ended") || player isonground()) {
      break;
    }

    waitframe();
  }

  return level.autotests.var_2d8db9854390eecd.var_1c5b370aff94a3ca ? 0 : 1;
}

function private function_98ea8ae1d0597ac2(player, var_66f5d9c453f000ce, var_1e49a42318a94e17, var_7cf9bdbc4bd15f1d) {
  player function_349ee393ea6dba7e("parachute_auto_deploy_safe_jump", var_1e49a42318a94e17);
  player function_349ee393ea6dba7e("parachute_auto_deploy_disable", !var_66f5d9c453f000ce);
  location = function_9c0b0da75c841684();
  function_bff47da03bfda668(player, undefined, (0, 0, 0), (0, 0, 0), undefined, 0.1, 0, location, 1);
  return function_1bafea5f97824c14(player, var_66f5d9c453f000ce, var_1e49a42318a94e17, player.origin, var_7cf9bdbc4bd15f1d);
}

function private function_34467b70e5fed658(player, var_dcc9bd26e4e6df53) {
  player playerexitautopilotmode();
  location = autotests::function_1539d7ad95693374("test_location_movement_mantle_too_big");
  player setOrigin(location);
  player setplayerangles((0, 0, 0));
  waitframe();
  movementdir = anglesToForward(var_dcc9bd26e4e6df53);
  timer = gettime() + 5000;
  player setvelocity(movementdir * 500);

  while(gettime() < timer) {
    if(function_87264537c9609cf0(player, var_dcc9bd26e4e6df53)) {
      successful = 1;
      break;
    }

    waitframe();
  }

  player function_ffb0711adb6d8d0d();
  return successful ? 0 : 1;
}

function private function_4989ecfa52884bde(player, var_dcc9bd26e4e6df53, lookangles, var_7cf9bdbc4bd15f1d) {
  player function_349ee393ea6dba7e("sprint_restore", var_7cf9bdbc4bd15f1d);
  player function_349ee393ea6dba7e("slide_to_sprint", var_7cf9bdbc4bd15f1d);
  thread function_7d2ab6ba8baba443(player, undefined, var_dcc9bd26e4e6df53, lookangles, 0, 5, 0, undefined, var_7cf9bdbc4bd15f1d);
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Slide started", level, ["special_action_started"], 2, "scripts/autotests/mp/test_mp_movement.gsc", 1484);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player botclearbutton("sprint");
  var_63a718d91714219d = autotests::function_5a83667c07051e27("Slide ended", level, ["special_action_done"], 2, "scripts/autotests/mp/test_mp_movement.gsc", 1487);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_15d34ff7168e61a5 = 0;

  while(true) {
    if(autotests_utility::flag("movement_ended")) {
      break;
    }

    if(player issprinting()) {
      var_15d34ff7168e61a5 = 1;
      break;
    }

    waitframe();
  }

  return var_15d34ff7168e61a5 == var_7cf9bdbc4bd15f1d ? 0 : 1;
}

function private function_3d629eb761b6d03a(player, var_7cf9bdbc4bd15f1d) {
  player function_349ee393ea6dba7e("auto_door_bash", var_7cf9bdbc4bd15f1d);
  playerspawn = level.dev_activities["door"].prefabstruct.origin;
  player setOrigin(playerspawn);
  door = getentitylessscriptablearray(undefined, undefined, playerspawn, 100, "door")[0];
  state = door getscriptablepartstate("door");

  if(state != "closed") {
    door function_e3fcde595da2ca5f(player);
  }

  starttime = gettime();

  while(!(door.angles == (0, 0, 0))) {
    waitframe();

    if(gettime() - starttime > 2000) {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6("Door is shut?", 0, "scripts/autotests/mp/test_mp_movement.gsc", 1524);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      return;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Door is shut?", 1, "scripts/autotests/mp/test_mp_movement.gsc", 1524);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  doorforward = anglesToForward(door.angles);
  useposition = door function_4951de6fef532028("door") + doorforward * -20;
  movementdir = useposition - playerspawn;
  angles = (0, vectortoyaw(movementdir), 0);
  thread function_54fa30417988b87e(player, &is_sprinting, angles, angles, 0, 2, 0, playerspawn, 1);
  thread function_41424ccdffcb694e(player);
  isstuck = level utility::waittill_any_in_array_or_timeout(["is_stuck"], 2) != "timeout";
  level notify(#"hash_e3f58be7b533a87b");
  return isstuck != var_7cf9bdbc4bd15f1d ? 0 : 1;
}

function private function_41424ccdffcb694e(player) {
  level endon(#"hash_e3f58be7b533a87b");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  level waittill(#"hash_5f4a7011c68fff9e");
  var_7010f6de397f83e8 = 0;

  while(true) {
    velocity = player getvelocity();

    if(velocity == (0, 0, 0)) {
      var_7010f6de397f83e8++;

      if(var_7010f6de397f83e8 >= 30) {
        level notify(#"is_stuck");
        break;
      }
    } else {
      var_7010f6de397f83e8 = 0;
    }

    waitframe();
  }
}

function private function_9ab9761f98e7b330(player, var_c53db1378fd55a3b) {
  return !level.disablesupersprint && (var_c53db1378fd55a3b.var_7bdfe43bd1a2d90c || isDefined(player.perks["specialty_supersprint"]));
}