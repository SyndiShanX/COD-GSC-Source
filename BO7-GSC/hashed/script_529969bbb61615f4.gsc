/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_529969bbb61615f4.gsc
**********************************************/

#using script_353e34c229ca1589;
#using scripts\common\utility;
#using scripts\mp\playerstats;

#namespace namespace_f3fc550be83d2554;

function init() {
  utility::registersharedfunc(#"player", #"hash_d89fce013242f931", &initplayer);

  if(!level.var_cc0c7bf608489ed8) {
    return;
  }

  level.zmPlayerStats = playerstats::function_3d300f501f20e5aa();
}

function initplayer() {
  if(!level.var_cc0c7bf608489ed8) {
    return;
  }

  if(isDefined(self.pers["zmplayerstats"])) {
    self.zmPlayerStats = self.pers["zmplayerstats"];
  } else {
    self.zmPlayerStats = playerstats::function_66626e35d76bc952();
  }

  if(!game_utility_mp::runleanthreadmode()) {
    thread playerstats::bufferedstatwritethink("zm");
  }
}