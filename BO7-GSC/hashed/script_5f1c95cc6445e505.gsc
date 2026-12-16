/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f1c95cc6445e505.gsc
**********************************************/

#using script_152a94b9023267bb;
#using script_169d47bdecd29782;
#using script_57da0aefc6aa9587;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_6987d5d0d8fb28af;

function private autoexec __init__system__() {
  system::register(#"hash_c3245cd78b7d3b1d", #"hash_7d1dc27f492e495e", &function_552428f5ac9f6827, undefined);
}

function private function_552428f5ac9f6827() {
  if(!ob::function_8e85a31e9afefe86().var_f5fa39823e8b379c) {
    return;
  }

  if(!getdvarint(@ "hash_606e7f8744abc602", 1)) {
    return;
  }

  utility::registersharedfunc(#"hash_4f93ce53dc44f659", #"hash_96311e9632714e16", &function_c31f62a19c233ef);
  utility::registersharedfunc(#"ai", #"hash_943a38c7079b79ec", &function_cd016242b32f0cbb);
  callback::add(#"hash_2689c7dba834e42a", &function_c3e63793e6f7c807);
  callback::add("on_tacmap_ping_scriptable_or_ent", &on_tacmap_ping_scriptable_or_ent);
  callback::add(#"hash_91f2a0e70afebfe1", &function_809beca7ddc8cb8a);
  callback::add(#"ob_exfil_success", &function_2ad62ff5a4a3948c);
  callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
  callback::add(#"player_used_item", &function_34da42d1c47d3917);
  callback::add(#"hash_e2c6786dd2a9063", &function_9d441c0357f35500);
  callback::add(#"hash_4764e49d7d893055", &function_9fa9ab57e7267293, #"hash_4764e49d7d893055");
  callback::add(#"hash_6dd7cb9b2c07028f", &function_9fa9ab57e7267293, #"hash_6dd7cb9b2c07028f");
  callback::add(#"virgo_nm_complete", &function_9fa9ab57e7267293, #"virgo_nm_complete");
  callback::add(#"hash_d384ebc554244e80", &function_9fa9ab57e7267293, #"hash_d384ebc554244e80");
  callback::add(#"hash_d363806be03c911b", &function_9fa9ab57e7267293, #"hash_d363806be03c911b");
}

function private function_c3e63793e6f7c807(sparams) {
  assert(isPlayer(self));
  player = self;
  player notify(#"quest_start", sparams);
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_d6e6bc790a472e53":
      player thread function_ac38c7090135bfae(#"hash_2598b8b3b57f19d3");
      break;
  }
}

function private function_ac38c7090135bfae(var_9be993c793258854) {
  self notify(#"hash_1e64846a01a12692");
  self endon(#"hash_1e64846a01a12692");
  self endon(#"quest_start", #"disconnect");

  while(true) {
    wait 1;
    Exotic = 0;

    foreach(weapon in self.primaryweapons) {
      if(weapon::function_52f1736c4c1b06d4(weapon) || 5 == item_weapon::function_fb81bd2fe070faa6(weapon)) {
        Exotic = 1;
        break;
      }
    }

    if(Exotic || weapon::function_52f1736c4c1b06d4(self.meleeweapons[0]) || 5 == item_weapon::function_fb81bd2fe070faa6(self.meleeweapons[0])) {
      level callback::callback(#"have_exotic_weapon", {
        #players: [self]
      });
      utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", self, var_9be993c793258854);
      return;
    }
  }
}

function private function_c31f62a19c233ef(player, activityinstance, contract = 0) {
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_123238699eeb90d1":
      if("REV_OB_MERC_CAMP" == activityinstance.type) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_fce95265dea04091");
      } else if("REV_OB_SUPPLY_DROP" == activityinstance.type) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_8ad8621231bc4fc7");
      }

      break;
    case #"hash_123235699eeb8bb8":
      if(contract) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_6c498c1551e90a79");
      } else {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_5c9173d1e07f9738");
      }

      break;
    case #"hash_123236699eeb8d6b":
      if("REV_OB_HARVESTERORB" == activityinstance.type) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_30df8407404af0ae");
      } else if("REV_OB_TARGET_ELIMINATION" == activityinstance.type && activityinstance.var_6e8150083c0db71d) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_caf42906393afa8f");
      }

      break;
    case #"hash_12323b699eeb95ea":
      if("REV_OB_MERC_STRONGHOLD" == activityinstance.type) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_94673cc347fd24d9");
      }

      break;
    case #"hash_12323c699eeb979d":
      if("REV_OB_SURPRISE_SHIPMENT" == activityinstance.type && player.region_difficulty != "difficulty_easy") {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_34847ffbb5a4b844");
      } else if("REV_OB_MYSTERY_CARGO" == activityinstance.type && player.region_difficulty != "difficulty_easy") {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_db37c989b3ac29c4");
      }

      break;
    case #"hash_123239699eeb9284":
      if("REV_OB_PRIME_TARGET" == activityinstance.type && !(player.region_difficulty == "difficulty_easy" || player.region_difficulty == "difficulty_normal")) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_4ec48222ede72c34");
      } else if("REV_OB_CONTRACT_HVT" == activityinstance.type && !(player.region_difficulty == "difficulty_easy" || player.region_difficulty == "difficulty_normal")) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_a71ed41277a480f");
      }

      break;
    case #"hash_123230699eeb8339":
      if("OB_SCORPIO_INTERIOR" == activityinstance.type || "REV_OB_POI_BOSS" == activityinstance.type || "REV_OB_VTOL_BOSS" == activityinstance.type || "REV_OB_CRADLE_BOMB" == activityinstance.type || "REV_OB_TOXIN_BOMB" == activityinstance.type) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_dc831139f3316d31");
      }

      break;
    case #"hash_d6e6bc790a472e53":
      if("REV_OB_STRIKE_BOSS" == activityinstance.type) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_a210cd401257ea02");
        level thread namespace_e52e82535a3b9994::function_a406d05b0a28590a([player], "aries");
      }

      break;
    case #"hash_ce158a6f1971f5ae":
      if("REV_OB_ABOM_HUNT" == activityinstance.type) {
        level thread namespace_e52e82535a3b9994::function_a406d05b0a28590a([player], "virgo");
      }

      break;
    case #"hash_726a81f83d96bc09":
      if("REV_OB_POSSESSED_CONVOY" == activityinstance.type) {
        level thread namespace_e52e82535a3b9994::function_a406d05b0a28590a([player], "gemini");
      }

      break;
    case #"hash_6bf025828351a44c":
      if("REV_OB_LOCKED_IN" == activityinstance.type) {
        level thread namespace_e52e82535a3b9994::function_a406d05b0a28590a([player], "libra");
      }

      break;
  }
}

function private function_2ad62ff5a4a3948c(sparams) {
  assert(isPlayer(self));
  player = self;
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_123235699eeb8bb8":
      utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_703786bf7a60904f");
      break;
  }
}

function private function_8c5e06ee1e60aeb7(sparams) {
  var_985d2c8ba3f95df9 = [];
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(isarray(self.var_57700436ec65d38c) && (ai_tier == 2 || ai_tier == 3)) {
    foreach(player in self.var_57700436ec65d38c) {
      if(!isPlayer(player)) {
        continue;
      }

      var_985d2c8ba3f95df9[var_985d2c8ba3f95df9.size] = player;
    }

    if(!var_985d2c8ba3f95df9.size) {
      return;
    }
  } else {
    if(!isPlayer(sparams.eattacker)) {
      return;
    }

    var_985d2c8ba3f95df9[var_985d2c8ba3f95df9.size] = sparams.eattacker;
  }

  killingplayer = sparams.eattacker;

  foreach(player in var_985d2c8ba3f95df9) {
    var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

    switch (var_aed4d8ff7c73a952) {
      case #"hash_123235699eeb8bb8":
        if(killingplayer == player && weapon::iskillstreakweaponname(sparams.sweapon.basename)) {
          utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_f6c7131faf1b4541");
        }

        break;
      case #"hash_12323a699eeb9437":
        if(self.type == "zombie" && !(player.region_difficulty == "difficulty_easy" || player.region_difficulty == "difficulty_normal")) {
          if(killingplayer == player && self._blackboard.var_d922503bad49d017 && gettime() - self._blackboard.var_d922503bad49d017 == 0) {
            utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_1bb31237982cff82");
          }

          if(ai_tier == 2) {
            utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_41c45d99c0299120");
          } else if(ai_tier == 3) {
            utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_48090da33904f753");
          }
        }

        break;
      case #"hash_12322f699eeb8186":
        if(!(player.region_difficulty == "difficulty_easy" || player.region_difficulty == "difficulty_normal" || player.region_difficulty == "difficulty_hard")) {
          if(ai_tier == 3) {
            utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_ce22addd815f3b14");
          }
        }

        break;
    }
  }
}

function private on_tacmap_ping_scriptable_or_ent(sparams) {
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", self);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_123238699eeb90d1":
      if("REV_OB_MERC_CAMP" == sparams.target.activity_instance.type) {
        var_f80a400bf692eb93 = namespace_70be3ee5d94921c2::function_be2516732994b5d6();
        var_e251ab0e6629fbf3 = 0;
        var_e251ab0e6629fbf3 = challenges::function_a23641f33e985edb(var_e251ab0e6629fbf3, var_f80a400bf692eb93[#"direct_line_ping"]);
        utility::callsharedfunc(#"challenges", #"hash_2310b572de8d15ac", self, var_e251ab0e6629fbf3);
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", self, #"hash_ec715bf3750b9d7b");
      }

      break;
    default:
      break;
  }
}

function private function_809beca7ddc8cb8a(sparams) {
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", sparams.player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_12323b699eeb95ea":
      if(sparams.var_348c69fddae40dc6 && sparams.var_348c69fddae40dc6 == #"hash_51e40c907cc5dbce") {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", sparams.player, #"hash_15231adff548f217");
      }

      break;
    case #"hash_12323c699eeb979d":
      if(sparams.var_348c69fddae40dc6 && sparams.var_348c69fddae40dc6 == #"hash_3a14200176a3c4aa" && sparams.player.region_difficulty != "difficulty_easy") {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", sparams.player, #"hash_3fd3cc2f37a6f759");
      }

      break;
    case #"hash_12322f699eeb8186":
      if(sparams.var_348c69fddae40dc6 && sparams.var_348c69fddae40dc6 == #"on_obtain_elite_weapon" && !(sparams.player.region_difficulty == "difficulty_easy" || sparams.player.region_difficulty == "difficulty_normal" || sparams.player.region_difficulty == "difficulty_hard")) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", sparams.player, #"hash_4ab291f9395eb817");
      }

      break;
    default:
      break;
  }
}

function private function_34da42d1c47d3917(sparams) {
  assert(isPlayer(self));
  player = self;
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_123238699eeb90d1":
      if(isstring(sparams.item.type) && issubstr(sparams.item.type, "killstreak") || isweapon(sparams.item.weaponobj) && weapon::iskillstreakweapon(sparams.item.weaponobj)) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_4eea8caa7f43c7bb");
      }

      break;
  }
}

function private function_9d441c0357f35500(sparams) {
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", sparams.player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_123230699eeb8339":
      info = namespace_70be3ee5d94921c2::function_414273e1142aa748(sparams);

      if(info.rarity == 6) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", sparams.player, #"hash_b57f5ccc183ffab2");
      }

      break;
    case #"hash_d6e6bc790a472e53":
      info = namespace_70be3ee5d94921c2::function_414273e1142aa748(sparams);

      if(info.skillcategory == #"nightmare") {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", sparams.player, #"hash_2d6bde1ec4918103");
      }

      break;
  }
}

function private function_9fa9ab57e7267293(sparams, var_f6e40d92e436327f) {
  players = sparams.players;

  if(!players || players.size == 0) {
    return;
  }

  foreach(player in players) {
    var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

    switch (var_aed4d8ff7c73a952) {
      case #"hash_d6e6bc790a472e53":
        if(var_f6e40d92e436327f == #"hash_6dd7cb9b2c07028f") {
          utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_4d34d6b59cad27d3");
        }

        break;
    }
  }
}

function function_cd016242b32f0cbb(var_407c65c25802195b) {
  self.var_407c65c25802195b = var_407c65c25802195b;
}