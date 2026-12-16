/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c7c69eb6ac4b999.gsc
**********************************************/

#namespace squad;

function function_996c0da2e8fc48ea(aiarray) {
  squadid = function_f0047461b4eb2369();

  if(isDefined(squadid)) {
    aijoinsquad(squadid, aiarray);
  }

  return squadid;
}