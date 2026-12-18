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

if {[info object isa class ::TransformInfoHttpStore]} {
    oo::define ::TransformInfoHttpStore superclass ::TransformInfoHttp
} else {
oo::class create ::TransformInfoHttpStore {
    superclass ::TransformInfoHttp
}
}

oo::define ::TransformInfoHttpStore {
    method initDefaults_TransformInfoHttpStore {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoHttpStore {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfoHttpStore
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttpStore_1 {*}$jctorArgs]
                next $propertiesHashMap $pageContext true
                my initFields_TransformInfoHttpStore
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {HashMap HashMap PageContext}]} {
                lassign $jctorArgs databaseHashMap propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttpStore_2 {*}$jctorArgs]
                next $databaseHashMap $propertiesHashMap $pageContext
                my initFields_TransformInfoHttpStore
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {StoreFrontInterface HashMap PageContext}]} {
                lassign $jctorArgs storeFrontInterface propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttpStore_3 {*}$jctorArgs]
                next $propertiesHashMap $pageContext
                my initFields_TransformInfoHttpStore
                break
            }
            ::error "No matching TransformInfoHttpStore constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoHttpStore_1 {propertiesHashMap pageContext} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
    }
    
    method jctor_TransformInfoHttpStore_2 {databaseHashMap propertiesHashMap pageContext} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Database HashMap: "
            $stringBuffer append [jstr $databaseHashMap]
            $stringBuffer append "\nProperties HashMap: "
            $stringBuffer append [jstr $propertiesHashMap]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "Constructor(HashMap, HashMap , PageContext)"
        }
        my setStoreName [$databaseHashMap get [[::StoreFrontData::getInstance] jget NAME]]
    }
    
    method jctor_TransformInfoHttpStore_3 {storeFrontInterface propertiesHashMap pageContext} {
        
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] [[my jget commonStrings] jget CONSTRUCTOR]
        }
        my setStoreName [$storeFrontInterface getName]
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
    

    method setStoreName {value} {
        my [jsupermethod [self class] setStoreName] $value
    }
    

    method getStoreName {} {
        return [my [jsupermethod [self class] getStoreName]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttpStore} ::TransformInfoHttpStore {::TransformInfoHttpStoreInterface}

namespace eval ::TransformInfoHttpStore {
}


