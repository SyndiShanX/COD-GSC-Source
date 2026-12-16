/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\zm_boba.gsc
**************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\common\powerups\full_ammo;
#using scripts\mp\common\powerups\powerups;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerhealth;

#namespace zm_boba;

function autoexec main() {
  if(getdvarint(@ "hash_9c8828798532365", 0)) {
    return;
  }

  if(!getdvarint(@ "hash_310b30b8c71e8af5", 0)) {
    function_6b8834518718aebc();
  }

  if(!getdvarint(@ "hash_310b2db8c71e845c", 0)) {
    function_9f239b5269a8b222();
  }

  if(!getdvarint(@ "hash_310b2eb8c71e868f", 0)) {
    function_b6ab957111bb1550();
  }
}

function function_6b8834518718aebc() {
  powerups::register_powerup("boba_1", &function_6e70fc380936e7a8, &function_3dcc309324807fb6, &function_62b0c5a67648e35f);
}

function function_6e70fc380936e7a8(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  var_9b59279e90e7a596 = ["dx_zm_zmbc_zboc_taro_zcpb", "dx_zm_zmbc_zboc_jsmn_zcpb", "dx_zm_zmbc_zboc_asam_zcpb", "dx_zm_zmbc_zboc_thai_zcpb"];
  level thread namespace_c0b4f2882c9d100f::function_bf5218ef598f0235(utility::array_random(var_9b59279e90e7a596));

  foreach(player in a_players) {
    player function_906e2512ad5f8c80();
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup);
  }
}

