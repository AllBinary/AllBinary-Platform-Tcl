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
# package org.allbinary.logic.io
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::AbFileInputStream}

if {[info object isa class ::AbFileLocalInputStream]} {
    oo::define ::AbFileLocalInputStream superclass ::AbFileInputStream
} else {
oo::class create ::AbFileLocalInputStream {
    superclass ::AbFileInputStream
}
}

oo::define ::AbFileLocalInputStream {
    method initDefaults_AbFileLocalInputStream {} {
    }
    method initFields_AbFileLocalInputStream {} {
        return
    }
    
    constructor {file} {
        my initDefaults_AbFileLocalInputStream
        next [[::AbFileNativeUtil::get $file] getPath]
        my initFields_AbFileLocalInputStream
    }
}
jregisterclass {org.allbinary.logic.io.AbFileLocalInputStream} ::AbFileLocalInputStream

namespace eval ::AbFileLocalInputStream {
}


