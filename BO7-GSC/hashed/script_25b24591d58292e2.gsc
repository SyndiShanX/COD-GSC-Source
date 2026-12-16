/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25b24591d58292e2.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_ab9e9e164a3005bf;

function private autoexec init() {
  character = % "character_sat_enemy_pantheon_black_noloadout_5_cradle_entity";

  if(!isDefined(level.fncharacter)) {
    level.fncharacter = [];
  }

  if(!isDefined(level.fncharacterprecache)) {
    level.fncharacterprecache = [];
  }

  if(!isDefined(level.fncharacterxmodelalias)) {
    level.fncharacterxmodelalias = [];
  }

  level.fncharacter[character] = &main;

  if(utility::issp()) {
    level.fncharacterprecache[character] = &precache_sp;
    return;
  }

  level.fncharacterprecache[character] = &precache_cpmp;
}

function main() {
  level.fncharacterprecache = undefined;
  self.animsettings = "zombie_cradle_entity";
  self.animationarchetype = function_351ed26c1511bb4f(self.animsettings);
  self.voice = #"unitedstates";
  self.bhasthighholster = 1;
  self.animtree = "zombie_base";
  self setModel("c_t10_gbl_opforce_pantheon_body_2");
  self attach("c_t10_civ_m_delta_pantheon_head_1_sgx", "", 1);
  self.headmodel = "c_t10_civ_m_delta_pantheon_head_1_sgx";
  self setclothtype(#"zombie");
  self setgeartype(#"none");
  self setbagtype(#"none");

  if(issentient(self)) {
    self sethitlocdamagetable(%"hash_16c36cf98afe63cd");
  }
}

function precache() {}

function precache_sp() {
  precache();
}

function precache_cpmp() {
  precache();
}