/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_fogofwar.gsc
************************************************/

#using scripts\mp\fogofwar.gsc;
#using scripts\common\utility;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\utility\points;

#namespace br_fogofwar;

function init() {
  utility::registersharedfunc(#"hash_a0522d1ad778a788", #"isplayeringulag", &br_public::isplayeringulag);
  utility::registersharedfunc(#"hash_a0522d1ad778a788", #"hash_cb519eda4cd9c06b", &points::givexpwithtext);
  fogofwar::init();
}