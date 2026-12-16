/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\assets.gsc
************************************************/

#namespace assets;

function main() {}

function setup_asset(unit_type) {
  switch (unit_type) {
    case #"hash_44aaeb0edd152195":
      soldier();
      return;
    case #"hash_e87767df2e5c3a68":
      civilian();
      return;
    case #"hash_f4a90c6c03d32ee9":
      dog();
      return;
    case #"hash_4ad475e6e15635bd":
      juggernaut();
      return;
    case #"hash_1403dfb5d1265ddc":
      suicidebomber();
      return;
    case #"hash_f695947f7a9ce23f":
      zombie();
      return;
    default:
      return;
  }
}

function soldier() {
  if(!function_245186af488799a1("soldier")) {
    level._effect["npc_flashlight"] = loadfxasset("vfx_iw9_core_flashlight_npc_nolight");
    level._effect["npc_flashlight_flare"] = loadfxasset("vfx_iw9_core_flashlight_npc");
    precachemodel("attachment_wm_tac_light_held");
    precachemodel("offhand_wm_smartphone_on");
    precachemodel("p7_bottle_plastic_16oz_water");
    precachemodel("cp_disco_folding_chair_lod0");
    precachemodel("weapon_wm_pi_mike1911_phys");
    precachemodel("misc_cigarette_01_centered");
    precachemodel("misc_wm_blackbox_laptop");
    level.g_effect["cellphone_glow"] = loadfxasset("vfx_iw7_levels_piccadilly_pic_phone_light_01");
    level.g_effect["cigarette_lit"] = loadfxasset("vfx_iw8_char_cigarette_lit_hand_01");
    level.g_effect["cigarette_lit_toss"] = loadfxasset("vfx_iw8_char_cigarette_lit_hand_01_toss");
    level.g_effect["cigarette_unlit"] = loadfxasset("vfx_iw8_char_cigarette_unlit_hand_01");
    level.g_effect["lighter_glow"] = loadfxasset("vfx_iw8_char_cigarette_lighter_glow_hand_01");
    level.g_effect["cigarette_smoke"] = loadfxasset("vfx_iw8_char_cigarette_smoke_blow_01");
    level._effect["crawling_death_blood_smear"] = loadfxasset("vfx_core_impacts_blood_smear_decal");
    function_61562ba8efb171d6("soldier");
  }
}

function civilian() {}

function dog() {}

function juggernaut() {
  if(!function_245186af488799a1("juggernaut")) {
    if(!isDefined(level.g_effect)) {
      level.g_effect = [];
    }

    level._effect["npc_flashlight"] = loadfxasset("vfx_iw9_core_flashlight_npc_nolight");
    level._effect["npc_flashlight_flare"] = loadfxasset("vfx_iw9_core_flashlight_npc");
    level._effect["crawling_death_blood_smear"] = loadfxasset("vfx_core_impacts_blood_smear_decal");
    function_61562ba8efb171d6("juggernaut");
  }
}

function suicidebomber() {
  if(!function_245186af488799a1("suicidebomber")) {
    precachemodel("offhand_wm_clacker");

    if(isdismembermentenabled()) {
      level.g_effect["vfx_suicide_bomber_gib_explode"] = loadfxasset("vfx_iw8_weap_explo_suicide_bomb");
    } else {
      level.g_effect["vfx_suicide_bomber_gib_explode"] = loadfxasset("vfx_core_blank");
    }

    level.g_effect["vfx_suicide_bomber_no_dismember"] = loadfxasset("vfx_iw8_weap_explo_frag_gren");
    level._effect["suicide_bomber_clicker_flash"] = loadfxasset("vfx_requests_piccadilly_suicide_bomber_clicker_flash");
    function_61562ba8efb171d6("suicidebomber");
  }
}

function zombie() {
  if(!function_245186af488799a1("zombie")) {
    function_61562ba8efb171d6("zombie");
  }
}

function function_61562ba8efb171d6(type) {
  if(!isDefined(level.var_7169fff0a2555824)) {
    level.var_7169fff0a2555824 = [];
  }

  switch (type) {
    case #"hash_1403dfb5d1265ddc":
    case #"hash_44aaeb0edd152195":
    case #"hash_4ad475e6e15635bd":
      function_47eba94c33d7bf85();
      break;
    default:
      break;
  }

  level.var_7169fff0a2555824[type] = 1;
}

function function_245186af488799a1(type) {
  return isDefined(level.var_7169fff0a2555824) && level.var_7169fff0a2555824[type];
}

function function_47eba94c33d7bf85() {
  if(isDefined(level.g_effect["human_gib_fullbody"])) {
    return;
  }

  if(isdismembermentenabled()) {
    level.g_effect["human_gib_fullbody"] = loadfxasset("vfx_iw8_weap_explo_suicide_gib_dir1");
    level.g_effect["human_gib_head"] = loadfxasset("vfx_iw8_weap_impact_flesh_fatal_head_med_dismb");
    level.g_effect["human_gib_head_cap"] = loadfxasset("vfx_iw8_weap_impact_flesh_dismemberment_head_cap");
    return;
  }

  level.g_effect["human_gib_fullbody"] = loadfxasset("vfx_core_blank");
  level.g_effect["human_gib_head"] = loadfxasset("vfx_core_blank");
  level.g_effect["human_gib_head_cap"] = loadfxasset("vfx_core_blank");
}