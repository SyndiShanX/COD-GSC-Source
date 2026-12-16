/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6d169f277af52907.gsc
**********************************************/

#using scripts\mp\supers;
#using scripts\mp\supers\super_riotshield;

#namespace riot_shield;

function autoexec main() {
  supers_mp::function_adf2820d5daa2e81(getxhash("super_riot_shield"), &riot_shield_init);
}

function riot_shield_init() {
  supers_mp::function_48aaa60b2ce7b8a1("super_riot_shield", undefined, &super_riotshield::function_4013f0059e7227c4, &super_riotshield::function_175e6038df3bc98e, undefined, &super_riotshield::function_1f861534eaef5adc, &super_riotshield::function_6116dcfff97c70f2, undefined);
  super_riotshield::riotshield_init("super_riot_shield", "projectile_rex_me_riotshield");
}