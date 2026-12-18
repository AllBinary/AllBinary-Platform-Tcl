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
# package org.allbinary.input.automation.module.generic

if {[info object isa class ::GenericProfileCaptureWorkerFactory]} {
    oo::define ::GenericProfileCaptureWorkerFactory superclass ::JObject
} else {
oo::class create ::GenericProfileCaptureWorkerFactory {
    superclass ::JObject
}
}

oo::define ::GenericProfileCaptureWorkerFactory {
    method initDefaults_GenericProfileCaptureWorkerFactory {} {
    }
    method initFields_GenericProfileCaptureWorkerFactory {} {
        return
    }
    
    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory} ::GenericProfileCaptureWorkerFactory

namespace eval ::GenericProfileCaptureWorkerFactory {
    proc getInstance {genericProfile} {
        set vector [$genericProfile getGenericProfileDataWorkerTypeVector]
        set size [$vector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set genericProfileDataWorkerType [$vector get $index]
            if {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_SCREEN_CAPTURE]}]} {
                return [::ScreenCaptureImagesWorker new]
            } elseif {[expr {$genericProfileDataWorkerType eq [::GenericProfileDataWorkerType::staticGet_SAVED_CAPTURE]}]} {
                return [::SavedCaptureImagesWorker new $genericProfileDataWorkerType]
            }
        }
        ::error [jexception Exception "No CaptureWorkerInterface specified in GenericProfile"]
    }
}


