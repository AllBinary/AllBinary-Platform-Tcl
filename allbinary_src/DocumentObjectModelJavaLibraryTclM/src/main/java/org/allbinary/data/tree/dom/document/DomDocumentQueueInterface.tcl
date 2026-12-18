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
# package org.allbinary.data.tree.dom.document

if {[info object isa class ::DomDocumentQueueInterface]} {
    oo::define ::DomDocumentQueueInterface superclass ::JObject
} else {
oo::class create ::DomDocumentQueueInterface {
    superclass ::JObject
}
}

oo::define ::DomDocumentQueueInterface {
    method initDefaults_DomDocumentQueueInterface {} {
    }
    method initFields_DomDocumentQueueInterface {} {
        return
    }
    

    method offer {domDocumentMappingInterface} {
        ::error [jexception AbstractMethodError offer]
    }
    

    method remove {} {
        ::error [jexception AbstractMethodError remove]
    }
}
jregisterclass {org.allbinary.data.tree.dom.document.DomDocumentQueueInterface} ::DomDocumentQueueInterface

namespace eval ::DomDocumentQueueInterface {
}


