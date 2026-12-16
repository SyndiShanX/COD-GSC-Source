/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\shared\variant_asm.gsc
**********************************************/

#using scripts\asm\asm;

#namespace variant_asm;

function function_84cb8a08b7472273(var_6acc7b81b5df3dd9, var_1616407d0365b9a0, var_a1f21847fad2a984) {
  if(!isDefined(level.var_f03703868f9e8a4d)) {
    level.var_f03703868f9e8a4d = [];
  }

  if(!isDefined(level.var_590ffc0702557b68)) {
    level.var_590ffc0702557b68 = [];
  }

  if(!isDefined(level.var_fde59724e8bc977e)) {
    level.var_fde59724e8bc977e = [];
  }

  if(!isDefined(level.var_f03703868f9e8a4d[self.animsetname])) {
    level.var_f03703868f9e8a4d[self.animsetname] = [];
  }

  if(!isDefined(level.var_590ffc0702557b68[self.animsetname])) {
    level.var_590ffc0702557b68[self.animsetname] = [];
  }

  assert(!isDefined(level.var_f03703868f9e8a4d[self.animsetname][var_6acc7b81b5df3dd9]), "<dev string:x24>" + self.animsetname + "<dev string:x36>" + var_6acc7b81b5df3dd9 + "<dev string:x44>");
  level.var_f03703868f9e8a4d[self.animsetname][var_6acc7b81b5df3dd9] = [];
  level.var_590ffc0702557b68[self.animsetname][var_6acc7b81b5df3dd9] = var_1616407d0365b9a0;
  level.var_fde59724e8bc977e[self.animsetname][var_6acc7b81b5df3dd9] = var_a1f21847fad2a984;
}

function function_6ffb0fbe59bdcb82(var_6acc7b81b5df3dd9, var_b3cd70a4a22de3b1, var_4c8642135a7c6289) {
  assert(isDefined(level.var_f03703868f9e8a4d[self.animsetname]));

  if(!isDefined(level.var_f03703868f9e8a4d[self.animsetname][var_6acc7b81b5df3dd9])) {
    level.var_f03703868f9e8a4d[self.animsetname][var_6acc7b81b5df3dd9] = [];
  }

  index = level.var_f03703868f9e8a4d[self.animsetname][var_6acc7b81b5df3dd9].size;
  var_b3cd70a4a22de3b1.var_4c8642135a7c6289 = var_4c8642135a7c6289;
  level.var_f03703868f9e8a4d[self.animsetname][var_6acc7b81b5df3dd9][index] = var_b3cd70a4a22de3b1;
}

function function_1f4998dd94d74b28(var_6acc7b81b5df3dd9) {
  self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9] = [];
}

function function_1e9b4a2fe400d128(var_6acc7b81b5df3dd9) {
  function_1f4998dd94d74b28(var_6acc7b81b5df3dd9);
  self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"] = "";
  animset = self.animsetname;

  if(!(isDefined(level.var_f03703868f9e8a4d[self.animsetname]) && isDefined(level.var_f03703868f9e8a4d[self.animsetname]))) {
    animset = self findoverridearchetype("default");
  }

  assert(isDefined(level.var_f03703868f9e8a4d[animset][var_6acc7b81b5df3dd9]));
  assert(isDefined(level.var_590ffc0702557b68[animset][var_6acc7b81b5df3dd9]));

  foreach(variant_type in level.var_f03703868f9e8a4d[animset][var_6acc7b81b5df3dd9]) {
    alias = [[level.var_590ffc0702557b68[animset][var_6acc7b81b5df3dd9]]](variant_type);

    if(isDefined(alias)) {
      self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"] = alias;

      if(isDefined(variant_type.var_4c8642135a7c6289)) {
        variant_index = randomint(variant_type.var_4c8642135a7c6289);
        self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["variant_index"] = variant_index;
        self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"] = self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"] + "_v" + (variant_index < 10 ? "0" : "") + string(variant_index);
      }

      if(isDefined(level.var_fde59724e8bc977e[animset][var_6acc7b81b5df3dd9])) {
        self[[level.var_fde59724e8bc977e[animset][var_6acc7b81b5df3dd9]]](self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"]);
      }

      return self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"];
    }
  }

  assertmsg("<dev string:x58>" + var_6acc7b81b5df3dd9);
  return "failed_anim_variant";
}

function function_e1be2607c10431a8(asmname, statename, params) {
  var_6acc7b81b5df3dd9 = params;

  if(!isDefined(self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"])) {
    function_1e9b4a2fe400d128(var_6acc7b81b5df3dd9);
  }

  return asm::asm_lookupanimfromalias(statename, self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"]);
}

function function_fc41ef48ceb7504(asmname, statename, params) {
  var_6acc7b81b5df3dd9 = params;
  assert(isDefined(self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["<dev string:x9f>"]));
  return asm::asm_lookupanimfromalias(statename, self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"]);
}

function function_17a1e2617269a304(asmname, statename, params) {
  var_6acc7b81b5df3dd9 = params;

  if(!isDefined(self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"])) {
    return asm::asm_chooseanim(asmname, statename, undefined);
  }

  return asm::asm_lookupanimfromalias(statename, self.var_220d1e77e1ea21ee[var_6acc7b81b5df3dd9]["alias"]);
}