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
# package org.allbinary.logic.visual.dhtml.html.head.meta

if {[info object isa class ::HtmlMetaAttributeDataFactory]} {
    oo::define ::HtmlMetaAttributeDataFactory superclass ::JObject
} else {
oo::class create ::HtmlMetaAttributeDataFactory {
    superclass ::JObject
}
}

oo::define ::HtmlMetaAttributeDataFactory {
    method initDefaults_HtmlMetaAttributeDataFactory {} {
        my variable NAME HTTP_EQUIV CONTENT
        set NAME {}
        set HTTP_EQUIV {}
        set CONTENT {}
    }
    method initFields_HtmlMetaAttributeDataFactory {} {
        my jset NAME [::HtmlMetaAttributeData new 0 "HTMLMETA_ATTRIBUTE_NAME"]
        my jset HTTP_EQUIV [::HtmlMetaAttributeData new 1 "HTMLMETA_ATTRIBUTE_HTTPEQUIV"]
        my jset CONTENT [::HtmlMetaAttributeData new 2 "HTMLMETA_ATTRIBUTE_CONTENT"]
        return
    }
    
    
    constructor {} {
        my initDefaults_HtmlMetaAttributeDataFactory
        next
        my initFields_HtmlMetaAttributeDataFactory
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory} ::HtmlMetaAttributeDataFactory

namespace eval ::HtmlMetaAttributeDataFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HtmlMetaAttributeDataFactory new]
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
        return [::HtmlMetaAttributeDataFactory::staticGet_instance]
    }
}


