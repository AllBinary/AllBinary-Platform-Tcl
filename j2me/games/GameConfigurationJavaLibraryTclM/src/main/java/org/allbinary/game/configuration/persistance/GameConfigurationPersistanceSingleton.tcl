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
# package org.allbinary.game.configuration.persistance
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::KeyValuePersistance}

if {[info object isa class ::GameConfigurationPersistanceSingleton]} {
    oo::define ::GameConfigurationPersistanceSingleton superclass ::KeyValuePersistance
} else {
oo::class create ::GameConfigurationPersistanceSingleton {
    superclass ::KeyValuePersistance
}
}

oo::define ::GameConfigurationPersistanceSingleton {
    method initDefaults_GameConfigurationPersistanceSingleton {} {
    }
    method initFields_GameConfigurationPersistanceSingleton {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_GameConfigurationPersistanceSingleton
        next [[::GamePersistanceStrings::getInstance] jget SAVED_GAME_CONFIGURATION_RECORD_ID]
        my initFields_GameConfigurationPersistanceSingleton
    }
}
jregisterclass {org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton} ::GameConfigurationPersistanceSingleton

namespace eval ::GameConfigurationPersistanceSingleton {
    variable GAME_PERSISTANCEValue {}
    variable GAME_PERSISTANCESet 0
    proc staticGet_GAME_PERSISTANCE {} {
        variable GAME_PERSISTANCEValue
        variable GAME_PERSISTANCESet
        if {!$GAME_PERSISTANCESet} {
            set GAME_PERSISTANCESet 1
            set GAME_PERSISTANCEValue [::GameConfigurationPersistanceSingleton new]
        }
        return $GAME_PERSISTANCEValue
    }
    proc staticSet_GAME_PERSISTANCE {value} {
        variable GAME_PERSISTANCEValue
        variable GAME_PERSISTANCESet
        set GAME_PERSISTANCESet 1
        set GAME_PERSISTANCEValue $value
    }
    proc getInstance {} {
        return [::GameConfigurationPersistanceSingleton::staticGet_GAME_PERSISTANCE]
    }
}


