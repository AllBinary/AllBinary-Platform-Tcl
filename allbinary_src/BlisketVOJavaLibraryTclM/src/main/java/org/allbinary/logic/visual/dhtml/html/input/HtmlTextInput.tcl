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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlLengthInput}

if {[info object isa class ::HtmlTextInput]} {
    oo::define ::HtmlTextInput superclass ::HtmlLengthInput
} else {
oo::class create ::HtmlTextInput {
    superclass ::HtmlLengthInput
}
}

oo::define ::HtmlTextInput {
    method initDefaults_HtmlTextInput {} {
    }
    method initFields_HtmlTextInput {} {
        return
    }
    
    constructor {before name value after} {
        next $before [[::HtmlInputData::getInstance] jget TEXT] $name $value $after
        my setSize 19
        my setMaxLength 60
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlTextInput} ::HtmlTextInput

namespace eval ::HtmlTextInput {
}


