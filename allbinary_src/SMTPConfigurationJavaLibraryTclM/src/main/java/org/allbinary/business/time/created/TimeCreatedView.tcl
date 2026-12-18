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
# package org.allbinary.business.time.created

if {[info object isa class ::TimeCreatedView]} {
    oo::define ::TimeCreatedView superclass ::JObject
} else {
oo::class create ::TimeCreatedView {
    superclass ::JObject
}
}

oo::define ::TimeCreatedView {
    method initDefaults_TimeCreatedView {} {
        my variable timeCreated
        set timeCreated {}
    }
    method initFields_TimeCreatedView {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_TimeCreatedView
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {TimeCreated}]} {
                lassign $jctorArgs timeCreated
                lappend jctorCalls [list jctor_TimeCreatedView_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_TimeCreatedView_2 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching TimeCreatedView constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TimeCreatedView_1 {timeCreated} {
        my setTimeCreated $timeCreated
    }
    
    method jctor_TimeCreatedView_2 {node} {
        my setTimeCreated [::TimeCreated new [::DomNodeHelper::getTextNodeValue $node]]
    }
    

    method toXmlNode {document} {
        return [::ModDomHelper::createTextNode $document [[::EntryData::getInstance] jget TIMECREATED] [jstr [my getTimeCreated]]]
    }
    

    method getTimeCreated {} {
        return [my jget timeCreated]
    }
    

    method setTimeCreated {timeCreated} {
        my jset timeCreated $timeCreated
    }
}
jregisterclass {org.allbinary.business.time.created.TimeCreatedView} ::TimeCreatedView {::DomNodeInterface}

namespace eval ::TimeCreatedView {
}


