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
# package org.allbinary.graphics

if {[info object isa class ::ScreenCaptureNoneFactory]} {
    oo::define ::ScreenCaptureNoneFactory superclass ::JObject
} else {
oo::class create ::ScreenCaptureNoneFactory {
    superclass ::JObject
}
}

oo::define ::ScreenCaptureNoneFactory {
    method initDefaults_ScreenCaptureNoneFactory {} {
    }
    method initFields_ScreenCaptureNoneFactory {} {
        return
    }

    constructor {} {
        my initDefaults_ScreenCaptureNoneFactory
        next
        my initFields_ScreenCaptureNoneFactory
    }
    
}
jregisterclass {org.allbinary.graphics.ScreenCaptureNoneFactory} ::ScreenCaptureNoneFactory

namespace eval ::ScreenCaptureNoneFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ScreenCapture new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::ScreenCaptureNoneFactory::staticGet_instance]
    }
}


