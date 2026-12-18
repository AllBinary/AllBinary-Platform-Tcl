# Generated Code Do Not Modify
# package org.allbinary

if {[info object isa class ::AndroidResources]} {
    oo::define ::AndroidResources superclass ::JObject
} else {
oo::class create ::AndroidResources {
    superclass ::JObject
}
}

oo::define ::AndroidResources {
    method initDefaults_AndroidResources {} {
        my variable drawable id layout raw string
        set drawable {}
        set id {}
        set layout {}
        set raw {}
        set string {}
    }
    method initFields_AndroidResources {} {
        my jset drawable [::R_drawable new]
        my jset id [::R_id new]
        my jset layout [::R_layout new]
        my jset raw [::R_raw new]
        my jset string [::R_string new]
        return
    }

    constructor {} {
        my initDefaults_AndroidResources
        next
        my initFields_AndroidResources
    }
    
}
jregisterclass {org.allbinary.AndroidResources} ::AndroidResources

namespace eval ::AndroidResources {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::AndroidResources new]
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
        return [::AndroidResources::staticGet_instance]
    }
}


