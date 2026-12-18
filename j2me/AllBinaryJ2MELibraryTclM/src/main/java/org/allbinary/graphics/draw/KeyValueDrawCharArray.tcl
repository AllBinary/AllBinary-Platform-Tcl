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
# package org.allbinary.graphics.draw

if {[info object isa class ::KeyValueDrawCharArray]} {
    oo::define ::KeyValueDrawCharArray superclass ::JObject
} else {
oo::class create ::KeyValueDrawCharArray {
    superclass ::JObject
}
}

oo::define ::KeyValueDrawCharArray {
    method initDefaults_KeyValueDrawCharArray {} {
        my variable myFontProcessor LABEL labelX valueX value len
        set myFontProcessor {}
        set LABEL {}
        set labelX 0
        set valueX 0
        set value {}
        set len 0
    }
    method initFields_KeyValueDrawCharArray {} {
        my jset myFontProcessor [::UpdateMyFontProcessor new [self]]
        
        
        
        my jset value [[::CharArrayFactory::getInstance] getZeroCharArray]
        
        return
    }
    
    constructor {label x} {
        my initDefaults_KeyValueDrawCharArray
        next
        my initFields_KeyValueDrawCharArray
        my jset LABEL $label
        my jset labelX $x
    }
    

    method updateMeasurement {graphics} {
        my variable LABEL
        set labelWidth [jint [expr {[[$graphics getFont] stringWidth $LABEL] - [string length $LABEL]}]]
        my jset valueX [jint [expr {$labelWidth + [my jget labelX]}]]
        my jset myFontProcessor [::MyFontProcessor::getInstance]
    }
    

    method paint {graphics y} {
        [my jget myFontProcessor] process $graphics
        $graphics drawString [my jget LABEL] [my jget labelX] $y 0
        $graphics drawChars [my jget value] 0 [my jget len] [my jget valueX] $y 0
    }
    

    method update {value len} {
        my jset value $value
        my jset len $len
    }
}
jregisterclass {org.allbinary.graphics.draw.KeyValueDrawCharArray} ::KeyValueDrawCharArray {::UpdateMyFontInterface}

namespace eval ::KeyValueDrawCharArray {
}


