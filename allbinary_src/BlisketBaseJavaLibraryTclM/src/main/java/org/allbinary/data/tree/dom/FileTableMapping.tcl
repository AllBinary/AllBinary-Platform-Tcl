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
# package org.allbinary.data.tree.dom

if {[info object isa class ::FileTableMapping]} {
    oo::define ::FileTableMapping superclass ::JObject
} else {
oo::class create ::FileTableMapping {
    superclass ::JObject
}
}

oo::define ::FileTableMapping {
    method initDefaults_FileTableMapping {} {
        my variable file
        set file {}
    }
    method initFields_FileTableMapping {} {
        
        return
    }
    
    constructor {file} {
        my initDefaults_FileTableMapping
        next
        my jset file $file
    }
    

    method getKey {} {
        return [[my jget file] getPath]
    }
    

    method toVector {} {
        my variable file
        set filePropertyVector [::BasicArrayListD new]
        $filePropertyVector add [$file getAbsolutePath]
        $filePropertyVector add [$file getCanonicalPath]
        $filePropertyVector add [$file getName]
        $filePropertyVector add [$file getParent]
        $filePropertyVector add [$file getPath]
        return $filePropertyVector
    }
    

    method toHashMap {} {
        my variable file
        set filePropertyHashMap [[::StdUtil::getInstance] createHashMap]
        set pathData [::AbPathData::getInstance]
        set pathUtil [::PathUtil::getInstance]
        set rootFileName [$pathData getNameFromPath [$pathUtil getWithoutExtension [$file getPath]]]
        set fileData [::FileData::getInstance]
        $filePropertyHashMap put [$fileData jget ROOT_NAME] $rootFileName
        $filePropertyHashMap put [$fileData jget ISFILE] [jstr [jstr [$file isFile]]]
        $filePropertyHashMap put [$fileData jget ISDIRECTORY] [jstr [jstr [$file isDirectory]]]
        $filePropertyHashMap put [$fileData jget ISHIDDEN] [jstr [jstr [$file isHidden]]]
        $filePropertyHashMap put [$fileData jget ISABSOLUTE] [jstr [jstr [$file isAbsolute]]]
        $filePropertyHashMap put [$fileData jget ABSOLUTE_PATH] [$file getAbsolutePath]
        $filePropertyHashMap put [$fileData jget CANONICAL_PATH] [$file getCanonicalPath]
        $filePropertyHashMap put [$fileData jget NAME] [$file getName]
        $filePropertyHashMap put [$fileData jget PARENT] [$file getParent]
        $filePropertyHashMap put [$fileData jget PATH] [$file getPath]
        return $filePropertyHashMap
    }
}
jregisterclass {org.allbinary.data.tree.dom.FileTableMapping} ::FileTableMapping {::TableMappingInterface}

namespace eval ::FileTableMapping {
}


