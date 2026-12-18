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
# package org.allbinary.logic.visual.transform.info.objectConfig

if {[info object isa class ::TransformInfoObjectConfigInterface]} {
    oo::define ::TransformInfoObjectConfigInterface superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigInterface {
    method initDefaults_TransformInfoObjectConfigInterface {} {
    }
    method initFields_TransformInfoObjectConfigInterface {} {
        return
    }
    

    method containsView {transformInfoInterface} {
        ::error [jexception AbstractMethodError containsView]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getTransformsGroup {group} {
        ::error [jexception AbstractMethodError getTransformsGroup]
    }
    

    method getTransforms {} {
        ::error [jexception AbstractMethodError getTransforms]
    }
    

    method getParentTransforms {} {
        ::error [jexception AbstractMethodError getParentTransforms]
    }
    

    method getGroupTransforms {} {
        ::error [jexception AbstractMethodError getGroupTransforms]
    }
    

    method getOutputTypeName {} {
        ::error [jexception AbstractMethodError getOutputTypeName]
    }
    

    method setOutputTypeName {value} {
        ::error [jexception AbstractMethodError setOutputTypeName]
    }
    

    method getInputOutputTypeName {} {
        ::error [jexception AbstractMethodError getInputOutputTypeName]
    }
    

    method getInputOutputTypeFile {} {
        ::error [jexception AbstractMethodError getInputOutputTypeFile]
    }
    

    method getImportUriPath {} {
        ::error [jexception AbstractMethodError getImportUriPath]
    }
    

    method toString {} {
        ::error [jexception AbstractMethodError toString]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface} ::TransformInfoObjectConfigInterface {::DomDocumentMappingInterface}

namespace eval ::TransformInfoObjectConfigInterface {
}


