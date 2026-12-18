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
# package org.allbinary.resources

if {[info object isa class ::KeyValueFactory]} {
    oo::define ::KeyValueFactory superclass ::JObject
} else {
oo::class create ::KeyValueFactory {
    superclass ::JObject
}
}

oo::define ::KeyValueFactory {
    method initDefaults_KeyValueFactory {} {
        my variable MAP
        set MAP {}
    }
    method initFields_KeyValueFactory {} {
        my jset MAP [[::StdUtil::getInstance] createHashtable]
        return
    }

    constructor {} {
        my initDefaults_KeyValueFactory
        next
        my initFields_KeyValueFactory
    }
    
    

    method get {key} {
        my variable MAP
        if {[expr {![$MAP containsKey $key]}]} {
            return $key
        }
        return [$MAP get $key]
    }
}
jregisterclass {org.allbinary.resources.KeyValueFactory} ::KeyValueFactory

namespace eval ::KeyValueFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::KeyValueFactory new]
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
        return [::KeyValueFactory::staticGet_instance]
    }
}


