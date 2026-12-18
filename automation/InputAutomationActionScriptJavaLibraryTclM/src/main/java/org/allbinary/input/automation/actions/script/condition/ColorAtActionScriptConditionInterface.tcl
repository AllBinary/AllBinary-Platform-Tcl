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
# package org.allbinary.input.automation.actions.script.condition

if {[info object isa class ::ColorAtActionScriptConditionInterface]} {
    oo::define ::ColorAtActionScriptConditionInterface superclass ::JObject
} else {
oo::class create ::ColorAtActionScriptConditionInterface {
    superclass ::JObject
}
}

oo::define ::ColorAtActionScriptConditionInterface {
    method initDefaults_ColorAtActionScriptConditionInterface {} {
    }
    method initFields_ColorAtActionScriptConditionInterface {} {
        return
    }
    

    method getPoint {} {
        ::error [jexception AbstractMethodError getPoint]
    }
    

    method setPoint {point} {
        ::error [jexception AbstractMethodError setPoint]
    }
    

    method getColorRangeInterface {} {
        ::error [jexception AbstractMethodError getColorRangeInterface]
    }
    

    method setColorRangeInterface {colorRangeInterface} {
        ::error [jexception AbstractMethodError setColorRangeInterface]
    }
    

    method log {} {
        ::error [jexception AbstractMethodError log]
    }
}
jregisterclass {org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface} ::ColorAtActionScriptConditionInterface

namespace eval ::ColorAtActionScriptConditionInterface {
}


