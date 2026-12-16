/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7dfc17b47c17946f.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\asm\shared\mp\utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\maps\mp_sat_homestead_halloween\mp_sat_homestead_halloween;

#namespace namespace_46686fd1b901605b;

function function_52d0d624138e1a34() {
  level endon(#"game_ended");
  var_8f5035af07cc7df3 = utility::getStructArray("vista_spawn_origin", "targetname");
  flags::function_2f3408423ccc9b2e("prematch_done");
  function_5a591aa4b7a6a263();
  var_a5bc77146d0d4dba = ["zombie_base"];

  foreach(var_a15a432f7b6de57e in var_8f5035af07cc7df3) {
    var_572de2f3e2788352 = randomintrange(1, 4);
    var_d4799bd378e4e842 = getrandomnavpoints(var_a15a432f7b6de57e.origin, 200, var_572de2f3e2788352);

    if(var_d4799bd378e4e842.size == var_572de2f3e2788352) {
      level thread function_f028c5bdcb7c20be(var_a5bc77146d0d4dba, var_572de2f3e2788352, var_d4799bd378e4e842, var_a15a432f7b6de57e);
    }
  }
}

function private function_f028c5bdcb7c20be(var_a5bc77146d0d4dba, var_eb3b1804a4e82b81, var_8a8f4e2572ec4470, var_a15a432f7b6de57e) {
  level endon(#"game_ended");

  for(i = 0; i < var_eb3b1804a4e82b81; i++) {
    zombie_type = function_b3988325430ce242(var_a5bc77146d0d4dba[randomint(var_a5bc77146d0d4dba.size)]);
    v_spawn_origin = var_8a8f4e2572ec4470[i];
    var_8b5a2af93eaae75f = (0, randomint(360), 0);
    var_ea616919227739f = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(zombie_type, v_spawn_origin, var_8b5a2af93eaae75f, "neutral");

    if(isagent(var_ea616919227739f)) {
      mp_sat_homestead_halloween::function_2780aabc3a33768(var_ea616919227739f);
      var_ea616919227739f thread utility::animscriptedagent("spawn", "spawn_end", undefined, (0, 0, 0), "spawn_animating");
      var_ea616919227739f.var_f8c5dd66e2ca06ba = 1;
      var_ea616919227739f thread randomMovement(var_a15a432f7b6de57e);
    }

    wait randomfloatrange(0.5, 3);
  }
}

function private function_5a591aa4b7a6a263() {
  level endon(#"game_ended");

  while(!level.var_f334a2aa4deb0aeb) {
    waitframe();
  }
}

function private randomMovement(var_a15a432f7b6de57e) {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_14af94139e0eda3a = spawn("script_model", self.origin);

  while(true) {
    var_bafb603213f78b83 = getrandomnavpoint(var_a15a432f7b6de57e.origin, 400);
    self.var_14af94139e0eda3a.origin = var_bafb603213f78b83;
    self.target_attractor = zombie_attractor_manager::add_attractor(self.var_14af94139e0eda3a, 1, undefined, 0, undefined, &function_e03ed54fc4c9ba41, 0, undefined, 0);
    var_6b8dd77b704151ec = distance2d(self.origin, self.var_14af94139e0eda3a.origin) < 100 ? 2 : randomfloatrange(6, 12);

    if(level.var_82cd6c3319d72df0) {
      var_fdde80e31621618f = trace::sphere_trace(var_bafb603213f78b83, var_bafb603213f78b83, 30);
      trace::draw_trace(var_fdde80e31621618f, undefined, 1, int(20));
    }

    wait var_6b8dd77b704151ec;
    zombie_attractor_manager::remove_attractor(self.target_attractor);
  }
}

function private function_e03ed54fc4c9ba41(attractor, zombie) {
  return attractor == zombie.target_attractor;
}