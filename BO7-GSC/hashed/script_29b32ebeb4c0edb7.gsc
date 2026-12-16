/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29b32ebeb4c0edb7.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_433061faaf51f7e0;

function private autoexec __init__system__() {
  system::register(#"hash_821d8786c8714067", #"common_item", &init, undefined);
}

function init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  common_item::function_4b30c091d3b04a25("gulag_token");
  common_item::function_84174b793b5fe9a7("gulag_token", #"use", &function_4386b0fbc37c44c2);
  common_item::function_84174b793b5fe9a7("gulag_token", #"hash_9e49dfaa7c147654", &function_4e88e10e7a03e87e);
  common_item::function_84174b793b5fe9a7("gulag_token", #"hash_3b20384273982dc8", &function_40888a5fae129832);
  common_item::function_84174b793b5fe9a7("gulag_token", #"hash_3a8f206ff8490fd2", &function_38cabd015a870970);
  utility::registersharedfunc(#"game", #"gulagtokendisabled", &function_930089fa4b1ddf76);
  level.commonitem.var_1a2dcc64a08f0324 = getdvarint(@ "scr_br_gulag_token", 1);
  level.commonitem.var_7dc8a97db7af6e3 = getdvarint(@ "hash_2df02ec7e7efe5c9", 1);
  level callback::add(#"hash_a20e721cf931b9d0", &function_533c1312826918cc);
}

function function_4386b0fbc37c44c2(itembundle, item, autouse, var_981c264073bf1154) {
  function_f6d2dff183e0c81a(0);
  return item.count - 1;
}

function function_4e88e10e7a03e87e(itembundle, item, autouse, allowswap) {
  return !function_322bfd131afa413e();
}

function function_40888a5fae129832(params) {
  if(function_322bfd131afa413e()) {
    name = common_item_database::function_ca9ca606e66b5911("brloot_gulag_token");
    return {
      #count: 1, #name: name
    };
  }
}

function function_38cabd015a870970(params) {
  var_8fb8e1fb220cca48 = function_40888a5fae129832(params);

  if(isDefined(var_8fb8e1fb220cca48)) {
    function_10b12e3b4eaa98df();
  }

  return var_8fb8e1fb220cca48;
}

function function_322bfd131afa413e() {
  return istrue(self.var_70c1f4b75530023f);
}

function function_f6d2dff183e0c81a(skipsplash) {
  if(!function_322bfd131afa413e()) {
    self.var_70c1f4b75530023f = 1;
    br_public::function_99e432af35c80c99(1);

    if(!skipsplash) {
      thread hud_message::showsplash("br_gulag_token_pickup");
    }
  }
}

function function_10b12e3b4eaa98df() {
  if(function_322bfd131afa413e()) {
    self.var_70c1f4b75530023f = 0;
    br_public::sethasrespawntokenextrainfo(0);
  }
}

function function_930089fa4b1ddf76() {
  tokendisabled = !level.commonitem.var_1a2dcc64a08f0324;
  var_4ff98f023e3625a2 = level.commonitem.var_7dc8a97db7af6e3 && isDefined(level.gulag) && level.gulag.shutdown;
  return tokendisabled || var_4ff98f023e3625a2;
}

function function_533c1312826918cc(params) {
  return function_930089fa4b1ddf76() && params.itemkey == "brloot_gulag_token";
}