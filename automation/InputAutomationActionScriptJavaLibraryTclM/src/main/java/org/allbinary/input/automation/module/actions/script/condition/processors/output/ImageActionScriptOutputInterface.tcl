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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

if {[info object isa class ::ImageActionScriptOutputInterface]} {
    oo::define ::ImageActionScriptOutputInterface superclass ::JObject
} else {
oo::class create ::ImageActionScriptOutputInterface {
    superclass ::JObject
}
}

oo::define ::ImageActionScriptOutputInterface {
    method initDefaults_ImageActionScriptOutputInterface {} {
    }
    method initFields_ImageActionScriptOutputInterface {} {
        return
    }
    

    method getImageTypes {} {
        ::error [jexception AbstractMethodError getImageTypes]
    }
    

    method setImageTypes {imageTypes} {
        ::error [jexception AbstractMethodError setImageTypes]
    }
    

    method isSaved {} {
        ::error [jexception AbstractMethodError isSaved]
    }
    

    method setSaved {saved} {
        ::error [jexception AbstractMethodError setSaved]
    }
    

    method isDisplay {} {
        ::error [jexception AbstractMethodError isDisplay]
    }
    

    method setDisplay {display} {
        ::error [jexception AbstractMethodError setDisplay]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface} ::ImageActionScriptOutputInterface {::ProfileActionScriptOutputInterface}

namespace eval ::ImageActionScriptOutputInterface {
}


