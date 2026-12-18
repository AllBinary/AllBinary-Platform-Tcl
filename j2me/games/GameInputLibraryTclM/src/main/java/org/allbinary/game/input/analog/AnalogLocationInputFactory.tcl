# Generated Code Do Not Modify
# package org.allbinary.game.input.analog

if {[info object isa class ::AnalogLocationInputFactory]} {
    oo::define ::AnalogLocationInputFactory superclass ::JObject
} else {
oo::class create ::AnalogLocationInputFactory {
    superclass ::JObject
}
}

oo::define ::AnalogLocationInputFactory {
    method initDefaults_AnalogLocationInputFactory {} {
        my variable list
        set list {}
    }
    method initFields_AnalogLocationInputFactory {} {
        my jset list [::BasicArrayListD new]
        return
    }
    
    
    constructor {} {
        my initDefaults_AnalogLocationInputFactory
        next
        my initFields_AnalogLocationInputFactory
    }
    

    method addPlayer {playerInputId} {
        my variable list
        set analogLocationInput [::AnalogLocationInput::staticGet_NULL_ANALOG_LOCATION_INPUT]
        if {[expr {$playerInputId < [$list size]}]} {
            set analogLocationInput [$list get $playerInputId]
        }
        if {[expr {$analogLocationInput eq [::AnalogLocationInput::staticGet_NULL_ANALOG_LOCATION_INPUT]}]} {
            set analogLocationInput [::AnalogLocationInput new $playerInputId]
            $list add $analogLocationInput
        }
    }
    

    method getInstanceForPlayer {playerInputId} {
        return [[my jget list] get $playerInputId]
    }
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.game.input.analog.AnalogLocationInputFactory} ::AnalogLocationInputFactory

namespace eval ::AnalogLocationInputFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AnalogLocationInputFactory new]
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
        return [::AnalogLocationInputFactory::staticGet_instance]
    }
}