function function_3dcc309324807fb6() {
  if(utility::issharedfuncdefined(#"hash_923516cfec601ad5", #"should_drop")) {
    return utility::callsharedfunc(#"hash_923516cfec601ad5", #"should_drop");
  }

  return 1;
}

function function_62b0c5a67648e35f(chance, context) {
  if(utility::issharedfuncdefined(#"hash_923516cfec601ad5", #"hash_e4345b51bb8f8242")) {
    return utility::callsharedfunc(#"hash_923516cfec601ad5", #"hash_e4345b51bb8f8242", chance, context);
  }

  return chance;
}

function function_906e2512ad5f8c80() {
  if(utility::issharedfuncdefined(#"hash_923516cfec601ad5", #"hash_1e1dba9bdc6f8b09")) {
    utility::callsharedfunc(#"hash_923516cfec601ad5", #"hash_1e1dba9bdc6f8b09");
    return;
  }

  iprintlnbold("<dev string:x24>");
}

function function_9f239b5269a8b222() {
  powerups::register_powerup("boba_2", &function_e5bca336e8fd7bce, &function_d7b1f792d9748dac, &function_f7eecea56c5a67b9);
}

function function_e5bca336e8fd7bce(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  var_9b59279e90e7a596 = ["dx_zm_zmbc_zboc_taro_zcsp", "dx_zm_zmbc_zboc_jsmn_zcsp", "dx_zm_zmbc_zboc_asam_zcsp", "dx_zm_zmbc_zboc_thai_zcsp"];
  level thread namespace_c0b4f2882c9d100f::function_bf5218ef598f0235(utility::array_random(var_9b59279e90e7a596));

  foreach(player in a_players) {
    player function_7a553ea6009d2e8c();
    player thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc(str_powerup);
  }
}

function function_d7b1f792d9748dac() {
  if(utility::issharedfuncdefined(#"hash_dde29fcf86b02a9f", #"should_drop")) {
    return utility::callsharedfunc(#"hash_dde29fcf86b02a9f", #"should_drop");
  }

  return 1;
}

function function_f7eecea56c5a67b9(chance, context) {
  if(utility::issharedfuncdefined(#"hash_dde29fcf86b02a9f", #"hash_e4345b51bb8f8242")) {
    return utility::callsharedfunc(#"hash_dde29fcf86b02a9f", #"hash_e4345b51bb8f8242", chance, context);
  }

  return chance;
}

function function_7a553ea6009d2e8c() {
  if(utility::issharedfuncdefined(#"hash_dde29fcf86b02a9f", #"hash_c604cefa4425c99f")) {
    utility::callsharedfunc(#"hash_dde29fcf86b02a9f", #"hash_c604cefa4425c99f");
    return;
  }

  iprintlnbold("<dev string:x33>");
}

function function_b6ab957111bb1550() {
  powerups::register_powerup("boba_3", &function_b1ddfd257a6060ec, &function_81d3c34cc9d1a47e, &function_b04246940a8199d3);
  var_a8bbfce058a48acd = spawnStruct();
  var_a8bbfce058a48acd.skin = % "t10_usa_pl_oriole_base_skin";
  var_a8bbfce058a48acd.weap = "t10_me_p37_katanas";
  var_a8bbfce058a48acd.var_f5d1b1026f319b1a = "dx_zm_zmbc_zboc_taro_zcjs";
  var_a8bbfce058a48acd.var_42ad352ed55ade0f = "dx_zm_zmbc_zboc_taro_zcje";
  var_a8bbf4e058a47935 = spawnStruct();
  var_a8bbf4e058a47935.skin = % "t10_usa_pl_martin_base_skin";
  var_a8bbf4e058a47935.weap = "t10_me_p40_bostaff";
  var_a8bbf4e058a47935.var_f5d1b1026f319b1a = "dx_zm_zmbc_zboc_jsmn_zcps";
  var_a8bbf4e058a47935.var_42ad352ed55ade0f = "dx_zm_zmbc_zboc_jsmn_zcpe";
  var_a8bbdee058a448d3 = spawnStruct();
  var_a8bbdee058a448d3.skin = % "t10_usa_pl_flycatcher_base_skin";
  var_a8bbdee058a448d3.weap = "t10_me_p38_sais";
  var_a8bbdee058a448d3.var_f5d1b1026f319b1a = "dx_zm_zmbc_zboc_thai_zpfs";
  var_a8bbdee058a448d3.var_42ad352ed55ade0f = "dx_zm_zmbc_zboc_thai_zpfe";
  var_a8bbfbe058a4889a = spawnStruct();
  var_a8bbfbe058a4889a.skin = % "t10_usa_pl_jay_base_skin";
  var_a8bbfbe058a4889a.weap = "t10_me_p39_nunchaku";
  var_a8bbfbe058a4889a.var_f5d1b1026f319b1a = "dx_zm_zmbc_zboc_asam_zcpo";
  var_a8bbfbe058a4889a.var_42ad352ed55ade0f = "dx_zm_zmbc_zboc_asam_zpoe";
  var_a8bbdde058a446a0 = spawnStruct();
  var_a8bbdde058a446a0.skin = % "t10_usa_pl_buck_base_skin";
  var_a8bbdde058a446a0.weap = "t10_me_p40_bostaff_brownsugar";
  var_a8bbdde058a446a0.var_f5d1b1026f319b1a = "dx_zm_zmbc_zboc_brwn_zpbs";
  var_a8bbdde058a446a0.var_42ad352ed55ade0f = "dx_zm_zmbc_zboc_brwn_zpbe";
  level.var_959fb7a8cc9c3690 = [var_a8bbfce058a48acd, var_a8bbf4e058a47935, var_a8bbdee058a448d3, var_a8bbfbe058a4889a, var_a8bbdde058a446a0];
}

function function_b1ddfd257a6060ec(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player thread function_1befb5f3c3f8b040(str_powerup);
  }
}

function function_1befb5f3c3f8b040(str_powerup) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_e1bdf2af3c6321ad");
  self endon(#"hash_e1bdf2af3c6321ad");

  if(!isDefined(self.var_a46c5e91bf1b0e3d)) {
    if(self.var_e39ecdb6e8092826 || self.var_946d3fe38a85ecfb) {
      return;
    }

    val::set("powerup_boba_3", "weapon_pickup", 0);
    val::set("powerup_boba_3", "crate_use", 0);

    foreach(var_386c01eb444cabb9 in level.var_959fb7a8cc9c3690) {
      if(self.operatorcustomization.skinref == var_386c01eb444cabb9.skin) {
        var_8ed373930dcb8d86 = var_386c01eb444cabb9;
      }
    }

    if(!isDefined(var_8ed373930dcb8d86)) {
      var_8ed373930dcb8d86 = utility::array_random(level.var_959fb7a8cc9c3690);
    }

    self.var_a46c5e91bf1b0e3d = 1;
    self.var_8ed373930dcb8d86 = var_8ed373930dcb8d86;
    self playlocalsound(#"hash_e9b2d63f91cb3f1a");
    thread function_5c1d7c63f50cbe93();
    thread function_7fd4808fe6057fe9(var_8ed373930dcb8d86.weap);
    function_1a9f22ae5fbc86d2(self, 1);
    level thread namespace_c0b4f2882c9d100f::function_bf5218ef598f0235(var_8ed373930dcb8d86.var_f5d1b1026f319b1a);
    self setscriptablepartstate("bgb_profit_sharing", "boba_fx_on", 0);

    if(isDefined(level.var_5b7f625835bf2018)) {
      level thread[[level.var_5b7f625835bf2018]](1);
    }
  }

  thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup, 30);
  wait 30;
  level thread namespace_c0b4f2882c9d100f::function_bf5218ef598f0235(self.var_8ed373930dcb8d86.var_42ad352ed55ade0f);

  while(self.var_e39ecdb6e8092826 || self.var_946d3fe38a85ecfb) {
    waitframe();
  }

  thread function_9a2bfa41b03685c2();
  val::reset("powerup_boba_3", "weapon_pickup");
  val::reset("powerup_boba_3", "crate_use");

  if(isDefined(level.var_5b7f625835bf2018)) {
    level thread[[level.var_5b7f625835bf2018]](0);
  }

  self.var_a46c5e91bf1b0e3d = undefined;
  self.var_8ed373930dcb8d86 = undefined;
}

function function_81d3c34cc9d1a47e() {
  if(utility::issharedfuncdefined(#"hash_c8140023437db615", #"should_drop")) {
    return utility::callsharedfunc(#"hash_c8140023437db615", #"should_drop");
  }

  return 1;
}

function function_b04246940a8199d3(chance, context) {
  if(utility::issharedfuncdefined(#"hash_c8140023437db615", #"hash_e4345b51bb8f8242")) {
    return utility::callsharedfunc(#"hash_c8140023437db615", #"hash_e4345b51bb8f8242", chance, context);
  }

  return chance;
}

function function_5c1d7c63f50cbe93() {
  var_86b6719f6d2df6c7 = self.maxhealth + 150;
  self.maxhealth = var_86b6719f6d2df6c7;
  playerhealth::function_1d5af83d27328bf7(self, 1, 1);
}

function function_b484a7f18a59c789() {
  if(zombie_perks::has_perk("specialty_juggernog")) {
    self.var_f7aab25af0479839 = 1;
    zombie_perks::take_perk("specialty_juggernog");
    waitframe();
  } else {
    var_86b6719f6d2df6c7 = int(getmatchrulesdata("commonOption", "maxHealth"));
    self.maxhealth = var_86b6719f6d2df6c7;
  }

  if(self.var_f7aab25af0479839) {
    zombie_perks::give_perk("specialty_juggernog", 0, 0);
    self.var_f7aab25af0479839 = undefined;
  }

  if(isalive(self)) {
    self.health = self.maxhealth;
  }
}

function function_7fd4808fe6057fe9(weapname) {
  self endon(#"death_or_disconnect");
  self.var_789fe40eacd01445 = self getcurrentweapon();
  zm_utility::function_d47920bb0d5fa327("boba3_giveweapon");
  zm_utility::function_92275a9d3969d91d();
  waitframe();
  weap = weapon::buildweapon(weapname);
  self giveweapon(weap, undefined, 0, -1, 1);
  self.var_cc1262e66dbb1c79 = weap;
  self.var_f1ad71336d1914c5 = self.var_d909f15e3a11bfc6;
  waitframe();
  self.var_d909f15e3a11bfc6 = 1;
  self switchtoweapon(weap);
  item_weapon::function_40e1cbd0e1f47d1a(weap, 4);
  pack_a_punch::pap_weapon(weap, 2, 0, 1, #"essence");
  thread function_36154745f99dd859();
}

function function_36154745f99dd859() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_3e31dbf443ae7b5b");
  self waittill(#"zmb_max_ammo");
  self.var_8704ba881b5e4852 = 1;
}

function function_4c864def19210087() {
  self endon(#"death_or_disconnect");

  while(self.inlaststand) {
    waitframe();
  }

  zm_utility::function_663d59490abc834f(self.var_789fe40eacd01445, 1);
  self.var_d909f15e3a11bfc6 = self.var_f1ad71336d1914c5;

  if(self.var_8704ba881b5e4852) {
    full_ammo::function_cf46f312587658ee();
    self.var_8704ba881b5e4852 = undefined;
  }
}

function function_9a2bfa41b03685c2() {
  self notify(#"hash_3e31dbf443ae7b5b");
  thread function_b484a7f18a59c789();
  thread function_4c864def19210087();
  self playlocalsound(#"hash_c3a11eeae94765cb");
  function_1a9f22ae5fbc86d2(self, 0);

  if(self getscriptablepartstate("bgb_profit_sharing") == "boba_fx_on") {
    self setscriptablepartstate("bgb_profit_sharing", "bgb_fx_off", 0);
  }
}

function private function_1a9f22ae5fbc86d2(player, isactive) {
  var_25f925f48ee1e217 = player.sessionuimemberindex;

  if(var_25f925f48ee1e217 != -1) {
    function_a9a8165656e26139("ui_is_player_at_squad_index_transformed", var_25f925f48ee1e217, 1, isactive);
  }
}