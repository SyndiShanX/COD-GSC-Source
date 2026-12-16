/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ee205068c2d1e4d.gsc
*********************************************/

#using script_63258e3c8c400b7a;

#namespace Objectivecompletehud;

function register() {
  return lui_elems::function_f40e74daa4aec28c("Objectivecompletehud", #"objectivecompletehud");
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

function function_1faee175fc3e0f1e(player, value) {
  lui_elems::function_dccebe4829a93560(player, 1, value);
}