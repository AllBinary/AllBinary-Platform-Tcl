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
# package org.allbinary.media.image.comparison
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::ImageComparisonResultsEvent]} {
    oo::define ::ImageComparisonResultsEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::ImageComparisonResultsEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::ImageComparisonResultsEvent {
    method initDefaults_ImageComparisonResultsEvent {} {
        my variable imageComparisonResult
        set imageComparisonResult {}
    }
    method initFields_ImageComparisonResultsEvent {} {
        
        return
    }
    
    constructor {anyType imageComparisonInfo} {
        my initDefaults_ImageComparisonResultsEvent
        next $anyType
        my setImageComparisonResult $imageComparisonInfo
    }
    

    method getImageComparisonResult {} {
        return [my jget imageComparisonResult]
    }
    

    method setImageComparisonResult {imageComparisonResult} {
        my jset imageComparisonResult $imageComparisonResult
    }
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparisonResultsEvent} ::ImageComparisonResultsEvent

namespace eval ::ImageComparisonResultsEvent {
}


