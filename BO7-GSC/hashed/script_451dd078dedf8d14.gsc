/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_451dd078dedf8d14.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;
#using scripts\mp\playerhealth;

#namespace specialty_reduce_regen_delay_on_objective;

function autoexec preinit() {
  callback::add(#"register_perk", &function_ce1e2f9ce2d79701);
  callback::add(#"hash_3c955b1e6fcd76eb", &function_66e3da5d24a1fcd5);
  callback::add(#"hash_45277be78cb54c51", &function_20ab0332234bd341);
}

function function_ce1e2f9ce2d79701(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reduce_regen_delay_on_objective", &setreduceregendelayonobjective, &unsetreduceregendelayonobjective, []);
  }

  damage::function_e91c31c1d200656d(&function_4f290d95ecc48fe5);
}

function setreduceregendelayonobjective() {
  perks::function_70e4256c5fb41ada("specialty_reduce_regen_delay_on_objective");
  self.var_8bef479521df7de = self.var_9842326056fd7207.var_8bef479521df7de ?? getdvarfloat(@ "hash_396fbb6db81e3ff6", 1);
  self.var_73164b66e87bec80 = self.var_9842326056fd7207.var_73164b66e87bec80 ?? 0.5;
  self.var_8238f0b84bcdf85 = self.var_9842326056fd7207.var_8238f0b84bcdf85;
  self.var_947440e6e2ce47a0 = self.var_9842326056fd7207.var_947440e6e2ce47a0 ?? 1;
  updatereduceregendelayonobjective();
  thread monitorreduceregendelayonobjective();
}

function unsetreduceregendelayonobjective() {
  self notify(#"unsetreduceregendelayonobjective");
  updatereduceregendelayonobjective(1);
  perks::function_ef056eae4d523635("specialty_combat_medic", 0);
}

function monitorreduceregendelayonobjective() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"unsetreduceregendelayonobjective");

  while(true) {
    wait self.var_73164b66e87bec80;
    updatereduceregendelayonobjective();
  }
}

function updatereduceregendelayonobjective(forceoff) {
  carryinggameobject = isDefined(self.carryobject);
  touchinggameobject = self.touchinggameobjects.size > 0;
  usinggameobject = self.usinggameobjects.size > 0 || self.usinggameobject;
  var_fb8cc8065a72ee7f = level.flagcarrier == self;
  reduceregendelay = carryinggameobject || touchinggameobject || usinggameobject || var_fb8cc8065a72ee7f;
  atfullhealth = self.health / self.maxhealth >= 1;

  if(reduceregendelay && !atfullhealth && !forceoff) {
    if(!self.var_d75a4a100db13ec5) {
      if(self.var_5244874f5ae962e0) {
        var_f58b83e445f53d6f = utility::function_2a082dafe6f4bd5b();
        var_1d452ec98e0801d4 = self isnightvisionon();
        var_c6a607bf90f35dc8 = var_f58b83e445f53d6f && var_1d452ec98e0801d4;
        fx = var_c6a607bf90f35dc8 ? utility::getfx("super_sprint_refresh_night") : utility::getfx("super_sprint_refresh");
        playfxontagforclients(fx, self, "tag_eye", self);
      }

      self.var_d75a4a100db13ec5 = 1;
      self notify(#"hash_ef7f109740445b24");
      self notify(#"hash_c4700f9ace6b3e19");
      playerhealth::function_fd91e6d94cab77e7(#"specialty_reduce_regen_delay_on_objective", self.var_8bef479521df7de);
      self.var_e6a8138052022574 = self.var_947440e6e2ce47a0;

      if(isDefined(self.var_773b81cf576594e5["specialty_reduce_regen_delay_on_objective"])) {
        if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
          perks::function_ef056eae4d523635(self.var_773b81cf576594e5["specialty_reduce_regen_delay_on_objective"], 1);
        } else if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"center") {
          perks::activateperk(self.var_773b81cf576594e5["specialty_reduce_regen_delay_on_objective"]);
        }
      }
    }

    return;
  }

  if(self.var_d75a4a100db13ec5) {
    self.var_d75a4a100db13ec5 = 0;
    playerhealth::function_b1fb4d148779580e(#"specialty_reduce_regen_delay_on_objective");
    self.var_e6a8138052022574 = 1;
  }
}

function function_66e3da5d24a1fcd5(params) {
  params.player.usinggameobject = 1;
}

function function_20ab0332234bd341(params) {
  params.player.usinggameobject = 0;
}

function function_4f290d95ecc48fe5(hittype, params) {
  if(hittype != "standard") {
    return;
  }

  if(params.victim.var_d75a4a100db13ec5) {
    return params.victim.var_8238f0b84bcdf85;
  }
}