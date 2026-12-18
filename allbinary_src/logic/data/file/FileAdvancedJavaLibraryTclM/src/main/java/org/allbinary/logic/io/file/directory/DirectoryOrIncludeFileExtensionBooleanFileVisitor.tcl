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
# package org.allbinary.logic.io.file.directory
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::IncludeFileExtensionsBooleanFileVisitor}

if {[info object isa class ::DirectoryOrIncludeFileExtensionBooleanFileVisitor]} {
    oo::define ::DirectoryOrIncludeFileExtensionBooleanFileVisitor superclass ::IncludeFileExtensionsBooleanFileVisitor
} else {
oo::class create ::DirectoryOrIncludeFileExtensionBooleanFileVisitor {
    superclass ::IncludeFileExtensionsBooleanFileVisitor
}
}

oo::define ::DirectoryOrIncludeFileExtensionBooleanFileVisitor {
    method initDefaults_DirectoryOrIncludeFileExtensionBooleanFileVisitor {} {
        my variable includesString
        set includesString {}
    }
    method initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_DirectoryOrIncludeFileExtensionBooleanFileVisitor
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs filterStringBasicArrayList
                lappend jctorCalls [list jctor_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1 {*}$jctorArgs]
                next $filterStringBasicArrayList
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs filterStringBasicArrayList includesString
                lappend jctorCalls [list jctor_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2 {*}$jctorArgs]
                next $filterStringBasicArrayList
                break
            }
            ::error "No matching DirectoryOrIncludeFileExtensionBooleanFileVisitor constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1 {filterStringBasicArrayList} {
        
        my jset includesString {}
    }
    
    method jctor_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2 {filterStringBasicArrayList includesString} {
        
        my jset includesString $includesString
    }
    
    method visit {args} {
        if {[llength $args] == 1} {
            lassign $args file
        my variable includesString
        if {[$file isDirectory]} {
            return true
        }
        if {[expr {[expr {$includesString eq {}}] || [expr {[[$file getAbsolutePath] indexOf $includesString] >= 0}]}]} {
            return [my [jsupermethod [self class] visit] $file]
        } else {
            return false
        }
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor} ::DirectoryOrIncludeFileExtensionBooleanFileVisitor

namespace eval ::DirectoryOrIncludeFileExtensionBooleanFileVisitor {
}


