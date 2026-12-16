/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6579aeb3049cb01d.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using scripts\common\utility;

#namespace namespace_9017da8912d774c5;

function function_8618ee5905c91177(varianttag) {
  struct_array = utility::getStructArray(varianttag, "script_noteworthy");

  foreach(struct in struct_array) {
    if(struct.targetname == "power_core") {
      self.var_1b6d9fe7e499bf2f = struct;
      continue;
    }

    if(issubstr(struct.targetname, "vent_")) {
      self.var_2fec9671ff3f4cb9[self.var_2fec9671ff3f4cb9.size] = struct;
    }
  }
}

function function_3e12732acab2906a(var_b862b7ade8aec0ec = undefined, var_cf34d10873711169 = undefined) {
  foreach(var_8f17ba9314228f3f in self.var_2fec9671ff3f4cb9) {
    if(!isDefined(var_8f17ba9314228f3f.var_e9cfd23380f2fdef)) {
      var_8f17ba9314228f3f.var_e9cfd23380f2fdef = namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("script_model", var_8f17ba9314228f3f.origin);
      var_8f17ba9314228f3f.var_e9cfd23380f2fdef setModel(%"ob_cradle_vent");
      var_8f17ba9314228f3f.var_e9cfd23380f2fdef.angles = var_8f17ba9314228f3f.angles;
    }

    var_8f17ba9314228f3f.var_e9cfd23380f2fdef.activity_instance = self;
    var_8f17ba9314228f3f.var_e9cfd23380f2fdef.parent = var_8f17ba9314228f3f;

    if(isDefined(var_b862b7ade8aec0ec)) {
      var_8f17ba9314228f3f.var_e9cfd23380f2fdef setscriptablepartstate(#"vent", var_b862b7ade8aec0ec);
    }

    if(isDefined(var_cf34d10873711169)) {
      [[var_cf34d10873711169]](var_8f17ba9314228f3f.var_e9cfd23380f2fdef, self);
    }
  }
}

function function_ee1bdabad1c1cbd2() {
  foreach(var_8f17ba9314228f3f in self.var_2fec9671ff3f4cb9) {
    if(isDefined(var_8f17ba9314228f3f.var_e9cfd23380f2fdef)) {
      var_8f17ba9314228f3f.var_e9cfd23380f2fdef delete();
      var_8f17ba9314228f3f.var_e9cfd23380f2fdef = undefined;
    }
  }
}

function function_c658b31196b794b() {
  function_ee1bdabad1c1cbd2();
}