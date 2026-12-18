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
# package org.allbinary.bundle.logic.system.loader

if {[info object isa class ::CryptServiceFactory]} {
    oo::define ::CryptServiceFactory superclass ::JObject
} else {
oo::class create ::CryptServiceFactory {
    superclass ::JObject
}
}

oo::define ::CryptServiceFactory {
    method initDefaults_CryptServiceFactory {} {
        my variable logUtil commonStrings cryptService
        set logUtil {}
        set commonStrings {}
        set cryptService {}
    }
    method initFields_CryptServiceFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset cryptService [::CryptService new]
        return
    }
    
    constructor {} {
        my initDefaults_CryptServiceFactory
        next
        my initFields_CryptServiceFactory
    }
    

    method getService {bundle registration} {
        [my jget logUtil] putF [[my jget commonStrings] jget START] [self] "getService"
        return [my jget cryptService]
    }
    

    method ungetService {bundle registration service} {
    }
}
jregisterclass {org.allbinary.bundle.logic.system.loader.CryptServiceFactory} ::CryptServiceFactory {::ServiceFactory}

namespace eval ::CryptServiceFactory {
}


