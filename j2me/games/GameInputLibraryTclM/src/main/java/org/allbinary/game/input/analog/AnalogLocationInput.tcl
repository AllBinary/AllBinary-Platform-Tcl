# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

if {[info object isa class ::AnalogLocationInput]} {
    oo::define ::AnalogLocationInput superclass ::JObject
} else {
oo::class create ::AnalogLocationInput {
    superclass ::JObject
}
}

oo::define ::AnalogLocationInput {
    method initDefaults_AnalogLocationInput {} {
        my variable playerId customGPoint rz rightTrigger leftTrigger
        set playerId 0
        set customGPoint {}
        set rz 0
        set rightTrigger 0
        set leftTrigger 0
    }
    method initFields_AnalogLocationInput {} {
        
        
        
        
        
        return
    }
    
    constructor {playerId} {
        my initDefaults_AnalogLocationInput
        next
        my jset playerId $playerId
        my jset customGPoint [::CustomGPoint new 0 0 0]
    }
    

    method getPlayerId {} {
        return [my jget playerId]
    }
    

    method getCustomGPoint {} {
        return [my jget customGPoint]
    }
    

    method getRz {} {
        return [my jget rz]
    }
    

    method setRz {rz} {
        my jset rz $rz
    }
    

    method getRightTrigger {} {
        return [my jget rightTrigger]
    }
    

    method setRightTrigger {rightTrigger} {
        my jset rightTrigger $rightTrigger
    }
    

    method getLeftTrigger {} {
        return [my jget leftTrigger]
    }
    

    method setLeftTrigger {leftTrigger} {
        my jset leftTrigger $leftTrigger
    }
}
jregisterclass {org.allbinary.game.input.analog.AnalogLocationInput} ::AnalogLocationInput

namespace eval ::AnalogLocationInput {
    variable NULL_ANALOG_LOCATION_INPUTValue {}
    variable NULL_ANALOG_LOCATION_INPUTSet 0
    proc staticGet_NULL_ANALOG_LOCATION_INPUT {} {
        variable NULL_ANALOG_LOCATION_INPUTValue
        variable NULL_ANALOG_LOCATION_INPUTSet
        if {!$NULL_ANALOG_LOCATION_INPUTSet} {
            set NULL_ANALOG_LOCATION_INPUTSet 1
            set NULL_ANALOG_LOCATION_INPUTValue [::AnalogLocationInput new [expr {-1}]]
        }
        return $NULL_ANALOG_LOCATION_INPUTValue
    }
    proc staticSet_NULL_ANALOG_LOCATION_INPUT {value} {
        variable NULL_ANALOG_LOCATION_INPUTValue
        variable NULL_ANALOG_LOCATION_INPUTSet
        set NULL_ANALOG_LOCATION_INPUTSet 1
        set NULL_ANALOG_LOCATION_INPUTValue $value
    }
}


