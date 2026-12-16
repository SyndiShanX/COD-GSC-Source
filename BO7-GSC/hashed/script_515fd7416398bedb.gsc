/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_515fd7416398bedb.gsc
**********************************************/

#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_91592ddbb252e85a;

function private autoexec __init__system__() {
  system::register(#"hash_10ca0141e2d6609b", #"blackhole_bomb", &main, undefined);
}

function private main() {
  level.var_bc75d47c88b4c3cc = 1;
  level.var_3f5d2a9c52592654 = &function_ee48ae614b52e217;
  level.var_38c5fa2d18ab8362 = &function_a2e1984a924f73ee;
  utility::registersharedfunc(#"hash_10ca0141e2d6609b", #"hash_a036ff8b4156ec99", &function_2a49f9fa9277a208);
  utility::registersharedfunc(#"hash_10ca0141e2d6609b", #"hash_c75006e0ddcb3da4", &function_bcfc2c555363a3b5);
}

function function_2a49f9fa9277a208(var_67578e1bf0795c52) {
  if(isarray(var_67578e1bf0795c52)) {
    if(isPlayer(self)) {
      self.var_18b16b62bdc6de6c = var_67578e1bf0795c52;
    } else {
      level.var_18b16b62bdc6de6c = var_67578e1bf0795c52;
    }

    return;
  }

  if(isstring(var_67578e1bf0795c52)) {
    if(isPlayer(self)) {
      self.var_18b16b62bdc6de6c = [var_67578e1bf0795c52];
      return;
    }

    level.var_18b16b62bdc6de6c = [var_67578e1bf0795c52];
  }
}

function function_bcfc2c555363a3b5() {
  if(isPlayer(self)) {
    self.var_18b16b62bdc6de6c = undefined;
    return;
  }

  level.var_18b16b62bdc6de6c = undefined;
}

function private function_aa2c8c826e715283(player) {
  if(!isPlayer(player)) {
    return false;
  }

  if(utility::issharedfuncdefined(#"game", #"iscommonitemenabled")) {
    if(!utility::callsharedfunc(#"game", #"iscommonitemenabled")) {
      return false;
    }

    return (utility::issharedfuncdefined(#"game", #"hash_6a1940cb87219089") && utility::issharedfuncdefined(#"game", #"getitembundlenamefromref"));
  }

  return false;
}

function private function_ee48ae614b52e217() {
  if(!isPlayer(self.owner)) {
    return;
  }

  if(self.var_86a92c8c1a46b058) {
    println("<dev string:x24>");
    return;
  }

  if(self.owner utility::ent_flag("is_usurped_power_grabbed") || self.owner.var_87522aee8be7890b.ref || self.owner.var_819dfee5ff9a56d6) {
    return;
  }

  if(isDefined(level.var_6f5cbfe6aee65f4) && isDefined(self.equipmentref) && isDefined(self.owner)) {
    self.owner[[level.var_6f5cbfe6aee65f4]](self.equipmentref, "secondary", 1);
    return;
  }

  if(function_aa2c8c826e715283(self.owner)) {
    item_bundle_name = utility::callsharedfunc(#"game", #"getitembundlenamefromref", self.equipmentref);

    if(!isDefined(item_bundle_name)) {
      return;
    }

    item_bundle = getscriptbundle(item_bundle_name);
    var_45b48c973cff1e0b = spawnStruct();
    var_45b48c973cff1e0b.count = 1;
    var_45b48c973cff1e0b.type = item_bundle.scriptable;
    self.owner utility::callsharedfunc(#"game", #"hash_6a1940cb87219089", var_45b48c973cff1e0b, 0);
  }
}

function private function_a2e1984a924f73ee(player) {
  var_5857136b81514fc5 = [];
  current_zone = zone_manager::function_90e5c3e2272b0130(player.origin);

  if(isDefined(player.var_7ab4c9acb317c405)) {
    return player.var_7ab4c9acb317c405;
  } else if(isDefined(player.var_18b16b62bdc6de6c)) {
    var_5857136b81514fc5 = player.var_18b16b62bdc6de6c;
  } else if(isDefined(level.var_18b16b62bdc6de6c)) {
    var_5857136b81514fc5 = level.var_18b16b62bdc6de6c;
  } else if(isDefined(current_zone)) {
    var_c96b1c3cfbbd6aac = current_zone zone_manager::function_9be530aafa9bf229(1, 1);
    var_5857136b81514fc5 = var_c96b1c3cfbbd6aac;

    foreach(var_82733f6af6e5f6d7 in var_c96b1c3cfbbd6aac) {
      var_6302eabfde729d39 = var_82733f6af6e5f6d7 zone_manager::function_9be530aafa9bf229(1, 1);
      var_5857136b81514fc5 = arraycombineunique(var_5857136b81514fc5, var_6302eabfde729d39);
    }

    var_5857136b81514fc5 = arrayremove(var_5857136b81514fc5, current_zone);
  } else {
    var_5857136b81514fc5 = level zone_manager::function_837775e52b9d5825();
  }

  var_5857136b81514fc5 = arrayrandomize(var_5857136b81514fc5);
  var_9df8dd0741c4131f = undefined;

  foreach(var_cecc19e6c4d98106 in var_5857136b81514fc5) {
    zone_name = isstring(var_cecc19e6c4d98106) ? var_cecc19e6c4d98106 : var_cecc19e6c4d98106.zone_name;
    var_c53b20109b95d87 = zone_manager::function_9dd25e9fb0ecd45b(zone_name);

    if(var_c53b20109b95d87.size > 0) {
      var_de435e467b3e2b2e = var_c53b20109b95d87.size > 1 ? utility::array_random(var_c53b20109b95d87) : var_c53b20109b95d87[0];
      spawn_location = player namespace_af5a2e4a7277c1d::function_d6478754a8814223(var_de435e467b3e2b2e);

      if(isDefined(spawn_location)) {
        if(current_zone && var_de435e467b3e2b2e.zone_name == current_zone.zone_name) {
          var_9df8dd0741c4131f = spawn_location.origin;
          continue;
        }

        return spawn_location.origin;
      }
    }
  }

  return var_9df8dd0741c4131f;
}