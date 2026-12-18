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

if {[info object isa class ::HtmlMetaAttributeValuesData]} {
    oo::define ::HtmlMetaAttributeValuesData superclass ::JObject
} else {
oo::class create ::HtmlMetaAttributeValuesData {
    superclass ::JObject
}
}

oo::define ::HtmlMetaAttributeValuesData {
    method initDefaults_HtmlMetaAttributeValuesData {} {
        my variable ABSTRACT DESCRIPTION KEYWORDS
        set ABSTRACT {}
        set DESCRIPTION {}
        set KEYWORDS {}
    }
    method initFields_HtmlMetaAttributeValuesData {} {
        my jset ABSTRACT "abstract"
        my jset DESCRIPTION "description"
        my jset KEYWORDS "keywords"
        return
    }
    
    
    constructor {} {
        my initDefaults_HtmlMetaAttributeValuesData
        next
        my initFields_HtmlMetaAttributeValuesData
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData} ::HtmlMetaAttributeValuesData

namespace eval ::HtmlMetaAttributeValuesData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HtmlMetaAttributeValuesData new]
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
        return [::HtmlMetaAttributeValuesData::staticGet_instance]
    }
}


