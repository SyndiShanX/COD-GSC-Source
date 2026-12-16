/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c7725892f4b1d1a.gsc
**********************************************/

#using scripts\mp\killstreaks\gunship.gsc;
#using scripts\killstreaks\killstreak_shared;

#namespace namespace_6e9a5e61eb83d488;

function private autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"gunship", &gunship::init);
}