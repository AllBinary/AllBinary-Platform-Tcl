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

if {[info object isa class ::HtmlButton]} {
    oo::define ::HtmlButton superclass ::JObject
} else {
oo::class create ::HtmlButton {
    superclass ::JObject
}
}

oo::define ::HtmlButton {
    method initDefaults_HtmlButton {} {
    }
    method initFields_HtmlButton {} {
        return
    }
    
    constructor {} {
        next
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.HtmlButton} ::HtmlButton

namespace eval ::HtmlButton {
}


