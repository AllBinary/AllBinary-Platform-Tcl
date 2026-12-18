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
# package org.allbinary.data.tree.dom.document.mapping

if {[info object isa class ::DomDocumentMappingInterface]} {
    oo::define ::DomDocumentMappingInterface superclass ::JObject
} else {
oo::class create ::DomDocumentMappingInterface {
    superclass ::JObject
}
}

oo::define ::DomDocumentMappingInterface {
    method initDefaults_DomDocumentMappingInterface {} {
    }
    method initFields_DomDocumentMappingInterface {} {
        return
    }
    

    method toXmlDoc {} {
        ::error [jexception AbstractMethodError toXmlDoc]
    }
}
jregisterclass {org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface} ::DomDocumentMappingInterface

namespace eval ::DomDocumentMappingInterface {
}


