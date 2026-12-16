/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_540a3f755c0992c1.gsc
**********************************************/

#using scripts\br\laststand.gsc;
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