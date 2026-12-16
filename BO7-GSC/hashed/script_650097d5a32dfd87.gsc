/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_650097d5a32dfd87.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_6d87e612fb874e64;
#using script_764cab28b23ab290;
#using scripts\common\system;

#namespace namespace_af6c2ab7e5871a1c;

function private autoexec __init__system__() {
  system::register(#"gamma", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_ddd5a5669abed3a6::function_2295e22fea1bdcc3("gamma", &function_3a72b3a0da3f6f1a, &function_ea5fc75a6a63dac2);
}

function function_3a72b3a0da3f6f1a(arena) {
  arena namespace_52aba2f352ef9408::function_3303f688310cf755();
  arena namespace_52aba2f352ef9408::function_1d3594e656e292e5();
  arena.var_92923dbd082a3897 = getdvarfloat(@ "hash_15ab346766b3ef85", 0.9);
  setDvar(@ "hash_15ab346766b3ef85", cos(5));
}

function function_ea5fc75a6a63dac2(arena) {
  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_bdbf6cf2011e0b2d = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("aethereal_swamp").id;
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 0;
  }

  level notify(#"hash_19a9a93194ad9388");
  arena namespace_52aba2f352ef9408::function_cec54a2ec89448fa();
  setDvar(@ "hash_15ab346766b3ef85", arena.var_92923dbd082a3897);
}