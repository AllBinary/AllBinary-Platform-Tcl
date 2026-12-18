#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion.api1
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameInputMotionInfo}

if {[info object isa class ::GameInputMotionInfoAPI1]} {
    oo::define ::GameInputMotionInfoAPI1 superclass ::GameInputMotionInfo
} else {
oo::class create ::GameInputMotionInfoAPI1 {
    superclass ::GameInputMotionInfo
}
}

oo::define ::GameInputMotionInfoAPI1 {
    method initDefaults_GameInputMotionInfoAPI1 {} {
    }
    method initFields_GameInputMotionInfoAPI1 {} {
        return
    }
    
    
    constructor {} {
        next 4 1
    }
}
jregisterclass {org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1} ::GameInputMotionInfoAPI1

namespace eval ::GameInputMotionInfoAPI1 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameInputMotionInfoAPI1 new]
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
        return [::GameInputMotionInfoAPI1::staticGet_instance]
    }
}


