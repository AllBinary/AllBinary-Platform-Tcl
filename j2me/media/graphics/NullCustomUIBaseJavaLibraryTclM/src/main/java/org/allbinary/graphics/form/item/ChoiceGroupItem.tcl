# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

if {[info object isa class ::ChoiceGroupItem]} {
    oo::define ::ChoiceGroupItem superclass ::JObject
} else {
oo::class create ::ChoiceGroupItem {
    superclass ::JObject
}
}

oo::define ::ChoiceGroupItem {
    method initDefaults_ChoiceGroupItem {} {
    }
    method initFields_ChoiceGroupItem {} {
        return
    }

    constructor {} {
        my initDefaults_ChoiceGroupItem
        next
        my initFields_ChoiceGroupItem
    }
}
jregisterclass {org.allbinary.graphics.form.item.ChoiceGroupItem} ::ChoiceGroupItem

namespace eval ::ChoiceGroupItem {
}


