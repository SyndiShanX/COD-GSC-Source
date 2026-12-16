/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e1ab6f613139ca1.gsc
**********************************************/

#using script_4d06de6580424f59;
#using scripts\mp\gamelogic;
#using scripts\mp\loot;

#namespace namespace_2c72f1b7d9db39af;

function callback_startgametype() {
  gamelogic_mp::callback_startgametype();

  if(!game["isLaunchChunk"]) {
    thread loot_mp::init();
  }

  namespace_f6f513cf19d2a10b::init();
}