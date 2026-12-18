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
# package org.allbinary.input.automation.actions.script

if {[info object isa class ::ProfileActionScriptItemInterface]} {
    oo::define ::ProfileActionScriptItemInterface superclass ::JObject
} else {
oo::class create ::ProfileActionScriptItemInterface {
    superclass ::JObject
}
}

oo::define ::ProfileActionScriptItemInterface {
    method initDefaults_ProfileActionScriptItemInterface {} {
    }
    method initFields_ProfileActionScriptItemInterface {} {
        return
    }
    

    method process {frame} {
        ::error [jexception AbstractMethodError process]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface} ::ProfileActionScriptItemInterface

namespace eval ::ProfileActionScriptItemInterface {
}


