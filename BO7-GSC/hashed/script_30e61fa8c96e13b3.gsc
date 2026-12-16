/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30e61fa8c96e13b3.gsc
**********************************************/

#namespace telemetry_dmz;

function function_3ae64a84c6590538() {
  lpconlevel = #"undefined";

  if(isDefined(level.var_9514298721e96fad) && isDefined(level.var_9514298721e96fad.var_c1f88dc08a4f699b)) {
    var_fcab7b9f89e38ad5 = level.var_9514298721e96fad.var_c1f88dc08a4f699b;

    switch (var_fcab7b9f89e38ad5) {
      case 0:
        lpconlevel = #"hash_c6851a6deebc5413";
        break;
      case 1:
        lpconlevel = #"hash_7d305d057fa7b947";
        break;
      case 2:
        lpconlevel = #"hash_c63664e808c01db2";
        break;
      case 3:
        lpconlevel = #"hash_3c2f470545de38d3";
        break;
      case 4:
        lpconlevel = #"hash_69645756fbedb0a2";
        break;
      case 5:
        lpconlevel = #"hash_b75819a959589344";
        break;
    }
  }

  return lpconlevel;
}