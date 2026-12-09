# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.displayable.canvas
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GameRunnable}

if {[info object isa class ::NullWaitGameRunnable]} {
    oo::define ::NullWaitGameRunnable superclass ::GameRunnable
} else {
oo::class create ::NullWaitGameRunnable {
    superclass ::GameRunnable
}
}

oo::define ::NullWaitGameRunnable {
    method initDefaults_NullWaitGameRunnable {} {
    }
    method initFields_NullWaitGameRunnable {} {
        return
    }

    constructor {} {
        my initDefaults_NullWaitGameRunnable
        next
        my initFields_NullWaitGameRunnable
    }
    
}
jregisterclass {org.allbinary.game.displayable.canvas.NullWaitGameRunnable} ::NullWaitGameRunnable

namespace eval ::NullWaitGameRunnable {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::NullWaitGameRunnable new]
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
        return [::NullWaitGameRunnable::staticGet_instance]
    }
}


