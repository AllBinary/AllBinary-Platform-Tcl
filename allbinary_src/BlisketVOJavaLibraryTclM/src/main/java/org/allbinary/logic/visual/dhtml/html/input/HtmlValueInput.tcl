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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlInput}

if {[info object isa class ::HtmlValueInput]} {
    oo::define ::HtmlValueInput superclass ::HtmlInput
} else {
oo::class create ::HtmlValueInput {
    superclass ::HtmlInput
}
}

oo::define ::HtmlValueInput {
    method initDefaults_HtmlValueInput {} {
        my variable value VALUE
        set value {}
        set VALUE {}
    }
    method initFields_HtmlValueInput {} {
        
        my jset VALUE "VALUE"
        return
    }
    
    constructor {before type name value after} {
        my initDefaults_HtmlValueInput
        next $before $type $name $after
        my initFields_HtmlValueInput
        set stringUtil [::StringUtil::getInstance]
        my jset value [$stringUtil jget EMPTY_STRING]
        my addAttribute [my jget VALUE] $value
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput} ::HtmlValueInput

namespace eval ::HtmlValueInput {
}


