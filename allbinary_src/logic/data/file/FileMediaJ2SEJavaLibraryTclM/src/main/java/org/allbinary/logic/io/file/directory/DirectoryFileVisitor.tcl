# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

if {[info object isa class ::DirectoryFileVisitor]} {
    oo::define ::DirectoryFileVisitor superclass ::JObject
} else {
oo::class create ::DirectoryFileVisitor {
    superclass ::JObject
}
}

oo::define ::DirectoryFileVisitor {
    method initDefaults_DirectoryFileVisitor {} {
    }
    method initFields_DirectoryFileVisitor {} {
        return
    }
    
    constructor {} {
        next
    }
    

    method accept {arg0} {
        return [junbox [my visit $arg0] booleanValue]
    }
    

    method visit {anyType} {
        set file $anyType
        set index 1
        set aFile [$file getParentFile]
        while {[expr {[set aFile [$aFile getParentFile]] ne {}}]} {
            jpostincr index 1
        }
        if {[expr {[$file isDirectory] && [expr {$index < 5}]}]} {
            return true
        }
        return false
    }
}
jregisterclass {org.allbinary.logic.io.file.directory.DirectoryFileVisitor} ::DirectoryFileVisitor {::VisitorInterface ::FileFilter}

namespace eval ::DirectoryFileVisitor {
}


