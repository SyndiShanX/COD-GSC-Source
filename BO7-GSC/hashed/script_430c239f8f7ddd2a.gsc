/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_430c239f8f7ddd2a.gsc
**********************************************/

#using scripts\autotests\mp\test_mp_gametype_arena.gsc;
#using scripts\autotests\mp\test_mp_gametype_war.gsc;
#using scripts\autotests\mp\test_mp_gametype_dom.gsc;
#using scripts\autotests\autotests;

#namespace namespace_371b1edf4c8a5dd1;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_gametype.gsc", #"GP", &function_749fab9fb8e11de7, &setup, &function_d24114f722b07f2d);
}

function setup() {
  if(!isDefined(level.gametype)) {
    return 0;
  }

  switch (level.gametype) {
    case #"hash_5ff8e011d5b9d1c8":
      return namespace_fcdbf8c36145209d::function_f8cc620ed9fd5ad();
    case #"hash_f4a9126c03d3385b":
      return namespace_7a2a8ff6808924d6::function_f8cc620ed9fd5ad();
    case #"hash_7485fa6c474ec865":
      return namespace_53e0d7f720281f80::function_f8cc620ed9fd5ad();
    default:
      break;
  }

  return 0;
}

function function_d24114f722b07f2d() {
  switch (level.gametype) {
    case #"hash_5ff8e011d5b9d1c8":
      return namespace_fcdbf8c36145209d::function_d24114f722b07f2d();
    case #"hash_f4a9126c03d3385b":
      return namespace_7a2a8ff6808924d6::function_d24114f722b07f2d();
    case #"hash_7485fa6c474ec865":
      return namespace_53e0d7f720281f80::function_d24114f722b07f2d();
    default:
      break;
  }
}

function function_749fab9fb8e11de7() {
  switch (level.gametype) {
    case #"hash_5ff8e011d5b9d1c8":
      autotests::function_4ddb63d6ba60493b("Test gunfight");
      var_e0643153a905428 = namespace_fcdbf8c36145209d::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test gunfight", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 55);
      autotests::function_6bea76bb2060a98a("Test gunfight");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_f4a9126c03d3385b":
      autotests::function_4ddb63d6ba60493b("Test domination");
      var_e0643153a905428 = namespace_7a2a8ff6808924d6::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test domination", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 58);
      autotests::function_6bea76bb2060a98a("Test domination");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_7485fa6c474ec865":
      autotests::function_4ddb63d6ba60493b("Test team deathmatch");
      var_e0643153a905428 = namespace_53e0d7f720281f80::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test team deathmatch", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 61);
      autotests::function_6bea76bb2060a98a("Test team deathmatch");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    default:
      return true;
  }

  return false;
}