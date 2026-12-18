#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify
# package org.allbinary.opengles
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::JOGL10}

#JOGLEToKhronosGL11
if {[info object isa class ::JOGL11]} {
    oo::define ::JOGL11 superclass ::JOGL10
} else {
oo::class create ::JOGL11 {
    superclass ::JOGL10
}
}

oo::define ::JOGL11 {
    method initDefaults_JOGL11 {} {
        my variable gl11
        set gl11 {}
    }
    method initFields_JOGL11 {} {
        
        return
    }
    
    constructor {args} {
        my initDefaults_JOGL11
        set jctorCalls {}
        set jctorArgs $args
        while {1} {
            if {[llength $jctorArgs] == 1} {
                lassign $jctorArgs gl
                lappend jctorCalls [list jctor_JOGL11_1 {*}$jctorArgs]
                set jctorArgs [list $gl $gl]
                continue
            }
            if {[llength $jctorArgs] == 2} {
                lassign $jctorArgs gl gl2
                lappend jctorCalls [list jctor_JOGL11_2 {*}$jctorArgs]
                next $gl $gl2
                break
            }
            ::error "No matching JOGL11 constructor for [llength $jctorArgs] arguments"
        }
        foreach jctor [lreverse $jctorCalls] { my {*}$jctor }
    }
    method jctor_JOGL11_1 {gl} {
        
    }
    
    method jctor_JOGL11_2 {gl gl2} {
        
        my jset gl11 [my getJOGLGL]
    }
    

    method glBindBuffer {target buffer} {
        [my jget gl11] glBindBuffer $target $buffer
    }
    

    method glBufferData {target size data usage} {
        [my jget gl11] glBufferData $target $size $data $usage
    }
    

    method glBufferSubData {target offset size data} {
        [my jget gl11] glBufferSubData $target $offset $size $data
    }
    
    method glClipPlanef {args} {
        if {[llength $args] == 3} {
            lassign $args plane equation offset
        [my jget gl11] glClipPlanef $plane $equation $offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args plane equation
        [my jget gl11] glClipPlanef $plane $equation
            return
        }
        return [next {*}$args]
    }
    
    

    method glColor4ub {red green blue alpha} {
        [my jget gl11] glColor4ub $red $green $blue $alpha
    }
    

    method glColorPointer {size type stride offset} {
        [my jget gl11] glColorPointer $size $type $stride $offset
    }
    
    method glDeleteBuffers {args} {
        if {[llength $args] == 3} {
            lassign $args n buffers offset
        [my jget gl11] glDeleteBuffers $n $buffers $offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args n buffers
        [my jget gl11] glDeleteBuffers $n $buffers
            return
        }
        return [next {*}$args]
    }
    
    

    method glDrawElements {mode count type offset} {
        [my jget gl11] glDrawElements $mode $count $type $offset
    }
    
    method glGenBuffers {args} {
        if {[llength $args] == 3} {
            lassign $args n buffers offset
        [my jget gl11] glGenBuffers $n $buffers $offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args n buffers
        [my jget gl11] glGenBuffers $n $buffers
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetBufferParameteriv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        [my jget gl11] glGetBufferParameteriv $target $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        [my jget gl11] glGetBufferParameteriv $target $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetClipPlanef {args} {
        if {[llength $args] == 3} {
            lassign $args pname eqn offset
        [my jget gl11] glGetClipPlanef $pname $eqn $offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname eqn
        [my jget gl11] glGetClipPlanef $pname $eqn
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetFloatv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        [my jget gl11] glGetFloatv $pname $params $offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        [my jget gl11] glGetFloatv $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetLightfv {args} {
        if {[llength $args] == 4} {
            lassign $args light pname params offset
        [my jget gl11] glGetLightfv $light $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args light pname params
        [my jget gl11] glGetLightfv $light $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetMaterialfv {args} {
        if {[llength $args] == 4} {
            lassign $args face pname params offset
        [my jget gl11] glGetMaterialfv $face $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args face pname params
        [my jget gl11] glGetMaterialfv $face $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetTexEnviv {args} {
        if {[llength $args] == 4} {
            lassign $args env pname params offset
        [my jget gl11] glGetTexEnviv $env $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args env pname params
        [my jget gl11] glGetTexEnviv $env $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetTexParameterfv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        [my jget gl11] glGetTexParameterfv $target $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        [my jget gl11] glGetTexParameterfv $target $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glGetTexParameteriv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        [my jget gl11] glGetTexParameteriv $target $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        [my jget gl11] glGetTexParameteriv $target $pname $params
            return
        }
        return [next {*}$args]
    }
    
    

    method glIsBuffer {buffer} {
        return [[my jget gl11] glIsBuffer $buffer]
    }
    

    method glIsEnabled {cap} {
        return [[my jget gl11] glIsEnabled $cap]
    }
    

    method glIsTexture {texture} {
        return [[my jget gl11] glIsTexture $texture]
    }
    

    method glNormalPointer {type stride offset} {
        [my jget gl11] glNormalPointer $type $stride $offset
    }
    

    method glPointParameterf {pname param} {
        [my jget gl11] glPointParameterf $pname $param
    }
    
    method glPointParameterfv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        [my jget gl11] glPointParameterfv $pname $params $offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        [my jget gl11] glPointParameterfv $pname $params
            return
        }
        return [next {*}$args]
    }
    
    

    method glTexCoordPointer {size type stride offset} {
        [my jget gl11] glTexCoordPointer $size $type $stride $offset
    }
    

    method glTexEnvi {target pname param} {
        [my jget gl11] glTexEnvi $target $pname $param
    }
    
    method glTexEnviv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        [my jget gl11] glTexEnviv $target $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        [my jget gl11] glTexEnviv $target $pname $params
            return
        }
        return [next {*}$args]
    }
    
    
    method glTexParameterfv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        [my jget gl11] glTexParameterfv $target $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        [my jget gl11] glTexParameterfv $target $pname $params
            return
        }
        return [next {*}$args]
    }
    
    

    method glTexParameteri {target pname param} {
        [my jget gl11] glTexParameteri $target $pname $param
    }
    
    method glTexParameteriv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        [my jget gl11] glTexParameteriv $target $pname $params $offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        [my jget gl11] glTexParameteriv $target $pname $params
            return
        }
        return [next {*}$args]
    }
    
    

    method glTexParameterxv {target pname params offset} {
        [my jget gl11] glTexParameteriv $target $pname $params $offset
    }
    

    method glVertexPointer {size type stride offset} {
        [my jget gl11] glVertexPointer $size $type $stride $offset
    }
}
jregisterclass {org.allbinary.opengles.JOGL11} ::JOGL11 {::GL11}

