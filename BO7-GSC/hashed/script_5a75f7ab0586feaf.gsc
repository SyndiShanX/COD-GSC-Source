/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a75f7ab0586feaf.gsc
**********************************************/

#using script_13ed6c5090be436c;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\weapon;
#using scripts\mp\utility\game_utility;

#namespace test_mp_cod_weapons_sweep_perf;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_4004c687c2b94220(#"hash_b8cdae606e5432fa", &function_4b2cf533c64e04a0, &function_749fab9fb8e11de7, &setup, &cleanup, 0, &parameterize, &function_b0bfee9cf7345bd8);
}

function function_4b2cf533c64e04a0(bundle) {
  return isDefined(bundle.scriptfilename) && issubstr(bundle.scriptfilename, "test_mp_cod_weapons_sweep_perf");
}

function private function_b0bfee9cf7345bd8() {
  return ["weaponblueprint"];
}

function private parameterize(datasets) {
  var_cd2d2e66081987d7 = [];

  if(!isDefined(level.weaponmapdata)) {
    return var_cd2d2e66081987d7;
  }

  var_15dd55f313034f43 = namespace_918d6135f39a8e07::function_b1e78006d75ee4f3(&namespace_918d6135f39a8e07::function_5b69f10049eb1449);

  foreach(weapon in var_15dd55f313034f43) {
    rootname = weapon::getweaponrootname(weapon);
    blueprints = getweaponblueprintnames(weapon);

    if(blueprints.size == 0) {
      var_cd2d2e66081987d7[var_cd2d2e66081987d7.size] = rootname + "$" + 0;
      continue;
    }

    foreach(var_249383f624f5ada3, variantid in blueprints) {
      if(namespace_918d6135f39a8e07::function_1c6ae705f220dfb5().size > 0) {
        if(!namespace_918d6135f39a8e07::function_e86f9992269514eb(var_249383f624f5ada3, namespace_918d6135f39a8e07::function_1c6ae705f220dfb5())) {
          continue;
        }
      }

      var_cd2d2e66081987d7[var_cd2d2e66081987d7.size] = rootname + "$" + variantid;
    }
  }

  return var_cd2d2e66081987d7;
}

function private cleanup() {
  if(level.autotests.var_2d8db9854390eecd.var_954f811741e9c5e7) {
    function_3abe1f9532a7887b("capture_perf_force_finish");
    wait 1;
  }

  setDvar(@ "hash_1a0424526eddd43", 0);
  setDvar(@ "hash_ebd98e5eecc1322b", 1);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  var_c584e1e56d759ed9 = getdvarint(@ "br_minplayers", 0);

  if(var_c584e1e56d759ed9 < 3) {
    setDvar(@ "br_minplayers", 3);
  }

  player = autotests_utility_player::get_player();
  player function_ffb0711adb6d8d0d();

  if(game_utility::getmapname() == "mp_t10_mtx_capture") {
    player setOrigin((-21, -648, 42));
    player setplayerangles((0, 90, 0));
    wait 2;
  }

  var_55507fd74ecdb6a4 = getDvar(@ "hash_24647fd862aeee10");

  if(var_55507fd74ecdb6a4.size > 0) {
    level.autotests.var_2d8db9854390eecd.var_954f811741e9c5e7 = 1;
  }

  if(level.autotests.var_2d8db9854390eecd.var_954f811741e9c5e7) {
    function_3abe1f9532a7887b("r_gpuTimers 2");
    function_3abe1f9532a7887b("r_gpShowStats 1");
  }

  autotests::function_236bde2f214dc486(@ "r_mbenable", "off");
  autotests::function_236bde2f214dc486(@ "cg_draw2d", 0);
  autotests::function_236bde2f214dc486(@ "cg_drawfps", 0);
  autotests::function_236bde2f214dc486(@ "hash_db628cbef70002ae", 0);
  autotests::function_236bde2f214dc486(@ "hash_1c7ec136165116b7", 0);
  autotests::function_236bde2f214dc486(@ "hash_c11db9baa9e5bc9b", 1);
  level.timelimit = 0;
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 400);
  player setplayerangles(vectortoangles(botdata.origin - player.origin + (0, 0, -15)));
  level.autotests.var_2d8db9854390eecd.playerangles = player getplayerangles();
  player.maxhealth = 30000;
  player.health = 30000;
  return true;
}

