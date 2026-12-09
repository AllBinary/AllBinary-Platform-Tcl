# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.math
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Angle}

if {[info object isa class ::NamedAngle]} {
    oo::define ::NamedAngle superclass ::Angle
} else {
oo::class create ::NamedAngle {
    superclass ::Angle
}
}

oo::define ::NamedAngle {
    method initDefaults_NamedAngle {} {
        my jset name {}
    }
    method initFields_NamedAngle {} {
        
        return
    }
    
    constructor {angle name} {
        my initDefaults_NamedAngle
        next $angle
        my initFields_NamedAngle
        my jset name $name
    }
}
jregisterclass {org.allbinary.math.NamedAngle} ::NamedAngle

namespace eval ::NamedAngle {
}


