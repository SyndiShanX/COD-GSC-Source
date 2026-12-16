/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2194ede150fe9fda.gsc
**********************************************/

#using script_60cd1c57e94be8d7;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\teams;

#namespace namespace_430fd3c99367ec9c;

function function_a030bfa4747c95e(icon, player, location) {
  level endon(#"game_ended");

  if(!isDefined(icon)) {
    icon = "sat_ob_objectivemarker_supply_chain";
  }

  if(!self.objidnum) {
    function_c36ddf321e5bdc33(icon, player.team, location + (0, 0, 60));
    self.var_4bc96a98dfe1dc3b = location;
    thread function_ced6b91e2e07a4c();
  }
}

function private function_c36ddf321e5bdc33(icon, teamname, location) {
  level endon(#"game_ended");
  self.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3(icon, 0, 1);
  waitframe();
  objidpoolmanager::update_objective_position(self.objidnum, location);
  objidpoolmanager::objective_set_play_intro(self.objidnum, 1);
  squad = teams::getsquadmates(self.team);

  foreach(player in squad) {
    objective_addclienttomask(self.objidnum, player);
    objective_showtoplayersinmask(self.objidnum);
  }
}

function private function_ced6b91e2e07a4c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(distance2dsquared(self.origin, self.var_4bc96a98dfe1dc3b) > 968753) {
    wait 1;
  }

  function_8d182246694531fb(self);
}

function private function_8d182246694531fb(var_72c785ead1432118) {
  var_72c785ead1432118 namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_72c785ead1432118.objidnum);
}