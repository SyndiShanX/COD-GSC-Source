/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f5d6ccba1be6a10.gsc
**********************************************/

#using script_219cc48e66fc9e6c;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_6dfcea1333744727;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_weapons_equipment.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &cleanup, &parameterize);
}

function private parameterize(datasets) {
  bundle = autotests::function_41b85fc97bb5520(self.var_b7e05896f5147704, [#"hash_26a53ae0d3069ce6"]);
  var_44ae89c28d292902 = [];

  foreach(entry in bundle.var_e8141e846094fb55) {
    var_44ae89c28d292902[var_44ae89c28d292902.size] = entry.ref;
  }

  var_53ea5266bdf0d85c = namespace_5825a3960e2002fb::function_d7fbf95af74b10e9();
  equipmentlist = [];

  foreach(equipment in var_53ea5266bdf0d85c) {
    if(arraycontains(var_44ae89c28d292902, equipment.ref)) {
      continue;
    }

    equipmentlist[equipmentlist.size] = equipment.ref;
  }

  return equipmentlist;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);

  if(bundle.var_a8f94423d23cf0c0) {
    testposition = autotests::function_1539d7ad95693374(bundle.var_a8f94423d23cf0c0);

    if(testposition) {
      player setOrigin(testposition);
    }
  }

  if(!isingodmode(player)) {
    adddebugcommand("<dev string:x24>");
  }

  var_db32710532a4eda4 = player autotests_utility_player::function_d870458bee177685(600);
  autotests::function_d84657f448aaeef6("Bots have space to execute the test", var_db32710532a4eda4, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 71);
  return true;
}

function private function_749fab9fb8e11de7() {
  namespace_7f6baf0172616aef::kick_all_bots();
  equipmentref = self.parameters[0];
  equipmentinfo = weapon::getequipmenttableinfo(equipmentref);
  player = autotests_utility_player::get_player();
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 600);
  attacker = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(undefined, botdata);
  wait 1;
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Could spawn attacker?", isDefined(attacker), "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 88));
  botdata = namespace_7f6baf0172616aef::function_d2bad728e2163c17(player, 250);
  victim = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  wait 1;
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Could spawn victim?", isDefined(victim), "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 93));
  level.var_a5ecc4fd7d64db7b = 1;
  victim.maxhealth = 30000;
  victim.health = 30000;

  if(equipmentinfo.bundle.uislot == 1) {
    autotests::function_4ddb63d6ba60493b("Test Lethal");
    var_e0643153a905428 = function_fbeefb214699a671(attacker, victim, player, equipmentref, equipmentinfo) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test Lethal", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 102);
    autotests::function_6bea76bb2060a98a("Test Lethal");
    autotests::function_fd908a9139754710(var_e0643153a905428);
    return;
  }

  autotests::function_4ddb63d6ba60493b("Test Tactical");
  var_e0643153a905428 = function_b3a278088588801a(attacker, victim, player, equipmentref, equipmentinfo) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test Tactical", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 106);
  autotests::function_6bea76bb2060a98a("Test Tactical");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function private cleanup() {
  adddebugcommand("<dev string:x24>");

  namespace_7f6baf0172616aef::kick_all_bots();
}

