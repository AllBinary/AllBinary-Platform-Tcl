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
    method initDefaults_ABCustomImageItem {} {
        my variable yOffset
        set yOffset 0
    }
    method initFields_ABCustomImageItem {} {
        my jset yOffset 0
        return
    }
    
    constructor {label image layout altText basicColor yOffset} {
        my initDefaults_ABCustomImageItem
        next $label $basicColor $basicColor
        my initFields_ABCustomImageItem
    }
    
    method getImage {args} {
        if {[llength $args] == 0} {
        return [::NullImage::staticGet_NULL_IMAGE]
            return
        }
        return [next {*}$args]
    }
}
jregisterclass {org.allbinary.graphics.form.item.ABCustomImageItem} ::ABCustomImageItem

namespace eval ::ABCustomImageItem {
}


