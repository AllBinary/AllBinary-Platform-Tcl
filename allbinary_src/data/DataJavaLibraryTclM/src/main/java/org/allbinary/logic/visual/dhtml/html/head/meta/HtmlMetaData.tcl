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

if {[info object isa class ::HtmlMetaData]} {
    oo::define ::HtmlMetaData superclass ::JObject
} else {
oo::class create ::HtmlMetaData {
    superclass ::JObject
}
}

oo::define ::HtmlMetaData {
    method initDefaults_HtmlMetaData {} {
        my variable NAME LABEL VALUE
        set NAME {}
        set LABEL {}
        set VALUE {}
    }
    method initFields_HtmlMetaData {} {
        my jset NAME "HTMLMETA_NAME"
        my jset LABEL "HTMLMETA_LABEL"
        my jset VALUE "meta"
        return
    }
    
    constructor {} {
        my initDefaults_HtmlMetaData
        next
        my initFields_HtmlMetaData
    }
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData} ::HtmlMetaData

namespace eval ::HtmlMetaData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HtmlMetaData new]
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
        return [::HtmlMetaData::staticGet_instance]
    }
}


