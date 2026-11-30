/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_1f500d6969ae4d07.gsc
***********************************************/

#using script_35ae72be7b4fec10;
#using scripts\core_common\callbacks_shared;
#using scripts\core_common\system_shared;

#namespace hms_debug;

function private autoexec __init__system__() {
  system::register(#"hms_debug", undefined, &init_postload, undefined, undefined);
}

function private init_postload() {}