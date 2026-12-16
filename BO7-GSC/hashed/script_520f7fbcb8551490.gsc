/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_520f7fbcb8551490.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_7543f4bfd12711ac;

function autoexec function_481d5118d4e4f5ec() {
  utility::registersharedfunc(#"zombie", #"hash_c726695b2536f1a", &function_bcfcf87237e24ae1);
}

function function_bcfcf87237e24ae1(var_449ba344aff6c119) {
  if(level.var_9bcd22d6c999aec3) {
    return;
  }

  assert(isDefined(var_449ba344aff6c119), "<dev string:x24>");

  if(!isDefined(var_449ba344aff6c119)) {
    return;
  }

  if(isDefined(var_449ba344aff6c119)) {
    roundnumber = var_449ba344aff6c119;
  }

  if(!isDefined(self.var_d6894f01a36b4ff3.var_3da28da78ef10740)) {
    return;
  }

  scriptbundle_name = self.var_d6894f01a36b4ff3.var_3da28da78ef10740;

  if(!isDefined(level.var_13f7808e79c01d7a)) {
    level.var_13f7808e79c01d7a = [];
  }

  if(!isDefined(level.var_13f7808e79c01d7a[scriptbundle_name])) {
    var_4baeff549a33df1c = getscriptbundle("emergencespawningscalinground:" + scriptbundle_name);

    if(!isDefined(var_4baeff549a33df1c)) {
      assert("<dev string:x6d>" + (self.subclass ?? "<dev string:xae>"));
      return;
    }

    level.var_13f7808e79c01d7a[scriptbundle_name] = var_4baeff549a33df1c;
  } else {
    var_4baeff549a33df1c = level.var_13f7808e79c01d7a[scriptbundle_name];
  }

  assert(isDefined(var_4baeff549a33df1c));
  var_6a07eec097405176 = self.var_d6894f01a36b4ff3.var_d7922471e61ba16 || self.var_d6894f01a36b4ff3.var_8d07b1181350233d;
  var_6ce8ec231a713907 = istrue(self.var_d6894f01a36b4ff3.var_d7922471e61ba16);

  if(var_6a07eec097405176) {
    var_c48c0b5d1126a9a = function_3347ff432e5ea974(var_4baeff549a33df1c.var_f7f4e44551bc63d1, roundnumber);

    if(var_c48c0b5d1126a9a != -1) {
      self._blackboard.var_5d7a0203e35cff2f = utility::function_4b74c15943231980(var_c48c0b5d1126a9a);
    }
  }

  if(var_6ce8ec231a713907) {
    var_986558bacc5e964d = function_cc096ae2430d67dd(var_4baeff549a33df1c.var_59154c43212f6e33, roundnumber);

    if(var_986558bacc5e964d != -1) {
      self.var_5383a40cc937dbd1 = getdvarfloat(@ "hash_dbba9a86b67e3e41", var_986558bacc5e964d);
    }
  }
}

function private function_3347ff432e5ea974(var_3292f2fc8f8bc4bf, round_num) {
  if(var_3292f2fc8f8bc4bf.size > 0) {
    var_78a63f139cf07707 = undefined;

    for(i = var_3292f2fc8f8bc4bf.size - 1; i >= 0; i--) {
      if(var_3292f2fc8f8bc4bf[i].startround >= var_78a63f139cf07707) {
        assert("<dev string:xaf>" + (self.subclass ?? "<dev string:xae>"));
        return -1;
      }

      if(round_num >= var_3292f2fc8f8bc4bf[i].startround) {
        return var_3292f2fc8f8bc4bf[i].var_aa99c9f15fe4087c;
      }

      var_78a63f139cf07707 = var_3292f2fc8f8bc4bf[i].startround;
    }
  }

  assert("<dev string:x12b>" + round_num + "<dev string:x1a8>" + (self.subclass ?? "<dev string:xae>"));
  return -1;
}

function private function_cc096ae2430d67dd(var_524a79762d8386fc, round_num) {
  if(var_524a79762d8386fc.size > 0) {
    var_78a63f139cf07707 = undefined;

    for(i = var_524a79762d8386fc.size - 1; i >= 0; i--) {
      if(var_524a79762d8386fc[i].startround >= var_78a63f139cf07707) {
        assert("<dev string:x1c2>" + (self.subclass ?? "<dev string:xae>"));
        return -1;
      }

      if(round_num >= var_524a79762d8386fc[i].startround) {
        return var_524a79762d8386fc[i].var_5383a40cc937dbd1;
      }

      var_78a63f139cf07707 = var_524a79762d8386fc[i].startround;
    }
  }

  assert("<dev string:x246>" + round_num + "<dev string:x1a8>" + (self.subclass ?? "<dev string:xae>"));
  return -1;
}