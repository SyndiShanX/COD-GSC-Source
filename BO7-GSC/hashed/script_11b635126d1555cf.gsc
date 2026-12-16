/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11b635126d1555cf.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;
#using scripts\mp\flags;

#namespace specialty_engineer;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_engineer", &setengineer, &unsetengineer, ["specialty_outlinekillstreaks"]);
  }
}

function setengineer() {
  self.var_ee14101bfc5363a7 = self.var_9842326056fd7207.var_ee14101bfc5363a7 ?? 1000000;
  thread engineer_enablemarksafterprematch();
}

function engineer_enablemarksafterprematch() {
  self notify(#"hash_82947cdd049e2f1f");
  self endon(#"hash_82947cdd049e2f1f");
  self endon(#"unsetengineer");
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");
  dist = self.var_ee14101bfc5363a7;

  if(isDefined(self)) {
    val::set("specialty_engineer", "entity_mark_equipment", dist);
    self.perkengineerset = 1;
  }
}

function unsetengineer() {
  if(self.perkengineerset) {
    val::reset("specialty_engineer", "entity_mark_equipment");
    self.perkengineerset = undefined;
  }

  self notify(#"unsetengineer");
}