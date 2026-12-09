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
# package org.allbinary.game.score
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Scoreable}

if {[info object isa class ::NoScoreable]} {
    oo::define ::NoScoreable superclass ::Scoreable
} else {
oo::class create ::NoScoreable {
    superclass ::Scoreable
}
}

oo::define ::NoScoreable {
    method initDefaults_NoScoreable {} {
    }
    method initFields_NoScoreable {} {
        return
    }
    
    
    constructor {} {
        my initDefaults_NoScoreable
        next 0
        my initFields_NoScoreable
    }
    

    method addPoints {points} {
    }
    

    method removePoints {points} {
    }
}
jregisterclass {org.allbinary.game.score.NoScoreable} ::NoScoreable

namespace eval ::NoScoreable {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::NoScoreable new]
        }
        return $SINGLETONValue
    }
    proc staticSet_SINGLETON {value} {
        variable SINGLETONValue
        variable SINGLETONSet
        set SINGLETONSet 1
        set SINGLETONValue $value
    }
    proc getInstance {} {
        return [::NoScoreable::staticGet_SINGLETON]
    }
}