namespace eval ::JOGL11 {
    proc staticGet_GL_ACTIVE_TEXTURE {} {::GL11::staticGet_GL_ACTIVE_TEXTURE}
    proc staticGet_GL_ADD_SIGNED {} {::GL11::staticGet_GL_ADD_SIGNED}
    proc staticGet_GL_ALPHA_SCALE {} {::GL11::staticGet_GL_ALPHA_SCALE}
    proc staticGet_GL_ALPHA_TEST_FUNC {} {::GL11::staticGet_GL_ALPHA_TEST_FUNC}
    proc staticGet_GL_ALPHA_TEST_REF {} {::GL11::staticGet_GL_ALPHA_TEST_REF}
    proc staticGet_GL_ARRAY_BUFFER {} {::GL11::staticGet_GL_ARRAY_BUFFER}
    proc staticGet_GL_ARRAY_BUFFER_BINDING {} {::GL11::staticGet_GL_ARRAY_BUFFER_BINDING}
    proc staticGet_GL_BLEND_DST {} {::GL11::staticGet_GL_BLEND_DST}
    proc staticGet_GL_BLEND_SRC {} {::GL11::staticGet_GL_BLEND_SRC}
    proc staticGet_GL_BUFFER_ACCESS {} {::GL11::staticGet_GL_BUFFER_ACCESS}
    proc staticGet_GL_BUFFER_SIZE {} {::GL11::staticGet_GL_BUFFER_SIZE}
    proc staticGet_GL_BUFFER_USAGE {} {::GL11::staticGet_GL_BUFFER_USAGE}
    proc staticGet_GL_CLIENT_ACTIVE_TEXTURE {} {::GL11::staticGet_GL_CLIENT_ACTIVE_TEXTURE}
    proc staticGet_GL_CLIP_PLANE0 {} {::GL11::staticGet_GL_CLIP_PLANE0}
    proc staticGet_GL_CLIP_PLANE1 {} {::GL11::staticGet_GL_CLIP_PLANE1}
    proc staticGet_GL_CLIP_PLANE2 {} {::GL11::staticGet_GL_CLIP_PLANE2}
    proc staticGet_GL_CLIP_PLANE3 {} {::GL11::staticGet_GL_CLIP_PLANE3}
    proc staticGet_GL_CLIP_PLANE4 {} {::GL11::staticGet_GL_CLIP_PLANE4}
    proc staticGet_GL_CLIP_PLANE5 {} {::GL11::staticGet_GL_CLIP_PLANE5}
    proc staticGet_GL_COLOR_ARRAY_BUFFER_BINDING {} {::GL11::staticGet_GL_COLOR_ARRAY_BUFFER_BINDING}
    proc staticGet_GL_COLOR_ARRAY_POINTER {} {::GL11::staticGet_GL_COLOR_ARRAY_POINTER}
    proc staticGet_GL_COLOR_ARRAY_SIZE {} {::GL11::staticGet_GL_COLOR_ARRAY_SIZE}
    proc staticGet_GL_COLOR_ARRAY_STRIDE {} {::GL11::staticGet_GL_COLOR_ARRAY_STRIDE}
    proc staticGet_GL_COLOR_ARRAY_TYPE {} {::GL11::staticGet_GL_COLOR_ARRAY_TYPE}
    proc staticGet_GL_COLOR_CLEAR_VALUE {} {::GL11::staticGet_GL_COLOR_CLEAR_VALUE}
    proc staticGet_GL_COLOR_WRITEMASK {} {::GL11::staticGet_GL_COLOR_WRITEMASK}
    proc staticGet_GL_COMBINE {} {::GL11::staticGet_GL_COMBINE}
    proc staticGet_GL_COMBINE_ALPHA {} {::GL11::staticGet_GL_COMBINE_ALPHA}
    proc staticGet_GL_COMBINE_RGB {} {::GL11::staticGet_GL_COMBINE_RGB}
    proc staticGet_GL_CONSTANT {} {::GL11::staticGet_GL_CONSTANT}
    proc staticGet_GL_COORD_REPLACE_OES {} {::GL11::staticGet_GL_COORD_REPLACE_OES}
    proc staticGet_GL_CULL_FACE_MODE {} {::GL11::staticGet_GL_CULL_FACE_MODE}
    proc staticGet_GL_CURRENT_COLOR {} {::GL11::staticGet_GL_CURRENT_COLOR}
    proc staticGet_GL_CURRENT_NORMAL {} {::GL11::staticGet_GL_CURRENT_NORMAL}
    proc staticGet_GL_CURRENT_TEXTURE_COORDS {} {::GL11::staticGet_GL_CURRENT_TEXTURE_COORDS}
    proc staticGet_GL_DEPTH_CLEAR_VALUE {} {::GL11::staticGet_GL_DEPTH_CLEAR_VALUE}
    proc staticGet_GL_DEPTH_FUNC {} {::GL11::staticGet_GL_DEPTH_FUNC}
    proc staticGet_GL_DEPTH_RANGE {} {::GL11::staticGet_GL_DEPTH_RANGE}
    proc staticGet_GL_DEPTH_WRITEMASK {} {::GL11::staticGet_GL_DEPTH_WRITEMASK}
    proc staticGet_GL_DOT3_RGB {} {::GL11::staticGet_GL_DOT3_RGB}
    proc staticGet_GL_DOT3_RGBA {} {::GL11::staticGet_GL_DOT3_RGBA}
    proc staticGet_GL_DYNAMIC_DRAW {} {::GL11::staticGet_GL_DYNAMIC_DRAW}
    proc staticGet_GL_ELEMENT_ARRAY_BUFFER {} {::GL11::staticGet_GL_ELEMENT_ARRAY_BUFFER}
    proc staticGet_GL_ELEMENT_ARRAY_BUFFER_BINDING {} {::GL11::staticGet_GL_ELEMENT_ARRAY_BUFFER_BINDING}
    proc staticGet_GL_FRONT_FACE {} {::GL11::staticGet_GL_FRONT_FACE}
    proc staticGet_GL_GENERATE_MIPMAP {} {::GL11::staticGet_GL_GENERATE_MIPMAP}
    proc staticGet_GL_GENERATE_MIPMAP_HINT {} {::GL11::staticGet_GL_GENERATE_MIPMAP_HINT}
    proc staticGet_GL_INTERPOLATE {} {::GL11::staticGet_GL_INTERPOLATE}
    proc staticGet_GL_LINE_WIDTH {} {::GL11::staticGet_GL_LINE_WIDTH}
    proc staticGet_GL_LOGIC_OP_MODE {} {::GL11::staticGet_GL_LOGIC_OP_MODE}
    proc staticGet_GL_MATRIX_MODE {} {::GL11::staticGet_GL_MATRIX_MODE}
    proc staticGet_GL_MAX_CLIP_PLANES {} {::GL11::staticGet_GL_MAX_CLIP_PLANES}
    proc staticGet_GL_MODELVIEW_MATRIX {} {::GL11::staticGet_GL_MODELVIEW_MATRIX}
    proc staticGet_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES {} {::GL11::staticGet_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES}
    proc staticGet_GL_MODELVIEW_STACK_DEPTH {} {::GL11::staticGet_GL_MODELVIEW_STACK_DEPTH}
    proc staticGet_GL_NORMAL_ARRAY_BUFFER_BINDING {} {::GL11::staticGet_GL_NORMAL_ARRAY_BUFFER_BINDING}
    proc staticGet_GL_NORMAL_ARRAY_POINTER {} {::GL11::staticGet_GL_NORMAL_ARRAY_POINTER}
    proc staticGet_GL_NORMAL_ARRAY_STRIDE {} {::GL11::staticGet_GL_NORMAL_ARRAY_STRIDE}
    proc staticGet_GL_NORMAL_ARRAY_TYPE {} {::GL11::staticGet_GL_NORMAL_ARRAY_TYPE}
    proc staticGet_GL_OPERAND0_ALPHA {} {::GL11::staticGet_GL_OPERAND0_ALPHA}
    proc staticGet_GL_OPERAND0_RGB {} {::GL11::staticGet_GL_OPERAND0_RGB}
    proc staticGet_GL_OPERAND1_ALPHA {} {::GL11::staticGet_GL_OPERAND1_ALPHA}
    proc staticGet_GL_OPERAND1_RGB {} {::GL11::staticGet_GL_OPERAND1_RGB}
    proc staticGet_GL_OPERAND2_ALPHA {} {::GL11::staticGet_GL_OPERAND2_ALPHA}
    proc staticGet_GL_OPERAND2_RGB {} {::GL11::staticGet_GL_OPERAND2_RGB}
    proc staticGet_GL_POINT_DISTANCE_ATTENUATION {} {::GL11::staticGet_GL_POINT_DISTANCE_ATTENUATION}
    proc staticGet_GL_POINT_FADE_THRESHOLD_SIZE {} {::GL11::staticGet_GL_POINT_FADE_THRESHOLD_SIZE}
    proc staticGet_GL_POINT_SIZE {} {::GL11::staticGet_GL_POINT_SIZE}
    proc staticGet_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES {} {::GL11::staticGet_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES}
    proc staticGet_GL_POINT_SIZE_ARRAY_OES {} {::GL11::staticGet_GL_POINT_SIZE_ARRAY_OES}
    proc staticGet_GL_POINT_SIZE_ARRAY_POINTER_OES {} {::GL11::staticGet_GL_POINT_SIZE_ARRAY_POINTER_OES}
    proc staticGet_GL_POINT_SIZE_ARRAY_STRIDE_OES {} {::GL11::staticGet_GL_POINT_SIZE_ARRAY_STRIDE_OES}
    proc staticGet_GL_POINT_SIZE_ARRAY_TYPE_OES {} {::GL11::staticGet_GL_POINT_SIZE_ARRAY_TYPE_OES}
    proc staticGet_GL_POINT_SIZE_MAX {} {::GL11::staticGet_GL_POINT_SIZE_MAX}
    proc staticGet_GL_POINT_SIZE_MIN {} {::GL11::staticGet_GL_POINT_SIZE_MIN}
    proc staticGet_GL_POINT_SPRITE_OES {} {::GL11::staticGet_GL_POINT_SPRITE_OES}
    proc staticGet_GL_POLYGON_OFFSET_FACTOR {} {::GL11::staticGet_GL_POLYGON_OFFSET_FACTOR}
    proc staticGet_GL_POLYGON_OFFSET_UNITS {} {::GL11::staticGet_GL_POLYGON_OFFSET_UNITS}
    proc staticGet_GL_PREVIOUS {} {::GL11::staticGet_GL_PREVIOUS}
    proc staticGet_GL_PRIMARY_COLOR {} {::GL11::staticGet_GL_PRIMARY_COLOR}
    proc staticGet_GL_PROJECTION_MATRIX {} {::GL11::staticGet_GL_PROJECTION_MATRIX}
    proc staticGet_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES {} {::GL11::staticGet_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES}
    proc staticGet_GL_PROJECTION_STACK_DEPTH {} {::GL11::staticGet_GL_PROJECTION_STACK_DEPTH}
    proc staticGet_GL_RGB_SCALE {} {::GL11::staticGet_GL_RGB_SCALE}
    proc staticGet_GL_SAMPLE_BUFFERS {} {::GL11::staticGet_GL_SAMPLE_BUFFERS}
    proc staticGet_GL_SAMPLE_COVERAGE_INVERT {} {::GL11::staticGet_GL_SAMPLE_COVERAGE_INVERT}
    proc staticGet_GL_SAMPLE_COVERAGE_VALUE {} {::GL11::staticGet_GL_SAMPLE_COVERAGE_VALUE}
    proc staticGet_GL_SAMPLES {} {::GL11::staticGet_GL_SAMPLES}
    proc staticGet_GL_SCISSOR_BOX {} {::GL11::staticGet_GL_SCISSOR_BOX}
    proc staticGet_GL_SHADE_MODEL {} {::GL11::staticGet_GL_SHADE_MODEL}
    proc staticGet_GL_SRC0_ALPHA {} {::GL11::staticGet_GL_SRC0_ALPHA}
    proc staticGet_GL_SRC0_RGB {} {::GL11::staticGet_GL_SRC0_RGB}
    proc staticGet_GL_SRC1_ALPHA {} {::GL11::staticGet_GL_SRC1_ALPHA}
    proc staticGet_GL_SRC1_RGB {} {::GL11::staticGet_GL_SRC1_RGB}
    proc staticGet_GL_SRC2_ALPHA {} {::GL11::staticGet_GL_SRC2_ALPHA}
    proc staticGet_GL_SRC2_RGB {} {::GL11::staticGet_GL_SRC2_RGB}
    proc staticGet_GL_STATIC_DRAW {} {::GL11::staticGet_GL_STATIC_DRAW}
    proc staticGet_GL_STENCIL_CLEAR_VALUE {} {::GL11::staticGet_GL_STENCIL_CLEAR_VALUE}
    proc staticGet_GL_STENCIL_FAIL {} {::GL11::staticGet_GL_STENCIL_FAIL}
    proc staticGet_GL_STENCIL_FUNC {} {::GL11::staticGet_GL_STENCIL_FUNC}
    proc staticGet_GL_STENCIL_PASS_DEPTH_FAIL {} {::GL11::staticGet_GL_STENCIL_PASS_DEPTH_FAIL}
    proc staticGet_GL_STENCIL_PASS_DEPTH_PASS {} {::GL11::staticGet_GL_STENCIL_PASS_DEPTH_PASS}
    proc staticGet_GL_STENCIL_REF {} {::GL11::staticGet_GL_STENCIL_REF}
    proc staticGet_GL_STENCIL_VALUE_MASK {} {::GL11::staticGet_GL_STENCIL_VALUE_MASK}
    proc staticGet_GL_STENCIL_WRITEMASK {} {::GL11::staticGet_GL_STENCIL_WRITEMASK}
    proc staticGet_GL_SUBTRACT {} {::GL11::staticGet_GL_SUBTRACT}
    proc staticGet_GL_TEXTURE_BINDING_2D {} {::GL11::staticGet_GL_TEXTURE_BINDING_2D}
    proc staticGet_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING {} {::GL11::staticGet_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING}
    proc staticGet_GL_TEXTURE_COORD_ARRAY_POINTER {} {::GL11::staticGet_GL_TEXTURE_COORD_ARRAY_POINTER}
    proc staticGet_GL_TEXTURE_COORD_ARRAY_SIZE {} {::GL11::staticGet_GL_TEXTURE_COORD_ARRAY_SIZE}
    proc staticGet_GL_TEXTURE_COORD_ARRAY_STRIDE {} {::GL11::staticGet_GL_TEXTURE_COORD_ARRAY_STRIDE}
    proc staticGet_GL_TEXTURE_COORD_ARRAY_TYPE {} {::GL11::staticGet_GL_TEXTURE_COORD_ARRAY_TYPE}
    proc staticGet_GL_TEXTURE_MATRIX {} {::GL11::staticGet_GL_TEXTURE_MATRIX}
    proc staticGet_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES {} {::GL11::staticGet_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES}
    proc staticGet_GL_TEXTURE_STACK_DEPTH {} {::GL11::staticGet_GL_TEXTURE_STACK_DEPTH}
    proc staticGet_GL_VERTEX_ARRAY_BUFFER_BINDING {} {::GL11::staticGet_GL_VERTEX_ARRAY_BUFFER_BINDING}
    proc staticGet_GL_VERTEX_ARRAY_POINTER {} {::GL11::staticGet_GL_VERTEX_ARRAY_POINTER}
    proc staticGet_GL_VERTEX_ARRAY_SIZE {} {::GL11::staticGet_GL_VERTEX_ARRAY_SIZE}
    proc staticGet_GL_VERTEX_ARRAY_STRIDE {} {::GL11::staticGet_GL_VERTEX_ARRAY_STRIDE}
    proc staticGet_GL_VERTEX_ARRAY_TYPE {} {::GL11::staticGet_GL_VERTEX_ARRAY_TYPE}
    proc staticGet_GL_VIEWPORT {} {::GL11::staticGet_GL_VIEWPORT}
    proc staticGet_GL_WRITE_ONLY {} {::GL11::staticGet_GL_WRITE_ONLY}
}


