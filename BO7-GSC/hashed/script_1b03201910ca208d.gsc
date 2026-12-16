/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b03201910ca208d.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using script_7a4449de12f6946e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_fa172475d17f7113;

function private autoexec __init__system__() {
  system::register(#"hash_7ca162a59ba62812", undefined, &pre_main, undefined);
}

function private pre_main() {
  if(!function_71f346cd7ddd0613() || !getdvarint(@ "hash_4d0a6f6852a2b04e", 0)) {
    return;
  }

  level thread init();
}

function private function_71f346cd7ddd0613() {
  return game_utility::getgametype() == "zm_rb_echo";
}

function init() {
  level utility::flag_wait("zm_rb_echo_pre_main_complete");

  if(isDefined(level.var_2a3c021066cd248c)) {
    return;
  }

  level.var_2a3c021066cd248c = {
    #var_bee49bf060a4fc37: 1, #var_6aa18cf5661c4540: (0, 90, 0), #var_f683ef05f49d19ac: (0, 0, 42), #var_e0e889d483044c6e: #"hash_b226085ccd008067", #var_394838ed1e79dd5: loadfxasset("vfx_t10_gameplay_zm_gobblegum_halloween_chunk"), #var_11041ab5ded011b4: % "hash_73a8391835f62dd5", #var_8577f333d67e8dda: level.var_23378cc637cedbd7, #var_32ed759017b27818: 0, #var_932e2daf0891a572: [], #var_2ef641871fae55bc: [], #var_9be26354e6f958b0: []
  };
  level.var_2a3c021066cd248c.var_932e2daf0891a572["rarity_upgrade"] = 100;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["pap1"] = 100;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["pap2"] = 90;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["pap3"] = 80;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["pap4"] = 70;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["ammo_mod"] = 50;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["wonder_weapon"] = 30;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["perk"] = 200;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["essence"] = 0;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["field_upgrade"] = 50;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["armor_upgrade"] = 100;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["golden_armor"] = 50;
  level.var_2a3c021066cd248c.var_932e2daf0891a572["augment"] = 200;
  level.var_23378cc637cedbd7 = &function_6aa0b361f8fd693f;
  level callback::add("on_zombie_ai_spawned", &function_7eabdff32de6e3e7);
  level utility::callsharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_c4ed9a51d5fce004", {
    #var_1ada6fc7442ee783: &function_153fad2a6fe76783, #var_a3bc3d09d69c9c6b: &function_a3bc3d09d69c9c6b, #var_da4ecee46f6f7f5b: &function_da4ecee46f6f7f5b, #var_f3a5e6cbc419005e: &function_f3a5e6cbc419005e, #var_2958cad803fc995d: &function_2958cad803fc995d, #var_b3429a1e7d0a5765: &function_b3429a1e7d0a5765, #var_9ed3cff4a938b546: &function_9ed3cff4a938b546, #var_f481b13005658611: &function_620aa88b9febcb41, #var_c79c923e01fbe78c: &function_c79c923e01fbe78c, #var_c6fba96d642a7b92: &function_69c3f0f522072dee, #var_cbb56a90912d8a25: &function_5b9c1bf3fb77445, #var_375848ddb8abe1df: &function_375848ddb8abe1df, #is_enabled: &is_enabled
  });
  level utility::registersharedfunc(#"zm_rb_echo", #"intro_sequence", &function_5e6c1bbf08406e7c);
}

function private function_6aa0b361f8fd693f(var_66cc4d3d21a0ce0d) {
  if(var_66cc4d3d21a0ce0d == "all_hallows_eve") {
    return 0;
  }

  if(isDefined(level.var_2a3c021066cd248c.var_8577f333d67e8dda)) {
    return self[[level.var_2a3c021066cd248c.var_8577f333d67e8dda]](var_66cc4d3d21a0ce0d);
  }

  return 1;
}

