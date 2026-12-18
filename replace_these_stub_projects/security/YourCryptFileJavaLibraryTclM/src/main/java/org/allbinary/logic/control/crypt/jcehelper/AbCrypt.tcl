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
# package org.allbinary.logic.control.crypt.jcehelper

if {[info object isa class ::AbCrypt]} {
    oo::define ::AbCrypt superclass ::JObject
} else {
oo::class create ::AbCrypt {
    superclass ::JObject
}
}

oo::define ::AbCrypt {
    method initDefaults_AbCrypt {} {
    }
    method initFields_AbCrypt {} {
        return
    }
    
    constructor {algorithm key} {
        next
    }
    

    method encrypt {array} {
        return {}
    }
    

    method decrypt {array} {
        return {}
    }
    

    method mutilate {array} {
        return {}
    }
}
jregisterclass {org.allbinary.logic.control.crypt.jcehelper.AbCrypt} ::AbCrypt

namespace eval ::AbCrypt {
}