function function_749fab9fb8e11de7() {
  autotests::function_e5041006e5cc3d56("Has at least 1 parameter?", self.parameters.size, 1, "scripts/autotests/mp/test_mp_cod_weapons_sweep_perf.gsc", 142);
  player = autotests_utility_player::get_player();

  if(self.parameters.size == 1) {
    var_23986f5ff3f49f24 = self.parameters[0];
    weaponname = namespace_918d6135f39a8e07::function_df8366343ba303ce(var_23986f5ff3f49f24);
    variant = namespace_918d6135f39a8e07::function_3d7814ac5020182(var_23986f5ff3f49f24);
    autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Found variant from single input parameter?", variant, "scripts/autotests/mp/test_mp_cod_weapons_sweep_perf.gsc", 151));
  } else {
    weaponname = self.parameters[0];
    variantid = int(self.parameters[1]);
    variant = namespace_918d6135f39a8e07::function_621215cb1817ee55(weaponname, variantid);
    autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Found variant from weaponname + variantID?", variant, "scripts/autotests/mp/test_mp_cod_weapons_sweep_perf.gsc", 158));
  }

  function_ec71ecc8a4ff1e9f(player, level.autotests.var_2d8db9854390eecd.playerangles, weaponname, variant);
}

function private function_ec71ecc8a4ff1e9f(player, angles, weaponname, variant) {
  hashstring = string(variant.var_249383f624f5ada3);
  hashstring = getsubstr(hashstring, 3, hashstring.size - 1);
  variantname = weaponname + "_hash_" + hashstring + "_id_" + string(variant.variantid);
  autotests::function_6e935ecca01c86b3(variantname);
  autotests::function_d84657f448aaeef6("New weapon variant " + variantname, 1, "scripts/autotests/mp/test_mp_cod_weapons_sweep_perf.gsc", 175);
  waitframe();
  player setplayerangles(angles);
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "sweep");
  player function_82c00c149988c506(namespace_918d6135f39a8e07::function_6dda5420f89b8cef(weapon::getweaponrootname(weaponname), variant.variantid, istrue(level.nightmap)), 0);
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "sweep");
  autotests::function_6e935ecca01c86b3("");
}

function private function_82c00c149988c506(weapon, var_4538bfa1397d4028) {
  self takeweapon(self getcurrentweapon());
  wait 1;
  self giveweapon(weapon);
  self switchtoweaponimmediate(weapon);
  wait 1;
  var_954f811741e9c5e7 = level.autotests.var_2d8db9854390eecd.var_954f811741e9c5e7;

  if(var_954f811741e9c5e7) {
    function_3abe1f9532a7887b("capture_perf_current_camera " + autotests::function_3a9474f36bbd95bf());
  }

  wait 1;
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "inspect");
  function_b33f19c550e19acb();
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "inspect");
  wait 1;
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "ads");
  function_be5501b9fb85cdaf(2);
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "ads");
  var_6528268fd931e11f = self getweaponammoclip(weapon);
  var_9fb70ab0f549a7b3 = self getweaponammostock(weapon);
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "shootPrimaryWeapon");
  shootPrimaryWeapon(2);
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "shootPrimaryWeapon");
  wait 1;
  autotests::function_5b8cb4c1e1344b52(autotests::function_3a9474f36bbd95bf(), "reloadPrimaryWeapon");
  reloadPrimaryWeapon();
  autotests::function_d2beb5130405ff37(autotests::function_3a9474f36bbd95bf(), "reloadPrimaryWeapon");
  wait 1;
}

function private function_b33f19c550e19acb() {
  self forceweaponinspect();
  wait 1;

  while(self function_985124b0e1e74f2e()) {
    waitframe();
  }
}

function private function_be5501b9fb85cdaf(duration = 2) {
  self botpressbutton("ADS", duration);
  wait duration;
}

function private shootPrimaryWeapon(duration = 2) {
  self startforcedfire();
  wait duration;
  self stopforcedfire();
  wait 1;
}

function private reloadPrimaryWeapon() {
  self forcereloading();
  wait 0.5;

  while(self isreloading()) {
    waitframe();
  }

  waitframe();
}