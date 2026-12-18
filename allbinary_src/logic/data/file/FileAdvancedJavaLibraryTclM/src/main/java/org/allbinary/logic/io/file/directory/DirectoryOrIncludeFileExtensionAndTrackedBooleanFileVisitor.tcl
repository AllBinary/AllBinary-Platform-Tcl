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

if {[info object isa class ::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor]} {
    oo::define ::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor superclass ::IncludeFileExtensionsBooleanFileVisitor
} else {
oo::class create ::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {
    superclass ::IncludeFileExtensionsBooleanFileVisitor
}
}

oo::define ::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {
    method initDefaults_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {} {
        my variable trackedStrings gitProcessHelper includesString
        set trackedStrings {}
        set gitProcessHelper {}
        set includesString {}
    }
    method initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {} {
        my jset trackedStrings [::TrackedStrings::getInstance]
        my jset gitProcessHelper [::GitProcessHelper::getInstance]
        
        return
    }
    
    constructor {args} {
        my initDefaults_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs filterStringBasicArrayList
                lappend jctorCalls [list jctor_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1 {*}$jctorArgs]
                next $filterStringBasicArrayList
                my initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
                break
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs filterStringBasicArrayList includesString
                lappend jctorCalls [list jctor_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2 {*}$jctorArgs]
                next $filterStringBasicArrayList
                my initFields_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
                break
            }
            ::error "No matching DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1 {filterStringBasicArrayList} {
        
        my jset includesString {}
    }
    
    method jctor_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_2 {filterStringBasicArrayList includesString} {
        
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
        if {[llength $args] == 2} {
            lassign $args file fileNameString
        my variable trackedStrings
        set filePath [$file getPath]
        if {[my [jsupermethod [self class] visit] $file $fileNameString]} {
            if {[expr {![expr {[expr {[jcontains $filePath [$trackedStrings jget APPLICATION]] || [jcontains $filePath [$trackedStrings jget APP]]}] || [jcontains $filePath [$trackedStrings jget HTML_TEMP]]}]}]} {
                if {[expr {![expr {[jcontains $filePath [$trackedStrings jget TARGET_PATH_WINDOWS]] || [jcontains $filePath [$trackedStrings jget TARGET_PATH_UNIX]]}]}]} {
                    if {[[my jget gitProcessHelper] isTracked $file]} {
                        return true
                    } else {
                    }
                } else {
                }
            } else {
            }
        }
        return false
            return
        }
        return [next {*}$args]
    }
    
    
}
jregisterclass {org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor} ::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor

namespace eval ::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor {
    proc main {args} {
        set commonFileStrings [::CommonDataFileStrings::getInstance]
        set list [::BasicArrayListD new]
        $list add [$commonFileStrings jget JAVA]
        set filePath "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java"
        set result [[::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor new $list] visit [::AbFile::createAbFileFromRawPath $filePath]]
        puts [jstr [string cat [string cat $filePath " is Tracked: "] [jstr $result]]]
    }
}


