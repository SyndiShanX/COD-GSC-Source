/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7dfe4d05ebf4eb4.gsc
*********************************************/

#using script_4610d4deaba537e;
#using script_54a05cbb2455bc6f;
#using scripts\common\system;

#namespace namespace_c248769f7cacef51;

function private autoexec __init__system__() {
  system::register(#"hash_5b5b4dda7985470", #"hash_ccbd2c2000dc3015", undefined, &init);
}

function init() {
  namespace_8ab6993a2b4bab2::function_4b268a9ddf9d18b4(3, #"friendship", &activate, &deactivate, "ztron_fate_rock_friendship", "sat_zm_ztron_props_fate_friendship", "dx_zm_ztr4_anno_anz4_d4fatefrnd");
}

function activate(var_1708c64d31d3fe94) {
  self.fated_chicken = namespace_3d206415c2287a2b::function_56174afd2deafca0(1, 0);
}

function deactivate() {
  if(self.fated_chicken) {
    self.fated_chicken namespace_3d206415c2287a2b::function_5f1cfa83192ddc65();
    self.fated_chicken = undefined;
  }
}