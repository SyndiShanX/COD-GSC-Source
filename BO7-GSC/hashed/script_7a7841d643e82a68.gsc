/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7a7841d643e82a68.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_91a64e0b653c3816;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"vehicle_summoner_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"vehicle_summoner_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"vehicle_summoner_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add("super_vehicle_summoner_enter_passenger", &function_b5569d25fc72a6bd);
  level callback::add("super_vehicle_summoner_exit_passenger", &function_bc6962387fc2269);
  level zombie_utils::function_dfae6a5bd222c586(&function_943d8dd3946c8611);
  level agent_utils::function_168d65b5587f8d40(&function_943d8dd3946c8611);
  utility::registersharedfunc("super_vehicle_summoner", #"hash_f10eb0c08ca64317", &function_1ea2e13bc836ebea);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_9f9910e83b86adee = {
    #var_7300d6c4266cb468: undefined, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"vehicle_summoner_upgrade_ended");
  function_eb46aa1fb7c8ca55(0, var_337abaf6a67108d0);
  function_8e73afa24308722a(0, var_337abaf6a67108d0, 1);
  self.var_9f9910e83b86adee = undefined;
}

function private function_1ea2e13bc836ebea() {
  bundle = self.var_9f9910e83b86adee.bundle;
  return {
    #var_b6bb45a65271cc98: bundle.var_a872e2910a408cc2, #var_4ad99a00ad8a0f91: bundle.var_7fa1e68a7bd12577, #pointsneeded: bundle.var_bbb123f57abfbd16
  };
}

function private function_731c6c7a5b969b3f(vehicle) {
  return vehicle.owner.var_9f9910e83b86adee;
}

function private function_5cdb72b67a4c93cd() {
  return function_29a6efce52b3b44() || self.var_9f9910e83b86adee.var_7300d6c4266cb468;
}

function private function_8e73afa24308722a(enabled, bundle, var_ee5a913646e7aa5a) {
  if(enabled) {
    var_a0102079ad2250f9 = !callback::exists(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, bundle);
    assert(var_a0102079ad2250f9);

    if(var_a0102079ad2250f9) {
      callback::add(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, bundle);
    }

    return;
  }

  if(var_ee5a913646e7aa5a || !function_5cdb72b67a4c93cd()) {
    if(callback::exists(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, bundle)) {
      callback::remove(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, bundle);
    }
  }
}

function private function_b5569d25fc72a6bd(params) {
  if(!function_731c6c7a5b969b3f(params.vehicle)) {
    return;
  }

  function_8e73afa24308722a(1, params.vehicle.owner.var_9f9910e83b86adee.bundle);
}

function private function_73193962f612df69(bundle) {
  return bundle.var_1e69b074d48e8331 && (bundle.var_7e32cd4063888f21 || bundle.var_34d5702344bcbb1f);
}

function private function_7b48a9cfdf8ebdd(bundle, var_55751198478e87d9) {
  thread function_cab4acd5859aa538(bundle);

  foreach(occupant in var_55751198478e87d9.occupants) {
    occupant function_8e73afa24308722a(0, bundle, 1);
    occupant thread function_cab4acd5859aa538(bundle);
  }
}

function private function_bc6962387fc2269(params) {
  if(!function_731c6c7a5b969b3f(params.vehicle)) {
    return;
  }

  bundle = params.vehicle.owner.var_9f9910e83b86adee.bundle;
  function_8e73afa24308722a(0, bundle);

  if(function_73193962f612df69(bundle) && params.vehicle.owner == self) {
    function_7b48a9cfdf8ebdd(bundle, params.vehicle);
  }
}

function private function_29a6efce52b3b44() {
  return self.vehicle.occupants && arraycontains(self.vehicle.occupants, self);
}

function private function_1ac4e4884311c1c0(params, bundle) {
  var_c5f592ad85a09149 = bundle.var_b2af05b1a15e077f;

  if(var_c5f592ad85a09149 && params.victim function_29a6efce52b3b44()) {
    params.idamage -= params.idamage * var_c5f592ad85a09149;
    params.victim function_4e07b6f171656107(bundle);
    params.victim.vehicle function_fa85530815af5758(bundle);
  }

  var_64273038fb089251 = bundle.var_7e32cd4063888f21;

  if(var_64273038fb089251 && self.var_9f9910e83b86adee.var_7300d6c4266cb468) {
    params.idamage -= params.idamage * var_64273038fb089251;
    params.victim function_4e07b6f171656107(bundle);
  }
}

function private function_4e07b6f171656107(bundle) {
  if(bundle.var_576cc36e72822336 && bundle.var_b443894bf917a6f4) {
    self setscriptablepartstate(bundle.var_576cc36e72822336, bundle.var_b443894bf917a6f4, 1);
  }
}

