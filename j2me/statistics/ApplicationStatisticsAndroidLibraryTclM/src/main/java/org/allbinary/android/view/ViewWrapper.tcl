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
# package org.allbinary.android.view
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BaseViewWrapper}

if {[info object isa class ::ViewWrapper]} {
    oo::define ::ViewWrapper superclass ::BaseViewWrapper
} else {
oo::class create ::ViewWrapper {
    superclass ::BaseViewWrapper
}
}

oo::define ::ViewWrapper {
    method initDefaults_ViewWrapper {} {
        my variable view
        set view {}
    }
    method initFields_ViewWrapper {} {
        
        return
    }
    
    constructor {view} {
        my initDefaults_ViewWrapper
        next
        my jset view $view
    }
    

    method invalidate {} {
        [my jget view] invalidate
    }
    

    method postInvalidate {} {
        [my jget view] postInvalidate
    }
}
jregisterclass {org.allbinary.android.view.ViewWrapper} ::ViewWrapper

namespace eval ::ViewWrapper {
}


