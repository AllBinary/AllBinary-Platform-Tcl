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
# package org.allbinary.game.layer

if {[info object isa class ::Driver]} {
    oo::define ::Driver superclass ::JObject
} else {
oo::class create ::Driver {
    superclass ::JObject
}
}

oo::define ::Driver {
    method initDefaults_Driver {} {
        my variable turnSpeed trackPathSelectionSkill aggression
        set turnSpeed {}
        set trackPathSelectionSkill {}
        set aggression {}
    }
    method initFields_Driver {} {
        my jset turnSpeed [[::SmallIntegerSingletonFactory::getInstance] getAt 0]
        my jset trackPathSelectionSkill [[::SmallIntegerSingletonFactory::getInstance] getAt 0]
        
        return
    }
    
    constructor {turnSpeed trackPathSelectionSkill aggression} {
        my initDefaults_Driver
        next
        my initFields_Driver
        my setTurnSpeed $turnSpeed
        my setTrackPathSelectionSkill $trackPathSelectionSkill
        my jset aggression $aggression
    }
    

    method getTurnSpeed {} {
        return [my jget turnSpeed]
    }
    

    method setTurnSpeed {turnSpeed} {
        my jset turnSpeed $turnSpeed
    }
    

    method getTrackPathSelectionSkill {} {
        return [my jget trackPathSelectionSkill]
    }
    

    method setTrackPathSelectionSkill {trackPathSelectionSkill} {
        my jset trackPathSelectionSkill $trackPathSelectionSkill
    }
    

    method getAggression {} {
        return [my jget aggression]
    }
    

    method setAggression {aggression} {
        my jset aggression $aggression
    }
}
jregisterclass {org.allbinary.game.layer.Driver} ::Driver

namespace eval ::Driver {
    variable NULL_DRIVERValue {}
    variable NULL_DRIVERSet 0
    proc staticGet_NULL_DRIVER {} {
        variable NULL_DRIVERValue
        variable NULL_DRIVERSet
        if {!$NULL_DRIVERSet} {
            set NULL_DRIVERSet 1
            set NULL_DRIVERValue [::Driver new [[::SmallIntegerSingletonFactory::getInstance] getAt 0] [[::SmallIntegerSingletonFactory::getInstance] getAt 0] [::Aggression new [[::SmallIntegerSingletonFactory::getInstance] getAt 0] [[::SmallIntegerSingletonFactory::getInstance] getAt 0] [[::SmallIntegerSingletonFactory::getInstance] getAt 0]]]
        }
        return $NULL_DRIVERValue
    }
    proc staticSet_NULL_DRIVER {value} {
        variable NULL_DRIVERValue
        variable NULL_DRIVERSet
        set NULL_DRIVERSet 1
        set NULL_DRIVERValue $value
    }
}


