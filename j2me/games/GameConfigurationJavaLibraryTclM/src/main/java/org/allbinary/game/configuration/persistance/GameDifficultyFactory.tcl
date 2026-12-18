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

if {[info object isa class ::GameDifficultyFactory]} {
    oo::define ::GameDifficultyFactory superclass ::JObject
} else {
oo::class create ::GameDifficultyFactory {
    superclass ::JObject
}
}

oo::define ::GameDifficultyFactory {
    method initDefaults_GameDifficultyFactory {} {
        my variable level
        set level 0
    }
    method initFields_GameDifficultyFactory {} {
        my jset level 0
        return
    }

    constructor {} {
        my initDefaults_GameDifficultyFactory
        next
        my initFields_GameDifficultyFactory
    }
    
    

    method setLevel {level} {
        my jset level $level
    }
    

    method getLevel {} {
        return [my jget level]
    }
}
jregisterclass {org.allbinary.game.configuration.persistance.GameDifficultyFactory} ::GameDifficultyFactory

namespace eval ::GameDifficultyFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameDifficultyFactory new]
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
        return [::GameDifficultyFactory::staticGet_instance]
    }
}


