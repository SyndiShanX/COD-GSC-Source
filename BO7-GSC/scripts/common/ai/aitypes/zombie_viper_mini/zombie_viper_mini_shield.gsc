/************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini_shield.gsc
************************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\utility;

#namespace namespace_415d265e98b0fd91;

function function_8e775b09910aa56c(healthpct, params) {
  if(self.var_acdcb5316fa2dcfc) {
    return;
  }

  self.var_acdcb5316fa2dcfc = 1;

  if(self getscriptablehaspart("chest_reactor_shield")) {
    self setscriptablepartstate("chest_reactor_shield", "on");
  } else {
    assertmsg("<dev string:x24>" + "<dev string:x4d>");
  }

  zombie_utils::function_584d912c70295d81(healthpct, ["chest_reactor"]);
  zombie_utils::function_dfae6a5bd222c586(&function_bd884ba71cdcb279);
}

function private function_bd884ba71cdcb279(params) {
  if(self.var_acdcb5316fa2dcfc) {
    var_ea33a05f2c9765a1 = 1;

    if(isDefined(self.var_45f2beaaf602ef55) && (isDefined(params.shitloc) && arraycontains(self.var_45f2beaaf602ef55, params.shitloc) || isDefined(params.partname) && arraycontains(self.var_45f2beaaf602ef55, params.partname) || isDefined(params.metabonename) && arraycontains(self.var_45f2beaaf602ef55, params.metabonename))) {
      var_ea33a05f2c9765a1 = 0;
    }

    if(var_ea33a05f2c9765a1) {
      var_1d4d1f382e7d2c0c = utility::getfx("zombie_viper_mini_damage_impact_shield");

      if(isDefined(var_1d4d1f382e7d2c0c)) {
        playFX(var_1d4d1f382e7d2c0c, params.vpoint);
      }
    }
  }

  return params.idamage;
}