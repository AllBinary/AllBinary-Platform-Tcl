# Generated Code Do Not Modify
# package org.allbinary.game.input

if {[info object isa class ::ActivityFractureControllerUtilFactory]} {
    oo::define ::ActivityFractureControllerUtilFactory superclass ::JObject
} else {
oo::class create ::ActivityFractureControllerUtilFactory {
    superclass ::JObject
}
}

oo::define ::ActivityFractureControllerUtilFactory {
    method initDefaults_ActivityFractureControllerUtilFactory {} {
    }
    method initFields_ActivityFractureControllerUtilFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.game.input.ActivityFractureControllerUtilFactory} ::ActivityFractureControllerUtilFactory

namespace eval ::ActivityFractureControllerUtilFactory {
    proc getInstance {} {
        set SDK_VERSION [[::AndroidInfoFactory::getInstance] getVersion]
        if {[expr {$SDK_VERSION <= 8}]} {
            return [::AndroidAPI1KeyFactory::getInstance]
        } elseif {[expr {$SDK_VERSION <= 11}]} {
            return [::AndroidAPI9KeyFactory::getInstance]
        } else {
            return [::AndroidAPI12KeyFactory::getAPI12Instance]
        }
    }
}


