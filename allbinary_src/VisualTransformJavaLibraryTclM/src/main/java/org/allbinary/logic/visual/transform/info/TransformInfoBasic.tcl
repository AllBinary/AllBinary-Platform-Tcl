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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbContext}

#Hack class should not exist
if {[info object isa class ::TransformInfoBasic]} {
    oo::define ::TransformInfoBasic superclass ::AbContext
} else {
oo::class create ::TransformInfoBasic {
    superclass ::AbContext
}
}

oo::define ::TransformInfoBasic {
    method initDefaults_TransformInfoBasic {} {
        my variable storeFrontInterface
        set storeFrontInterface {}
    }
    method initFields_TransformInfoBasic {} {
        
        return
    }
    
    constructor {storeFrontInterface propertiesHashMap pageContext} {
        my initDefaults_TransformInfoBasic
        next $propertiesHashMap $pageContext
        my jset storeFrontInterface $storeFrontInterface
    }
    

    method getStoreName {} {
        return [[my jget storeFrontInterface] getName]
    }
    

    method log {} {
        return [[my jget commonStrings] jget NOT_IMPLEMENTED]
    }
    

    method override {hashMap} {
    }
    

    method getName {} {
        return {}
    }
    

    method getObjectFile {} {
        return {}
    }
    

    method getObject {} {
        return {}
    }
    

    method getObjectConfigInterface {} {
        return {}
    }
    

    method setObjectConfigInterface {transformInfoObjectConfigInterface} {
    }
    

    method getTemplateFilePath {} {
        return {}
    }
    

    method getTemplateFile {} {
        return {}
    }
    

    method getTemplate {} {
        return {}
    }
    

    method getDataFilePath {} {
        return {}
    }
    

    method getDataFile {} {
        return {}
    }
    

    method getDataDocument {} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method setName {value} {
    }
    

    method setStoreName {value} {
    }
    

    method setObjectFile {value} {
    }
    

    method setObject {anyType} {
    }
    

    method setObjectConfigFile {value} {
    }
    

    method setTemplateFile {value} {
    }
    

    method setTemplate {value} {
    }
    

    method setDataFile {value} {
    }
    

    method setData {value} {
    }
    

    method setChild {} {
    }
    

    method isChild {} {
        return true
    }
    

    method getImportUriPath {} {
        return {}
    }
    

    method setImportUriPath {importUriPath} {
    }
    

    method getKey {} {
        return {}
    }
    

    method toVector {} {
        return {}
    }
    

    method toHashMap {} {
        return {}
    }
    

    method getWeblisketSession {} {
        return [my [jsupermethod [self class] getWeblisketSession]]
    }
    

    method getPageContext {} {
        return [my [jsupermethod [self class] getPageContext]]
    }
    

    method getPropertiesHashMap {} {
        return [my [jsupermethod [self class] getPropertiesHashMap]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoBasic} ::TransformInfoBasic {::TransformInfoHttpInterface}

namespace eval ::TransformInfoBasic {
}


