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
# package org.allbinary.graphics.color
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::ColorChangeEvent]} {
    oo::define ::ColorChangeEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::ColorChangeEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::ColorChangeEvent {
    method initDefaults_ColorChangeEvent {} {
        my variable basicColor
        set basicColor {}
    }
    method initFields_ColorChangeEvent {} {
        my jset basicColor [[::BasicColorFactory::getInstance] jget WHITE]
        return
    }
    
    constructor {anyType} {
        my initDefaults_ColorChangeEvent
        next $anyType
        my initFields_ColorChangeEvent
    }
    

    method setBasicColorP {basicColor} {
        my jset basicColor $basicColor
    }
    

    method getBasicColorP {} {
        return [my jget basicColor]
    }
}
jregisterclass {org.allbinary.graphics.color.ColorChangeEvent} ::ColorChangeEvent

namespace eval ::ColorChangeEvent {
}


