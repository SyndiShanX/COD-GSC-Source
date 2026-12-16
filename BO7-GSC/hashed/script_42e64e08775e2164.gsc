/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_42e64e08775e2164.gsc
**********************************************/

#using script_63258e3c8c400b7a;

#namespace ZMBoatRacingMainCountDown;

function register() {
  return lui_elems::function_f40e74daa4aec28c("ZMBoatRacingMainCountDown", #"zmboatracingmaincountdown");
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

function function_38d0a67a7ecfeec5(player, value) {
  lui_elems::function_dccebe4829a93560(player, 1, value);
}

function function_e2965ee6c65adc5b(player, value) {
  lui_elems::function_dccebe4829a93560(player, 2, value);
}