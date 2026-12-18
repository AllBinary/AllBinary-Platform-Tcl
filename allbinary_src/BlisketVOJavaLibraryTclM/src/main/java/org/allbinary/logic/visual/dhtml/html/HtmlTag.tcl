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

if {[info object isa class ::HtmlTag]} {
    oo::define ::HtmlTag superclass ::JObject
} else {
oo::class create ::HtmlTag {
    superclass ::JObject
}
}

oo::define ::HtmlTag {
    method initDefaults_HtmlTag {} {
        my variable otherAttributes
        set otherAttributes {}
    }
    method initFields_HtmlTag {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_HtmlTag
        next
        my jset otherAttributes [[::StdUtil::getInstance] createHashMap]
    }
    

    method addAttribute {key value} {
        [my jget otherAttributes] put $key $value
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.HtmlTag} ::HtmlTag

namespace eval ::HtmlTag {
}


