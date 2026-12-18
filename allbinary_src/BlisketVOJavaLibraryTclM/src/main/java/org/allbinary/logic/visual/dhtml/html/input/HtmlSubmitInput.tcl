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

if {[info object isa class ::HtmlSubmitInput]} {
    oo::define ::HtmlSubmitInput superclass ::HtmlValueInput
} else {
oo::class create ::HtmlSubmitInput {
    superclass ::HtmlValueInput
}
}

oo::define ::HtmlSubmitInput {
    method initDefaults_HtmlSubmitInput {} {
    }
    method initFields_HtmlSubmitInput {} {
        return
    }
    
    constructor {before name value after} {
        next $before [[::HtmlInputData::getInstance] jget SUBMIT] $name $value $after
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlSubmitInput} ::HtmlSubmitInput

namespace eval ::HtmlSubmitInput {
}


