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
# package org.allbinary.input.automation.module.generic.configuration.profile
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::GenericProfileDataWorkerType}

if {[info object isa class ::SavedCaptureGenericProfileDataWorkerType]} {
    oo::define ::SavedCaptureGenericProfileDataWorkerType superclass ::GenericProfileDataWorkerType
} else {
oo::class create ::SavedCaptureGenericProfileDataWorkerType {
    superclass ::GenericProfileDataWorkerType
}
}

oo::define ::SavedCaptureGenericProfileDataWorkerType {
    method initDefaults_SavedCaptureGenericProfileDataWorkerType {} {
        my variable path lastFrame
        set path {}
        set lastFrame 0
    }
    method initFields_SavedCaptureGenericProfileDataWorkerType {} {
        
        
        return
    }
    
    constructor {name path lastFrame} {
        my initDefaults_SavedCaptureGenericProfileDataWorkerType
        next $name
        my setPath $path
        my setLastFrame $lastFrame
    }
    

    method getPath {} {
        return [my jget path]
    }
    

    method setPath {path} {
        my jset path $path
    }
    

    method getLastFrame {} {
        return [my jget lastFrame]
    }
    

    method setLastFrame {lastFrame} {
        my jset lastFrame $lastFrame
    }
}
jregisterclass {org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType} ::SavedCaptureGenericProfileDataWorkerType

namespace eval ::SavedCaptureGenericProfileDataWorkerType {
    variable SAVED_CAPTUREValue {}
    variable SAVED_CAPTURESet 0
    proc staticGet_SAVED_CAPTURE {} {
        variable SAVED_CAPTUREValue
        variable SAVED_CAPTURESet
        if {!$SAVED_CAPTURESet} {
            set SAVED_CAPTURESet 1
            set SAVED_CAPTUREValue [::SavedCaptureGenericProfileDataWorkerType new [string cat "Saved " [[::InputImageType::staticGet_CAPTURE] getName]] "c:\\share\\captures\\2\\" 100]
        }
        return $SAVED_CAPTUREValue
    }
    proc staticSet_SAVED_CAPTURE {value} {
        variable SAVED_CAPTUREValue
        variable SAVED_CAPTURESet
        set SAVED_CAPTURESet 1
        set SAVED_CAPTUREValue $value
    }
}


