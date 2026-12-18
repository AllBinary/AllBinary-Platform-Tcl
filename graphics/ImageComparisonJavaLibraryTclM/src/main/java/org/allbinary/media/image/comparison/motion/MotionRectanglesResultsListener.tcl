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

if {[info object isa class ::MotionRectanglesResultsListener]} {
    oo::define ::MotionRectanglesResultsListener superclass ::JObject
} else {
oo::class create ::MotionRectanglesResultsListener {
    superclass ::JObject
}
}

oo::define ::MotionRectanglesResultsListener {
    method initDefaults_MotionRectanglesResultsListener {} {
    }
    method initFields_MotionRectanglesResultsListener {} {
        return
    }
    

    method onMotionRectanglesImageComparisonResultsEvent {motionRectanglesImageComparisonResultsEvent} {
        ::error [jexception AbstractMethodError onMotionRectanglesImageComparisonResultsEvent]
    }
}
jregisterclass {org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener} ::MotionRectanglesResultsListener {::BasicEventListenerInterface}

namespace eval ::MotionRectanglesResultsListener {
}


