/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28b754a765665188.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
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
}

function private function_d2274b2f7417424a(var_337abaf6a67108d0) {
  return {
    #var_373ad635fdc6efd8: var_337abaf6a67108d0.var_31d78fb28873b424, #var_a45c12af094ed6d8: var_337abaf6a67108d0.var_df318aa3385ad99c, #var_d57568f51ba1fed4: var_337abaf6a67108d0.var_b4da6ab784d21148, #var_bede500241126822: var_337abaf6a67108d0.var_3753ef47b7072066, #var_8492dfabd912fa23: var_337abaf6a67108d0.var_8f1ffea5dc37deaf, #var_5480df5cf499c0a5: var_337abaf6a67108d0.var_b443894bf917a6f4, #var_ea6083bd3094ef96: var_337abaf6a67108d0.var_576cc36e72822336, #var_20c507f4b4dc218e: var_337abaf6a67108d0.var_1e69b074d48e8331, #var_fe8c0a99a368c21f: var_337abaf6a67108d0.var_34d5702344bcbb1f, #var_c7e7446ec09f1e21: var_337abaf6a67108d0.var_7e32cd4063888f21, #var_481792e7f6f308aa: var_337abaf6a67108d0.var_b100d2f6ac5a424a, #var_4cfad593ae55d430: var_337abaf6a67108d0.var_a0bfe29a5c71c1d0, #var_eca7bf1a0ff3e8df: var_337abaf6a67108d0.var_b2af05b1a15e077f
  };
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"vehicle_summoner_upgrade"][rarity];
  self.var_9f9910e83b86adee = function_d2274b2f7417424a(var_337abaf6a67108d0);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"vehicle_summoner_upgrade_ended");
  function_eb46aa1fb7c8ca55(0, self.var_9f9910e83b86adee);
  function_8e73afa24308722a(0, self.var_9f9910e83b86adee, 1);
  self.var_9f9910e83b86adee = undefined;
}

function private function_731c6c7a5b969b3f(vehicle) {
  return vehicle.owner.var_9f9910e83b86adee;
}

function private function_5cdb72b67a4c93cd() {
  return function_29a6efce52b3b44() || self.var_a8e0231f2b960568;
}

