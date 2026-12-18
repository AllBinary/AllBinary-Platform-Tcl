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

if {[info object isa class ::Directory]} {
    oo::define ::Directory superclass ::JObject
} else {
oo::class create ::Directory {
    superclass ::JObject
}
}

oo::define ::Directory {
    method initDefaults_Directory {} {
    }
    method initFields_Directory {} {
        return
    }
    
    
    constructor {} {
        next
    }
    
    method create {args} {
        if {[llength $args] == 1 && [joverload $args {AbPath}]} {
            lassign $args directoryAbPath
        return [my create [$directoryAbPath toFileSystemString]]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args directory
        try {
            set directoryFile [[::FileFactory::getInstance] getInstance $directory]
            if {[expr {![$directoryFile isDirectory]}]} {
                ::PreLogUtil::put [string cat "Creating Directories: " $directory] [self] "create"
                if {[expr {![$directoryFile mkdirs]}]} {
                    return false
                }
            }
            return true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [string cat "Error Creating Directories: " $directory] [self] "create" $e
            return false
        }
            return
        }
        return [next {*}$args]
    }
    
    method remove {args} {
        if {[llength $args] == 1 && [joverload $args {AbPath}]} {
            lassign $args existingDirectoryAbPath
        my remove [$existingDirectoryAbPath toFileSystemString]
            return
        }
        if {[llength $args] == 1 && [joverload $args {String}]} {
            lassign $args existingDirectory
        set existingDirectoryFile [[::FileFactory::getInstance] getInstance $existingDirectory]
        if {[$existingDirectoryFile isDirectory]} {
            if {[expr {[[$existingDirectoryFile list] length] > 0}]} {
                ::error [jexception Exception [string cat [string cat "Did not remove category: " $existingDirectory] " because files exist"]]
            } elseif {[$existingDirectoryFile delete]} {
                ::PreLogUtil::put [string cat "Successfully Removed: " $existingDirectory] "Directory" "remove"
            }
        } else {
            ::error [jexception Exception [string cat "Category Directory Is Missing:" $existingDirectory]]
        }
            return
        }
        return [next {*}$args]
    }
    
    
    
    method search {args} {
        if {[llength $args] == 2 && [joverload $args {FileFilter AbFile}]} {
            lassign $args fileFilter file
        return [my search $fileFilter $file false]
            return
        }
        if {[llength $args] == 3 && [joverload $args {FileFilter AbFile BOOLEAN}]} {
            lassign $args fileFilter file isRecursiveSearch
        set fileList [::BasicArrayListD new]
        set recursiveFileList {}
        if {[$file isDirectory]} {
            set fileArray [$file listFilesFileFilter $fileFilter]
            if {[expr {$fileArray eq {}}]} {
                return $fileList
            }
            set files [::FileWrapperUtil::wrapFiles $fileArray]
            if {[expr {$files eq {}}]} {
                return $fileList
            }
            set size [$files length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $fileList add [$files get $index]
                if {$isRecursiveSearch} {
                    set recursiveFileList [my search $fileFilter [$files get $index] $isRecursiveSearch]
                    $fileList addAllList $recursiveFileList
                }
            }
        }
        return $fileList
            return
        }
        if {[llength $args] == 1} {
            lassign $args file
        return [my search $file false]
            return
        }
        if {[llength $args] == 2 && [joverload $args {AbFile BOOLEAN}]} {
            lassign $args file isRecursiveSearch
        set fileList [::BasicArrayListD new]
        set recursiveFileList {}
        if {[$file isDirectory]} {
            set fileArray [$file listFiles]
            if {[expr {$fileArray eq {}}]} {
                return $fileList
            }
            set files [::FileWrapperUtil::wrapFiles $fileArray]
            if {[expr {$files eq {}}]} {
                return $fileList
            }
            for {set index 0} {[expr {$index < [$files length]}]} {jpostincr index 1} {
                $fileList add [$files get $index]
                if {$isRecursiveSearch} {
                    set recursiveFileList [my search [$files get $index] $isRecursiveSearch]
                    $fileList addAllList $recursiveFileList
                }
            }
        }
        return $fileList
            return
        }
        if {[llength $args] == 2 && [joverload $args {String AbFile}]} {
            lassign $args searchValue file
        return [my search $searchValue $file false]
            return
        }
        if {[llength $args] == 3 && [joverload $args {String AbFile BOOLEAN}]} {
            lassign $args searchValue file isRecursiveSearch
        set fileList [::BasicArrayListD new]
        set recursiveFileList {}
        if {[$file isDirectory]} {
            set fileArray [$file listFiles]
            if {[expr {$fileArray eq {}}]} {
                return $fileList
            }
            set files [::FileWrapperUtil::wrapFiles $fileArray]
            if {[expr {$files eq {}}]} {
                return $fileList
            }
            for {set index 0} {[expr {$index < [$files length]}]} {jpostincr index 1} {
                if {[expr {[[[$files get $index] getPath] indexOf $searchValue] >= 0}]} {
                    $fileList add [$files get $index]
                }
                if {$isRecursiveSearch} {
                    set recursiveFileList [my search $searchValue [$files get $index] $isRecursiveSearch]
                    $fileList addAllList $recursiveFileList
                }
            }
        }
        return $fileList
            return
        }
        if {[llength $args] == 2 && [joverload $args {INT AbFile}]} {
            lassign $args level file
        return [my search $level $file false]
            return
        }
        if {[llength $args] == 3 && [joverload $args {INT AbFile BOOLEAN}]} {
            lassign $args level file isRecursiveSearch
        set fileList [::BasicArrayListD new]
        set recursiveFileList {}
        if {[$file isDirectory]} {
            set fileArray [$file listFiles]
            if {[expr {$fileArray eq {}}]} {
                return $fileList
            }
            set files [::FileWrapperUtil::wrapFiles $fileArray]
            if {[expr {$files eq {}}]} {
                return $fileList
            }
            for {set index 0} {[expr {$index < [$files length]}]} {jpostincr index 1} {
                $fileList add [$files get $index]
                if {[expr {$level <= 0}]} {
                    return $fileList
                }
                set recursiveFileList [my search [jint [expr {$level - 1}]] [$files get $index] $isRecursiveSearch]
                $fileList addAllList $recursiveFileList
            }
        }
        return $fileList
            return
        }
        return [next {*}$args]
    }
    
    
    
    
    
    
    
}
jregisterclass {org.allbinary.logic.io.file.directory.Directory} ::Directory

namespace eval ::Directory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::Directory new]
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
        return [::Directory::staticGet_instance]
    }
}


