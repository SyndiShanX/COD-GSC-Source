/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c11c2bfe421dedc.gsc
**********************************************/

#using script_1084adee4715e4bc;
#using script_35ea2ad71d73089b;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_7ec1ba545eb47163;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\dev;
#using scripts\mp\loot\common_item;

#namespace namespace_ade63d6e2c178471;

function private function_baed12a6dcea8afd(msg) {
  println("<dev string:x24>" + msg);
}

function function_51f2fb6bd8a20fdc() {
  var_ac1febe8503ca3d4 = 2;

  while(level.players.size < var_ac1febe8503ca3d4) {
    wait 1;
  }

  var_69a85af2ec510fd0 = 0;
  var_2ef2dcdf839644de = 0;
  var_ff7032b9857f3142 = [];

  while(!var_69a85af2ec510fd0) {
    foreach(player in level.players) {
      if(!player.hasspawned) {
        break;
      }

      var_ff7032b9857f3142[var_2ef2dcdf839644de] = player;
      var_2ef2dcdf839644de++;

      if(var_2ef2dcdf839644de >= var_ac1febe8503ca3d4) {
        var_69a85af2ec510fd0 = 1;
      }
    }

    wait 1;
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("Players found?", var_ff7032b9857f3142, "scripts/autotests/serverac/autotests_utility_serverac.gsc", 92);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player 1 found?", var_ff7032b9857f3142[0], "scripts/autotests/serverac/autotests_utility_serverac.gsc", 93);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player 2 found?", var_ff7032b9857f3142[1], "scripts/autotests/serverac/autotests_utility_serverac.gsc", 94);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(isbot(var_ff7032b9857f3142[0]) && !isbot(var_ff7032b9857f3142[1])) {
    temp = var_ff7032b9857f3142[0];
    var_ff7032b9857f3142[0] = var_ff7032b9857f3142[1];
    var_ff7032b9857f3142[1] = temp;
  }

  foreach(player in var_ff7032b9857f3142) {
    if(isbot(player)) {
      player function_3a7598d6982eb648(1);
    }
  }

  level.autotests.var_2d8db9854390eecd.player1 = var_ff7032b9857f3142[0];
  level.autotests.var_2d8db9854390eecd.player2 = var_ff7032b9857f3142[1];
  level.autotests.var_2d8db9854390eecd.testplayers = var_ff7032b9857f3142;
  offset = 0;

  foreach(player in var_ff7032b9857f3142) {
    player.var_976d61c8b7b2c70e = (offset, 0, 0);
    offset += 30;
  }

  return 0;
}

function private function_8e7d72203172adad(attacker, var_a71e59e640a8f789) {
  attacker function_2ce35403a16a495e(var_a71e59e640a8f789);
  attacker.spawnprotection = 1;
  attacker thread function_71902e5e9c51721c();
  attacker function_ffb0711adb6d8d0d();
  wait 0.1;
  attacker function_3a7598d6982eb648(1);
  function_baed12a6dcea8afd("Attacker setup complete: mitigation( " + var_a71e59e640a8f789 + " ) + god mode + autopilot applied to " + attacker.name);
}

