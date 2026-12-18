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

if {[info object isa class ::ImageColorResults]} {
    oo::define ::ImageColorResults superclass ::JObject
} else {
oo::class create ::ImageColorResults {
    superclass ::JObject
}
}

oo::define ::ImageColorResults {
    method initDefaults_ImageColorResults {} {
        my variable colorRange colorAverage
        set colorRange {}
        set colorAverage {}
    }
    method initFields_ImageColorResults {} {
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ImageColorResults
        next
        my setColorRange [::ColorRange new]
        [my getColorRange] setMaxRed [expr {-1}]
        [my getColorRange] setMaxGreen [expr {-1}]
        [my getColorRange] setMaxBlue [expr {-1}]
        [my getColorRange] setMinRed 256
        [my getColorRange] setMinGreen 256
        [my getColorRange] setMinBlue 256
        my setColorAverage [::ColorAverage new]
    }
    

    method getColorRange {} {
        return [my jget colorRange]
    }
    

    method setColorRange {colorRange} {
        my jset colorRange $colorRange
    }
    

    method getColorAverage {} {
        return [my jget colorAverage]
    }
    

    method setColorAverage {colorAverage} {
        my jset colorAverage $colorAverage
    }
}
jregisterclass {org.allbinary.media.image.analysis.ImageColorResults} ::ImageColorResults

namespace eval ::ImageColorResults {
}


