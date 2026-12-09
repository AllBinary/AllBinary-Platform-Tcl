# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

if {[info object isa class ::TextFieldItemHelper]} {
    oo::define ::TextFieldItemHelper superclass ::JObject
} else {
oo::class create ::TextFieldItemHelper {
    superclass ::JObject
}
}

oo::define ::TextFieldItemHelper {
    method initDefaults_TextFieldItemHelper {} {
    }
    method initFields_TextFieldItemHelper {} {
        return
    }

    constructor {} {
        my initDefaults_TextFieldItemHelper
        next
        my initFields_TextFieldItemHelper
    }
}
jregisterclass {org.allbinary.graphics.form.item.TextFieldItemHelper} ::TextFieldItemHelper

namespace eval ::TextFieldItemHelper {
}


