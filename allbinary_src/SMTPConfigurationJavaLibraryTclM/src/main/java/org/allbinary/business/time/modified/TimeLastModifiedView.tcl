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
# package org.allbinary.business.time.modified

if {[info object isa class ::TimeLastModifiedView]} {
    oo::define ::TimeLastModifiedView superclass ::JObject
} else {
oo::class create ::TimeLastModifiedView {
    superclass ::JObject
}
}

oo::define ::TimeLastModifiedView {
    method initDefaults_TimeLastModifiedView {} {
        my variable timeLastModified
        set timeLastModified {}
    }
    method initFields_TimeLastModifiedView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_TimeLastModifiedView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {TimeLastModified}]} {
                lassign $jctorArgs timeLastModified
                lappend jctorCalls [list jctor_TimeLastModifiedView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TimeLastModifiedView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching TimeLastModifiedView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TimeLastModifiedView_1 {timeLastModified} {
        my setTimeLastModified $timeLastModified
    }
    
    method jctor_TimeLastModifiedView_2 {node} {
        my setTimeLastModified [::TimeLastModified new [::DomNodeHelper::getTextNodeValue $node]]
    }
    

    method toXmlNode {document} {
        return [::ModDomHelper::createTextNode $document [[::EntryData::getInstance] jget TIMECREATED] [jstr [my getTimeLastModified]]]
    }
    

    method getTimeLastModified {} {
        return [my jget timeLastModified]
    }
    

    method setTimeLastModified {timeLastModified} {
        my jset timeLastModified $timeLastModified
    }
}
jregisterclass {org.allbinary.business.time.modified.TimeLastModifiedView} ::TimeLastModifiedView {::DomNodeInterface}

namespace eval ::TimeLastModifiedView {
}


