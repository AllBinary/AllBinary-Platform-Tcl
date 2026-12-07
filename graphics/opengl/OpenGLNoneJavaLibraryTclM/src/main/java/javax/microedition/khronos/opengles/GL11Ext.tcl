# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles

if {[info object isa class ::GL11Ext]} {
    oo::define ::GL11Ext superclass ::JObject
} else {
oo::class create ::GL11Ext {
    superclass ::JObject
}
}

oo::define ::GL11Ext {
    method initDefaults_GL11Ext {} {
    }
    method initFields_GL11Ext {} {
        return
    }
    

    method glTexParameterfv {target pname param offset} {
        ::error [jexception AbstractMethodError glTexParameterfv]
    }
    

    method glCurrentPaletteMatrixOES {matrixpaletteindex} {
        ::error [jexception AbstractMethodError glCurrentPaletteMatrixOES]
    }
    

    method glDrawTexfOES {x y z width height} {
        ::error [jexception AbstractMethodError glDrawTexfOES]
    }
    
    method glDrawTexfvOES {args} {
        if {[llength $args] == 2} {
            lassign $args coords offset
        ::error [jexception AbstractMethodError glDrawTexfvOES]
            return
        }
        if {[llength $args] == 1} {
            lassign $args coords
        ::error [jexception AbstractMethodError glDrawTexfvOES]
            return
        }
        return [next {*}$args]
    }
    
    

    method glDrawTexiOES {x y z width height} {
        ::error [jexception AbstractMethodError glDrawTexiOES]
    }
    
    method glDrawTexivOES {args} {
        if {[llength $args] == 2} {
            lassign $args coords offset
        ::error [jexception AbstractMethodError glDrawTexivOES]
            return
        }
        if {[llength $args] == 1} {
            lassign $args coords
        ::error [jexception AbstractMethodError glDrawTexivOES]
            return
        }
        return [next {*}$args]
    }
    
    

    method glDrawTexsOES {x y z width height} {
        ::error [jexception AbstractMethodError glDrawTexsOES]
    }
    
    method glDrawTexsvOES {args} {
        if {[llength $args] == 2} {
            lassign $args coords offset
        ::error [jexception AbstractMethodError glDrawTexsvOES]
            return
        }
        if {[llength $args] == 1} {
            lassign $args coords
        ::error [jexception AbstractMethodError glDrawTexsvOES]
            return
        }
        return [next {*}$args]
    }
    
    

    method glDrawTexxOES {x y z width height} {
        ::error [jexception AbstractMethodError glDrawTexxOES]
    }
    
    method glDrawTexxvOES {args} {
        if {[llength $args] == 2} {
            lassign $args coords offset
        ::error [jexception AbstractMethodError glDrawTexxvOES]
            return
        }
        if {[llength $args] == 1} {
            lassign $args coords
        ::error [jexception AbstractMethodError glDrawTexxvOES]
            return
        }
        return [next {*}$args]
    }
    
    

    method glEnable {cap} {
        ::error [jexception AbstractMethodError glEnable]
    }
    

    method glEnableClientState {array} {
        ::error [jexception AbstractMethodError glEnableClientState]
    }
    

    method glLoadPaletteFromModelViewMatrixOES {} {
        ::error [jexception AbstractMethodError glLoadPaletteFromModelViewMatrixOES]
    }
    
    method glMatrixIndexPointerOES {args} {
        if {[llength $args] == 4 && [joverload $args {INT INT INT Buffer}]} {
            lassign $args size type stride pointer
        ::error [jexception AbstractMethodError glMatrixIndexPointerOES]
            return
        }
        if {[llength $args] == 4 && [joverload $args {INT INT INT INT}]} {
            lassign $args size type stride offset
        ::error [jexception AbstractMethodError glMatrixIndexPointerOES]
            return
        }
        return [next {*}$args]
    }
    
    
    method glWeightPointerOES {args} {
        if {[llength $args] == 4 && [joverload $args {INT INT INT Buffer}]} {
            lassign $args size type stride pointer
        ::error [jexception AbstractMethodError glWeightPointerOES]
            return
        }
        if {[llength $args] == 4 && [joverload $args {INT INT INT INT}]} {
            lassign $args size type stride offset
        ::error [jexception AbstractMethodError glWeightPointerOES]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {javax.microedition.khronos.opengles.GL11Ext} ::GL11Ext {::GL}

namespace eval ::GL11Ext {
    variable GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESValue {}
    variable GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESSet 0
    proc staticGet_GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES {} {
        variable GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESValue
        variable GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESSet
        if {!$GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESSet} {
            set GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESSet 1
            set GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESValue 35742
        }
        return $GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESValue
    }
    proc staticSet_GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES {value} {
        variable GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESValue
        variable GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESSet
        set GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESSet 1
        set GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OESValue $value
    }
    variable GL_MATRIX_INDEX_ARRAY_OESValue {}
    variable GL_MATRIX_INDEX_ARRAY_OESSet 0
    proc staticGet_GL_MATRIX_INDEX_ARRAY_OES {} {
        variable GL_MATRIX_INDEX_ARRAY_OESValue
        variable GL_MATRIX_INDEX_ARRAY_OESSet
        if {!$GL_MATRIX_INDEX_ARRAY_OESSet} {
            set GL_MATRIX_INDEX_ARRAY_OESSet 1
            set GL_MATRIX_INDEX_ARRAY_OESValue 34884
        }
        return $GL_MATRIX_INDEX_ARRAY_OESValue
    }
    proc staticSet_GL_MATRIX_INDEX_ARRAY_OES {value} {
        variable GL_MATRIX_INDEX_ARRAY_OESValue
        variable GL_MATRIX_INDEX_ARRAY_OESSet
        set GL_MATRIX_INDEX_ARRAY_OESSet 1
        set GL_MATRIX_INDEX_ARRAY_OESValue $value
    }
    variable GL_MATRIX_INDEX_ARRAY_POINTER_OESValue {}
    variable GL_MATRIX_INDEX_ARRAY_POINTER_OESSet 0
    proc staticGet_GL_MATRIX_INDEX_ARRAY_POINTER_OES {} {
        variable GL_MATRIX_INDEX_ARRAY_POINTER_OESValue
        variable GL_MATRIX_INDEX_ARRAY_POINTER_OESSet
        if {!$GL_MATRIX_INDEX_ARRAY_POINTER_OESSet} {
            set GL_MATRIX_INDEX_ARRAY_POINTER_OESSet 1
            set GL_MATRIX_INDEX_ARRAY_POINTER_OESValue 34889
        }
        return $GL_MATRIX_INDEX_ARRAY_POINTER_OESValue
    }
    proc staticSet_GL_MATRIX_INDEX_ARRAY_POINTER_OES {value} {
        variable GL_MATRIX_INDEX_ARRAY_POINTER_OESValue
        variable GL_MATRIX_INDEX_ARRAY_POINTER_OESSet
        set GL_MATRIX_INDEX_ARRAY_POINTER_OESSet 1
        set GL_MATRIX_INDEX_ARRAY_POINTER_OESValue $value
    }
    variable GL_MATRIX_INDEX_ARRAY_SIZE_OESValue {}
    variable GL_MATRIX_INDEX_ARRAY_SIZE_OESSet 0
    proc staticGet_GL_MATRIX_INDEX_ARRAY_SIZE_OES {} {
        variable GL_MATRIX_INDEX_ARRAY_SIZE_OESValue
        variable GL_MATRIX_INDEX_ARRAY_SIZE_OESSet
        if {!$GL_MATRIX_INDEX_ARRAY_SIZE_OESSet} {
            set GL_MATRIX_INDEX_ARRAY_SIZE_OESSet 1
            set GL_MATRIX_INDEX_ARRAY_SIZE_OESValue 34886
        }
        return $GL_MATRIX_INDEX_ARRAY_SIZE_OESValue
    }
    proc staticSet_GL_MATRIX_INDEX_ARRAY_SIZE_OES {value} {
        variable GL_MATRIX_INDEX_ARRAY_SIZE_OESValue
        variable GL_MATRIX_INDEX_ARRAY_SIZE_OESSet
        set GL_MATRIX_INDEX_ARRAY_SIZE_OESSet 1
        set GL_MATRIX_INDEX_ARRAY_SIZE_OESValue $value
    }
    variable GL_MATRIX_INDEX_ARRAY_STRIDE_OESValue {}
    variable GL_MATRIX_INDEX_ARRAY_STRIDE_OESSet 0
    proc staticGet_GL_MATRIX_INDEX_ARRAY_STRIDE_OES {} {
        variable GL_MATRIX_INDEX_ARRAY_STRIDE_OESValue
        variable GL_MATRIX_INDEX_ARRAY_STRIDE_OESSet
        if {!$GL_MATRIX_INDEX_ARRAY_STRIDE_OESSet} {
            set GL_MATRIX_INDEX_ARRAY_STRIDE_OESSet 1
            set GL_MATRIX_INDEX_ARRAY_STRIDE_OESValue 34888
        }
        return $GL_MATRIX_INDEX_ARRAY_STRIDE_OESValue
    }
    proc staticSet_GL_MATRIX_INDEX_ARRAY_STRIDE_OES {value} {
        variable GL_MATRIX_INDEX_ARRAY_STRIDE_OESValue
        variable GL_MATRIX_INDEX_ARRAY_STRIDE_OESSet
        set GL_MATRIX_INDEX_ARRAY_STRIDE_OESSet 1
        set GL_MATRIX_INDEX_ARRAY_STRIDE_OESValue $value
    }
    variable GL_MATRIX_INDEX_ARRAY_TYPE_OESValue {}
    variable GL_MATRIX_INDEX_ARRAY_TYPE_OESSet 0
    proc staticGet_GL_MATRIX_INDEX_ARRAY_TYPE_OES {} {
        variable GL_MATRIX_INDEX_ARRAY_TYPE_OESValue
        variable GL_MATRIX_INDEX_ARRAY_TYPE_OESSet
        if {!$GL_MATRIX_INDEX_ARRAY_TYPE_OESSet} {
            set GL_MATRIX_INDEX_ARRAY_TYPE_OESSet 1
            set GL_MATRIX_INDEX_ARRAY_TYPE_OESValue 34887
        }
        return $GL_MATRIX_INDEX_ARRAY_TYPE_OESValue
    }
    proc staticSet_GL_MATRIX_INDEX_ARRAY_TYPE_OES {value} {
        variable GL_MATRIX_INDEX_ARRAY_TYPE_OESValue
        variable GL_MATRIX_INDEX_ARRAY_TYPE_OESSet
        set GL_MATRIX_INDEX_ARRAY_TYPE_OESSet 1
        set GL_MATRIX_INDEX_ARRAY_TYPE_OESValue $value
    }
    variable GL_MATRIX_PALETTE_OESValue {}
    variable GL_MATRIX_PALETTE_OESSet 0
    proc staticGet_GL_MATRIX_PALETTE_OES {} {
        variable GL_MATRIX_PALETTE_OESValue
        variable GL_MATRIX_PALETTE_OESSet
        if {!$GL_MATRIX_PALETTE_OESSet} {
            set GL_MATRIX_PALETTE_OESSet 1
            set GL_MATRIX_PALETTE_OESValue 34880
        }
        return $GL_MATRIX_PALETTE_OESValue
    }
    proc staticSet_GL_MATRIX_PALETTE_OES {value} {
        variable GL_MATRIX_PALETTE_OESValue
        variable GL_MATRIX_PALETTE_OESSet
        set GL_MATRIX_PALETTE_OESSet 1
        set GL_MATRIX_PALETTE_OESValue $value
    }
    variable GL_MAX_PALETTE_MATRICES_OESValue {}
    variable GL_MAX_PALETTE_MATRICES_OESSet 0
    proc staticGet_GL_MAX_PALETTE_MATRICES_OES {} {
        variable GL_MAX_PALETTE_MATRICES_OESValue
        variable GL_MAX_PALETTE_MATRICES_OESSet
        if {!$GL_MAX_PALETTE_MATRICES_OESSet} {
            set GL_MAX_PALETTE_MATRICES_OESSet 1
            set GL_MAX_PALETTE_MATRICES_OESValue 34882
        }
        return $GL_MAX_PALETTE_MATRICES_OESValue
    }
    proc staticSet_GL_MAX_PALETTE_MATRICES_OES {value} {
        variable GL_MAX_PALETTE_MATRICES_OESValue
        variable GL_MAX_PALETTE_MATRICES_OESSet
        set GL_MAX_PALETTE_MATRICES_OESSet 1
        set GL_MAX_PALETTE_MATRICES_OESValue $value
    }
    variable GL_MAX_VERTEX_UNITS_OESValue {}
    variable GL_MAX_VERTEX_UNITS_OESSet 0
    proc staticGet_GL_MAX_VERTEX_UNITS_OES {} {
        variable GL_MAX_VERTEX_UNITS_OESValue
        variable GL_MAX_VERTEX_UNITS_OESSet
        if {!$GL_MAX_VERTEX_UNITS_OESSet} {
            set GL_MAX_VERTEX_UNITS_OESSet 1
            set GL_MAX_VERTEX_UNITS_OESValue 34468
        }
        return $GL_MAX_VERTEX_UNITS_OESValue
    }
    proc staticSet_GL_MAX_VERTEX_UNITS_OES {value} {
        variable GL_MAX_VERTEX_UNITS_OESValue
        variable GL_MAX_VERTEX_UNITS_OESSet
        set GL_MAX_VERTEX_UNITS_OESSet 1
        set GL_MAX_VERTEX_UNITS_OESValue $value
    }
    variable GL_TEXTURE_CROP_RECT_OESValue {}
    variable GL_TEXTURE_CROP_RECT_OESSet 0
    proc staticGet_GL_TEXTURE_CROP_RECT_OES {} {
        variable GL_TEXTURE_CROP_RECT_OESValue
        variable GL_TEXTURE_CROP_RECT_OESSet
        if {!$GL_TEXTURE_CROP_RECT_OESSet} {
            set GL_TEXTURE_CROP_RECT_OESSet 1
            set GL_TEXTURE_CROP_RECT_OESValue 35741
        }
        return $GL_TEXTURE_CROP_RECT_OESValue
    }
    proc staticSet_GL_TEXTURE_CROP_RECT_OES {value} {
        variable GL_TEXTURE_CROP_RECT_OESValue
        variable GL_TEXTURE_CROP_RECT_OESSet
        set GL_TEXTURE_CROP_RECT_OESSet 1
        set GL_TEXTURE_CROP_RECT_OESValue $value
    }
    variable GL_WEIGHT_ARRAY_BUFFER_BINDING_OESValue {}
    variable GL_WEIGHT_ARRAY_BUFFER_BINDING_OESSet 0
    proc staticGet_GL_WEIGHT_ARRAY_BUFFER_BINDING_OES {} {
        variable GL_WEIGHT_ARRAY_BUFFER_BINDING_OESValue
        variable GL_WEIGHT_ARRAY_BUFFER_BINDING_OESSet
        if {!$GL_WEIGHT_ARRAY_BUFFER_BINDING_OESSet} {
            set GL_WEIGHT_ARRAY_BUFFER_BINDING_OESSet 1
            set GL_WEIGHT_ARRAY_BUFFER_BINDING_OESValue 34974
        }
        return $GL_WEIGHT_ARRAY_BUFFER_BINDING_OESValue
    }
    proc staticSet_GL_WEIGHT_ARRAY_BUFFER_BINDING_OES {value} {
        variable GL_WEIGHT_ARRAY_BUFFER_BINDING_OESValue
        variable GL_WEIGHT_ARRAY_BUFFER_BINDING_OESSet
        set GL_WEIGHT_ARRAY_BUFFER_BINDING_OESSet 1
        set GL_WEIGHT_ARRAY_BUFFER_BINDING_OESValue $value
    }
    variable GL_WEIGHT_ARRAY_OESValue {}
    variable GL_WEIGHT_ARRAY_OESSet 0
    proc staticGet_GL_WEIGHT_ARRAY_OES {} {
        variable GL_WEIGHT_ARRAY_OESValue
        variable GL_WEIGHT_ARRAY_OESSet
        if {!$GL_WEIGHT_ARRAY_OESSet} {
            set GL_WEIGHT_ARRAY_OESSet 1
            set GL_WEIGHT_ARRAY_OESValue 34477
        }
        return $GL_WEIGHT_ARRAY_OESValue
    }
    proc staticSet_GL_WEIGHT_ARRAY_OES {value} {
        variable GL_WEIGHT_ARRAY_OESValue
        variable GL_WEIGHT_ARRAY_OESSet
        set GL_WEIGHT_ARRAY_OESSet 1
        set GL_WEIGHT_ARRAY_OESValue $value
    }
    variable GL_WEIGHT_ARRAY_POINTER_OESValue {}
    variable GL_WEIGHT_ARRAY_POINTER_OESSet 0
    proc staticGet_GL_WEIGHT_ARRAY_POINTER_OES {} {
        variable GL_WEIGHT_ARRAY_POINTER_OESValue
        variable GL_WEIGHT_ARRAY_POINTER_OESSet
        if {!$GL_WEIGHT_ARRAY_POINTER_OESSet} {
            set GL_WEIGHT_ARRAY_POINTER_OESSet 1
            set GL_WEIGHT_ARRAY_POINTER_OESValue 34476
        }
        return $GL_WEIGHT_ARRAY_POINTER_OESValue
    }
    proc staticSet_GL_WEIGHT_ARRAY_POINTER_OES {value} {
        variable GL_WEIGHT_ARRAY_POINTER_OESValue
        variable GL_WEIGHT_ARRAY_POINTER_OESSet
        set GL_WEIGHT_ARRAY_POINTER_OESSet 1
        set GL_WEIGHT_ARRAY_POINTER_OESValue $value
    }
    variable GL_WEIGHT_ARRAY_SIZE_OESValue {}
    variable GL_WEIGHT_ARRAY_SIZE_OESSet 0
    proc staticGet_GL_WEIGHT_ARRAY_SIZE_OES {} {
        variable GL_WEIGHT_ARRAY_SIZE_OESValue
        variable GL_WEIGHT_ARRAY_SIZE_OESSet
        if {!$GL_WEIGHT_ARRAY_SIZE_OESSet} {
            set GL_WEIGHT_ARRAY_SIZE_OESSet 1
            set GL_WEIGHT_ARRAY_SIZE_OESValue 34475
        }
        return $GL_WEIGHT_ARRAY_SIZE_OESValue
    }
    proc staticSet_GL_WEIGHT_ARRAY_SIZE_OES {value} {
        variable GL_WEIGHT_ARRAY_SIZE_OESValue
        variable GL_WEIGHT_ARRAY_SIZE_OESSet
        set GL_WEIGHT_ARRAY_SIZE_OESSet 1
        set GL_WEIGHT_ARRAY_SIZE_OESValue $value
    }
    variable GL_WEIGHT_ARRAY_STRIDE_OESValue {}
    variable GL_WEIGHT_ARRAY_STRIDE_OESSet 0
    proc staticGet_GL_WEIGHT_ARRAY_STRIDE_OES {} {
        variable GL_WEIGHT_ARRAY_STRIDE_OESValue
        variable GL_WEIGHT_ARRAY_STRIDE_OESSet
        if {!$GL_WEIGHT_ARRAY_STRIDE_OESSet} {
            set GL_WEIGHT_ARRAY_STRIDE_OESSet 1
            set GL_WEIGHT_ARRAY_STRIDE_OESValue 34474
        }
        return $GL_WEIGHT_ARRAY_STRIDE_OESValue
    }
    proc staticSet_GL_WEIGHT_ARRAY_STRIDE_OES {value} {
        variable GL_WEIGHT_ARRAY_STRIDE_OESValue
        variable GL_WEIGHT_ARRAY_STRIDE_OESSet
        set GL_WEIGHT_ARRAY_STRIDE_OESSet 1
        set GL_WEIGHT_ARRAY_STRIDE_OESValue $value
    }
    variable GL_WEIGHT_ARRAY_TYPE_OESValue {}
    variable GL_WEIGHT_ARRAY_TYPE_OESSet 0
    proc staticGet_GL_WEIGHT_ARRAY_TYPE_OES {} {
        variable GL_WEIGHT_ARRAY_TYPE_OESValue
        variable GL_WEIGHT_ARRAY_TYPE_OESSet
        if {!$GL_WEIGHT_ARRAY_TYPE_OESSet} {
            set GL_WEIGHT_ARRAY_TYPE_OESSet 1
            set GL_WEIGHT_ARRAY_TYPE_OESValue 34473
        }
        return $GL_WEIGHT_ARRAY_TYPE_OESValue
    }
    proc staticSet_GL_WEIGHT_ARRAY_TYPE_OES {value} {
        variable GL_WEIGHT_ARRAY_TYPE_OESValue
        variable GL_WEIGHT_ARRAY_TYPE_OESSet
        set GL_WEIGHT_ARRAY_TYPE_OESSet 1
        set GL_WEIGHT_ARRAY_TYPE_OESValue $value
    }
}


