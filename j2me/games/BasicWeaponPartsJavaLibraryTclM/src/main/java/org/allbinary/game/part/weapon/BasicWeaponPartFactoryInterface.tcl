#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon

if {[info object isa class ::BasicWeaponPartFactoryInterface]} {
    oo::define ::BasicWeaponPartFactoryInterface superclass ::JObject
} else {
oo::class create ::BasicWeaponPartFactoryInterface {
    superclass ::JObject
}
}

oo::define ::BasicWeaponPartFactoryInterface {
    method initDefaults_BasicWeaponPartFactoryInterface {} {
    }
    method initFields_BasicWeaponPartFactoryInterface {} {
        return
    }
    

    method getInstance {} {
        ::error [jexception AbstractMethodError getInstance]
    }
}
jregisterclass {org.allbinary.game.part.weapon.BasicWeaponPartFactoryInterface} ::BasicWeaponPartFactoryInterface

namespace eval ::BasicWeaponPartFactoryInterface {
}


