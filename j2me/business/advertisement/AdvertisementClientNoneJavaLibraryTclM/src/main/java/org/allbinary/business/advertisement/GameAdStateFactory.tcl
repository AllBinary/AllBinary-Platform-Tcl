# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

if {[info object isa class ::GameAdStateFactory]} {
    oo::define ::GameAdStateFactory superclass ::JObject
} else {
oo::class create ::GameAdStateFactory {
    superclass ::JObject
}
}

oo::define ::GameAdStateFactory {
    method initDefaults_GameAdStateFactory {} {
        my variable gameAdStateArray gameAdState
        set gameAdStateArray {}
        set gameAdState {}
    }
    method initFields_GameAdStateFactory {} {
        my jset gameAdStateArray [jarrayfrom [list [::GameAdState new [::AppNameLicensingAdConfiguration new]]] {ClassOrInterfaceType}]
        my jset gameAdState [[my jget gameAdStateArray] get 0]
        return
    }

    constructor {} {
        my initDefaults_GameAdStateFactory
        next
        my initFields_GameAdStateFactory
    }
    
    

    method getCurrentInstance {} {
        return [my jget gameAdState]
    }
    

    method getInstanceForApp {softwareInformation} {
        my variable gameAdStateArray
        my jset gameAdState [$gameAdStateArray get 0]
        return [$gameAdStateArray get 0]
    }
    

    method isEnabled {} {
        return false
    }
}
jregisterclass {org.allbinary.business.advertisement.GameAdStateFactory} ::GameAdStateFactory {::GameAdStateFactoryInterface}

namespace eval ::GameAdStateFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameAdStateFactory new]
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
        return [::GameAdStateFactory::staticGet_instance]
    }
}


