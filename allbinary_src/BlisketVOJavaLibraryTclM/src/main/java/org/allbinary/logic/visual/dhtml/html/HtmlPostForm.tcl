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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::HtmlForm}

if {[info object isa class ::HtmlPostForm]} {
    oo::define ::HtmlPostForm superclass ::HtmlForm
} else {
oo::class create ::HtmlPostForm {
    superclass ::HtmlForm
}
}

oo::define ::HtmlPostForm {
    method initDefaults_HtmlPostForm {} {
    }
    method initFields_HtmlPostForm {} {
        return
    }
    
    constructor {action} {
        next $action
        my setPost
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.HtmlPostForm} ::HtmlPostForm

namespace eval ::HtmlPostForm {
}