function private function_8e73afa24308722a(enabled, var_6481a24a536a3037, var_ee5a913646e7aa5a) {
  if(enabled) {
    var_a0102079ad2250f9 = !callback::exists(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, var_6481a24a536a3037);
    assert(var_a0102079ad2250f9);

    if(var_a0102079ad2250f9) {
      callback::add(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, var_6481a24a536a3037);
    }

    return;
  }

  if(var_ee5a913646e7aa5a || !function_5cdb72b67a4c93cd()) {
    if(callback::exists(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, var_6481a24a536a3037)) {
      callback::remove(#"hash_652eb614ba902b3d", &function_1ac4e4884311c1c0, var_6481a24a536a3037);
    }
  }
}

function private function_b5569d25fc72a6bd(params) {
  if(!function_731c6c7a5b969b3f(params.vehicle)) {
    return;
  }

  function_8e73afa24308722a(1, params.vehicle.owner.var_9f9910e83b86adee);
}

function private function_73193962f612df69(var_6481a24a536a3037) {
  return var_6481a24a536a3037.var_20c507f4b4dc218e && (var_6481a24a536a3037.var_c7e7446ec09f1e21 || var_6481a24a536a3037.var_fe8c0a99a368c21f);
}

function private function_7b48a9cfdf8ebdd(var_6481a24a536a3037, var_55751198478e87d9) {
  thread function_cab4acd5859aa538(var_6481a24a536a3037);

  foreach(occupant in var_55751198478e87d9.occupants) {
    occupant function_8e73afa24308722a(0, var_6481a24a536a3037, 1);
    occupant thread function_cab4acd5859aa538(var_6481a24a536a3037);
  }
}

function private function_bc6962387fc2269(params) {
  if(!function_731c6c7a5b969b3f(params.vehicle)) {
    return;
  }

  var_6481a24a536a3037 = params.vehicle.owner.var_9f9910e83b86adee;
  function_8e73afa24308722a(0, var_6481a24a536a3037);

  if(function_73193962f612df69(var_6481a24a536a3037) && params.vehicle.owner == self) {
    function_7b48a9cfdf8ebdd(var_6481a24a536a3037, params.vehicle);
  }
}

function private function_29a6efce52b3b44() {
  return self.vehicle.occupants && arraycontains(self.vehicle.occupants, self);
}

function private function_1ac4e4884311c1c0(params, var_6481a24a536a3037) {
  var_c5f592ad85a09149 = var_6481a24a536a3037.var_eca7bf1a0ff3e8df;

  if(var_c5f592ad85a09149 && params.victim function_29a6efce52b3b44()) {
    params.idamage -= params.idamage * var_c5f592ad85a09149;
    params.victim function_4e07b6f171656107(var_6481a24a536a3037);
  }

  var_64273038fb089251 = var_6481a24a536a3037.var_c7e7446ec09f1e21;

  if(var_64273038fb089251 && self.var_a8e0231f2b960568) {
    params.idamage -= params.idamage * var_64273038fb089251;
    params.victim function_4e07b6f171656107(var_6481a24a536a3037);
  }
}

function private function_4e07b6f171656107(var_6481a24a536a3037) {
  if(var_6481a24a536a3037.var_ea6083bd3094ef96 && var_6481a24a536a3037.var_5480df5cf499c0a5) {
    self setscriptablepartstate(var_6481a24a536a3037.var_ea6083bd3094ef96, var_6481a24a536a3037.var_5480df5cf499c0a5, 0);
  }
}

function private function_8934995386943d83(enabled, var_6481a24a536a3037) {
  if(var_6481a24a536a3037.var_fe8c0a99a368c21f) {
    val::set(#"vehicle_summoner_upgrade", "damage", !enabled);
    function_48bb493e6cb7a9bb(enabled, var_6481a24a536a3037);
  }
}

function private function_48bb493e6cb7a9bb(enabled, var_6481a24a536a3037) {
  if(enabled) {
    val::set(#"vehicle_summoner_upgrade", "damage_protection_omnvar", "ui_squadmate_show_damage_protection_" + self.sessionuimemberindex);

    if(var_6481a24a536a3037.var_8492dfabd912fa23 && var_6481a24a536a3037.var_bede500241126822) {
      self setscriptablepartstate(var_6481a24a536a3037.var_8492dfabd912fa23, var_6481a24a536a3037.var_bede500241126822, 0);
    }

    if(var_6481a24a536a3037.var_a45c12af094ed6d8) {
      val::set(#"vehicle_summoner_upgrade", "damage_protection_pgb_post_fx", var_6481a24a536a3037.var_a45c12af094ed6d8);
    }

    if(var_6481a24a536a3037.var_373ad635fdc6efd8) {
      self playsoundtoplayer(var_6481a24a536a3037.var_373ad635fdc6efd8, self);
    }

    return;
  }

  val::reset(#"vehicle_summoner_upgrade", "damage_protection_omnvar");

  if(var_6481a24a536a3037.var_8492dfabd912fa23 && var_6481a24a536a3037.var_d57568f51ba1fed4) {
    self setscriptablepartstate(var_6481a24a536a3037.var_8492dfabd912fa23, var_6481a24a536a3037.var_d57568f51ba1fed4, 0);
  }

  if(var_6481a24a536a3037.var_a45c12af094ed6d8) {
    val::reset(#"vehicle_summoner_upgrade", "damage_protection_pgb_post_fx");
  }
}

function private function_eb46aa1fb7c8ca55(enabled, var_6481a24a536a3037) {
  self.var_a8e0231f2b960568 = enabled ? 1 : undefined;
  function_8934995386943d83(enabled, var_6481a24a536a3037);
  var_30b6ab8476342adb = enabled && var_6481a24a536a3037.var_c7e7446ec09f1e21;
  function_8e73afa24308722a(var_30b6ab8476342adb, var_6481a24a536a3037);
}

function private function_cab4acd5859aa538(var_6481a24a536a3037) {
  self notify("ceee1e2cb7d28ac7");
  self endon("ceee1e2cb7d28ac7");
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_e6bfa3c26bcdad2a = var_6481a24a536a3037.var_20c507f4b4dc218e;
  assert(var_e6bfa3c26bcdad2a);

  if(!var_e6bfa3c26bcdad2a) {
    return;
  }

  function_eb46aa1fb7c8ca55(1, var_6481a24a536a3037);
  utility::waittill_any_timeout(var_e6bfa3c26bcdad2a, "death", "vehicle_summoner_upgrade_ended");
  function_eb46aa1fb7c8ca55(0, var_6481a24a536a3037);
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

  damagemod = self.var_9f9910e83b86adee.var_4cfad593ae55d430;

  if(!damagemod) {
    return params.idamage;
  }

  return params.idamage * damagemod;
}

function private function_1b619ee5c3995dcc(params) {
  player = params.eattacker.owner;

  if(!player function_a650d5da0bf30e2a(self)) {
    return params.idamage;
  }

  damagemod = player.var_9f9910e83b86adee.var_481792e7f6f308aa;

  if(!damagemod) {
    return params.idamage;
  }

  return params.idamage * damagemod;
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