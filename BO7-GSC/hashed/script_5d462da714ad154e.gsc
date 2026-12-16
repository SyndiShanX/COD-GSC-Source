/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d462da714ad154e.gsc
**********************************************/

#using script_11eff7198823fe3d;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_6e06c9de0f7c1b09;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scriptable;
#using scripts\common\system;

#namespace namespace_5816914d9c36ebe6;

function private autoexec __init__system__() {
  system::register(#"hash_51b50b6eec133875", #"activity_common", &function_65a6ca1ff703990f, undefined);
}

function private function_65a6ca1ff703990f() {
  activity_common::registeractivitytype("REV_OB_CHAOS_PROTOCOL", &function_fa50b3e6158a58b2);
}

function function_fa50b3e6158a58b2() {
  activity_common::function_944074f3079c1d4e("REV_OB_CHAOS_PROTOCOL", 0, &function_934890a36dd48f5d);
  activity_common::function_944074f3079c1d4e("REV_OB_CHAOS_PROTOCOL", 1, &function_480efba83e75e225);
  activity_common::function_944074f3079c1d4e("REV_OB_CHAOS_PROTOCOL", 2, &function_259e3ff679e51a5);
  activity_common::function_944074f3079c1d4e("REV_OB_CHAOS_PROTOCOL", 3, &function_2a53c7ecfa1aa39a);
  scriptable::scriptable_addusedcallbackbypart("vent", &function_2312e27f9c064d63);
}

function function_2312e27f9c064d63(instance, part, state, player, bautouse, usestring) {
  if(getxhash(instance getscriptablepartstate(#"vent")) != #"hash_fb6ad1ffb768ab28") {
    return;
  }

  instance setscriptablepartstate(#"vent", #"on");

  if(isDefined(instance.entity)) {
    activity_instance = instance.entity.activity_instance;
    activity_instance namespace_f30fb2b864275a6a::function_715467b4b7feb05a(activity_instance.var_1b6d9fe7e499bf2f);

    if(!arraycontains(activity_instance.var_bee71bb7802e2b4, instance)) {
      activity_instance.var_bee71bb7802e2b4[activity_instance.var_bee71bb7802e2b4.size] = instance;
    }

    if(activity_instance function_1af6e1e7d2defccf()) {
      activity_instance_common::endactivity(activity_instance, 1);
    }
  }
}

function function_1af6e1e7d2defccf() {
  assert(self.var_bee71bb7802e2b4.size <= self.var_2fec9671ff3f4cb9.size, "<dev string:x24>");
  return self.var_bee71bb7802e2b4.size == self.var_2fec9671ff3f4cb9.size;
}

function function_934890a36dd48f5d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_bee71bb7802e2b4 = [];
  self.var_2fec9671ff3f4cb9 = [];
  self.var_1b6d9fe7e499bf2f = undefined;
  namespace_9017da8912d774c5::function_8618ee5905c91177(self.varianttag);
  namespace_9017da8912d774c5::function_3e12732acab2906a(#"off");
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_480efba83e75e225() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  encounterid = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_436af564e0445400", self.var_1b6d9fe7e499bf2f.origin, 1500, 1, 1, 1, 2);
  function_1a9d724a960fa19d(encounterid, "spawner_zombie_base", 1);

  foreach(var_8f17ba9314228f3f in self.var_2fec9671ff3f4cb9) {
    var_8f17ba9314228f3f.var_e9cfd23380f2fdef setscriptablepartstate(#"vent", #"hash_fb6ad1ffb768ab28");
  }
}

function function_259e3ff679e51a5(activity_succeeded) {
  thread function_8e61b6c5d58de536(20);
}

function function_8e61b6c5d58de536(timeout) {
  var_a8a162678b3c94b0 = namespace_f072bc6489450c19::function_ed1dae3a9cce08d2(self.varianttag);
  assert(isDefined(var_a8a162678b3c94b0[0]), "<dev string:x56>");

  if(!isDefined(var_a8a162678b3c94b0[0])) {
    return;
  }

  var_2013c1d07f856fdc = var_a8a162678b3c94b0[0];
  spawn_data = spawnStruct();
  spawn_data.var_21ea8130f6617aaa = self.varianttag;
  wait timeout;
  namespace_f072bc6489450c19::function_8c2371421d37415a(var_2013c1d07f856fdc, 100, spawn_data);
}

function function_2a53c7ecfa1aa39a() {
  if(!function_1af6e1e7d2defccf()) {
    namespace_9017da8912d774c5::function_c658b31196b794b();
    namespace_f30fb2b864275a6a::function_ad1c37731b23fb82(self.var_1b6d9fe7e499bf2f);
  }
}