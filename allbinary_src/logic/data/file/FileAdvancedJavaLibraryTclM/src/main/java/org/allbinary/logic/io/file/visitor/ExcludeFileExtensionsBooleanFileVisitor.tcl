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
# package org.allbinary.logic.io.file.visitor
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BooleanFileVisitor}

if {[info object isa class ::ExcludeFileExtensionsBooleanFileVisitor]} {
    oo::define ::ExcludeFileExtensionsBooleanFileVisitor superclass ::BooleanFileVisitor
} else {
oo::class create ::ExcludeFileExtensionsBooleanFileVisitor {
    superclass ::BooleanFileVisitor
}
}

oo::define ::ExcludeFileExtensionsBooleanFileVisitor {
    method initDefaults_ExcludeFileExtensionsBooleanFileVisitor {} {
    }
    method initFields_ExcludeFileExtensionsBooleanFileVisitor {} {
        return
    }
    
    constructor {filterStringBasicArrayList} {
        next $filterStringBasicArrayList
    }
    
    method visit {args} {
        if {[llength $args] == 1} {
            lassign $args file
        if {[expr {[[my getFilterStringBasicArrayList] size] == 0}]} {
            return true
        }
        return [my [jsupermethod [self class] visit] $file]
            return
        }
        if {[llength $args] == 2} {
            lassign $args file fileNameString
        set fileNameAndExtension [$file getPath]
        if {[expr {[string length $fileNameAndExtension] > [string length $fileNameString]}]} {
            set startIndex [jint [expr {[string length $fileNameAndExtension] - [string length $fileNameString]}]]
            set fileName [jsubstring $fileNameAndExtension $startIndex]
            if {[expr {[jcompareto $fileName $fileNameString] == 0}]} {
                return false
            }
        }
        return true
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.io.file.visitor.ExcludeFileExtensionsBooleanFileVisitor} ::ExcludeFileExtensionsBooleanFileVisitor

namespace eval ::ExcludeFileExtensionsBooleanFileVisitor {
}


