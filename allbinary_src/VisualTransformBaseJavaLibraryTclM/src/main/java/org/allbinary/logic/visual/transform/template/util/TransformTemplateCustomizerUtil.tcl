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
# package org.allbinary.logic.visual.transform.template.util

if {[info object isa class ::TransformTemplateCustomizerUtil]} {
    oo::define ::TransformTemplateCustomizerUtil superclass ::JObject
} else {
oo::class create ::TransformTemplateCustomizerUtil {
    superclass ::JObject
}
}

oo::define ::TransformTemplateCustomizerUtil {
    method initDefaults_TransformTemplateCustomizerUtil {} {
        my variable logUtil CUSTOMIZER_NAME BODY_VIEWNAMEKEY TITLE_VIEWNAMEKEY GLOBALS_NEW GLOBALS_INSERT GLOBALS_DELETE GLOBALS_EDIT GLOBALS_UPDATE
        set logUtil {}
        set CUSTOMIZER_NAME {}
        set BODY_VIEWNAMEKEY {}
        set TITLE_VIEWNAMEKEY {}
        set GLOBALS_NEW {}
        set GLOBALS_INSERT {}
        set GLOBALS_DELETE {}
        set GLOBALS_EDIT {}
        set GLOBALS_UPDATE {}
    }
    method initFields_TransformTemplateCustomizerUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        
        
        
        
        
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformTemplateCustomizerUtil
        next
        my initFields_TransformTemplateCustomizerUtil
        set commonStrings [::CommonStrings::getInstance]
        set SPACE [[::CommonSeps::getInstance] jget SPACE]
        my jset CUSTOMIZER_NAME [string cat $SPACE [::CustomizerTransformInfoData::staticGet_NAME]]
        my jset BODY_VIEWNAMEKEY [string cat $SPACE [[::BodyData::getInstance] jget VIEWNAMEKEY]]
        my jset TITLE_VIEWNAMEKEY [string cat $SPACE [[::TitleData::getInstance] jget VIEWNAMEKEY]]
        my jset GLOBALS_NEW [string cat [::GLOBALS2::staticGet_NEW] $SPACE]
        my jset GLOBALS_INSERT [string cat [$commonStrings jget INSERT] $SPACE]
        my jset GLOBALS_DELETE [string cat [$commonStrings jget DELETE] $SPACE]
        my jset GLOBALS_EDIT [string cat [::GLOBALS2::staticGet_EDIT] $SPACE]
        my jset GLOBALS_UPDATE [string cat [$commonStrings jget UPDATE] $SPACE]
    }
    

    method getPageNameHack {viewName storeName} {
        set SPACE [[::CommonSeps::getInstance] jget SPACE]
        set ONE_EMPTY_STRING_ARRAY [[::StringUtil::getInstance] jget ONE_EMPTY_STRING_ARRAY]
        set hashMap [[::StdUtil::getInstance] createHashMap]
        $hashMap put [jarrayfrom [list [string cat $viewName $SPACE]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [string cat $storeName $SPACE]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget CUSTOMIZER_NAME]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget BODY_VIEWNAMEKEY]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget TITLE_VIEWNAMEKEY]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget GLOBALS_NEW]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget GLOBALS_INSERT]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget GLOBALS_DELETE]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget GLOBALS_EDIT]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        $hashMap put [jarrayfrom [list [my jget GLOBALS_UPDATE]] {ClassOrInterfaceType}] $ONE_EMPTY_STRING_ARRAY
        set replace {}
        set rootViewName [$replace all $viewName]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            [my jget logUtil] putF [string cat "RootViewName for ObjectConfig: " $rootViewName] [self] "getPageNameHack"
        }
        return $rootViewName
    }
}
jregisterclass {org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil} ::TransformTemplateCustomizerUtil

namespace eval ::TransformTemplateCustomizerUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformTemplateCustomizerUtil new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::TransformTemplateCustomizerUtil::staticGet_instance]
    }
}


