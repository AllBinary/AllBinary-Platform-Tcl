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
# package org.allbinary.logic.visual.transform.data
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformHttpRequestDocument}

if {[info object isa class ::TransformStoreDocument]} {
    oo::define ::TransformStoreDocument superclass ::TransformHttpRequestDocument
} else {
oo::class create ::TransformStoreDocument {
    superclass ::TransformHttpRequestDocument
}
}

oo::define ::TransformStoreDocument {
    method initDefaults_TransformStoreDocument {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformStoreDocument {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_TransformStoreDocument
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs pageContext weblisketSession
                lappend jctorCalls [list jctor_TransformStoreDocument_1 {*}$jctorArgs]
                next $pageContext $weblisketSession
                my initFields_TransformStoreDocument
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs searchRequest
                lappend jctorCalls [list jctor_TransformStoreDocument_2 {*}$jctorArgs]
                next $searchRequest
                my initFields_TransformStoreDocument
                break
            }
            ::error "No matching TransformStoreDocument constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformStoreDocument_1 {pageContext weblisketSession} {
        
        try {
            set storeName [$weblisketSession getStoreName]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
                [my jget logUtil] putF [string cat "Using Session StoreName: " $storeName] [self] [[my jget commonStrings] jget CONSTRUCTOR]
            }
            [my getBaseNode] appendChild [[::StoreFrontViewFactory::getInstance $storeName] toXmlNode [my getDoc]]
            [my getBaseNode] appendChild [[::RequestParams new [$pageContext getRequest]] toXmlNode [my getDoc]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
    }
    
    method jctor_TransformStoreDocument_2 {searchRequest} {
        
        try {
            [my getBaseNode] appendChild [[::StoreFrontViewFactory::getInstance [[$searchRequest getStoreFront] getName]] toXmlNode [my getDoc]]
            [my getBaseNode] appendChild [[$searchRequest getParams] getParamsNode [my getDoc]]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEWERROR]]} {
                [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
            }
            ::error $e
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.data.TransformStoreDocument} ::TransformStoreDocument

namespace eval ::TransformStoreDocument {
}


