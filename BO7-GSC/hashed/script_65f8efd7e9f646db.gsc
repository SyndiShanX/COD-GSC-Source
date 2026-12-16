/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65f8efd7e9f646db.gsc
**********************************************/

#using script_63258e3c8c400b7a;

#namespace Descriptionhud;

function register() {
  return lui_elems::function_f40e74daa4aec28c("Descriptionhud", #"descriptionhud");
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

function function_900a06b5d5d6964f(player, value) {
  lui_elems::function_dccebe4829a93560(player, 1, value);
}

function function_5b4bbe1b78da6811(player, value) {
  lui_elems::function_dccebe4829a93560(player, 2, value);
}