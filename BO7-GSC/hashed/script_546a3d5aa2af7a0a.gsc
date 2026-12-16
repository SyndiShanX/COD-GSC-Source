/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_546a3d5aa2af7a0a.gsc
**********************************************/

#using script_63258e3c8c400b7a;

#namespace minimapborder;

function register() {
  return lui_elems::function_f40e74daa4aec28c("MinimapBorder", #"minimapborder");
}

function open(player, flags) {
  lui_elems::function_4a07e613bedbe7f(player, flags);
}

function close(player) {
  lui_elems::function_2557a1e4a129a093(player);
}

function is_open(player) {
  return lui_elems::function_174a11670f95f430(player);
}