# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.device

if {[info object isa class ::NullGL10]} {
    oo::define ::NullGL10 superclass ::JObject
} else {
oo::class create ::NullGL10 {
    superclass ::JObject
}
}

oo::define ::NullGL10 {
    method initDefaults_NullGL10 {} {
    }
    method initFields_NullGL10 {} {
        return
    }

    constructor {} {
        next
    }
    

    method glActiveTexture {texture} {
        return
    }
    

    method glAlphaFunc {func ref} {
        return
    }
    

    method glAlphaFuncx {func ref} {
    }
    

    method glBindTexture {target texture} {
        return
    }
    

    method glBlendFunc {sfactor dfactor} {
        return
    }
    

    method glClear {mask} {
        return
    }
    

    method glClearColor {red green blue alpha} {
        return
    }
    

    method glClearColorx {red green blue alpha} {
    }
    

    method glClearDepthf {depth} {
        return
    }
    

    method glClearDepthx {depth} {
    }
    

    method glClearStencil {s} {
        return
    }
    

    method glClientActiveTexture {texture} {
        return
    }
    

    method glColor4f {red green blue alpha} {
        return
    }
    

    method glColor4x {red green blue alpha} {
    }
    

    method glColorMask {red green blue alpha} {
        return
    }
    

    method glColorPointer {size type stride pointer} {
        return
    }
    

    method glCompressedTexImage2D {target level internalformat width height border imageSize data} {
        return
    }
    

    method glCompressedTexSubImage2D {target level xoffset yoffset width height format imageSize data} {
        return
    }
    

    method glCopyTexImage2D {target level internalformat x y width height border} {
        return
    }
    

    method glCopyTexSubImage2D {target level xoffset yoffset x y width height} {
        return
    }
    

    method glCullFace {mode} {
        return
    }
    
    method glDeleteTextures {args} {
        if {[llength $args] == 3} {
            lassign $args n textures offset
        return
            return
        }
        if {[llength $args] == 2} {
            lassign $args n textures
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glDepthFunc {func} {
        return
    }
    

    method glDepthMask {flag} {
        return
    }
    

    method glDepthRangef {zNear zFar} {
        return
    }
    

    method glDepthRangex {zNear zFar} {
    }
    

    method glDisable {cap} {
        return
    }
    

    method glDisableClientState {array} {
        return
    }
    

    method glDrawArrays {mode first count} {
        return
    }
    

    method glDrawElements {mode count type indices} {
        return
    }
    

    method glEnable {cap} {
        return
    }
    

    method glEnableClientState {array} {
        return
    }
    

    method glFinish {} {
        return
    }
    

    method glFlush {} {
        return
    }
    

    method glFogf {pname param} {
        return
    }
    
    method glFogfv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        return
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glFogx {pname param} {
    }
    
    method glFogxv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
            return
        }
        return [next {*}$args]
    }
    
    

    method glFrontFace {mode} {
        return
    }
    

    method glFrustumf {left right bottom top zNear zFar} {
        return
    }
    

    method glFrustumx {left right bottom top zNear zFar} {
    }
    
    method glGenTextures {args} {
        if {[llength $args] == 3} {
            lassign $args n textures offset
        return
            return
        }
        if {[llength $args] == 2} {
            lassign $args n textures
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glGetError {} {
        return 0
    }
    
    method glGetIntegerv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        return
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glGetString {name} {
        return [[::StringUtil::getInstance] jget EMPTY_STRING]
    }
    

    method glHint {target mode} {
        return
    }
    

    method glLightModelf {pname param} {
        return
    }
    
    method glLightModelfv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        return
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glLightModelx {pname param} {
    }
    
    method glLightModelxv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
            return
        }
        return [next {*}$args]
    }
    
    

    method glLightf {light pname param} {
        return
    }
    
    method glLightfv {args} {
        if {[llength $args] == 4} {
            lassign $args light pname params offset
        return
            return
        }
        if {[llength $args] == 3} {
            lassign $args light pname params
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glLightx {light pname param} {
    }
    
    method glLightxv {args} {
        if {[llength $args] == 4} {
            lassign $args light pname params offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args light pname params
            return
        }
        return [next {*}$args]
    }
    
    

    method glLineWidth {width} {
        return
    }
    

    method glLineWidthx {width} {
    }
    

    method glLoadIdentity {} {
        return
    }
    
    method glLoadMatrixf {args} {
        if {[llength $args] == 2} {
            lassign $args m offset
        return
            return
        }
        if {[llength $args] == 1} {
            lassign $args m
        return
            return
        }
        return [next {*}$args]
    }
    
    
    method glLoadMatrixx {args} {
        if {[llength $args] == 2} {
            lassign $args m offset
            return
        }
        if {[llength $args] == 1} {
            lassign $args m
            return
        }
        return [next {*}$args]
    }
    
    

    method glLogicOp {opcode} {
        return
    }
    

    method glMaterialf {face pname param} {
        return
    }
    
    method glMaterialfv {args} {
        if {[llength $args] == 4} {
            lassign $args face pname params offset
        return
            return
        }
        if {[llength $args] == 3} {
            lassign $args face pname params
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glMaterialx {face pname param} {
    }
    
    method glMaterialxv {args} {
        if {[llength $args] == 4} {
            lassign $args face pname params offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args face pname params
            return
        }
        return [next {*}$args]
    }
    
    

    method glMatrixMode {mode} {
        return
    }
    
    method glMultMatrixf {args} {
        if {[llength $args] == 2} {
            lassign $args m offset
        return
            return
        }
        if {[llength $args] == 1} {
            lassign $args m
        return
            return
        }
        return [next {*}$args]
    }
    
    
    method glMultMatrixx {args} {
        if {[llength $args] == 2} {
            lassign $args m offset
            return
        }
        if {[llength $args] == 1} {
            lassign $args m
            return
        }
        return [next {*}$args]
    }
    
    

    method glMultiTexCoord4f {target s t r q} {
        return
    }
    

    method glMultiTexCoord4x {target s t r q} {
    }
    

    method glNormal3f {nx ny nz} {
        return
    }
    

    method glNormal3x {nx ny nz} {
    }
    

    method glNormalPointer {type stride pointer} {
        return
    }
    

    method glOrthof {left right bottom top zNear zFar} {
        return
    }
    

    method glOrthox {left right bottom top zNear zFar} {
    }
    

    method glPixelStorei {pname param} {
        return
    }
    

    method glPointSize {size} {
        return
    }
    

    method glPointSizex {size} {
    }
    

    method glPolygonOffset {factor units} {
        return
    }
    

    method glPolygonOffsetx {factor units} {
    }
    

    method glPopMatrix {} {
        return
    }
    

    method glPushMatrix {} {
        return
    }
    

    method glReadPixels {x y width height format type pixels} {
        return
    }
    

    method glRotatef {angle x y z} {
        return
    }
    

    method glRotatex {angle x y z} {
        return
    }
    

    method glSampleCoverage {value invert} {
        return
    }
    

    method glSampleCoveragex {value invert} {
    }
    

    method glScalef {x y z} {
        return
    }
    

    method glScalex {x y z} {
        return
    }
    

    method glScissor {x y width height} {
        return
    }
    

    method glShadeModel {mode} {
        return
    }
    

    method glStencilFunc {func ref mask} {
        return
    }
    

    method glStencilMask {mask} {
        return
    }
    

    method glStencilOp {fail zfail zpass} {
        return
    }
    

    method glTexCoordPointer {size type stride pointer} {
        return
    }
    

    method glTexEnvf {target pname param} {
        return
    }
    
    method glTexEnvfv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        return
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        return
            return
        }
        return [next {*}$args]
    }
    
    

    method glTexEnvx {target pname param} {
    }
    
    method glTexEnvxv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
            return
        }
        return [next {*}$args]
    }
    
    

    method glTexImage2D {target level internalformat width height border format type pixels} {
        return
    }
    

    method glTexParameterf {target pname param} {
        return
    }
    

    method glTexParameterx {target pname param} {
    }
    

    method glTexSubImage2D {target level xoffset yoffset width height format type pixels} {
        return
    }
    

    method glTranslatef {x y z} {
        return
    }
    

    method glTranslatex {x y z} {
    }
    

    method glVertexPointer {size type stride pointer} {
        return
    }
    

    method glViewport {x y width height} {
        return
    }
}
jregisterclass {org.allbinary.device.NullGL10} ::NullGL10 {::GL10}

