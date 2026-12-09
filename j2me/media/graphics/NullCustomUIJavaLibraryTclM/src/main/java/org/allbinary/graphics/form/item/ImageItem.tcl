# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

if {[info object isa class ::AllBinaryImageItem]} {
    oo::define ::AllBinaryImageItem superclass ::JObject
} else {
oo::class create ::AllBinaryImageItem {
    superclass ::JObject
}
}

oo::define ::AllBinaryImageItem {
    method initDefaults_AllBinaryImageItem {} {
    }
    method initFields_AllBinaryImageItem {} {
        return
    }

    constructor {} {
        my initDefaults_AllBinaryImageItem
        next
        my initFields_AllBinaryImageItem
    }
}
jregisterclass {org.allbinary.graphics.form.item.ImageItem} ::AllBinaryImageItem

namespace eval ::AllBinaryImageItem {
}


