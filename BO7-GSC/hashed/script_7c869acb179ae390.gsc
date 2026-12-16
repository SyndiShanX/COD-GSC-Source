/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c869acb179ae390.gsc
**********************************************/

#using scripts\mp\flags;
#using scripts\mp\gametypes\ob;

#namespace namespace_40dab90e1936ae7f;

function private function_62d7589bb13ae5c9() {
  if(isdvardefined(@ "hash_2c7bc0555ff25362")) {
    return (getdvarint(@ "hash_2c7bc0555ff25362", 0) != 0);
  }

  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(isDefined(var_bb86f77304f193c4)) {
    return var_bb86f77304f193c4.var_9109845f41fe6aa0.isenabled;
  }

  return 0;
}

function private function_3026db559aef29cc() {
  if(isdvardefined(@ "hash_e7be6eb1919a1ede")) {
    return getdvarint(@ "hash_e7be6eb1919a1ede", 0);
  }

  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  if(isDefined(var_bb86f77304f193c4)) {
    return var_bb86f77304f193c4.var_9109845f41fe6aa0.var_9f489f4ec9998360;
  }

  return 0;
}

function autoexec function_40a5c3d46d5190f5() {
  if(!function_62d7589bb13ae5c9()) {
    return;
  }

  thread function_296258d93807872a();
}

function private function_296258d93807872a() {
  flags::function_2f3408423ccc9b2e("prematch_done");
  var_bdae6c8a8b7a1e0c = function_3026db559aef29cc();
  wait var_bdae6c8a8b7a1e0c;
  var_bb86f77304f193c4 = ob::function_8e85a31e9afefe86();

  foreach(var_9aca2686f3f733c in var_bb86f77304f193c4.var_9109845f41fe6aa0.var_cbf13fe4d276200f) {
    scriptables = getentitylessscriptablearray(var_9aca2686f3f733c.scriptablename, #classname);

    foreach(scriptable in scriptables) {
      scriptable setscriptablepartstate(var_9aca2686f3f733c.partname, var_9aca2686f3f733c.partstatename, 0);
    }
  }
}