function private function_fa85530815af5758(bundle) {
  if(bundle.var_ee1525fe46c6b542 && bundle.var_8a260ff732254130) {
    self setscriptablepartstate(bundle.var_ee1525fe46c6b542, bundle.var_8a260ff732254130, 1);
  }
}

function private function_8934995386943d83(enabled, bundle) {
  if(bundle.var_34d5702344bcbb1f) {
    val::set(#"vehicle_summoner_upgrade", "damage", !enabled);
    function_48bb493e6cb7a9bb(enabled, bundle);
  }
}

function private function_48bb493e6cb7a9bb(enabled, bundle) {
  if(enabled) {
    val::set(#"vehicle_summoner_upgrade", "damage_protection_omnvar", "ui_squadmate_show_damage_protection_" + self.sessionuimemberindex);

    if(bundle.var_8f1ffea5dc37deaf && bundle.var_3753ef47b7072066) {
      self setscriptablepartstate(bundle.var_8f1ffea5dc37deaf, bundle.var_3753ef47b7072066, 0);
    }

    if(bundle.var_df318aa3385ad99c) {
      val::set(#"vehicle_summoner_upgrade", "damage_protection_pgb_post_fx", bundle.var_df318aa3385ad99c);
    }

    if(bundle.var_31d78fb28873b424) {
      self playsoundtoplayer(bundle.var_31d78fb28873b424, self);
    }

    return;
  }

  val::reset(#"vehicle_summoner_upgrade", "damage_protection_omnvar");

  if(bundle.var_8f1ffea5dc37deaf && bundle.var_b4da6ab784d21148) {
    self setscriptablepartstate(bundle.var_8f1ffea5dc37deaf, bundle.var_b4da6ab784d21148, 0);
  }

  if(bundle.var_df318aa3385ad99c) {
    val::reset(#"vehicle_summoner_upgrade", "damage_protection_pgb_post_fx");
  }
}

function private function_eb46aa1fb7c8ca55(enabled, bundle) {
  if(self.var_9f9910e83b86adee) {
    self.var_9f9910e83b86adee.var_7300d6c4266cb468 = enabled ? 1 : undefined;
  }

  function_8934995386943d83(enabled, bundle);
  var_30b6ab8476342adb = enabled && bundle.var_7e32cd4063888f21;
  function_8e73afa24308722a(var_30b6ab8476342adb, bundle);
}

function private function_cab4acd5859aa538(bundle) {
  self notify(#"hash_2eff57ce22853a0e");
  self endon(#"hash_2eff57ce22853a0e");
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_e6bfa3c26bcdad2a = bundle.var_1e69b074d48e8331;
  assert(var_e6bfa3c26bcdad2a);

  if(!var_e6bfa3c26bcdad2a) {
    return;
  }

  function_eb46aa1fb7c8ca55(1, bundle);
  utility::waittill_any_timeout(var_e6bfa3c26bcdad2a, "death", "vehicle_summoner_upgrade_ended");
  function_eb46aa1fb7c8ca55(0, bundle);
}

function private function_943d8dd3946c8611(params) {
  if(!params.eattacker) {
    return params.idamage;
  }

  if(isPlayer(params.eattacker)) {
    return params.eattacker function_ec18d0b71c2025cf(params);
  }

  if(params.eattacker vehicle::is_vehicle() && function_731c6c7a5b969b3f(params.eattacker)) {
    return params.eattacker function_1b619ee5c3995dcc(params);
  }

  return params.idamage;
}

function private function_ec18d0b71c2025cf(params) {
  if(!function_29a6efce52b3b44() || !function_a650d5da0bf30e2a(self.vehicle)) {
    return params.idamage;
  }

  damagemod = self.var_9f9910e83b86adee.bundle.var_a0bfe29a5c71c1d0;

  if(!damagemod) {
    return params.idamage;
  }

  result = params.idamage * damagemod;
  return result;
}

function private function_1b619ee5c3995dcc(params) {
  player = params.eattacker.owner;

  if(!player function_a650d5da0bf30e2a(self)) {
    return params.idamage;
  }

  damagemod = player.var_9f9910e83b86adee.bundle.var_b100d2f6ac5a424a;

  if(!damagemod) {
    return params.idamage;
  }

  result = params.idamage * damagemod;
  return result;
}

function private function_a650d5da0bf30e2a(vehicle) {
  if(self.tacticalsuper.staticdata.ref != "super_vehicle_summoner") {
    return false;
  }

  var_39f9fc210c19a1b3 = self.tacticalsuper.staticdata.bundle.var_1f377d00ae0ba8aa;

  if(!var_39f9fc210c19a1b3) {
    return false;
  }

  if(vehicle.bundlename != var_39f9fc210c19a1b3) {
    return false;
  }

  return true;
}