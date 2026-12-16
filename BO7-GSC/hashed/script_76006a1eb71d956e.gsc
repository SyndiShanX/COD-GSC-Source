/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76006a1eb71d956e.gsc
**********************************************/

#namespace killstreak;

function function_85b2d8e857ab4898(streakname) {
  globals = level.streakglobals;

  if(level.gamemodebundle.var_ac98e7cc4b10cb11) {
    var_66e735c0c54390df = self.pers[#"hash_5358b5a919fe00a6"][streakname];

    if(var_66e735c0c54390df) {
      bundle = globals.var_91bdb7de5b47da10[var_66e735c0c54390df];
    }
  }

  if(!isDefined(bundle)) {
    bundle = globals.streakbundles[streakname];
  }

  if(!isDefined(bundle) && isDefined(streakname)) {
    iprintln("<dev string:x24>" + streakname + "<dev string:x41>");
  }

  return bundle;
}