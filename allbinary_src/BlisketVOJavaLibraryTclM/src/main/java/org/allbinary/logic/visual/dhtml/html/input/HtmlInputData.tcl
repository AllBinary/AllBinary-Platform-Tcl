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
# package org.allbinary.logic.visual.dhtml.html.input

if {[info object isa class ::HtmlInputData]} {
    oo::define ::HtmlInputData superclass ::JObject
} else {
oo::class create ::HtmlInputData {
    superclass ::JObject
}
}

oo::define ::HtmlInputData {
    method initDefaults_HtmlInputData {} {
        my variable TEXT RADIO CHECKBOX HIDDEN IMAGE PASSWORD RESET SUBMIT TYPES
        set TEXT {}
        set RADIO {}
        set CHECKBOX {}
        set HIDDEN {}
        set IMAGE {}
        set PASSWORD {}
        set RESET {}
        set SUBMIT {}
        set TYPES {}
    }
    method initFields_HtmlInputData {} {
        my jset TEXT "text"
        my jset RADIO "radio"
        my jset CHECKBOX "checkbox"
        my jset HIDDEN "hidden"
        my jset IMAGE "image"
        my jset PASSWORD "password"
        my jset RESET "reset"
        my jset SUBMIT "submit"
        my jset TYPES [jarrayfrom [list [my jget TEXT] [my jget RADIO] [my jget CHECKBOX] [my jget HIDDEN] [my jget IMAGE] [my jget PASSWORD] [my jget RADIO] [my jget RESET] [my jget SUBMIT]] {ClassOrInterfaceType}]
        return
    }

    constructor {} {
        my initDefaults_HtmlInputData
        next
        my initFields_HtmlInputData
    }
    
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlInputData} ::HtmlInputData

namespace eval ::HtmlInputData {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::HtmlInputData new]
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
        return [::HtmlInputData::staticGet_instance]
    }
}