function private function_7eabdff32de6e3e7(params) {
  if(level utility::flag("playing_game_over_scene")) {
    return;
  }

  if(issubstr(self.subclass, "zombie_base")) {
    if(isDefined(self.hatmodel)) {
      self detach(self.hatmodel);
      self.hatmodel = undefined;
    }

    waitframe();
    self attach("c_t10_zmb_zombie_jack_o_lantern_head", "j_head");
    utility::function_7c10ea82c1e305b8("bgb_all_hallows_eve", "jacko_eye_glow_on");
    self.var_8ac1f467353c2a1f = 1;
    callback::add("on_zombie_ai_damaged", &function_14aab2a0808fb454);
  }
}

function private function_14aab2a0808fb454(params) {
  if(params.shitloc == "head" || params.shitloc == "neck" || params.shitloc == "helmet") {
    callback::remove("on_zombie_ai_damaged", &function_14aab2a0808fb454);
    namespace_af447a118653718b::function_9c1b24e494c823b0();
  }
}

function is_enabled() {
  return isDefined(level.var_2a3c021066cd248c);
}

function function_a3bc3d09d69c9c6b() {
  return level.var_2a3c021066cd248c.var_932e2daf0891a572;
}

function function_5e6c1bbf08406e7c() {
  var_1b2bf0b02863a521 = [#"hash_220a126c84170a91", #"hash_e6149101decdaa4"];
  str_vo_alias = var_1b2bf0b02863a521[randomint(var_1b2bf0b02863a521.size)];
  level zm_vo::function_bf5218ef598f0235(str_vo_alias);
}

function function_5b9c1bf3fb77445(var_c56b6ee6272e1ddf) {
  return isDefined(var_c56b6ee6272e1ddf) && var_c56b6ee6272e1ddf.type == "pumpkin";
}

function function_9ed3cff4a938b546(e_scriptable, var_c56b6ee6272e1ddf) {
  if(!function_5b9c1bf3fb77445(var_c56b6ee6272e1ddf)) {
    return;
  }

  e_scriptable setscriptablepartstate("event_vfx", "orange");
}

function function_375848ddb8abe1df(var_e988b54247727114) {
  if(!is_enabled()) {
    return;
  }

  level.var_2a3c021066cd248c.var_9be26354e6f958b0 = [];
  level.var_2a3c021066cd248c.var_2ef641871fae55bc = [];
  level.var_2a3c021066cd248c.var_32ed759017b27818 = randomint(100) < 25;
  var_d960ba61e37115a7 = [];

  for(i = 0; i < var_e988b54247727114; i++) {
    var_d960ba61e37115a7[var_d960ba61e37115a7.size] = i;
  }

  var_d960ba61e37115a7 = arrayrandomize(var_d960ba61e37115a7);

  if(level.var_2a3c021066cd248c.var_32ed759017b27818) {
    level.var_2a3c021066cd248c.var_9be26354e6f958b0 = var_d960ba61e37115a7;
  } else {
    level.var_2a3c021066cd248c.var_9be26354e6f958b0[level.var_2a3c021066cd248c.var_9be26354e6f958b0.size] = var_d960ba61e37115a7[0];
  }

  iprintlnbold("<dev string:x24>" + level.var_2a3c021066cd248c.var_9be26354e6f958b0);
}

function function_c79c923e01fbe78c() {
  return is_enabled() && level.var_2a3c021066cd248c.var_32ed759017b27818;
}

function function_69c3f0f522072dee(n_index) {
  return is_enabled() && arraycontains(level.var_2a3c021066cd248c.var_9be26354e6f958b0, n_index);
}

function function_620aa88b9febcb41(player) {
  if(level.var_2a3c021066cd248c.var_32ed759017b27818) {
    var_b21381d2422a875e = player getentitynumber();
    var_61de73b4e3922153 = level.var_2a3c021066cd248c.var_2ef641871fae55bc[var_b21381d2422a875e];

    if(!isDefined(var_61de73b4e3922153)) {
      var_61de73b4e3922153 = function_cc993cf8c09978f0();
      level.var_2a3c021066cd248c.var_2ef641871fae55bc[var_b21381d2422a875e] = var_61de73b4e3922153;
    }
  } else {
    var_61de73b4e3922153 = function_cc993cf8c09978f0();
  }

  var_4d650d91c3465e42 = function_a685dfc301695dfe(var_61de73b4e3922153.id);
  var_1c19212c95ddf9a8 = function_893bdd10b38fdef6(player, var_4d650d91c3465e42);
  var_c56b6ee6272e1ddf = {
    #var_1c19212c95ddf9a8: var_1c19212c95ddf9a8, #rarity: var_61de73b4e3922153.Glow, #var_d8257471ab472064: var_61de73b4e3922153.id, #type: "pumpkin"};

  iprintlnbold("<dev string:x4a>" + player.name + "<dev string:x5f>" + var_61de73b4e3922153.id + "<dev string:x62>" + var_1c19212c95ddf9a8.size);

  return var_c56b6ee6272e1ddf;
}

function function_2958cad803fc995d() {
  return {
    #var_2023057124245de3: level.var_2a3c021066cd248c.var_bee49bf060a4fc37, #var_e45619251daac78e: level.var_2a3c021066cd248c.var_6aa18cf5661c4540, #v_offset: level.var_2a3c021066cd248c.var_f683ef05f49d19ac, #model: level.var_2a3c021066cd248c.var_11041ab5ded011b4
  };
}

function function_da4ecee46f6f7f5b(var_c56b6ee6272e1ddf) {
  return "Halloween Pumpkin";
}

function function_b3429a1e7d0a5765(player) {
  if(!is_enabled()) {
    return;
  }

  return [function_b455eb94035dd58d(player, "rare"), function_b455eb94035dd58d(player, "epic"), function_b455eb94035dd58d(player, "legendary")];
}

function function_f3a5e6cbc419005e(var_c56b6ee6272e1ddf) {
  switch (var_c56b6ee6272e1ddf.var_d8257471ab472064) {
    case #"hash_95068103fe897bc8":
      str_title = &"ZM_RB_ECHO/PUMPKIN_TITLE_EPIC";
      var_ed466fad37317edc = &"ZM_RB_ECHO/PUMPKIN_DESC_EPIC";
      break;
    case #"hash_d6c98e710a88aa4a":
      str_title = &"ZM_RB_ECHO/PUMPKIN_TITLE_LEGENDARY";
      var_ed466fad37317edc = &"ZM_RB_ECHO/PUMPKIN_DESC_LEGENDARY";
      break;
    case #"hash_209fa8900070d83d":
    default:
      str_title = &"ZM_RB_ECHO/PUMPKIN_TITLE_RARE";
      var_ed466fad37317edc = &"ZM_RB_ECHO/PUMPKIN_DESC_RARE";
      break;
  }

  return {
    #icon: "ui_icon_zm_hallowseve_loot", #description: var_ed466fad37317edc, #title: str_title, #string: &"ZM_RB_ECHO/PORTAL_USE", #type: "HINT_BUTTON"};
}

function function_cd5e28eebfb3f96d(str_type) {
  return utility::callsharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_78de8874248212c3", str_type);
}

function function_a53945115176fdd3(var_8b05c0691aa5983a, var_31c77814d3f874c3 = []) {
  return utility::callsharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_d37fbe68389463f9", var_8b05c0691aa5983a, var_31c77814d3f874c3);
}

function function_4877e7447d2575d1(var_c56b6ee6272e1ddf) {
  return utility::callsharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_ab3bff0597479fbb", var_c56b6ee6272e1ddf);
}

function function_324589b28789c7eb(var_c56b6ee6272e1ddf) {
  utility::callsharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_c84cf21c5ea2259", var_c56b6ee6272e1ddf);
}

function function_153fad2a6fe76783(player, var_c56b6ee6272e1ddf) {
  playFX(level.var_2a3c021066cd248c.var_394838ed1e79dd5, player.origin + (0, 0, 48));
  player playSound(level.var_2a3c021066cd248c.var_e0e889d483044c6e);
  var_5f9eefa525d7099a = [#"hash_4603eb6c98d7e4f0", #"hash_76cdf0105935a89d", #"hash_220a0f6c84170578", #"hash_e614c101decdfbd"];
  var_361490a13591851a = utility::array_random(var_5f9eefa525d7099a);
  player zm_vo::function_bf5218ef598f0235(var_361490a13591851a, undefined, undefined, undefined, [player]);

  player iprintlnbold(&"hash_671156967d4ac568");

  var_6726bc9119eb7c78 = [];
  var_7406aae653bfe64d = [];
  var_240f07b0f2198818 = [];
  var_df767e9be42d4ed = [];

  foreach(var_f079d2cd9c5df45f in var_c56b6ee6272e1ddf.var_1c19212c95ddf9a8) {
    function_71e43372ffc8623c(var_f079d2cd9c5df45f, var_240f07b0f2198818, var_df767e9be42d4ed);
  }

  for(var_36099a35c3881779 = 0; var_36099a35c3881779 < var_c56b6ee6272e1ddf.var_1c19212c95ddf9a8.size; var_36099a35c3881779++) {
    var_e72edef765633f0d = var_c56b6ee6272e1ddf.var_1c19212c95ddf9a8[var_36099a35c3881779];

    if(!player function_4877e7447d2575d1(var_e72edef765633f0d)) {
      var_c4c6346a2cb769a2 = arraycombine(var_6726bc9119eb7c78, var_240f07b0f2198818);
      var_89cfd531d9540b3b = arraycombine(var_7406aae653bfe64d, var_df767e9be42d4ed);
      var_e72edef765633f0d = player function_a53945115176fdd3(var_c4c6346a2cb769a2, var_89cfd531d9540b3b);

      if(!isDefined(var_e72edef765633f0d)) {
        var_e72edef765633f0d = player function_cd5e28eebfb3f96d("essence");
      }
    }

    if(isDefined(var_e72edef765633f0d)) {
      player function_324589b28789c7eb(var_e72edef765633f0d);
      function_71e43372ffc8623c(var_e72edef765633f0d, var_6726bc9119eb7c78, var_7406aae653bfe64d);
    }

    wait 0.5;
  }
}

function private function_cc993cf8c09978f0() {
  var_a160f7dfff95d371 = [{
    #Glow: "blue", #weight: 45, #id: "rare"}, {
    #Glow: "purple", #weight: 35, #id: "epic"}, {
    #Glow: "orange", #weight: 20, #id: "legendary"}];
  return function_1c1f192f3f63409f(var_a160f7dfff95d371);
}

function private function_a685dfc301695dfe(var_aaf4abd69ed1ce9d) {
  switch (var_aaf4abd69ed1ce9d) {
    case #"hash_95068103fe897bc8":
      return 2;
    case #"hash_d6c98e710a88aa4a":
      return 3;
    case #"hash_209fa8900070d83d":
    default:
      return 1;
  }
}

function private function_893bdd10b38fdef6(player, var_4d650d91c3465e42) {
  var_1c19212c95ddf9a8 = [];
  var_8b05c0691aa5983a = [];
  var_31c77814d3f874c3 = [];

  for(i = 0; i < var_4d650d91c3465e42; i++) {
    var_e72edef765633f0d = player function_a53945115176fdd3(var_8b05c0691aa5983a, var_31c77814d3f874c3);

    if(isDefined(var_e72edef765633f0d)) {
      var_1c19212c95ddf9a8[var_1c19212c95ddf9a8.size] = var_e72edef765633f0d;
      function_71e43372ffc8623c(var_e72edef765633f0d, var_8b05c0691aa5983a, var_31c77814d3f874c3);
      continue;
    }

    var_eda958c436f0ee80 = player function_cd5e28eebfb3f96d("essence");

    if(isDefined(var_eda958c436f0ee80)) {
      var_1c19212c95ddf9a8[var_1c19212c95ddf9a8.size] = var_eda958c436f0ee80;
    }
  }

  return var_1c19212c95ddf9a8;
}

function private function_cd10abab2da7c9f3(var_c56b6ee6272e1ddf) {
  return isDefined(var_c56b6ee6272e1ddf) && (var_c56b6ee6272e1ddf.type == "perk" || var_c56b6ee6272e1ddf.type == "augment");
}

function private function_71e43372ffc8623c(var_c56b6ee6272e1ddf, var_8b05c0691aa5983a, var_31c77814d3f874c3) {
  if(!isDefined(var_c56b6ee6272e1ddf)) {
    return;
  }

  if(function_cd10abab2da7c9f3(var_c56b6ee6272e1ddf)) {
    var_31c77814d3f874c3[var_31c77814d3f874c3.size] = {
      #data: var_c56b6ee6272e1ddf.data, #type: var_c56b6ee6272e1ddf.type
    };
    return;
  }

  if(!isDefined(var_c56b6ee6272e1ddf.var_cb7c3168b258f2b)) {
    return;
  }

  if(var_c56b6ee6272e1ddf.type == "armor_upgrade" || var_c56b6ee6272e1ddf.type == "golden_armor") {
    for(i = 0; i < level.var_f6902967d180948a.size; i++) {
      if(level.var_f6902967d180948a[i].type != "armor_upgrade" && level.var_f6902967d180948a[i].type != "golden_armor") {
        continue;
      }

      if(!arraycontains(var_8b05c0691aa5983a, i)) {
        var_8b05c0691aa5983a[var_8b05c0691aa5983a.size] = i;
      }
    }

    return;
  }

  if(!arraycontains(var_8b05c0691aa5983a, var_c56b6ee6272e1ddf.var_cb7c3168b258f2b)) {
    var_8b05c0691aa5983a[var_8b05c0691aa5983a.size] = var_c56b6ee6272e1ddf.var_cb7c3168b258f2b;
  }
}

function private function_b455eb94035dd58d(player, var_aaf4abd69ed1ce9d) {
  var_4d650d91c3465e42 = function_a685dfc301695dfe(var_aaf4abd69ed1ce9d);
  var_1c19212c95ddf9a8 = function_893bdd10b38fdef6(player, var_4d650d91c3465e42);
  return {
    #var_1c19212c95ddf9a8: var_1c19212c95ddf9a8, #rarity: function_6d9734e8659af51c(var_aaf4abd69ed1ce9d), #var_d8257471ab472064: var_aaf4abd69ed1ce9d, #type: "pumpkin"};
}

function private function_6d9734e8659af51c(var_aaf4abd69ed1ce9d) {
  switch (var_aaf4abd69ed1ce9d) {
    case #"hash_95068103fe897bc8":
      return "purple";
    case #"hash_d6c98e710a88aa4a":
      return "orange";
    case #"hash_209fa8900070d83d":
    default:
      return "blue";
  }
}

function private function_1c1f192f3f63409f(var_e305c7268b8acda2) {
  var_b1f7ccf9a7025db2 = 0;

  foreach(var_49a8cba96c1f4bac in var_e305c7268b8acda2) {
    var_b1f7ccf9a7025db2 += var_49a8cba96c1f4bac.weight;
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);

  foreach(var_49a8cba96c1f4bac in var_e305c7268b8acda2) {
    n_roll -= var_49a8cba96c1f4bac.weight;

    if(n_roll < 0) {
      return var_49a8cba96c1f4bac;
    }
  }

  return var_e305c7268b8acda2[var_e305c7268b8acda2.size - 1];
}