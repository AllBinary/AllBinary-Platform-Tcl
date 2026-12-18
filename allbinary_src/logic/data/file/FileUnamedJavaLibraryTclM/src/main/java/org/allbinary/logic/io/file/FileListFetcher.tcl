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
# package org.allbinary.logic.io.file

if {[info object isa class ::FileListFetcher]} {
    oo::define ::FileListFetcher superclass ::JObject
} else {
oo::class create ::FileListFetcher {
    superclass ::JObject
}
}

oo::define ::FileListFetcher {
    method initDefaults_FileListFetcher {} {
        my variable subDirectory
        set subDirectory {}
    }
    method initFields_FileListFetcher {} {
        my jset subDirectory [::SubDirectory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_FileListFetcher
        next
        my initFields_FileListFetcher
    }
    
    
    method getFiles {args} {
        if {[llength $args] == 1} {
            lassign $args path
        try {
            set files [[my jget subDirectory] search [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
            return
        }
        if {[llength $args] == 2 && [joverload $args {String array_ClassOrInterfaceType}]} {
            lassign $args path includeExtensions
        try {
            set includeExtensionBasicArrayList [::BasicArrayListD new]
            set size [$includeExtensions length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $includeExtensionBasicArrayList add [$includeExtensions get $index]
            }
            set visitorFileFilter [::VisitorFileFilter new [::DirectoryOrIncludeFileExtensionBooleanFileVisitor new $includeExtensionBasicArrayList]]
            set files [[my jget subDirectory] search $visitorFileFilter [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
            return
        }
        if {[llength $args] == 2 && [joverload $args {String String}]} {
            lassign $args path includeExtension
        try {
            set includeExtensionBasicArrayList [::BasicArrayListD new]
            $includeExtensionBasicArrayList add $includeExtension
            set visitorFileFilter [::VisitorFileFilter new [::DirectoryOrIncludeFileExtensionBooleanFileVisitor new $includeExtensionBasicArrayList]]
            set files [[my jget subDirectory] search $visitorFileFilter [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
            return
        }
        if {[llength $args] == 3} {
            lassign $args path pathIncludes includeExtension
        try {
            set includeExtensionBasicArrayList [::BasicArrayListD new]
            $includeExtensionBasicArrayList add $includeExtension
            set visitorFileFilter [::VisitorFileFilter new [::DirectoryOrIncludeFileExtensionBooleanFileVisitor new $includeExtensionBasicArrayList $pathIncludes]]
            set files [[my jget subDirectory] search $visitorFileFilter [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
            return
        }
        return [next {*}$args]
    }
    
    
    
    
    method getTrackedFiles {args} {
        if {[llength $args] == 2 && [joverload $args {String array_ClassOrInterfaceType}]} {
            lassign $args path includeExtensions
        try {
            set includeExtensionBasicArrayList [::BasicArrayListD new]
            set size [$includeExtensions length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $includeExtensionBasicArrayList add [$includeExtensions get $index]
            }
            set visitorFileFilter [::VisitorFileFilter new [::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor new $includeExtensionBasicArrayList]]
            set files [[my jget subDirectory] search $visitorFileFilter [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
            return
        }
        if {[llength $args] == 2 && [joverload $args {String String}]} {
            lassign $args path includeExtension
        try {
            set includeExtensionBasicArrayList [::BasicArrayListD new]
            $includeExtensionBasicArrayList add $includeExtension
            set visitorFileFilter [::VisitorFileFilter new [::DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor new $includeExtensionBasicArrayList]]
            set files [[my jget subDirectory] search $visitorFileFilter [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
            return
        }
        return [next {*}$args]
    }
    
    

    method getDirectories {path} {
        try {
            set visitorFileFilter [::VisitorFileFilter new [::DirectoryBooleanFileVisitor new]]
            set files [[my jget subDirectory] search $visitorFileFilter [::AbFile::createAbFile $path]]
            return $files
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            $e printStackTrace
            puts [jstr [string cat [string cat [string cat "Error: " [jstr $e]] "\nMsg: "] [$e getMessage]]]
        }
        return {}
    }
}
jregisterclass {org.allbinary.logic.io.file.FileListFetcher} ::FileListFetcher

namespace eval ::FileListFetcher {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::FileListFetcher new]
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
        return [::FileListFetcher::staticGet_instance]
    }
}


