/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c2657941e2192b4.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_rb_rh_mod;

function private autoexec __init__system__() {
  system::register(#"zm_rb_rh_mod", undefined, &preinit, undefined);
}

function preinit() {
  utility::registersharedfunc(#"zm_rb_rh_mod", #"main", &main);
  utility::flag_set("zm_rb_rh_mod_initialized");
  level._effect[#"hash_e0c5aed3821bad0f"] = loadfxasset("vfx_t10_gameplay_zm_magic_box_bunny_rarity_white_disappear");
}

function main() {
  utility::registersharedfunc(#"perk_machine", #"hash_e863dfdfdb696446", &function_98693801f9b82fe3);
}

function function_98693801f9b82fe3(usable, var_bea4aa80bfa0b43b, var_4c22addfe5b4f20e, hint_data) {
  level.var_ea5fb2ecb092a34e = 1;
  var_4c22addfe5b4f20e = zombie_perks::function_77331fd62580dd0a();
  level.var_ea5fb2ecb092a34e = 0;

  if(currency::function_a1686337d9f29f1f(currency::function_445f3db498a93435(usable.script_notify), var_4c22addfe5b4f20e)) {
    hint_data.aux_text = undefined;
    hint_data.interactable = 1;
    hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence";
  } else {
    hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
    hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
    hint_data.interactable = 0;
  }

  var_5a95c6dae845f9eb = {
    #interactable: hint_data.interactable, #aux_text: hint_data.aux_text, #var_d3e5c3e8160e26e1: var_4c22addfe5b4f20e, #var_776a268784e089af: hint_data.var_776a268784e089af, #buttoncallout: hint_data.buttoncallout, #icon: "jup_ui_map_icon_mr_peeks", #description: &"ZM_SAT_RH/RH_PC_DESC", #title: &"ZM_SAT_RH/RH_WF_TITLE", #type: "HINT_BUTTON"
  };
  return var_5a95c6dae845f9eb;
}