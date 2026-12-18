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
# package org.allbinary.business.category

if {[info object isa class ::Category]} {
    oo::define ::Category superclass ::JObject
} else {
oo::class create ::Category {
    superclass ::JObject
}
}

oo::define ::Category {
    method initDefaults_Category {} {
        my variable logUtil commonStrings categoryHierarchyInterface categoryPropertiesInterface childCategoryVector typeVector PROPERTIES CATEGORY
        set logUtil {}
        set commonStrings {}
        set categoryHierarchyInterface {}
        set categoryPropertiesInterface {}
        set childCategoryVector {}
        set typeVector {}
        set PROPERTIES {}
        set CATEGORY {}
    }
    method initFields_Category {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        
        
        my jset childCategoryVector [::BasicArrayListD new]
        my jset typeVector [::BasicArrayListD new]
        my jset PROPERTIES 1
        my jset CATEGORY 0
        return
    }
    
    constructor {args} {
        my initDefaults_Category
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs categoryPropertiesFactoryInterface
                lappend jctorCalls [list jctor_Category_1 {*}$jctorArgs]
                next 
                my initFields_Category
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs categoryPropertiesFactoryInterface level
                lappend jctorCalls [list jctor_Category_2 {*}$jctorArgs]
                next 
                my initFields_Category
                break
            }
            if {[llength $jctorArgs] == 3} {
                lassign $jctorArgs rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface
                lappend jctorCalls [list jctor_Category_3 {*}$jctorArgs]
                next 
                my initFields_Category
                break
            }
            ::error "No matching Category constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_Category_1 {categoryPropertiesFactoryInterface} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF [[my jget commonStrings] jget CONSTRUCTOR] [self] "Category(CategoryPropertiesFactoryInterface)"
        }
        my jset categoryPropertiesInterface [$categoryPropertiesFactoryInterface getInstance]
        my jset categoryHierarchyInterface [::CategoryHierarchy new [self] [self]]
        my log
    }
    
    method jctor_Category_2 {categoryPropertiesFactoryInterface level} {
        my jset categoryPropertiesInterface [$categoryPropertiesFactoryInterface getInstance]
        my jset categoryHierarchyInterface [::CategoryHierarchy new [self] [self] $level]
        my log
    }
    
    method jctor_Category_3 {rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface} {
        my jset categoryPropertiesInterface [$categoryPropertiesFactoryInterface getInstance]
        my jset categoryHierarchyInterface [::CategoryHierarchy new $rootCategoryInterface $parentCategoryInterface]
        my log
    }
    

    method getKey {} {
        return [[my jget categoryPropertiesInterface] getKey]
    }
    

    method getRootFilePath {} {
        set rootAbPath [::AbPath new [::Category::staticGet_NOT_ROOT] [[::StringUtil::getInstance] jget EMPTY_STRING]]
        set categoryInterface [[my jget categoryHierarchyInterface] getRoot]
        if {[[$categoryInterface getProperties] isRoot]} {
            set rootCategoryPropertiesInterface [$categoryInterface getProperties]
            set rootAbPath [$rootCategoryPropertiesInterface getRootFilePath]
        }
        return $rootAbPath
    }
    

    method getFilePath {} {
        return [::AbPath new [string cat [jstr [my getRootFilePath]] [jstr [[my getProperties] getPath [my getHierarchy]]]] [[my getProperties] getFileName]]
    }
    

    method getWebAppPath {} {
        set categoryInterface [[my jget categoryHierarchyInterface] getRoot]
        return [[$categoryInterface getProperties] getWebAppPath]
    }
    

    method getPath {} {
        return [[my jget categoryPropertiesInterface] getPath [my jget categoryHierarchyInterface]]
    }
    

    method addChildProperty {categoryPropertiesInterface} {
        [my jget typeVector] add [my jget PROPERTIES]
        return [[my jget childCategoryVector] add $categoryPropertiesInterface]
    }
    

    method addChild {categoryInterface} {
        my removeDuplicateChild $categoryInterface
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            [my jget logUtil] putF "adding" [self] "addChild"
        }
        set childCategoryHierarchyInterface [$categoryInterface getHierarchy]
        $childCategoryHierarchyInterface setParent [self]
        $childCategoryHierarchyInterface setRoot [[my getHierarchy] getRoot]
        $categoryInterface setHierarchy $childCategoryHierarchyInterface
        [my jget typeVector] add [my jget CATEGORY]
        return [[my jget childCategoryVector] add $categoryInterface]
    }
    

    method getChildNodes {} {
        return [my jget childCategoryVector]
    }
    

    method removeChild {categoryInterface} {
        my variable childCategoryVector
        set removalVector [::BasicArrayListD new]
        set bool_return false
        set size [$childCategoryVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            if {[expr {[my jget CATEGORY] eq [[my jget typeVector] get $index]}]} {
                set anyType [$childCategoryVector get $index]
                set currentCategoryInterface $anyType
                if {[expr {[[[$currentCategoryInterface getProperties] getValue] compareTo [[$categoryInterface getProperties] getValue]] == 0}]} {
                    $removalVector add $currentCategoryInterface
                    set bool_return true
                }
            }
        }
        my removal $removalVector
        return $bool_return
    }
    

    method removal {removalVector} {
        my variable childCategoryVector
        set removalSize [$removalVector size]
        for {set index 0} {[expr {$index < $removalSize}]} {jpostincr index 1} {
            set anyType [$removalVector get $index]
            set objectIndex [$childCategoryVector indexOf $anyType]
            [my jget typeVector] remove $objectIndex
            $childCategoryVector remove $objectIndex
        }
    }
    

    method removeDuplicateChild {categoryInterface} {
        my variable childCategoryVector typeVector
        set removalVector [::BasicArrayListD new]
        set bool_return false
        set size [$childCategoryVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [$childCategoryVector get $index]
            if {[expr {[my jget PROPERTIES] eq [$typeVector get $index]}]} {
                set categoryPropertiesInterface $anyType
                if {[expr {[[[$categoryInterface getProperties] getValue] compareTo [$categoryPropertiesInterface getValue]] == 0}]} {
                    $removalVector add $categoryPropertiesInterface
                    set bool_return true
                    break
                }
            } elseif {[expr {[my jget CATEGORY] eq [$typeVector get $index]}]} {
                set existingCategoryInterface $anyType
                set categoryPropertiesInterface [$existingCategoryInterface getProperties]
                if {[expr {[[[$categoryInterface getProperties] getValue] compareTo [$categoryPropertiesInterface getValue]] == 0}]} {
                    $removalVector add $existingCategoryInterface
                    set bool_return true
                    break
                }
            }
        }
        my removal $removalVector
        return $bool_return
    }
    

    method isLeaf {} {
        my variable childCategoryVector
        if {[expr {$childCategoryVector eq {}}]} {
            ::error [jexception Exception "Category Error"]
        }
        if {[expr {[$childCategoryVector size] == 0}]} {
            return true
        } else {
            return false
        }
    }
    

    method getProperties {} {
        return [my jget categoryPropertiesInterface]
    }
    

    method setProperties {categoryPropertiesInterface} {
        my jset categoryPropertiesInterface $categoryPropertiesInterface
    }
    

    method getHierarchy {} {
        return [my jget categoryHierarchyInterface]
    }
    

    method setHierarchy {categoryHierarchyInterface} {
        my jset categoryHierarchyInterface $categoryHierarchyInterface
    }
    

    method isValid {} {
        my variable childCategoryVector typeVector
        if {[expr {![junbox [[my jget categoryPropertiesInterface] isValid] booleanValue]}]} {
            return false
        }
        set size [$childCategoryVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set anyType [$childCategoryVector get $index]
            if {[expr {[my jget PROPERTIES] eq [$typeVector get $index]}]} {
                set categoryPropertiesInterface $anyType
                if {[expr {![junbox [$categoryPropertiesInterface isValid] booleanValue]}]} {
                    return false
                }
            } elseif {[expr {[my jget CATEGORY] eq [$typeVector get $index]}]} {
                set categoryInterface $anyType
                if {[expr {![junbox [$categoryInterface isValid] booleanValue]}]} {
                    return false
                }
            }
        }
        return true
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
    

    method toHashMap {} {
        set categoryHashMap [[my jget categoryPropertiesInterface] toHashMap]
        return $categoryHashMap
    }
    

    method toVector {} {
        set categoryVector [[my jget categoryPropertiesInterface] toVector]
        $categoryVector add [my jget childCategoryVector]
        return $categoryVector
    }
    

    method log {} {
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget CATEGORY]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Category Name: "
            $stringBuffer append [[my jget categoryPropertiesInterface] getValue]
            $stringBuffer append "\nPath = "
            $stringBuffer append [jstr [my getPath]]
            $stringBuffer append "\nFile Path: "
            $stringBuffer append [jstr [my getFilePath]]
            [my jget logUtil] putF [jstr $stringBuffer] [self] "log()"
        }
    }
}
jregisterclass {org.allbinary.business.category.Category} ::Category {::CategoryInterface}

namespace eval ::Category {
    variable NOT_ROOTValue {}
    variable NOT_ROOTSet 0
    proc staticGet_NOT_ROOT {} {
        variable NOT_ROOTValue
        variable NOT_ROOTSet
        if {!$NOT_ROOTSet} {
            set NOT_ROOTSet 1
            set NOT_ROOTValue "This is not the root so it has no file path."
        }
        return $NOT_ROOTValue
    }
    proc staticSet_NOT_ROOT {value} {
        variable NOT_ROOTValue
        variable NOT_ROOTSet
        set NOT_ROOTSet 1
        set NOT_ROOTValue $value
    }
}


