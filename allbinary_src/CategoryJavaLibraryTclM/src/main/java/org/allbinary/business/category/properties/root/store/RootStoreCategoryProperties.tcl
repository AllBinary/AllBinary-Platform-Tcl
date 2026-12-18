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
# package org.allbinary.business.category.properties.root.store

if {[info object isa class ::RootStoreCategoryProperties]} {
    oo::define ::RootStoreCategoryProperties superclass ::JObject
} else {
oo::class create ::RootStoreCategoryProperties {
    superclass ::JObject
}
}

oo::define ::RootStoreCategoryProperties {
    method initDefaults_RootStoreCategoryProperties {} {
        my variable logUtil pathData fileAbPath abPath category isRealRoot webAppAbPath transformInfoInterface
        set logUtil {}
        set pathData {}
        set fileAbPath {}
        set abPath {}
        set category {}
        set isRealRoot false
        set webAppAbPath {}
        set transformInfoInterface {}
    }
    method initFields_RootStoreCategoryProperties {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset pathData [::AbPathData::getInstance]
        
        
        
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_RootStoreCategoryProperties
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_RootStoreCategoryProperties_1 {*}$jctorArgs]
                next 
                my initFields_RootStoreCategoryProperties
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface AbPath}]} {
                lassign $jctorArgs transformInfoInterface categoryAbPath
                lappend jctorCalls [list jctor_RootStoreCategoryProperties_2 {*}$jctorArgs]
                next 
                my initFields_RootStoreCategoryProperties
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface Node}]} {
                lassign $jctorArgs transformInfoInterface node
                lappend jctorCalls [list jctor_RootStoreCategoryProperties_3 {*}$jctorArgs]
                next 
                my initFields_RootStoreCategoryProperties
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface HashMap}]} {
                lassign $jctorArgs transformInfoInterface categoryPropertiesHashMap
                lappend jctorCalls [list jctor_RootStoreCategoryProperties_4 {*}$jctorArgs]
                next 
                my initFields_RootStoreCategoryProperties
                break
            }
            ::error "No matching RootStoreCategoryProperties constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_RootStoreCategoryProperties_1 {transformInfoInterface} {
        my jset transformInfoInterface $transformInfoInterface
        my jset abPath [::AbPath::createAbPath]
        my jset category [[::CategoryData::getInstance] jget ROOTCATEGORY]
        my jset isRealRoot true
        my initPath
        my log
    }
    
    method jctor_RootStoreCategoryProperties_2 {transformInfoInterface categoryAbPath} {
        my jset transformInfoInterface $transformInfoInterface
        my jset abPath $categoryAbPath
        my jset category [[my jget pathData] getNameFromPath [jstr $categoryAbPath]]
        if {[[::StringValidationUtil::getInstance] isEmpty [my jget category]]} {
            my jset isRealRoot true
            my jset category [[::CategoryData::getInstance] jget ROOTCATEGORY]
        }
        my initPath
        my log
    }
    
    method jctor_RootStoreCategoryProperties_3 {transformInfoInterface node} {
        my jset transformInfoInterface $transformInfoInterface
        set categoryPath [::CategoryUtil::getNameFromNode $node]
        my jset abPath [::AbPath new $categoryPath [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my jset category [[my jget pathData] getNameFromPath $categoryPath]
        if {[[::StringValidationUtil::getInstance] isEmpty [my jget category]]} {
            my jset isRealRoot true
            my jset category [[::CategoryData::getInstance] jget ROOTCATEGORY]
        }
        my initPath
        my log
    }
    
    method jctor_RootStoreCategoryProperties_4 {transformInfoInterface categoryPropertiesHashMap} {
        my jset transformInfoInterface $transformInfoInterface
        set categoryPath [jstringfrom [$categoryPropertiesHashMap get [[::CategoryData::getInstance] jget NAME]]]
        my jset abPath [::AbPath new $categoryPath [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my jset category [[my jget pathData] getNameFromPath $categoryPath]
        if {[[::StringValidationUtil::getInstance] isEmpty [my jget category]]} {
            my jset isRealRoot true
            my jset category [[::CategoryData::getInstance] jget ROOTCATEGORY]
        }
        my initPath
        my log
    }
    

    method initPath {} {
        set transformInfoHttpStoreInterface [my jget transformInfoInterface]
        set storeFrontInterface [::StoreFrontFactory::getInstance [$transformInfoHttpStoreInterface getStoreName]]
        set postPath [string cat [$storeFrontInterface getCurrentHostNamePath] [$storeFrontInterface getCategoryPath]]
        set httpServletRequest [[$transformInfoHttpStoreInterface getPageContext] getRequest]
        my jset webAppAbPath [::AbPath new [string cat [jstr [$httpServletRequest getContextPath]] $postPath] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my setRootFilePath [::AbPath new [string cat [::URLGLOBALS::getMainPath] $postPath] [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method isRealRoot {} {
        return [my jget isRealRoot]
    }
    

    method isRoot {} {
        return true
    }
    

    method getKey {} {
        return [my getValue]
    }
    

    method setPath {path} {
        my jset abPath $path
    }
    

    method setRootFilePath {value} {
        my jset fileAbPath $value
    }
    

    method getRootFilePath {} {
        return [my jget fileAbPath]
    }
    

    method getValue {} {
        return [my jget category]
    }
    

    method getWebAppPath {} {
        return [my jget webAppAbPath]
    }
    

    method getPath {categoryHierarchyInterface} {
        return [my jget abPath]
    }
    

    method getFileName {} {
        return [string cat [string cat [jstr [my getValue]] [[::AbPathData::getInstance] jget EXTENSION_SEP]] [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION]]
    }
    

    method setValue {value} {
        my jset category $value
    }
    

    method isValid {} {
        return true
    }
    

    method toHashMap {} {
        set categoryHashMap [[::StdUtil::getInstance] createHashMap]
        $categoryHashMap put [[::CategoryData::getInstance] jget NAME] [my getValue]
        return $categoryHashMap
    }
    

    method toVector {} {
        set categoryVector [::BasicArrayListD new]
        $categoryVector add [my getValue]
        return $categoryVector
    }
    

    method toValidationInfoDoc {} {
        return {}
    }
    

    method toValidationInfoNode {document} {
        return {}
    }
    

    method validationInfo {} {
        return {}
    }
    

    method log {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [jstr [[[[[[[::StringMaker new] append "filePath = "] append [jstr [my jget fileAbPath]]] append "\npath = "] append [jstr [my jget abPath]]] append "\ncategory = "] append [my jget category]]] [self] "log()"
        }
    }
}
jregisterclass {org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties} ::RootStoreCategoryProperties {::RootCategoryPropertiesInterface ::CategoryPropertiesInterface}

namespace eval ::RootStoreCategoryProperties {
}


