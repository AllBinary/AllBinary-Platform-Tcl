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
# package org.allbinary.logic.visual.dhtml.html

if {[info object isa class ::HtmlForm]} {
    oo::define ::HtmlForm superclass ::JObject
} else {
oo::class create ::HtmlForm {
    superclass ::JObject
}
}

oo::define ::HtmlForm {
    method initDefaults_HtmlForm {} {
        my variable FORMBEGIN END FORMEND ACTION GET POST METHODS METHOD method action inputs
        set FORMBEGIN {}
        set END {}
        set FORMEND {}
        set ACTION {}
        set GET {}
        set POST {}
        set METHODS {}
        set METHOD {}
        set method {}
        set action {}
        set inputs {}
    }
    method initFields_HtmlForm {} {
        my jset FORMBEGIN "<form "
        my jset END ">"
        my jset FORMEND "</form>"
        my jset ACTION "ACTION=\""
        my jset GET "GET\""
        my jset POST "POST\""
        my jset METHODS [jarrayfrom [list [my jget GET] [my jget POST]] {ClassOrInterfaceType}]
        my jset METHOD "METHOD=\""
        
        
        
        return
    }
    
    constructor {action} {
        my initDefaults_HtmlForm
        next
        my initFields_HtmlForm
        my jset action $action
        my jset inputs [::BasicArrayListD new]
    }
    

    method setPost {} {
        my jset method [my jget POST]
    }
    

    method setGet {} {
        my jset method [my jget GET]
    }
    

    method addInput {htmlInput} {
        [my jget inputs] add $htmlInput
    }
    

    method addTable {htmlTable} {
        [my jget inputs] add $htmlTable
    }
    

    method toString {} {
        set stringUtil [::StringUtil::getInstance]
        set result [$stringUtil jget EMPTY_STRING]
        set inputArray [[my jget inputs] toArray]
        set inputSize [$inputArray length]
        set result [my jget FORMBEGIN]
        set result [string cat $result [jstr [my jget METHOD]]]
        set result [string cat $result [jstr [my jget method]]]
        set result [string cat $result [jstr "\" "]]
        set result [string cat $result [jstr [my jget ACTION]]]
        set result [string cat $result [jstr [my jget action]]]
        set result [string cat $result [jstr "\" "]]
        set result [string cat $result [jstr [my jget END]]]
        for {set i 0} {[expr {$i < $inputSize}]} {jpostincr i 1} {
            set result [string cat $result [jstr [jstr [$inputArray get $i]]]]
            set result [string cat $result [jstr " "]]
        }
        set result [string cat $result [jstr [my jget FORMEND]]]
        return $result
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.HtmlForm} ::HtmlForm

namespace eval ::HtmlForm {
}


