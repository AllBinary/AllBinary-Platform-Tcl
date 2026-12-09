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
# package org.allbinary.media.audio
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Control}

if {[info object isa class ::NullJ2SEControl]} {
    oo::define ::NullJ2SEControl superclass ::Control
} else {
oo::class create ::NullJ2SEControl {
    superclass ::Control
}
}

oo::define ::NullJ2SEControl {
    method initDefaults_NullJ2SEControl {} {
    }
    method initFields_NullJ2SEControl {} {
        return
    }
    
    constructor {type} {
        my initDefaults_NullJ2SEControl
        next $type
        my initFields_NullJ2SEControl
    }
}
jregisterclass {org.allbinary.media.audio.NullJ2SEControl} ::NullJ2SEControl

namespace eval ::NullJ2SEControl {
}


