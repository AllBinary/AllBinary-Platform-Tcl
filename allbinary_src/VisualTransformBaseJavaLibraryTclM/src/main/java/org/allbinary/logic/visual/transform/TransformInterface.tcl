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
# package org.allbinary.logic.visual.transform

if {[info object isa class ::TransformInterface]} {
    oo::define ::TransformInterface superclass ::JObject
} else {
oo::class create ::TransformInterface {
    superclass ::JObject
}
}

oo::define ::TransformInterface {
    method initDefaults_TransformInterface {} {
    }
    method initFields_TransformInterface {} {
        return
    }
    

    method getTypeId {} {
        ::error [jexception AbstractMethodError getTypeId]
    }
    

    method setTransformDocumentInterface {viewDocumentInterface} {
        ::error [jexception AbstractMethodError setTransformDocumentInterface]
    }
    

    method getTransformDocumentInterface {} {
        ::error [jexception AbstractMethodError getTransformDocumentInterface]
    }
    

    method view {} {
        ::error [jexception AbstractMethodError view]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.TransformInterface} ::TransformInterface {::DomDocumentMappingInterface ::CompositeTransformInfoInterface}

namespace eval ::TransformInterface {
}


