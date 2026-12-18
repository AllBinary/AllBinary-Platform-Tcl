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
# package org.allbinary.media.image.analysis

if {[info object isa class ::ImageColorRangeResults]} {
    oo::define ::ImageColorRangeResults superclass ::JObject
} else {
oo::class create ::ImageColorRangeResults {
    superclass ::JObject
}
}

oo::define ::ImageColorRangeResults {
    method initDefaults_ImageColorRangeResults {} {
        my variable colorRangeInterface matchingPixelsChecked totalPixelsChecked
        set colorRangeInterface {}
        set matchingPixelsChecked 0
        set totalPixelsChecked 0
    }
    method initFields_ImageColorRangeResults {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ImageColorRangeResults
        next
        my setColorRangeInterface [::ColorRange new]
    }
    

    method getColorRangeInterface {} {
        return [my jget colorRangeInterface]
    }
    

    method setColorRangeInterface {colorRangeInterface} {
        my jset colorRangeInterface $colorRangeInterface
    }
    

    method getMatchingPixelsChecked {} {
        return [my jget matchingPixelsChecked]
    }
    

    method setMatchingPixelsChecked {matchingPixelsChecked} {
        my jset matchingPixelsChecked $matchingPixelsChecked
    }
    

    method addMatchingPixelsChecked {} {
        my jpostinc matchingPixelsChecked 1
    }
    

    method getTotalPixelsChecked {} {
        return [my jget totalPixelsChecked]
    }
    

    method addTotalPixelsChecked {} {
        my jpostinc totalPixelsChecked 1
    }
    

    method setTotalPixelsChecked {totalPixelsChecked} {
        my jset totalPixelsChecked $totalPixelsChecked
    }
    

    method getPercent {} {
        return [expr {[expr {double([my getMatchingPixelsChecked])}] / [expr {double([my getTotalPixelsChecked])}]}]
    }
}
jregisterclass {org.allbinary.media.image.analysis.ImageColorRangeResults} ::ImageColorRangeResults

namespace eval ::ImageColorRangeResults {
}


