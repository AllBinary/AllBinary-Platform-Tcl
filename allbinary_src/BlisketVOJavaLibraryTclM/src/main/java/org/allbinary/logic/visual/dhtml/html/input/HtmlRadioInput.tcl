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

if {[info object isa class ::HtmlRadioInput]} {
    oo::define ::HtmlRadioInput superclass ::HtmlValueInput
} else {
oo::class create ::HtmlRadioInput {
    superclass ::HtmlValueInput
}
}

oo::define ::HtmlRadioInput {
    method initDefaults_HtmlRadioInput {} {
        my variable CHECKED
        set CHECKED {}
    }
    method initFields_HtmlRadioInput {} {
        my jset CHECKED "checked"
        return
    }
    
    constructor {before name value after} {
        my initDefaults_HtmlRadioInput
        next $before [[::HtmlInputData::getInstance] jget RADIO] $name $value $after
        my initFields_HtmlRadioInput
    }
    

    method setSelected {} {
        my [jsupermethod [self class] addAttribute] [my jget CHECKED] [[::BooleanFactory::getInstance] jget TRUE_STRING]
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlRadioInput} ::HtmlRadioInput

namespace eval ::HtmlRadioInput {
}


