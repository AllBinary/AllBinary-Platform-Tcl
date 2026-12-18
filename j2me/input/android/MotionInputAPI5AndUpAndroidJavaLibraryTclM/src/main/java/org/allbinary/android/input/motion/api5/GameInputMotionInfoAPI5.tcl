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
# package org.allbinary.android.input.motion.api5
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameInputMotionInfo}

if {[info object isa class ::GameInputMotionInfoAPI5]} {
    oo::define ::GameInputMotionInfoAPI5 superclass ::GameInputMotionInfo
} else {
oo::class create ::GameInputMotionInfoAPI5 {
    superclass ::GameInputMotionInfo
}
}

oo::define ::GameInputMotionInfoAPI5 {
    method initDefaults_GameInputMotionInfoAPI5 {} {
    }
    method initFields_GameInputMotionInfoAPI5 {} {
        return
    }
    
    
    constructor {} {
        next [::Integer::staticGet_MAX_VALUE] 10
    }
}
jregisterclass {org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5} ::GameInputMotionInfoAPI5

namespace eval ::GameInputMotionInfoAPI5 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameInputMotionInfoAPI5 new]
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
        return [::GameInputMotionInfoAPI5::staticGet_instance]
    }
}


