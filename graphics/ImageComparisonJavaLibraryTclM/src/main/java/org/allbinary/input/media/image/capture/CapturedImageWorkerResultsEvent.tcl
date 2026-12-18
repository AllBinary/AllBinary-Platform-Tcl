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
# package org.allbinary.input.media.image.capture
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::CapturedImageWorkerResultsEvent]} {
    oo::define ::CapturedImageWorkerResultsEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::CapturedImageWorkerResultsEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::CapturedImageWorkerResultsEvent {
    method initDefaults_CapturedImageWorkerResultsEvent {} {
        my variable frame bufferedImage
        set frame {}
        set bufferedImage {}
    }
    method initFields_CapturedImageWorkerResultsEvent {} {
        
        
        return
    }
    
    constructor {anyType frame bufferedImage} {
        my initDefaults_CapturedImageWorkerResultsEvent
        next $anyType
        my jset frame $frame
        my setBufferedImage $bufferedImage
    }
    

    method getBufferedImage {} {
        return [my jget bufferedImage]
    }
    

    method setBufferedImage {bufferedImage} {
        my jset bufferedImage $bufferedImage
    }
    

    method getFrame {} {
        return [my jget frame]
    }
}
jregisterclass {org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent} ::CapturedImageWorkerResultsEvent

namespace eval ::CapturedImageWorkerResultsEvent {
}


