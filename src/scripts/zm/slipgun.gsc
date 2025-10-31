init()
{
    if(getdvar(#"mapname") == "zm_highrise") return;

    precacheitem("slipgun_zm");
    precacheitem("slip_bolt_zm");
    precacheitem("slipgun_upgraded_zm");
    precacheitem("slip_bolt_upgraded_zm");
    precachemodel("t5_weapon_crossbow_bolt");

    maps\mp\zombies\_zm_utility::include_weapon(
        "slipgun_zm", // weapon name
        true          // in box?
    );
    maps\mp\zombies\_zm_weapons::add_limited_weapon(
        "slipgun_zm", // weapon name
        1             // limit
    );
    maps\mp\zombies\_zm_weapons::add_zombie_weapon(
        "slipgun_zm",             // weapon_name
        "slipgun_upgraded_zm",    // upgrade_name (for pap, change to `undefined` to disable pap)
        &"ZOMBIE_WEAPON_SLIPGUN", // hint (used on wallbuys)
        100000,                   // cost (used on wallbuys)
        "slip",                   // weaponvo
        "",                       // weaponvoresp
        5000                      // ammo_cost (used on wallbuys)
    );

    maps\mp\zombies\_zm_weap_slipgun::init();
}