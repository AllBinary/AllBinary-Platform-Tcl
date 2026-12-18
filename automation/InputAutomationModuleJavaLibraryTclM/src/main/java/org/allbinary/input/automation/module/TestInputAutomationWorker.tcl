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
# package org.allbinary.input.automation.module

if {[info object isa class ::TestInputAutomationWorker]} {
    oo::define ::TestInputAutomationWorker superclass ::JObject
} else {
oo::class create ::TestInputAutomationWorker {
    superclass ::JObject
}
}

oo::define ::TestInputAutomationWorker {
    method initDefaults_TestInputAutomationWorker {} {
        my variable captureWorker imageComparisonWorker motionRectanglesWorker changedPixelsImageComparisonResultsWorker saveMotionRectanglesAsImagesWorker moveMouseToFirstMotionRectanglesResultsWorker
        set captureWorker {}
        set imageComparisonWorker {}
        set motionRectanglesWorker {}
        set changedPixelsImageComparisonResultsWorker {}
        set saveMotionRectanglesAsImagesWorker {}
        set moveMouseToFirstMotionRectanglesResultsWorker {}
    }
    method initFields_TestInputAutomationWorker {} {
        
        
        
        
        
        
        return
    }
    
    constructor {} {
        my initDefaults_TestInputAutomationWorker
        next
        my jset captureWorker [::ScreenCaptureImagesWorker new]
        my jset changedPixelsImageComparisonResultsWorker [::SaveImageComparisonWorker new]
        my jset saveMotionRectanglesAsImagesWorker [::SaveMotionRectanglesResultsWorker new]
        my jset moveMouseToFirstMotionRectanglesResultsWorker [::TestInputForMotionRectanglesResultsWorker new]
        [my jget motionRectanglesWorker] addListenerInterface [my jget saveMotionRectanglesAsImagesWorker]
        [my jget motionRectanglesWorker] addListenerInterface [my jget moveMouseToFirstMotionRectanglesResultsWorker]
        [my jget imageComparisonWorker] addListenerInterface [my jget changedPixelsImageComparisonResultsWorker]
        [my jget imageComparisonWorker] addListenerInterface [my jget motionRectanglesWorker]
        [my jget captureWorker] addListenerInterface [my jget imageComparisonWorker]
    }
}
jregisterclass {org.allbinary.input.automation.module.TestInputAutomationWorker} ::TestInputAutomationWorker

namespace eval ::TestInputAutomationWorker {
}


