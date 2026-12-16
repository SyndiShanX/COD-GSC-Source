/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_196411bc72326521.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_225eb4c9da1bad1b;
#using scripts\mp\loot\common_cache.gsc;
#using script_6df6604a74a7a9c7;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\utility\player_utility;

#namespace namespace_9df444e1e8b2513b;

function function_5c4ff2ec34953c72() {}

function private autoexec __init__system__() {
  system::register(#"hash_43e8f59569cbc76a", #"activity_common", &function_bbb74f260e58b192, undefined);
}

function private function_bbb74f260e58b192() {
  activity_common::registeractivitytype("REV_OB_GUNSHIP_COMMANDER", &function_ce3a85de3a054b5);
}

function function_ce3a85de3a054b5() {
  activity_common::function_944074f3079c1d4e("REV_OB_GUNSHIP_COMMANDER", 0, &function_62430aaa7617c493);
  activity_common::function_944074f3079c1d4e("REV_OB_GUNSHIP_COMMANDER", 1, &function_4e7b5e70e60372bb);
  activity_common::function_944074f3079c1d4e("REV_OB_GUNSHIP_COMMANDER", 2, &function_92a81d6c7f2cff03);
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_b5845d145b2e1eb9, "REV_OB_GUNSHIP_COMMANDER");
  utility::registersharedfunc(#"hash_9476caf6b0377996", #"hash_57c3ad8e12c378d1", &function_3e31d9ffd4e6b2e7);
}

function function_62430aaa7617c493() {
  activityvariantdefinition = namespace_9085ae059032a84f::function_837a0c8626c9b419();
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityvariantdefinition);
  self.start = utility::getStruct(self.varianttag, "targetname");
  self.var_4997bdbdb15de60b = self.start namespace_be3150865da9d2f1::get_linked_struct();
  assert(isDefined(self.start), "<dev string:x24>" + self.varianttag);

  if(utility::issharedfuncdefined(#"hash_9476caf6b0377996", #"hash_a9b37ef5c1f86827")) {
    utility::callsharedfunc(#"hash_9476caf6b0377996", #"hash_a9b37ef5c1f86827", self.var_91c91f4a631c481d);
  }

  if(flags::gameflagexists("prematch_done")) {
    flags::gameflagwait("prematch_done");
  }

  namespace_a3ded3dd139b27f7::chopper_init();
  level.var_be17f6f2696e1d1a = 6000;
  level.var_89ef72f6589587f0 = 1;
  instance = spawnStruct();
  instance.var_b2596b0f06a9e7a1 = [];
  instance.bossname = "chopper";
  instance.spawned = 0;
  instance.spawnloc = self.var_4997bdbdb15de60b.origin;
  instance.patrolpath = self.var_4997bdbdb15de60b;
  instance.activity = self;
  instance namespace_a3ded3dd139b27f7::chopper_spawn();
  activity_instance_common::function_46135a69bddfec2c(self);
  activity_participation::function_d041ee0ec570299d(instance.chopper);
}

function function_4e7b5e70e60372bb() {
  activity_participation::function_a45fd1c5cc774007(self);
}

function function_3e31d9ffd4e6b2e7(activityinstance) {
  function_babd34fe09dc1bdc(activityinstance);
}

function function_babd34fe09dc1bdc(activityinstance) {
  var_1c6d69b311229a33 = spawn("script_model", self.origin);
  var_1c6d69b311229a33 setModel("military_carepackage_03_ob");
  var_1c6d69b311229a33 unlink();
  var_1c6d69b311229a33 physicslaunchserver((0, 0, 0), (0, 0, 0));
  bodyid = var_1c6d69b311229a33 physics_getbodyid(0);
  physics_setbodycenterofmassnormal(bodyid, (0, 0, -1));
  var_1c6d69b311229a33.physicsactivated = 1;
  var_7efd2ef630bd1000 = spawnscriptable("ob_loot_cache_crate", self.origin);
  var_7efd2ef630bd1000 scriptablesetparententity(var_1c6d69b311229a33, (0, 0, 40));
  var_7efd2ef630bd1000 setscriptablepartstate("body", #"closed_usable");
  common_cache::fillcontentsfromlist(var_7efd2ef630bd1000, "ob_jup_items_activity_gunship", 4);
  var_7efd2ef630bd1000 thread function_67151111b7196d5a(var_1c6d69b311229a33);
  var_7efd2ef630bd1000 thread function_32e0783a9f8a1ce6(var_1c6d69b311229a33);
}

function function_13d2be80b39dab83(activityinstance) {
  self setscriptablepartstate("body", "closed_usable");
}

function function_67151111b7196d5a(var_1c6d69b311229a33) {
  var_1c6d69b311229a33 endon(#"hash_23174a5ca590a5f4");
  wait 180;
  var_1c6d69b311229a33 childthread function_ef2c025616df34d5(self);
}

function function_32e0783a9f8a1ce6(var_1c6d69b311229a33) {
  var_1c6d69b311229a33 endon(#"hash_23174a5ca590a5f4");

  while(true) {
    items_remaining = 0;

    foreach(item in self.contents) {
      items_remaining += item.quantity;
    }

    if(items_remaining == 0) {
      self freescriptable();
      var_1c6d69b311229a33 thread function_ef2c025616df34d5();
      var_1c6d69b311229a33 notify(#"hash_23174a5ca590a5f4");
    }

    wait 5;
  }
}

function function_ef2c025616df34d5(scriptable) {
  while(true) {
    var_3008f89c2073cf6e = player_utility::script_getplayersinradius(self.origin, 2000);

    if(var_3008f89c2073cf6e.size == 0) {
      if(isDefined(scriptable)) {
        scriptable freescriptable();
      }

      self delete();
      self notify(#"hash_23174a5ca590a5f4");
    }

    wait 10;
  }
}

function function_b5845d145b2e1eb9(relevantinfostruct) {}

function function_92a81d6c7f2cff03() {}

function function_3c3c9f6480bbd3f7() {
  return level.players[0];
}