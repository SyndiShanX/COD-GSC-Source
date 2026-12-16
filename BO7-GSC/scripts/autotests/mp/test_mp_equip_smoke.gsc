/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_equip_smoke.gsc
********************************************************/

#using script_1084adee4715e4bc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_equipment;
#using scripts\common\weapon;
#using scripts\mp\equipment;

#namespace test_mp_equip_smoke;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_equip_smoke.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function function_749fab9fb8e11de7() {
  namespace_7f6baf0172616aef::kick_all_bots();
  player = autotests_utility_player::get_player();
  var_15b9adf4a5d0f95c = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 100);
  bot = namespace_7f6baf0172616aef::function_978126f411fc8a11(player, var_15b9adf4a5d0f95c);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot spawned?", bot, "scripts/autotests/mp/test_mp_equip_smoke.gsc", 30);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::function_4fb9df81793a653a(bot, 1);
  bot namespace_d31ca97059ae495f::function_35f02c66d294a91d();
  equipmentref = self.parameters[0];
  function_5d23f1300f341e55(bot, equipmentref);
  bot namespace_d31ca97059ae495f::function_e3cf5980fe1badd6();
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_equip_smoke.gsc", 47);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 1);
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_equip_smoke.gsc", 50);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 1;
}

function private cleanup() {
  player = autotests_utility_player::get_player();
  namespace_7f6baf0172616aef::function_4fb9df81793a653a(player, 0);
  player playerexitautopilotmode();
  namespace_7f6baf0172616aef::kick_all_bots();
}

function private parameterize(datasets) {
  var_ec250b4852143feb = namespace_cf82be547ef2f4f6::function_d7fbf95af74b10e9(0);
  var_634f07bdc32e184f = [];
  autotests_utility::function_8354eb3723f722f4(var_ec250b4852143feb, var_634f07bdc32e184f, 0);
  return var_634f07bdc32e184f;
}

function private function_5d23f1300f341e55(bot, equipmentref) {
  slot = equipment_mp::getdefaultslot(equipmentref);
  var_debef3ce1d37afeb = namespace_d31ca97059ae495f::function_98e7b09d6010ef4b(bot, equipmentref);

  if(!var_debef3ce1d37afeb.result) {
    autotests::function_9b1a7c6c9511053d("Unable to equip " + equipmentref);
    return 5;
  }

  var_9450d2c71742906f = issubstr(equipmentref, "equip_pw_");

  if(var_9450d2c71742906f) {
    var_9b80ac95e08fc851 = bot getcurrentweapon();
    data = level.equipment.table[equipmentref];
    bundle = data.bundle;
    var_de1e144f3e6b555f = weapon::buildweapon(weapon::getweaponrootname(bundle.var_4675e1d6808cc3ec));
    bot giveweapon(var_de1e144f3e6b555f);
    bot setweaponammoclip(var_de1e144f3e6b555f, 1);
    bot switchtoweaponimmediate(var_de1e144f3e6b555f);
    wait 1;
    bot botpressbutton("attack", 2);
    wait 2;

    if(isDefined(var_9b80ac95e08fc851) && bot hasweapon(var_9b80ac95e08fc851)) {
      bot switchtoweaponimmediate(var_9b80ac95e08fc851);
    }

    wait 0.5;

    if(bot hasweapon(var_de1e144f3e6b555f)) {
      bot takeweapon(var_de1e144f3e6b555f);
    }

    wait 0.5;
  } else {
    var_ba7fc38505fa0c31 = slot == "primary" ? "lethal" : "tactical";
    bot botpressbutton(var_ba7fc38505fa0c31, 1);
    var_63a718d91714219d = autotests::function_5a83667c07051e27("Equipment used?", level, ["equipment_used_" + bot.team], 5, "scripts/autotests/mp/test_mp_equip_smoke.gsc", 115);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  wait 2;

  if(equipmentref == "equip_molotov" || equipmentref == "equip_pressure_bomb") {
    wait 5;
  }

  autotests::function_6e935ecca01c86b3("");
}