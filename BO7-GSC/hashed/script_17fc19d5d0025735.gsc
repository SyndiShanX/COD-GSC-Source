/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17fc19d5d0025735.gsc
**********************************************/

#using script_1b91c3e99f9bf48e;
#using script_354b475c1c263fa8;
#using script_7efe9f45ab649cd4;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace namespace_7f1150602a466ef7;

function main() {
  namespace_430714b231dd708d::main();
  namespace_38770ea9035da3e6::main();
  namespace_74cabe7c0b53fcc::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_sur_115");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
}