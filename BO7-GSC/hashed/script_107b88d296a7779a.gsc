/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_107b88d296a7779a.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_6d87e612fb874e64;
#using scripts\common\system;

#namespace namespace_f26c53bd45f0871d;

function private autoexec __init__system__() {
  system::register(#"beta", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_ddd5a5669abed3a6::function_2295e22fea1bdcc3("beta", &function_93252a526fb838a3, &function_f7cef2364e26adfb);
}

function function_93252a526fb838a3(arena) {
  level.var_8972cc8b6869f399 = 1;
}

function function_f7cef2364e26adfb(arena) {
  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_bdbf6cf2011e0b2d = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("town_square").id;
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 0;
  }

  level.var_8972cc8b6869f399 = 0;
  level notify(#"hash_90b054ec711321cd");
}