function private function_fdda98ad19fdad94(attacker, var_a71e59e640a8f789) {
  attacker notify(#"hash_8e22188f5b00eea6");
  attacker playerexitautopilotmode();
  attacker.spawnprotection = 0;
  attacker function_e3339b3b54abf4a5(var_a71e59e640a8f789);
  function_baed12a6dcea8afd("Attacker teardown complete: mitigation( " + var_a71e59e640a8f789 + " ) + god mode + autopilot removed from " + attacker.name);
}

function private function_71902e5e9c51721c() {
  self endon(#"disconnect");
  self endon(#"hash_8e22188f5b00eea6");
  player = self;

  for(;;) {
    self waittill(#"death");
    level waittill(#"player_spawned", player);
    self function_ffb0711adb6d8d0d();
    self function_3a7598d6982eb648(1);
  }
}

function function_ffa6a2f7eac3c7a4(player) {
  current_weapon = player getcurrentweapon();
  var_b830706d0d69bc5a = weapon::getweapongroup(current_weapon);
  var_9aef7ce90509ebc2 = var_b830706d0d69bc5a == "weapon_melee" || var_b830706d0d69bc5a == "weapon_melee2";
  var_7b92b568a7f91fc1 = weapon::isfistweapon(current_weapon);
  isnoneweapon = getweaponbasename(current_weapon) == "none";

  if(var_9aef7ce90509ebc2 || var_7b92b568a7f91fc1 || isnoneweapon) {
    return true;
  }

  return false;
}

function function_a4e48481317ca099(players) {
  assert(players.size >= 2, "<dev string:x36>");
  player1 = players[0];
  player2 = players[1];

  if(player1.team == player2.team) {
    foreach(player in players) {
      if(player1.team != player.team) {
        player2 = player;
        break;
      }
    }
  }

  player1 function_2ce35403a16a495e(1);
  function_baed12a6dcea8afd("Applied Damage Mitigate to " + player1.name);

  if(weapon::getweapongroup(player1.primaryweapon) == "weapon_sniper") {
    player1 switchtoweaponimmediate(player1.secondaryweapon);
  } else {
    player1 switchtoweaponimmediate(player1.primaryweapon);
  }

  wait 1;

  if(function_ffa6a2f7eac3c7a4(player1)) {
    var_4311e53ff40769fa = autotests_utility::function_fc09add23c4398c1("ar");

    if(!isDefined(var_4311e53ff40769fa)) {
      assertmsg("<dev string:x69>");
    } else {
      weapon_name = var_4311e53ff40769fa[0];
      weaponobj = weapon::buildweapon(weapon_name);

      if(!isDefined(weaponobj)) {
        assertmsg("<dev string:x9e>" + weapon_name + "<dev string:xa6>");
      } else {
        player1 giveweapon(weaponobj, 0, 0, 0, 1, 1);
      }
    }
  }

  if(dev_mp::function_79f8301425abd200(player1)) {
    player1 val::reset_all("<dev string:xb2>");
  }

  wait 1;
  var_d1a5e5d4bb6fe9df = player2 getplayerangles();
  player1 autotests_utility_player::function_55d71cfe636bacd8(player2, 60, anglesToForward(var_d1a5e5d4bb6fe9df));
  wait 1;
  player1 autotests_utility_player::function_a29ba7836e10842e(player2, (0, 0, 0));
  wait 1;
  victimdied = 0;
  victimdied = autotests_utility_player::function_46f72ef9b143f2f1(player1, player2);

  if(dev_mp::function_79f8301425abd200(player1)) {
    player1 val::set("<dev string:xb2>", "<dev string:xc1>", 0);
  }

  if(victimdied) {
    assertmsg("<dev string:xc6>");
    return true;
  }

  return false;
}

function function_e17c9be06527a2bc(players) {
  assert(players.size >= 2, "<dev string:xf7>");
  attacker = players[0];
  victim = players[1];

  if(attacker.team == victim.team) {
    foreach(player in players) {
      if(attacker.team != player.team) {
        victim = player;
        break;
      }
    }
  }

  var_312992579532e304 = ["equip_frag", "equip_combataxe", "equip_semtex", "equip_sticky_grenade"];
  var_5bf1e7a34df0c330 = ["equip_combataxe", "equip_semtex", "equip_sticky_grenade"];
  function_baed12a6dcea8afd("Lethal test: Setting up attacker " + attacker.name);
  function_8e7d72203172adad(attacker, 1);
  wait 1;

  foreach(var_496015306dcf69b5 in var_312992579532e304) {
    if(!isDefined(level.equipment.table[var_496015306dcf69b5])) {
      function_baed12a6dcea8afd("Lethal " + var_496015306dcf69b5 + " not in equipment table, skipping.");
      continue;
    }

    function_baed12a6dcea8afd("Testing lethal mitigation: " + var_496015306dcf69b5);
    var_e3003f9351311ad0 = victim.health;
    victimangles = victim getplayerangles();
    attacker autotests_utility_player::function_55d71cfe636bacd8(victim, 250, anglesToForward(victimangles));
    attacker setplayerangles(vectortoangles(victim gettagorigin("j_spine4") - attacker getEye()));
    wait 0.5;
    attacker utility::callsharedfunc(#"equipment", #"giveequipment", var_496015306dcf69b5, "primary");
    wait 0.5;
    var_3e89203938fda394 = level.equipment.table[var_496015306dcf69b5];
    var_739b2f18b0b87a0d = arraycontains(var_5bf1e7a34df0c330, var_496015306dcf69b5);

    if(!var_739b2f18b0b87a0d) {
      attacker thread function_a31581acba6f06e(victim.origin, (0, 0, 20));
    }

    attacker botpressbutton("lethal", 0.5);
    fusetime = 0;

    if(isDefined(var_3e89203938fda394.objweapon)) {
      var_5d2ebe50c29a18b1 = getgrenadefusetime(var_3e89203938fda394.objweapon);

      if(isDefined(var_5d2ebe50c29a18b1) && var_5d2ebe50c29a18b1 > 0) {
        fusetime = var_5d2ebe50c29a18b1 / 1000;
      }
    }

    wait fusetime + 2;

    if(!isalive(victim)) {
      assertmsg("<dev string:x131>" + var_496015306dcf69b5 + "<dev string:x155>");
      function_fdda98ad19fdad94(attacker, 1);
      return true;
    }

    var_5e6036b34f8936a3 = getdvarint(@ "hash_c02ee33d016d32e6", 0);

    if(var_5e6036b34f8936a3 == 0 && victim.health < var_e3003f9351311ad0) {
      damagetaken = var_e3003f9351311ad0 - victim.health;
      function_baed12a6dcea8afd("Lethal " + var_496015306dcf69b5 + " dealt " + damagetaken + " damage to victim. Mitigation Failed.");
      assertmsg("<dev string:x170>" + damagetaken + "<dev string:x188>" + var_496015306dcf69b5 + "<dev string:x19d>");
      function_fdda98ad19fdad94(attacker, 1);
      return true;
    }

    function_baed12a6dcea8afd("Lethal " + var_496015306dcf69b5 + " mitigation OK. Victim alive.");
    victim.health = victim.maxhealth;
    wait 0.5;
  }

  function_fdda98ad19fdad94(attacker, 1);
  function_baed12a6dcea8afd("Lethal Damage Mitigation test passed.");
  return false;
}

function private function_a31581acba6f06e(location, offset = (0, 0, 20)) {
  self endon(#"death");
  self endon(#"disconnect");
  self waittill(#"grenade_fire", grenade);
  grenade.origin = location + offset;
}

function function_bbcca9e23639037c(players, var_e4c4249a2d27976b, var_bd7847d9c87fa03b) {
  assert(players.size >= 2, "<dev string:x1e8>");
  attacker = players[0];
  victim = players[1];

  if(attacker.team == victim.team) {
    foreach(player in players) {
      if(attacker.team != player.team) {
        victim = player;
        break;
      }
    }
  }

  var_513143512940e3b2 = function_f49fc52b8cd7974c();

  if(!isDefined(var_513143512940e3b2) || var_513143512940e3b2.size == 0) {
    function_baed12a6dcea8afd("No killstreaks found. Skipping killstreak mitigation test.");
    return false;
  }

  killstreakslot = 0;

  if(isbrgamemode()) {
    killstreakslot = 1;
  }

  function_baed12a6dcea8afd("Killstreak test: Setting up attacker " + attacker.name);
  function_8e7d72203172adad(attacker, 1);

  foreach(killstreakref in var_513143512940e3b2) {
    if(!arraycontains(var_bd7847d9c87fa03b, killstreakref)) {
      function_baed12a6dcea8afd("Killstreak " + killstreakref + " is not in the known good list, skipping.");
      continue;
    }

    if(arraycontains(var_e4c4249a2d27976b, killstreakref)) {
      function_baed12a6dcea8afd("Killstreak " + killstreakref + " is in the ignore list, skipping.");
      continue;
    }

    result = attacker function_b7ffc85ac735170c(killstreakref, victim, killstreakslot);

    if(result == 1) {
      function_fdda98ad19fdad94(attacker, 1);
      return true;
    }
  }

  function_fdda98ad19fdad94(attacker, 1);
  function_baed12a6dcea8afd("Killstreak Damage Mitigation test passed.");
  return false;
}

function private function_17f75644ac0466e3(killstreakref) {
  if(isbrgamemode() && !common_item::items_isenabled()) {
    killstreaks::awardkillstreak(killstreakref, "other", undefined, undefined, undefined, 1);
    wait 0.5;
  } else {
    var_debef3ce1d37afeb = namespace_d31ca97059ae495f::function_98e7b09d6010ef4b(self, killstreakref);

    if(!var_debef3ce1d37afeb.result) {
      return;
    }
  }

  killstreakslot = isbrgamemode() || common_item::items_isenabled() ? 1 : 0;
  streakitem = killstreaks::getkillstreakinslot(killstreakslot);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Killstreak " + killstreakref + " equipped?", streakitem, "scripts/autotests/serverac/autotests_utility_serverac.gsc", 591);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(!isDefined(streakitem) || !streakitem.available) {
    autotests::function_9b1a7c6c9511053d("Killstreak unavailable: " + streakitem.streakname);
    return;
  }

  var_17180d6e00540903 = killstreaks::getkillstreaksetupinfo(streakitem.streakname);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Found in level.killstreakSetups?", var_17180d6e00540903, "scripts/autotests/serverac/autotests_utility_serverac.gsc", 600);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e4dbfc06e59fa0cb("Found in level.streakGlobals.streakIndexByRef?", killstreak_utility::getkillstreakindex(streakitem.streakname), -1, "scripts/autotests/serverac/autotests_utility_serverac.gsc", 601);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_baed12a6dcea8afd("Killstreak setup OK: " + killstreakref);
  setup = spawnStruct();
  setup.killstreakslot = killstreakslot;
  setup.streakitem = streakitem;
  return setup;
}

function private function_95d69564b101f0a7(streakitem) {
  weaponname = streakitem.streaksetupinfo.weaponname;
  function_baed12a6dcea8afd("Using killstreak weapon handling logic: " + weaponname);

  if(self.currentweapon.basename == weaponname) {
    autotests::function_9b1a7c6c9511053d("Killstreak Weapon Equipped");
  } else {
    utility::waittill_any_timeout(2, "weapon_change");
    wait 2;
  }

  thread function_a7f89136dc84773c(self);
  ammoinclip = self getcurrentweaponclipammo();
  weapon = self getcurrentweapon();
  clipcount = self getweaponammostock(weapon) + 1;
  var_d644ecc40ed007f1 = weaponisauto(weapon);
  firetime = weaponfiretime(weapon);
  var_cb8918e2964a22f5 = function_f51fd80a47c20b1b(weaponname);
  var_6320808f07ece387 = undefined;
  function_baed12a6dcea8afd("Total clips: " + clipcount + " ammoInClip: " + ammoinclip + " auto? " + var_d644ecc40ed007f1 + " fireTime: " + firetime);

  for(clip = 0; clip < clipcount; clip++) {
    if(clip > 0) {
      var_128561c5ead9d55e = gettime();

      while(self getcurrentweaponclipammo() <= 0 && gettime() - var_128561c5ead9d55e < 10000) {
        waitframe();
      }

      if(self getcurrentweapon().basename != weaponname || self getcurrentweaponclipammo() <= 0) {
        function_baed12a6dcea8afd("Launcher not ready for clip " + clip + ", stopping.");
        break;
      }
    }

    if(var_d644ecc40ed007f1) {
      var_b89a0a28a5ce3891 = ammoinclip * firetime + 5;
      self botpressbutton("ATTACK", var_b89a0a28a5ce3891);
      var_6320808f07ece387 = utility::waittill_any_timeout(var_b89a0a28a5ce3891, "weapon_switch_started");
      self botclearbutton("ATTACK");
      continue;
    }

    retrycount = 0;

    for(var_b7f7dc6525f54bdc = 0; var_b7f7dc6525f54bdc < ammoinclip; var_b7f7dc6525f54bdc++) {
      var_395eb6d15eca1d30 = self getcurrentweaponclipammo() - 1;
      self botpressbutton("ATTACK", var_cb8918e2964a22f5);
      utility::waittill_any_timeout(var_cb8918e2964a22f5 + 1, "weapon_fired");
      self botclearbutton("ATTACK");
      wait firetime + level.framedurationseconds;
      var_fe4bb9581a394545 = gettime();

      while(self getcurrentweaponclipammo() > var_395eb6d15eca1d30 && gettime() - var_fe4bb9581a394545 < 1000) {
        wait 0.05;
      }

      if(self getcurrentweaponclipammo() > var_395eb6d15eca1d30) {
        retrycount++;

        if(retrycount >= 3) {
          function_baed12a6dcea8afd("Shot " + var_b7f7dc6525f54bdc + " failed after 3 retries, stopping");
          break;
        }

        function_baed12a6dcea8afd("Shot " + var_b7f7dc6525f54bdc + " failed (ammo=" + self getcurrentweaponclipammo() + "), retry " + retrycount);
        var_b7f7dc6525f54bdc--;
        continue;
      }

      retrycount = 0;
    }

    function_baed12a6dcea8afd("The weapon " + weaponname + " had remaining ammo in clip: " + self getcurrentweaponclipammo());
  }

  self notify(#"hash_971e90367ed8add8");

  if(var_d644ecc40ed007f1 && var_6320808f07ece387 != "weapon_switch_started") {
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Shot all ammo?", self getcurrentweaponclipammo(), 0, "scripts/autotests/serverac/autotests_utility_serverac.gsc", 729);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_b7ffc85ac735170c(killstreakref, victim, killstreakslot) {
  attacker = self;
  setup = attacker function_17f75644ac0466e3(killstreakref);

  if(!isDefined(setup)) {
    return 5;
  }

  killstreakslot = setup.killstreakslot;
  streakitem = setup.streakitem;
  attackerangles = attacker getplayerangles();
  victim function_d8783c17de5388f6(attacker.origin, anglesToForward(attackerangles), 750);
  wait 0.5;

  if(!function_ae90d122cb506ad(attacker, streakitem)) {
    attacker thread function_f55f36002704f7f0(victim);
  }

  var_e3003f9351311ad0 = victim.health;
  attacker thread function_83eaa9caf40fe65a(streakitem, killstreakslot);
  wait 1;

  if(isDefined(streakitem.streaksetupinfo) && level.var_4295719b442b453d[streakitem.streaksetupinfo.weaponname]) {
    function_baed12a6dcea8afd("Firing logic killstreak: " + killstreakref);
    attacker function_95d69564b101f0a7(streakitem);
  } else {
    function_baed12a6dcea8afd("Deploy-type killstreak: " + killstreakref);
    function_1bb6561af536ac2b(attacker, streakitem);
  }

  starttime = gettime();

  while(streakitem.available != 0 && gettime() - starttime < 15000) {
    wait 0.5;
  }

  endtime = gettime();
  var_e4e5c88c91cdb304 = endtime - starttime;
  function_baed12a6dcea8afd("Killstreak " + killstreakref + " resolved in: " + var_e4e5c88c91cdb304 + "ms");
  attacker notify(#"hash_a047ce162160299");

  if(!isalive(victim)) {
    assertmsg("<dev string:x226>" + killstreakref + "<dev string:x155>");
    return 1;
  }

  var_5e6036b34f8936a3 = getdvarint(@ "hash_c02ee33d016d32e6", 0);

  if(var_5e6036b34f8936a3 == 0 && victim.health < var_e3003f9351311ad0) {
    damagetaken = var_e3003f9351311ad0 - victim.health;
    function_baed12a6dcea8afd("Killstreak " + killstreakref + " dealt " + damagetaken + " damage to victim. Mitigation Failed.");
    assertmsg("<dev string:x170>" + damagetaken + "<dev string:x24e>" + killstreakref + "<dev string:x19d>");
    return 1;
  }

  function_baed12a6dcea8afd("Killstreak " + killstreakref + " mitigation OK. Victim alive.");
  victim.health = victim.maxhealth;
  wait 0.5;
  namespace_c7e1f143cd8e975a::function_9902d3be8a6f6a01(attacker);
  function_150c58e3f2da480a(attacker, streakitem);
  return 0;
}

function private function_a7f89136dc84773c(attacker) {
  self notify(#"hash_853e888783452a44");
  self endon(#"hash_853e888783452a44");
  level endon(#"hash_25d3074aa8a80d9b");
  attacker endon(#"hash_971e90367ed8add8");

  while(true) {
    attacker botpressbutton("ADS");
    waitframe();
  }
}

function private function_83eaa9caf40fe65a(streakitem, killstreakslot) {
  self notify(#"hash_84165e512e64cca");
  self endon(#"hash_84165e512e64cca");
  level endon(#"hash_25d3074aa8a80d9b");
  level endon(#"test_finished");
  function_baed12a6dcea8afd("Triggering killstreak: " + streakitem.streakname + " in slot " + killstreakslot);
  result = killstreaks::triggerkillstreak(streakitem, killstreakslot);
  wait 0.2;

  if(!result) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Killstreak failed to trigger", 0, "scripts/autotests/serverac/autotests_utility_serverac.gsc", 865);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_ae90d122cb506ad(attacker, streakitem) {
  switch (streakitem.streakname) {
    case #"hash_b0491209df7b4b5c":
      attackerangles = attacker getplayerangles();
      attacker setplayerangles((45, attackerangles[1], attackerangles[2]));
      return true;
  }

  return false;
}

function private function_f51fd80a47c20b1b(weaponname) {
  switch (weaponname) {
    case #"hash_bdec0638bdbef471":
      return 2;
    case #"hash_2af86d97d9c03afa":
      return 1;
  }

  return 0.1;
}

function private function_1bb6561af536ac2b(attacker, streakitem) {
  switch (streakitem.streakname) {
    case #"hash_ab5712e297cd430e":
      attacker botpressbutton("ATTACK", 2);
      attacker utility::waittill_any_timeout(5, "owner_place_successful");
      turret = undefined;

      if(isDefined(attacker.placedsentries)) {
        turret = attacker.placedsentries["remote_turret"][0];
      }

      if(isDefined(turret)) {
        result = turret utility::waittill_any_timeout(20, "remote_sentry_death");

        if(result != "remote_sentry_death") {
          function_baed12a6dcea8afd("Attempting to clean up remote_turret early");
          turret notify(#"kill_turret", 0, 0, 0, 0);
          turret utility::waittill_any_timeout(3, "remote_sentry_death");
        }
      }

      break;
    default:
      attacker botpressbutton("ADS", 2);
      attacker botpressbutton("ATTACK", 2);
      break;
  }
}

function private function_f55f36002704f7f0(target) {
  self endon(#"hash_a047ce162160299");
  self endon(#"hash_8e22188f5b00eea6");
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"hash_25d3074aa8a80d9b");

  while(isalive(target)) {
    self setplayerangles(vectortoangles(target gettagorigin("j_spine4") - self getEye()));
    waitframe();
  }
}

function private function_d8783c17de5388f6(baseorigin, direction, distance) {
  targetpos = baseorigin + direction * distance;
  navmeshpos = utility::function_5918594658d3ffba(targetpos);

  if(isDefined(navmeshpos)) {
    self setOrigin(navmeshpos);
    return;
  }

  groundpos = utility::drop_to_ground(targetpos);

  if(isDefined(groundpos)) {
    self setOrigin(groundpos);
    return;
  }

  self setOrigin(baseorigin);
}

function private function_f49fc52b8cd7974c() {
  datasource = level.var_141d6e28b14358a9 ?? level.streakglobals.streakbundles ?? level.streakglobals;

  if(!isDefined(datasource)) {
    return;
  }

  var_d8d3bca46b316877 = [];

  foreach(killstreakname, value in datasource) {
    if(isDefined(value) && value.var_883566fc1e9d2da3) {
      var_d8d3bca46b316877[var_d8d3bca46b316877.size] = killstreakname;
    }
  }

  return var_d8d3bca46b316877;
}

function private function_150c58e3f2da480a(player, streakitem) {
  player killstreakdeploy::streakdeploy_cancelalldeployments();

  switch (streakitem.streakname) {
    case #"hash_a34aaabd92f0ff28":
      if(player.fireteam) {
        foreach(agent in player.fireteam) {
          if(isalive(agent)) {
            agent notify(#"hash_2121f686b4938adc");
            wait 0.05;

            if(isalive(agent)) {
              agent kill(player.origin, player);
            }
          }
        }

        wait 1;
      }

      break;
  }
}