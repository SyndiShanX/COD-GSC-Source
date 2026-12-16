/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5961052449eb875f.gsc
**********************************************/

#using scripts\common\utility;

#namespace ftue_gulag;

function function_f7131f34eebc5cf1(var_aba35c1eee309fbe) {
  self endon(#"disconnect");
  self endon(#"pull_out_of_gulag");
  self waittill(#"hash_a86a3edce41e05d4", var_c9b0d6a83e847963);
  self[[var_aba35c1eee309fbe]](var_c9b0d6a83e847963);
}

function function_4e6646ecea1f7a18(var_d4a30b585e84847f) {
  self endon(#"disconnect");
  self endon(#"pull_out_of_gulag");
  self waittill(#"enter_gulag", var_c9b0d6a83e847963);
  self[[var_d4a30b585e84847f]](var_c9b0d6a83e847963);
}

function function_725d6f11db45df9(var_1bba91f337ed654e) {
  self endon(#"disconnect");
  self endon(#"pull_out_of_gulag");
  self waittill(#"beginNewFight");
  self[[var_1bba91f337ed654e]]();
}

function function_a271dc26dac2b2e8(var_6f6ae6e988f857ef) {
  self endon(#"disconnect");
  msg = utility::waittill_any_return("gulag_end", "pull_out_of_gulag", "death");
  self[[var_6f6ae6e988f857ef]](msg == "gulag_end" || msg == "pull_out_of_gulag");
}

function function_a93c0bea46dddcec(var_37e97321f9fc3acb) {
  self endon(#"disconnect");
  self endon(#"beginNewFight");
  utility::waittill_any_return("gulag_end", "pull_out_of_gulag");
  self[[var_37e97321f9fc3acb]]();
}