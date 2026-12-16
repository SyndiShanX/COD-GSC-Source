/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f100efac3c1624b.gsc
**********************************************/

#using script_2ac9beb1e2a3768f;

#namespace namespace_6d6917dc2e79e5f3;

function autoexec function_e68d5d41d89cdefa() {
  assert(!isstruct(level.snd), "<dev string:x24>");
  snd::init();
  level.snd.fnplaysoundonmovingent = &playsoundonmovingent;
}