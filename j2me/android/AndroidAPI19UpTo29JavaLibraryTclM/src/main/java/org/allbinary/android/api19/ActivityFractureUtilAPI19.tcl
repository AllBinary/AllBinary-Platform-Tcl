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
# package org.allbinary.android.api19
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ActivityFractureUtilAPI5}

if {[info object isa class ::ActivityFractureUtilAPI19]} {
    oo::define ::ActivityFractureUtilAPI19 superclass ::ActivityFractureUtilAPI5
} else {
oo::class create ::ActivityFractureUtilAPI19 {
    superclass ::ActivityFractureUtilAPI5
}
}

oo::define ::ActivityFractureUtilAPI19 {
    method initDefaults_ActivityFractureUtilAPI19 {} {
    }
    method initFields_ActivityFractureUtilAPI19 {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method setFullScreen {activity} {
        set decorView [[$activity getWindow] getDecorView]
        set visibility [expr {[expr {[::View::staticGet_SYSTEM_UI_FLAG_IMMERSIVE_STICKY] | [::View::staticGet_SYSTEM_UI_FLAG_HIDE_NAVIGATION]}] | [::View::staticGet_SYSTEM_UI_FLAG_FULLSCREEN]}]
        $decorView setSystemUiVisibility $visibility
    }
}
jregisterclass {org.allbinary.android.api19.ActivityFractureUtilAPI19} ::ActivityFractureUtilAPI19

namespace eval ::ActivityFractureUtilAPI19 {
    variable instance19Value {}
    variable instance19Set 0
    proc staticGet_instance19 {} {
        variable instance19Value
        variable instance19Set
        if {!$instance19Set} {
            set instance19Set 1
            set instance19Value [::ActivityFractureUtilAPI19 new]
        }
        return $instance19Value
    }
    proc staticSet_instance19 {value} {
        variable instance19Value
        variable instance19Set
        set instance19Set 1
        set instance19Value $value
    }
    proc getInstance {} {
        return [::ActivityFractureUtilAPI19::staticGet_instance19]
    }
}


