/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58e44a80d0f29936.gsc
**********************************************/

#using script_70d399b96f8edd30;
#using scripts\common\killstreaks\killstreak_shared;

#namespace namespace_6e9a5e61eb83d488;

function private autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"gunship", &gunship::init);
}