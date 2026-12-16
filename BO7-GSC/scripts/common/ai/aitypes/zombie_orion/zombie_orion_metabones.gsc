/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_orion\zombie_orion_metabones.gsc
*****************************************************************************/

#using script_15dcfcf56850a061;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_orion_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_orion";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function init() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4c49eacd60232b1f > randomfloat(1)) {
    utility::function_7c10ea82c1e305b8("head_armor", "on");
    utility::function_7c10ea82c1e305b8("base", "base_on_mask");
  } else {
    utility::function_7c10ea82c1e305b8("base", "base_on");
    metabone::set_metabone_state("head_armor", "destroyed");
  }

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6a79a5581788da0e > randomfloat(1)) {
    metabone::function_169ab69956ed127("chest_armor", 1);
    utility::function_7c10ea82c1e305b8("chest_armor", "on");
  }

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9395ee9aa9dc7f2e > randomfloat(1)) {
    metabone::function_169ab69956ed127("left_shoulder_armor", 1);
    utility::function_7c10ea82c1e305b8("left_shoulder_armor", "on");
  }

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_933e84897b705b37 > randomfloat(1)) {
    metabone::function_169ab69956ed127("right_shoulder_armor", 1);
    utility::function_7c10ea82c1e305b8("right_shoulder_armor", "on");
  }

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_46c977678cd08ca4 > randomfloat(1)) {
    metabone::function_169ab69956ed127("left_forearm_armor", 1);
    utility::function_7c10ea82c1e305b8("left_forearm_armor", "on");
  }

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b5422ec54f5f53f > randomfloat(1)) {
    metabone::function_169ab69956ed127("right_forearm_armor", 1);
    utility::function_7c10ea82c1e305b8("right_forearm_armor", "on");
  }
}

function function_191928f14890135c(var_2e84750d1412f055) {
  var_4f9a228a41e67205 = ["head_armor", "chest_armor", "left_shoulder_armor", "right_shoulder_armor", "left_forearm_armor", "right_forearm_armor"];

  foreach(var_d0c463afc32fb294 in var_4f9a228a41e67205) {
    if(self getscriptablehaspart(var_d0c463afc32fb294) && self getscriptableparthasstate(var_d0c463afc32fb294, "destroyed") && self getscriptablepartstate(var_d0c463afc32fb294) == "on") {
      self setscriptablepartstate(var_d0c463afc32fb294, "destroyed");

      if(var_2e84750d1412f055) {
        self.var_ee4496185273b139[var_d0c463afc32fb294] = "destroyed";
      }
    }
  }
}

function private on_metabone_destroyed(params) {
  metabone::set_metabone_state(params.metabone_name, "destroyed");
  utility::function_32b24db3127bff40(params.metabone_name, "destroyed");

  if(params.metabone_name == "head_armor") {
    metabone::function_169ab69956ed127("head_armor", 1);
    utility::function_7c10ea82c1e305b8("base", "base_on");
  }

  namespace_8dea5789722e5a9a::function_78cd6de62f87cb3a();
}