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

if {[info object isa class ::NullClip]} {
    oo::define ::NullClip superclass ::JObject
} else {
oo::class create ::NullClip {
    superclass ::JObject
}
}

oo::define ::NullClip {
    method initDefaults_NullClip {} {
    }
    method initFields_NullClip {} {
        return
    }

    constructor {} {
        my initDefaults_NullClip
        next
        my initFields_NullClip
    }
    
    method open {args} {
        if {[llength $args] == 4} {
            lassign $args format data offset bufferSize
            return
        }
        if {[llength $args] == 1} {
            lassign $args stream
            return
        }
        if {[llength $args] == 0} {
            return
        }
        return [next {*}$args]
    }
    
    

    method getFrameLength {} {
        return 0
    }
    

    method getMicrosecondLength {} {
        return 0
    }
    

    method setFramePosition {frames} {
    }
    

    method setMicrosecondPosition {microseconds} {
    }
    

    method setLoopPoints {start end} {
    }
    

    method loop {count} {
    }
    

    method drain {} {
    }
    

    method flush {} {
    }
    

    method start {} {
    }
    

    method stop {} {
    }
    

    method isRunning {} {
        return false
    }
    

    method isActive {} {
        return false
    }
    

    method getFormat {} {
        return [::NullAudioFormat::staticGet_NULL_AUDIO_FORMAT]
    }
    

    method getBufferSize {} {
        return 0
    }
    

    method available {} {
        return 0
    }
    

    method getFramePosition {} {
        return 0
    }
    

    method getLongFramePosition {} {
        return 0
    }
    

    method getMicrosecondPosition {} {
        return 0
    }
    

    method getLevel {} {
        return 0.0
    }
    

    method getLineInfo {} {
        return [::Info new [jclassname [self]] [::NullAudioFormat::staticGet_NULL_AUDIO_FORMAT]]
    }
    
    

    method close {} {
    }
    

    method isOpen {} {
        return false
    }
    

    method getControls {} {
        return [jarray 0 {} {ClassOrInterfaceType}]
    }
    

    method isControlSupported {control} {
        return false
    }
    

    method getControl {control} {
        return [::NullClip::staticGet_NULL_CONTROL]
    }
    

    method addLineListener {listener} {
    }
    

    method removeLineListener {listener} {
    }
}
jregisterclass {org.allbinary.media.audio.NullClip} ::NullClip {::Clip}

namespace eval ::NullClip {
    variable NULL_CONTROLValue {}
    variable NULL_CONTROLSet 0
    proc staticGet_NULL_CONTROL {} {
        variable NULL_CONTROLValue
        variable NULL_CONTROLSet
        if {!$NULL_CONTROLSet} {
            set NULL_CONTROLSet 1
            set NULL_CONTROLValue [::NullJ2SEControl new [[::BooleanControl::staticGet_Type] jget MUTE]]
        }
        return $NULL_CONTROLValue
    }
    proc staticSet_NULL_CONTROL {value} {
        variable NULL_CONTROLValue
        variable NULL_CONTROLSet
        set NULL_CONTROLSet 1
        set NULL_CONTROLValue $value
    }
}


