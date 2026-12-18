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
# package org.allbinary.android.api1
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ActivityFractureUtil}

if {[info object isa class ::ActivityFractureUtilAPI1]} {
    oo::define ::ActivityFractureUtilAPI1 superclass ::ActivityFractureUtil
} else {
oo::class create ::ActivityFractureUtilAPI1 {
    superclass ::ActivityFractureUtil
}
}

oo::define ::ActivityFractureUtilAPI1 {
    method initDefaults_ActivityFractureUtilAPI1 {} {
    }
    method initFields_ActivityFractureUtilAPI1 {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method process {activity} {
    }
    

    method setFullScreen {activity} {
        [$activity getWindow] setFlags [[::WindowManager::staticGet_LayoutParams] jget FLAG_FULLSCREEN] [[::WindowManager::staticGet_LayoutParams] jget FLAG_FULLSCREEN]
    }
}
jregisterclass {org.allbinary.android.api1.ActivityFractureUtilAPI1} ::ActivityFractureUtilAPI1

namespace eval ::ActivityFractureUtilAPI1 {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ActivityFractureUtilAPI1 new]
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
        return [::ActivityFractureUtilAPI1::staticGet_instance]
    }
}


