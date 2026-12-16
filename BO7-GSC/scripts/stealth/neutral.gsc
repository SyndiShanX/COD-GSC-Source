/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\stealth\neutral.gsc
***************************************/

#using scripts\stealth\debug;
#using scripts\stealth\enemy;
#using scripts\stealth\event;
#using scripts\stealth\group;

#namespace neutral;

function main() {
  if(isDefined(self.stealth)) {
    return;
  }

  enemy::init_settings();
  self.neutralsenses = 1;
  self.stealth_groupname = self.script_stealthgroup;
  enemy::init_flags();
  group::addtogroup(self.script_stealthgroup, self);
  self setpatrolstylebase();
  event::event_init_entity();
  thread enemy::monitor_damage_thread();

  thread debug::debug_enemy();

  self function_2534a85eba6b0e0b("noncombat");
  enemy::bt_set_stealth_state("idle");
  enemy::stealth_init_goal_radius();
}