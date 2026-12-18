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

if {[info object isa class ::ColorRange]} {
    oo::define ::ColorRange superclass ::JObject
} else {
oo::class create ::ColorRange {
    superclass ::JObject
}
}

oo::define ::ColorRange {
    method initDefaults_ColorRange {} {
        my variable minRed maxRed minGreen maxGreen minBlue maxBlue
        set minRed 0
        set maxRed 0
        set minGreen 0
        set maxGreen 0
        set minBlue 0
        set maxBlue 0
    }
    method initFields_ColorRange {} {
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ColorRange
        next
        my jset minRed 0
        my jset maxRed 0
        my jset minGreen 0
        my jset maxGreen 0
        my jset minBlue 0
        my jset maxBlue 0
    }
    

    method getMinRed {} {
        return [my jget minRed]
    }
    

    method setMinRed {minRed} {
        my jset minRed $minRed
    }
    

    method getMaxRed {} {
        return [my jget maxRed]
    }
    

    method setMaxRed {maxRed} {
        my jset maxRed $maxRed
    }
    

    method getMinGreen {} {
        return [my jget minGreen]
    }
    

    method setMinGreen {minGreen} {
        my jset minGreen $minGreen
    }
    

    method getMaxGreen {} {
        return [my jget maxGreen]
    }
    

    method setMaxGreen {maxGreen} {
        my jset maxGreen $maxGreen
    }
    

    method getMinBlue {} {
        return [my jget minBlue]
    }
    

    method setMinBlue {minBlue} {
        my jset minBlue $minBlue
    }
    

    method getMaxBlue {} {
        return [my jget maxBlue]
    }
    

    method setMaxBlue {maxBlue} {
        my jset maxBlue $maxBlue
    }
    

    method isInRange {color} {
        if {[expr {[expr {[expr {[expr {[expr {[expr {[$color getRed] >= [my getMinRed]}] && [expr {[$color getRed] <= [my getMaxRed]}]}] && [expr {[$color getGreen] >= [my getMinGreen]}]}] && [expr {[$color getGreen] <= [my getMaxGreen]}]}] && [expr {[$color getBlue] >= [my getMinBlue]}]}] && [expr {[$color getBlue] <= [my getMaxBlue]}]}]} {
            return true
        } else {
            return false
        }
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "getMinRed(): "
        $stringBuffer appendint [my getMinRed]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getMaxRed(): "
        $stringBuffer appendint [my getMaxRed]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getMinGreen(): "
        $stringBuffer appendint [my getMinGreen]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getMaxGreen(): "
        $stringBuffer appendint [my getMaxGreen]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getMinBlue(): "
        $stringBuffer appendint [my getMinGreen]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getMaxBlue(): "
        $stringBuffer appendint [my getMaxBlue]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.analysis.ColorRange} ::ColorRange {::ColorRangeInterface}

namespace eval ::ColorRange {
}


