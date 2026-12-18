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
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::NativeLibraryHelperWrapper}

if {[info object isa class ::SecuredNativeLibraryHelperWrapper]} {
    oo::define ::SecuredNativeLibraryHelperWrapper superclass ::NativeLibraryHelperWrapper
} else {
oo::class create ::SecuredNativeLibraryHelperWrapper {
    superclass ::NativeLibraryHelperWrapper
}
}

oo::define ::SecuredNativeLibraryHelperWrapper {
    method initDefaults_SecuredNativeLibraryHelperWrapper {} {
        my variable securedNativeLibraryInterface
        set securedNativeLibraryInterface {}
    }
    method initFields_SecuredNativeLibraryHelperWrapper {} {
        
        return
    }
    
    constructor {securedNativeLibraryInterface} {
        my initDefaults_SecuredNativeLibraryHelperWrapper
        next [$securedNativeLibraryInterface getLibraryName]
        my jset securedNativeLibraryInterface $securedNativeLibraryInterface
    }
    

    method unlock {abeClientInformation} {
        my variable securedNativeLibraryInterface
        return [$securedNativeLibraryInterface unlock [[::AbKeys::getInstance] getKey $abeClientInformation [$securedNativeLibraryInterface getName]]]
    }
}
jregisterclass {org.allbinary.logic.system.loader.SecuredNativeLibraryHelperWrapper} ::SecuredNativeLibraryHelperWrapper

namespace eval ::SecuredNativeLibraryHelperWrapper {
}


