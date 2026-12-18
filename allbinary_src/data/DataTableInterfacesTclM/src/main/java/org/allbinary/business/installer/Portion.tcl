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
# package org.allbinary.business.installer

if {[info object isa class ::Portion]} {
    oo::define ::Portion superclass ::JObject
} else {
oo::class create ::Portion {
    superclass ::JObject
}
}

oo::define ::Portion {
    method initDefaults_Portion {} {
        my variable current total
        set current {}
        set total {}
    }
    method initFields_Portion {} {
        
        
        return
    }
    
    constructor {hashMap} {
        my initDefaults_Portion
        next
        my jset current [$hashMap get "current"]
        my jset total [$hashMap get "total"]
    }
    

    method getCurrent {} {
        return [my jget current]
    }
    

    method getTotal {} {
        return [my jget total]
    }
}
jregisterclass {org.allbinary.business.installer.Portion} ::Portion

namespace eval ::Portion {
}


