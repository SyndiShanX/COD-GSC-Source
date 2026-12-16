/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7919f0f9a0ee9dda.gsc
**********************************************/

#using script_2d110487966779fc;
#using scripts\mp\common\equipment\haywire.gsc;
#using scripts\mp\common\equipment\sound_veil.gsc;
#using scripts\common\elevators;
#using scripts\common\vehicle;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\weapons;

#namespace namespace_d6806cb3588edaf8;

function function_ef57326d0a530409() {
  weapons::registeragentusedcallback("sound_veil", &function_28a6a7411a752c06);
}

function function_28a6a7411a752c06(grenade) {
  grenade endon(#"death");

  print::printgameaction("<dev string:x24>", self);

  if(!isDefined(level.var_b64827726493f59d)) {
    level.var_b64827726493f59d = 0;
  }

  grenade ent_manager::registerspawn(1, &sound_veil::soundveil_destroy);
  grenade setscriptablepartstate("visibility", "show", 0);
  grenade waittill(#"missile_stuck", stuckto);

  if(isDefined(stuckto) && stuckto vehicle::is_vehicle()) {
    grenade.vehicle_stuck = 1;
  }

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      grenade delete();
      return;
    }
  }

  grenade setscriptablepartstate("plant", "active", 0);
  grenade setotherent(self);
  grenade setnodeploy(1);
  grenade setnonstick(1);
  grenade.usedcount = 0;
  grenade.deployingplayer = self;
  grenade.activetargets = [];
  trigger = spawn("trigger_rotatable_radius", grenade.origin, 0, 80, 300);
  trigger.angles = grenade.angles;
  grenade.trigger = trigger;
  trigger enablelinkTo();
  trigger linkTo(grenade);
  weapons::onequipmentplanted(grenade, "equip_sound_veil", &sound_veil::soundveil_destroy);
  grenade sentientpoolmanager::registersentient("Tactical_Static", self);
  maxhealth = 100;
  grenade thread damage::monitordamage(maxhealth, "hitequip", &sound_veil::function_8102a84d96c40f93, &sound_veil::function_d6f3cf98d23e35dd, 0);
  grenade emp_debuff::set_apply_emp_callback(&sound_veil::function_e60b3460048e2f3b);
  grenade haywire::function_7f69a1eb3d590f76(&sound_veil::function_6cfe31269400c80a);
  grenade sound_veil::function_a4ebfb83ec0621b9(&sound_veil::soundveil_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  grenade sound_veil::soundveil_enable();
}