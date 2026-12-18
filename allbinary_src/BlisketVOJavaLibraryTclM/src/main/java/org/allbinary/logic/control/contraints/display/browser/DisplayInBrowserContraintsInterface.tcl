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

if {[info object isa class ::DisplayInBrowserContraintsInterface]} {
    oo::define ::DisplayInBrowserContraintsInterface superclass ::JObject
} else {
oo::class create ::DisplayInBrowserContraintsInterface {
    superclass ::JObject
}
}

oo::define ::DisplayInBrowserContraintsInterface {
    method initDefaults_DisplayInBrowserContraintsInterface {} {
    }
    method initFields_DisplayInBrowserContraintsInterface {} {
        return
    }
    

    method isMountable {} {
        ::error [jexception AbstractMethodError isMountable]
    }
    

    method isFrameable {} {
        ::error [jexception AbstractMethodError isFrameable]
    }
    

    method isQuickFrameable {} {
        ::error [jexception AbstractMethodError isQuickFrameable]
    }
    

    method setMountable {canBeMounted} {
        ::error [jexception AbstractMethodError setMountable]
    }
    

    method setFrameable {canBeFramed} {
        ::error [jexception AbstractMethodError setFrameable]
    }
    

    method setQuickFrameable {canBeQuickFramed} {
        ::error [jexception AbstractMethodError setQuickFrameable]
    }
    

    method setMountedLink {mountedLink} {
        ::error [jexception AbstractMethodError setMountedLink]
    }
    

    method getMountedLink {} {
        ::error [jexception AbstractMethodError getMountedLink]
    }
}
jregisterclass {org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface} ::DisplayInBrowserContraintsInterface

namespace eval ::DisplayInBrowserContraintsInterface {
}


