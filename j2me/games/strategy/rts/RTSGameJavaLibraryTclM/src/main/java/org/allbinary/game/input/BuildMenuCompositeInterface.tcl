# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

if {[info object isa class ::BuildMenuCompositeInterface]} {
    oo::define ::BuildMenuCompositeInterface superclass ::JObject
} else {
oo::class create ::BuildMenuCompositeInterface {
    superclass ::JObject
}
}

oo::define ::BuildMenuCompositeInterface {
    method initDefaults_BuildMenuCompositeInterface {} {
    }
    method initFields_BuildMenuCompositeInterface {} {
        return
    }
    

    method getCurrentScrollSelectionForm {} {
        ::error [jexception AbstractMethodError getCurrentScrollSelectionForm]
    }
    

    method setCurrentScrollSelectionForm {currentScrollSelectionForm} {
        ::error [jexception AbstractMethodError setCurrentScrollSelectionForm]
    }
    

    method getBuildingScrollSelectionForm {} {
        ::error [jexception AbstractMethodError getBuildingScrollSelectionForm]
    }
}
jregisterclass {org.allbinary.game.input.BuildMenuCompositeInterface} ::BuildMenuCompositeInterface

namespace eval ::BuildMenuCompositeInterface {
}


