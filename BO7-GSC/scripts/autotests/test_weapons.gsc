/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_weapons.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;

#namespace test_weapons;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_weapons.gsc", #"GP", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  player = autotests_utility_player::get_player();
  weapons = player function_f251961fba0e40e9();

  if(weapons.size == 0) {
    return 1;
  }

  var_3732721b1eb2e4d = bundle.var_5b7d6173c464c345 ?? 3;

  if(var_3732721b1eb2e4d > 0) {
    autotests::function_4ddb63d6ba60493b("Can shoot primary weapon?");
    var_e0643153a905428 = player function_1d0a72d10667e43a(var_3732721b1eb2e4d, weapons) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Can shoot primary weapon?", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_weapons.gsc", 36);
    autotests::function_6bea76bb2060a98a("Can shoot primary weapon?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  if(bundle.var_670e51decb9522ef) {
    autotests::function_4ddb63d6ba60493b("Check ammo consumption");
    var_e0643153a905428 = player function_670e51decb9522ef(weapons) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Check ammo consumption", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_weapons.gsc", 41);
    autotests::function_6bea76bb2060a98a("Check ammo consumption");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }
}

function private function_f251961fba0e40e9() {
  weapons = [];

  foreach(weapon in self.primaryweapons) {
    if(weapon.damagemodcategory != #"melee" && weapon.classname != "fist") {
      weapons[weapons.size] = weapon;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("There are weapons to shoot.", weapons.size != 0, "scripts/autotests/test_weapons.gsc", 58);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return weapons;
}

function private function_1d0a72d10667e43a(var_3732721b1eb2e4d, weapons) {
  setDvar(@ "player_sustainammo", 1);

  foreach(weapon in weapons) {
    autotests::function_6e935ecca01c86b3(weapon.basename);
    function_b2686df40a08f5bc(weapon);

    for(i = 0; i < var_3732721b1eb2e4d; i++) {
      shootPrimaryWeapon();
    }

    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could shoot weapon?", 1, "scripts/autotests/test_weapons.gsc", 75);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  autotests::function_6e935ecca01c86b3("");
  setDvar(@ "player_sustainammo", 0);
}

function private function_670e51decb9522ef(weapons) {
  foreach(weapon in weapons) {
    autotests::function_6e935ecca01c86b3(weapon.basename);
    var_6528268fd931e11f = self getweaponammoclip(weapon);
    var_9fb70ab0f549a7b3 = self getweaponammostock(weapon);
    function_b2686df40a08f5bc(weapon);
    shootPrimaryWeapon(1);
    var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Shooting used clip ammo?", self getweaponammoclip(weapon), var_6528268fd931e11f, "scripts/autotests/test_weapons.gsc", 93);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    reloadPrimaryWeapon();
    var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Reloading increased clip ammo?", self getweaponammoclip(weapon), var_6528268fd931e11f, "scripts/autotests/test_weapons.gsc", 97);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_63a718d91714219d = autotests::function_e4e4ff06e5a9c612("Reloading decreased stock ammo?", self getweaponammostock(weapon), var_9fb70ab0f549a7b3, "scripts/autotests/test_weapons.gsc", 98);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  autotests::function_6e935ecca01c86b3("");
}

function private shootPrimaryWeapon(duration = 2) {
  self startforcedfire();
  wait duration;
  self stopforcedfire();
  wait 1;
}

function private function_b2686df40a08f5bc(weapon) {
  if(isDefined(weapon) && self.currentweapon != weapon) {
    self switchtoweapon(weapon);
    wait 1;
  }
}

function private reloadPrimaryWeapon() {
  self forcereloading();
  wait 0.5;

  while(self isreloading()) {
    waitframe();
  }
}