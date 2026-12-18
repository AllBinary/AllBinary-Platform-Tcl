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

if {[info object isa class ::ColorAverage]} {
    oo::define ::ColorAverage superclass ::JObject
} else {
oo::class create ::ColorAverage {
    superclass ::JObject
}
}

oo::define ::ColorAverage {
    method initDefaults_ColorAverage {} {
        my variable avgRed avgGreen avgBlue
        set avgRed 0.0
        set avgGreen 0.0
        set avgBlue 0.0
    }
    method initFields_ColorAverage {} {
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_ColorAverage
        next
        my setAvgRed 0
        my setAvgGreen 0
        my setAvgBlue 0
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append "getAvgRed(): "
        $stringBuffer appendfloat [my getAvgRed]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getAvgRed(): "
        $stringBuffer appendfloat [my getAvgRed]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        $stringBuffer append "getAvgGreen(): "
        $stringBuffer appendfloat [my getAvgGreen]
        $stringBuffer append [[::CommonSeps::getInstance] jget NEW_LINE]
        return [jstr $stringBuffer]
    }
    

    method getAvgRed {} {
        return [my jget avgRed]
    }
    

    method setAvgRed {avgRed} {
        my jset avgRed $avgRed
    }
    

    method getAvgGreen {} {
        return [my jget avgGreen]
    }
    

    method setAvgGreen {avgGreen} {
        my jset avgGreen $avgGreen
    }
    

    method getAvgBlue {} {
        return [my jget avgBlue]
    }
    

    method setAvgBlue {avgBlue} {
        my jset avgBlue $avgBlue
    }
}
jregisterclass {org.allbinary.media.image.analysis.ColorAverage} ::ColorAverage

namespace eval ::ColorAverage {
}


