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

if {[info object isa class ::CapturedImageWorkerResultsListener]} {
    oo::define ::CapturedImageWorkerResultsListener superclass ::JObject
} else {
oo::class create ::CapturedImageWorkerResultsListener {
    superclass ::JObject
}
}

oo::define ::CapturedImageWorkerResultsListener {
    method initDefaults_CapturedImageWorkerResultsListener {} {
    }
    method initFields_CapturedImageWorkerResultsListener {} {
        return
    }
    

    method onCaptureEvent {capturedimageworkerresultsevent} {
        ::error [jexception AbstractMethodError onCaptureEvent]
    }
}
jregisterclass {org.allbinary.input.media.image.capture.CapturedImageWorkerResultsListener} ::CapturedImageWorkerResultsListener {::BasicEventListenerInterface}

namespace eval ::CapturedImageWorkerResultsListener {
}


