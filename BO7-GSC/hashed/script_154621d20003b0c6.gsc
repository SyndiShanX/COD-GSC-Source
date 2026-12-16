/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_154621d20003b0c6.gsc
**********************************************/

#using script_38b3a2dd00d469d7;
#using scripts\mp\gametypes\obj_dogtag;

#namespace namespace_fd1678a9e856701d;

function register() {
  function_34418aaddea36cc3();
  namespace_65703d98c062a7d0::function_773a5696d51dd0f1(#"hash_15df5dedf8c73439", {
    #description: undefined, #title: undefined, #var_d510f1926ab220cf: 1, #defaulttimelimit: level.var_4e147a96a4a5740d.var_924db0d59654bc47 ?? 120, #var_a689daceff70fb12: 25, #callbacks: {
      #end: &end, #begin: &begin
    }
  });
}

function begin(task) {
  level.dogtagsenabled = 1;
  level.dogtagenemyonusecb = &dogtagenemyonusecb;
  level.var_4302726c8b918b9a = &function_19e77df9da6b6d91;
}

function end(task) {
  level.dogtagsenabled = 0;
  function_803d2ef310c9defa();
}

function private function_34418aaddea36cc3() {
  if(isDefined(level.dogtags) && isDefined(level.dogtagdata)) {
    return;
  }

  obj_dogtag::init();
}

function private function_803d2ef310c9defa() {
  if(!isDefined(level.dogtags)) {
    return;
  }

  foreach(dogtag in level.dogtags) {
    thread obj_dogtag::removetag(dogtag, 0);
  }
}

function private function_19e77df9da6b6d91(deathdata) {
  if(!isPlayer(deathdata.victim) || !isPlayer(deathdata.attacker)) {
    return 0;
  }

  return deathdata.victim obj_dogtag::shouldspawntags(deathdata.attacker);
}

function dogtagenemyonusecb(player) {
  if(!isPlayer(player) || !player.team) {
    return;
  }

  task = level.var_1304fc1c8fb51e7b.active;

  if(task.var_3c364bd0237b3818 != #"hash_15df5dedf8c73439") {
    return;
  }

  player namespace_65703d98c062a7d0::function_3e454447aae37e67(player.team, 1);
}