# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

if {[info object isa class ::GamePersistanceStrings]} {
    oo::define ::GamePersistanceStrings superclass ::JObject
} else {
oo::class create ::GamePersistanceStrings {
    superclass ::JObject
}
}

oo::define ::GamePersistanceStrings {
    method initDefaults_GamePersistanceStrings {} {
        my variable SAVED_GAME_RECORD_ID SAVED_GAME_CONFIGURATION_RECORD_ID DEFAULT_INPUT_MAPPING_RECORD_ID SAVED_INPUT_CONFIGURATION_RECORD_ID
        set SAVED_GAME_RECORD_ID {}
        set SAVED_GAME_CONFIGURATION_RECORD_ID {}
        set DEFAULT_INPUT_MAPPING_RECORD_ID {}
        set SAVED_INPUT_CONFIGURATION_RECORD_ID {}
    }
    method initFields_GamePersistanceStrings {} {
        my jset SAVED_GAME_RECORD_ID "_SG"
        my jset SAVED_GAME_CONFIGURATION_RECORD_ID "_SGC"
        my jset DEFAULT_INPUT_MAPPING_RECORD_ID "_DIM"
        my jset SAVED_INPUT_CONFIGURATION_RECORD_ID "_SIC"
        return
    }

    constructor {} {
        my initDefaults_GamePersistanceStrings
        next
        my initFields_GamePersistanceStrings
    }
    
}
jregisterclass {org.allbinary.game.configuration.persistance.GamePersistanceStrings} ::GamePersistanceStrings

namespace eval ::GamePersistanceStrings {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GamePersistanceStrings new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::GamePersistanceStrings::staticGet_instance]
    }
}


