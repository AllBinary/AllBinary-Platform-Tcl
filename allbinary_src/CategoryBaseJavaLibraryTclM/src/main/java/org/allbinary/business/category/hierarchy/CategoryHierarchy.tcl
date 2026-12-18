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
# package org.allbinary.business.category.hierarchy

if {[info object isa class ::CategoryHierarchy]} {
    oo::define ::CategoryHierarchy superclass ::JObject
} else {
oo::class create ::CategoryHierarchy {
    superclass ::JObject
}
}

oo::define ::CategoryHierarchy {
    method initDefaults_CategoryHierarchy {} {
        my variable rootCategoryInterface parentCategoryInterface level
        set rootCategoryInterface {}
        set parentCategoryInterface {}
        set level 0
    }
    method initFields_CategoryHierarchy {} {
        
        
        
        return
    }
    
    constructor {args} {
        my initDefaults_CategoryHierarchy
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs rootCategoryInterface parentCategoryInterface
                lappend jctorCalls [list jctor_CategoryHierarchy_1 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {CategoryInterface CategoryInterface INT}]} {
                lassign $jctorArgs rootCategoryInterface parentCategoryInterface level
                lappend jctorCalls [list jctor_CategoryHierarchy_2 {*}$jctorArgs]
                next 
                break
            }
            if {[llength $jctorArgs] == 3 && [joverload $jctorArgs {CategoryInterface CategoryInterface HashMap}]} {
                lassign $jctorArgs rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap
                lappend jctorCalls [list jctor_CategoryHierarchy_3 {*}$jctorArgs]
                next 
                break
            }
            ::error "No matching CategoryHierarchy constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CategoryHierarchy_1 {rootCategoryInterface parentCategoryInterface} {
        my jset level 0
        my setRoot $rootCategoryInterface
        my setParent $parentCategoryInterface
    }
    
    method jctor_CategoryHierarchy_2 {rootCategoryInterface parentCategoryInterface level} {
        my jset level $level
        my setRoot $rootCategoryInterface
        my setParent $parentCategoryInterface
    }
    
    method jctor_CategoryHierarchy_3 {rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap} {
        set levelString [[::StringUtil::getInstance] getNonNull [$categoryPropertiesHashMap get [[::CategoryData::getInstance] jget LEVEL]]]
        my jset level [junbox [jstr $levelString] intValue]
        my setRoot $rootCategoryInterface
        my setParent $parentCategoryInterface
    }
    

    method getLevel {} {
        return [my jget level]
    }
    

    method getLevelString {} {
        return [jstr [my jget level]]
    }
    

    method setLevel {level} {
        my jset level $level
    }
    

    method setParent {categoryInterface} {
        my jset parentCategoryInterface $categoryInterface
    }
    

    method setRoot {categoryInterface} {
        my jset rootCategoryInterface $categoryInterface
    }
    

    method getRoot {} {
        return [my jget rootCategoryInterface]
    }
    

    method getParent {} {
        return [my jget parentCategoryInterface]
    }
}
jregisterclass {org.allbinary.business.category.hierarchy.CategoryHierarchy} ::CategoryHierarchy {::CategoryHierarchyInterface}

namespace eval ::CategoryHierarchy {
}


