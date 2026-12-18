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

if {[info object isa class ::TransformInfoHttpContext]} {
    oo::define ::TransformInfoHttpContext superclass ::TransformInfoHttp
} else {
oo::class create ::TransformInfoHttpContext {
    superclass ::TransformInfoHttp
}
}

oo::define ::TransformInfoHttpContext {
    method initDefaults_TransformInfoHttpContext {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoHttpContext {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfoHttpContext
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs databaseHashMap propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttpContext_1 {*}$jctorArgs]
                next $databaseHashMap $propertiesHashMap $pageContext
                my initFields_TransformInfoHttpContext
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttpContext_2 {*}$jctorArgs]
                next $propertiesHashMap $pageContext
                my initFields_TransformInfoHttpContext
                break
            }
            ::error "No matching TransformInfoHttpContext constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoHttpContext_1 {databaseHashMap propertiesHashMap pageContext} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Database HashMap: "
            $stringBuffer append [jstr $databaseHashMap]
            $stringBuffer append "\nProperties HashMap: "
            $stringBuffer append [jstr $propertiesHashMap]
            [my jget logUtil] putF [jstr $stringBuffer] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setStoreName [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    
    method jctor_TransformInfoHttpContext_2 {propertiesHashMap pageContext} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setStoreName [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method getPath {} {
        set stringBuffer [::StringMaker new]
        $stringBuffer append [::URLGLOBALS::getMainPath]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget INSTALLPATH]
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
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpContext} ::TransformInfoHttpContext

namespace eval ::TransformInfoHttpContext {
}


