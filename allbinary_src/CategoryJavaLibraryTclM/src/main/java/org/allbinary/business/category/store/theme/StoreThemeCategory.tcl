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
# package org.allbinary.business.category.store.theme
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Category}

if {[info object isa class ::StoreThemeCategory]} {
    oo::define ::StoreThemeCategory superclass ::Category
} else {
oo::class create ::StoreThemeCategory {
    superclass ::Category
}
}

oo::define ::StoreThemeCategory {
    method initDefaults_StoreThemeCategory {} {
        my variable transformInfoInterface themeVector
        set transformInfoInterface {}
        set themeVector {}
    }
    method initFields_StoreThemeCategory {} {
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_StoreThemeCategory
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs transformInfoInterface categoryPropertiesFactoryInterface level
                lappend jctorCalls [list jctor_StoreThemeCategory_1 {*}$jctorArgs]
                next $categoryPropertiesFactoryInterface $level
                break
            }
            if {[llength $jctorArgs] == 4 && [joverload $jctorArgs {TransformInfoInterface CategoryInterface CategoryInterface CategoryPropertiesFactoryInterface}]} {
                lassign $jctorArgs transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface
                lappend jctorCalls [list jctor_StoreThemeCategory_2 {*}$jctorArgs]
                next $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface
                break
            }
            if {[llength $jctorArgs] == 4 && [joverload $jctorArgs {TransformInfoInterface Node CategoryPropertiesFactoryInterface INT}]} {
                lassign $jctorArgs transformInfoInterface node categoryPropertiesFactoryInterface level
                lappend jctorCalls [list jctor_StoreThemeCategory_3 {*}$jctorArgs]
                next $categoryPropertiesFactoryInterface $level
                break
            }
            if {[llength $jctorArgs] == 5} {
                lassign $jctorArgs transformInfoInterface node rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface
                lappend jctorCalls [list jctor_StoreThemeCategory_4 {*}$jctorArgs]
                next $rootCategoryInterface $parentCategoryInterface $categoryPropertiesFactoryInterface
                break
            }
            ::error "No matching StoreThemeCategory constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_StoreThemeCategory_1 {transformInfoInterface categoryPropertiesFactoryInterface level} {
        
        my jset transformInfoInterface $transformInfoInterface
        my jset themeVector [::BasicArrayListD new]
    }
    
    method jctor_StoreThemeCategory_2 {transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface} {
        
        my jset transformInfoInterface $transformInfoInterface
        my jset themeVector [::BasicArrayListD new]
    }
    
    method jctor_StoreThemeCategory_3 {transformInfoInterface node categoryPropertiesFactoryInterface level} {
        
        my jset transformInfoInterface $transformInfoInterface
        my jset themeVector [::BasicArrayListD new]
        my addThemes $node
    }
    
    method jctor_StoreThemeCategory_4 {transformInfoInterface node rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface} {
        
        my jset transformInfoInterface $transformInfoInterface
        my jset themeVector [::BasicArrayListD new]
        my addThemes $node
    }
    

    method getTransformInfoInterface {} {
        return [my jget transformInfoInterface]
    }
    

    method addThemes {node} {
        set themesNode [::DomSearchHelper::getNode [[::ThemesData::getInstance] jget NAME] [$node getChildNodes]]
        set nodeList [$themesNode getChildNodes]
        for {set index 0} {[expr {$index < [$nodeList getLength]}]} {jpostincr index 1} {
            set themeNode [$nodeList item $index]
            if {[expr {[[$themeNode getNodeName] compareTo [[::ThemeData::getInstance] jget NAME]] == 0}]} {
                [my jget themeVector] add [::ThemeValidation new [self] $themeNode]
            }
        }
    }
    

    method addTheme {themeValidation} {
        [my jget themeVector] add $themeValidation
    }
    

    method getThemes {} {
        return [my jget themeVector]
    }
    

    method isValid {} {
        if {[expr {![junbox [my [jsupermethod [self class] isValid]] booleanValue]}]} {
            return false
        }
        return true
    }
    

    method toHashMap {} {
        set categoryHashMap [my [jsupermethod [self class] toHashMap]]
        $categoryHashMap put [[::ThemesData::getInstance] jget NAME] [my jget themeVector]
        return $categoryHashMap
    }
    

    method toVector {} {
        set categoryVector [my [jsupermethod [self class] toVector]]
        return $categoryVector
    }
}
jregisterclass {org.allbinary.business.category.store.theme.StoreThemeCategory} ::StoreThemeCategory {::StoreThemeCategoryInterface}

namespace eval ::StoreThemeCategory {
}


