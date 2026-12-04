# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABCustomItem}

if {[info object isa class ::ABCustomImageItem]} {
    oo::define ::ABCustomImageItem superclass ::ABCustomItem
} else {
oo::class create ::ABCustomImageItem {
    superclass ::ABCustomItem
}
}

oo::define ::ABCustomImageItem {
    method initFields_ABCustomImageItem {} {
        my jset yOffset 0
        my jset yOffset 0
        return
    }
    

    constructor {label image layout altText basicColor yOffset} {
        next $label $basicColor $basicColor
        my initFields_ABCustomImageItem
    }
    

    method getImage {} {
        return [::NullImage::staticGet_NULL_IMAGE]
    }
}

namespace eval ::ABCustomImageItem {
}


