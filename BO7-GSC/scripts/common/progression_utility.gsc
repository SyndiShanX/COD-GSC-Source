/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\progression_utility.gsc
**************************************************/

#namespace progression_utility;

function getranktablebundle() {
  assert(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.ranktable), "<dev string:x24>");
  ranktablebundle = getscriptbundle(level.gamemodebundle.ranktable);
  assert(isDefined(ranktablebundle), "<dev string:x4d>");
  return ranktablebundle;
}

function getrankbundle(rankbundlename) {
  rankbundle = getscriptbundle(rankbundlename);
  assert(isDefined(rankbundle), "<dev string:x64>");
  return rankbundle;
}

function getrankinfostruct(rankid) {
  ranktablebundle = getranktablebundle();
  assert(length(ranktablebundle.ranklist) > rankid);
  return getrankbundle(ranktablebundle.ranklist[rankid].rank);
}

function function_17f2711b0e810836(rankid) {
  return getrankinfostruct(rankid).ingamerankname;
}

function getrankinfoicon(rankid, prestigeid) {
  ranktablebundle = getranktablebundle();

  if(isDefined(ranktablebundle.prestigeiconlist) && length(ranktablebundle.prestigeiconlist) > prestigeid) {
    return ranktablebundle.prestigeiconlist[prestigeid];
  }

  return getrankinfostruct(rankid).icon;
}

function getrankinfolevel(rankid) {
  return getrankinfostruct(rankid).ingamerank;
}

function getrankinfominxp(rankid) {
  return level.ranktable[rankid].minxp;
}

function getrankinfoxpamt(rankid) {
  return level.ranktable[rankid].xptonext;
}

function getrankinfomaxxp(rankid) {
  return level.ranktable[rankid].maxxp;
}

function getrank() {
  rankxp = self.pers["rankxp"];
  rankid = self.pers["rank"];

  if(rankxp < getrankinfomaxxp(rankid)) {
    return rankid;
  }

  return getrankforxp(rankxp);
}

function getrankforxp(xpval) {
  if(xpval >= getrankinfominxp(level.maxrank)) {
    return level.maxrank;
  }

  low = 0;
  high = level.maxrank - 1;

  do {
    mid = low + high >> 1;
    rank = level.ranktable[mid];

    if(rank.maxxp <= xpval) {
      low = mid + 1;
      continue;
    }

    if(rank.minxp > xpval) {
      high = mid - 1;
      continue;
    }

    return mid;
  }
  while(low <= high);
}

function getweaponranktablebundle() {
  assert(isDefined(level.gamemodebundle) && isDefined(level.gamemodebundle.weaponranktable), "<dev string:x7a>");
  weaponranktablebundle = getscriptbundle(level.gamemodebundle.weaponranktable);
  assert(isDefined(weaponranktablebundle), "<dev string:xa9>");
  return weaponranktablebundle;
}

function function_7bde1faea3e37e6() {
  assert(isDefined(level.gamemodebundle));

  if(!isDefined(level.gamemodebundle.var_d7d85d1113d7d3d2)) {
    return;
  }

  var_8dfdaabeb8f5f04a = getscriptbundle(level.gamemodebundle.var_d7d85d1113d7d3d2);
  return var_8dfdaabeb8f5f04a;
}

function function_7602a04bc7c08c34(rankbundlename) {
  weaponrankbundle = getscriptbundle(rankbundlename);
  assert(isDefined(weaponrankbundle), "<dev string:xca>");
  return weaponrankbundle;
}

function getweaponranktableentry(rankid) {
  ranktablebundle = getweaponranktablebundle();
  assert(length(ranktablebundle.weaponranklist) > rankid);
  return getrankbundle(ranktablebundle.weaponranklist[rankid].rank);
}