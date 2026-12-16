/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17f2daa2cc8609eb.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\perks\perks;
#using scripts\mp\playerhealth;

#namespace specialty_reduce_regen_delay_on_kill;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_17ca4be6f69e8939);
}

function function_17ca4be6f69e8939(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reduce_regen_delay_on_kill", &setreduceregendelayonkill, undefined, [], &function_1a9175568eeb35cc);
  }
}

function function_1a9175568eeb35cc() {
  utility::registersharedfunc(#"specialty_reduce_regen_delay_on_kill", #"hash_476f143ee84af97a", &regendelayreduce_onkill);
}

function setreduceregendelayonkill() {
  self.var_86f80b7f1c5ff36e = self.var_9842326056fd7207.var_4a220aeb9875587 ?? 1;
  perks::function_70e4256c5fb41ada("specialty_reduce_regen_delay_on_kill");

  if(self.lastgunkilltime == gettime()) {
    regendelayreduce_onkill();
  }
}

function regendelayreduce_onkill() {
  var_f58b83e445f53d6f = utility::function_2a082dafe6f4bd5b();
  var_1d452ec98e0801d4 = self isnightvisionon();
  var_c6a607bf90f35dc8 = var_f58b83e445f53d6f && var_1d452ec98e0801d4;
  fx = var_c6a607bf90f35dc8 ? utility::getfx("super_sprint_refresh_night") : utility::getfx("super_sprint_refresh");
  playfxontagforclients(fx, self, "tag_eye", self);

  if(self.health < 100) {
    if(isDefined(self.var_773b81cf576594e5["specialty_reduce_regen_delay_on_kill"])) {
      if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right" && !perks::function_387a7a1ee90cd5bd("specialty_combat_medic")) {
        perks::function_ef056eae4d523635(self.var_773b81cf576594e5["specialty_reduce_regen_delay_on_kill"], 1);
      } else if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"center") {
        perks::activateperk(self.var_773b81cf576594e5["specialty_reduce_regen_delay_on_kill"]);
      }
    }
  }

  thread regendelayreduce_delayedregen();
}

function regendelayreduce_delayedregen() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self notify(#"regenDelayReduce_delayedRegen");
  self endon(#"regenDelayReduce_delayedRegen");
  self notify(#"hash_c4700f9ace6b3e19");

  if(isbrgamemode()) {
    playerhealth::forcehealthregen(self, 1, 1);
    return;
  }

  playerhealth::function_fd91e6d94cab77e7("regenDelayReduce_delayedRegen", self.var_86f80b7f1c5ff36e, 140);
}