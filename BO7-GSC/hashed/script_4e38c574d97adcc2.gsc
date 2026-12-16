/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e38c574d97adcc2.gsc
**********************************************/

#namespace namespace_2bbb671b69e96192;

function autoexec init() {
  if(!isDefined(level.var_79987b283d0c90da)) {
    level.var_79987b283d0c90da = [];
  }

  level.var_79987b283d0c90da["t10_sn_p08_ultiger_rec_vault"] = &weapon_inspect;
}

function private weapon_inspect(weapon) {
  self endon(#"death_or_disconnect");
  self setscriptablepartstate(#"hash_136280dc04cdcc01", #"error");
  wait 2.2;
  self setscriptablepartstate(#"hash_136280dc04cdcc01", #"normal");
}