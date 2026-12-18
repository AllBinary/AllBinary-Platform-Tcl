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
# package org.allbinary.media.image.comparison

if {[info object isa class ::ImageComparisonResultsListener]} {
    oo::define ::ImageComparisonResultsListener superclass ::JObject
} else {
oo::class create ::ImageComparisonResultsListener {
    superclass ::JObject
}
}

oo::define ::ImageComparisonResultsListener {
    method initDefaults_ImageComparisonResultsListener {} {
    }
    method initFields_ImageComparisonResultsListener {} {
        return
    }
    

    method onImageComparisonResultsEvent {imageComparisonResultsEvent} {
        ::error [jexception AbstractMethodError onImageComparisonResultsEvent]
    }
}
jregisterclass {org.allbinary.media.image.comparison.ImageComparisonResultsListener} ::ImageComparisonResultsListener {::BasicEventListenerInterface}

namespace eval ::ImageComparisonResultsListener {
}


