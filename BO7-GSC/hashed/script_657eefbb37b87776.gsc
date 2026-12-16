/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_657eefbb37b87776.gsc
**********************************************/

#using script_4ab410c0ed8f2f8c;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_f51190b0653a819;

function private autoexec __init__system__() {
  system::register(#"hash_73ce65990cf23700", #"hash_c3245cd78b7d3b1d", &function_71e5d4509ff7aca2, undefined);
}

function private function_71e5d4509ff7aca2() {
  if(!namespace_6987d5d0d8fb28af::function_c7f8a419b17924ab()) {
    return;
  }

  callback::add(#"player_used_item", &function_34da42d1c47d3917);
  level.var_c4d57d774e5f2d68 = 1;
}

function private function_34da42d1c47d3917(sparams) {
  assert(isPlayer(self));
  player = self;
  var_aed4d8ff7c73a952 = utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_22b5f58bf4e534e7", player);

  switch (var_aed4d8ff7c73a952) {
    case #"hash_7f337d7cd38f40df":
      if(isstring(sparams.item.type) && issubstr(sparams.item.type, "killstreak") || isweapon(sparams.item.weaponobj) && weapon::iskillstreakweapon(sparams.item.weaponobj)) {
        utility::callsharedfunc(#"hash_4f93ce53dc44f659", #"hash_ac975ab816f57494", player, #"hash_7f337d7cd38f40df");
      }

      break;
  }
}