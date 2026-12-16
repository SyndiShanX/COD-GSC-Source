/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33781ab60ef13663.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_7e2991bc3f84c62a;

function function_b53ccf032ed6922f(var_f38314a2d8982633 = 0) {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_1b82cad273030f2d, var_f38314a2d8982633);
}

function function_1b82cad273030f2d(params, var_f38314a2d8982633) {
  if(params.smeansofdeath == "MOD_CRUSH" && isDefined(params.einflictor) && params.einflictor.classname == "script_vehicle") {
    forward_vec = anglesToForward(self.angles);

    if(vectordot(params.vpoint - self.origin, forward_vec) < 0) {
      return;
    }

    if(isDefined(self.var_3ce955181c31f80e) && !utility::time_has_passed(self.var_3ce955181c31f80e, 5)) {
      return;
    }

    if(params.einflictor vehicle_getspeed() < 15) {
      return;
    }

    if(!self.var_9127bb5b7fee1e31) {
      if(!var_f38314a2d8982633) {
        self forceteleport(self.origin, vectortoangles(params.einflictor.origin - self.origin));
      }

      self._blackboard.var_cab12c69b6d910e3 = params.einflictor.origin;
      self.var_9127bb5b7fee1e31 = 1;
      asm::function_7256f5ba459c840b("vehicle_impact_pass_in");
    }

    thread function_5829f7efaf8f810e();
  }
}

function function_5829f7efaf8f810e() {
  self notify(#"hash_ae4bb7e1cb5087ab");
  self endon(#"hash_ae4bb7e1cb5087ab");

  while(isalive(self)) {
    utility::waittill_any_timeout(0.1, "death");

    if(!isDefined(self.var_18f3fd4230326451) || utility::time_has_passed(self.var_18f3fd4230326451, 0.1)) {
      break;
    }
  }

  self.var_3ce955181c31f80e = gettime();

  if(isDefined(self)) {
    self.var_9127bb5b7fee1e31 = undefined;
  }
}

function function_403e5386d57e417f(asmname, statename, tostatename, params) {
  return istrue(self.var_9127bb5b7fee1e31);
}