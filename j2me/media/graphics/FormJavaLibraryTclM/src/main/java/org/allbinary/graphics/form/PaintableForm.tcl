# Generated Code Do Not Modify
# package org.allbinary.graphics.form
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::ABCustomForm}

if {[info object isa class ::PaintableForm]} {
    oo::define ::PaintableForm superclass ::ABCustomForm
} else {
oo::class create ::PaintableForm {
    superclass ::ABCustomForm
}
}

oo::define ::PaintableForm {
    method initDefaults_PaintableForm {} {
        my variable canvasStrings rectangle x y formType
        set canvasStrings {}
        set rectangle {}
        set x 0
        set y 0
        set formType {}
    }
    method initFields_PaintableForm {} {
        my jset canvasStrings [::CanvasStrings::getInstance]
        my jset rectangle [::RectangleFactory::staticGet_SINGLETON]
        
        
        my jset formType [[::FormTypeFactory::getInstance] jget NULL_FORM_TYPE]
        return
    }
    
    
    constructor {title items backgroundBasicColor foregroundBasicColor} {
        my initDefaults_PaintableForm
        next $title $items $backgroundBasicColor $foregroundBasicColor
        my initFields_PaintableForm
        my setSelectedIndex 0
    }
    
    method init {args} {
        if {[llength $args] == 2} {
            lassign $args rectangle formType
        my jset rectangle $rectangle
        set point [[my jget rectangle] getPoint]
        my jset x [$point getX]
        my jset y [$point getY]
        my jset formType $formType
            return
        }
        return [next {*}$args]
    }
    

    method getWidth {} {
        return [[my jget rectangle] getWidth]
    }
}
jregisterclass {org.allbinary.graphics.form.PaintableForm} ::PaintableForm

namespace eval ::PaintableForm {
    variable NULL_PAINTABLE_FORMValue {}
    variable NULL_PAINTABLE_FORMSet 0
    proc staticGet_NULL_PAINTABLE_FORM {} {
        variable NULL_PAINTABLE_FORMValue
        variable NULL_PAINTABLE_FORMSet
        if {!$NULL_PAINTABLE_FORMSet} {
            set NULL_PAINTABLE_FORMSet 1
            set NULL_PAINTABLE_FORMValue [[::NullUtil::getInstance] jget NULL_OBJECT]
        }
        return $NULL_PAINTABLE_FORMValue
    }
    proc staticSet_NULL_PAINTABLE_FORM {value} {
        variable NULL_PAINTABLE_FORMValue
        variable NULL_PAINTABLE_FORMSet
        set NULL_PAINTABLE_FORMSet 1
        set NULL_PAINTABLE_FORMValue $value
    }
    proc getNullPaintableForm {} {
        if {[expr {[::PaintableForm::staticGet_NULL_PAINTABLE_FORM] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::PaintableForm::staticSet_NULL_PAINTABLE_FORM [::PaintableForm new [[::StringUtil::getInstance] jget EMPTY_STRING] [jarray 0 {} {ClassOrInterfaceType}] [[::BasicColorFactory::getInstance] jget BLACK] [[::BasicColorFactory::getInstance] jget WHITE]]
        }
        return [::PaintableForm::staticGet_NULL_PAINTABLE_FORM]
    }
}


