/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30ff79340e09d7d0.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_26f5997b01261edd;
#using scripts\mp\currency.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\common;
#using scripts\mp\playerhealth;
#using scripts\mp\weapons;

#namespace namespace_f620889609078fdb;

function private autoexec __init__system__() {
  system::register("specialty_juggernog", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_d37930442b2a91de();
}

function function_d37930442b2a91de() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_juggernog" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_juggernog");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_juggernog");
  level thread zombie_perks::function_a01321e09bcca843("specialty_juggernog", str_currency, var_fcb7626c79b3c98f, &function_a6e20561d1cf4391, &function_1925ccdfc299acbb);
  dvars::registerwatchdvarint("zombie_perk_juggernaut_health", 100);
  dvars::registerwatchdvarint("zombie_perk_juggernaut_health_upgrade", 150);
  utility::registersharedfunc(#"zombie", #"hash_8df0babcf2adf617", &function_99a9b13c120a9258);
  level utility::flag_set("specialty_juggernog" + "init_complete");
}

function function_99a9b13c120a9258() {
  var_95e12448286facc2 = 0;

  if(zombie_perks::has_perk("specialty_juggernog") && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_well_constructed")) {
    var_95e12448286facc2 = level.zombie_augments[#"juggernog_well_constructed"].var_855d075ee4c2b737 ?? 0;
  }

  return var_95e12448286facc2;
}

function function_834bb7c633f292e5() {}

function function_58178f915e728cac() {}

function function_657509c71785a6d7(state) {}

function function_a6e20561d1cf4391() {
  function_9cbc5881d3f7b01e();

  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_juggernaut")) {
    healthincrease = level.zombie_augments[#"juggernog_juggernaut"].var_bb0cb5f15169b37c ?? 0;
    var_e58d7a4f046100e2 = -1 * (level.zombie_augments[#"juggernog_juggernaut"].var_24a25169b9b0fee2 ?? 0);

    if(isDefined(self.maxhealth)) {
      var_86b6719f6d2df6c7 = self.maxhealth + healthincrease;
      self.maxhealth = var_86b6719f6d2df6c7;

      if(!utility::ent_flag("disable_player_heal_items")) {
        self.health = self.maxhealth;
      }

      callback::callback("on_player_max_health_change", {
        #var_46b63e1fa3237394: var_86b6719f6d2df6c7
      });
    } else {
      return;
    }

    if(var_e58d7a4f046100e2 < 0) {
      weapons::addextramovespeed("juggernog_juggernaut_augment", var_e58d7a4f046100e2);

      if(!common::function_8ff835bf23198a0("juggernog_juggernaut_augment")) {
        common::function_ac4bf3256b2545e3("juggernog_juggernaut_augment", var_e58d7a4f046100e2);
      }

      weapons::updatemovespeedscale();
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_c19daf76052d7c24")) {
    if(utility::issharedfuncdefined(#"zombie", #"set_golden_armor")) {
      utility::callsharedfunc(#"zombie", #"set_golden_armor");
    }
  }
}

function function_1925ccdfc299acbb(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_d349a9d632555b0();

  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"juggernog_juggernaut")) {
    if(isDefined(self.var_2d0e74f429afe5a0["juggernog_juggernaut_augment"])) {
      weapons::removeextramovespeed("juggernog_juggernaut_augment");

      if(common::function_8ff835bf23198a0("juggernog_juggernaut_augment")) {
        common::function_d85a92c557ea5a52("juggernog_juggernaut_augment");
      }

      weapons::updatemovespeedscale();
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_c19daf76052d7c24")) {
    if(utility::issharedfuncdefined(#"zombie", #"hash_6ed9310e5ce3c062")) {
      utility::callsharedfunc(#"zombie", #"hash_6ed9310e5ce3c062");
    }
  }
}

function function_9cbc5881d3f7b01e() {
  bundle = level.perkbundles["specialty_juggernog"];

  if(!utility::ent_flag("disable_player_heal_items")) {
    self.health = self.maxhealth;
  }

  var_e0b3bac7c5485b9d = int(getmatchrulesdata("commonOption", "maxHealth"));
  var_86b6719f6d2df6c7 = var_e0b3bac7c5485b9d + bundle.var_f40eb2103401205e;
  self.maxhealth = var_86b6719f6d2df6c7;
  callback::callback("on_player_max_health_change", {
    #var_46b63e1fa3237394: var_86b6719f6d2df6c7
  });
  playerhealth::function_1d5af83d27328bf7(self, 1, 1);
}

function function_d349a9d632555b0() {
  self notify(#"hash_69bb400bb6d80d98");
  var_86b6719f6d2df6c7 = int(getmatchrulesdata("commonOption", "maxHealth"));
  self.maxhealth = var_86b6719f6d2df6c7;

  if(isarray(self.var_68e0e97561171104.var_26c23587d612a939) && self.var_68e0e97561171104.var_26c23587d612a939.size > 0) {
    var_26c23587d612a939 = self.var_68e0e97561171104.var_26c23587d612a939;
  }

  callback::callback("on_player_max_health_change", {
    #var_46b63e1fa3237394: var_86b6719f6d2df6c7
  });
  thread function_84e5ff1d30554c95(var_26c23587d612a939);

  if(isalive(self)) {
    self.health = var_86b6719f6d2df6c7;
  }
}

function private function_84e5ff1d30554c95(var_26c23587d612a939) {
  if(isarray(var_26c23587d612a939) && var_26c23587d612a939.size > 0) {
    waitframe();
    waitframe();

    if(isPlayer(self) && isalive(self)) {
      foreach(index, var_1f614523f4a40c50 in var_26c23587d612a939) {
        namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(self, index, var_1f614523f4a40c50);
      }
    }
  }
}