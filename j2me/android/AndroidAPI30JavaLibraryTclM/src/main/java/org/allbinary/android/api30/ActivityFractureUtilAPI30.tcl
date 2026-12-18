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
# package org.allbinary.android.api30
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ActivityFractureUtilAPI5}

if {[info object isa class ::ActivityFractureUtilAPI30]} {
    oo::define ::ActivityFractureUtilAPI30 superclass ::ActivityFractureUtilAPI5
} else {
oo::class create ::ActivityFractureUtilAPI30 {
    superclass ::ActivityFractureUtilAPI5
}
}

oo::define ::ActivityFractureUtilAPI30 {
    method initDefaults_ActivityFractureUtilAPI30 {} {
    }
    method initFields_ActivityFractureUtilAPI30 {} {
        return
    }

    constructor {} {
        next
    }
    
    

    method setFullScreen {activity} {
        set window [$activity getWindow]
        set windowInsetsController [::WindowCompat::getInsetsController $window [$window getDecorView]]
        $windowInsetsController hide [[::WindowInsetsCompat::staticGet_Type] systemBars]
        $windowInsetsController setSystemBarsBehavior [::WindowInsetsControllerCompat::staticGet_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE]
    }
}
jregisterclass {org.allbinary.android.api30.ActivityFractureUtilAPI30} ::ActivityFractureUtilAPI30

namespace eval ::ActivityFractureUtilAPI30 {
    variable instance30Value {}
    variable instance30Set 0
    proc staticGet_instance30 {} {
        variable instance30Value
        variable instance30Set
        if {!$instance30Set} {
            set instance30Set 1
            set instance30Value [::ActivityFractureUtilAPI30 new]
        }
        return $instance30Value
    }
    proc staticSet_instance30 {value} {
        variable instance30Value
        variable instance30Set
        set instance30Set 1
        set instance30Value $value
    }
    proc getInstance {} {
        return [::ActivityFractureUtilAPI30::staticGet_instance30]
    }
}


