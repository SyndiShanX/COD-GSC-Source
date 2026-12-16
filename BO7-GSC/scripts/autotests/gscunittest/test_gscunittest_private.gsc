/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\gscunittest\test_gscunittest_private.gsc
**********************************************************************/

#using scripts\autotests\autotests;

#namespace namespace_44321d084ced26bb;

function private dev_internal() {
  return "<dev string:x24>";
}

function private _internal() {
  return "priv";
}

function main() {
  x = _internal();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("dev_internal:", x, "priv", "scripts/autotests/gscunittest/test_gscunittest_private.gsc", 22);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  x = dev_internal();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("<dev string:x28>", x, "<dev string:x24>", "<dev string:x36>", 29);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}