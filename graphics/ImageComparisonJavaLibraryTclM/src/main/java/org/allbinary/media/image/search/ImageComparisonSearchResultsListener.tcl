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
# package org.allbinary.media.image.search

if {[info object isa class ::ImageComparisonSearchResultsListener]} {
    oo::define ::ImageComparisonSearchResultsListener superclass ::JObject
} else {
oo::class create ::ImageComparisonSearchResultsListener {
    superclass ::JObject
}
}

oo::define ::ImageComparisonSearchResultsListener {
    method initDefaults_ImageComparisonSearchResultsListener {} {
    }
    method initFields_ImageComparisonSearchResultsListener {} {
        return
    }
    

    method onImageComparisonResultsEvent {imageComparisonSearchResultsEvent} {
        ::error [jexception AbstractMethodError onImageComparisonResultsEvent]
    }
}
jregisterclass {org.allbinary.media.image.search.ImageComparisonSearchResultsListener} ::ImageComparisonSearchResultsListener {::BasicEventListenerInterface}

namespace eval ::ImageComparisonSearchResultsListener {
}


