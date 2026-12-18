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
# package org.allbinary.logic.system.loader

if {[info object isa class ::SecuredNativeLibraryInterface]} {
    oo::define ::SecuredNativeLibraryInterface superclass ::JObject
} else {
oo::class create ::SecuredNativeLibraryInterface {
    superclass ::JObject
}
}

oo::define ::SecuredNativeLibraryInterface {
    method initDefaults_SecuredNativeLibraryInterface {} {
    }
    method initFields_SecuredNativeLibraryInterface {} {
        return
    }
    

    method load {} {
        ::error [jexception AbstractMethodError load]
    }
    

    method unload {} {
        ::error [jexception AbstractMethodError unload]
    }
    

    method unlock {key} {
        ::error [jexception AbstractMethodError unlock]
    }
    

    method getLibraryName {} {
        ::error [jexception AbstractMethodError getLibraryName]
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
}
jregisterclass {org.allbinary.logic.system.loader.SecuredNativeLibraryInterface} ::SecuredNativeLibraryInterface

namespace eval ::SecuredNativeLibraryInterface {
}


