/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2693dc72a65ba196.gsc
**********************************************/

#using script_63258e3c8c400b7a;

#namespace Interactionholding;

function register() {
  return lui_elems::function_f40e74daa4aec28c("Interactionholding", #"interactionholding");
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

function function_b754cc9be4272a5c(player, value) {
  lui_elems::function_dccebe4829a93560(player, 2, value);
}

function function_d2769dac1e096b1b(player, value) {
  lui_elems::function_dccebe4829a93560(player, 3, value);
}