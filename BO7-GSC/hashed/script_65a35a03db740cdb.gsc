/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65a35a03db740cdb.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace forwardintel;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_df398d271ab2b478);
}

function function_df398d271ab2b478(params) {
  bundle = level.perkbundles["specialty_forwardintel"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_forwardintel", &function_84ecf551c55ac93d, &function_40842d722ae3414c, ["specialty_expanded_minimap"]);
  }
}

function function_84ecf551c55ac93d() {
  thread function_7d44e2d35e28528e();
  thread function_7d3ee6be26520f69();
}

function function_40842d722ae3414c() {
  self.radarshowenemydirection = 0;
  self notify(#"hash_ba52f19c75f7418f");
}

function function_7d44e2d35e28528e() {
  waitframe();

  if(isDefined(self)) {
    self.radarshowenemydirection = 1;
  }
}

function function_7d3ee6be26520f69() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_ba52f19c75f7418f");
  waitframe();

  while(true) {
    if(!self.radarshowenemydirection) {
      self.radarshowenemydirection = 1;
    }

    wait 1;
  }
}