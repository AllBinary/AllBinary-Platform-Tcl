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

if {[info object isa class ::SubDirectory]} {
    oo::define ::SubDirectory superclass ::JObject
} else {
oo::class create ::SubDirectory {
    superclass ::JObject
}
}

oo::define ::SubDirectory {
    method initDefaults_SubDirectory {} {
        my variable directory
        set directory {}
    }
    method initFields_SubDirectory {} {
        my jset directory [::Directory::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_SubDirectory
        next
        my initFields_SubDirectory
    }
    
    method search {args} {
        if {[llength $args] == 2 && [joverload $args {FileFilter AbFile}]} {
            lassign $args fileFilter file
        return [[my jget directory] search $fileFilter $file true]
            return
        }
        if {[llength $args] == 1} {
            lassign $args file
        return [[my jget directory] search $file true]
            return
        }
        if {[llength $args] == 2 && [joverload $args {String AbFile}]} {
            lassign $args searchValue file
        return [[my jget directory] search $searchValue $file true]
            return
        }
        if {[llength $args] == 2 && [joverload $args {INT AbFile}]} {
            lassign $args level file
        return [[my jget directory] search $level $file true]
            return
        }
        return [next {*}$args]
    }
    
    
    
    
}
jregisterclass {org.allbinary.logic.io.file.directory.SubDirectory} ::SubDirectory

namespace eval ::SubDirectory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::SubDirectory new]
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
        return [::SubDirectory::staticGet_instance]
    }
    proc toString1 {files} {
        set stringBuffer [::StringMaker new]
        set NEW_LINE [[::CommonSeps::getInstance] jget NEW_LINE]
        set size [$files size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set file [$files get $index]
            $stringBuffer append [$file getPath]
            $stringBuffer append $NEW_LINE
        }
        return [jstr $stringBuffer]
    }
}


