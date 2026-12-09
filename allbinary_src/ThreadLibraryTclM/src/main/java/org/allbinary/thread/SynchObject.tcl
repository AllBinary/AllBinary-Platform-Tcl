# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.thread

if {[info object isa class ::SynchObject]} {
    oo::define ::SynchObject superclass ::JObject
} else {
oo::class create ::SynchObject {
    superclass ::JObject
}
}

oo::define ::SynchObject {
    method initDefaults_SynchObject {} {
    }
    method initFields_SynchObject {} {
        return
    }

    constructor {} {
        my initDefaults_SynchObject
        next
        my initFields_SynchObject
    }
}
jregisterclass {org.allbinary.thread.SynchObject} ::SynchObject

namespace eval ::SynchObject {
}


