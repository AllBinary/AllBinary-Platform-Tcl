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
# package org.allbinary.logic.visual.dhtml.html.table

if {[info object isa class ::HtmlTableData]} {
    oo::define ::HtmlTableData superclass ::JObject
} else {
oo::class create ::HtmlTableData {
    superclass ::JObject
}
}

oo::define ::HtmlTableData {
    method initDefaults_HtmlTableData {} {
        my variable LEFT RIGHT NONE TOP BOTTOM TOPBOT SIDES ALL BORDERED BASIC ROWS FRAMES
        set LEFT {}
        set RIGHT {}
        set NONE {}
        set TOP {}
        set BOTTOM {}
        set TOPBOT {}
        set SIDES {}
        set ALL {}
        set BORDERED {}
        set BASIC {}
        set ROWS {}
        set FRAMES {}
    }
    method initFields_HtmlTableData {} {
        my jset LEFT [[::CommonStrings::getInstance] jget LEFT]
        my jset RIGHT [[::CommonStrings::getInstance] jget RIGHT]
        my jset NONE "none"
        my jset TOP "top"
        my jset BOTTOM "bottom"
        my jset TOPBOT "topbot"
        my jset SIDES "sides"
        my jset ALL "all"
        my jset BORDERED "border"
        my jset BASIC "basic"
        my jset ROWS "rows"
        my jset FRAMES [jarrayfrom [list [my jget NONE] [my jget TOP] [my jget BOTTOM] [my jget TOPBOT] [my jget SIDES] [my jget ALL] [my jget BORDERED]] {ClassOrInterfaceType}]
        return
    }

    constructor {} {
        my initDefaults_HtmlTableData
        next
        my initFields_HtmlTableData
    }
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.table.HtmlTableData} ::HtmlTableData

namespace eval ::HtmlTableData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HtmlTableData new]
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
        return [::HtmlTableData::staticGet_instance]
    }
}


