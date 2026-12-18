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
# package org.allbinary.android.api16
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ActivityFractureUtilAPI5}

if {[info object isa class ::ActivityFractureUtilAPI16]} {
    oo::define ::ActivityFractureUtilAPI16 superclass ::ActivityFractureUtilAPI5
} else {
oo::class create ::ActivityFractureUtilAPI16 {
    superclass ::ActivityFractureUtilAPI5
}
}

oo::define ::ActivityFractureUtilAPI16 {
    method initDefaults_ActivityFractureUtilAPI16 {} {
    }
    method initFields_ActivityFractureUtilAPI16 {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method setFullScreen {activity} {
        set decorView [[$activity getWindow] getDecorView]
        set visibility [expr {[::View::staticGet_SYSTEM_UI_FLAG_HIDE_NAVIGATION] | [::View::staticGet_SYSTEM_UI_FLAG_FULLSCREEN]}]
        $decorView setSystemUiVisibility $visibility
    }
}
jregisterclass {org.allbinary.android.api16.ActivityFractureUtilAPI16} ::ActivityFractureUtilAPI16

namespace eval ::ActivityFractureUtilAPI16 {
    variable instance16Value {}
    variable instance16Set 0
    proc staticGet_instance16 {} {
        variable instance16Value
        variable instance16Set
        if {!$instance16Set} {
            set instance16Set 1
            set instance16Value [::ActivityFractureUtilAPI16 new]
        }
        return $instance16Value
    }
    proc staticSet_instance16 {value} {
        variable instance16Value
        variable instance16Set
        set instance16Set 1
        set instance16Value $value
    }
    proc getInstance {} {
        return [::ActivityFractureUtilAPI16::staticGet_instance16]
    }
}


