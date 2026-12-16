/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_gametype.gsc
*****************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\mp\test_mp_gametype_arena;
#using scripts\autotests\mp\test_mp_gametype_dom;
#using scripts\autotests\mp\test_mp_gametype_flags_of_war;
#using scripts\autotests\mp\test_mp_gametype_koth;
#using scripts\autotests\mp\test_mp_gametype_push_zone;
#using scripts\autotests\mp\test_mp_gametype_sd;
#using scripts\autotests\mp\test_mp_gametype_war;

#namespace test_mp_gametype;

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
    case #"hash_3c73ee732772c519":
      return namespace_181a7cf2896f01fa::function_f8cc620ed9fd5ad();
    case #"hash_6efb0f59a62300fb":
      return namespace_85294befd16b5678::function_f8cc620ed9fd5ad();
    case #"hash_d62e8de2ff636388":
      return namespace_1f88ab8cb74fb68d::function_f8cc620ed9fd5ad();
    case #"hash_fa50b0f6bd82e972":
      return namespace_f7022e10cedf088d::function_f8cc620ed9fd5ad();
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
    case #"hash_3c73ee732772c519":
      return namespace_181a7cf2896f01fa::function_d24114f722b07f2d();
    case #"hash_6efb0f59a62300fb":
      return namespace_85294befd16b5678::function_d24114f722b07f2d();
    case #"hash_d62e8de2ff636388":
      return namespace_1f88ab8cb74fb68d::function_d24114f722b07f2d();
    case #"hash_fa50b0f6bd82e972":
      return namespace_f7022e10cedf088d::function_d24114f722b07f2d();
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
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test gunfight", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 75);
      autotests::function_6bea76bb2060a98a("Test gunfight");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_f4a9126c03d3385b":
      autotests::function_4ddb63d6ba60493b("Test domination");
      var_e0643153a905428 = namespace_7a2a8ff6808924d6::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test domination", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 78);
      autotests::function_6bea76bb2060a98a("Test domination");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_3c73ee732772c519":
      autotests::function_4ddb63d6ba60493b("Test flags of war");
      var_e0643153a905428 = namespace_181a7cf2896f01fa::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test flags of war", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 81);
      autotests::function_6bea76bb2060a98a("Test flags of war");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_6efb0f59a62300fb":
      autotests::function_4ddb63d6ba60493b("Test king of the hill");
      var_e0643153a905428 = namespace_85294befd16b5678::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test king of the hill", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 84);
      autotests::function_6bea76bb2060a98a("Test king of the hill");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_d62e8de2ff636388":
      autotests::function_4ddb63d6ba60493b("Test push zone");
      var_e0643153a905428 = namespace_1f88ab8cb74fb68d::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test push zone", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 87);
      autotests::function_6bea76bb2060a98a("Test push zone");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_fa50b0f6bd82e972":
      autotests::function_4ddb63d6ba60493b("Test search and destroy");
      var_e0643153a905428 = namespace_f7022e10cedf088d::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test search and destroy", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 90);
      autotests::function_6bea76bb2060a98a("Test search and destroy");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    case #"hash_7485fa6c474ec865":
      autotests::function_4ddb63d6ba60493b("Test team deathmatch");
      var_e0643153a905428 = namespace_53e0d7f720281f80::function_749fab9fb8e11de7() ?? 0;
      var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test team deathmatch", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_gametype.gsc", 93);
      autotests::function_6bea76bb2060a98a("Test team deathmatch");
      autotests::function_fd908a9139754710(var_e0643153a905428);
      break;
    default:
      return true;
  }

  return false;
}