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
# package org.allbinary.business.category.properties.root.store.theme
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::RootStoreCategoryProperties}

if {[info object isa class ::RootStoreThemeCategoryProperties]} {
    oo::define ::RootStoreThemeCategoryProperties superclass ::RootStoreCategoryProperties
} else {
oo::class create ::RootStoreThemeCategoryProperties {
    superclass ::RootStoreCategoryProperties
}
}

oo::define ::RootStoreThemeCategoryProperties {
    method initDefaults_RootStoreThemeCategoryProperties {} {
    }
    method initFields_RootStoreThemeCategoryProperties {} {
        return
    }
    
    constructor {args} {
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs transformInfoInterface
                lappend jctorCalls [list jctor_RootStoreThemeCategoryProperties_1 {*}$jctorArgs]
                next $transformInfoInterface
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface AbPath}]} {
                lassign $jctorArgs transformInfoInterface abPath
                lappend jctorCalls [list jctor_RootStoreThemeCategoryProperties_2 {*}$jctorArgs]
                next $transformInfoInterface $abPath
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface Node}]} {
                lassign $jctorArgs transformInfoInterface node
                lappend jctorCalls [list jctor_RootStoreThemeCategoryProperties_3 {*}$jctorArgs]
                next $transformInfoInterface $node
                break
            }
            if {[llength $jctorArgs] == 2 && [joverload $jctorArgs {TransformInfoInterface HashMap}]} {
                lassign $jctorArgs transformInfoInterface categoryPropertiesHashMap
                lappend jctorCalls [list jctor_RootStoreThemeCategoryProperties_4 {*}$jctorArgs]
                next $transformInfoInterface $categoryPropertiesHashMap
                break
            }
            ::error "No matching RootStoreThemeCategoryProperties constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_RootStoreThemeCategoryProperties_1 {transformInfoInterface} {
        
    }
    
    method jctor_RootStoreThemeCategoryProperties_2 {transformInfoInterface abPath} {
        
    }
    
    method jctor_RootStoreThemeCategoryProperties_3 {transformInfoInterface node} {
        
    }
    
    method jctor_RootStoreThemeCategoryProperties_4 {transformInfoInterface categoryPropertiesHashMap} {
        
    }
    

    method initPath {} {
        set transformInfoHttpStoreInterface [my jget transformInfoInterface]
        set storeFrontInterface [::StoreFrontFactory::getInstance [$transformInfoHttpStoreInterface getStoreName]]
        set stringBuffer [::StringMaker new]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget XSLPATH]
        $stringBuffer append [$storeFrontInterface getName]
        $stringBuffer append [[::AbPathData::getInstance] jget SEPARATOR]
        $stringBuffer append [[::FREEBLISKET_PATH_GLOBALS::getInstance] jget THEMEPATH]
        set abPath [::AbPath new [jstr $stringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set httpServletRequest [[$transformInfoHttpStoreInterface getPageContext] getRequest]
        my jset webAppAbPath [::AbPath new [string cat [jstr [$httpServletRequest getContextPath]] [jstr $abPath]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        my setRootFilePath [::AbPath new [string cat [::URLGLOBALS::getMainPath] [jstr $abPath]] [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
}
jregisterclass {org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties} ::RootStoreThemeCategoryProperties

namespace eval ::RootStoreThemeCategoryProperties {
}


