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
# package org.allbinary.input.media.image.capture

if {[info object isa class ::CaptureWorkerInterface]} {
    oo::define ::CaptureWorkerInterface superclass ::JObject
} else {
oo::class create ::CaptureWorkerInterface {
    superclass ::JObject
}
}

oo::define ::CaptureWorkerInterface {
    method initDefaults_CaptureWorkerInterface {} {
    }
    method initFields_CaptureWorkerInterface {} {
        return
    }
}
jregisterclass {org.allbinary.input.media.image.capture.CaptureWorkerInterface} ::CaptureWorkerInterface {::RunnableInterface ::BasicEventHandlerInterface}

namespace eval ::CaptureWorkerInterface {
}


