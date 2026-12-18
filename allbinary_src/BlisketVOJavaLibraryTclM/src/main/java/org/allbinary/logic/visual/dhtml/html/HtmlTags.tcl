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

if {[info object isa class ::HtmlTags]} {
    oo::define ::HtmlTags superclass ::JObject
} else {
oo::class create ::HtmlTags {
    superclass ::JObject
}
}

oo::define ::HtmlTags {
    method initDefaults_HtmlTags {} {
        my variable htmlTagVector
        set htmlTagVector {}
    }
    method initFields_HtmlTags {} {
        
        return
    }
    
    constructor {} {
        my initDefaults_HtmlTags
        next
        my jset htmlTagVector [::BasicArrayListD new]
    }
    

    method get {index} {
        return [[my jget htmlTagVector] get $index]
    }
    

    method add {htmlTag} {
        [my jget htmlTagVector] add $htmlTag
    }
    

    method size {} {
        return [[my jget htmlTagVector] size]
    }
}
jregisterclass {org.allbinary.logic.visual.dhtml.html.HtmlTags} ::HtmlTags

namespace eval ::HtmlTags {
}


