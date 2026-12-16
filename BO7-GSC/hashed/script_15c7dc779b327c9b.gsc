/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15c7dc779b327c9b.gsc
**********************************************/

#using script_6639660db85dc7cb;
#using scripts\common\callbacks;

#namespace stealth_music_mp;

function init() {
  callback::add(#"player_spawned", &stealth_music::function_5197bc70e9265f24);
}