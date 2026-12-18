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
# package org.allbinary.globals

if {[info object isa class ::UrlGlobalsView]} {
    oo::define ::UrlGlobalsView superclass ::JObject
} else {
oo::class create ::UrlGlobalsView {
    superclass ::JObject
}
}

oo::define ::UrlGlobalsView {
    method initDefaults_UrlGlobalsView {} {
    }
    method initFields_UrlGlobalsView {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method toXmlNode {document} {
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [::UrlGlobalsData::staticGet_WEBAPPPATH] [[::::staticGet_URLGLOBALS] getWebappPath]
        set node [::ModDomHelper::createNameValueNodes $document [::UrlGlobalsData::staticGet_NAME] $hashMap]
        return $node
    }
}
jregisterclass {org.allbinary.globals.UrlGlobalsView} ::UrlGlobalsView {::DomNodeInterface}

namespace eval ::UrlGlobalsView {
}


