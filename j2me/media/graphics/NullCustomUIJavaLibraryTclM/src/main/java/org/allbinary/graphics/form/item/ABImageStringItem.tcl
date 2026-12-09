# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

if {[info object isa class ::ABImageStringItem]} {
    oo::define ::ABImageStringItem superclass ::JObject
} else {
oo::class create ::ABImageStringItem {
    superclass ::JObject
}
}

oo::define ::ABImageStringItem {
    method initDefaults_ABImageStringItem {} {
    }
    method initFields_ABImageStringItem {} {
        return
    }

    constructor {} {
        my initDefaults_ABImageStringItem
        next
        my initFields_ABImageStringItem
    }
}
jregisterclass {org.allbinary.graphics.form.item.ABImageStringItem} ::ABImageStringItem

namespace eval ::ABImageStringItem {
}


