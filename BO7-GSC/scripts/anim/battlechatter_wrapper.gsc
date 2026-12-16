/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\anim\battlechatter_wrapper.gsc
**************************************************/

#using scripts\anim\battlechatter;

#namespace battlechatter_wrapper;

function evaluatemoveevent(var_2769a5c28e39fdc7) {}

function evaluatereloadevent() {}

function function_47ce4c7d8b61f346(enemytype, enemy) {
  battlechatter::executeevent("spotted", [enemytype, enemy]);
}

function evaluateattackevent(type) {
  battlechatter::executeevent("attack", type);
}