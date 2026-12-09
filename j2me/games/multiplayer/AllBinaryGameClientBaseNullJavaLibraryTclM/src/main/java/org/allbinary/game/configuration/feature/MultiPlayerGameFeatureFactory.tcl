# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

if {[info object isa class ::MultiPlayerGameFeatureFactory]} {
    oo::define ::MultiPlayerGameFeatureFactory superclass ::JObject
} else {
oo::class create ::MultiPlayerGameFeatureFactory {
    superclass ::JObject
}
}

oo::define ::MultiPlayerGameFeatureFactory {
    method initDefaults_MultiPlayerGameFeatureFactory {} {
    }
    method initFields_MultiPlayerGameFeatureFactory {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_MultiPlayerGameFeatureFactory
        next
        my initFields_MultiPlayerGameFeatureFactory
    }
    

    method addCommands {anyType} {
        set gameCommandsFactory [::GameCommandsFactory::getInstance]
        set canvas $anyType
        $canvas addCommand [$gameCommandsFactory jget QUIT_COMMAND]
    }
}
jregisterclass {org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory} ::MultiPlayerGameFeatureFactory

namespace eval ::MultiPlayerGameFeatureFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::MultiPlayerGameFeatureFactory new]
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
        return [::MultiPlayerGameFeatureFactory::staticGet_instance]
    }
}


