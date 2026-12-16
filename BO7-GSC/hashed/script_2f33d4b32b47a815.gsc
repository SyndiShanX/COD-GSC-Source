/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f33d4b32b47a815.gsc
**********************************************/

#using scripts\mp\magicbox.gsc;
#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_72c943209a0510e6;

function private autoexec __init__system__() {
  system::register("wonderbar", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("wonderbar", "event", &event, undefined, &disable);
  magicbox::function_1b154b89e87377fa(&function_bf0a20dea694ba5a);
  level.var_c7164a558fe3d921 = &function_c7164a558fe3d921;
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_f304d7f7ea390912");
  self waittill(#"hash_b0358cd4c78b6b45");
  bgb::function_b62ba460d1b3dac9("wonderbar");
}

function disable() {
  self notify(#"hash_f304d7f7ea390912");
}

function function_bf0a20dea694ba5a(player, var_3fd9c86439f67e64, var_4b076b5c2a1741db) {
  if(player bgb::is_enabled("wonderbar") || var_3fd9c86439f67e64 == "ultra" && var_4b076b5c2a1741db) {
    return level.var_8b6bf63f61fe01f9;
  }
}

function function_c7164a558fe3d921() {
  if(self.var_37f3a4cd8252c9f0 bgb::is_enabled("wonderbar")) {
    self.var_37f3a4cd8252c9f0 notify(#"hash_b0358cd4c78b6b45");
    return 0;
  }
}