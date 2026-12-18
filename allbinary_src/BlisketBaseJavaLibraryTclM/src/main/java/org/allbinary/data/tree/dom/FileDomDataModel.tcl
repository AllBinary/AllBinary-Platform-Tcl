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
# package org.allbinary.data.tree.dom

if {[info object isa class ::FileDomDataModel]} {
    oo::define ::FileDomDataModel superclass ::JObject
} else {
oo::class create ::FileDomDataModel {
    superclass ::JObject
}
}

oo::define ::FileDomDataModel {
    method initDefaults_FileDomDataModel {} {
        my variable file
        set file {}
    }
    method initFields_FileDomDataModel {} {
        
        return
    }
    
    constructor {file} {
        my initDefaults_FileDomDataModel
        next
        my jset file $file
    }
    

    method toXmlNode {document} {
        set tableMappingInterface [::FileTableMapping new [my jget file]]
        set hashMap [$tableMappingInterface toHashMap]
        return [::ModDomHelper::createNodeWithValueNodes $document "file" $hashMap]
    }
}
jregisterclass {org.allbinary.data.tree.dom.FileDomDataModel} ::FileDomDataModel {::DomNodeInterface}

namespace eval ::FileDomDataModel {
}


