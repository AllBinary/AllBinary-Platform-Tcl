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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AllBinaryEventObject}

if {[info object isa class ::ImageComparisonSearchResultsEvent]} {
    oo::define ::ImageComparisonSearchResultsEvent superclass ::AllBinaryEventObject
} else {
oo::class create ::ImageComparisonSearchResultsEvent {
    superclass ::AllBinaryEventObject
}
}

oo::define ::ImageComparisonSearchResultsEvent {
    method initDefaults_ImageComparisonSearchResultsEvent {} {
        my variable imageComparisonSearch
        set imageComparisonSearch {}
    }
    method initFields_ImageComparisonSearchResultsEvent {} {
        
        return
    }
    
    constructor {anyType imageComparisonSearch} {
        my initDefaults_ImageComparisonSearchResultsEvent
        next $anyType
        my setImageComparisonSearch $imageComparisonSearch
    }
    

    method getImageComparisonSearch {} {
        return [my jget imageComparisonSearch]
    }
    

    method setImageComparisonSearch {imageComparisonSearch} {
        my jset imageComparisonSearch $imageComparisonSearch
    }
}
jregisterclass {org.allbinary.media.image.search.ImageComparisonSearchResultsEvent} ::ImageComparisonSearchResultsEvent

namespace eval ::ImageComparisonSearchResultsEvent {
}


