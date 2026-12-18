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
# package org.allbinary.logic.system.security.licensing

if {[info object isa class ::LockableFeatureFactory]} {
    oo::define ::LockableFeatureFactory superclass ::JObject
} else {
oo::class create ::LockableFeatureFactory {
    superclass ::JObject
}
}

oo::define ::LockableFeatureFactory {
    method initDefaults_LockableFeatureFactory {} {
        my variable list
        set list {}
    }
    method initFields_LockableFeatureFactory {} {
        my jset list [::BasicArrayListD new]
        return
    }

    constructor {} {
        my initDefaults_LockableFeatureFactory
        next
        my initFields_LockableFeatureFactory
    }
    
    

    method getList {} {
        return [my jget list]
    }
}
jregisterclass {org.allbinary.logic.system.security.licensing.LockableFeatureFactory} ::LockableFeatureFactory

namespace eval ::LockableFeatureFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::LockableFeatureFactory new]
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
        return [::LockableFeatureFactory::staticGet_instance]
    }
}


