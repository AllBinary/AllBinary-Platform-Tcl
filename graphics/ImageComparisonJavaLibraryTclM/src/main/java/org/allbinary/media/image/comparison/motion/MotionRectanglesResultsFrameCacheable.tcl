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
# package org.allbinary.media.image.comparison.motion

if {[info object isa class ::MotionRectanglesResultsFrameCacheable]} {
    oo::define ::MotionRectanglesResultsFrameCacheable superclass ::JObject
} else {
oo::class create ::MotionRectanglesResultsFrameCacheable {
    superclass ::JObject
}
}

oo::define ::MotionRectanglesResultsFrameCacheable {
    method initDefaults_MotionRectanglesResultsFrameCacheable {} {
        my variable motionRectangles frame
        set motionRectangles {}
        set frame {}
    }
    method initFields_MotionRectanglesResultsFrameCacheable {} {
        
        
        return
    }
    
    constructor {motionRectangles frame} {
        my initDefaults_MotionRectanglesResultsFrameCacheable
        next
        my jset frame $frame
        my setMotionRectangles $motionRectangles
    }
    

    method getKey {} {
        return [my jget frame]
    }
    

    method getMotionRectangles {} {
        return [my jget motionRectangles]
    }
    

    method setMotionRectangles {motionRectangles} {
        my jset motionRectangles $motionRectangles
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [jclassname [self]]
        $stringBuffer append " Frame: "
        $stringBuffer append [jstr [my getKey]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable} ::MotionRectanglesResultsFrameCacheable {::CacheableInterface}

namespace eval ::MotionRectanglesResultsFrameCacheable {
}


