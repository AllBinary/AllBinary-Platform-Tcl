# Generated Code Do Not Modify
# package org.allbinary.graphics.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::CustomScreen}

if {[info object isa class ::ABCustomForm]} {
    oo::define ::ABCustomForm superclass ::CustomScreen
} else {
oo::class create ::ABCustomForm {
    superclass ::CustomScreen
}
}

oo::define ::ABCustomForm {
    method initDefaults_ABCustomForm {} {
        my variable logUtil commonStrings
        set logUtil {}
        set commonStrings {}
    }
    method initFields_ABCustomForm {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        return
    }
    
    constructor {title items backgroundBasicColor foregroundBasicColor} {
        my initDefaults_ABCustomForm
        next
        my initFields_ABCustomForm
    }
    

    method getAllitems {} {
        return [jarray 0 {} {ClassOrInterfaceType}]
    }
    

    method size {} {
        return 0
    }
    

    method setSelectedIndex {index} {
    }
    

    method getSelectedIndex {} {
        return 0
    }
    

    method deleteAll {} {
    }
    
    method delete {args} {
        if {[llength $args] == 1} {
            lassign $args itemNum
            return
        }
        return [next {*}$args]
    }
    

    method append {item} {
        return [expr {-1}]
    }
    

    method insert {itemNum item} {
    }
    
    method set {args} {
        if {[llength $args] == 2} {
            lassign $args itemNum item
            return
        }
        return [next {*}$args]
    }
    
    method get {args} {
        if {[llength $args] == 1} {
            lassign $args itemNum
        return [::ABCustomItem::getNullInstance]
            return
        }
        return [next {*}$args]
    }
    

    method getWidth {} {
        ::error [jexception RuntimeException {}]
    }
    
    method paint {args} {
        if {[llength $args] == 1} {
            lassign $args graphics
            return
        }
        return [next {*}$args]
    }
    

    method getTitle {} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
}
jregisterclass {org.allbinary.graphics.form.ABCustomForm} ::ABCustomForm

namespace eval ::ABCustomForm {
}


