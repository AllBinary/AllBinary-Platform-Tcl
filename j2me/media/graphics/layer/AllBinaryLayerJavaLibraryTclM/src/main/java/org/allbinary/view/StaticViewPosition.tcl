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
# package org.allbinary.view
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ViewPosition}

if {[info object isa class ::StaticViewPosition]} {
    oo::define ::StaticViewPosition superclass ::ViewPosition
} else {
oo::class create ::StaticViewPosition {
    superclass ::ViewPosition
}
}

oo::define ::StaticViewPosition {
    method initDefaults_StaticViewPosition {} {
    }
    method initFields_StaticViewPosition {} {
        return
    }
    
    constructor {x y z} {
        my initDefaults_StaticViewPosition
        next $x $y $z
        my initFields_StaticViewPosition
    }
    

    method getX {} {
        return [my getRawX]
    }
    

    method getY {} {
        return [my getRawY]
    }
    

    method getZ {} {
        return [my getRawZ]
    }
}
jregisterclass {org.allbinary.view.StaticViewPosition} ::StaticViewPosition

namespace eval ::StaticViewPosition {
}


