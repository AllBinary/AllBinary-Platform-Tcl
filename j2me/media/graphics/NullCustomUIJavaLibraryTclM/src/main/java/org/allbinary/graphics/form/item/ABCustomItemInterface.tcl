# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

if {[info object isa class ::ABCustomItemInterface]} {
    oo::define ::ABCustomItemInterface superclass ::JObject
} else {
oo::class create ::ABCustomItemInterface {
    superclass ::JObject
}
}

oo::define ::ABCustomItemInterface {
    method initDefaults_ABCustomItemInterface {} {
    }
    method initFields_ABCustomItemInterface {} {
        return
    }
    

    method getMinimumWidth {} {
        ::error [jexception AbstractMethodError getMinimumWidth]
    }
    

    method getMinimumHeight {} {
        ::error [jexception AbstractMethodError getMinimumHeight]
    }
    

    method getLabel {} {
        ::error [jexception AbstractMethodError getLabel]
    }
    

    method paintXY {graphics x y} {
        ::error [jexception AbstractMethodError paintXY]
    }
    

    method paintUnselected {graphics x y} {
        ::error [jexception AbstractMethodError paintUnselected]
    }
}
jregisterclass {org.allbinary.graphics.form.item.ABCustomItemInterface} ::ABCustomItemInterface

namespace eval ::ABCustomItemInterface {
}


