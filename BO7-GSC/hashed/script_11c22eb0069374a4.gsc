/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11c22eb0069374a4.gsc
**********************************************/

#using script_2ad7dff7e51218da;
#using script_6995a3eb7d571a9f;
#using scripts\common\killstreaks\killstreak_shared;

#namespace juggernaut_instant;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("juggernaut_instant"), &function_623bfd08e359875a);
}

function function_623bfd08e359875a() {
  killstreaks::registerkillstreak("juggernaut_instant", &function_ed3a4a8ef7047b8f);
}

function function_ed3a4a8ef7047b8f(streakinfo) {
  juggernaut::tryusejuggernautfromstruct(streakinfo, 1);
}