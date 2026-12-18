# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic.communication.log

if {[info object isa class ::ExceptionFactory]} {
    oo::define ::ExceptionFactory superclass ::JObject
} else {
oo::class create ::ExceptionFactory {
    superclass ::JObject
}
}

oo::define ::ExceptionFactory {
    method initDefaults_ExceptionFactory {} {
    }
    method initFields_ExceptionFactory {} {
        return
    }

    constructor {} {
        next
    }
    
}
jregisterclass {org.allbinary.logic.communication.log.ExceptionFactory} ::ExceptionFactory

namespace eval ::ExceptionFactory {
    proc createThrowable {message} {
        return [jexception Throwable $message]
    }
}


