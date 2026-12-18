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
# package org.allbinary.business.user

if {[info object isa class ::UserDomNode]} {
    oo::define ::UserDomNode superclass ::JObject
} else {
oo::class create ::UserDomNode {
    superclass ::JObject
}
}

oo::define ::UserDomNode {
    method initDefaults_UserDomNode {} {
        my variable dataMappingInterface
        set dataMappingInterface {}
    }
    method initFields_UserDomNode {} {
        
        return
    }
    
    constructor {dataMappingInterface} {
        my initDefaults_UserDomNode
        next
        my jset dataMappingInterface $dataMappingInterface
    }
    

    method toXmlNode {document} {
        set EMPTY_STRING [[::StringUtil::getInstance] jget EMPTY_STRING]
        set hashMap [[my jget dataMappingInterface] toHashMap]
        $hashMap put [[::EntryData::getInstance] jget LASTMODIFIED] $EMPTY_STRING
        $hashMap put [[::EntryData::getInstance] jget ENCRYPTION] $EMPTY_STRING
        $hashMap put [::UserData::staticGet_PASSWORD] $EMPTY_STRING
        return [::ModDomHelper::createNameValueNodes $document [::UserData::staticGet_NAME] $hashMap]
    }
    

    method toXmlDoc {} {
        return {}
    }
    

    method view {} {
        return {}
    }
}
jregisterclass {org.allbinary.business.user.UserDomNode} ::UserDomNode {::DomNodeInterface}

namespace eval ::UserDomNode {
}


