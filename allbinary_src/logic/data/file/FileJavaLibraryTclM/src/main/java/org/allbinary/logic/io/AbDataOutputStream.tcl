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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::DataOutputStream}

if {[info object isa class ::AbDataOutputStream]} {
    oo::define ::AbDataOutputStream superclass ::DataOutputStream
} else {
oo::class create ::AbDataOutputStream {
    superclass ::DataOutputStream
}
}

oo::define ::AbDataOutputStream {
    method initDefaults_AbDataOutputStream {} {
    }
    method initFields_AbDataOutputStream {} {
        return
    }
    
    constructor {out} {
        my initDefaults_AbDataOutputStream
        next $out
        my initFields_AbDataOutputStream
    }
}
jregisterclass {org.allbinary.logic.io.AbDataOutputStream} ::AbDataOutputStream

namespace eval ::AbDataOutputStream {
}


