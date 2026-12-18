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
# package org.allbinary.logic.control.contraints.display.browser

if {[info object isa class ::DisplayInBrowserContraints]} {
    oo::define ::DisplayInBrowserContraints superclass ::JObject
} else {
oo::class create ::DisplayInBrowserContraints {
    superclass ::JObject
}
}

oo::define ::DisplayInBrowserContraints {
    method initDefaults_DisplayInBrowserContraints {} {
        my variable frameable mountable quickFrameable mountedLink
        set frameable false
        set mountable false
        set quickFrameable false
        set mountedLink {}
    }
    method initFields_DisplayInBrowserContraints {} {
        
        
        
        
        return
    }
    
    constructor {node} {
        my initDefaults_DisplayInBrowserContraints
        next
    }
    

    method isMountable {} {
        return [my jget mountable]
    }
    

    method setMountable {mountable} {
        my jset mountable $mountable
    }
    

    method isFrameable {} {
        return [my jget frameable]
    }
    

    method setFrameable {frameable} {
        my jset frameable $frameable
    }
    

    method isQuickFrameable {} {
        return [my jget quickFrameable]
    }
    

    method setQuickFrameable {quickFrameable} {
        my jset quickFrameable $quickFrameable
    }
    

    method getMountedLink {} {
        return [my jget mountedLink]
    }
    

    method setMountedLink {mountedLink} {
        my jset mountedLink $mountedLink
    }
}
jregisterclass {org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints} ::DisplayInBrowserContraints {::DisplayInBrowserContraintsInterface}

namespace eval ::DisplayInBrowserContraints {
}


