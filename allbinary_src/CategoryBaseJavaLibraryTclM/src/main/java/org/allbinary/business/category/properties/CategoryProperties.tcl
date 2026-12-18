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
# package org.allbinary.business.category.properties

if {[info object isa class ::CategoryProperties]} {
    oo::define ::CategoryProperties superclass ::JObject
} else {
oo::class create ::CategoryProperties {
    superclass ::JObject
}
}

oo::define ::CategoryProperties {
    method initDefaults_CategoryProperties {} {
        my variable logUtil category
        set logUtil {}
        set category {}
    }
    method initFields_CategoryProperties {} {
        my jset logUtil [::LogUtil::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_CategoryProperties
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {String}]} {
                lassign $jctorArgs name
                lappend jctorCalls [list jctor_CategoryProperties_1 {*}$jctorArgs]
                next 
                my initFields_CategoryProperties
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {Node}]} {
                lassign $jctorArgs node
                lappend jctorCalls [list jctor_CategoryProperties_2 {*}$jctorArgs]
                next 
                my initFields_CategoryProperties
                break
            }
            if {[llength $jctorArgs] == 1 && [joverload $jctorArgs {HashMap}]} {
                lassign $jctorArgs categoryPropertiesHashMap
                lappend jctorCalls [list jctor_CategoryProperties_3 {*}$jctorArgs]
                next 
                my initFields_CategoryProperties
                break
            }
            ::error "No matching CategoryProperties constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_CategoryProperties_1 {name} {
        my jset category $name
    }
    
    method jctor_CategoryProperties_2 {node} {
        my jset category [::CategoryUtil::getNameFromNode $node]
    }
    
    method jctor_CategoryProperties_3 {categoryPropertiesHashMap} {
        my jset category [jstringfrom [$categoryPropertiesHashMap get [[::CategoryData::getInstance] jget NAME]]]
    }
    

    method isRealRoot {} {
        return false
    }
    

    method isRoot {} {
        return false
    }
    

    method getKey {} {
        return [my getValue]
    }
    

    method getValue {} {
        return [my jget category]
    }
    

    method getPath {categoryHierarchyInterface} {
        set abPathData [::AbPathData::getInstance]
        set pathStringBuffer [::StringMaker new]
        set list [::BasicArrayListD new]
        set nextParentCategoryInterface [$categoryHierarchyInterface getParent]
        if {[expr {[self] != [$nextParentCategoryInterface getProperties]}]} {
            set depthIndex 0
            while {[expr {$nextParentCategoryInterface ne {}}]} {
                if {[[$nextParentCategoryInterface getProperties] isRealRoot]} {
                    break
                }
                if {[[$nextParentCategoryInterface getProperties] isRoot]} {
                    $list addAt 0 [jstr [$nextParentCategoryInterface getPath]]
                } else {
                    $pathStringBuffer delete 0 [$pathStringBuffer length]
                    $list addAt 0 [jstr [[$pathStringBuffer append [$abPathData jget SEPARATOR]] append [[$nextParentCategoryInterface getProperties] getValue]]]
                }
                if {[expr {$nextParentCategoryInterface eq [[$nextParentCategoryInterface getHierarchy] getParent]}]} {
                    break
                }
                set nextParentCategoryInterface [[$nextParentCategoryInterface getHierarchy] getParent]
                jpostincr depthIndex 1
                if {[expr {$depthIndex > [::CategoryProperties::staticGet_MAXDEPTH]}]} {
                    ::error [jexception Exception "Probably Major Error"]
                }
            }
        }
        $pathStringBuffer delete 0 [$pathStringBuffer length]
        [$pathStringBuffer append [$abPathData jget SEPARATOR]] append [my getValue]
        set size [$list size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            $pathStringBuffer append [$list get $index]
        }
        $pathStringBuffer append [$abPathData jget SEPARATOR]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [string cat "path = " [jstr $pathStringBuffer]] [self] "getPath"
        }
        return [::AbPath new [jstr $pathStringBuffer] [[::StringUtil::getInstance] jget EMPTY_STRING]]
    }
    

    method getFileName {} {
        return [string cat [string cat [jstr [my getValue]] [[::AbPathData::getInstance] jget EXTENSION_SEP]] [[::CategoryData::getInstance] jget UNCRYPTED_EXTENSION]]
    }
    

    method getWebAppPath {} {
        ::error [jexception Exception "Not Root"]
    }
    

    method setValue {value} {
        my jset category $value
    }
    

    method isValid {} {
        set returnBoolean false
        if {[[::StringValidationUtil::getInstance] isValidRequired [my jget category] 1 [::AbSqlData::staticGet_MAXSTRING]]} {
            set returnBoolean true
        }
        return $returnBoolean
    }
    

    method toHashMap {} {
        set categoryHashMap [[::StdUtil::getInstance] createHashMap]
        $categoryHashMap put [[::CategoryData::getInstance] jget NAME] [my jget category]
        return $categoryHashMap
    }
    

    method toVector {} {
        set categoryVector [::BasicArrayListD new]
        $categoryVector add [my jget category]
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
}
jregisterclass {org.allbinary.business.category.properties.CategoryProperties} ::CategoryProperties {::CategoryPropertiesInterface}

namespace eval ::CategoryProperties {
    variable MAXDEPTHValue {}
    variable MAXDEPTHSet 0
    proc staticGet_MAXDEPTH {} {
        variable MAXDEPTHValue
        variable MAXDEPTHSet
        if {!$MAXDEPTHSet} {
            set MAXDEPTHSet 1
            set MAXDEPTHValue 100
        }
        return $MAXDEPTHValue
    }
    proc staticSet_MAXDEPTH {value} {
        variable MAXDEPTHValue
        variable MAXDEPTHSet
        set MAXDEPTHSet 1
        set MAXDEPTHValue $value
    }
}


