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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlValueInput}

if {[info object isa class ::HtmlLengthInput]} {
    oo::define ::HtmlLengthInput superclass ::HtmlValueInput
} else {
oo::class create ::HtmlLengthInput {
    superclass ::HtmlValueInput
}
}

oo::define ::HtmlLengthInput {
    method initDefaults_HtmlLengthInput {} {
        my variable MAXLENGTH SIZE length size
        set MAXLENGTH {}
        set SIZE {}
        set length {}
        set size {}
    }
    method initFields_HtmlLengthInput {} {
        my jset MAXLENGTH "MAXLENGTH"
        my jset SIZE "SIZE"
        
        
        return
    }
    
    constructor {before type name value after} {
        my initDefaults_HtmlLengthInput
        next $before $type $name $value $after
        my initFields_HtmlLengthInput
    }
    

    method setMaxLength {length} {
        my jset length [jstringfrom [jstr $length]]
        my addAttribute [my jget MAXLENGTH] [my jget length]
    }
    

    method setSize {size} {
        my jset size [jstringfrom [jstr $size]]
        my addAttribute [my jget MAXLENGTH] [my jget size]
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlLengthInput} ::HtmlLengthInput

namespace eval ::HtmlLengthInput {
}


