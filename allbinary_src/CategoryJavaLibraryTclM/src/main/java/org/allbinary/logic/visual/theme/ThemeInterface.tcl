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
# package org.allbinary.logic.visual.theme

if {[info object isa class ::ThemeInterface]} {
    oo::define ::ThemeInterface superclass ::JObject
} else {
oo::class create ::ThemeInterface {
    superclass ::JObject
}
}

oo::define ::ThemeInterface {
    method initDefaults_ThemeInterface {} {
    }
    method initFields_ThemeInterface {} {
        return
    }
    

    method getName {} {
        ::error [jexception AbstractMethodError getName]
    }
    

    method getPath {} {
        ::error [jexception AbstractMethodError getPath]
    }
    

    method getPreviewImageName {} {
        ::error [jexception AbstractMethodError getPreviewImageName]
    }
    

    method getPreviewImagePath {} {
        ::error [jexception AbstractMethodError getPreviewImagePath]
    }
}
jregisterclass {org.allbinary.logic.visual.theme.ThemeInterface} ::ThemeInterface {::TableMappingInterface}

namespace eval ::ThemeInterface {
}


