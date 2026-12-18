# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.graphics.threed

if {[info object isa class ::GLHolder]} {
    oo::define ::GLHolder superclass ::JObject
} else {
oo::class create ::GLHolder {
    superclass ::JObject
}
}

oo::define ::GLHolder {
    method initDefaults_GLHolder {} {
        my variable isCreated
        set isCreated false
    }
    method initFields_GLHolder {} {
        my jset isCreated true
        return
    }
    
    constructor {} {
        my initDefaults_GLHolder
        next
        my initFields_GLHolder
    }
    

    method runOnSurfaceCreated {renderer} {
    }
    

    method runOnSurfaceChanged {renderer width height} {
    }
    

    method run {renderer} {
    }
}
jregisterclass {org.allbinary.graphics.threed.GLHolder} ::GLHolder

namespace eval ::GLHolder {
}


