/***************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_hellhound\zombie_hellhound_knockdown.gsc
***************************************************************************/

#using script_3b78d23dad7ec5be;
#using script_7edf952f8921aa6b;

#namespace namespace_cb5e5accb77b91c7;

function function_578cd83f268c0cc3() {
  zombie_utils::function_dfae6a5bd222c586(&on_damaged);
  self.var_fdef03e624fbbbda = self.health * 0.01;
}

function private on_damaged(params) {
  if(isexplosivedamagemod(params.smeansofdeath) && (!isDefined(params.einflictor) || !params.einflictor.prevent_knockdown)) {
    if(params.idamage > self.var_fdef03e624fbbbda) {
      zombie_knockdown::function_6fc167d4a3590991(params.vpoint);
    }
  }

  return params.idamage;
}