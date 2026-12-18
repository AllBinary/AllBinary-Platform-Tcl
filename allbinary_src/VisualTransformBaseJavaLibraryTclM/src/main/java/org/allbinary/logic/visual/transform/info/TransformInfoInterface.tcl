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

if {[info object isa class ::TransformInfoInterface]} {
    oo::define ::TransformInfoInterface superclass ::JObject
} else {
oo::class create ::TransformInfoInterface {
    superclass ::JObject
}
}

oo::define ::TransformInfoInterface {
    method initDefaults_TransformInfoInterface {} {
    }
    method initFields_TransformInfoInterface {} {
        return
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
    

    method override {hashMap} {
        ::error [jexception AbstractMethodError override]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method setStoreName {value} {
        ::error [jexception AbstractMethodError setStoreName]
    }
    

    method getStoreName {} {
        ::error [jexception AbstractMethodError getStoreName]
    }
    

    method getObjectFile {} {
        ::error [jexception AbstractMethodError getObjectFile]
    }
    

    method getObject {} {
        ::error [jexception AbstractMethodError getObject]
    }
    

    method getTemplateFilePath {} {
        ::error [jexception AbstractMethodError getTemplateFilePath]
    }
    

    method getTemplateFile {} {
        ::error [jexception AbstractMethodError getTemplateFile]
    }
    

    method getTemplate {} {
        ::error [jexception AbstractMethodError getTemplate]
    }
    

    method getDataFilePath {} {
        ::error [jexception AbstractMethodError getDataFilePath]
    }
    

    method getDataFile {} {
        ::error [jexception AbstractMethodError getDataFile]
    }
    

    method getDataDocument {} {
        ::error [jexception AbstractMethodError getDataDocument]
    }
    

    method setName {value} {
        ::error [jexception AbstractMethodError setName]
    }
    

    method setObjectFile {value} {
        ::error [jexception AbstractMethodError setObjectFile]
    }
    

    method setObject {anyType} {
        ::error [jexception AbstractMethodError setObject]
    }
    

    method setObjectConfigInterface {transformInfoObjectConfigInterface} {
        ::error [jexception AbstractMethodError setObjectConfigInterface]
    }
    

    method getObjectConfigInterface {} {
        ::error [jexception AbstractMethodError getObjectConfigInterface]
    }
    

    method setTemplateFile {value} {
        ::error [jexception AbstractMethodError setTemplateFile]
    }
    

    method setTemplate {value} {
        ::error [jexception AbstractMethodError setTemplate]
    }
    

    method setDataFile {value} {
        ::error [jexception AbstractMethodError setDataFile]
    }
    

    method setData {value} {
        ::error [jexception AbstractMethodError setData]
    }
    

    method setChild {} {
        ::error [jexception AbstractMethodError setChild]
    }
    

    method isChild {} {
        ::error [jexception AbstractMethodError isChild]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoInterface} ::TransformInfoInterface {::TableMappingInterface}

namespace eval ::TransformInfoInterface {
}


