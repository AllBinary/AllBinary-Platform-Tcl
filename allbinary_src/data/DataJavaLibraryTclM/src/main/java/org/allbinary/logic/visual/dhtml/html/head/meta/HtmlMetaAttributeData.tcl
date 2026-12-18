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

if {[info object isa class ::HtmlMetaAttributeData]} {
    oo::define ::HtmlMetaAttributeData superclass ::JObject
} else {
oo::class create ::HtmlMetaAttributeData {
    superclass ::JObject
}
}

oo::define ::HtmlMetaAttributeData {
    method initDefaults_HtmlMetaAttributeData {} {
        my variable id name
        set id 0
        set name {}
    }
    method initFields_HtmlMetaAttributeData {} {
        
        
        return
    }
    
    constructor {id value} {
        my initDefaults_HtmlMetaAttributeData
        next
        my jset name $value
        my jset id $id
    }
    

    method equals {htmlMetaAttributeData} {
        if {[expr {[$htmlMetaAttributeData jget id] == [my jget id]}]} {
            return true
        } else {
            return false
        }
    }
    

    method toString {} {
        return [my jget name]
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData} ::HtmlMetaAttributeData

namespace eval ::HtmlMetaAttributeData {
}


