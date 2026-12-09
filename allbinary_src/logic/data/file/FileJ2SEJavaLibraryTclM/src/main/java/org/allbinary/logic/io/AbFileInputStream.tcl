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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::FileInputStream}

if {[info object isa class ::AbFileInputStream]} {
    oo::define ::AbFileInputStream superclass ::FileInputStream
} else {
oo::class create ::AbFileInputStream {
    superclass ::FileInputStream
}
}

oo::define ::AbFileInputStream {
    method initDefaults_AbFileInputStream {} {
    }
    method initFields_AbFileInputStream {} {
        return
    }
    
    constructor {name} {
        my initDefaults_AbFileInputStream
        next $name
        my initFields_AbFileInputStream
    }
    
    
}
jregisterclass {org.allbinary.logic.io.AbFileInputStream} ::AbFileInputStream

namespace eval ::AbFileInputStream {
    proc createFromAbFile {file} {
        return [::AbFileInputStream new [[::AbFileNativeUtil::get $file] getPath]]
    }
    proc createFromFile {file} {
        return [::AbFileInputStream new [$file getPath]]
    }
}


