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
# package org.allbinary.graphics.font
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::MyFontProcessor}

if {[info object isa class ::UpdateMyFontProcessor]} {
    oo::define ::UpdateMyFontProcessor superclass ::MyFontProcessor
} else {
oo::class create ::UpdateMyFontProcessor {
    superclass ::MyFontProcessor
}
}

oo::define ::UpdateMyFontProcessor {
    method initDefaults_UpdateMyFontProcessor {} {
        my jset updateMeasurementProcessor {}
    }
    method initFields_UpdateMyFontProcessor {} {
        
        return
    }
    
    constructor {keyValueDrawCharArray} {
        my initDefaults_UpdateMyFontProcessor
        next
        my initFields_UpdateMyFontProcessor
        my jset updateMeasurementProcessor $keyValueDrawCharArray
    }
    

    method process {graphics} {
        [my jget updateMeasurementProcessor] updateMeasurement $graphics
    }
}
jregisterclass {org.allbinary.graphics.font.UpdateMyFontProcessor} ::UpdateMyFontProcessor

namespace eval ::UpdateMyFontProcessor {
}


