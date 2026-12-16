/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e1efc5dcb6b2a6e.gsc
**********************************************/

#using scripts\mp\common\equipment\claymore.gsc;
#using scripts\mp\common\equipment\haywire.gsc;
#using scripts\common\elevators;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\equipment_interact;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\weapons;

#namespace agent_claymore;

function function_9fc351cf466f039a() {
  weapons::registeragentusedcallback("claymore", &function_769f095bb74bb9ad);
}

function function_769f095bb74bb9ad(grenade) {
  grenade function_bcce1defd17454fd();
}

function function_bcce1defd17454fd() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  owner = self.owner;
  ent_manager::registerspawn(1, &claymore::sweepclaymore);
  sentientpoolmanager::registersentient("Lethal_Static", owner, 1);
  owner weapons::onequipmentplanted(self, "equip_claymore", &claymore::claymore_delete);
  self missilethermal();
  self missileoutline();
  self setentityowner(owner);
  self setotherent(owner);
  self setnodeploy(1);
  thread weapons::minedamagemonitor();
  thread claymore::claymore_explodeonnotify();
  emp_debuff::set_apply_emp_callback(&claymore::claymore_empapplied);
  haywire::function_7f69a1eb3d590f76(&claymore::function_a0bd3217832fded7);
  claymore::function_a4ebfb83ec0621b9(&claymore::claymore_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(self);
    }
  }

  claymore::claymore_updatedangerzone();
  self setscriptablepartstate("plant", "active", 0);
  owner setscriptablepartstate("equipClaymoreFXView", "plant", 0);
  thread claymore::claymore_forceclampangles();
  wait 1;
  self setscriptablepartstate("arm", "active", 0);
  thread claymore::claymore_watchfortrigger();
  thread equipment_interact::remoteinteractsetup(&claymore::claymore_trigger, 1, 1);
}