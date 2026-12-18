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

if {[info object isa class ::HtmlMetaAttributesData]} {
    oo::define ::HtmlMetaAttributesData superclass ::JObject
} else {
oo::class create ::HtmlMetaAttributesData {
    superclass ::JObject
}
}

oo::define ::HtmlMetaAttributesData {
    method initDefaults_HtmlMetaAttributesData {} {
        my variable NAME_VALUE HTTP_EQUIV_VALUE
        set NAME_VALUE {}
        set HTTP_EQUIV_VALUE {}
    }
    method initFields_HtmlMetaAttributesData {} {
        my jset NAME_VALUE "name"
        my jset HTTP_EQUIV_VALUE "http-equiv"
        return
    }
    
    
    constructor {} {
        my initDefaults_HtmlMetaAttributesData
        next
        my initFields_HtmlMetaAttributesData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributesData} ::HtmlMetaAttributesData

namespace eval ::HtmlMetaAttributesData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HtmlMetaAttributesData new]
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
        return [::HtmlMetaAttributesData::staticGet_instance]
    }
}


