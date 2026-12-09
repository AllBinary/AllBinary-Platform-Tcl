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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DataInputStream}

if {[info object isa class ::AbDataInputStream]} {
    oo::define ::AbDataInputStream superclass ::DataInputStream
} else {
oo::class create ::AbDataInputStream {
    superclass ::DataInputStream
}
}

oo::define ::AbDataInputStream {
    method initDefaults_AbDataInputStream {} {
    }
    method initFields_AbDataInputStream {} {
        return
    }
    
    constructor {out} {
        my initDefaults_AbDataInputStream
        next $out
        my initFields_AbDataInputStream
    }
}
jregisterclass {org.allbinary.logic.io.AbDataInputStream} ::AbDataInputStream

namespace eval ::AbDataInputStream {
}


