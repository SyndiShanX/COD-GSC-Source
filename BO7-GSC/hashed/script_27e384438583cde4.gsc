/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27e384438583cde4.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_4ca4a30b15eb95bb;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\bots\bots;
#using scripts\mp\challenges;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\weapons;

#namespace specialty_scavenger;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_scavenger", &setscavenger, &unsetscavenger, ["specialty_scavenger_equipment"], &function_e9d1448b32e40e50);
  }
}

function function_e9d1448b32e40e50() {
  utility::registersharedfunc(#"specialty_scavenger", #"hash_85a3d8cefcd3611c", &function_af82b7da2cc3dc15);
  utility::registersharedfunc(#"specialty_scavenger", #"givescavengerammo", &scavengergiveammo);
  utility::registersharedfunc(#"specialty_scavenger", #"dropscavengerfordeath", &dropscavengerfordeath);
}

function setscavenger() {
  if(!self.var_9842326056fd7207) {
    self.var_9842326056fd7207 = level.perkbundles["specialty_scavenger"];
  }

  self.var_9e26dc3dc4946fe9 = self.var_9842326056fd7207.var_9e26dc3dc4946fe9 ?? 0;
  self.var_25fa4170c724a7fe = self.var_9842326056fd7207.var_25fa4170c724a7fe ?? [];
  self.var_adc8a5a0e5bff067 = self.var_9842326056fd7207.var_adc8a5a0e5bff067 ?? 0;

  if(self.var_adc8a5a0e5bff067) {
    self.var_58add62774360654 = [];
  }

  self.var_dbc1643a48094e30 = self.var_9842326056fd7207.var_dbc1643a48094e30 ?? 1;
  self.var_f615ee57b85f1e50 = [];
  self.var_3800ec6808fa496d = [];
  self.var_376b16c09c88d092 = self.var_9842326056fd7207.var_376b16c09c88d092 ?? 0;
  self.var_3c4fd5bc49653c60 = self.var_9842326056fd7207.var_3c4fd5bc49653c60 ?? "scavenger_bag_mp";
  self.var_fe25f4465b6c0c4b = self.var_9842326056fd7207.var_fe25f4465b6c0c4b ?? 20;
  self.var_2ec7d9c3b596a87e = self.var_9842326056fd7207.var_2ec7d9c3b596a87e ?? 0;

  if(isDefined(self.var_9842326056fd7207.var_25fa4170c724a7fe)) {
    foreach(index, entry in self.var_9842326056fd7207.var_25fa4170c724a7fe) {
      self.var_25fa4170c724a7fe[index] = entry.ref;

      if(self.var_58add62774360654) {
        self.var_58add62774360654[entry.ref] = entry.ammo;
      }
    }
  }

  if(self.var_9842326056fd7207.var_f615ee57b85f1e50 && self.var_9842326056fd7207.var_f615ee57b85f1e50.size > 0) {
    foreach(index, entry in self.var_9842326056fd7207.var_f615ee57b85f1e50) {
      self.var_f615ee57b85f1e50[index] = entry.category;
    }
  }

  if(self.var_9842326056fd7207.var_3800ec6808fa496d && self.var_9842326056fd7207.var_3800ec6808fa496d.size > 0) {
    foreach(index, entry in self.var_9842326056fd7207.var_3800ec6808fa496d) {
      self.var_3800ec6808fa496d[index] = entry;
    }
  }
}

function unsetscavenger() {
  self.var_9e26dc3dc4946fe9 = undefined;
  self.var_5bdb0c7858329c9c = undefined;
  self.var_dbc1643a48094e30 = undefined;
  self.var_3c4fd5bc49653c60 = undefined;
  self.var_fe25f4465b6c0c4b = undefined;
  self.var_2ec7d9c3b596a87e = undefined;
  utility::callsharedfunc(#"scavenger_bag", #"cleanup");
}

function onscavengerbagpickup(player) {
  if(isDefined(level.onscavengerbagpickup)) {
    [[level.onscavengerbagpickup]](player);
    return;
  }

  var_9845ab349fc891ce = player.var_376b16c09c88d092 || player.perks["specialty_intel_jacker"];

  if(var_9845ab349fc891ce) {
    player function_d611f6891d3eb302(player.origin);
    player playlocalsound(#"hash_3044b22f3d41de2e");

    if(level.teambased) {
      allylist = getplayersinradius(player.origin, 700, undefined, undefined, undefined, player.team);
      var_89dfe5377fa543e9 = [];

      foreach(ally in allylist) {
        if(isDefined(ally.var_2cde182e1c9a34ac)) {
          var_89dfe5377fa543e9 = arraycombineunique(var_89dfe5377fa543e9, ally.var_2cde182e1c9a34ac);

          if(ally != player) {
            var_89dfe5377fa543e9 = arraycombineunique(var_89dfe5377fa543e9, [ally]);
          }
        }
      }

      var_89dfe5377fa543e9 = arrayremove(var_89dfe5377fa543e9, player);

      foreach(ent in var_89dfe5377fa543e9) {
        ent function_d611f6891d3eb302(player.origin);
      }
    }
  }

  if(!player.perks["specialty_intel_jacker"] || player.perks["specialty_intel_jacker"] && player.perks["specialty_scavenger_plus"]) {
    scavengergiveammo(player);

    if(function_bd4bd2de10e269f(player)) {
      player function_af82b7da2cc3dc15();
    }
  }

  if(getdvarint(@ "hash_3dab3c02bd05b6f1", 0)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
  }
}

function private function_bd4bd2de10e269f(player) {
  var_7617046a37e5a587 = isDefined(player.perks["specialty_scavenger_equipment"]) && player.var_9e26dc3dc4946fe9;
  return var_7617046a37e5a587;
}

function handlescavengerbagpickup(scrplayer) {
  self endon(#"hash_e18980ead4af0b49");
  level endon(#"game_ended");
  assert(isDefined(scrplayer));
  player = undefined;

  while(true) {
    self waittill(#"scavenger", player);
    assert(isDefined(player));

    if(!player vehicle::is_in_vehicle()) {
      break;
    }
  }

  player notify(#"scavenger_pickup");
  onscavengerbagpickup(player);

  if(!isDefined(player.pers["scavengerPickedUp"])) {
    player.pers["scavengerPickedUp"] = 0;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["scavengerPickedUp"])) {
      player.leaderboarddata["scavengerPickedUp"] = player.leaderboarddata["scavengerPickedUp"] + 1;
    }

    if(isDefined(level.leaderboardfunc["scavengerPickedUp"])) {
      [[level.leaderboardfunc["scavengerPickedUp"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x24>");

    if(isDefined(player.pers["scavengerPickedUp"])) {
      player.pers["scavengerPickedUp"] = player.pers["scavengerPickedUp"] + 1;
    }
  }

  var_8547be53f54ab2fb = "specialty_scavenger";

  if(isDefined(level.gamemodebundle.var_f6ccd234bcb21692)) {
    var_8547be53f54ab2fb = level.gamemodebundle.var_f6ccd234bcb21692;
  }

  player perks::activateperk(var_8547be53f54ab2fb);
  challenges::function_fd82c22ff7278c68(player, "specialty_scavenger", undefined);
  ent_manager::deregisterspawn();
  self notify(#"death");
  self notify(#"hash_e18980ead4af0b49");
}

function function_b65031837a3b7163() {
  self endon(#"hash_e18980ead4af0b49");
  level endon(#"game_ended");
  self waittill(#"death");
  waittillframeend();
  self notify(#"hash_e18980ead4af0b49");
}

function function_d611f6891d3eb302(location) {
  triggerportableradarping(location, self, 1300);
}

function scavengergiveammo(player) {
  primaryweapons = player getweaponslistprimaries();
  var_d11ac61f01d44c8d = player.var_dbc1643a48094e30 ?? 1;

  foreach(primary in primaryweapons) {
    addscavengercliptoweapon(player, primary, var_d11ac61f01d44c8d);
  }

  player.var_4c52b2420aae9702 = gettime();
}

function addscavengercliptoweapon(player, weapon, numclips) {
  if(!weapon::iscacprimaryweapon(weapon) && !level.scavenger_secondary) {
    return;
  }

  if(weapon::iskillstreakweapon(weapon)) {
    return;
  }

  if(weapon.isalternate) {
    return;
  }

  if(player.var_f615ee57b85f1e50) {
    if(arraycontains(player.var_f615ee57b85f1e50, weapon::getweapongroup(weapon))) {
      return;
    }
  }

  if(player.var_3800ec6808fa496d) {
    foreach(var_daac0c399fb8788c in player.var_3800ec6808fa496d) {
      if(weapon.basename == var_daac0c399fb8788c.ref) {
        return;
      }
    }
  }

  if(weapon.basename == "iw9_pi_stimpistol_mp") {
    return;
  }

  addammo = weapons::getammooverride(weapon);
  addammo = int(ceil(numclips * addammo));

  if(weapon.isdualwield) {
    addammo *= 1;
  }

  if(getdvarint(@ "hash_bcc494117c9168d6", level.gamemodebundle.var_95fe0ab63727eb94 ?? 0)) {
    thread function_65c508765b7b72d3(player, weapon, addammo);
  }

  if(weapon.reloaddisabled) {
    maxclipammo = weaponclipsize(weapon);
    new_amount = int(min(player getweaponammoclip(weapon) + addammo, maxclipammo));
    player setweaponammoclip(weapon, new_amount);
    return;
  }

  currentstockammo = player getweaponammostock(weapon);
  player setweaponammostock(weapon, currentstockammo + addammo);
}

function function_fe824285804c3e69(gun, var_8bb1b2bde27b267c) {
  currentstock = self getweaponammostock(gun);

  if(weaponmaxammo(gun) > currentstock + var_8bb1b2bde27b267c) {
    ammogiven = var_8bb1b2bde27b267c;
  } else if(weaponmaxammo(gun) <= currentstock + var_8bb1b2bde27b267c) {
    ammogiven = weaponmaxammo(gun) - currentstock;
  }

  return ammogiven;
}

function function_65c508765b7b72d3(player, gun, var_8bb1b2bde27b267c) {
  rootname = weapon::getweaponrootname(gun);
  weapclass = weapon::function_c37ac3c4f987e506(rootname, #"classdata");
  ammogiven = player function_fe824285804c3e69(gun, var_8bb1b2bde27b267c);

  if(!isDefined(weapclass)) {
    return;
  }

  switch (weapclass) {
    case #"hash_d4f05e450448c3ec":
      lootid = getscriptbundlefieldvalue(%"hash_53c73015627b19da", #"lootid");
      break;
    case #"hash_341e88ef67be7b97":
      lootid = getscriptbundlefieldvalue(%"hash_53c73015627b19da", #"lootid");
      break;
    case #"hash_f4b0076c03d93738":
      lootid = getscriptbundlefieldvalue(%"hash_71863656aeac6d62", #"lootid");
      break;
    case #"hash_c5a1525ba35389fa":
      lootid = getscriptbundlefieldvalue(%"hash_53d81b156289695e", #"lootid");
      break;
    case #"hash_2f2d546c2247838f":
      lootid = getscriptbundlefieldvalue(%"hash_53d8171562896292", #"lootid");
      break;
    case #"hash_719417cb1de832b6":
      lootid = getscriptbundlefieldvalue(%"hash_54011b1562ac6e72", #"lootid");
      break;
    case #"hash_23209741b93850b5":
      lootid = getscriptbundlefieldvalue(%"hash_5404121562ae94fe", #"lootid");
      break;
    case #"hash_900cb96c552c5e8e":
      lootid = getscriptbundlefieldvalue(%"hash_5404171562ae9d7d", #"lootid");
      break;
    case #"hash_6191aaef9f922f96":
      lootid = getscriptbundlefieldvalue(%"hash_5404141562ae9864", #"lootid");
      break;
    default:
      break;
  }

  if(isDefined(lootid)) {
    player weapons::function_c0653262a9ca772b(lootid, ammogiven);
  }
}

function scavenger_budget_delete() {
  self delete();
}

function private function_92fed69d73e9dcaa() {
  if(!isDefined(level.gametypebundle.var_a0c4ed14ddb3f40)) {
    level.gametypebundle.var_a0c4ed14ddb3f40 = #"nowait";
  }

  switch (level.gametypebundle.var_a0c4ed14ddb3f40) {
    case #"nowait":
      return;
    case #"slowprocessing":
    default:
      script::waittillslowprocessallowed(1, 1);
      return;
  }
}

function dropscavengerfordeath(attacker, meansofdeath) {
  if(!shoulddropscavengerbag(attacker)) {
    return;
  }

  self endon(#"spawned_player");
  level endon(#"game_ended");
  self endon(#"disconnect");
  delay = meansofdeath == "MOD_EXECUTION" ? 1.5 : 0;

  if(delay > 0) {
    wait delay;
  }

  function_92fed69d73e9dcaa();

  if(!shoulddropscavengerbag(attacker)) {
    return;
  }

  if(isDefined(level.var_342a06ce4c8ccba1)) {
    self[[level.var_342a06ce4c8ccba1]](attacker);
    return;
  }

  dropscavengerfordeathinternal(attacker);
}

function dropscavengerfordeathinternal(attacker) {
  if(!isDefined(self)) {
    return;
  }

  spawntag = "j_head";

  if(self ismeatshieldvictim()) {
    spawntag = "j_spine";
  }

  dropbag = self dropscavengerbag(attacker.var_3c4fd5bc49653c60 ?? "scavenger_bag_mp", spawntag);

  if(!isDefined(dropbag)) {
    return;
  }

  dropbag.owner = attacker;
  dropbag.team = attacker.team;

  if(getdvarint(@ "hash_3dab3c02bd05b6f1", 0)) {
    dropbag.headiconid = dropbag entityheadicons::setheadicon_singleimage(dropbag.owner, "icon_perk_scavenger_patch", 1, 0, 800, 1.5, 0.1, 1, 0, undefined, 0);
  }

  dropbag ent_manager::registerspawn(1, &scavenger_budget_delete);
  dropbag setusableenabled(0);
  dropbag thread handlescavengerbagpickup(self);
  dropbag thread scavengerbagcleanupthink();
  dropbag thread scavengerbagtimeoutthink();
  dropbag thread function_b65031837a3b7163();
  function_358689d61693f12e(self);
  bots::bot_add_scavenger_bag(dropbag);
}

function shoulddropscavengerbag(attacker) {
  if(!isDefined(attacker)) {
    return false;
  }

  if(attacker == self) {
    return false;
  }

  return true;
}

function scavengerbagcleanupthink() {
  self endon(#"death");
  level endon(#"game_ended");
  self.owner utility::waittill_any("death_or_disconnect", "joined_team", "bag_timeout");

  if(isDefined(self)) {
    ent_manager::deregisterspawn();
    self delete();
  }
}

function scavengerbagtimeoutthink() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  wait self.owner.var_fe25f4465b6c0c4b ?? 20;

  if(isDefined(self)) {
    self.owner notify(#"bag_timeout");
  }
}

function function_358689d61693f12e(victim) {
  if(!getmatchrulesdata("brData", "scavengerGiveArmor")) {
    return;
  }

  if(isDefined(victim)) {
    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(victim.origin);
    namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_armor_plate", undefined, spawnoptions);
  }
}

function function_af82b7da2cc3dc15() {
  foreach(ref in self.equipment) {
    if(self.var_25fa4170c724a7fe.size > 0 && !arraycontains(self.var_25fa4170c724a7fe, ref)) {
      continue;
    }

    tableinfo = weapon::getequipmenttableinfo(ref);

    if(isDefined(tableinfo) && tableinfo.scavengerammo > 0 || isDefined(self.var_58add62774360654) && self.var_58add62774360654[ref]) {
      equipment_mp::incrementequipmentammo(ref, self.var_58add62774360654[ref] ?? tableinfo.scavengerammo);
    }
  }
}