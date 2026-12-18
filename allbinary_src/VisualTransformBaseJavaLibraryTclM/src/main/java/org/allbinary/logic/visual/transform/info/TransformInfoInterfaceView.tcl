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
# package org.allbinary.logic.visual.transform.info

if {[info object isa class ::TransformInfoInterfaceView]} {
    oo::define ::TransformInfoInterfaceView superclass ::JObject
} else {
oo::class create ::TransformInfoInterfaceView {
    superclass ::JObject
}
}

oo::define ::TransformInfoInterfaceView {
    method initDefaults_TransformInfoInterfaceView {} {
        my variable transformInfoInterface
        set transformInfoInterface {}
    }
    method initFields_TransformInfoInterfaceView {} {
        
        return
    }
    
    constructor {transformInfoInterface} {
        my initDefaults_TransformInfoInterfaceView
        next
        my jset transformInfoInterface $transformInfoInterface
    }
    

    method toXmlNode {document} {
        return [::ModDomHelper::createNameValueNodes $document [[::TransformInfoData::getInstance] jget NAME] [[my jget transformInfoInterface] toHashMap]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView} ::TransformInfoInterfaceView {::DomNodeInterface}

namespace eval ::TransformInfoInterfaceView {
}


