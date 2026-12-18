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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::TransformInfo}

if {[info object isa class ::TransformInfoHttp]} {
    oo::define ::TransformInfoHttp superclass ::TransformInfo
} else {
oo::class create ::TransformInfoHttp {
    superclass ::TransformInfo
}
}

oo::define ::TransformInfoHttp {
    method initDefaults_TransformInfoHttp {} {
        my variable logUtil abContext
        set logUtil {}
        set abContext {}
    }
    method initFields_TransformInfoHttp {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_TransformInfoHttp
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {HashMap PageContext BOOLEAN}]} {
                lassign $jctorArgs propertiesHashMap pageContext crud
                lappend jctorCalls [list jctor_TransformInfoHttp_1 {*}$jctorArgs]
                next 
                my initFields_TransformInfoHttp
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {HttpServletRequest HashMap PageContext}]} {
                lassign $jctorArgs request propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttp_2 {*}$jctorArgs]
                next 
                my initFields_TransformInfoHttp
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {HashMap HashMap PageContext}]} {
                lassign $jctorArgs databaseHashMap propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttp_3 {*}$jctorArgs]
                next 
                my initFields_TransformInfoHttp
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs propertiesHashMap pageContext
                lappend jctorCalls [list jctor_TransformInfoHttp_4 {*}$jctorArgs]
                next 
                my initFields_TransformInfoHttp
                break
            }
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs parentViewOfThisTransformInfoInterface
                lappend jctorCalls [list jctor_TransformInfoHttp_5 {*}$jctorArgs]
                next 
                my initFields_TransformInfoHttp
                break
            }
            ::error "No matching TransformInfoHttp constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_TransformInfoHttp_1 {propertiesHashMap pageContext crud} {
        
        my jset abContext [::AbContext new $propertiesHashMap $pageContext]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] "Constructor(HashMap, PageContext, boolean)"
        }
        my override $propertiesHashMap
    }
    
    method jctor_TransformInfoHttp_2 {request propertiesHashMap pageContext} {
        
        my jset abContext [::AbContext new $propertiesHashMap $pageContext]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] "Constructor(HttpServletRequest, HashMap, PageContext)"
        }
        my set [[::RequestParams new $request] toHashMap]
        my override $propertiesHashMap
    }
    
    method jctor_TransformInfoHttp_3 {databaseHashMap propertiesHashMap pageContext} {
        
        my jset abContext [::AbContext new $propertiesHashMap $pageContext]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] "Constructor(HashMap, HashMap, PageContext)"
        }
        my set $databaseHashMap
    }
    
    method jctor_TransformInfoHttp_4 {propertiesHashMap pageContext} {
        
        my jset abContext [::AbContext new $propertiesHashMap $pageContext]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "Properties HashMap: " [jstr $propertiesHashMap]] [self] "Constructor(HashMap, PageContext)"
        }
        my set $propertiesHashMap
    }
    
    method jctor_TransformInfoHttp_5 {parentViewOfThisTransformInfoInterface} {
        
        my jset abContext [::AbContext new [$parentViewOfThisTransformInfoInterface getPropertiesHashMap] [$parentViewOfThisTransformInfoInterface getPageContext]]
    }
    
    method set {args} {
        if {[llength $args] == 1} {
            lassign $args hashMap
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Properties HashMap: " [jstr $hashMap]] [self] "set()"
        }
        set transformInfoData [::TransformInfoData::getInstance]
        my setName [$hashMap get [$transformInfoData jget NAME]]
        my setStoreName [$hashMap get [[::StoreFrontData::getInstance] jget NAME]]
        my setObjectFile [$hashMap get [$transformInfoData jget OBJECTFILENAME]]
        my setObject [$hashMap get [$transformInfoData jget OBJECT]]
        set stringValidationUtil [::StringValidationUtil::getInstance]
        set objectConfigString [$hashMap get [$transformInfoData jget OBJECTCONFIG]]
        if {[$stringValidationUtil isValidRequired $objectConfigString 10 [::AbSqlData::staticGet_MAXBLOB]]} {
            my setObjectConfig $objectConfigString
        } else {
            my setObjectConfig [jstr [::TransformInfoObjectConfig new [self]]]
        }
        if {[expr {![$stringValidationUtil isEmpty [$hashMap get [$transformInfoData jget OBJECTCONFIGFILENAME]]]}]} {
            my setObjectConfigFile [$hashMap get [$transformInfoData jget OBJECTCONFIGFILENAME]]
        }
        my setTemplateFile [$hashMap get [$transformInfoData jget TEMPLATEFILENAME]]
        my setTemplate [$hashMap get [$transformInfoData jget TEMPLATE]]
        my setDataFile [$hashMap get [$transformInfoData jget DATAFILENAME]]
        my setData [$hashMap get [$transformInfoData jget DATA]]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget TAGHELPERFACTORY]]} {
            $logUtil putF [my log] [self] "set()"
        }
            return
        }
        return [next {*}$args]
    }
    

    method getWeblisketSession {} {
        return [[my jget abContext] getWeblisketSession]
    }
    

    method getPageContext {} {
        return [[my jget abContext] getPageContext]
    }
    

    method getPropertiesHashMap {} {
        return [[my jget abContext] getPropertiesHashMap]
    }
    

    method getTemplateFilePath {} {
        return [::AbPath new [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] [my getTemplateFile]]
    }
    

    method getObjectConfigFilePath {} {
        return [::AbPath new [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] [my getObjectConfigFile]]
    }
    

    method getDataFilePath {} {
        return [::AbPath new [string cat [::URLGLOBALS::getMainPath] [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]] [my getDataFile]]
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.TransformInfoHttp} ::TransformInfoHttp {::TransformInfoHttpInterface}

namespace eval ::TransformInfoHttp {
}


