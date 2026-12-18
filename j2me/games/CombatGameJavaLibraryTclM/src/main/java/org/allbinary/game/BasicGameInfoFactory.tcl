# Generated Code Do Not Modify
# package org.allbinary.game

if {[info object isa class ::BasicGameInfoFactory]} {
    oo::define ::BasicGameInfoFactory superclass ::JObject
} else {
oo::class create ::BasicGameInfoFactory {
    superclass ::JObject
}
}

oo::define ::BasicGameInfoFactory {
    method initDefaults_BasicGameInfoFactory {} {
        my variable currentReleaseIndex currentDestroyIndex total
        set currentReleaseIndex 0
        set currentDestroyIndex 0
        set total 0
    }
    method initFields_BasicGameInfoFactory {} {
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_BasicGameInfoFactory
        next
    }
    

    method init {total} {
        my jset currentReleaseIndex 0
        my jset currentDestroyIndex 0
        my jset total $total
    }
    

    method isPeaked {} {
        if {[expr {[my jget currentDestroyIndex] >= [my jget total]}]} {
            return true
        } else {
            return false
        }
    }
    

    method howManyLeft {} {
        return [jint [expr {[my jget total] - [my jget currentDestroyIndex]}]]
    }
}
jregisterclass {org.allbinary.game.BasicGameInfoFactory} ::BasicGameInfoFactory

namespace eval ::BasicGameInfoFactory {
    variable SINGLETONValue {}
    variable SINGLETONSet 0
    proc staticGet_SINGLETON {} {
        variable SINGLETONValue
        variable SINGLETONSet
        if {!$SINGLETONSet} {
            set SINGLETONSet 1
            set SINGLETONValue [::BasicGameInfoFactory new]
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
        return [::BasicGameInfoFactory::staticGet_SINGLETON]
    }
}


