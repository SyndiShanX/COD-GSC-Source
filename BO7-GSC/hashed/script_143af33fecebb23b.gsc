/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_143af33fecebb23b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_expanded_minimap;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_a2358848c4408242]]("specialty_expanded_minimap", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  self.var_96fbcffb1397c172 = self.var_9842326056fd7207.var_96fbcffb1397c172 ?? 1;
  self.var_aaad5cd4d2512022 = self.var_9842326056fd7207.var_aaad5cd4d2512022 ?? 1;
  self setclientomnvar("ui_specialty_expanded_minimap_map_scale", self.var_96fbcffb1397c172);
  self setclientomnvar("ui_specialty_expanded_minimap_icon_scale", self.var_aaad5cd4d2512022);
}

function function_eff5d9a49fdbc5cd() {
  self.var_96fbcffb1397c172 = 1;
  self.var_aaad5cd4d2512022 = 1;
  self setclientomnvar("ui_specialty_expanded_minimap_map_scale", self.var_96fbcffb1397c172);
  self setclientomnvar("ui_specialty_expanded_minimap_icon_scale", self.var_aaad5cd4d2512022);
}