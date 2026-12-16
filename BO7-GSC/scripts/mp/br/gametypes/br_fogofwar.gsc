/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_fogofwar.gsc
***************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\fogofwar.gsc;
#using scripts\common\utility;

#namespace br_fogofwar;

function init() {
  utility::registersharedfunc(#"hash_a0522d1ad778a788", #"isplayeringulag", &br_public::isplayeringulag);
  utility::registersharedfunc(#"hash_a0522d1ad778a788", #"hash_cb519eda4cd9c06b", &points::givexpwithtext);
  fogofwar::init();
}