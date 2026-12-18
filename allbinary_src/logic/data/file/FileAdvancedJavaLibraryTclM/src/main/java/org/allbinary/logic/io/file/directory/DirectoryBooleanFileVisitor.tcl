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

if {[info object isa class ::DirectoryBooleanFileVisitor]} {
    oo::define ::DirectoryBooleanFileVisitor superclass ::JObject
} else {
oo::class create ::DirectoryBooleanFileVisitor {
    superclass ::JObject
}
}

oo::define ::DirectoryBooleanFileVisitor {
    method initDefaults_DirectoryBooleanFileVisitor {} {
    }
    method initFields_DirectoryBooleanFileVisitor {} {
        return
    }
    
    constructor {} {
        next
    }
    
    method visit {args} {
        if {[llength $args] == 1 && [joverload $args {Any}]} {
            lassign $args anyType
        return [my visit $anyType]
            return
        }
        if {[llength $args] == 1 && [joverload $args {AbFile}]} {
            lassign $args file
        if {[$file isDirectory]} {
            return true
        }
        return false
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor} ::DirectoryBooleanFileVisitor {::VisitorInterface}

namespace eval ::DirectoryBooleanFileVisitor {
}


