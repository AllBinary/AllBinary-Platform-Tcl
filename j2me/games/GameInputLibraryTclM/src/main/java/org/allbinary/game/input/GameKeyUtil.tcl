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
# package org.allbinary.game.input

if {[info object isa class ::GameKeyUtil]} {
    oo::define ::GameKeyUtil superclass ::JObject
} else {
oo::class create ::GameKeyUtil {
    superclass ::JObject
}
}

oo::define ::GameKeyUtil {
    method initDefaults_GameKeyUtil {} {
    }
    method initFields_GameKeyUtil {} {
        return
    }

    constructor {} {
        my initDefaults_GameKeyUtil
        next
        my initFields_GameKeyUtil
    }
    

    method isDirectionKey {key} {
        if {[expr {[expr {[expr {[expr {$key == [::Canvas::staticGet_UP]}] || [expr {$key == [::Canvas::staticGet_DOWN]}]}] || [expr {$key == [::Canvas::staticGet_LEFT]}]}] || [expr {$key == [::Canvas::staticGet_RIGHT]}]}]} {
            return true
        } else {
            return false
        }
    }
    
}
jregisterclass {org.allbinary.game.input.GameKeyUtil} ::GameKeyUtil

namespace eval ::GameKeyUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::GameKeyUtil new]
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
        return [::GameKeyUtil::staticGet_instance]
    }
}


