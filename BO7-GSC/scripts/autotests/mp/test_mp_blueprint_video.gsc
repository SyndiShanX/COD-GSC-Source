/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_blueprint_video.gsc
************************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;

#namespace test_mp_blueprint_video;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_blueprint_video.gsc", #"GP", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  level.autotests.var_2d8db9854390eecd.var_475869f390e8f7f9 = 1;
  return true;
}

function function_749fab9fb8e11de7() {
  params = level.autotests.var_2d8db9854390eecd.parameters;
  skin = "t10_usa_pl_bailey_gamer_skin";
  var_5f302ce7846f27dd = "kill";
  setDvar(@ "cg_draw2d", 0);

  if(params.size == 1) {
    weaponblueprint = params[0];
  } else if(params.size == 2) {
    weaponblueprint = params[0];
    var_5f302ce7846f27dd = tolower(params[1]);
  } else if(params.size == 3) {
    weaponblueprint = params[0];
    var_5f302ce7846f27dd = tolower(params[1]);
    skin = params[2];
  }

  if(var_5f302ce7846f27dd == "kill") {
    var_1fdad2c35449028d = 0;
    dokill = 1;
  } else if(var_5f302ce7846f27dd == "inspect") {
    var_1fdad2c35449028d = 1;
    dokill = 0;
  } else if(var_5f302ce7846f27dd == "kill_inspect" || var_5f302ce7846f27dd == "inspect_kill") {
    var_1fdad2c35449028d = 1;
    dokill = 1;
  }

  level.blockweapondrops = 1;
  player = autotests_utility_player::get_player();

  adddebugcommand("<dev string:x24>");

  setDvar(@ "scr_giveweaponblueprintname", weaponblueprint, "");
  setDvar(@ "hash_78ad5df9c4da0fdf", 0);
  setDvar(@ "scr_operator_skin", skin, "");
  setDvar(@ "hash_9bdfb60ec1e6a392", 1);
  wait 2;

  if(var_1fdad2c35449028d) {
    function_b33f19c550e19acb(player);
  }

  if(dokill) {
    function_83135b6a057f37a7(player, skin);
  }

  wait 5;
  setDvar(@ "cg_draw2d", 1);
}

function private function_b33f19c550e19acb(player) {
  player forceweaponinspect();
  wait 1;

  while(player function_985124b0e1e74f2e()) {
    waitframe();
  }

  wait 2;
}

function private function_83135b6a057f37a7(player, skin) {
  var_d9084239cc1ec7f0 = function_1e006006f5d43f7e(player);
  wait 2;
  setDvar(@ "hash_78ad5df9c4da0fdf", 1);
  setDvar(@ "scr_operator_skin", skin, "");
  namespace_7f6baf0172616aef::function_aa611d4a3829652a(var_d9084239cc1ec7f0, player, 300);
  wait 2;
  weapons = player function_f251961fba0e40e9();

  if(weapons.size == 0) {
    return 1;
  }

  player function_61dfb2826ade14ad(var_d9084239cc1ec7f0);
  wait 2;
  setDvar(@ "hash_9bdfb60ec1e6a392", 1);
}

function private function_1e006006f5d43f7e(player) {
  namespace_7f6baf0172616aef::kick_all_bots();
  spawndata = spawnStruct();
  spawndata.spawnpos = (-352, -64, 16);
  spawndata.angles = (0, 0, 0);
  bot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, spawndata);
  wait 2;
  return bot;
}

function private function_f251961fba0e40e9() {
  weapons = [];

  foreach(weapon in self.primaryweapons) {
    if(weapon.damagemodcategory != #"melee") {
      weapons[weapons.size] = weapon;
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("There are weapons to shoot.", weapons.size != 0, "scripts/autotests/mp/test_mp_blueprint_video.gsc", 198);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return weapons;
}

function private function_61dfb2826ade14ad(bot, duration = 5) {
  self startforcedfire();
  bot utility::waittill_any_in_array_or_timeout(["death"], duration);
  wait 0.5;
  self stopforcedfire();
}