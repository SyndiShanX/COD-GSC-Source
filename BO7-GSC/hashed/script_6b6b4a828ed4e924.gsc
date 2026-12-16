/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b6b4a828ed4e924.gsc
**********************************************/

#using script_5440ce5a82ec5485;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;

#namespace vulture_aid_augments;

function private autoexec __init__system__() {
  system::register("vulture_aid_augments", undefined, undefined, &function_4d068165a9286b6e);
}

function __init__() {
  level thread function_4d068165a9286b6e();
}

function function_4d068165a9286b6e() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  utility::registersharedfunc(#"zombie", #"hash_714e4483f900e0b8", &function_14c2b4abdb31002d);
  level._effect[#"vulture_aid_camouflage"] = loadfxasset("vfx_t10_gameplay_zm_augment_gas_cloud_concealing");
  level._effect[#"vulture_aid_fetidupgraid"] = loadfxasset("vfx_t10_gameplay_zm_augment_gas_cloud_charging");
  callback::add("zm_perk_obtained", &function_d6c7e7ef3462add);
  callback::add("on_combat_axe_used", &function_2d34a4f61c871fbf);
  callback::add(#"hash_aa7c0dbef3e86ee4", &function_1c9ac719b480fb17);
  callback::add("armor_pip_broken", &function_1c9ac719b480fb17);
  callback::add(#"hash_51b9b29ad97ed538", &function_1c9ac719b480fb17);
  callback::add("give_vulture_aid", &function_376147920beabe86);
  function_1103831922daa969();
}

function private function_1103831922daa969() {
  wait 1;
  var_984e04305f74d00f = level.zombie_augments[#"vulture_aid_picky_eater"].var_f4eee770994a896b;
  var_eee02d81801aab54 = getscriptbundle("itemspawnlist:" + var_984e04305f74d00f);
  level.var_b0ab8ba64b1718e = [];

  foreach(bundle in var_eee02d81801aab54.itementries) {
    var_8c72a7b6f4bcbf4b = bundle.itemspawnentry;

    if(isDefined(var_8c72a7b6f4bcbf4b)) {
      level.var_b0ab8ba64b1718e[var_8c72a7b6f4bcbf4b] = bundle;
    }
  }

  var_66313d6f92caabed = level.zombie_augments[#"vulture_aid_condors_reach"].var_f4eee770994a896b;
  var_e24d1daa83bc2bce = getscriptbundle("itemspawnlist:" + var_66313d6f92caabed);
  level.var_b72a8f947c6040b1 = [];

  foreach(bundle in var_e24d1daa83bc2bce.itementries) {
    var_8c72a7b6f4bcbf4b = getscriptbundle(bundle.itemspawnentry);

    if(isDefined(var_8c72a7b6f4bcbf4b.perplayerscriptable)) {
      level.var_b72a8f947c6040b1[level.var_b72a8f947c6040b1.size] = var_8c72a7b6f4bcbf4b.perplayerscriptable;
    }

    if(isDefined(var_8c72a7b6f4bcbf4b.scriptable)) {
      level.var_b72a8f947c6040b1[level.var_b72a8f947c6040b1.size] = var_8c72a7b6f4bcbf4b.scriptable;
    }
  }

  var_66313d6f92caabed = level.zombie_augments[#"vulture_aid_condors_reach"].var_f3f055a11eec0ebb;
  var_e24d1daa83bc2bce = getscriptbundle("itemspawnlist:" + var_66313d6f92caabed);

  foreach(bundle in var_e24d1daa83bc2bce.itementries) {
    var_8c72a7b6f4bcbf4b = getscriptbundle(bundle.itemspawnentry);
    level.var_b72a8f947c6040b1[level.var_b72a8f947c6040b1.size] = var_8c72a7b6f4bcbf4b.scriptable;
  }
}

function private function_14c2b4abdb31002d(params) {
  victimstruct = spawnStruct();
  victimstruct.biscritical = istrue(self.last_dmg_struct.biscritical);
  victimstruct.var_5e0be30a5816a64d = self.var_5e0be30a5816a64d;
  victimstruct.angles = self.angles;
  victimstruct.aicategory = self.aicategory;

  if(!isDefined(level.vulture_aid_augment_kill_throttle)) {
    level.vulture_aid_augment_kill_throttle = throttle::throttle_initialize("vulture_aid_augment_kill_throttle", 1);
  }

  level throttle::throttle_wait_in_queue(level.vulture_aid_augment_kill_throttle, victimstruct);

  if(isPlayer(params.eattacker) && isalive(params.eattacker)) {
    if(!isDefined(params.eattacker.var_e780a61de4233a8a)) {
      params.eattacker.var_e780a61de4233a8a = [];
    }

    params.eattacker.var_c145f4d2fcf2dc99 = undefined;

    if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_camouflage")) {
      params.eattacker.var_c145f4d2fcf2dc99 = #"vulture_aid_camouflage";
    } else if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_fetidupgraid")) {
      params.eattacker.var_c145f4d2fcf2dc99 = #"vulture_aid_fetidupgraid";
    }

    if(isDefined(params.eattacker.var_c145f4d2fcf2dc99)) {
      level function_f5dd3beb4b2825c1(params.eattacker, victimstruct);
    }

    if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_picky_eater")) {
      level function_66701232918612cf(params.eattacker, victimstruct, params.var_20a9d5ca930e86e1);
    }

    if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_carrion_luggage")) {
      level function_91936ae029165694(params.eattacker, victimstruct);
    }

    if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_extra_serving")) {
      level function_90407f7a207bb9c8(params.eattacker, victimstruct);
    }
  }
}

function private function_90407f7a207bb9c8(player, victimstruct) {
  dropchance = level.zombie_augments[#"vulture_aid_extra_serving"].var_bf1eebd6a5d1cd80 ?? 0.5;
  dropchance *= 100;

  if((victimstruct.aicategory == "special" || victimstruct.aicategory == "elite") && utility::percent_chance(dropchance)) {
    var_149193b37ce2e826 = level.perkbundles["specialty_vulture_aid"].var_91a690d121868494 ?? 0.2;
    spawn_options = common_item::function_65c7b093a7001815(victimstruct.var_5e0be30a5816a64d, victimstruct.angles);
    spawn_options.dropradiusscale = var_149193b37ce2e826;
    spawn_options.var_c580c0e8b49f1fcc = 1;
    var_149193b37ce2e826 += 0.2;
    spawn_options.spawnpositionindex = 7;
    spawn_options.var_4a4b419f66681601 = [player];
    droplist = level.zombie_augments[#"vulture_aid_extra_serving"].var_f4eee770994a896b;
    item = player common_item::function_38cde6a6acb68ea6(droplist, 1, spawn_options);
  }
}

function private function_91936ae029165694(player, victimstruct) {
  if(victimstruct.biscritical == 1 && isPlayer(player)) {
    dropchance = level.zombie_augments[#"vulture_aid_carrion_luggage"].var_bfeec9b8beb29012 ?? 5;

    if(utility::percent_chance(dropchance)) {
      var_149193b37ce2e826 = level.perkbundles["specialty_vulture_aid"].var_91a690d121868494 ?? 0.2;
      spawn_options = common_item::function_65c7b093a7001815(victimstruct.var_5e0be30a5816a64d, victimstruct.angles);
      spawn_options.dropradiusscale = var_149193b37ce2e826;
      spawn_options.var_c580c0e8b49f1fcc = 1;
      var_149193b37ce2e826 += 0.2;
      spawn_options.spawnpositionindex = 6;
      spawn_options.var_4a4b419f66681601 = [player];
      droplist = level.zombie_augments[#"vulture_aid_carrion_luggage"].var_f4eee770994a896b;
      item = player common_item::function_38cde6a6acb68ea6(droplist, 1, spawn_options);
    }
  }
}

function private function_66701232918612cf(player, victimstruct, var_20a9d5ca930e86e1) {
  if(!isPlayer(player)) {
    return;
  }

  var_f3beaab24cb4457a = ["equip_aether_blade"];

  if(isarray(var_20a9d5ca930e86e1)) {
    var_f3beaab24cb4457a = arraycombine(var_f3beaab24cb4457a, var_20a9d5ca930e86e1);
  }

  if(player.var_819dfee5ff9a56d6) {
    return;
  }

  var_6c90241f20c515f5 = undefined;

  if(utility::percent_chance(50)) {
    var_6c90241f20c515f5 = "primary";
  } else {
    var_6c90241f20c515f5 = "secondary";
  }

  if(player.equipment && player.equipment[var_6c90241f20c515f5] && arraycontains(var_f3beaab24cb4457a, player.equipment[var_6c90241f20c515f5])) {
    return;
  }

  player function_4a64c655a85f0ae4(var_6c90241f20c515f5, victimstruct);
}

function function_4a64c655a85f0ae4(slot, victimstruct) {
  if(!isDefined(level.vulture_aid_augment_equipment_drop_throttle)) {
    level.vulture_aid_augment_equipment_drop_throttle = throttle::throttle_initialize("vulture_aid_augment_equipment_drop_throttle", 1);
  }

  level throttle::throttle_wait_in_queue(level.vulture_aid_augment_equipment_drop_throttle, victimstruct);
  var_d7c96fc4f4c96b12 = undefined;
  currentprimary = item_equipment::function_e9df1741d677f1bb();
  currentsecondary = item_equipment::function_c6a7cabfb1d70632();
  dropchance = level.zombie_augments[#"vulture_aid_picky_eater"].var_acdd40f188089acc ?? 5;

  switch (slot) {
    case #"hash_325cb2e66f67d5b9":
      var_d7c96fc4f4c96b12 = currentprimary;
      break;
    case #"hash_511d3c24fcedcdb1":
      var_d7c96fc4f4c96b12 = currentsecondary;
      break;
    default:
      break;
  }

  var_9cb25fbfa107968f = level.var_b0ab8ba64b1718e[var_d7c96fc4f4c96b12.name];

  if(isDefined(var_9cb25fbfa107968f)) {
    if(var_9cb25fbfa107968f.weight > 0) {
      dropchance = level.zombie_augments[#"vulture_aid_picky_eater"].var_74d5d15786d40794 ?? 1;
    } else {
      dropchance = 0;
    }
  }

  if(utility::percent_chance(dropchance)) {
    if(!isDefined(var_d7c96fc4f4c96b12)) {
      return;
    }

    if(!isDefined(var_d7c96fc4f4c96b12.name)) {
      return;
    }

    dropquantity = level.zombie_augments[#"vulture_aid_picky_eater"].var_673b0ffde5ace64a ?? 1;
    var_149193b37ce2e826 = level.perkbundles["specialty_vulture_aid"].var_91a690d121868494 ?? 0.2;
    var_149193b37ce2e826 += 0.2;
    spawn_options = common_item::function_65c7b093a7001815(victimstruct.var_5e0be30a5816a64d, victimstruct.angles);
    spawn_options.dropradiusscale = var_149193b37ce2e826;
    spawn_options.spawnpositionindex = 5;
    common_item::function_61c2c0251e742ffd(var_d7c96fc4f4c96b12.name, dropquantity, spawn_options);
  }
}

function private function_f5dd3beb4b2825c1(player, victimstruct) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  if(!isDefined(player.var_e780a61de4233a8a[player.var_c145f4d2fcf2dc99])) {
    player.var_e780a61de4233a8a[player.var_c145f4d2fcf2dc99] = 0;
  }

  if(gettime() >= player.var_e780a61de4233a8a[player.var_c145f4d2fcf2dc99]) {
    procchance = level.zombie_augments[player.var_c145f4d2fcf2dc99].procchance ?? 20;

    if(!isDefined(player.var_8177d2887441d046)) {
      player.var_8177d2887441d046 = 0;
    }

    if(isDefined(procchance) && utility::percent_chance(procchance) && player.var_8177d2887441d046 < 3) {
      level thread function_fbba686c2b45ca6e(victimstruct.var_5e0be30a5816a64d, player);
      level thread function_eb37a5b1b3bf78cb(victimstruct.var_5e0be30a5816a64d, player);
      player.var_e780a61de4233a8a[player.var_c145f4d2fcf2dc99] = gettime() + utility::function_4b74c15943231980(level.zombie_augments[player.var_c145f4d2fcf2dc99].cooldowntime ?? 20);
    }
  }
}

function private function_fbba686c2b45ca6e(position, owner) {
  level endon(#"game_ended");

  if(!isPlayer(owner)) {
    return;
  }

  owner.var_8177d2887441d046++;
  fx_model = utility::spawn_tag_origin(position + (0, 0, 20), (0, 0, 0));
  fx_model show();
  triggermaxsize = level.zombie_augments[owner.var_c145f4d2fcf2dc99].radius ?? 70;
  trigger = spawn("trigger_radius", position, 0, triggermaxsize, triggermaxsize);
  trigger endon(#"death");
  trigger.owner = owner;
  trigger.playersintrigger = [];
  trigger.var_4b47655c33f51e24 = fx_model;
  waitframe();

  if(isPlayer(trigger.owner)) {
    fx = playfxontagforclients(level._effect[owner.var_c145f4d2fcf2dc99], fx_model, "tag_origin", trigger.owner);
  }

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](trigger, &function_1a446d215fa69f28, &function_7a96e24dc69940a6);
  }

  duration = level.zombie_augments[owner.var_c145f4d2fcf2dc99].duration ?? 7;
  wait duration;
  trigger thread function_9f3b09c2b03a8124();
}

function private function_9f3b09c2b03a8124() {
  foreach(player in self.playersintrigger) {
    if(!isDefined(player)) {
      continue;
    }

    function_7a96e24dc69940a6(player, self);
  }

  if(isPlayer(self.owner)) {
    self.owner.var_8177d2887441d046 = 0;
  }

  self.var_4b47655c33f51e24 thread function_e87ad71b5f4d876e();
  self delete();
}

function private function_e87ad71b5f4d876e() {
  var_df82735a380280da = #"vulture_aid_camouflage";
  var_ab19f3771635f49b = #"vulture_aid_fetidupgraid";

  if(isDefined(self)) {
    stopFXOnTag(level._effect[var_df82735a380280da], self, "tag_origin");
    stopFXOnTag(level._effect[var_ab19f3771635f49b], self, "tag_origin");
    wait 3;
    self delete();
  }
}

function private function_1a446d215fa69f28(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  if(trigger.owner == player) {
    if(player.var_c145f4d2fcf2dc99 == #"vulture_aid_camouflage") {
      if(player getscriptablepartstate("zm_generic_fx", 1) == "invisible") {
        return;
      }
    }

    if(isDefined(trigger.playersintrigger[player getentitynumber()])) {
      return;
    }

    trigger.playersintrigger[player getentitynumber()] = player;
    player.var_d6a4c8d12e422b28 = 1;

    if(player.var_c145f4d2fcf2dc99 == #"vulture_aid_camouflage") {
      player thread function_3b7228afd1cd9f9c();
      return;
    }

    if(player.var_c145f4d2fcf2dc99 == #"vulture_aid_fetidupgraid") {
      player thread function_4dffa5fc2883754();
    }
  }
}

function private function_7a96e24dc69940a6(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  if(trigger.owner == player) {
    trigger.playersintrigger[player getentitynumber()] = undefined;
    player function_7f4dc0343c6512e7();
  }
}

function private function_3b7228afd1cd9f9c() {
  waitframe();

  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  utility::function_32b24db3127bff40("vulture_aid_camouflage_fx", "camouflage_fx_on");
  val::set("vulture_augment_camouflage", "ignoreme", 1);
  pbgpostfxbundlestart(self, %"cer_zm_hidden_smoke_vignette");
}

function private function_4dffa5fc2883754() {
  self notify(#"hash_833428408d1b4ad0");
  self endon(#"hash_833428408d1b4ad0");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();

  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  utility::function_32b24db3127bff40("vulture_aid_fetid_upgrade_fx", "fetid_upgrade_fx_on");

  while(self.var_d6a4c8d12e422b28) {
    var_9190cad35b46762c = level.zombie_augments[#"vulture_aid_fetidupgraid"].var_4335b050d6c1995d ?? 2;
    wait var_9190cad35b46762c;

    if(isPlayer(self) && isalive(self)) {
      if(!level.superglobals.var_7528e3d743bcb734 && !self.var_2364be08b6facb67 && self.var_d6a4c8d12e422b28) {
        pointsgiven = level.zombie_augments[#"vulture_aid_fetidupgraid"].var_8797d2812132f26d ?? 5;
        supers_mp::givesuperpoints(pointsgiven);
      }
    }
  }
}

function private function_7f4dc0343c6512e7() {
  if(!isPlayer(self)) {
    return;
  }

  self.var_d6a4c8d12e422b28 = 0;

  if(self.var_c145f4d2fcf2dc99 == #"vulture_aid_camouflage") {
    val::reset("vulture_augment_camouflage", "ignoreme");
    pbgpostfxbundleend(self, %"cer_zm_hidden_smoke_vignette");
  }

  utility::function_32b24db3127bff40("vulture_aid_camouflage_fx", "camouflage_fx_off");
  utility::function_32b24db3127bff40("vulture_aid_fetid_upgrade_fx", "fetid_upgrade_fx_off");
}

function private function_eb37a5b1b3bf78cb(position, player) {
  level endon(#"game_ended");
  wait 0.2;

  if(isPlayer(player)) {
    soundorg = spawn("script_origin", position);
    soundorg playLoopSound("smoke_grenade_smoke_lp");
    duration = level.zombie_augments[player.var_c145f4d2fcf2dc99].duration ?? 7;
    wait duration - 3;
    thread utility::play_sound_in_space("smoke_grenade_smoke_tail", position);

    if(isDefined(soundorg)) {
      soundorg stoploopsound();
    }

    soundorg delete();
  }
}

function private function_376147920beabe86(params) {
  function_1c9ac719b480fb17({});
  function_1c9ac719b480fb17({});
  function_1c9ac719b480fb17({});
}

function private function_1c9ac719b480fb17(params) {
  if(params.var_a020da1150a5423e < 1) {
    return;
  }

  currentcount = armor::function_22290101992e4874();

  if(currentcount <= 0) {
    return;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_vulture_aid", #"vulture_aid_replate")) {
    var_29f0796005cbd34b = armor::function_3988e68b87d5acc0() ?? 1;
    var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 125;
    var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 300;
    var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 669;
    var_76c67b4b8a9ef4da = 0;

    switch (var_29f0796005cbd34b) {
      case 1:
        var_76c67b4b8a9ef4da = self.armorhealth == 0;
        break;
      case 2:
        var_e2560e7a98540207 = var_554023bac16105cf / 2;
        var_76c67b4b8a9ef4da = self.armorhealth <= var_e2560e7a98540207;
        break;
      case 3:
        var_e2560e7a98540207 = var_3dc0c4e27d22d986 / 3;
        var_76c67b4b8a9ef4da = self.armorhealth <= var_e2560e7a98540207 * 2;
        break;
    }

    if(!self.var_ae30f86752261e5f && var_76c67b4b8a9ef4da) {
      var_2dd7c88bb63c3ced = 0;

      if(isDefined(level.var_6b5a5711823ede8c)) {
        var_2dd7c88bb63c3ced = self[[level.var_6b5a5711823ede8c]]();
      } else {
        var_3b4517e2840c4873 = max(1, armor::function_cb22658f54166b6b());
        var_2dd7c88bb63c3ced = int(self.armorhealth + var_3b4517e2840c4873);
      }

      if(isDefined(self.pers["telemetry"]) && isDefined(self.pers["telemetry"].armor_equipped)) {
        self.pers["telemetry"].armor_equipped++;
      }

      armor::setarmorhealth(var_2dd7c88bb63c3ced);
      newcount = maxint(0, currentcount - 1);
      armor::function_b359444c252374fc(newcount);
      challenges::function_4cfe18f48cc7a55c(self, undefined, level.armorref ?? "equip_armorplate");

      if(isDefined(self.armorapplied)) {
        self.armorapplied += 1;
      }

      if(utility::issharedfuncdefined(#"game", #"hash_fb0cbf750a27a0bc")) {
        utility::callsharedfunc(#"game", #"hash_fb0cbf750a27a0bc");
      }

      callback::callback(#"hash_42a07c459e05796d");

      if(armor::function_7cab715322b410f3() == self.maxarmorhealth) {
        level notify("equiped_full_armor_" + self.team, self);
      }
    }
  }
}

function private function_d6c7e7ef3462add(params) {
  if(params.var_ffc1674def575bfa == "specialty_vulture_aid") {
    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_condors_reach")) {
      thread function_36cfe0c4d555f84e();
    }
  }
}

function private function_36cfe0c4d555f84e() {
  self notify(#"hash_7155895b6ae95855");
  self endon(#"hash_7155895b6ae95855");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon("specialty_vulture_aid" + "_stop");

  while(true) {
    if(isPlayer(self)) {
      var_c8773be93487538e = level.var_b72a8f947c6040b1;

      if(isDefined(var_c8773be93487538e)) {
        range = level.zombie_augments[#"vulture_aid_condors_reach"].radius ?? 150;
        var_12de6830580267f4 = getlootscriptablearrayinradius(var_c8773be93487538e, undefined, self.origin, range);

        foreach(item in var_12de6830580267f4) {
          waitframe();

          if(!isDefined(item)) {
            continue;
          }

          if(item.disable) {
            continue;
          }

          itembundle = common_item::function_6b8ff3d5f2688336(item);
          itembundlename = common_item::function_33a2c00e46263d99(item);

          if(common_item::function_5f81801cb8c86ac2(itembundlename, itembundle, item, 1)) {
            common_item::function_96119bed8ab4c5d9(item, 1, 0, 0);
          }
        }
      } else {
        assertmsg("<dev string:x24>");
      }
    }

    wait 0.2;
  }
}

function private function_2d34a4f61c871fbf(params) {
  if(!isPlayer(self.owner)) {
    return;
  }

  if(!self.owner utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_vulture_aid", #"vulture_aid_condors_reach")) {
    self.owner.var_e771ace57fbed908 = undefined;
    return;
  }

  self.owner.var_e771ace57fbed908 = level.zombie_augments[#"vulture_aid_condors_reach"].radius ?? 150;
}