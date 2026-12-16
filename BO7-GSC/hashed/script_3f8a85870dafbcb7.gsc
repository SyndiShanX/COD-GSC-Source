/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f8a85870dafbcb7.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gamescore;

#namespace namespace_9feb759ec883c880;

function init() {
  if(!getdvarint(@ "hash_464559793bf93309", 0)) {
    return;
  }

  level callback::add(#"player_item_pickup", &on_item_pickup);
  level callback::add(#"player_used_item", &function_c3d4d1a63fa0bf9d);
  level callback::add(#"player_item_drop", &function_a555a0cc3845e0de);
  level callback::add("on_ammo_pouch_drop", &on_ammo_pouch_drop);
  level callback::add("currency_add", &function_95091275685ffd3f);
  level callback::add("zm_packed_weapon", &function_6aa78523c1e4e229);
  level callback::add("on_armor_break", &on_armor_break);
}

function on_armor_break(params) {
  if(isPlayer(self)) {
    thread function_1d6bfa2b58e4587f("ravenov_tutorial_armor_broken");
  }
}

function function_6aa78523c1e4e229(params) {
  utility::ent_flag_set("pap_weapon");
  thread function_1d6bfa2b58e4587f("ravenov_tutorial_ready_for_higher_zone");
}

function function_a555a0cc3845e0de(params) {
  if(isDefined(params.itembundle) && isDefined(params.itembundle.subtype)) {
    switch (params.itembundle.subtype) {
      case #"hash_8499464a48c4e157":
        thread function_1d6bfa2b58e4587f("ravenov_tutorial_sell_junk");
        break;
    }
  }
}

function on_item_pickup(params) {
  if(isDefined(params.itembundle.type)) {
    switch (params.itembundle.type) {
      case #"hash_c04d8180feb92b2b":
        if(!function_916ec7ff57ccafa1("ravenov_tutorial_rucksack_upgrade_use")) {
          thread function_1d6bfa2b58e4587f("ravenov_tutorial_rucksack_upgrade_collect");
        }

        break;
      case #"hash_ab671284a3fc4e3d":
        if(!function_916ec7ff57ccafa1("ravenov_tutorial_perk_can_use")) {
          thread function_1d6bfa2b58e4587f("ravenov_tutorial_perk_can_collect");
        }

        break;
      case #"hash_d80af4621c199350":
        if(!function_916ec7ff57ccafa1("ravenov_tutorial_armor_upgrade_use")) {
          thread function_1d6bfa2b58e4587f("ravenov_tutorial_armor_upgrade_collect");
        }

        break;
    }
  }

  if(isDefined(params.itembundle.subtype)) {
    switch (params.itembundle.subtype) {
      case #"hash_1780867e105363ce":
        if(!function_916ec7ff57ccafa1("ravenov_tutorial_aether_tool_use")) {
          thread function_1d6bfa2b58e4587f("ravenov_tutorial_aether_tool_collect");
        }

        break;
    }
  }
}

function function_c3d4d1a63fa0bf9d(params) {
  if(isDefined(params.itembundle.type)) {
    switch (params.itembundle.type) {
      case #"hash_c04d8180feb92b2b":
        function_1d6bfa2b58e4587f("ravenov_tutorial_rucksack_upgrade_use");
        break;
      case #"hash_ab671284a3fc4e3d":
        function_1d6bfa2b58e4587f("ravenov_tutorial_perk_can_use");
        break;
      case #"hash_d80af4621c199350":
        function_1d6bfa2b58e4587f("ravenov_tutorial_armor_upgrade_use");
        break;
    }
  }

  if(isDefined(params.itembundle.subtype)) {
    switch (params.itembundle.subtype) {
      case #"hash_1780867e105363ce":
        function_1d6bfa2b58e4587f("ravenov_tutorial_aether_tool_collect");
        function_1d6bfa2b58e4587f("ravenov_tutorial_aether_tool_use");
        break;
    }
  }
}

function on_ammo_pouch_drop(params) {
  if(isPlayer(params.eattacker)) {
    params.eattacker thread function_1d6bfa2b58e4587f("ravenov_tutorial_ammo_pouch");
  }
}

function function_95091275685ffd3f(params) {
  if(utility::ent_flag("pap_weapon")) {
    return;
  }

  var_9e3e6084cdfc29ef = gamescore::getplayerscore(self);

  if(var_9e3e6084cdfc29ef >= 5000) {
    thread function_1d6bfa2b58e4587f("ravenov_tutorial_pap");
  }
}

function function_1d6bfa2b58e4587f(var_2a09f314bba98899) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.var_b402fc263c825fcb)) {
    self.var_b402fc263c825fcb = [];
  }

  if(!function_916ec7ff57ccafa1(var_2a09f314bba98899) || getdvarint(@ "hash_ac3a05ba7d5a924c", 0)) {
    self.var_b402fc263c825fcb[var_2a09f314bba98899] = 1;
    self setplayerdata(level.var_6f9b00680ed002d8, "conversation_" + var_2a09f314bba98899, 1);
    overlord::playconversation(var_2a09f314bba98899, [self], undefined, 0);
  }
}

function function_916ec7ff57ccafa1(var_2a09f314bba98899) {
  if(!isPlayer(self)) {
    return 1;
  }

  if(!isDefined(self.var_b402fc263c825fcb)) {
    self.var_b402fc263c825fcb = [];
  }

  b_played_vo = self getplayerdata(level.var_6f9b00680ed002d8, "conversation_" + var_2a09f314bba98899) || self.var_b402fc263c825fcb[var_2a09f314bba98899];
  return b_played_vo;
}