/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5365416a40b7e859.gsc
**********************************************/

#using script_2aa77b5f4dfc2051;
#using script_3c8ea7f78632414c;
#using script_41ad3c6f74f4b8ef;
#using scripts\common\utility;

#namespace br_fogofwar;

function init() {
  utility::registersharedfunc(#"hash_a0522d1ad778a788", #"isplayeringulag", &br_public::isplayeringulag);
  utility::registersharedfunc(#"hash_a0522d1ad778a788", #"hash_cb519eda4cd9c06b", &points::givexpwithtext);
  fogofwar::init();
}