namespace eval ::NullGL10 {
    variable NULL_GL10Value {}
    variable NULL_GL10Set 0
    proc staticGet_NULL_GL10 {} {
        variable NULL_GL10Value
        variable NULL_GL10Set
        if {!$NULL_GL10Set} {
            set NULL_GL10Set 1
            set NULL_GL10Value [::NullGL10 new]
        }
        return $NULL_GL10Value
    }
    proc staticSet_NULL_GL10 {value} {
        variable NULL_GL10Value
        variable NULL_GL10Set
        set NULL_GL10Set 1
        set NULL_GL10Value $value
    }
    proc staticGet_GL_ADD {} {::GL10::staticGet_GL_ADD}
    proc staticGet_GL_ALIASED_LINE_WIDTH_RANGE {} {::GL10::staticGet_GL_ALIASED_LINE_WIDTH_RANGE}
    proc staticGet_GL_ALIASED_POINT_SIZE_RANGE {} {::GL10::staticGet_GL_ALIASED_POINT_SIZE_RANGE}
    proc staticGet_GL_ALPHA {} {::GL10::staticGet_GL_ALPHA}
    proc staticGet_GL_ALPHA_BITS {} {::GL10::staticGet_GL_ALPHA_BITS}
    proc staticGet_GL_ALPHA_TEST {} {::GL10::staticGet_GL_ALPHA_TEST}
    proc staticGet_GL_ALWAYS {} {::GL10::staticGet_GL_ALWAYS}
    proc staticGet_GL_AMBIENT {} {::GL10::staticGet_GL_AMBIENT}
    proc staticGet_GL_AMBIENT_AND_DIFFUSE {} {::GL10::staticGet_GL_AMBIENT_AND_DIFFUSE}
    proc staticGet_GL_AND {} {::GL10::staticGet_GL_AND}
    proc staticGet_GL_AND_INVERTED {} {::GL10::staticGet_GL_AND_INVERTED}
    proc staticGet_GL_AND_REVERSE {} {::GL10::staticGet_GL_AND_REVERSE}
    proc staticGet_GL_BACK {} {::GL10::staticGet_GL_BACK}
    proc staticGet_GL_BLEND {} {::GL10::staticGet_GL_BLEND}
    proc staticGet_GL_BLUE_BITS {} {::GL10::staticGet_GL_BLUE_BITS}
    proc staticGet_GL_BYTE {} {::GL10::staticGet_GL_BYTE}
    proc staticGet_GL_CCW {} {::GL10::staticGet_GL_CCW}
    proc staticGet_GL_CLAMP_TO_EDGE {} {::GL10::staticGet_GL_CLAMP_TO_EDGE}
    proc staticGet_GL_CLEAR {} {::GL10::staticGet_GL_CLEAR}
    proc staticGet_GL_COLOR_ARRAY {} {::GL10::staticGet_GL_COLOR_ARRAY}
    proc staticGet_GL_COLOR_BUFFER_BIT {} {::GL10::staticGet_GL_COLOR_BUFFER_BIT}
    proc staticGet_GL_COLOR_LOGIC_OP {} {::GL10::staticGet_GL_COLOR_LOGIC_OP}
    proc staticGet_GL_COLOR_MATERIAL {} {::GL10::staticGet_GL_COLOR_MATERIAL}
    proc staticGet_GL_COMPRESSED_TEXTURE_FORMATS {} {::GL10::staticGet_GL_COMPRESSED_TEXTURE_FORMATS}
    proc staticGet_GL_CONSTANT_ATTENUATION {} {::GL10::staticGet_GL_CONSTANT_ATTENUATION}
    proc staticGet_GL_COPY {} {::GL10::staticGet_GL_COPY}
    proc staticGet_GL_COPY_INVERTED {} {::GL10::staticGet_GL_COPY_INVERTED}
    proc staticGet_GL_CULL_FACE {} {::GL10::staticGet_GL_CULL_FACE}
    proc staticGet_GL_CW {} {::GL10::staticGet_GL_CW}
    proc staticGet_GL_DECAL {} {::GL10::staticGet_GL_DECAL}
    proc staticGet_GL_DECR {} {::GL10::staticGet_GL_DECR}
    proc staticGet_GL_DEPTH_BITS {} {::GL10::staticGet_GL_DEPTH_BITS}
    proc staticGet_GL_DEPTH_BUFFER_BIT {} {::GL10::staticGet_GL_DEPTH_BUFFER_BIT}
    proc staticGet_GL_DEPTH_TEST {} {::GL10::staticGet_GL_DEPTH_TEST}
    proc staticGet_GL_DIFFUSE {} {::GL10::staticGet_GL_DIFFUSE}
    proc staticGet_GL_DITHER {} {::GL10::staticGet_GL_DITHER}
    proc staticGet_GL_DONT_CARE {} {::GL10::staticGet_GL_DONT_CARE}
    proc staticGet_GL_DST_ALPHA {} {::GL10::staticGet_GL_DST_ALPHA}
    proc staticGet_GL_DST_COLOR {} {::GL10::staticGet_GL_DST_COLOR}
    proc staticGet_GL_EMISSION {} {::GL10::staticGet_GL_EMISSION}
    proc staticGet_GL_EQUAL {} {::GL10::staticGet_GL_EQUAL}
    proc staticGet_GL_EQUIV {} {::GL10::staticGet_GL_EQUIV}
    proc staticGet_GL_EXP {} {::GL10::staticGet_GL_EXP}
    proc staticGet_GL_EXP2 {} {::GL10::staticGet_GL_EXP2}
    proc staticGet_GL_EXTENSIONS {} {::GL10::staticGet_GL_EXTENSIONS}
    proc staticGet_GL_FALSE {} {::GL10::staticGet_GL_FALSE}
    proc staticGet_GL_FASTEST {} {::GL10::staticGet_GL_FASTEST}
    proc staticGet_GL_FIXED {} {::GL10::staticGet_GL_FIXED}
    proc staticGet_GL_FLAT {} {::GL10::staticGet_GL_FLAT}
    proc staticGet_GL_FLOAT {} {::GL10::staticGet_GL_FLOAT}
    proc staticGet_GL_FOG {} {::GL10::staticGet_GL_FOG}
    proc staticGet_GL_FOG_COLOR {} {::GL10::staticGet_GL_FOG_COLOR}
    proc staticGet_GL_FOG_DENSITY {} {::GL10::staticGet_GL_FOG_DENSITY}
    proc staticGet_GL_FOG_END {} {::GL10::staticGet_GL_FOG_END}
    proc staticGet_GL_FOG_HINT {} {::GL10::staticGet_GL_FOG_HINT}
    proc staticGet_GL_FOG_MODE {} {::GL10::staticGet_GL_FOG_MODE}
    proc staticGet_GL_FOG_START {} {::GL10::staticGet_GL_FOG_START}
    proc staticGet_GL_FRONT {} {::GL10::staticGet_GL_FRONT}
    proc staticGet_GL_FRONT_AND_BACK {} {::GL10::staticGet_GL_FRONT_AND_BACK}
    proc staticGet_GL_GEQUAL {} {::GL10::staticGet_GL_GEQUAL}
    proc staticGet_GL_GREATER {} {::GL10::staticGet_GL_GREATER}
    proc staticGet_GL_GREEN_BITS {} {::GL10::staticGet_GL_GREEN_BITS}
    proc staticGet_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES {} {::GL10::staticGet_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES}
    proc staticGet_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES {} {::GL10::staticGet_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES}
    proc staticGet_GL_INCR {} {::GL10::staticGet_GL_INCR}
    proc staticGet_GL_INVALID_ENUM {} {::GL10::staticGet_GL_INVALID_ENUM}
    proc staticGet_GL_INVALID_OPERATION {} {::GL10::staticGet_GL_INVALID_OPERATION}
    proc staticGet_GL_INVALID_VALUE {} {::GL10::staticGet_GL_INVALID_VALUE}
    proc staticGet_GL_INVERT {} {::GL10::staticGet_GL_INVERT}
    proc staticGet_GL_KEEP {} {::GL10::staticGet_GL_KEEP}
    proc staticGet_GL_LEQUAL {} {::GL10::staticGet_GL_LEQUAL}
    proc staticGet_GL_LESS {} {::GL10::staticGet_GL_LESS}
    proc staticGet_GL_LIGHT_MODEL_AMBIENT {} {::GL10::staticGet_GL_LIGHT_MODEL_AMBIENT}
    proc staticGet_GL_LIGHT_MODEL_TWO_SIDE {} {::GL10::staticGet_GL_LIGHT_MODEL_TWO_SIDE}
    proc staticGet_GL_LIGHT0 {} {::GL10::staticGet_GL_LIGHT0}
    proc staticGet_GL_LIGHT1 {} {::GL10::staticGet_GL_LIGHT1}
    proc staticGet_GL_LIGHT2 {} {::GL10::staticGet_GL_LIGHT2}
    proc staticGet_GL_LIGHT3 {} {::GL10::staticGet_GL_LIGHT3}
    proc staticGet_GL_LIGHT4 {} {::GL10::staticGet_GL_LIGHT4}
    proc staticGet_GL_LIGHT5 {} {::GL10::staticGet_GL_LIGHT5}
    proc staticGet_GL_LIGHT6 {} {::GL10::staticGet_GL_LIGHT6}
    proc staticGet_GL_LIGHT7 {} {::GL10::staticGet_GL_LIGHT7}
    proc staticGet_GL_LIGHTING {} {::GL10::staticGet_GL_LIGHTING}
    proc staticGet_GL_LINE_LOOP {} {::GL10::staticGet_GL_LINE_LOOP}
    proc staticGet_GL_LINE_SMOOTH {} {::GL10::staticGet_GL_LINE_SMOOTH}
    proc staticGet_GL_LINE_SMOOTH_HINT {} {::GL10::staticGet_GL_LINE_SMOOTH_HINT}
    proc staticGet_GL_LINE_STRIP {} {::GL10::staticGet_GL_LINE_STRIP}
    proc staticGet_GL_LINEAR {} {::GL10::staticGet_GL_LINEAR}
    proc staticGet_GL_LINEAR_ATTENUATION {} {::GL10::staticGet_GL_LINEAR_ATTENUATION}
    proc staticGet_GL_LINEAR_MIPMAP_LINEAR {} {::GL10::staticGet_GL_LINEAR_MIPMAP_LINEAR}
    proc staticGet_GL_LINEAR_MIPMAP_NEAREST {} {::GL10::staticGet_GL_LINEAR_MIPMAP_NEAREST}
    proc staticGet_GL_LINES {} {::GL10::staticGet_GL_LINES}
    proc staticGet_GL_LUMINANCE {} {::GL10::staticGet_GL_LUMINANCE}
    proc staticGet_GL_LUMINANCE_ALPHA {} {::GL10::staticGet_GL_LUMINANCE_ALPHA}
    proc staticGet_GL_MAX_ELEMENTS_INDICES {} {::GL10::staticGet_GL_MAX_ELEMENTS_INDICES}
    proc staticGet_GL_MAX_ELEMENTS_VERTICES {} {::GL10::staticGet_GL_MAX_ELEMENTS_VERTICES}
    proc staticGet_GL_MAX_LIGHTS {} {::GL10::staticGet_GL_MAX_LIGHTS}
    proc staticGet_GL_MAX_MODELVIEW_STACK_DEPTH {} {::GL10::staticGet_GL_MAX_MODELVIEW_STACK_DEPTH}
    proc staticGet_GL_MAX_PROJECTION_STACK_DEPTH {} {::GL10::staticGet_GL_MAX_PROJECTION_STACK_DEPTH}
    proc staticGet_GL_MAX_TEXTURE_SIZE {} {::GL10::staticGet_GL_MAX_TEXTURE_SIZE}
    proc staticGet_GL_MAX_TEXTURE_STACK_DEPTH {} {::GL10::staticGet_GL_MAX_TEXTURE_STACK_DEPTH}
    proc staticGet_GL_MAX_TEXTURE_UNITS {} {::GL10::staticGet_GL_MAX_TEXTURE_UNITS}
    proc staticGet_GL_MAX_VIEWPORT_DIMS {} {::GL10::staticGet_GL_MAX_VIEWPORT_DIMS}
    proc staticGet_GL_MODELVIEW {} {::GL10::staticGet_GL_MODELVIEW}
    proc staticGet_GL_MODULATE {} {::GL10::staticGet_GL_MODULATE}
    proc staticGet_GL_MULTISAMPLE {} {::GL10::staticGet_GL_MULTISAMPLE}
    proc staticGet_GL_NAND {} {::GL10::staticGet_GL_NAND}
    proc staticGet_GL_NEAREST {} {::GL10::staticGet_GL_NEAREST}
    proc staticGet_GL_NEAREST_MIPMAP_LINEAR {} {::GL10::staticGet_GL_NEAREST_MIPMAP_LINEAR}
    proc staticGet_GL_NEAREST_MIPMAP_NEAREST {} {::GL10::staticGet_GL_NEAREST_MIPMAP_NEAREST}
    proc staticGet_GL_NEVER {} {::GL10::staticGet_GL_NEVER}
    proc staticGet_GL_NICEST {} {::GL10::staticGet_GL_NICEST}
    proc staticGet_GL_NO_ERROR {} {::GL10::staticGet_GL_NO_ERROR}
    proc staticGet_GL_NOOP {} {::GL10::staticGet_GL_NOOP}
    proc staticGet_GL_NOR {} {::GL10::staticGet_GL_NOR}
    proc staticGet_GL_NORMAL_ARRAY {} {::GL10::staticGet_GL_NORMAL_ARRAY}
    proc staticGet_GL_NORMALIZE {} {::GL10::staticGet_GL_NORMALIZE}
    proc staticGet_GL_NOTEQUAL {} {::GL10::staticGet_GL_NOTEQUAL}
    proc staticGet_GL_NUM_COMPRESSED_TEXTURE_FORMATS {} {::GL10::staticGet_GL_NUM_COMPRESSED_TEXTURE_FORMATS}
    proc staticGet_GL_ONE {} {::GL10::staticGet_GL_ONE}
    proc staticGet_GL_ONE_MINUS_DST_ALPHA {} {::GL10::staticGet_GL_ONE_MINUS_DST_ALPHA}
    proc staticGet_GL_ONE_MINUS_DST_COLOR {} {::GL10::staticGet_GL_ONE_MINUS_DST_COLOR}
    proc staticGet_GL_ONE_MINUS_SRC_ALPHA {} {::GL10::staticGet_GL_ONE_MINUS_SRC_ALPHA}
    proc staticGet_GL_ONE_MINUS_SRC_COLOR {} {::GL10::staticGet_GL_ONE_MINUS_SRC_COLOR}
    proc staticGet_GL_OR {} {::GL10::staticGet_GL_OR}
    proc staticGet_GL_OR_INVERTED {} {::GL10::staticGet_GL_OR_INVERTED}
    proc staticGet_GL_OR_REVERSE {} {::GL10::staticGet_GL_OR_REVERSE}
    proc staticGet_GL_OUT_OF_MEMORY {} {::GL10::staticGet_GL_OUT_OF_MEMORY}
    proc staticGet_GL_PACK_ALIGNMENT {} {::GL10::staticGet_GL_PACK_ALIGNMENT}
    proc staticGet_GL_PALETTE4_R5_G6_B5_OES {} {::GL10::staticGet_GL_PALETTE4_R5_G6_B5_OES}
    proc staticGet_GL_PALETTE4_RGB5_A1_OES {} {::GL10::staticGet_GL_PALETTE4_RGB5_A1_OES}
    proc staticGet_GL_PALETTE4_RGB8_OES {} {::GL10::staticGet_GL_PALETTE4_RGB8_OES}
    proc staticGet_GL_PALETTE4_RGBA4_OES {} {::GL10::staticGet_GL_PALETTE4_RGBA4_OES}
    proc staticGet_GL_PALETTE4_RGBA8_OES {} {::GL10::staticGet_GL_PALETTE4_RGBA8_OES}
    proc staticGet_GL_PALETTE8_R5_G6_B5_OES {} {::GL10::staticGet_GL_PALETTE8_R5_G6_B5_OES}
    proc staticGet_GL_PALETTE8_RGB5_A1_OES {} {::GL10::staticGet_GL_PALETTE8_RGB5_A1_OES}
    proc staticGet_GL_PALETTE8_RGB8_OES {} {::GL10::staticGet_GL_PALETTE8_RGB8_OES}
    proc staticGet_GL_PALETTE8_RGBA4_OES {} {::GL10::staticGet_GL_PALETTE8_RGBA4_OES}
    proc staticGet_GL_PALETTE8_RGBA8_OES {} {::GL10::staticGet_GL_PALETTE8_RGBA8_OES}
    proc staticGet_GL_PERSPECTIVE_CORRECTION_HINT {} {::GL10::staticGet_GL_PERSPECTIVE_CORRECTION_HINT}
    proc staticGet_GL_POINT_SMOOTH {} {::GL10::staticGet_GL_POINT_SMOOTH}
    proc staticGet_GL_POINT_SMOOTH_HINT {} {::GL10::staticGet_GL_POINT_SMOOTH_HINT}
    proc staticGet_GL_POINTS {} {::GL10::staticGet_GL_POINTS}
    proc staticGet_GL_POINT_FADE_THRESHOLD_SIZE {} {::GL10::staticGet_GL_POINT_FADE_THRESHOLD_SIZE}
    proc staticGet_GL_POINT_SIZE {} {::GL10::staticGet_GL_POINT_SIZE}
    proc staticGet_GL_POLYGON_OFFSET_FILL {} {::GL10::staticGet_GL_POLYGON_OFFSET_FILL}
    proc staticGet_GL_POLYGON_SMOOTH_HINT {} {::GL10::staticGet_GL_POLYGON_SMOOTH_HINT}
    proc staticGet_GL_POSITION {} {::GL10::staticGet_GL_POSITION}
    proc staticGet_GL_PROJECTION {} {::GL10::staticGet_GL_PROJECTION}
    proc staticGet_GL_QUADRATIC_ATTENUATION {} {::GL10::staticGet_GL_QUADRATIC_ATTENUATION}
    proc staticGet_GL_RED_BITS {} {::GL10::staticGet_GL_RED_BITS}
    proc staticGet_GL_RENDERER {} {::GL10::staticGet_GL_RENDERER}
    proc staticGet_GL_REPEAT {} {::GL10::staticGet_GL_REPEAT}
    proc staticGet_GL_REPLACE {} {::GL10::staticGet_GL_REPLACE}
    proc staticGet_GL_RESCALE_NORMAL {} {::GL10::staticGet_GL_RESCALE_NORMAL}
    proc staticGet_GL_RGB {} {::GL10::staticGet_GL_RGB}
    proc staticGet_GL_RGBA {} {::GL10::staticGet_GL_RGBA}
    proc staticGet_GL_SAMPLE_ALPHA_TO_COVERAGE {} {::GL10::staticGet_GL_SAMPLE_ALPHA_TO_COVERAGE}
    proc staticGet_GL_SAMPLE_ALPHA_TO_ONE {} {::GL10::staticGet_GL_SAMPLE_ALPHA_TO_ONE}
    proc staticGet_GL_SAMPLE_COVERAGE {} {::GL10::staticGet_GL_SAMPLE_COVERAGE}
    proc staticGet_GL_SCISSOR_TEST {} {::GL10::staticGet_GL_SCISSOR_TEST}
    proc staticGet_GL_SET {} {::GL10::staticGet_GL_SET}
    proc staticGet_GL_SHININESS {} {::GL10::staticGet_GL_SHININESS}
    proc staticGet_GL_SHORT {} {::GL10::staticGet_GL_SHORT}
    proc staticGet_GL_SMOOTH {} {::GL10::staticGet_GL_SMOOTH}
    proc staticGet_GL_SMOOTH_LINE_WIDTH_RANGE {} {::GL10::staticGet_GL_SMOOTH_LINE_WIDTH_RANGE}
    proc staticGet_GL_SMOOTH_POINT_SIZE_RANGE {} {::GL10::staticGet_GL_SMOOTH_POINT_SIZE_RANGE}
    proc staticGet_GL_SPECULAR {} {::GL10::staticGet_GL_SPECULAR}
    proc staticGet_GL_SPOT_CUTOFF {} {::GL10::staticGet_GL_SPOT_CUTOFF}
    proc staticGet_GL_SPOT_DIRECTION {} {::GL10::staticGet_GL_SPOT_DIRECTION}
    proc staticGet_GL_SPOT_EXPONENT {} {::GL10::staticGet_GL_SPOT_EXPONENT}
    proc staticGet_GL_SRC_ALPHA {} {::GL10::staticGet_GL_SRC_ALPHA}
    proc staticGet_GL_SRC_ALPHA_SATURATE {} {::GL10::staticGet_GL_SRC_ALPHA_SATURATE}
    proc staticGet_GL_SRC_COLOR {} {::GL10::staticGet_GL_SRC_COLOR}
    proc staticGet_GL_STACK_OVERFLOW {} {::GL10::staticGet_GL_STACK_OVERFLOW}
    proc staticGet_GL_STACK_UNDERFLOW {} {::GL10::staticGet_GL_STACK_UNDERFLOW}
    proc staticGet_GL_STENCIL_BITS {} {::GL10::staticGet_GL_STENCIL_BITS}
    proc staticGet_GL_STENCIL_BUFFER_BIT {} {::GL10::staticGet_GL_STENCIL_BUFFER_BIT}
    proc staticGet_GL_STENCIL_TEST {} {::GL10::staticGet_GL_STENCIL_TEST}
    proc staticGet_GL_SUBPIXEL_BITS {} {::GL10::staticGet_GL_SUBPIXEL_BITS}
    proc staticGet_GL_TEXTURE {} {::GL10::staticGet_GL_TEXTURE}
    proc staticGet_GL_TEXTURE_2D {} {::GL10::staticGet_GL_TEXTURE_2D}
    proc staticGet_GL_TEXTURE_COORD_ARRAY {} {::GL10::staticGet_GL_TEXTURE_COORD_ARRAY}
    proc staticGet_GL_TEXTURE_ENV {} {::GL10::staticGet_GL_TEXTURE_ENV}
    proc staticGet_GL_TEXTURE_ENV_COLOR {} {::GL10::staticGet_GL_TEXTURE_ENV_COLOR}
    proc staticGet_GL_TEXTURE_ENV_MODE {} {::GL10::staticGet_GL_TEXTURE_ENV_MODE}
    proc staticGet_GL_TEXTURE_MAG_FILTER {} {::GL10::staticGet_GL_TEXTURE_MAG_FILTER}
    proc staticGet_GL_TEXTURE_MIN_FILTER {} {::GL10::staticGet_GL_TEXTURE_MIN_FILTER}
    proc staticGet_GL_TEXTURE_WRAP_S {} {::GL10::staticGet_GL_TEXTURE_WRAP_S}
    proc staticGet_GL_TEXTURE_WRAP_T {} {::GL10::staticGet_GL_TEXTURE_WRAP_T}
    proc staticGet_GL_TEXTURE0 {} {::GL10::staticGet_GL_TEXTURE0}
    proc staticGet_GL_TEXTURE1 {} {::GL10::staticGet_GL_TEXTURE1}
    proc staticGet_GL_TEXTURE2 {} {::GL10::staticGet_GL_TEXTURE2}
    proc staticGet_GL_TEXTURE3 {} {::GL10::staticGet_GL_TEXTURE3}
    proc staticGet_GL_TEXTURE4 {} {::GL10::staticGet_GL_TEXTURE4}
    proc staticGet_GL_TEXTURE5 {} {::GL10::staticGet_GL_TEXTURE5}
    proc staticGet_GL_TEXTURE6 {} {::GL10::staticGet_GL_TEXTURE6}
    proc staticGet_GL_TEXTURE7 {} {::GL10::staticGet_GL_TEXTURE7}
    proc staticGet_GL_TEXTURE8 {} {::GL10::staticGet_GL_TEXTURE8}
    proc staticGet_GL_TEXTURE9 {} {::GL10::staticGet_GL_TEXTURE9}
    proc staticGet_GL_TEXTURE10 {} {::GL10::staticGet_GL_TEXTURE10}
    proc staticGet_GL_TEXTURE11 {} {::GL10::staticGet_GL_TEXTURE11}
    proc staticGet_GL_TEXTURE12 {} {::GL10::staticGet_GL_TEXTURE12}
    proc staticGet_GL_TEXTURE13 {} {::GL10::staticGet_GL_TEXTURE13}
    proc staticGet_GL_TEXTURE14 {} {::GL10::staticGet_GL_TEXTURE14}
    proc staticGet_GL_TEXTURE15 {} {::GL10::staticGet_GL_TEXTURE15}
    proc staticGet_GL_TEXTURE16 {} {::GL10::staticGet_GL_TEXTURE16}
    proc staticGet_GL_TEXTURE17 {} {::GL10::staticGet_GL_TEXTURE17}
    proc staticGet_GL_TEXTURE18 {} {::GL10::staticGet_GL_TEXTURE18}
    proc staticGet_GL_TEXTURE19 {} {::GL10::staticGet_GL_TEXTURE19}
    proc staticGet_GL_TEXTURE20 {} {::GL10::staticGet_GL_TEXTURE20}
    proc staticGet_GL_TEXTURE21 {} {::GL10::staticGet_GL_TEXTURE21}
    proc staticGet_GL_TEXTURE22 {} {::GL10::staticGet_GL_TEXTURE22}
    proc staticGet_GL_TEXTURE23 {} {::GL10::staticGet_GL_TEXTURE23}
    proc staticGet_GL_TEXTURE24 {} {::GL10::staticGet_GL_TEXTURE24}
    proc staticGet_GL_TEXTURE25 {} {::GL10::staticGet_GL_TEXTURE25}
    proc staticGet_GL_TEXTURE26 {} {::GL10::staticGet_GL_TEXTURE26}
    proc staticGet_GL_TEXTURE27 {} {::GL10::staticGet_GL_TEXTURE27}
    proc staticGet_GL_TEXTURE28 {} {::GL10::staticGet_GL_TEXTURE28}
    proc staticGet_GL_TEXTURE29 {} {::GL10::staticGet_GL_TEXTURE29}
    proc staticGet_GL_TEXTURE30 {} {::GL10::staticGet_GL_TEXTURE30}
    proc staticGet_GL_TEXTURE31 {} {::GL10::staticGet_GL_TEXTURE31}
    proc staticGet_GL_TRIANGLE_FAN {} {::GL10::staticGet_GL_TRIANGLE_FAN}
    proc staticGet_GL_TRIANGLE_STRIP {} {::GL10::staticGet_GL_TRIANGLE_STRIP}
    proc staticGet_GL_TRIANGLES {} {::GL10::staticGet_GL_TRIANGLES}
    proc staticGet_GL_TRUE {} {::GL10::staticGet_GL_TRUE}
    proc staticGet_GL_UNPACK_ALIGNMENT {} {::GL10::staticGet_GL_UNPACK_ALIGNMENT}
    proc staticGet_GL_UNSIGNED_BYTE {} {::GL10::staticGet_GL_UNSIGNED_BYTE}
    proc staticGet_GL_UNSIGNED_SHORT {} {::GL10::staticGet_GL_UNSIGNED_SHORT}
    proc staticGet_GL_UNSIGNED_SHORT_4_4_4_4 {} {::GL10::staticGet_GL_UNSIGNED_SHORT_4_4_4_4}
    proc staticGet_GL_UNSIGNED_SHORT_5_5_5_1 {} {::GL10::staticGet_GL_UNSIGNED_SHORT_5_5_5_1}
    proc staticGet_GL_UNSIGNED_SHORT_5_6_5 {} {::GL10::staticGet_GL_UNSIGNED_SHORT_5_6_5}
    proc staticGet_GL_VENDOR {} {::GL10::staticGet_GL_VENDOR}
    proc staticGet_GL_VERSION {} {::GL10::staticGet_GL_VERSION}
    proc staticGet_GL_VERTEX_ARRAY {} {::GL10::staticGet_GL_VERTEX_ARRAY}
    proc staticGet_GL_XOR {} {::GL10::staticGet_GL_XOR}
    proc staticGet_GL_ZERO {} {::GL10::staticGet_GL_ZERO}
}


