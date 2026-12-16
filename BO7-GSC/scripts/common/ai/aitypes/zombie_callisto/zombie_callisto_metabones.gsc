/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_metabones.gsc
***********************************************************************************/

#using script_33fa4c207bbcdc40;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_zombeehive.gsc;
#using scripts\asm\asm;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_callisto_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_callisto";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "destroyed");
    metabone::set_metabone_state(metabone_name, "destroyed");
    metabone::function_169ab69956ed127(metabone_name, 1);
    metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);
    metabone = metabones_def.var_2972332beaa5b174[metabone_name];
    tag = metabone.tags[0];
    assert(isDefined(tag.tagname));

    if(!self.var_ea0339471f98d3c7) {
      namespace_1b5e7367b79b210d::function_ea194d5faa21f3be(tag.tagname);
    }

    namespace_670e19bcbd034d70::function_f6c84cfcf2964ef0();
    thread function_d7d887012473c38();

    if(self getaiblackboarddynamic("in_special_pain_window")) {
      end_time = self getaiblackboarddynamic("special_pain_end_time");

      if(isDefined(end_time)) {
        self function_786bb6aa1b76c7ee("special_pain_end_time", end_time + utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5e11ddc6b7936666));
      }

      loop_time = self getaiblackboarddynamic("special_pain_duration");
      self function_786bb6aa1b76c7ee("special_pain_duration", loop_time + int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5e11ddc6b7936666)));
    } else {
      asm::function_7256f5ba459c840b("special_pain_in");
      self function_786bb6aa1b76c7ee("special_pain_duration", int(utility::function_4b74c15943231980(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_22a1914b2d0450b9)));
    }

    return;
  }

  assertmsg("<dev string:x24>" + metabone_name);
}

function private function_d7d887012473c38() {
  self notify(#"hash_ec867109fa366d9c");
  self endon(#"hash_ec867109fa366d9c");
  self endon(#"death");
  self waittill(#"start_enrage");
  zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "callisto_enrage", 30);
  wait 10;

  if(isDefined(self)) {
    zombie_utils::function_a8ce00e0448cb6f0(undefined, "callisto_enrage", 30);
  }
}