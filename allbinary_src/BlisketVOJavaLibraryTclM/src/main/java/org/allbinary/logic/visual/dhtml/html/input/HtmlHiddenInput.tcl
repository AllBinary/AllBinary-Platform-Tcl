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

if {[info object isa class ::HtmlHiddenInput]} {
    oo::define ::HtmlHiddenInput superclass ::JObject
} else {
oo::class create ::HtmlHiddenInput {
    superclass ::JObject
}
}

oo::define ::HtmlHiddenInput {
    method initDefaults_HtmlHiddenInput {} {
    }
    method initFields_HtmlHiddenInput {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.input.HtmlHiddenInput} ::HtmlHiddenInput

namespace eval ::HtmlHiddenInput {
}


