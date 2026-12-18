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

if {[info object isa class ::HtmlPasswordInput]} {
    oo::define ::HtmlPasswordInput superclass ::HtmlLengthInput
} else {
oo::class create ::HtmlPasswordInput {
    superclass ::HtmlLengthInput
}
}

oo::define ::HtmlPasswordInput {
    method initDefaults_HtmlPasswordInput {} {
    }
    method initFields_HtmlPasswordInput {} {
        return
    }
    
    constructor {before name value after} {
        next $before [[::HtmlInputData::getInstance] jget PASSWORD] $name $value $after
        my setSize 32
        my setMaxLength 128
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlPasswordInput} ::HtmlPasswordInput

namespace eval ::HtmlPasswordInput {
}


