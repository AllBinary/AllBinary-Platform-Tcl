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
# package org.allbinary.logic.visual.transform.data

if {[info object isa class ::TransformDocumentInterface]} {
    oo::define ::TransformDocumentInterface superclass ::JObject
} else {
oo::class create ::TransformDocumentInterface {
    superclass ::JObject
}
}

oo::define ::TransformDocumentInterface {
    method initDefaults_TransformDocumentInterface {} {
    }
    method initFields_TransformDocumentInterface {} {
        return
    }
    

    method getBaseNode {} {
        ::error [jexception AbstractMethodError getBaseNode]
    }
    

    method getDoc {} {
        ::error [jexception AbstractMethodError getDoc]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.data.TransformDocumentInterface} ::TransformDocumentInterface

namespace eval ::TransformDocumentInterface {
}