function private function_b3a278088588801a(attacker, victim, player, var_3bee1189f2defb9c, var_e15f51bcac90db37) {
  wait 2;
  targetangles = vectortoangles(victim.origin - attacker.origin);
  attacker setplayerangles(targetangles);
  var_c2a0cb458265c177 = vectortoangles(attacker.origin - victim.origin);
  victim setplayerangles(var_c2a0cb458265c177);
  wait 2;
  var_7261570af9133bf5 = victim.health;
  attacker utility::callsharedfunc(#"equipment", #"giveequipment", var_3bee1189f2defb9c, var_e15f51bcac90db37.defaultslot);

  switch (var_3bee1189f2defb9c) {
    case #"hash_ceedbacc35c97d2d":
    case #"hash_ebc1610b1d4c8600":
    case #"hash_fb6b649176cec75d":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Tactical Equipment " + var_3bee1189f2defb9c + " used.", 1, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 135));
      wait 0.5;
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_3bee1189f2defb9c + " Thrown Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 139);
      break;
    case #"hash_8770d1da0d7395b9":
      break;
    case #"hash_15d06a7d7efafe8":
    case #"hash_624488e9d0fe3d5":
    case #"hash_4b4a6458f00d9319":
    case #"hash_4f62b5fa00ecd075":
    case #"hash_7c09786dbc292c05":
    case #"hash_7ea1ab46382caf60":
    case #"hash_cb91f9b79f3d4771":
    case #"hash_cbcb2b145327e750":
    case #"hash_eb1d3d54e9981d38":
    case #"hash_f7e0c96ebdd8316b":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      autotests::function_d84657f448aaeef6("Tactical Equipment " + var_3bee1189f2defb9c + " used.", 1, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 157);
      break;
    case #"hash_5a562592c930b7d6":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      wait 2 + getgrenadefusetime(var_e15f51bcac90db37.objweapon) / 1000;
      autotests::function_d84657f448aaeef6("Tactical Equipment " + var_3bee1189f2defb9c, victim.var_54dfc5a46377bb64, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 163);
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_3bee1189f2defb9c + " Thrown Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 166);
      break;
    case #"hash_8df9cfc147eb2d86":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      wait 1;
      isshocked = victim.ishaywire;
      autotests::function_d84657f448aaeef6("Tactical Equipment " + var_3bee1189f2defb9c, isshocked, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 173);
      break;
    case #"hash_5fca4943a78ace9c":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      wait 1.5;
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      var_287229dcba61bff = isDefined(victim.var_ce186c9e315d6ed3) && victim.var_ce186c9e315d6ed3.attackers.size > 0;
      autotests::function_e4e4ff06e5a9c612(var_3bee1189f2defb9c + " Thrown Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 183);
      autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Concussion Attacker Exists", var_287229dcba61bff, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 184));
      break;
    case #"hash_25ac81b822cf0c9f":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      autotests::function_d84657f448aaeef6("Tactical Equipment " + var_3bee1189f2defb9c, isDefined(attacker.var_2bee526696230275[#"hash_b028df5cbe70fa3b"]), "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 189);
      break;
    case #"hash_c848458cca24d656":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      var_3a48647337b421ea = attacker.health;
      victim utility::callsharedfunc(#"equipment", #"giveequipment", "equip_frag", "primary");
      wait 1;
      victim namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 2.5;
      var_d2b203612aad2594 = attacker.health;
      damagedone = var_3a48647337b421ea - var_d2b203612aad2594;
      autotests::function_e50d1006e5d65c04("Did the trophy eat the grenade? Damage Done: " + damagedone, var_d2b203612aad2594, var_3a48647337b421ea, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 201);

      foreach(grenade in level.grenades) {
        if(grenade.equipmentref == "equip_trophy" && grenade.deletefunc) {
          grenade[[grenade.deletefunc]]();
          break;
        }
      }

      break;
    case #"hash_7167aaa91a5449a8":
      wait 2;
      var_767f791facec25b3 = victim getplayerangles();
      victimangles = vectortoangles(attacker.origin - victim.origin);
      victim setplayerangles(victimangles);
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("tactical", 1, 0.5);
      wait 1.5;
      victim namespace_7f6baf0172616aef::function_8fa66a48286fdd1b();
      victim utility::callsharedfunc(#"bots", #"hash_af78c5b5a80e13b4", victimangles[1], 2, 1);
      wait 2.7;
      victim namespace_7f6baf0172616aef::disable_movement();
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_3bee1189f2defb9c + " Mine Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 229);
      attackerangles = attacker getplayerangles();
      victim autotests_utility_player::function_55d71cfe636bacd8(attacker, 400, anglesToForward(attackerangles));
      victim setplayerangles(var_767f791facec25b3);
      wait 2;
      break;
    default:
      autotests::function_d84657f448aaeef6("Tactical Equipment " + var_3bee1189f2defb9c + " not setup to test", 0, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 238);
      break;
  }

  victim.maxhealth = 30000;
  victim.health = 30000;
}

function private function_fbeefb214699a671(attacker, victim, player, var_496015306dcf69b5, var_3e89203938fda394) {
  wait 1;
  var_bee7e796d508ca76 = 0;
  victim.maxhealth = 30000;
  victim.health = 30000;
  targetangles = vectortoangles(victim.origin - attacker.origin);
  attacker setplayerangles(targetangles);
  var_7261570af9133bf5 = victim.health;
  var_aad5d011ba543738 = 0;
  attacker utility::callsharedfunc(#"equipment", #"giveequipment", var_496015306dcf69b5, var_3e89203938fda394.defaultslot);

  switch (var_496015306dcf69b5) {
    case #"hash_142a787e36d7d7ce":
      var_bee7e796d508ca76 = var_3e89203938fda394.bundle.var_797382a688d68a64 ?? 6.75;
    case #"hash_311ee0f6295873c1":
    case #"hash_8c7819f0a3fbd1e0":
      attacker thread function_b4d4aa53d12b00cd(victim.origin);
      var_aad5d011ba543738 = 1;
    case #"hash_4333e52016aa489b":
    case #"hash_d3a6dc7f9c517e66":
    case #"hash_f0907f858c134cb4":
      if(!var_aad5d011ba543738) {
        attacker thread function_b4d4aa53d12b00cd(victim.origin, (0, 20, 100));
      }

      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 2 + getgrenadefusetime(var_3e89203938fda394.objweapon) / 1000;
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_496015306dcf69b5 + " Grenade Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 281);
      break;
    case #"hash_3d4f7c9eccbce5e9":
    case #"hash_6fffe6ec011433ee":
    case #"hash_e156752cb79526e8":
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 1.5;
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_496015306dcf69b5 + " Bunkerbuster Grenade Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 291);
      break;
    case #"hash_a825dc92f843028d":
      break;
    case #"hash_de4641ddbc44a7ba":
      if(var_3e89203938fda394.bundle.thermite_tickcount && var_3e89203938fda394.bundle.thermite_tickinterval) {
        var_bee7e796d508ca76 = var_3e89203938fda394.bundle.thermite_tickcount * var_3e89203938fda394.bundle.thermite_tickinterval;
      }
    case #"hash_3923e5c5f4d1f90a":
    case #"hash_887c4c23176973ac":
    case #"hash_8e25c36b6bb38855":
    case #"hash_909e215cf9938b03":
    case #"hash_9ba0a6ff6081954e":
    case #"hash_c018a696dcbb53a8":
    case #"hash_caac46279c95dce3":
      wait 0.5;
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 0.25;
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_496015306dcf69b5 + " throwable Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 316);
      break;
    case #"hash_15c765aa76e58c8a":
    case #"hash_2354208d9af64220":
    case #"hash_3995658e01f4fac1":
    case #"hash_4b6ab8d07b349016":
    case #"hash_94584bc84d5262fb":
      wait 2;
      var_767f791facec25b3 = victim getplayerangles();
      victimangles = vectortoangles(attacker.origin - victim.origin);
      victim setplayerangles(victimangles);
      attacker utility::callsharedfunc(#"equipment", #"giveequipment", var_496015306dcf69b5, var_3e89203938fda394.defaultslot);
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 1.5;
      victim namespace_7f6baf0172616aef::function_8fa66a48286fdd1b();
      victim utility::callsharedfunc(#"bots", #"hash_af78c5b5a80e13b4", victimangles[1], 2, 1);
      wait 2.7;
      victim namespace_7f6baf0172616aef::disable_movement();
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_496015306dcf69b5 + " Mine Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 341);
      var_99a07803a8e39483 = attacker getplayerangles();
      victim autotests_utility_player::function_55d71cfe636bacd8(attacker, 400, anglesToForward(var_99a07803a8e39483));
      victim setplayerangles(var_767f791facec25b3);
      wait 2;
      break;
    case #"hash_3a18c38d0a34894d":
    case #"hash_3bc98c382ef38bfc":
      wait 2;
      var_767f791facec25b3 = victim getplayerangles();
      victimangles = vectortoangles(attacker.origin - victim.origin);
      victim setplayerangles(victimangles);
      targetangles = vectortoangles(victim.origin - attacker.origin);
      attacker setplayerangles(targetangles + (15, -10, 0));
      attacker utility::callsharedfunc(#"equipment", #"giveequipment", var_496015306dcf69b5, var_3e89203938fda394.defaultslot);
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 1.5;
      attacker setplayerangles(targetangles + (15, 10, 0));
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      victim namespace_7f6baf0172616aef::function_8fa66a48286fdd1b();
      wait 1.5;
      victim utility::callsharedfunc(#"bots", #"hash_af78c5b5a80e13b4", victimangles[1], 2, 1);
      wait 2.7;
      victim namespace_7f6baf0172616aef::disable_movement();
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_496015306dcf69b5 + " Mine Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 373);
      var_99a07803a8e39483 = attacker getplayerangles();
      victim autotests_utility_player::function_55d71cfe636bacd8(attacker, 400, anglesToForward(var_99a07803a8e39483));
      victim setplayerangles(var_767f791facec25b3);
      wait 2;
      break;
    case #"hash_4320d77f90725183":
      attacker thread function_b4d4aa53d12b00cd(victim.origin, (0, 20, 100));
      attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("lethal", 1, 0.5);
      wait 1.5;

      if(var_3e89203938fda394.bundle.var_73c1e67728a7b727) {
        attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("use", 0.35, 0.25);
        attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("use", 0.35, 0.25);
      } else {
        attacker namespace_7f6baf0172616aef::function_aaa2288bee31d766("detonate_offhand", 1, 0.5);
      }

      wait 0.5;
      endhealth = victim.health;
      damagedone = var_7261570af9133bf5 - endhealth;
      autotests::function_e4e4ff06e5a9c612(var_496015306dcf69b5 + " throwable Damage Done? " + damagedone, endhealth, var_7261570af9133bf5, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 398);
      break;
    default:
      autotests::function_d84657f448aaeef6("Lethal Equipment " + var_496015306dcf69b5 + " not setup to test", 0, "scripts/autotests/mp/test_mp_weapons_equipment.gsc", 402);
      break;
  }

  victim.maxhealth = 30000;
  victim.health = 30000;

  if(var_bee7e796d508ca76 > 0) {
    wait var_bee7e796d508ca76;
  }
}

function private function_b4d4aa53d12b00cd(location, offset = (0, 0, 0)) {
  self endon(#"death");
  self endon(#"disconnect");
  self waittill(#"grenade_fire", grenade, objweapon, tickpercent, originalowner);
  grenade.origin = location + offset;
}