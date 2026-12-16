/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1150eef16e006bca.gsc
**********************************************/

#using script_dc8e00418efcae7;
#using scripts\common\callbacks;

#namespace namespace_b0ad4e0810767396;

function autoexec main() {
  level callback::add(#"player_weapon_change", &function_ad0387179f45f874);
}

function private function_ad0387179f45f874(params) {
  if(params.weapon hasattachmenthash(%"sat_bar_bloom_sm_otter")) {
    thread namespace_66693384f30da12f::function_f0076932d98e2191();
    self.var_ad0387179f45f874 = 1;
    return;
  }

  if(self.var_ad0387179f45f874) {
    self notify(#"hash_b5fcbc77ee7be0ee");
    self.var_ad0387179f45f874 = undefined;
  }
}