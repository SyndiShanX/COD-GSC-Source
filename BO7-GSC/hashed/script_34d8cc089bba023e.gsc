/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34d8cc089bba023e.gsc
**********************************************/

#namespace equipment;

function function_3637cad9a44ab42(equipname) {
  globals = level.equipment;

  if(level.var_47dc93bc4166ba18) {
    var_ee34c6cdb3cf5497 = self.pers[#"hash_ddf4800634d16ffd"];

    if(isDefined(var_ee34c6cdb3cf5497)) {
      var_c6e6e5892ffb8f71 = var_ee34c6cdb3cf5497[equipname];

      if(var_c6e6e5892ffb8f71) {
        bundle = globals.protable[var_c6e6e5892ffb8f71].bundle;
      }
    }
  }

  if(!isDefined(bundle)) {
    bundle = globals.table[equipname].bundle;
  }

  if(!isDefined(bundle) && isDefined(equipname)) {
    iprintln("<dev string:x24>" + equipname + "<dev string:x40>");
  }

  return bundle;
}

function function_c080e0b0ab2d9784(bundle) {
  if(!getdvarint(@ "scr_altdetonationenabled", 0) && !function_c78dec2190b10b97(bundle)) {
    return false;
  }

  return true;
}

function function_c78dec2190b10b97(bundle) {
  if(!bundle.var_73c1e67728a7b727) {
    return false;
  }

  if(function_4042d2fbe6237835(#"hash_5f94731cce68431c")) {
    return false;
  }

  if(!getdvarint(@ "hash_8bde38d1046f0599", 1)) {
    return false;
  }

  return true;
}