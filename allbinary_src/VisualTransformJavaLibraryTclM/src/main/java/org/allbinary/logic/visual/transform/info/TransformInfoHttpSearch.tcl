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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfoHttp}

if {[info object isa class ::TransformInfoHttpSearch]} {
    oo::define ::TransformInfoHttpSearch superclass ::TransformInfoHttp
} else {
oo::class create ::TransformInfoHttpSearch {
    superclass ::TransformInfoHttp
}
}

oo::define ::TransformInfoHttpSearch {
    method initDefaults_TransformInfoHttpSearch {} {
    }
    method initFields_TransformInfoHttpSearch {} {
        return
    }
    
    constructor {searchRequest} {
        next [$searchRequest getPropertiesHashMap] [$searchRequest getPageContext]
        if {[expr {[[$searchRequest getStoreFront] getName] ne {}}]} {
            my setStoreName [[$searchRequest getStoreFront] getName]
        } else {
            my setStoreName [[::StringUtil::getInstance] jget EMPTY_STRING]
        }
        set dataFileName [$searchRequest getXslFile]
        my setTemplateFile $dataFileName
    }
    

    method getPath {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append [my getStoreName]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        return [jstr $stringBuffer]
    }
    

    method getTemplateFilePath {} {
        return [::AbPath new [my getPath] [my getTemplateFile]]
    }
    

    method getObjectConfigFilePath {} {
        return [::AbPath new [my getPath] [my getObjectConfigFile]]
    }
    

    method getDataFilePath {} {
        return [::AbPath new [my getPath] [my getDataFile]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch} ::TransformInfoHttpSearch

namespace eval ::TransformInfoHttpSearch {
}


