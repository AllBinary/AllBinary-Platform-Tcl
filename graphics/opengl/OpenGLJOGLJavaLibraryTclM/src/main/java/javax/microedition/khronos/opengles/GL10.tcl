# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles

if {[info object isa class ::GL10]} {
    oo::define ::GL10 superclass ::JObject
} else {
oo::class create ::GL10 {
    superclass ::JObject
}
}

oo::define ::GL10 {
    method initDefaults_GL10 {} {
    }
    method initFields_GL10 {} {
        return
    }
    

    method glActiveTexture {texture} {
        ::error [jexception AbstractMethodError glActiveTexture]
    }
    

    method glAlphaFunc {func ref} {
        ::error [jexception AbstractMethodError glAlphaFunc]
    }
    

    method glBindTexture {target texture} {
        ::error [jexception AbstractMethodError glBindTexture]
    }
    

    method glBlendFunc {sfactor dfactor} {
        ::error [jexception AbstractMethodError glBlendFunc]
    }
    

    method glClear {mask} {
        ::error [jexception AbstractMethodError glClear]
    }
    

    method glClearColor {red green blue alpha} {
        ::error [jexception AbstractMethodError glClearColor]
    }
    

    method glClearDepthf {depth} {
        ::error [jexception AbstractMethodError glClearDepthf]
    }
    

    method glClearStencil {s} {
        ::error [jexception AbstractMethodError glClearStencil]
    }
    

    method glClientActiveTexture {texture} {
        ::error [jexception AbstractMethodError glClientActiveTexture]
    }
    

    method glColor4f {red green blue alpha} {
        ::error [jexception AbstractMethodError glColor4f]
    }
    

    method glColorMask {red green blue alpha} {
        ::error [jexception AbstractMethodError glColorMask]
    }
    

    method glColorPointer {size type stride pointer} {
        ::error [jexception AbstractMethodError glColorPointer]
    }
    

    method glCompressedTexImage2D {target level internalformat width height border imageSize data} {
        ::error [jexception AbstractMethodError glCompressedTexImage2D]
    }
    

    method glCompressedTexSubImage2D {target level xoffset yoffset width height format imageSize data} {
        ::error [jexception AbstractMethodError glCompressedTexSubImage2D]
    }
    

    method glCopyTexImage2D {target level internalformat x y width height border} {
        ::error [jexception AbstractMethodError glCopyTexImage2D]
    }
    

    method glCopyTexSubImage2D {target level xoffset yoffset x y width height} {
        ::error [jexception AbstractMethodError glCopyTexSubImage2D]
    }
    

    method glCullFace {mode} {
        ::error [jexception AbstractMethodError glCullFace]
    }
    
    method glDeleteTextures {args} {
        if {[llength $args] == 3} {
            lassign $args n textures offset
        ::error [jexception AbstractMethodError glDeleteTextures]
            return
        }
        if {[llength $args] == 2} {
            lassign $args n textures
        ::error [jexception AbstractMethodError glDeleteTextures]
            return
        }
        return [next {*}$args]
    }
    
    

    method glDepthFunc {func} {
        ::error [jexception AbstractMethodError glDepthFunc]
    }
    

    method glDepthMask {flag} {
        ::error [jexception AbstractMethodError glDepthMask]
    }
    

    method glDepthRangef {zNear zFar} {
        ::error [jexception AbstractMethodError glDepthRangef]
    }
    

    method glDisable {cap} {
        ::error [jexception AbstractMethodError glDisable]
    }
    

    method glDisableClientState {array} {
        ::error [jexception AbstractMethodError glDisableClientState]
    }
    

    method glDrawArrays {mode first count} {
        ::error [jexception AbstractMethodError glDrawArrays]
    }
    

    method glDrawElements {mode count type indices} {
        ::error [jexception AbstractMethodError glDrawElements]
    }
    

    method glEnable {cap} {
        ::error [jexception AbstractMethodError glEnable]
    }
    

    method glEnableClientState {array} {
        ::error [jexception AbstractMethodError glEnableClientState]
    }
    

    method glFinish {} {
        ::error [jexception AbstractMethodError glFinish]
    }
    

    method glFlush {} {
        ::error [jexception AbstractMethodError glFlush]
    }
    

    method glFogf {pname param} {
        ::error [jexception AbstractMethodError glFogf]
    }
    
    method glFogfv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        ::error [jexception AbstractMethodError glFogfv]
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        ::error [jexception AbstractMethodError glFogfv]
            return
        }
        return [next {*}$args]
    }
    
    

    method glFrontFace {mode} {
        ::error [jexception AbstractMethodError glFrontFace]
    }
    

    method glFrustumf {left right bottom top zNear zFar} {
        ::error [jexception AbstractMethodError glFrustumf]
    }
    
    method glGenTextures {args} {
        if {[llength $args] == 3} {
            lassign $args n textures offset
        ::error [jexception AbstractMethodError glGenTextures]
            return
        }
        if {[llength $args] == 2} {
            lassign $args n textures
        ::error [jexception AbstractMethodError glGenTextures]
            return
        }
        return [next {*}$args]
    }
    
    

    method glGetError {} {
        ::error [jexception AbstractMethodError glGetError]
    }
    
    method glGetIntegerv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        ::error [jexception AbstractMethodError glGetIntegerv]
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        ::error [jexception AbstractMethodError glGetIntegerv]
            return
        }
        return [next {*}$args]
    }
    
    

    method glGetString {name} {
        ::error [jexception AbstractMethodError glGetString]
    }
    

    method glHint {target mode} {
        ::error [jexception AbstractMethodError glHint]
    }
    

    method glLightModelf {pname param} {
        ::error [jexception AbstractMethodError glLightModelf]
    }
    
    method glLightModelfv {args} {
        if {[llength $args] == 3} {
            lassign $args pname params offset
        ::error [jexception AbstractMethodError glLightModelfv]
            return
        }
        if {[llength $args] == 2} {
            lassign $args pname params
        ::error [jexception AbstractMethodError glLightModelfv]
            return
        }
        return [next {*}$args]
    }
    
    

    method glLightf {light pname param} {
        ::error [jexception AbstractMethodError glLightf]
    }
    
    method glLightfv {args} {
        if {[llength $args] == 4} {
            lassign $args light pname params offset
        ::error [jexception AbstractMethodError glLightfv]
            return
        }
        if {[llength $args] == 3} {
            lassign $args light pname params
        ::error [jexception AbstractMethodError glLightfv]
            return
        }
        return [next {*}$args]
    }
    
    

    method glLineWidth {width} {
        ::error [jexception AbstractMethodError glLineWidth]
    }
    

    method glLoadIdentity {} {
        ::error [jexception AbstractMethodError glLoadIdentity]
    }
    
    method glLoadMatrixf {args} {
        if {[llength $args] == 2} {
            lassign $args m offset
        ::error [jexception AbstractMethodError glLoadMatrixf]
            return
        }
        if {[llength $args] == 1} {
            lassign $args m
        ::error [jexception AbstractMethodError glLoadMatrixf]
            return
        }
        return [next {*}$args]
    }
    
    

    method glLogicOp {opcode} {
        ::error [jexception AbstractMethodError glLogicOp]
    }
    

    method glMaterialf {face pname param} {
        ::error [jexception AbstractMethodError glMaterialf]
    }
    
    method glMaterialfv {args} {
        if {[llength $args] == 4} {
            lassign $args face pname params offset
        ::error [jexception AbstractMethodError glMaterialfv]
            return
        }
        if {[llength $args] == 3} {
            lassign $args face pname params
        ::error [jexception AbstractMethodError glMaterialfv]
            return
        }
        return [next {*}$args]
    }
    
    

    method glMatrixMode {mode} {
        ::error [jexception AbstractMethodError glMatrixMode]
    }
    
    method glMultMatrixf {args} {
        if {[llength $args] == 2} {
            lassign $args m offset
        ::error [jexception AbstractMethodError glMultMatrixf]
            return
        }
        if {[llength $args] == 1} {
            lassign $args m
        ::error [jexception AbstractMethodError glMultMatrixf]
            return
        }
        return [next {*}$args]
    }
    
    

    method glMultiTexCoord4f {target s t r q} {
        ::error [jexception AbstractMethodError glMultiTexCoord4f]
    }
    

    method glNormal3f {nx ny nz} {
        ::error [jexception AbstractMethodError glNormal3f]
    }
    

    method glNormalPointer {type stride pointer} {
        ::error [jexception AbstractMethodError glNormalPointer]
    }
    

    method glOrthof {left right bottom top zNear zFar} {
        ::error [jexception AbstractMethodError glOrthof]
    }
    

    method glPixelStorei {pname param} {
        ::error [jexception AbstractMethodError glPixelStorei]
    }
    

    method glPointSize {size} {
        ::error [jexception AbstractMethodError glPointSize]
    }
    

    method glPolygonOffset {factor units} {
        ::error [jexception AbstractMethodError glPolygonOffset]
    }
    

    method glPopMatrix {} {
        ::error [jexception AbstractMethodError glPopMatrix]
    }
    

    method glPushMatrix {} {
        ::error [jexception AbstractMethodError glPushMatrix]
    }
    

    method glReadPixels {x y width height format type pixels} {
        ::error [jexception AbstractMethodError glReadPixels]
    }
    

    method glRotatef {angle x y z} {
        ::error [jexception AbstractMethodError glRotatef]
    }
    

    method glRotatex {angle x y z} {
        ::error [jexception AbstractMethodError glRotatex]
    }
    

    method glSampleCoverage {value invert} {
        ::error [jexception AbstractMethodError glSampleCoverage]
    }
    

    method glScalef {x y z} {
        ::error [jexception AbstractMethodError glScalef]
    }
    

    method glScalex {x y z} {
        ::error [jexception AbstractMethodError glScalex]
    }
    

    method glScissor {x y width height} {
        ::error [jexception AbstractMethodError glScissor]
    }
    

    method glShadeModel {mode} {
        ::error [jexception AbstractMethodError glShadeModel]
    }
    

    method glStencilFunc {func ref mask} {
        ::error [jexception AbstractMethodError glStencilFunc]
    }
    

    method glStencilMask {mask} {
        ::error [jexception AbstractMethodError glStencilMask]
    }
    

    method glStencilOp {fail zfail zpass} {
        ::error [jexception AbstractMethodError glStencilOp]
    }
    

    method glTexCoordPointer {size type stride pointer} {
        ::error [jexception AbstractMethodError glTexCoordPointer]
    }
    

    method glTexEnvf {target pname param} {
        ::error [jexception AbstractMethodError glTexEnvf]
    }
    
    method glTexEnvfv {args} {
        if {[llength $args] == 4} {
            lassign $args target pname params offset
        ::error [jexception AbstractMethodError glTexEnvfv]
            return
        }
        if {[llength $args] == 3} {
            lassign $args target pname params
        ::error [jexception AbstractMethodError glTexEnvfv]
            return
        }
        return [next {*}$args]
    }
    
    

    method glTexImage2D {target level internalformat width height border format type pixels} {
        ::error [jexception AbstractMethodError glTexImage2D]
    }
    

    method glTexParameterf {target pname param} {
        ::error [jexception AbstractMethodError glTexParameterf]
    }
    

    method glTexParameteri {target pname param} {
        ::error [jexception AbstractMethodError glTexParameteri]
    }
    

    method glTexSubImage2D {target level xoffset yoffset width height format type pixels} {
        ::error [jexception AbstractMethodError glTexSubImage2D]
    }
    

    method glTranslatef {x y z} {
        ::error [jexception AbstractMethodError glTranslatef]
    }
    

    method glVertexPointer {size type stride pointer} {
        ::error [jexception AbstractMethodError glVertexPointer]
    }
    

    method glViewport {x y width height} {
        ::error [jexception AbstractMethodError glViewport]
    }
    

    method glBegin {i} {
        ::error [jexception AbstractMethodError glBegin]
    }
    

    method glEnd {} {
        ::error [jexception AbstractMethodError glEnd]
    }
    

    method glVertex3f {f f2 f3} {
        ::error [jexception AbstractMethodError glVertex3f]
    }
    

    method glPolygonMode {i i1} {
        ::error [jexception AbstractMethodError glPolygonMode]
    }
}
jregisterclass {javax.microedition.khronos.opengles.GL10} ::GL10 {::GL}

namespace eval ::GL10 {
    variable GL_ADDValue {}
    variable GL_ADDSet 0
    proc staticGet_GL_ADD {} {
        variable GL_ADDValue
        variable GL_ADDSet
        if {!$GL_ADDSet} {
            set GL_ADDSet 1
            set GL_ADDValue 260
        }
        return $GL_ADDValue
    }
    proc staticSet_GL_ADD {value} {
        variable GL_ADDValue
        variable GL_ADDSet
        set GL_ADDSet 1
        set GL_ADDValue $value
    }
    variable GL_ALIASED_LINE_WIDTH_RANGEValue {}
    variable GL_ALIASED_LINE_WIDTH_RANGESet 0
    proc staticGet_GL_ALIASED_LINE_WIDTH_RANGE {} {
        variable GL_ALIASED_LINE_WIDTH_RANGEValue
        variable GL_ALIASED_LINE_WIDTH_RANGESet
        if {!$GL_ALIASED_LINE_WIDTH_RANGESet} {
            set GL_ALIASED_LINE_WIDTH_RANGESet 1
            set GL_ALIASED_LINE_WIDTH_RANGEValue 33902
        }
        return $GL_ALIASED_LINE_WIDTH_RANGEValue
    }
    proc staticSet_GL_ALIASED_LINE_WIDTH_RANGE {value} {
        variable GL_ALIASED_LINE_WIDTH_RANGEValue
        variable GL_ALIASED_LINE_WIDTH_RANGESet
        set GL_ALIASED_LINE_WIDTH_RANGESet 1
        set GL_ALIASED_LINE_WIDTH_RANGEValue $value
    }
    variable GL_ALIASED_POINT_SIZE_RANGEValue {}
    variable GL_ALIASED_POINT_SIZE_RANGESet 0
    proc staticGet_GL_ALIASED_POINT_SIZE_RANGE {} {
        variable GL_ALIASED_POINT_SIZE_RANGEValue
        variable GL_ALIASED_POINT_SIZE_RANGESet
        if {!$GL_ALIASED_POINT_SIZE_RANGESet} {
            set GL_ALIASED_POINT_SIZE_RANGESet 1
            set GL_ALIASED_POINT_SIZE_RANGEValue 33901
        }
        return $GL_ALIASED_POINT_SIZE_RANGEValue
    }
    proc staticSet_GL_ALIASED_POINT_SIZE_RANGE {value} {
        variable GL_ALIASED_POINT_SIZE_RANGEValue
        variable GL_ALIASED_POINT_SIZE_RANGESet
        set GL_ALIASED_POINT_SIZE_RANGESet 1
        set GL_ALIASED_POINT_SIZE_RANGEValue $value
    }
    variable GL_ALPHAValue {}
    variable GL_ALPHASet 0
    proc staticGet_GL_ALPHA {} {
        variable GL_ALPHAValue
        variable GL_ALPHASet
        if {!$GL_ALPHASet} {
            set GL_ALPHASet 1
            set GL_ALPHAValue 6406
        }
        return $GL_ALPHAValue
    }
    proc staticSet_GL_ALPHA {value} {
        variable GL_ALPHAValue
        variable GL_ALPHASet
        set GL_ALPHASet 1
        set GL_ALPHAValue $value
    }
    variable GL_ALPHA_BITSValue {}
    variable GL_ALPHA_BITSSet 0
    proc staticGet_GL_ALPHA_BITS {} {
        variable GL_ALPHA_BITSValue
        variable GL_ALPHA_BITSSet
        if {!$GL_ALPHA_BITSSet} {
            set GL_ALPHA_BITSSet 1
            set GL_ALPHA_BITSValue 3413
        }
        return $GL_ALPHA_BITSValue
    }
    proc staticSet_GL_ALPHA_BITS {value} {
        variable GL_ALPHA_BITSValue
        variable GL_ALPHA_BITSSet
        set GL_ALPHA_BITSSet 1
        set GL_ALPHA_BITSValue $value
    }
    variable GL_ALPHA_TESTValue {}
    variable GL_ALPHA_TESTSet 0
    proc staticGet_GL_ALPHA_TEST {} {
        variable GL_ALPHA_TESTValue
        variable GL_ALPHA_TESTSet
        if {!$GL_ALPHA_TESTSet} {
            set GL_ALPHA_TESTSet 1
            set GL_ALPHA_TESTValue 3008
        }
        return $GL_ALPHA_TESTValue
    }
    proc staticSet_GL_ALPHA_TEST {value} {
        variable GL_ALPHA_TESTValue
        variable GL_ALPHA_TESTSet
        set GL_ALPHA_TESTSet 1
        set GL_ALPHA_TESTValue $value
    }
    variable GL_ALWAYSValue {}
    variable GL_ALWAYSSet 0
    proc staticGet_GL_ALWAYS {} {
        variable GL_ALWAYSValue
        variable GL_ALWAYSSet
        if {!$GL_ALWAYSSet} {
            set GL_ALWAYSSet 1
            set GL_ALWAYSValue 519
        }
        return $GL_ALWAYSValue
    }
    proc staticSet_GL_ALWAYS {value} {
        variable GL_ALWAYSValue
        variable GL_ALWAYSSet
        set GL_ALWAYSSet 1
        set GL_ALWAYSValue $value
    }
    variable GL_AMBIENTValue {}
    variable GL_AMBIENTSet 0
    proc staticGet_GL_AMBIENT {} {
        variable GL_AMBIENTValue
        variable GL_AMBIENTSet
        if {!$GL_AMBIENTSet} {
            set GL_AMBIENTSet 1
            set GL_AMBIENTValue 4608
        }
        return $GL_AMBIENTValue
    }
    proc staticSet_GL_AMBIENT {value} {
        variable GL_AMBIENTValue
        variable GL_AMBIENTSet
        set GL_AMBIENTSet 1
        set GL_AMBIENTValue $value
    }
    variable GL_AMBIENT_AND_DIFFUSEValue {}
    variable GL_AMBIENT_AND_DIFFUSESet 0
    proc staticGet_GL_AMBIENT_AND_DIFFUSE {} {
        variable GL_AMBIENT_AND_DIFFUSEValue
        variable GL_AMBIENT_AND_DIFFUSESet
        if {!$GL_AMBIENT_AND_DIFFUSESet} {
            set GL_AMBIENT_AND_DIFFUSESet 1
            set GL_AMBIENT_AND_DIFFUSEValue 5634
        }
        return $GL_AMBIENT_AND_DIFFUSEValue
    }
    proc staticSet_GL_AMBIENT_AND_DIFFUSE {value} {
        variable GL_AMBIENT_AND_DIFFUSEValue
        variable GL_AMBIENT_AND_DIFFUSESet
        set GL_AMBIENT_AND_DIFFUSESet 1
        set GL_AMBIENT_AND_DIFFUSEValue $value
    }
    variable GL_ANDValue {}
    variable GL_ANDSet 0
    proc staticGet_GL_AND {} {
        variable GL_ANDValue
        variable GL_ANDSet
        if {!$GL_ANDSet} {
            set GL_ANDSet 1
            set GL_ANDValue 5377
        }
        return $GL_ANDValue
    }
    proc staticSet_GL_AND {value} {
        variable GL_ANDValue
        variable GL_ANDSet
        set GL_ANDSet 1
        set GL_ANDValue $value
    }
    variable GL_AND_INVERTEDValue {}
    variable GL_AND_INVERTEDSet 0
    proc staticGet_GL_AND_INVERTED {} {
        variable GL_AND_INVERTEDValue
        variable GL_AND_INVERTEDSet
        if {!$GL_AND_INVERTEDSet} {
            set GL_AND_INVERTEDSet 1
            set GL_AND_INVERTEDValue 5380
        }
        return $GL_AND_INVERTEDValue
    }
    proc staticSet_GL_AND_INVERTED {value} {
        variable GL_AND_INVERTEDValue
        variable GL_AND_INVERTEDSet
        set GL_AND_INVERTEDSet 1
        set GL_AND_INVERTEDValue $value
    }
    variable GL_AND_REVERSEValue {}
    variable GL_AND_REVERSESet 0
    proc staticGet_GL_AND_REVERSE {} {
        variable GL_AND_REVERSEValue
        variable GL_AND_REVERSESet
        if {!$GL_AND_REVERSESet} {
            set GL_AND_REVERSESet 1
            set GL_AND_REVERSEValue 5378
        }
        return $GL_AND_REVERSEValue
    }
    proc staticSet_GL_AND_REVERSE {value} {
        variable GL_AND_REVERSEValue
        variable GL_AND_REVERSESet
        set GL_AND_REVERSESet 1
        set GL_AND_REVERSEValue $value
    }
    variable GL_BACKValue {}
    variable GL_BACKSet 0
    proc staticGet_GL_BACK {} {
        variable GL_BACKValue
        variable GL_BACKSet
        if {!$GL_BACKSet} {
            set GL_BACKSet 1
            set GL_BACKValue 1029
        }
        return $GL_BACKValue
    }
    proc staticSet_GL_BACK {value} {
        variable GL_BACKValue
        variable GL_BACKSet
        set GL_BACKSet 1
        set GL_BACKValue $value
    }
    variable GL_BLENDValue {}
    variable GL_BLENDSet 0
    proc staticGet_GL_BLEND {} {
        variable GL_BLENDValue
        variable GL_BLENDSet
        if {!$GL_BLENDSet} {
            set GL_BLENDSet 1
            set GL_BLENDValue 3042
        }
        return $GL_BLENDValue
    }
    proc staticSet_GL_BLEND {value} {
        variable GL_BLENDValue
        variable GL_BLENDSet
        set GL_BLENDSet 1
        set GL_BLENDValue $value
    }
    variable GL_BLUE_BITSValue {}
    variable GL_BLUE_BITSSet 0
    proc staticGet_GL_BLUE_BITS {} {
        variable GL_BLUE_BITSValue
        variable GL_BLUE_BITSSet
        if {!$GL_BLUE_BITSSet} {
            set GL_BLUE_BITSSet 1
            set GL_BLUE_BITSValue 3412
        }
        return $GL_BLUE_BITSValue
    }
    proc staticSet_GL_BLUE_BITS {value} {
        variable GL_BLUE_BITSValue
        variable GL_BLUE_BITSSet
        set GL_BLUE_BITSSet 1
        set GL_BLUE_BITSValue $value
    }
    variable GL_BYTEValue {}
    variable GL_BYTESet 0
    proc staticGet_GL_BYTE {} {
        variable GL_BYTEValue
        variable GL_BYTESet
        if {!$GL_BYTESet} {
            set GL_BYTESet 1
            set GL_BYTEValue 5120
        }
        return $GL_BYTEValue
    }
    proc staticSet_GL_BYTE {value} {
        variable GL_BYTEValue
        variable GL_BYTESet
        set GL_BYTESet 1
        set GL_BYTEValue $value
    }
    variable GL_CCWValue {}
    variable GL_CCWSet 0
    proc staticGet_GL_CCW {} {
        variable GL_CCWValue
        variable GL_CCWSet
        if {!$GL_CCWSet} {
            set GL_CCWSet 1
            set GL_CCWValue 2305
        }
        return $GL_CCWValue
    }
    proc staticSet_GL_CCW {value} {
        variable GL_CCWValue
        variable GL_CCWSet
        set GL_CCWSet 1
        set GL_CCWValue $value
    }
    variable GL_CLAMP_TO_EDGEValue {}
    variable GL_CLAMP_TO_EDGESet 0
    proc staticGet_GL_CLAMP_TO_EDGE {} {
        variable GL_CLAMP_TO_EDGEValue
        variable GL_CLAMP_TO_EDGESet
        if {!$GL_CLAMP_TO_EDGESet} {
            set GL_CLAMP_TO_EDGESet 1
            set GL_CLAMP_TO_EDGEValue 33071
        }
        return $GL_CLAMP_TO_EDGEValue
    }
    proc staticSet_GL_CLAMP_TO_EDGE {value} {
        variable GL_CLAMP_TO_EDGEValue
        variable GL_CLAMP_TO_EDGESet
        set GL_CLAMP_TO_EDGESet 1
        set GL_CLAMP_TO_EDGEValue $value
    }
    variable GL_CLEARValue {}
    variable GL_CLEARSet 0
    proc staticGet_GL_CLEAR {} {
        variable GL_CLEARValue
        variable GL_CLEARSet
        if {!$GL_CLEARSet} {
            set GL_CLEARSet 1
            set GL_CLEARValue 5376
        }
        return $GL_CLEARValue
    }
    proc staticSet_GL_CLEAR {value} {
        variable GL_CLEARValue
        variable GL_CLEARSet
        set GL_CLEARSet 1
        set GL_CLEARValue $value
    }
    variable GL_COLOR_ARRAYValue {}
    variable GL_COLOR_ARRAYSet 0
    proc staticGet_GL_COLOR_ARRAY {} {
        variable GL_COLOR_ARRAYValue
        variable GL_COLOR_ARRAYSet
        if {!$GL_COLOR_ARRAYSet} {
            set GL_COLOR_ARRAYSet 1
            set GL_COLOR_ARRAYValue 32886
        }
        return $GL_COLOR_ARRAYValue
    }
    proc staticSet_GL_COLOR_ARRAY {value} {
        variable GL_COLOR_ARRAYValue
        variable GL_COLOR_ARRAYSet
        set GL_COLOR_ARRAYSet 1
        set GL_COLOR_ARRAYValue $value
    }
    variable GL_COLOR_BUFFER_BITValue {}
    variable GL_COLOR_BUFFER_BITSet 0
    proc staticGet_GL_COLOR_BUFFER_BIT {} {
        variable GL_COLOR_BUFFER_BITValue
        variable GL_COLOR_BUFFER_BITSet
        if {!$GL_COLOR_BUFFER_BITSet} {
            set GL_COLOR_BUFFER_BITSet 1
            set GL_COLOR_BUFFER_BITValue 16384
        }
        return $GL_COLOR_BUFFER_BITValue
    }
    proc staticSet_GL_COLOR_BUFFER_BIT {value} {
        variable GL_COLOR_BUFFER_BITValue
        variable GL_COLOR_BUFFER_BITSet
        set GL_COLOR_BUFFER_BITSet 1
        set GL_COLOR_BUFFER_BITValue $value
    }
    variable GL_COLOR_LOGIC_OPValue {}
    variable GL_COLOR_LOGIC_OPSet 0
    proc staticGet_GL_COLOR_LOGIC_OP {} {
        variable GL_COLOR_LOGIC_OPValue
        variable GL_COLOR_LOGIC_OPSet
        if {!$GL_COLOR_LOGIC_OPSet} {
            set GL_COLOR_LOGIC_OPSet 1
            set GL_COLOR_LOGIC_OPValue 3058
        }
        return $GL_COLOR_LOGIC_OPValue
    }
    proc staticSet_GL_COLOR_LOGIC_OP {value} {
        variable GL_COLOR_LOGIC_OPValue
        variable GL_COLOR_LOGIC_OPSet
        set GL_COLOR_LOGIC_OPSet 1
        set GL_COLOR_LOGIC_OPValue $value
    }
    variable GL_COLOR_MATERIALValue {}
    variable GL_COLOR_MATERIALSet 0
    proc staticGet_GL_COLOR_MATERIAL {} {
        variable GL_COLOR_MATERIALValue
        variable GL_COLOR_MATERIALSet
        if {!$GL_COLOR_MATERIALSet} {
            set GL_COLOR_MATERIALSet 1
            set GL_COLOR_MATERIALValue 2903
        }
        return $GL_COLOR_MATERIALValue
    }
    proc staticSet_GL_COLOR_MATERIAL {value} {
        variable GL_COLOR_MATERIALValue
        variable GL_COLOR_MATERIALSet
        set GL_COLOR_MATERIALSet 1
        set GL_COLOR_MATERIALValue $value
    }
    variable GL_COMPRESSED_TEXTURE_FORMATSValue {}
    variable GL_COMPRESSED_TEXTURE_FORMATSSet 0
    proc staticGet_GL_COMPRESSED_TEXTURE_FORMATS {} {
        variable GL_COMPRESSED_TEXTURE_FORMATSValue
        variable GL_COMPRESSED_TEXTURE_FORMATSSet
        if {!$GL_COMPRESSED_TEXTURE_FORMATSSet} {
            set GL_COMPRESSED_TEXTURE_FORMATSSet 1
            set GL_COMPRESSED_TEXTURE_FORMATSValue 34467
        }
        return $GL_COMPRESSED_TEXTURE_FORMATSValue
    }
    proc staticSet_GL_COMPRESSED_TEXTURE_FORMATS {value} {
        variable GL_COMPRESSED_TEXTURE_FORMATSValue
        variable GL_COMPRESSED_TEXTURE_FORMATSSet
        set GL_COMPRESSED_TEXTURE_FORMATSSet 1
        set GL_COMPRESSED_TEXTURE_FORMATSValue $value
    }
    variable GL_CONSTANT_ATTENUATIONValue {}
    variable GL_CONSTANT_ATTENUATIONSet 0
    proc staticGet_GL_CONSTANT_ATTENUATION {} {
        variable GL_CONSTANT_ATTENUATIONValue
        variable GL_CONSTANT_ATTENUATIONSet
        if {!$GL_CONSTANT_ATTENUATIONSet} {
            set GL_CONSTANT_ATTENUATIONSet 1
            set GL_CONSTANT_ATTENUATIONValue 4615
        }
        return $GL_CONSTANT_ATTENUATIONValue
    }
    proc staticSet_GL_CONSTANT_ATTENUATION {value} {
        variable GL_CONSTANT_ATTENUATIONValue
        variable GL_CONSTANT_ATTENUATIONSet
        set GL_CONSTANT_ATTENUATIONSet 1
        set GL_CONSTANT_ATTENUATIONValue $value
    }
    variable GL_COPYValue {}
    variable GL_COPYSet 0
    proc staticGet_GL_COPY {} {
        variable GL_COPYValue
        variable GL_COPYSet
        if {!$GL_COPYSet} {
            set GL_COPYSet 1
            set GL_COPYValue 5379
        }
        return $GL_COPYValue
    }
    proc staticSet_GL_COPY {value} {
        variable GL_COPYValue
        variable GL_COPYSet
        set GL_COPYSet 1
        set GL_COPYValue $value
    }
    variable GL_COPY_INVERTEDValue {}
    variable GL_COPY_INVERTEDSet 0
    proc staticGet_GL_COPY_INVERTED {} {
        variable GL_COPY_INVERTEDValue
        variable GL_COPY_INVERTEDSet
        if {!$GL_COPY_INVERTEDSet} {
            set GL_COPY_INVERTEDSet 1
            set GL_COPY_INVERTEDValue 5388
        }
        return $GL_COPY_INVERTEDValue
    }
    proc staticSet_GL_COPY_INVERTED {value} {
        variable GL_COPY_INVERTEDValue
        variable GL_COPY_INVERTEDSet
        set GL_COPY_INVERTEDSet 1
        set GL_COPY_INVERTEDValue $value
    }
    variable GL_CULL_FACEValue {}
    variable GL_CULL_FACESet 0
    proc staticGet_GL_CULL_FACE {} {
        variable GL_CULL_FACEValue
        variable GL_CULL_FACESet
        if {!$GL_CULL_FACESet} {
            set GL_CULL_FACESet 1
            set GL_CULL_FACEValue 2884
        }
        return $GL_CULL_FACEValue
    }
    proc staticSet_GL_CULL_FACE {value} {
        variable GL_CULL_FACEValue
        variable GL_CULL_FACESet
        set GL_CULL_FACESet 1
        set GL_CULL_FACEValue $value
    }
    variable GL_CWValue {}
    variable GL_CWSet 0
    proc staticGet_GL_CW {} {
        variable GL_CWValue
        variable GL_CWSet
        if {!$GL_CWSet} {
            set GL_CWSet 1
            set GL_CWValue 2304
        }
        return $GL_CWValue
    }
    proc staticSet_GL_CW {value} {
        variable GL_CWValue
        variable GL_CWSet
        set GL_CWSet 1
        set GL_CWValue $value
    }
    variable GL_DECALValue {}
    variable GL_DECALSet 0
    proc staticGet_GL_DECAL {} {
        variable GL_DECALValue
        variable GL_DECALSet
        if {!$GL_DECALSet} {
            set GL_DECALSet 1
            set GL_DECALValue 8449
        }
        return $GL_DECALValue
    }
    proc staticSet_GL_DECAL {value} {
        variable GL_DECALValue
        variable GL_DECALSet
        set GL_DECALSet 1
        set GL_DECALValue $value
    }
    variable GL_DECRValue {}
    variable GL_DECRSet 0
    proc staticGet_GL_DECR {} {
        variable GL_DECRValue
        variable GL_DECRSet
        if {!$GL_DECRSet} {
            set GL_DECRSet 1
            set GL_DECRValue 7683
        }
        return $GL_DECRValue
    }
    proc staticSet_GL_DECR {value} {
        variable GL_DECRValue
        variable GL_DECRSet
        set GL_DECRSet 1
        set GL_DECRValue $value
    }
    variable GL_DEPTH_BITSValue {}
    variable GL_DEPTH_BITSSet 0
    proc staticGet_GL_DEPTH_BITS {} {
        variable GL_DEPTH_BITSValue
        variable GL_DEPTH_BITSSet
        if {!$GL_DEPTH_BITSSet} {
            set GL_DEPTH_BITSSet 1
            set GL_DEPTH_BITSValue 3414
        }
        return $GL_DEPTH_BITSValue
    }
    proc staticSet_GL_DEPTH_BITS {value} {
        variable GL_DEPTH_BITSValue
        variable GL_DEPTH_BITSSet
        set GL_DEPTH_BITSSet 1
        set GL_DEPTH_BITSValue $value
    }
    variable GL_DEPTH_BUFFER_BITValue {}
    variable GL_DEPTH_BUFFER_BITSet 0
    proc staticGet_GL_DEPTH_BUFFER_BIT {} {
        variable GL_DEPTH_BUFFER_BITValue
        variable GL_DEPTH_BUFFER_BITSet
        if {!$GL_DEPTH_BUFFER_BITSet} {
            set GL_DEPTH_BUFFER_BITSet 1
            set GL_DEPTH_BUFFER_BITValue 256
        }
        return $GL_DEPTH_BUFFER_BITValue
    }
    proc staticSet_GL_DEPTH_BUFFER_BIT {value} {
        variable GL_DEPTH_BUFFER_BITValue
        variable GL_DEPTH_BUFFER_BITSet
        set GL_DEPTH_BUFFER_BITSet 1
        set GL_DEPTH_BUFFER_BITValue $value
    }
    variable GL_DEPTH_TESTValue {}
    variable GL_DEPTH_TESTSet 0
    proc staticGet_GL_DEPTH_TEST {} {
        variable GL_DEPTH_TESTValue
        variable GL_DEPTH_TESTSet
        if {!$GL_DEPTH_TESTSet} {
            set GL_DEPTH_TESTSet 1
            set GL_DEPTH_TESTValue 2929
        }
        return $GL_DEPTH_TESTValue
    }
    proc staticSet_GL_DEPTH_TEST {value} {
        variable GL_DEPTH_TESTValue
        variable GL_DEPTH_TESTSet
        set GL_DEPTH_TESTSet 1
        set GL_DEPTH_TESTValue $value
    }
    variable GL_DIFFUSEValue {}
    variable GL_DIFFUSESet 0
    proc staticGet_GL_DIFFUSE {} {
        variable GL_DIFFUSEValue
        variable GL_DIFFUSESet
        if {!$GL_DIFFUSESet} {
            set GL_DIFFUSESet 1
            set GL_DIFFUSEValue 4609
        }
        return $GL_DIFFUSEValue
    }
    proc staticSet_GL_DIFFUSE {value} {
        variable GL_DIFFUSEValue
        variable GL_DIFFUSESet
        set GL_DIFFUSESet 1
        set GL_DIFFUSEValue $value
    }
    variable GL_DITHERValue {}
    variable GL_DITHERSet 0
    proc staticGet_GL_DITHER {} {
        variable GL_DITHERValue
        variable GL_DITHERSet
        if {!$GL_DITHERSet} {
            set GL_DITHERSet 1
            set GL_DITHERValue 3024
        }
        return $GL_DITHERValue
    }
    proc staticSet_GL_DITHER {value} {
        variable GL_DITHERValue
        variable GL_DITHERSet
        set GL_DITHERSet 1
        set GL_DITHERValue $value
    }
    variable GL_DONT_CAREValue {}
    variable GL_DONT_CARESet 0
    proc staticGet_GL_DONT_CARE {} {
        variable GL_DONT_CAREValue
        variable GL_DONT_CARESet
        if {!$GL_DONT_CARESet} {
            set GL_DONT_CARESet 1
            set GL_DONT_CAREValue 4352
        }
        return $GL_DONT_CAREValue
    }
    proc staticSet_GL_DONT_CARE {value} {
        variable GL_DONT_CAREValue
        variable GL_DONT_CARESet
        set GL_DONT_CARESet 1
        set GL_DONT_CAREValue $value
    }
    variable GL_DST_ALPHAValue {}
    variable GL_DST_ALPHASet 0
    proc staticGet_GL_DST_ALPHA {} {
        variable GL_DST_ALPHAValue
        variable GL_DST_ALPHASet
        if {!$GL_DST_ALPHASet} {
            set GL_DST_ALPHASet 1
            set GL_DST_ALPHAValue 772
        }
        return $GL_DST_ALPHAValue
    }
    proc staticSet_GL_DST_ALPHA {value} {
        variable GL_DST_ALPHAValue
        variable GL_DST_ALPHASet
        set GL_DST_ALPHASet 1
        set GL_DST_ALPHAValue $value
    }
    variable GL_DST_COLORValue {}
    variable GL_DST_COLORSet 0
    proc staticGet_GL_DST_COLOR {} {
        variable GL_DST_COLORValue
        variable GL_DST_COLORSet
        if {!$GL_DST_COLORSet} {
            set GL_DST_COLORSet 1
            set GL_DST_COLORValue 774
        }
        return $GL_DST_COLORValue
    }
    proc staticSet_GL_DST_COLOR {value} {
        variable GL_DST_COLORValue
        variable GL_DST_COLORSet
        set GL_DST_COLORSet 1
        set GL_DST_COLORValue $value
    }
    variable GL_EMISSIONValue {}
    variable GL_EMISSIONSet 0
    proc staticGet_GL_EMISSION {} {
        variable GL_EMISSIONValue
        variable GL_EMISSIONSet
        if {!$GL_EMISSIONSet} {
            set GL_EMISSIONSet 1
            set GL_EMISSIONValue 5632
        }
        return $GL_EMISSIONValue
    }
    proc staticSet_GL_EMISSION {value} {
        variable GL_EMISSIONValue
        variable GL_EMISSIONSet
        set GL_EMISSIONSet 1
        set GL_EMISSIONValue $value
    }
    variable GL_EQUALValue {}
    variable GL_EQUALSet 0
    proc staticGet_GL_EQUAL {} {
        variable GL_EQUALValue
        variable GL_EQUALSet
        if {!$GL_EQUALSet} {
            set GL_EQUALSet 1
            set GL_EQUALValue 514
        }
        return $GL_EQUALValue
    }
    proc staticSet_GL_EQUAL {value} {
        variable GL_EQUALValue
        variable GL_EQUALSet
        set GL_EQUALSet 1
        set GL_EQUALValue $value
    }
    variable GL_EQUIVValue {}
    variable GL_EQUIVSet 0
    proc staticGet_GL_EQUIV {} {
        variable GL_EQUIVValue
        variable GL_EQUIVSet
        if {!$GL_EQUIVSet} {
            set GL_EQUIVSet 1
            set GL_EQUIVValue 5385
        }
        return $GL_EQUIVValue
    }
    proc staticSet_GL_EQUIV {value} {
        variable GL_EQUIVValue
        variable GL_EQUIVSet
        set GL_EQUIVSet 1
        set GL_EQUIVValue $value
    }
    variable GL_EXPValue {}
    variable GL_EXPSet 0
    proc staticGet_GL_EXP {} {
        variable GL_EXPValue
        variable GL_EXPSet
        if {!$GL_EXPSet} {
            set GL_EXPSet 1
            set GL_EXPValue 2048
        }
        return $GL_EXPValue
    }
    proc staticSet_GL_EXP {value} {
        variable GL_EXPValue
        variable GL_EXPSet
        set GL_EXPSet 1
        set GL_EXPValue $value
    }
    variable GL_EXP2Value {}
    variable GL_EXP2Set 0
    proc staticGet_GL_EXP2 {} {
        variable GL_EXP2Value
        variable GL_EXP2Set
        if {!$GL_EXP2Set} {
            set GL_EXP2Set 1
            set GL_EXP2Value 2049
        }
        return $GL_EXP2Value
    }
    proc staticSet_GL_EXP2 {value} {
        variable GL_EXP2Value
        variable GL_EXP2Set
        set GL_EXP2Set 1
        set GL_EXP2Value $value
    }
    variable GL_EXTENSIONSValue {}
    variable GL_EXTENSIONSSet 0
    proc staticGet_GL_EXTENSIONS {} {
        variable GL_EXTENSIONSValue
        variable GL_EXTENSIONSSet
        if {!$GL_EXTENSIONSSet} {
            set GL_EXTENSIONSSet 1
            set GL_EXTENSIONSValue 7939
        }
        return $GL_EXTENSIONSValue
    }
    proc staticSet_GL_EXTENSIONS {value} {
        variable GL_EXTENSIONSValue
        variable GL_EXTENSIONSSet
        set GL_EXTENSIONSSet 1
        set GL_EXTENSIONSValue $value
    }
    variable GL_FALSEValue {}
    variable GL_FALSESet 0
    proc staticGet_GL_FALSE {} {
        variable GL_FALSEValue
        variable GL_FALSESet
        if {!$GL_FALSESet} {
            set GL_FALSESet 1
            set GL_FALSEValue 0
        }
        return $GL_FALSEValue
    }
    proc staticSet_GL_FALSE {value} {
        variable GL_FALSEValue
        variable GL_FALSESet
        set GL_FALSESet 1
        set GL_FALSEValue $value
    }
    variable GL_FASTESTValue {}
    variable GL_FASTESTSet 0
    proc staticGet_GL_FASTEST {} {
        variable GL_FASTESTValue
        variable GL_FASTESTSet
        if {!$GL_FASTESTSet} {
            set GL_FASTESTSet 1
            set GL_FASTESTValue 4353
        }
        return $GL_FASTESTValue
    }
    proc staticSet_GL_FASTEST {value} {
        variable GL_FASTESTValue
        variable GL_FASTESTSet
        set GL_FASTESTSet 1
        set GL_FASTESTValue $value
    }
    variable GL_FIXEDValue {}
    variable GL_FIXEDSet 0
    proc staticGet_GL_FIXED {} {
        variable GL_FIXEDValue
        variable GL_FIXEDSet
        if {!$GL_FIXEDSet} {
            set GL_FIXEDSet 1
            set GL_FIXEDValue 5132
        }
        return $GL_FIXEDValue
    }
    proc staticSet_GL_FIXED {value} {
        variable GL_FIXEDValue
        variable GL_FIXEDSet
        set GL_FIXEDSet 1
        set GL_FIXEDValue $value
    }
    variable GL_FLATValue {}
    variable GL_FLATSet 0
    proc staticGet_GL_FLAT {} {
        variable GL_FLATValue
        variable GL_FLATSet
        if {!$GL_FLATSet} {
            set GL_FLATSet 1
            set GL_FLATValue 7424
        }
        return $GL_FLATValue
    }
    proc staticSet_GL_FLAT {value} {
        variable GL_FLATValue
        variable GL_FLATSet
        set GL_FLATSet 1
        set GL_FLATValue $value
    }
    variable GL_FLOATValue {}
    variable GL_FLOATSet 0
    proc staticGet_GL_FLOAT {} {
        variable GL_FLOATValue
        variable GL_FLOATSet
        if {!$GL_FLOATSet} {
            set GL_FLOATSet 1
            set GL_FLOATValue 5126
        }
        return $GL_FLOATValue
    }
    proc staticSet_GL_FLOAT {value} {
        variable GL_FLOATValue
        variable GL_FLOATSet
        set GL_FLOATSet 1
        set GL_FLOATValue $value
    }
    variable GL_FOGValue {}
    variable GL_FOGSet 0
    proc staticGet_GL_FOG {} {
        variable GL_FOGValue
        variable GL_FOGSet
        if {!$GL_FOGSet} {
            set GL_FOGSet 1
            set GL_FOGValue 2912
        }
        return $GL_FOGValue
    }
    proc staticSet_GL_FOG {value} {
        variable GL_FOGValue
        variable GL_FOGSet
        set GL_FOGSet 1
        set GL_FOGValue $value
    }
    variable GL_FOG_COLORValue {}
    variable GL_FOG_COLORSet 0
    proc staticGet_GL_FOG_COLOR {} {
        variable GL_FOG_COLORValue
        variable GL_FOG_COLORSet
        if {!$GL_FOG_COLORSet} {
            set GL_FOG_COLORSet 1
            set GL_FOG_COLORValue 2918
        }
        return $GL_FOG_COLORValue
    }
    proc staticSet_GL_FOG_COLOR {value} {
        variable GL_FOG_COLORValue
        variable GL_FOG_COLORSet
        set GL_FOG_COLORSet 1
        set GL_FOG_COLORValue $value
    }
    variable GL_FOG_DENSITYValue {}
    variable GL_FOG_DENSITYSet 0
    proc staticGet_GL_FOG_DENSITY {} {
        variable GL_FOG_DENSITYValue
        variable GL_FOG_DENSITYSet
        if {!$GL_FOG_DENSITYSet} {
            set GL_FOG_DENSITYSet 1
            set GL_FOG_DENSITYValue 2914
        }
        return $GL_FOG_DENSITYValue
    }
    proc staticSet_GL_FOG_DENSITY {value} {
        variable GL_FOG_DENSITYValue
        variable GL_FOG_DENSITYSet
        set GL_FOG_DENSITYSet 1
        set GL_FOG_DENSITYValue $value
    }
    variable GL_FOG_ENDValue {}
    variable GL_FOG_ENDSet 0
    proc staticGet_GL_FOG_END {} {
        variable GL_FOG_ENDValue
        variable GL_FOG_ENDSet
        if {!$GL_FOG_ENDSet} {
            set GL_FOG_ENDSet 1
            set GL_FOG_ENDValue 2916
        }
        return $GL_FOG_ENDValue
    }
    proc staticSet_GL_FOG_END {value} {
        variable GL_FOG_ENDValue
        variable GL_FOG_ENDSet
        set GL_FOG_ENDSet 1
        set GL_FOG_ENDValue $value
    }
    variable GL_FOG_HINTValue {}
    variable GL_FOG_HINTSet 0
    proc staticGet_GL_FOG_HINT {} {
        variable GL_FOG_HINTValue
        variable GL_FOG_HINTSet
        if {!$GL_FOG_HINTSet} {
            set GL_FOG_HINTSet 1
            set GL_FOG_HINTValue 3156
        }
        return $GL_FOG_HINTValue
    }
    proc staticSet_GL_FOG_HINT {value} {
        variable GL_FOG_HINTValue
        variable GL_FOG_HINTSet
        set GL_FOG_HINTSet 1
        set GL_FOG_HINTValue $value
    }
    variable GL_FOG_MODEValue {}
    variable GL_FOG_MODESet 0
    proc staticGet_GL_FOG_MODE {} {
        variable GL_FOG_MODEValue
        variable GL_FOG_MODESet
        if {!$GL_FOG_MODESet} {
            set GL_FOG_MODESet 1
            set GL_FOG_MODEValue 2917
        }
        return $GL_FOG_MODEValue
    }
    proc staticSet_GL_FOG_MODE {value} {
        variable GL_FOG_MODEValue
        variable GL_FOG_MODESet
        set GL_FOG_MODESet 1
        set GL_FOG_MODEValue $value
    }
    variable GL_FOG_STARTValue {}
    variable GL_FOG_STARTSet 0
    proc staticGet_GL_FOG_START {} {
        variable GL_FOG_STARTValue
        variable GL_FOG_STARTSet
        if {!$GL_FOG_STARTSet} {
            set GL_FOG_STARTSet 1
            set GL_FOG_STARTValue 2915
        }
        return $GL_FOG_STARTValue
    }
    proc staticSet_GL_FOG_START {value} {
        variable GL_FOG_STARTValue
        variable GL_FOG_STARTSet
        set GL_FOG_STARTSet 1
        set GL_FOG_STARTValue $value
    }
    variable GL_FRONTValue {}
    variable GL_FRONTSet 0
    proc staticGet_GL_FRONT {} {
        variable GL_FRONTValue
        variable GL_FRONTSet
        if {!$GL_FRONTSet} {
            set GL_FRONTSet 1
            set GL_FRONTValue 1028
        }
        return $GL_FRONTValue
    }
    proc staticSet_GL_FRONT {value} {
        variable GL_FRONTValue
        variable GL_FRONTSet
        set GL_FRONTSet 1
        set GL_FRONTValue $value
    }
    variable GL_FRONT_AND_BACKValue {}
    variable GL_FRONT_AND_BACKSet 0
    proc staticGet_GL_FRONT_AND_BACK {} {
        variable GL_FRONT_AND_BACKValue
        variable GL_FRONT_AND_BACKSet
        if {!$GL_FRONT_AND_BACKSet} {
            set GL_FRONT_AND_BACKSet 1
            set GL_FRONT_AND_BACKValue 1032
        }
        return $GL_FRONT_AND_BACKValue
    }
    proc staticSet_GL_FRONT_AND_BACK {value} {
        variable GL_FRONT_AND_BACKValue
        variable GL_FRONT_AND_BACKSet
        set GL_FRONT_AND_BACKSet 1
        set GL_FRONT_AND_BACKValue $value
    }
    variable GL_GEQUALValue {}
    variable GL_GEQUALSet 0
    proc staticGet_GL_GEQUAL {} {
        variable GL_GEQUALValue
        variable GL_GEQUALSet
        if {!$GL_GEQUALSet} {
            set GL_GEQUALSet 1
            set GL_GEQUALValue 518
        }
        return $GL_GEQUALValue
    }
    proc staticSet_GL_GEQUAL {value} {
        variable GL_GEQUALValue
        variable GL_GEQUALSet
        set GL_GEQUALSet 1
        set GL_GEQUALValue $value
    }
    variable GL_GREATERValue {}
    variable GL_GREATERSet 0
    proc staticGet_GL_GREATER {} {
        variable GL_GREATERValue
        variable GL_GREATERSet
        if {!$GL_GREATERSet} {
            set GL_GREATERSet 1
            set GL_GREATERValue 516
        }
        return $GL_GREATERValue
    }
    proc staticSet_GL_GREATER {value} {
        variable GL_GREATERValue
        variable GL_GREATERSet
        set GL_GREATERSet 1
        set GL_GREATERValue $value
    }
    variable GL_GREEN_BITSValue {}
    variable GL_GREEN_BITSSet 0
    proc staticGet_GL_GREEN_BITS {} {
        variable GL_GREEN_BITSValue
        variable GL_GREEN_BITSSet
        if {!$GL_GREEN_BITSSet} {
            set GL_GREEN_BITSSet 1
            set GL_GREEN_BITSValue 3411
        }
        return $GL_GREEN_BITSValue
    }
    proc staticSet_GL_GREEN_BITS {value} {
        variable GL_GREEN_BITSValue
        variable GL_GREEN_BITSSet
        set GL_GREEN_BITSSet 1
        set GL_GREEN_BITSValue $value
    }
    variable GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue {}
    variable GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet 0
    proc staticGet_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES {} {
        variable GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue
        variable GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet
        if {!$GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet} {
            set GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet 1
            set GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue 35739
        }
        return $GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue
    }
    proc staticSet_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES {value} {
        variable GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue
        variable GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet
        set GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet 1
        set GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue $value
    }
    variable GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue {}
    variable GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet 0
    proc staticGet_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES {} {
        variable GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue
        variable GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet
        if {!$GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet} {
            set GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet 1
            set GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue 35738
        }
        return $GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue
    }
    proc staticSet_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES {value} {
        variable GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue
        variable GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet
        set GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet 1
        set GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue $value
    }
    variable GL_INCRValue {}
    variable GL_INCRSet 0
    proc staticGet_GL_INCR {} {
        variable GL_INCRValue
        variable GL_INCRSet
        if {!$GL_INCRSet} {
            set GL_INCRSet 1
            set GL_INCRValue 7682
        }
        return $GL_INCRValue
    }
    proc staticSet_GL_INCR {value} {
        variable GL_INCRValue
        variable GL_INCRSet
        set GL_INCRSet 1
        set GL_INCRValue $value
    }
    variable GL_INVALID_ENUMValue {}
    variable GL_INVALID_ENUMSet 0
    proc staticGet_GL_INVALID_ENUM {} {
        variable GL_INVALID_ENUMValue
        variable GL_INVALID_ENUMSet
        if {!$GL_INVALID_ENUMSet} {
            set GL_INVALID_ENUMSet 1
            set GL_INVALID_ENUMValue 1280
        }
        return $GL_INVALID_ENUMValue
    }
    proc staticSet_GL_INVALID_ENUM {value} {
        variable GL_INVALID_ENUMValue
        variable GL_INVALID_ENUMSet
        set GL_INVALID_ENUMSet 1
        set GL_INVALID_ENUMValue $value
    }
    variable GL_INVALID_OPERATIONValue {}
    variable GL_INVALID_OPERATIONSet 0
    proc staticGet_GL_INVALID_OPERATION {} {
        variable GL_INVALID_OPERATIONValue
        variable GL_INVALID_OPERATIONSet
        if {!$GL_INVALID_OPERATIONSet} {
            set GL_INVALID_OPERATIONSet 1
            set GL_INVALID_OPERATIONValue 1282
        }
        return $GL_INVALID_OPERATIONValue
    }
    proc staticSet_GL_INVALID_OPERATION {value} {
        variable GL_INVALID_OPERATIONValue
        variable GL_INVALID_OPERATIONSet
        set GL_INVALID_OPERATIONSet 1
        set GL_INVALID_OPERATIONValue $value
    }
    variable GL_INVALID_VALUEValue {}
    variable GL_INVALID_VALUESet 0
    proc staticGet_GL_INVALID_VALUE {} {
        variable GL_INVALID_VALUEValue
        variable GL_INVALID_VALUESet
        if {!$GL_INVALID_VALUESet} {
            set GL_INVALID_VALUESet 1
            set GL_INVALID_VALUEValue 1281
        }
        return $GL_INVALID_VALUEValue
    }
    proc staticSet_GL_INVALID_VALUE {value} {
        variable GL_INVALID_VALUEValue
        variable GL_INVALID_VALUESet
        set GL_INVALID_VALUESet 1
        set GL_INVALID_VALUEValue $value
    }
    variable GL_INVERTValue {}
    variable GL_INVERTSet 0
    proc staticGet_GL_INVERT {} {
        variable GL_INVERTValue
        variable GL_INVERTSet
        if {!$GL_INVERTSet} {
            set GL_INVERTSet 1
            set GL_INVERTValue 5386
        }
        return $GL_INVERTValue
    }
    proc staticSet_GL_INVERT {value} {
        variable GL_INVERTValue
        variable GL_INVERTSet
        set GL_INVERTSet 1
        set GL_INVERTValue $value
    }
    variable GL_KEEPValue {}
    variable GL_KEEPSet 0
    proc staticGet_GL_KEEP {} {
        variable GL_KEEPValue
        variable GL_KEEPSet
        if {!$GL_KEEPSet} {
            set GL_KEEPSet 1
            set GL_KEEPValue 7680
        }
        return $GL_KEEPValue
    }
    proc staticSet_GL_KEEP {value} {
        variable GL_KEEPValue
        variable GL_KEEPSet
        set GL_KEEPSet 1
        set GL_KEEPValue $value
    }
    variable GL_LEQUALValue {}
    variable GL_LEQUALSet 0
    proc staticGet_GL_LEQUAL {} {
        variable GL_LEQUALValue
        variable GL_LEQUALSet
        if {!$GL_LEQUALSet} {
            set GL_LEQUALSet 1
            set GL_LEQUALValue 515
        }
        return $GL_LEQUALValue
    }
    proc staticSet_GL_LEQUAL {value} {
        variable GL_LEQUALValue
        variable GL_LEQUALSet
        set GL_LEQUALSet 1
        set GL_LEQUALValue $value
    }
    variable GL_LESSValue {}
    variable GL_LESSSet 0
    proc staticGet_GL_LESS {} {
        variable GL_LESSValue
        variable GL_LESSSet
        if {!$GL_LESSSet} {
            set GL_LESSSet 1
            set GL_LESSValue 513
        }
        return $GL_LESSValue
    }
    proc staticSet_GL_LESS {value} {
        variable GL_LESSValue
        variable GL_LESSSet
        set GL_LESSSet 1
        set GL_LESSValue $value
    }
    variable GL_LIGHT_MODEL_AMBIENTValue {}
    variable GL_LIGHT_MODEL_AMBIENTSet 0
    proc staticGet_GL_LIGHT_MODEL_AMBIENT {} {
        variable GL_LIGHT_MODEL_AMBIENTValue
        variable GL_LIGHT_MODEL_AMBIENTSet
        if {!$GL_LIGHT_MODEL_AMBIENTSet} {
            set GL_LIGHT_MODEL_AMBIENTSet 1
            set GL_LIGHT_MODEL_AMBIENTValue 2899
        }
        return $GL_LIGHT_MODEL_AMBIENTValue
    }
    proc staticSet_GL_LIGHT_MODEL_AMBIENT {value} {
        variable GL_LIGHT_MODEL_AMBIENTValue
        variable GL_LIGHT_MODEL_AMBIENTSet
        set GL_LIGHT_MODEL_AMBIENTSet 1
        set GL_LIGHT_MODEL_AMBIENTValue $value
    }
    variable GL_LIGHT_MODEL_TWO_SIDEValue {}
    variable GL_LIGHT_MODEL_TWO_SIDESet 0
    proc staticGet_GL_LIGHT_MODEL_TWO_SIDE {} {
        variable GL_LIGHT_MODEL_TWO_SIDEValue
        variable GL_LIGHT_MODEL_TWO_SIDESet
        if {!$GL_LIGHT_MODEL_TWO_SIDESet} {
            set GL_LIGHT_MODEL_TWO_SIDESet 1
            set GL_LIGHT_MODEL_TWO_SIDEValue 2898
        }
        return $GL_LIGHT_MODEL_TWO_SIDEValue
    }
    proc staticSet_GL_LIGHT_MODEL_TWO_SIDE {value} {
        variable GL_LIGHT_MODEL_TWO_SIDEValue
        variable GL_LIGHT_MODEL_TWO_SIDESet
        set GL_LIGHT_MODEL_TWO_SIDESet 1
        set GL_LIGHT_MODEL_TWO_SIDEValue $value
    }
    variable GL_LIGHT0Value {}
    variable GL_LIGHT0Set 0
    proc staticGet_GL_LIGHT0 {} {
        variable GL_LIGHT0Value
        variable GL_LIGHT0Set
        if {!$GL_LIGHT0Set} {
            set GL_LIGHT0Set 1
            set GL_LIGHT0Value 16384
        }
        return $GL_LIGHT0Value
    }
    proc staticSet_GL_LIGHT0 {value} {
        variable GL_LIGHT0Value
        variable GL_LIGHT0Set
        set GL_LIGHT0Set 1
        set GL_LIGHT0Value $value
    }
    variable GL_LIGHT1Value {}
    variable GL_LIGHT1Set 0
    proc staticGet_GL_LIGHT1 {} {
        variable GL_LIGHT1Value
        variable GL_LIGHT1Set
        if {!$GL_LIGHT1Set} {
            set GL_LIGHT1Set 1
            set GL_LIGHT1Value 16385
        }
        return $GL_LIGHT1Value
    }
    proc staticSet_GL_LIGHT1 {value} {
        variable GL_LIGHT1Value
        variable GL_LIGHT1Set
        set GL_LIGHT1Set 1
        set GL_LIGHT1Value $value
    }
    variable GL_LIGHT2Value {}
    variable GL_LIGHT2Set 0
    proc staticGet_GL_LIGHT2 {} {
        variable GL_LIGHT2Value
        variable GL_LIGHT2Set
        if {!$GL_LIGHT2Set} {
            set GL_LIGHT2Set 1
            set GL_LIGHT2Value 16386
        }
        return $GL_LIGHT2Value
    }
    proc staticSet_GL_LIGHT2 {value} {
        variable GL_LIGHT2Value
        variable GL_LIGHT2Set
        set GL_LIGHT2Set 1
        set GL_LIGHT2Value $value
    }
    variable GL_LIGHT3Value {}
    variable GL_LIGHT3Set 0
    proc staticGet_GL_LIGHT3 {} {
        variable GL_LIGHT3Value
        variable GL_LIGHT3Set
        if {!$GL_LIGHT3Set} {
            set GL_LIGHT3Set 1
            set GL_LIGHT3Value 16387
        }
        return $GL_LIGHT3Value
    }
    proc staticSet_GL_LIGHT3 {value} {
        variable GL_LIGHT3Value
        variable GL_LIGHT3Set
        set GL_LIGHT3Set 1
        set GL_LIGHT3Value $value
    }
    variable GL_LIGHT4Value {}
    variable GL_LIGHT4Set 0
    proc staticGet_GL_LIGHT4 {} {
        variable GL_LIGHT4Value
        variable GL_LIGHT4Set
        if {!$GL_LIGHT4Set} {
            set GL_LIGHT4Set 1
            set GL_LIGHT4Value 16388
        }
        return $GL_LIGHT4Value
    }
    proc staticSet_GL_LIGHT4 {value} {
        variable GL_LIGHT4Value
        variable GL_LIGHT4Set
        set GL_LIGHT4Set 1
        set GL_LIGHT4Value $value
    }
    variable GL_LIGHT5Value {}
    variable GL_LIGHT5Set 0
    proc staticGet_GL_LIGHT5 {} {
        variable GL_LIGHT5Value
        variable GL_LIGHT5Set
        if {!$GL_LIGHT5Set} {
            set GL_LIGHT5Set 1
            set GL_LIGHT5Value 16389
        }
        return $GL_LIGHT5Value
    }
    proc staticSet_GL_LIGHT5 {value} {
        variable GL_LIGHT5Value
        variable GL_LIGHT5Set
        set GL_LIGHT5Set 1
        set GL_LIGHT5Value $value
    }
    variable GL_LIGHT6Value {}
    variable GL_LIGHT6Set 0
    proc staticGet_GL_LIGHT6 {} {
        variable GL_LIGHT6Value
        variable GL_LIGHT6Set
        if {!$GL_LIGHT6Set} {
            set GL_LIGHT6Set 1
            set GL_LIGHT6Value 16390
        }
        return $GL_LIGHT6Value
    }
    proc staticSet_GL_LIGHT6 {value} {
        variable GL_LIGHT6Value
        variable GL_LIGHT6Set
        set GL_LIGHT6Set 1
        set GL_LIGHT6Value $value
    }
    variable GL_LIGHT7Value {}
    variable GL_LIGHT7Set 0
    proc staticGet_GL_LIGHT7 {} {
        variable GL_LIGHT7Value
        variable GL_LIGHT7Set
        if {!$GL_LIGHT7Set} {
            set GL_LIGHT7Set 1
            set GL_LIGHT7Value 16391
        }
        return $GL_LIGHT7Value
    }
    proc staticSet_GL_LIGHT7 {value} {
        variable GL_LIGHT7Value
        variable GL_LIGHT7Set
        set GL_LIGHT7Set 1
        set GL_LIGHT7Value $value
    }
    variable GL_LIGHTINGValue {}
    variable GL_LIGHTINGSet 0
    proc staticGet_GL_LIGHTING {} {
        variable GL_LIGHTINGValue
        variable GL_LIGHTINGSet
        if {!$GL_LIGHTINGSet} {
            set GL_LIGHTINGSet 1
            set GL_LIGHTINGValue 2896
        }
        return $GL_LIGHTINGValue
    }
    proc staticSet_GL_LIGHTING {value} {
        variable GL_LIGHTINGValue
        variable GL_LIGHTINGSet
        set GL_LIGHTINGSet 1
        set GL_LIGHTINGValue $value
    }
    variable GL_LINE_LOOPValue {}
    variable GL_LINE_LOOPSet 0
    proc staticGet_GL_LINE_LOOP {} {
        variable GL_LINE_LOOPValue
        variable GL_LINE_LOOPSet
        if {!$GL_LINE_LOOPSet} {
            set GL_LINE_LOOPSet 1
            set GL_LINE_LOOPValue 2
        }
        return $GL_LINE_LOOPValue
    }
    proc staticSet_GL_LINE_LOOP {value} {
        variable GL_LINE_LOOPValue
        variable GL_LINE_LOOPSet
        set GL_LINE_LOOPSet 1
        set GL_LINE_LOOPValue $value
    }
    variable GL_LINE_SMOOTHValue {}
    variable GL_LINE_SMOOTHSet 0
    proc staticGet_GL_LINE_SMOOTH {} {
        variable GL_LINE_SMOOTHValue
        variable GL_LINE_SMOOTHSet
        if {!$GL_LINE_SMOOTHSet} {
            set GL_LINE_SMOOTHSet 1
            set GL_LINE_SMOOTHValue 2848
        }
        return $GL_LINE_SMOOTHValue
    }
    proc staticSet_GL_LINE_SMOOTH {value} {
        variable GL_LINE_SMOOTHValue
        variable GL_LINE_SMOOTHSet
        set GL_LINE_SMOOTHSet 1
        set GL_LINE_SMOOTHValue $value
    }
    variable GL_LINE_SMOOTH_HINTValue {}
    variable GL_LINE_SMOOTH_HINTSet 0
    proc staticGet_GL_LINE_SMOOTH_HINT {} {
        variable GL_LINE_SMOOTH_HINTValue
        variable GL_LINE_SMOOTH_HINTSet
        if {!$GL_LINE_SMOOTH_HINTSet} {
            set GL_LINE_SMOOTH_HINTSet 1
            set GL_LINE_SMOOTH_HINTValue 3154
        }
        return $GL_LINE_SMOOTH_HINTValue
    }
    proc staticSet_GL_LINE_SMOOTH_HINT {value} {
        variable GL_LINE_SMOOTH_HINTValue
        variable GL_LINE_SMOOTH_HINTSet
        set GL_LINE_SMOOTH_HINTSet 1
        set GL_LINE_SMOOTH_HINTValue $value
    }
    variable GL_LINE_STRIPValue {}
    variable GL_LINE_STRIPSet 0
    proc staticGet_GL_LINE_STRIP {} {
        variable GL_LINE_STRIPValue
        variable GL_LINE_STRIPSet
        if {!$GL_LINE_STRIPSet} {
            set GL_LINE_STRIPSet 1
            set GL_LINE_STRIPValue 3
        }
        return $GL_LINE_STRIPValue
    }
    proc staticSet_GL_LINE_STRIP {value} {
        variable GL_LINE_STRIPValue
        variable GL_LINE_STRIPSet
        set GL_LINE_STRIPSet 1
        set GL_LINE_STRIPValue $value
    }
    variable GL_LINEARValue {}
    variable GL_LINEARSet 0
    proc staticGet_GL_LINEAR {} {
        variable GL_LINEARValue
        variable GL_LINEARSet
        if {!$GL_LINEARSet} {
            set GL_LINEARSet 1
            set GL_LINEARValue 9729
        }
        return $GL_LINEARValue
    }
    proc staticSet_GL_LINEAR {value} {
        variable GL_LINEARValue
        variable GL_LINEARSet
        set GL_LINEARSet 1
        set GL_LINEARValue $value
    }
    variable GL_LINEAR_ATTENUATIONValue {}
    variable GL_LINEAR_ATTENUATIONSet 0
    proc staticGet_GL_LINEAR_ATTENUATION {} {
        variable GL_LINEAR_ATTENUATIONValue
        variable GL_LINEAR_ATTENUATIONSet
        if {!$GL_LINEAR_ATTENUATIONSet} {
            set GL_LINEAR_ATTENUATIONSet 1
            set GL_LINEAR_ATTENUATIONValue 4616
        }
        return $GL_LINEAR_ATTENUATIONValue
    }
    proc staticSet_GL_LINEAR_ATTENUATION {value} {
        variable GL_LINEAR_ATTENUATIONValue
        variable GL_LINEAR_ATTENUATIONSet
        set GL_LINEAR_ATTENUATIONSet 1
        set GL_LINEAR_ATTENUATIONValue $value
    }
    variable GL_LINEAR_MIPMAP_LINEARValue {}
    variable GL_LINEAR_MIPMAP_LINEARSet 0
    proc staticGet_GL_LINEAR_MIPMAP_LINEAR {} {
        variable GL_LINEAR_MIPMAP_LINEARValue
        variable GL_LINEAR_MIPMAP_LINEARSet
        if {!$GL_LINEAR_MIPMAP_LINEARSet} {
            set GL_LINEAR_MIPMAP_LINEARSet 1
            set GL_LINEAR_MIPMAP_LINEARValue 9987
        }
        return $GL_LINEAR_MIPMAP_LINEARValue
    }
    proc staticSet_GL_LINEAR_MIPMAP_LINEAR {value} {
        variable GL_LINEAR_MIPMAP_LINEARValue
        variable GL_LINEAR_MIPMAP_LINEARSet
        set GL_LINEAR_MIPMAP_LINEARSet 1
        set GL_LINEAR_MIPMAP_LINEARValue $value
    }
    variable GL_LINEAR_MIPMAP_NEARESTValue {}
    variable GL_LINEAR_MIPMAP_NEARESTSet 0
    proc staticGet_GL_LINEAR_MIPMAP_NEAREST {} {
        variable GL_LINEAR_MIPMAP_NEARESTValue
        variable GL_LINEAR_MIPMAP_NEARESTSet
        if {!$GL_LINEAR_MIPMAP_NEARESTSet} {
            set GL_LINEAR_MIPMAP_NEARESTSet 1
            set GL_LINEAR_MIPMAP_NEARESTValue 9985
        }
        return $GL_LINEAR_MIPMAP_NEARESTValue
    }
    proc staticSet_GL_LINEAR_MIPMAP_NEAREST {value} {
        variable GL_LINEAR_MIPMAP_NEARESTValue
        variable GL_LINEAR_MIPMAP_NEARESTSet
        set GL_LINEAR_MIPMAP_NEARESTSet 1
        set GL_LINEAR_MIPMAP_NEARESTValue $value
    }
    variable GL_LINESValue {}
    variable GL_LINESSet 0
    proc staticGet_GL_LINES {} {
        variable GL_LINESValue
        variable GL_LINESSet
        if {!$GL_LINESSet} {
            set GL_LINESSet 1
            set GL_LINESValue 1
        }
        return $GL_LINESValue
    }
    proc staticSet_GL_LINES {value} {
        variable GL_LINESValue
        variable GL_LINESSet
        set GL_LINESSet 1
        set GL_LINESValue $value
    }
    variable GL_LUMINANCEValue {}
    variable GL_LUMINANCESet 0
    proc staticGet_GL_LUMINANCE {} {
        variable GL_LUMINANCEValue
        variable GL_LUMINANCESet
        if {!$GL_LUMINANCESet} {
            set GL_LUMINANCESet 1
            set GL_LUMINANCEValue 6409
        }
        return $GL_LUMINANCEValue
    }
    proc staticSet_GL_LUMINANCE {value} {
        variable GL_LUMINANCEValue
        variable GL_LUMINANCESet
        set GL_LUMINANCESet 1
        set GL_LUMINANCEValue $value
    }
    variable GL_LUMINANCE_ALPHAValue {}
    variable GL_LUMINANCE_ALPHASet 0
    proc staticGet_GL_LUMINANCE_ALPHA {} {
        variable GL_LUMINANCE_ALPHAValue
        variable GL_LUMINANCE_ALPHASet
        if {!$GL_LUMINANCE_ALPHASet} {
            set GL_LUMINANCE_ALPHASet 1
            set GL_LUMINANCE_ALPHAValue 6410
        }
        return $GL_LUMINANCE_ALPHAValue
    }
    proc staticSet_GL_LUMINANCE_ALPHA {value} {
        variable GL_LUMINANCE_ALPHAValue
        variable GL_LUMINANCE_ALPHASet
        set GL_LUMINANCE_ALPHASet 1
        set GL_LUMINANCE_ALPHAValue $value
    }
    variable GL_MAX_ELEMENTS_INDICESValue {}
    variable GL_MAX_ELEMENTS_INDICESSet 0
    proc staticGet_GL_MAX_ELEMENTS_INDICES {} {
        variable GL_MAX_ELEMENTS_INDICESValue
        variable GL_MAX_ELEMENTS_INDICESSet
        if {!$GL_MAX_ELEMENTS_INDICESSet} {
            set GL_MAX_ELEMENTS_INDICESSet 1
            set GL_MAX_ELEMENTS_INDICESValue 33001
        }
        return $GL_MAX_ELEMENTS_INDICESValue
    }
    proc staticSet_GL_MAX_ELEMENTS_INDICES {value} {
        variable GL_MAX_ELEMENTS_INDICESValue
        variable GL_MAX_ELEMENTS_INDICESSet
        set GL_MAX_ELEMENTS_INDICESSet 1
        set GL_MAX_ELEMENTS_INDICESValue $value
    }
    variable GL_MAX_ELEMENTS_VERTICESValue {}
    variable GL_MAX_ELEMENTS_VERTICESSet 0
    proc staticGet_GL_MAX_ELEMENTS_VERTICES {} {
        variable GL_MAX_ELEMENTS_VERTICESValue
        variable GL_MAX_ELEMENTS_VERTICESSet
        if {!$GL_MAX_ELEMENTS_VERTICESSet} {
            set GL_MAX_ELEMENTS_VERTICESSet 1
            set GL_MAX_ELEMENTS_VERTICESValue 33000
        }
        return $GL_MAX_ELEMENTS_VERTICESValue
    }
    proc staticSet_GL_MAX_ELEMENTS_VERTICES {value} {
        variable GL_MAX_ELEMENTS_VERTICESValue
        variable GL_MAX_ELEMENTS_VERTICESSet
        set GL_MAX_ELEMENTS_VERTICESSet 1
        set GL_MAX_ELEMENTS_VERTICESValue $value
    }
    variable GL_MAX_LIGHTSValue {}
    variable GL_MAX_LIGHTSSet 0
    proc staticGet_GL_MAX_LIGHTS {} {
        variable GL_MAX_LIGHTSValue
        variable GL_MAX_LIGHTSSet
        if {!$GL_MAX_LIGHTSSet} {
            set GL_MAX_LIGHTSSet 1
            set GL_MAX_LIGHTSValue 3377
        }
        return $GL_MAX_LIGHTSValue
    }
    proc staticSet_GL_MAX_LIGHTS {value} {
        variable GL_MAX_LIGHTSValue
        variable GL_MAX_LIGHTSSet
        set GL_MAX_LIGHTSSet 1
        set GL_MAX_LIGHTSValue $value
    }
    variable GL_MAX_MODELVIEW_STACK_DEPTHValue {}
    variable GL_MAX_MODELVIEW_STACK_DEPTHSet 0
    proc staticGet_GL_MAX_MODELVIEW_STACK_DEPTH {} {
        variable GL_MAX_MODELVIEW_STACK_DEPTHValue
        variable GL_MAX_MODELVIEW_STACK_DEPTHSet
        if {!$GL_MAX_MODELVIEW_STACK_DEPTHSet} {
            set GL_MAX_MODELVIEW_STACK_DEPTHSet 1
            set GL_MAX_MODELVIEW_STACK_DEPTHValue 3382
        }
        return $GL_MAX_MODELVIEW_STACK_DEPTHValue
    }
    proc staticSet_GL_MAX_MODELVIEW_STACK_DEPTH {value} {
        variable GL_MAX_MODELVIEW_STACK_DEPTHValue
        variable GL_MAX_MODELVIEW_STACK_DEPTHSet
        set GL_MAX_MODELVIEW_STACK_DEPTHSet 1
        set GL_MAX_MODELVIEW_STACK_DEPTHValue $value
    }
    variable GL_MAX_PROJECTION_STACK_DEPTHValue {}
    variable GL_MAX_PROJECTION_STACK_DEPTHSet 0
    proc staticGet_GL_MAX_PROJECTION_STACK_DEPTH {} {
        variable GL_MAX_PROJECTION_STACK_DEPTHValue
        variable GL_MAX_PROJECTION_STACK_DEPTHSet
        if {!$GL_MAX_PROJECTION_STACK_DEPTHSet} {
            set GL_MAX_PROJECTION_STACK_DEPTHSet 1
            set GL_MAX_PROJECTION_STACK_DEPTHValue 3384
        }
        return $GL_MAX_PROJECTION_STACK_DEPTHValue
    }
    proc staticSet_GL_MAX_PROJECTION_STACK_DEPTH {value} {
        variable GL_MAX_PROJECTION_STACK_DEPTHValue
        variable GL_MAX_PROJECTION_STACK_DEPTHSet
        set GL_MAX_PROJECTION_STACK_DEPTHSet 1
        set GL_MAX_PROJECTION_STACK_DEPTHValue $value
    }
    variable GL_MAX_TEXTURE_SIZEValue {}
    variable GL_MAX_TEXTURE_SIZESet 0
    proc staticGet_GL_MAX_TEXTURE_SIZE {} {
        variable GL_MAX_TEXTURE_SIZEValue
        variable GL_MAX_TEXTURE_SIZESet
        if {!$GL_MAX_TEXTURE_SIZESet} {
            set GL_MAX_TEXTURE_SIZESet 1
            set GL_MAX_TEXTURE_SIZEValue 3379
        }
        return $GL_MAX_TEXTURE_SIZEValue
    }
    proc staticSet_GL_MAX_TEXTURE_SIZE {value} {
        variable GL_MAX_TEXTURE_SIZEValue
        variable GL_MAX_TEXTURE_SIZESet
        set GL_MAX_TEXTURE_SIZESet 1
        set GL_MAX_TEXTURE_SIZEValue $value
    }
    variable GL_MAX_TEXTURE_STACK_DEPTHValue {}
    variable GL_MAX_TEXTURE_STACK_DEPTHSet 0
    proc staticGet_GL_MAX_TEXTURE_STACK_DEPTH {} {
        variable GL_MAX_TEXTURE_STACK_DEPTHValue
        variable GL_MAX_TEXTURE_STACK_DEPTHSet
        if {!$GL_MAX_TEXTURE_STACK_DEPTHSet} {
            set GL_MAX_TEXTURE_STACK_DEPTHSet 1
            set GL_MAX_TEXTURE_STACK_DEPTHValue 3385
        }
        return $GL_MAX_TEXTURE_STACK_DEPTHValue
    }
    proc staticSet_GL_MAX_TEXTURE_STACK_DEPTH {value} {
        variable GL_MAX_TEXTURE_STACK_DEPTHValue
        variable GL_MAX_TEXTURE_STACK_DEPTHSet
        set GL_MAX_TEXTURE_STACK_DEPTHSet 1
        set GL_MAX_TEXTURE_STACK_DEPTHValue $value
    }
    variable GL_MAX_TEXTURE_UNITSValue {}
    variable GL_MAX_TEXTURE_UNITSSet 0
    proc staticGet_GL_MAX_TEXTURE_UNITS {} {
        variable GL_MAX_TEXTURE_UNITSValue
        variable GL_MAX_TEXTURE_UNITSSet
        if {!$GL_MAX_TEXTURE_UNITSSet} {
            set GL_MAX_TEXTURE_UNITSSet 1
            set GL_MAX_TEXTURE_UNITSValue 34018
        }
        return $GL_MAX_TEXTURE_UNITSValue
    }
    proc staticSet_GL_MAX_TEXTURE_UNITS {value} {
        variable GL_MAX_TEXTURE_UNITSValue
        variable GL_MAX_TEXTURE_UNITSSet
        set GL_MAX_TEXTURE_UNITSSet 1
        set GL_MAX_TEXTURE_UNITSValue $value
    }
    variable GL_MAX_VIEWPORT_DIMSValue {}
    variable GL_MAX_VIEWPORT_DIMSSet 0
    proc staticGet_GL_MAX_VIEWPORT_DIMS {} {
        variable GL_MAX_VIEWPORT_DIMSValue
        variable GL_MAX_VIEWPORT_DIMSSet
        if {!$GL_MAX_VIEWPORT_DIMSSet} {
            set GL_MAX_VIEWPORT_DIMSSet 1
            set GL_MAX_VIEWPORT_DIMSValue 3386
        }
        return $GL_MAX_VIEWPORT_DIMSValue
    }
    proc staticSet_GL_MAX_VIEWPORT_DIMS {value} {
        variable GL_MAX_VIEWPORT_DIMSValue
        variable GL_MAX_VIEWPORT_DIMSSet
        set GL_MAX_VIEWPORT_DIMSSet 1
        set GL_MAX_VIEWPORT_DIMSValue $value
    }
    variable GL_MODELVIEWValue {}
    variable GL_MODELVIEWSet 0
    proc staticGet_GL_MODELVIEW {} {
        variable GL_MODELVIEWValue
        variable GL_MODELVIEWSet
        if {!$GL_MODELVIEWSet} {
            set GL_MODELVIEWSet 1
            set GL_MODELVIEWValue 5888
        }
        return $GL_MODELVIEWValue
    }
    proc staticSet_GL_MODELVIEW {value} {
        variable GL_MODELVIEWValue
        variable GL_MODELVIEWSet
        set GL_MODELVIEWSet 1
        set GL_MODELVIEWValue $value
    }
    variable GL_MODULATEValue {}
    variable GL_MODULATESet 0
    proc staticGet_GL_MODULATE {} {
        variable GL_MODULATEValue
        variable GL_MODULATESet
        if {!$GL_MODULATESet} {
            set GL_MODULATESet 1
            set GL_MODULATEValue 8448
        }
        return $GL_MODULATEValue
    }
    proc staticSet_GL_MODULATE {value} {
        variable GL_MODULATEValue
        variable GL_MODULATESet
        set GL_MODULATESet 1
        set GL_MODULATEValue $value
    }
    variable GL_MULTISAMPLEValue {}
    variable GL_MULTISAMPLESet 0
    proc staticGet_GL_MULTISAMPLE {} {
        variable GL_MULTISAMPLEValue
        variable GL_MULTISAMPLESet
        if {!$GL_MULTISAMPLESet} {
            set GL_MULTISAMPLESet 1
            set GL_MULTISAMPLEValue 32925
        }
        return $GL_MULTISAMPLEValue
    }
    proc staticSet_GL_MULTISAMPLE {value} {
        variable GL_MULTISAMPLEValue
        variable GL_MULTISAMPLESet
        set GL_MULTISAMPLESet 1
        set GL_MULTISAMPLEValue $value
    }
    variable GL_NANDValue {}
    variable GL_NANDSet 0
    proc staticGet_GL_NAND {} {
        variable GL_NANDValue
        variable GL_NANDSet
        if {!$GL_NANDSet} {
            set GL_NANDSet 1
            set GL_NANDValue 5390
        }
        return $GL_NANDValue
    }
    proc staticSet_GL_NAND {value} {
        variable GL_NANDValue
        variable GL_NANDSet
        set GL_NANDSet 1
        set GL_NANDValue $value
    }
    variable GL_NEARESTValue {}
    variable GL_NEARESTSet 0
    proc staticGet_GL_NEAREST {} {
        variable GL_NEARESTValue
        variable GL_NEARESTSet
        if {!$GL_NEARESTSet} {
            set GL_NEARESTSet 1
            set GL_NEARESTValue 9728
        }
        return $GL_NEARESTValue
    }
    proc staticSet_GL_NEAREST {value} {
        variable GL_NEARESTValue
        variable GL_NEARESTSet
        set GL_NEARESTSet 1
        set GL_NEARESTValue $value
    }
    variable GL_NEAREST_MIPMAP_LINEARValue {}
    variable GL_NEAREST_MIPMAP_LINEARSet 0
    proc staticGet_GL_NEAREST_MIPMAP_LINEAR {} {
        variable GL_NEAREST_MIPMAP_LINEARValue
        variable GL_NEAREST_MIPMAP_LINEARSet
        if {!$GL_NEAREST_MIPMAP_LINEARSet} {
            set GL_NEAREST_MIPMAP_LINEARSet 1
            set GL_NEAREST_MIPMAP_LINEARValue 9986
        }
        return $GL_NEAREST_MIPMAP_LINEARValue
    }
    proc staticSet_GL_NEAREST_MIPMAP_LINEAR {value} {
        variable GL_NEAREST_MIPMAP_LINEARValue
        variable GL_NEAREST_MIPMAP_LINEARSet
        set GL_NEAREST_MIPMAP_LINEARSet 1
        set GL_NEAREST_MIPMAP_LINEARValue $value
    }
    variable GL_NEAREST_MIPMAP_NEARESTValue {}
    variable GL_NEAREST_MIPMAP_NEARESTSet 0
    proc staticGet_GL_NEAREST_MIPMAP_NEAREST {} {
        variable GL_NEAREST_MIPMAP_NEARESTValue
        variable GL_NEAREST_MIPMAP_NEARESTSet
        if {!$GL_NEAREST_MIPMAP_NEARESTSet} {
            set GL_NEAREST_MIPMAP_NEARESTSet 1
            set GL_NEAREST_MIPMAP_NEARESTValue 9984
        }
        return $GL_NEAREST_MIPMAP_NEARESTValue
    }
    proc staticSet_GL_NEAREST_MIPMAP_NEAREST {value} {
        variable GL_NEAREST_MIPMAP_NEARESTValue
        variable GL_NEAREST_MIPMAP_NEARESTSet
        set GL_NEAREST_MIPMAP_NEARESTSet 1
        set GL_NEAREST_MIPMAP_NEARESTValue $value
    }
    variable GL_NEVERValue {}
    variable GL_NEVERSet 0
    proc staticGet_GL_NEVER {} {
        variable GL_NEVERValue
        variable GL_NEVERSet
        if {!$GL_NEVERSet} {
            set GL_NEVERSet 1
            set GL_NEVERValue 512
        }
        return $GL_NEVERValue
    }
    proc staticSet_GL_NEVER {value} {
        variable GL_NEVERValue
        variable GL_NEVERSet
        set GL_NEVERSet 1
        set GL_NEVERValue $value
    }
    variable GL_NICESTValue {}
    variable GL_NICESTSet 0
    proc staticGet_GL_NICEST {} {
        variable GL_NICESTValue
        variable GL_NICESTSet
        if {!$GL_NICESTSet} {
            set GL_NICESTSet 1
            set GL_NICESTValue 4354
        }
        return $GL_NICESTValue
    }
    proc staticSet_GL_NICEST {value} {
        variable GL_NICESTValue
        variable GL_NICESTSet
        set GL_NICESTSet 1
        set GL_NICESTValue $value
    }
    variable GL_NO_ERRORValue {}
    variable GL_NO_ERRORSet 0
    proc staticGet_GL_NO_ERROR {} {
        variable GL_NO_ERRORValue
        variable GL_NO_ERRORSet
        if {!$GL_NO_ERRORSet} {
            set GL_NO_ERRORSet 1
            set GL_NO_ERRORValue 0
        }
        return $GL_NO_ERRORValue
    }
    proc staticSet_GL_NO_ERROR {value} {
        variable GL_NO_ERRORValue
        variable GL_NO_ERRORSet
        set GL_NO_ERRORSet 1
        set GL_NO_ERRORValue $value
    }
    variable GL_NOOPValue {}
    variable GL_NOOPSet 0
    proc staticGet_GL_NOOP {} {
        variable GL_NOOPValue
        variable GL_NOOPSet
        if {!$GL_NOOPSet} {
            set GL_NOOPSet 1
            set GL_NOOPValue 5381
        }
        return $GL_NOOPValue
    }
    proc staticSet_GL_NOOP {value} {
        variable GL_NOOPValue
        variable GL_NOOPSet
        set GL_NOOPSet 1
        set GL_NOOPValue $value
    }
    variable GL_NORValue {}
    variable GL_NORSet 0
    proc staticGet_GL_NOR {} {
        variable GL_NORValue
        variable GL_NORSet
        if {!$GL_NORSet} {
            set GL_NORSet 1
            set GL_NORValue 5384
        }
        return $GL_NORValue
    }
    proc staticSet_GL_NOR {value} {
        variable GL_NORValue
        variable GL_NORSet
        set GL_NORSet 1
        set GL_NORValue $value
    }
    variable GL_NORMAL_ARRAYValue {}
    variable GL_NORMAL_ARRAYSet 0
    proc staticGet_GL_NORMAL_ARRAY {} {
        variable GL_NORMAL_ARRAYValue
        variable GL_NORMAL_ARRAYSet
        if {!$GL_NORMAL_ARRAYSet} {
            set GL_NORMAL_ARRAYSet 1
            set GL_NORMAL_ARRAYValue 32885
        }
        return $GL_NORMAL_ARRAYValue
    }
    proc staticSet_GL_NORMAL_ARRAY {value} {
        variable GL_NORMAL_ARRAYValue
        variable GL_NORMAL_ARRAYSet
        set GL_NORMAL_ARRAYSet 1
        set GL_NORMAL_ARRAYValue $value
    }
    variable GL_NORMALIZEValue {}
    variable GL_NORMALIZESet 0
    proc staticGet_GL_NORMALIZE {} {
        variable GL_NORMALIZEValue
        variable GL_NORMALIZESet
        if {!$GL_NORMALIZESet} {
            set GL_NORMALIZESet 1
            set GL_NORMALIZEValue 2977
        }
        return $GL_NORMALIZEValue
    }
    proc staticSet_GL_NORMALIZE {value} {
        variable GL_NORMALIZEValue
        variable GL_NORMALIZESet
        set GL_NORMALIZESet 1
        set GL_NORMALIZEValue $value
    }
    variable GL_NOTEQUALValue {}
    variable GL_NOTEQUALSet 0
    proc staticGet_GL_NOTEQUAL {} {
        variable GL_NOTEQUALValue
        variable GL_NOTEQUALSet
        if {!$GL_NOTEQUALSet} {
            set GL_NOTEQUALSet 1
            set GL_NOTEQUALValue 517
        }
        return $GL_NOTEQUALValue
    }
    proc staticSet_GL_NOTEQUAL {value} {
        variable GL_NOTEQUALValue
        variable GL_NOTEQUALSet
        set GL_NOTEQUALSet 1
        set GL_NOTEQUALValue $value
    }
    variable GL_NUM_COMPRESSED_TEXTURE_FORMATSValue {}
    variable GL_NUM_COMPRESSED_TEXTURE_FORMATSSet 0
    proc staticGet_GL_NUM_COMPRESSED_TEXTURE_FORMATS {} {
        variable GL_NUM_COMPRESSED_TEXTURE_FORMATSValue
        variable GL_NUM_COMPRESSED_TEXTURE_FORMATSSet
        if {!$GL_NUM_COMPRESSED_TEXTURE_FORMATSSet} {
            set GL_NUM_COMPRESSED_TEXTURE_FORMATSSet 1
            set GL_NUM_COMPRESSED_TEXTURE_FORMATSValue 34466
        }
        return $GL_NUM_COMPRESSED_TEXTURE_FORMATSValue
    }
    proc staticSet_GL_NUM_COMPRESSED_TEXTURE_FORMATS {value} {
        variable GL_NUM_COMPRESSED_TEXTURE_FORMATSValue
        variable GL_NUM_COMPRESSED_TEXTURE_FORMATSSet
        set GL_NUM_COMPRESSED_TEXTURE_FORMATSSet 1
        set GL_NUM_COMPRESSED_TEXTURE_FORMATSValue $value
    }
    variable GL_ONEValue {}
    variable GL_ONESet 0
    proc staticGet_GL_ONE {} {
        variable GL_ONEValue
        variable GL_ONESet
        if {!$GL_ONESet} {
            set GL_ONESet 1
            set GL_ONEValue 1
        }
        return $GL_ONEValue
    }
    proc staticSet_GL_ONE {value} {
        variable GL_ONEValue
        variable GL_ONESet
        set GL_ONESet 1
        set GL_ONEValue $value
    }
    variable GL_ONE_MINUS_DST_ALPHAValue {}
    variable GL_ONE_MINUS_DST_ALPHASet 0
    proc staticGet_GL_ONE_MINUS_DST_ALPHA {} {
        variable GL_ONE_MINUS_DST_ALPHAValue
        variable GL_ONE_MINUS_DST_ALPHASet
        if {!$GL_ONE_MINUS_DST_ALPHASet} {
            set GL_ONE_MINUS_DST_ALPHASet 1
            set GL_ONE_MINUS_DST_ALPHAValue 773
        }
        return $GL_ONE_MINUS_DST_ALPHAValue
    }
    proc staticSet_GL_ONE_MINUS_DST_ALPHA {value} {
        variable GL_ONE_MINUS_DST_ALPHAValue
        variable GL_ONE_MINUS_DST_ALPHASet
        set GL_ONE_MINUS_DST_ALPHASet 1
        set GL_ONE_MINUS_DST_ALPHAValue $value
    }
    variable GL_ONE_MINUS_DST_COLORValue {}
    variable GL_ONE_MINUS_DST_COLORSet 0
    proc staticGet_GL_ONE_MINUS_DST_COLOR {} {
        variable GL_ONE_MINUS_DST_COLORValue
        variable GL_ONE_MINUS_DST_COLORSet
        if {!$GL_ONE_MINUS_DST_COLORSet} {
            set GL_ONE_MINUS_DST_COLORSet 1
            set GL_ONE_MINUS_DST_COLORValue 775
        }
        return $GL_ONE_MINUS_DST_COLORValue
    }
    proc staticSet_GL_ONE_MINUS_DST_COLOR {value} {
        variable GL_ONE_MINUS_DST_COLORValue
        variable GL_ONE_MINUS_DST_COLORSet
        set GL_ONE_MINUS_DST_COLORSet 1
        set GL_ONE_MINUS_DST_COLORValue $value
    }
    variable GL_ONE_MINUS_SRC_ALPHAValue {}
    variable GL_ONE_MINUS_SRC_ALPHASet 0
    proc staticGet_GL_ONE_MINUS_SRC_ALPHA {} {
        variable GL_ONE_MINUS_SRC_ALPHAValue
        variable GL_ONE_MINUS_SRC_ALPHASet
        if {!$GL_ONE_MINUS_SRC_ALPHASet} {
            set GL_ONE_MINUS_SRC_ALPHASet 1
            set GL_ONE_MINUS_SRC_ALPHAValue 771
        }
        return $GL_ONE_MINUS_SRC_ALPHAValue
    }
    proc staticSet_GL_ONE_MINUS_SRC_ALPHA {value} {
        variable GL_ONE_MINUS_SRC_ALPHAValue
        variable GL_ONE_MINUS_SRC_ALPHASet
        set GL_ONE_MINUS_SRC_ALPHASet 1
        set GL_ONE_MINUS_SRC_ALPHAValue $value
    }
    variable GL_ONE_MINUS_SRC_COLORValue {}
    variable GL_ONE_MINUS_SRC_COLORSet 0
    proc staticGet_GL_ONE_MINUS_SRC_COLOR {} {
        variable GL_ONE_MINUS_SRC_COLORValue
        variable GL_ONE_MINUS_SRC_COLORSet
        if {!$GL_ONE_MINUS_SRC_COLORSet} {
            set GL_ONE_MINUS_SRC_COLORSet 1
            set GL_ONE_MINUS_SRC_COLORValue 769
        }
        return $GL_ONE_MINUS_SRC_COLORValue
    }
    proc staticSet_GL_ONE_MINUS_SRC_COLOR {value} {
        variable GL_ONE_MINUS_SRC_COLORValue
        variable GL_ONE_MINUS_SRC_COLORSet
        set GL_ONE_MINUS_SRC_COLORSet 1
        set GL_ONE_MINUS_SRC_COLORValue $value
    }
    variable GL_ORValue {}
    variable GL_ORSet 0
    proc staticGet_GL_OR {} {
        variable GL_ORValue
        variable GL_ORSet
        if {!$GL_ORSet} {
            set GL_ORSet 1
            set GL_ORValue 5383
        }
        return $GL_ORValue
    }
    proc staticSet_GL_OR {value} {
        variable GL_ORValue
        variable GL_ORSet
        set GL_ORSet 1
        set GL_ORValue $value
    }
    variable GL_OR_INVERTEDValue {}
    variable GL_OR_INVERTEDSet 0
    proc staticGet_GL_OR_INVERTED {} {
        variable GL_OR_INVERTEDValue
        variable GL_OR_INVERTEDSet
        if {!$GL_OR_INVERTEDSet} {
            set GL_OR_INVERTEDSet 1
            set GL_OR_INVERTEDValue 5389
        }
        return $GL_OR_INVERTEDValue
    }
    proc staticSet_GL_OR_INVERTED {value} {
        variable GL_OR_INVERTEDValue
        variable GL_OR_INVERTEDSet
        set GL_OR_INVERTEDSet 1
        set GL_OR_INVERTEDValue $value
    }
    variable GL_OR_REVERSEValue {}
    variable GL_OR_REVERSESet 0
    proc staticGet_GL_OR_REVERSE {} {
        variable GL_OR_REVERSEValue
        variable GL_OR_REVERSESet
        if {!$GL_OR_REVERSESet} {
            set GL_OR_REVERSESet 1
            set GL_OR_REVERSEValue 5387
        }
        return $GL_OR_REVERSEValue
    }
    proc staticSet_GL_OR_REVERSE {value} {
        variable GL_OR_REVERSEValue
        variable GL_OR_REVERSESet
        set GL_OR_REVERSESet 1
        set GL_OR_REVERSEValue $value
    }
    variable GL_OUT_OF_MEMORYValue {}
    variable GL_OUT_OF_MEMORYSet 0
    proc staticGet_GL_OUT_OF_MEMORY {} {
        variable GL_OUT_OF_MEMORYValue
        variable GL_OUT_OF_MEMORYSet
        if {!$GL_OUT_OF_MEMORYSet} {
            set GL_OUT_OF_MEMORYSet 1
            set GL_OUT_OF_MEMORYValue 1285
        }
        return $GL_OUT_OF_MEMORYValue
    }
    proc staticSet_GL_OUT_OF_MEMORY {value} {
        variable GL_OUT_OF_MEMORYValue
        variable GL_OUT_OF_MEMORYSet
        set GL_OUT_OF_MEMORYSet 1
        set GL_OUT_OF_MEMORYValue $value
    }
    variable GL_PACK_ALIGNMENTValue {}
    variable GL_PACK_ALIGNMENTSet 0
    proc staticGet_GL_PACK_ALIGNMENT {} {
        variable GL_PACK_ALIGNMENTValue
        variable GL_PACK_ALIGNMENTSet
        if {!$GL_PACK_ALIGNMENTSet} {
            set GL_PACK_ALIGNMENTSet 1
            set GL_PACK_ALIGNMENTValue 3333
        }
        return $GL_PACK_ALIGNMENTValue
    }
    proc staticSet_GL_PACK_ALIGNMENT {value} {
        variable GL_PACK_ALIGNMENTValue
        variable GL_PACK_ALIGNMENTSet
        set GL_PACK_ALIGNMENTSet 1
        set GL_PACK_ALIGNMENTValue $value
    }
    variable GL_PALETTE4_R5_G6_B5_OESValue {}
    variable GL_PALETTE4_R5_G6_B5_OESSet 0
    proc staticGet_GL_PALETTE4_R5_G6_B5_OES {} {
        variable GL_PALETTE4_R5_G6_B5_OESValue
        variable GL_PALETTE4_R5_G6_B5_OESSet
        if {!$GL_PALETTE4_R5_G6_B5_OESSet} {
            set GL_PALETTE4_R5_G6_B5_OESSet 1
            set GL_PALETTE4_R5_G6_B5_OESValue 35730
        }
        return $GL_PALETTE4_R5_G6_B5_OESValue
    }
    proc staticSet_GL_PALETTE4_R5_G6_B5_OES {value} {
        variable GL_PALETTE4_R5_G6_B5_OESValue
        variable GL_PALETTE4_R5_G6_B5_OESSet
        set GL_PALETTE4_R5_G6_B5_OESSet 1
        set GL_PALETTE4_R5_G6_B5_OESValue $value
    }
    variable GL_PALETTE4_RGB5_A1_OESValue {}
    variable GL_PALETTE4_RGB5_A1_OESSet 0
    proc staticGet_GL_PALETTE4_RGB5_A1_OES {} {
        variable GL_PALETTE4_RGB5_A1_OESValue
        variable GL_PALETTE4_RGB5_A1_OESSet
        if {!$GL_PALETTE4_RGB5_A1_OESSet} {
            set GL_PALETTE4_RGB5_A1_OESSet 1
            set GL_PALETTE4_RGB5_A1_OESValue 35732
        }
        return $GL_PALETTE4_RGB5_A1_OESValue
    }
    proc staticSet_GL_PALETTE4_RGB5_A1_OES {value} {
        variable GL_PALETTE4_RGB5_A1_OESValue
        variable GL_PALETTE4_RGB5_A1_OESSet
        set GL_PALETTE4_RGB5_A1_OESSet 1
        set GL_PALETTE4_RGB5_A1_OESValue $value
    }
    variable GL_PALETTE4_RGB8_OESValue {}
    variable GL_PALETTE4_RGB8_OESSet 0
    proc staticGet_GL_PALETTE4_RGB8_OES {} {
        variable GL_PALETTE4_RGB8_OESValue
        variable GL_PALETTE4_RGB8_OESSet
        if {!$GL_PALETTE4_RGB8_OESSet} {
            set GL_PALETTE4_RGB8_OESSet 1
            set GL_PALETTE4_RGB8_OESValue 35728
        }
        return $GL_PALETTE4_RGB8_OESValue
    }
    proc staticSet_GL_PALETTE4_RGB8_OES {value} {
        variable GL_PALETTE4_RGB8_OESValue
        variable GL_PALETTE4_RGB8_OESSet
        set GL_PALETTE4_RGB8_OESSet 1
        set GL_PALETTE4_RGB8_OESValue $value
    }
    variable GL_PALETTE4_RGBA4_OESValue {}
    variable GL_PALETTE4_RGBA4_OESSet 0
    proc staticGet_GL_PALETTE4_RGBA4_OES {} {
        variable GL_PALETTE4_RGBA4_OESValue
        variable GL_PALETTE4_RGBA4_OESSet
        if {!$GL_PALETTE4_RGBA4_OESSet} {
            set GL_PALETTE4_RGBA4_OESSet 1
            set GL_PALETTE4_RGBA4_OESValue 35731
        }
        return $GL_PALETTE4_RGBA4_OESValue
    }
    proc staticSet_GL_PALETTE4_RGBA4_OES {value} {
        variable GL_PALETTE4_RGBA4_OESValue
        variable GL_PALETTE4_RGBA4_OESSet
        set GL_PALETTE4_RGBA4_OESSet 1
        set GL_PALETTE4_RGBA4_OESValue $value
    }
    variable GL_PALETTE4_RGBA8_OESValue {}
    variable GL_PALETTE4_RGBA8_OESSet 0
    proc staticGet_GL_PALETTE4_RGBA8_OES {} {
        variable GL_PALETTE4_RGBA8_OESValue
        variable GL_PALETTE4_RGBA8_OESSet
        if {!$GL_PALETTE4_RGBA8_OESSet} {
            set GL_PALETTE4_RGBA8_OESSet 1
            set GL_PALETTE4_RGBA8_OESValue 35729
        }
        return $GL_PALETTE4_RGBA8_OESValue
    }
    proc staticSet_GL_PALETTE4_RGBA8_OES {value} {
        variable GL_PALETTE4_RGBA8_OESValue
        variable GL_PALETTE4_RGBA8_OESSet
        set GL_PALETTE4_RGBA8_OESSet 1
        set GL_PALETTE4_RGBA8_OESValue $value
    }
    variable GL_PALETTE8_R5_G6_B5_OESValue {}
    variable GL_PALETTE8_R5_G6_B5_OESSet 0
    proc staticGet_GL_PALETTE8_R5_G6_B5_OES {} {
        variable GL_PALETTE8_R5_G6_B5_OESValue
        variable GL_PALETTE8_R5_G6_B5_OESSet
        if {!$GL_PALETTE8_R5_G6_B5_OESSet} {
            set GL_PALETTE8_R5_G6_B5_OESSet 1
            set GL_PALETTE8_R5_G6_B5_OESValue 35735
        }
        return $GL_PALETTE8_R5_G6_B5_OESValue
    }
    proc staticSet_GL_PALETTE8_R5_G6_B5_OES {value} {
        variable GL_PALETTE8_R5_G6_B5_OESValue
        variable GL_PALETTE8_R5_G6_B5_OESSet
        set GL_PALETTE8_R5_G6_B5_OESSet 1
        set GL_PALETTE8_R5_G6_B5_OESValue $value
    }
    variable GL_PALETTE8_RGB5_A1_OESValue {}
    variable GL_PALETTE8_RGB5_A1_OESSet 0
    proc staticGet_GL_PALETTE8_RGB5_A1_OES {} {
        variable GL_PALETTE8_RGB5_A1_OESValue
        variable GL_PALETTE8_RGB5_A1_OESSet
        if {!$GL_PALETTE8_RGB5_A1_OESSet} {
            set GL_PALETTE8_RGB5_A1_OESSet 1
            set GL_PALETTE8_RGB5_A1_OESValue 35737
        }
        return $GL_PALETTE8_RGB5_A1_OESValue
    }
    proc staticSet_GL_PALETTE8_RGB5_A1_OES {value} {
        variable GL_PALETTE8_RGB5_A1_OESValue
        variable GL_PALETTE8_RGB5_A1_OESSet
        set GL_PALETTE8_RGB5_A1_OESSet 1
        set GL_PALETTE8_RGB5_A1_OESValue $value
    }
    variable GL_PALETTE8_RGB8_OESValue {}
    variable GL_PALETTE8_RGB8_OESSet 0
    proc staticGet_GL_PALETTE8_RGB8_OES {} {
        variable GL_PALETTE8_RGB8_OESValue
        variable GL_PALETTE8_RGB8_OESSet
        if {!$GL_PALETTE8_RGB8_OESSet} {
            set GL_PALETTE8_RGB8_OESSet 1
            set GL_PALETTE8_RGB8_OESValue 35733
        }
        return $GL_PALETTE8_RGB8_OESValue
    }
    proc staticSet_GL_PALETTE8_RGB8_OES {value} {
        variable GL_PALETTE8_RGB8_OESValue
        variable GL_PALETTE8_RGB8_OESSet
        set GL_PALETTE8_RGB8_OESSet 1
        set GL_PALETTE8_RGB8_OESValue $value
    }
    variable GL_PALETTE8_RGBA4_OESValue {}
    variable GL_PALETTE8_RGBA4_OESSet 0
    proc staticGet_GL_PALETTE8_RGBA4_OES {} {
        variable GL_PALETTE8_RGBA4_OESValue
        variable GL_PALETTE8_RGBA4_OESSet
        if {!$GL_PALETTE8_RGBA4_OESSet} {
            set GL_PALETTE8_RGBA4_OESSet 1
            set GL_PALETTE8_RGBA4_OESValue 35736
        }
        return $GL_PALETTE8_RGBA4_OESValue
    }
    proc staticSet_GL_PALETTE8_RGBA4_OES {value} {
        variable GL_PALETTE8_RGBA4_OESValue
        variable GL_PALETTE8_RGBA4_OESSet
        set GL_PALETTE8_RGBA4_OESSet 1
        set GL_PALETTE8_RGBA4_OESValue $value
    }
    variable GL_PALETTE8_RGBA8_OESValue {}
    variable GL_PALETTE8_RGBA8_OESSet 0
    proc staticGet_GL_PALETTE8_RGBA8_OES {} {
        variable GL_PALETTE8_RGBA8_OESValue
        variable GL_PALETTE8_RGBA8_OESSet
        if {!$GL_PALETTE8_RGBA8_OESSet} {
            set GL_PALETTE8_RGBA8_OESSet 1
            set GL_PALETTE8_RGBA8_OESValue 35734
        }
        return $GL_PALETTE8_RGBA8_OESValue
    }
    proc staticSet_GL_PALETTE8_RGBA8_OES {value} {
        variable GL_PALETTE8_RGBA8_OESValue
        variable GL_PALETTE8_RGBA8_OESSet
        set GL_PALETTE8_RGBA8_OESSet 1
        set GL_PALETTE8_RGBA8_OESValue $value
    }
    variable GL_PERSPECTIVE_CORRECTION_HINTValue {}
    variable GL_PERSPECTIVE_CORRECTION_HINTSet 0
    proc staticGet_GL_PERSPECTIVE_CORRECTION_HINT {} {
        variable GL_PERSPECTIVE_CORRECTION_HINTValue
        variable GL_PERSPECTIVE_CORRECTION_HINTSet
        if {!$GL_PERSPECTIVE_CORRECTION_HINTSet} {
            set GL_PERSPECTIVE_CORRECTION_HINTSet 1
            set GL_PERSPECTIVE_CORRECTION_HINTValue 3152
        }
        return $GL_PERSPECTIVE_CORRECTION_HINTValue
    }
    proc staticSet_GL_PERSPECTIVE_CORRECTION_HINT {value} {
        variable GL_PERSPECTIVE_CORRECTION_HINTValue
        variable GL_PERSPECTIVE_CORRECTION_HINTSet
        set GL_PERSPECTIVE_CORRECTION_HINTSet 1
        set GL_PERSPECTIVE_CORRECTION_HINTValue $value
    }
    variable GL_POINT_SMOOTHValue {}
    variable GL_POINT_SMOOTHSet 0
    proc staticGet_GL_POINT_SMOOTH {} {
        variable GL_POINT_SMOOTHValue
        variable GL_POINT_SMOOTHSet
        if {!$GL_POINT_SMOOTHSet} {
            set GL_POINT_SMOOTHSet 1
            set GL_POINT_SMOOTHValue 2832
        }
        return $GL_POINT_SMOOTHValue
    }
    proc staticSet_GL_POINT_SMOOTH {value} {
        variable GL_POINT_SMOOTHValue
        variable GL_POINT_SMOOTHSet
        set GL_POINT_SMOOTHSet 1
        set GL_POINT_SMOOTHValue $value
    }
    variable GL_POINT_SMOOTH_HINTValue {}
    variable GL_POINT_SMOOTH_HINTSet 0
    proc staticGet_GL_POINT_SMOOTH_HINT {} {
        variable GL_POINT_SMOOTH_HINTValue
        variable GL_POINT_SMOOTH_HINTSet
        if {!$GL_POINT_SMOOTH_HINTSet} {
            set GL_POINT_SMOOTH_HINTSet 1
            set GL_POINT_SMOOTH_HINTValue 3153
        }
        return $GL_POINT_SMOOTH_HINTValue
    }
    proc staticSet_GL_POINT_SMOOTH_HINT {value} {
        variable GL_POINT_SMOOTH_HINTValue
        variable GL_POINT_SMOOTH_HINTSet
        set GL_POINT_SMOOTH_HINTSet 1
        set GL_POINT_SMOOTH_HINTValue $value
    }
    variable GL_POINTSValue {}
    variable GL_POINTSSet 0
    proc staticGet_GL_POINTS {} {
        variable GL_POINTSValue
        variable GL_POINTSSet
        if {!$GL_POINTSSet} {
            set GL_POINTSSet 1
            set GL_POINTSValue 0
        }
        return $GL_POINTSValue
    }
    proc staticSet_GL_POINTS {value} {
        variable GL_POINTSValue
        variable GL_POINTSSet
        set GL_POINTSSet 1
        set GL_POINTSValue $value
    }
    variable GL_POINT_FADE_THRESHOLD_SIZEValue {}
    variable GL_POINT_FADE_THRESHOLD_SIZESet 0
    proc staticGet_GL_POINT_FADE_THRESHOLD_SIZE {} {
        variable GL_POINT_FADE_THRESHOLD_SIZEValue
        variable GL_POINT_FADE_THRESHOLD_SIZESet
        if {!$GL_POINT_FADE_THRESHOLD_SIZESet} {
            set GL_POINT_FADE_THRESHOLD_SIZESet 1
            set GL_POINT_FADE_THRESHOLD_SIZEValue 33064
        }
        return $GL_POINT_FADE_THRESHOLD_SIZEValue
    }
    proc staticSet_GL_POINT_FADE_THRESHOLD_SIZE {value} {
        variable GL_POINT_FADE_THRESHOLD_SIZEValue
        variable GL_POINT_FADE_THRESHOLD_SIZESet
        set GL_POINT_FADE_THRESHOLD_SIZESet 1
        set GL_POINT_FADE_THRESHOLD_SIZEValue $value
    }
    variable GL_POINT_SIZEValue {}
    variable GL_POINT_SIZESet 0
    proc staticGet_GL_POINT_SIZE {} {
        variable GL_POINT_SIZEValue
        variable GL_POINT_SIZESet
        if {!$GL_POINT_SIZESet} {
            set GL_POINT_SIZESet 1
            set GL_POINT_SIZEValue 2833
        }
        return $GL_POINT_SIZEValue
    }
    proc staticSet_GL_POINT_SIZE {value} {
        variable GL_POINT_SIZEValue
        variable GL_POINT_SIZESet
        set GL_POINT_SIZESet 1
        set GL_POINT_SIZEValue $value
    }
    variable GL_POLYGON_OFFSET_FILLValue {}
    variable GL_POLYGON_OFFSET_FILLSet 0
    proc staticGet_GL_POLYGON_OFFSET_FILL {} {
        variable GL_POLYGON_OFFSET_FILLValue
        variable GL_POLYGON_OFFSET_FILLSet
        if {!$GL_POLYGON_OFFSET_FILLSet} {
            set GL_POLYGON_OFFSET_FILLSet 1
            set GL_POLYGON_OFFSET_FILLValue 32823
        }
        return $GL_POLYGON_OFFSET_FILLValue
    }
    proc staticSet_GL_POLYGON_OFFSET_FILL {value} {
        variable GL_POLYGON_OFFSET_FILLValue
        variable GL_POLYGON_OFFSET_FILLSet
        set GL_POLYGON_OFFSET_FILLSet 1
        set GL_POLYGON_OFFSET_FILLValue $value
    }
    variable GL_POLYGON_SMOOTH_HINTValue {}
    variable GL_POLYGON_SMOOTH_HINTSet 0
    proc staticGet_GL_POLYGON_SMOOTH_HINT {} {
        variable GL_POLYGON_SMOOTH_HINTValue
        variable GL_POLYGON_SMOOTH_HINTSet
        if {!$GL_POLYGON_SMOOTH_HINTSet} {
            set GL_POLYGON_SMOOTH_HINTSet 1
            set GL_POLYGON_SMOOTH_HINTValue 3155
        }
        return $GL_POLYGON_SMOOTH_HINTValue
    }
    proc staticSet_GL_POLYGON_SMOOTH_HINT {value} {
        variable GL_POLYGON_SMOOTH_HINTValue
        variable GL_POLYGON_SMOOTH_HINTSet
        set GL_POLYGON_SMOOTH_HINTSet 1
        set GL_POLYGON_SMOOTH_HINTValue $value
    }
    variable GL_POSITIONValue {}
    variable GL_POSITIONSet 0
    proc staticGet_GL_POSITION {} {
        variable GL_POSITIONValue
        variable GL_POSITIONSet
        if {!$GL_POSITIONSet} {
            set GL_POSITIONSet 1
            set GL_POSITIONValue 4611
        }
        return $GL_POSITIONValue
    }
    proc staticSet_GL_POSITION {value} {
        variable GL_POSITIONValue
        variable GL_POSITIONSet
        set GL_POSITIONSet 1
        set GL_POSITIONValue $value
    }
    variable GL_PROJECTIONValue {}
    variable GL_PROJECTIONSet 0
    proc staticGet_GL_PROJECTION {} {
        variable GL_PROJECTIONValue
        variable GL_PROJECTIONSet
        if {!$GL_PROJECTIONSet} {
            set GL_PROJECTIONSet 1
            set GL_PROJECTIONValue 5889
        }
        return $GL_PROJECTIONValue
    }
    proc staticSet_GL_PROJECTION {value} {
        variable GL_PROJECTIONValue
        variable GL_PROJECTIONSet
        set GL_PROJECTIONSet 1
        set GL_PROJECTIONValue $value
    }
    variable GL_QUADRATIC_ATTENUATIONValue {}
    variable GL_QUADRATIC_ATTENUATIONSet 0
    proc staticGet_GL_QUADRATIC_ATTENUATION {} {
        variable GL_QUADRATIC_ATTENUATIONValue
        variable GL_QUADRATIC_ATTENUATIONSet
        if {!$GL_QUADRATIC_ATTENUATIONSet} {
            set GL_QUADRATIC_ATTENUATIONSet 1
            set GL_QUADRATIC_ATTENUATIONValue 4617
        }
        return $GL_QUADRATIC_ATTENUATIONValue
    }
    proc staticSet_GL_QUADRATIC_ATTENUATION {value} {
        variable GL_QUADRATIC_ATTENUATIONValue
        variable GL_QUADRATIC_ATTENUATIONSet
        set GL_QUADRATIC_ATTENUATIONSet 1
        set GL_QUADRATIC_ATTENUATIONValue $value
    }
    variable GL_RED_BITSValue {}
    variable GL_RED_BITSSet 0
    proc staticGet_GL_RED_BITS {} {
        variable GL_RED_BITSValue
        variable GL_RED_BITSSet
        if {!$GL_RED_BITSSet} {
            set GL_RED_BITSSet 1
            set GL_RED_BITSValue 3410
        }
        return $GL_RED_BITSValue
    }
    proc staticSet_GL_RED_BITS {value} {
        variable GL_RED_BITSValue
        variable GL_RED_BITSSet
        set GL_RED_BITSSet 1
        set GL_RED_BITSValue $value
    }
    variable GL_RENDERERValue {}
    variable GL_RENDERERSet 0
    proc staticGet_GL_RENDERER {} {
        variable GL_RENDERERValue
        variable GL_RENDERERSet
        if {!$GL_RENDERERSet} {
            set GL_RENDERERSet 1
            set GL_RENDERERValue 7937
        }
        return $GL_RENDERERValue
    }
    proc staticSet_GL_RENDERER {value} {
        variable GL_RENDERERValue
        variable GL_RENDERERSet
        set GL_RENDERERSet 1
        set GL_RENDERERValue $value
    }
    variable GL_REPEATValue {}
    variable GL_REPEATSet 0
    proc staticGet_GL_REPEAT {} {
        variable GL_REPEATValue
        variable GL_REPEATSet
        if {!$GL_REPEATSet} {
            set GL_REPEATSet 1
            set GL_REPEATValue 10497
        }
        return $GL_REPEATValue
    }
    proc staticSet_GL_REPEAT {value} {
        variable GL_REPEATValue
        variable GL_REPEATSet
        set GL_REPEATSet 1
        set GL_REPEATValue $value
    }
    variable GL_REPLACEValue {}
    variable GL_REPLACESet 0
    proc staticGet_GL_REPLACE {} {
        variable GL_REPLACEValue
        variable GL_REPLACESet
        if {!$GL_REPLACESet} {
            set GL_REPLACESet 1
            set GL_REPLACEValue 7681
        }
        return $GL_REPLACEValue
    }
    proc staticSet_GL_REPLACE {value} {
        variable GL_REPLACEValue
        variable GL_REPLACESet
        set GL_REPLACESet 1
        set GL_REPLACEValue $value
    }
    variable GL_RESCALE_NORMALValue {}
    variable GL_RESCALE_NORMALSet 0
    proc staticGet_GL_RESCALE_NORMAL {} {
        variable GL_RESCALE_NORMALValue
        variable GL_RESCALE_NORMALSet
        if {!$GL_RESCALE_NORMALSet} {
            set GL_RESCALE_NORMALSet 1
            set GL_RESCALE_NORMALValue 32826
        }
        return $GL_RESCALE_NORMALValue
    }
    proc staticSet_GL_RESCALE_NORMAL {value} {
        variable GL_RESCALE_NORMALValue
        variable GL_RESCALE_NORMALSet
        set GL_RESCALE_NORMALSet 1
        set GL_RESCALE_NORMALValue $value
    }
    variable GL_RGBValue {}
    variable GL_RGBSet 0
    proc staticGet_GL_RGB {} {
        variable GL_RGBValue
        variable GL_RGBSet
        if {!$GL_RGBSet} {
            set GL_RGBSet 1
            set GL_RGBValue 6407
        }
        return $GL_RGBValue
    }
    proc staticSet_GL_RGB {value} {
        variable GL_RGBValue
        variable GL_RGBSet
        set GL_RGBSet 1
        set GL_RGBValue $value
    }
    variable GL_RGBAValue {}
    variable GL_RGBASet 0
    proc staticGet_GL_RGBA {} {
        variable GL_RGBAValue
        variable GL_RGBASet
        if {!$GL_RGBASet} {
            set GL_RGBASet 1
            set GL_RGBAValue 6408
        }
        return $GL_RGBAValue
    }
    proc staticSet_GL_RGBA {value} {
        variable GL_RGBAValue
        variable GL_RGBASet
        set GL_RGBASet 1
        set GL_RGBAValue $value
    }
    variable GL_SAMPLE_ALPHA_TO_COVERAGEValue {}
    variable GL_SAMPLE_ALPHA_TO_COVERAGESet 0
    proc staticGet_GL_SAMPLE_ALPHA_TO_COVERAGE {} {
        variable GL_SAMPLE_ALPHA_TO_COVERAGEValue
        variable GL_SAMPLE_ALPHA_TO_COVERAGESet
        if {!$GL_SAMPLE_ALPHA_TO_COVERAGESet} {
            set GL_SAMPLE_ALPHA_TO_COVERAGESet 1
            set GL_SAMPLE_ALPHA_TO_COVERAGEValue 32926
        }
        return $GL_SAMPLE_ALPHA_TO_COVERAGEValue
    }
    proc staticSet_GL_SAMPLE_ALPHA_TO_COVERAGE {value} {
        variable GL_SAMPLE_ALPHA_TO_COVERAGEValue
        variable GL_SAMPLE_ALPHA_TO_COVERAGESet
        set GL_SAMPLE_ALPHA_TO_COVERAGESet 1
        set GL_SAMPLE_ALPHA_TO_COVERAGEValue $value
    }
    variable GL_SAMPLE_ALPHA_TO_ONEValue {}
    variable GL_SAMPLE_ALPHA_TO_ONESet 0
    proc staticGet_GL_SAMPLE_ALPHA_TO_ONE {} {
        variable GL_SAMPLE_ALPHA_TO_ONEValue
        variable GL_SAMPLE_ALPHA_TO_ONESet
        if {!$GL_SAMPLE_ALPHA_TO_ONESet} {
            set GL_SAMPLE_ALPHA_TO_ONESet 1
            set GL_SAMPLE_ALPHA_TO_ONEValue 32927
        }
        return $GL_SAMPLE_ALPHA_TO_ONEValue
    }
    proc staticSet_GL_SAMPLE_ALPHA_TO_ONE {value} {
        variable GL_SAMPLE_ALPHA_TO_ONEValue
        variable GL_SAMPLE_ALPHA_TO_ONESet
        set GL_SAMPLE_ALPHA_TO_ONESet 1
        set GL_SAMPLE_ALPHA_TO_ONEValue $value
    }
    variable GL_SAMPLE_COVERAGEValue {}
    variable GL_SAMPLE_COVERAGESet 0
    proc staticGet_GL_SAMPLE_COVERAGE {} {
        variable GL_SAMPLE_COVERAGEValue
        variable GL_SAMPLE_COVERAGESet
        if {!$GL_SAMPLE_COVERAGESet} {
            set GL_SAMPLE_COVERAGESet 1
            set GL_SAMPLE_COVERAGEValue 32928
        }
        return $GL_SAMPLE_COVERAGEValue
    }
    proc staticSet_GL_SAMPLE_COVERAGE {value} {
        variable GL_SAMPLE_COVERAGEValue
        variable GL_SAMPLE_COVERAGESet
        set GL_SAMPLE_COVERAGESet 1
        set GL_SAMPLE_COVERAGEValue $value
    }
    variable GL_SCISSOR_TESTValue {}
    variable GL_SCISSOR_TESTSet 0
    proc staticGet_GL_SCISSOR_TEST {} {
        variable GL_SCISSOR_TESTValue
        variable GL_SCISSOR_TESTSet
        if {!$GL_SCISSOR_TESTSet} {
            set GL_SCISSOR_TESTSet 1
            set GL_SCISSOR_TESTValue 3089
        }
        return $GL_SCISSOR_TESTValue
    }
    proc staticSet_GL_SCISSOR_TEST {value} {
        variable GL_SCISSOR_TESTValue
        variable GL_SCISSOR_TESTSet
        set GL_SCISSOR_TESTSet 1
        set GL_SCISSOR_TESTValue $value
    }
    variable GL_SETValue {}
    variable GL_SETSet 0
    proc staticGet_GL_SET {} {
        variable GL_SETValue
        variable GL_SETSet
        if {!$GL_SETSet} {
            set GL_SETSet 1
            set GL_SETValue 5391
        }
        return $GL_SETValue
    }
    proc staticSet_GL_SET {value} {
        variable GL_SETValue
        variable GL_SETSet
        set GL_SETSet 1
        set GL_SETValue $value
    }
    variable GL_SHININESSValue {}
    variable GL_SHININESSSet 0
    proc staticGet_GL_SHININESS {} {
        variable GL_SHININESSValue
        variable GL_SHININESSSet
        if {!$GL_SHININESSSet} {
            set GL_SHININESSSet 1
            set GL_SHININESSValue 5633
        }
        return $GL_SHININESSValue
    }
    proc staticSet_GL_SHININESS {value} {
        variable GL_SHININESSValue
        variable GL_SHININESSSet
        set GL_SHININESSSet 1
        set GL_SHININESSValue $value
    }
    variable GL_SHORTValue {}
    variable GL_SHORTSet 0
    proc staticGet_GL_SHORT {} {
        variable GL_SHORTValue
        variable GL_SHORTSet
        if {!$GL_SHORTSet} {
            set GL_SHORTSet 1
            set GL_SHORTValue 5122
        }
        return $GL_SHORTValue
    }
    proc staticSet_GL_SHORT {value} {
        variable GL_SHORTValue
        variable GL_SHORTSet
        set GL_SHORTSet 1
        set GL_SHORTValue $value
    }
    variable GL_SMOOTHValue {}
    variable GL_SMOOTHSet 0
    proc staticGet_GL_SMOOTH {} {
        variable GL_SMOOTHValue
        variable GL_SMOOTHSet
        if {!$GL_SMOOTHSet} {
            set GL_SMOOTHSet 1
            set GL_SMOOTHValue 7425
        }
        return $GL_SMOOTHValue
    }
    proc staticSet_GL_SMOOTH {value} {
        variable GL_SMOOTHValue
        variable GL_SMOOTHSet
        set GL_SMOOTHSet 1
        set GL_SMOOTHValue $value
    }
    variable GL_SMOOTH_LINE_WIDTH_RANGEValue {}
    variable GL_SMOOTH_LINE_WIDTH_RANGESet 0
    proc staticGet_GL_SMOOTH_LINE_WIDTH_RANGE {} {
        variable GL_SMOOTH_LINE_WIDTH_RANGEValue
        variable GL_SMOOTH_LINE_WIDTH_RANGESet
        if {!$GL_SMOOTH_LINE_WIDTH_RANGESet} {
            set GL_SMOOTH_LINE_WIDTH_RANGESet 1
            set GL_SMOOTH_LINE_WIDTH_RANGEValue 2850
        }
        return $GL_SMOOTH_LINE_WIDTH_RANGEValue
    }
    proc staticSet_GL_SMOOTH_LINE_WIDTH_RANGE {value} {
        variable GL_SMOOTH_LINE_WIDTH_RANGEValue
        variable GL_SMOOTH_LINE_WIDTH_RANGESet
        set GL_SMOOTH_LINE_WIDTH_RANGESet 1
        set GL_SMOOTH_LINE_WIDTH_RANGEValue $value
    }
    variable GL_SMOOTH_POINT_SIZE_RANGEValue {}
    variable GL_SMOOTH_POINT_SIZE_RANGESet 0
    proc staticGet_GL_SMOOTH_POINT_SIZE_RANGE {} {
        variable GL_SMOOTH_POINT_SIZE_RANGEValue
        variable GL_SMOOTH_POINT_SIZE_RANGESet
        if {!$GL_SMOOTH_POINT_SIZE_RANGESet} {
            set GL_SMOOTH_POINT_SIZE_RANGESet 1
            set GL_SMOOTH_POINT_SIZE_RANGEValue 2834
        }
        return $GL_SMOOTH_POINT_SIZE_RANGEValue
    }
    proc staticSet_GL_SMOOTH_POINT_SIZE_RANGE {value} {
        variable GL_SMOOTH_POINT_SIZE_RANGEValue
        variable GL_SMOOTH_POINT_SIZE_RANGESet
        set GL_SMOOTH_POINT_SIZE_RANGESet 1
        set GL_SMOOTH_POINT_SIZE_RANGEValue $value
    }
    variable GL_SPECULARValue {}
    variable GL_SPECULARSet 0
    proc staticGet_GL_SPECULAR {} {
        variable GL_SPECULARValue
        variable GL_SPECULARSet
        if {!$GL_SPECULARSet} {
            set GL_SPECULARSet 1
            set GL_SPECULARValue 4610
        }
        return $GL_SPECULARValue
    }
    proc staticSet_GL_SPECULAR {value} {
        variable GL_SPECULARValue
        variable GL_SPECULARSet
        set GL_SPECULARSet 1
        set GL_SPECULARValue $value
    }
    variable GL_SPOT_CUTOFFValue {}
    variable GL_SPOT_CUTOFFSet 0
    proc staticGet_GL_SPOT_CUTOFF {} {
        variable GL_SPOT_CUTOFFValue
        variable GL_SPOT_CUTOFFSet
        if {!$GL_SPOT_CUTOFFSet} {
            set GL_SPOT_CUTOFFSet 1
            set GL_SPOT_CUTOFFValue 4614
        }
        return $GL_SPOT_CUTOFFValue
    }
    proc staticSet_GL_SPOT_CUTOFF {value} {
        variable GL_SPOT_CUTOFFValue
        variable GL_SPOT_CUTOFFSet
        set GL_SPOT_CUTOFFSet 1
        set GL_SPOT_CUTOFFValue $value
    }
    variable GL_SPOT_DIRECTIONValue {}
    variable GL_SPOT_DIRECTIONSet 0
    proc staticGet_GL_SPOT_DIRECTION {} {
        variable GL_SPOT_DIRECTIONValue
        variable GL_SPOT_DIRECTIONSet
        if {!$GL_SPOT_DIRECTIONSet} {
            set GL_SPOT_DIRECTIONSet 1
            set GL_SPOT_DIRECTIONValue 4612
        }
        return $GL_SPOT_DIRECTIONValue
    }
    proc staticSet_GL_SPOT_DIRECTION {value} {
        variable GL_SPOT_DIRECTIONValue
        variable GL_SPOT_DIRECTIONSet
        set GL_SPOT_DIRECTIONSet 1
        set GL_SPOT_DIRECTIONValue $value
    }
    variable GL_SPOT_EXPONENTValue {}
    variable GL_SPOT_EXPONENTSet 0
    proc staticGet_GL_SPOT_EXPONENT {} {
        variable GL_SPOT_EXPONENTValue
        variable GL_SPOT_EXPONENTSet
        if {!$GL_SPOT_EXPONENTSet} {
            set GL_SPOT_EXPONENTSet 1
            set GL_SPOT_EXPONENTValue 4613
        }
        return $GL_SPOT_EXPONENTValue
    }
    proc staticSet_GL_SPOT_EXPONENT {value} {
        variable GL_SPOT_EXPONENTValue
        variable GL_SPOT_EXPONENTSet
        set GL_SPOT_EXPONENTSet 1
        set GL_SPOT_EXPONENTValue $value
    }
    variable GL_SRC_ALPHAValue {}
    variable GL_SRC_ALPHASet 0
    proc staticGet_GL_SRC_ALPHA {} {
        variable GL_SRC_ALPHAValue
        variable GL_SRC_ALPHASet
        if {!$GL_SRC_ALPHASet} {
            set GL_SRC_ALPHASet 1
            set GL_SRC_ALPHAValue 770
        }
        return $GL_SRC_ALPHAValue
    }
    proc staticSet_GL_SRC_ALPHA {value} {
        variable GL_SRC_ALPHAValue
        variable GL_SRC_ALPHASet
        set GL_SRC_ALPHASet 1
        set GL_SRC_ALPHAValue $value
    }
    variable GL_SRC_ALPHA_SATURATEValue {}
    variable GL_SRC_ALPHA_SATURATESet 0
    proc staticGet_GL_SRC_ALPHA_SATURATE {} {
        variable GL_SRC_ALPHA_SATURATEValue
        variable GL_SRC_ALPHA_SATURATESet
        if {!$GL_SRC_ALPHA_SATURATESet} {
            set GL_SRC_ALPHA_SATURATESet 1
            set GL_SRC_ALPHA_SATURATEValue 776
        }
        return $GL_SRC_ALPHA_SATURATEValue
    }
    proc staticSet_GL_SRC_ALPHA_SATURATE {value} {
        variable GL_SRC_ALPHA_SATURATEValue
        variable GL_SRC_ALPHA_SATURATESet
        set GL_SRC_ALPHA_SATURATESet 1
        set GL_SRC_ALPHA_SATURATEValue $value
    }
    variable GL_SRC_COLORValue {}
    variable GL_SRC_COLORSet 0
    proc staticGet_GL_SRC_COLOR {} {
        variable GL_SRC_COLORValue
        variable GL_SRC_COLORSet
        if {!$GL_SRC_COLORSet} {
            set GL_SRC_COLORSet 1
            set GL_SRC_COLORValue 768
        }
        return $GL_SRC_COLORValue
    }
    proc staticSet_GL_SRC_COLOR {value} {
        variable GL_SRC_COLORValue
        variable GL_SRC_COLORSet
        set GL_SRC_COLORSet 1
        set GL_SRC_COLORValue $value
    }
    variable GL_STACK_OVERFLOWValue {}
    variable GL_STACK_OVERFLOWSet 0
    proc staticGet_GL_STACK_OVERFLOW {} {
        variable GL_STACK_OVERFLOWValue
        variable GL_STACK_OVERFLOWSet
        if {!$GL_STACK_OVERFLOWSet} {
            set GL_STACK_OVERFLOWSet 1
            set GL_STACK_OVERFLOWValue 1283
        }
        return $GL_STACK_OVERFLOWValue
    }
    proc staticSet_GL_STACK_OVERFLOW {value} {
        variable GL_STACK_OVERFLOWValue
        variable GL_STACK_OVERFLOWSet
        set GL_STACK_OVERFLOWSet 1
        set GL_STACK_OVERFLOWValue $value
    }
    variable GL_STACK_UNDERFLOWValue {}
    variable GL_STACK_UNDERFLOWSet 0
    proc staticGet_GL_STACK_UNDERFLOW {} {
        variable GL_STACK_UNDERFLOWValue
        variable GL_STACK_UNDERFLOWSet
        if {!$GL_STACK_UNDERFLOWSet} {
            set GL_STACK_UNDERFLOWSet 1
            set GL_STACK_UNDERFLOWValue 1284
        }
        return $GL_STACK_UNDERFLOWValue
    }
    proc staticSet_GL_STACK_UNDERFLOW {value} {
        variable GL_STACK_UNDERFLOWValue
        variable GL_STACK_UNDERFLOWSet
        set GL_STACK_UNDERFLOWSet 1
        set GL_STACK_UNDERFLOWValue $value
    }
    variable GL_STENCIL_BITSValue {}
    variable GL_STENCIL_BITSSet 0
    proc staticGet_GL_STENCIL_BITS {} {
        variable GL_STENCIL_BITSValue
        variable GL_STENCIL_BITSSet
        if {!$GL_STENCIL_BITSSet} {
            set GL_STENCIL_BITSSet 1
            set GL_STENCIL_BITSValue 3415
        }
        return $GL_STENCIL_BITSValue
    }
    proc staticSet_GL_STENCIL_BITS {value} {
        variable GL_STENCIL_BITSValue
        variable GL_STENCIL_BITSSet
        set GL_STENCIL_BITSSet 1
        set GL_STENCIL_BITSValue $value
    }
    variable GL_STENCIL_BUFFER_BITValue {}
    variable GL_STENCIL_BUFFER_BITSet 0
    proc staticGet_GL_STENCIL_BUFFER_BIT {} {
        variable GL_STENCIL_BUFFER_BITValue
        variable GL_STENCIL_BUFFER_BITSet
        if {!$GL_STENCIL_BUFFER_BITSet} {
            set GL_STENCIL_BUFFER_BITSet 1
            set GL_STENCIL_BUFFER_BITValue 1024
        }
        return $GL_STENCIL_BUFFER_BITValue
    }
    proc staticSet_GL_STENCIL_BUFFER_BIT {value} {
        variable GL_STENCIL_BUFFER_BITValue
        variable GL_STENCIL_BUFFER_BITSet
        set GL_STENCIL_BUFFER_BITSet 1
        set GL_STENCIL_BUFFER_BITValue $value
    }
    variable GL_STENCIL_TESTValue {}
    variable GL_STENCIL_TESTSet 0
    proc staticGet_GL_STENCIL_TEST {} {
        variable GL_STENCIL_TESTValue
        variable GL_STENCIL_TESTSet
        if {!$GL_STENCIL_TESTSet} {
            set GL_STENCIL_TESTSet 1
            set GL_STENCIL_TESTValue 2960
        }
        return $GL_STENCIL_TESTValue
    }
    proc staticSet_GL_STENCIL_TEST {value} {
        variable GL_STENCIL_TESTValue
        variable GL_STENCIL_TESTSet
        set GL_STENCIL_TESTSet 1
        set GL_STENCIL_TESTValue $value
    }
    variable GL_SUBPIXEL_BITSValue {}
    variable GL_SUBPIXEL_BITSSet 0
    proc staticGet_GL_SUBPIXEL_BITS {} {
        variable GL_SUBPIXEL_BITSValue
        variable GL_SUBPIXEL_BITSSet
        if {!$GL_SUBPIXEL_BITSSet} {
            set GL_SUBPIXEL_BITSSet 1
            set GL_SUBPIXEL_BITSValue 3408
        }
        return $GL_SUBPIXEL_BITSValue
    }
    proc staticSet_GL_SUBPIXEL_BITS {value} {
        variable GL_SUBPIXEL_BITSValue
        variable GL_SUBPIXEL_BITSSet
        set GL_SUBPIXEL_BITSSet 1
        set GL_SUBPIXEL_BITSValue $value
    }
    variable GL_TEXTUREValue {}
    variable GL_TEXTURESet 0
    proc staticGet_GL_TEXTURE {} {
        variable GL_TEXTUREValue
        variable GL_TEXTURESet
        if {!$GL_TEXTURESet} {
            set GL_TEXTURESet 1
            set GL_TEXTUREValue 5890
        }
        return $GL_TEXTUREValue
    }
    proc staticSet_GL_TEXTURE {value} {
        variable GL_TEXTUREValue
        variable GL_TEXTURESet
        set GL_TEXTURESet 1
        set GL_TEXTUREValue $value
    }
    variable GL_TEXTURE_2DValue {}
    variable GL_TEXTURE_2DSet 0
    proc staticGet_GL_TEXTURE_2D {} {
        variable GL_TEXTURE_2DValue
        variable GL_TEXTURE_2DSet
        if {!$GL_TEXTURE_2DSet} {
            set GL_TEXTURE_2DSet 1
            set GL_TEXTURE_2DValue 3553
        }
        return $GL_TEXTURE_2DValue
    }
    proc staticSet_GL_TEXTURE_2D {value} {
        variable GL_TEXTURE_2DValue
        variable GL_TEXTURE_2DSet
        set GL_TEXTURE_2DSet 1
        set GL_TEXTURE_2DValue $value
    }
    variable GL_TEXTURE_COORD_ARRAYValue {}
    variable GL_TEXTURE_COORD_ARRAYSet 0
    proc staticGet_GL_TEXTURE_COORD_ARRAY {} {
        variable GL_TEXTURE_COORD_ARRAYValue
        variable GL_TEXTURE_COORD_ARRAYSet
        if {!$GL_TEXTURE_COORD_ARRAYSet} {
            set GL_TEXTURE_COORD_ARRAYSet 1
            set GL_TEXTURE_COORD_ARRAYValue 32888
        }
        return $GL_TEXTURE_COORD_ARRAYValue
    }
    proc staticSet_GL_TEXTURE_COORD_ARRAY {value} {
        variable GL_TEXTURE_COORD_ARRAYValue
        variable GL_TEXTURE_COORD_ARRAYSet
        set GL_TEXTURE_COORD_ARRAYSet 1
        set GL_TEXTURE_COORD_ARRAYValue $value
    }
    variable GL_TEXTURE_ENVValue {}
    variable GL_TEXTURE_ENVSet 0
    proc staticGet_GL_TEXTURE_ENV {} {
        variable GL_TEXTURE_ENVValue
        variable GL_TEXTURE_ENVSet
        if {!$GL_TEXTURE_ENVSet} {
            set GL_TEXTURE_ENVSet 1
            set GL_TEXTURE_ENVValue 8960
        }
        return $GL_TEXTURE_ENVValue
    }
    proc staticSet_GL_TEXTURE_ENV {value} {
        variable GL_TEXTURE_ENVValue
        variable GL_TEXTURE_ENVSet
        set GL_TEXTURE_ENVSet 1
        set GL_TEXTURE_ENVValue $value
    }
    variable GL_TEXTURE_ENV_COLORValue {}
    variable GL_TEXTURE_ENV_COLORSet 0
    proc staticGet_GL_TEXTURE_ENV_COLOR {} {
        variable GL_TEXTURE_ENV_COLORValue
        variable GL_TEXTURE_ENV_COLORSet
        if {!$GL_TEXTURE_ENV_COLORSet} {
            set GL_TEXTURE_ENV_COLORSet 1
            set GL_TEXTURE_ENV_COLORValue 8705
        }
        return $GL_TEXTURE_ENV_COLORValue
    }
    proc staticSet_GL_TEXTURE_ENV_COLOR {value} {
        variable GL_TEXTURE_ENV_COLORValue
        variable GL_TEXTURE_ENV_COLORSet
        set GL_TEXTURE_ENV_COLORSet 1
        set GL_TEXTURE_ENV_COLORValue $value
    }
    variable GL_TEXTURE_ENV_MODEValue {}
    variable GL_TEXTURE_ENV_MODESet 0
    proc staticGet_GL_TEXTURE_ENV_MODE {} {
        variable GL_TEXTURE_ENV_MODEValue
        variable GL_TEXTURE_ENV_MODESet
        if {!$GL_TEXTURE_ENV_MODESet} {
            set GL_TEXTURE_ENV_MODESet 1
            set GL_TEXTURE_ENV_MODEValue 8704
        }
        return $GL_TEXTURE_ENV_MODEValue
    }
    proc staticSet_GL_TEXTURE_ENV_MODE {value} {
        variable GL_TEXTURE_ENV_MODEValue
        variable GL_TEXTURE_ENV_MODESet
        set GL_TEXTURE_ENV_MODESet 1
        set GL_TEXTURE_ENV_MODEValue $value
    }
    variable GL_TEXTURE_MAG_FILTERValue {}
    variable GL_TEXTURE_MAG_FILTERSet 0
    proc staticGet_GL_TEXTURE_MAG_FILTER {} {
        variable GL_TEXTURE_MAG_FILTERValue
        variable GL_TEXTURE_MAG_FILTERSet
        if {!$GL_TEXTURE_MAG_FILTERSet} {
            set GL_TEXTURE_MAG_FILTERSet 1
            set GL_TEXTURE_MAG_FILTERValue 10240
        }
        return $GL_TEXTURE_MAG_FILTERValue
    }
    proc staticSet_GL_TEXTURE_MAG_FILTER {value} {
        variable GL_TEXTURE_MAG_FILTERValue
        variable GL_TEXTURE_MAG_FILTERSet
        set GL_TEXTURE_MAG_FILTERSet 1
        set GL_TEXTURE_MAG_FILTERValue $value
    }
    variable GL_TEXTURE_MIN_FILTERValue {}
    variable GL_TEXTURE_MIN_FILTERSet 0
    proc staticGet_GL_TEXTURE_MIN_FILTER {} {
        variable GL_TEXTURE_MIN_FILTERValue
        variable GL_TEXTURE_MIN_FILTERSet
        if {!$GL_TEXTURE_MIN_FILTERSet} {
            set GL_TEXTURE_MIN_FILTERSet 1
            set GL_TEXTURE_MIN_FILTERValue 10241
        }
        return $GL_TEXTURE_MIN_FILTERValue
    }
    proc staticSet_GL_TEXTURE_MIN_FILTER {value} {
        variable GL_TEXTURE_MIN_FILTERValue
        variable GL_TEXTURE_MIN_FILTERSet
        set GL_TEXTURE_MIN_FILTERSet 1
        set GL_TEXTURE_MIN_FILTERValue $value
    }
    variable GL_TEXTURE_WRAP_SValue {}
    variable GL_TEXTURE_WRAP_SSet 0
    proc staticGet_GL_TEXTURE_WRAP_S {} {
        variable GL_TEXTURE_WRAP_SValue
        variable GL_TEXTURE_WRAP_SSet
        if {!$GL_TEXTURE_WRAP_SSet} {
            set GL_TEXTURE_WRAP_SSet 1
            set GL_TEXTURE_WRAP_SValue 10242
        }
        return $GL_TEXTURE_WRAP_SValue
    }
    proc staticSet_GL_TEXTURE_WRAP_S {value} {
        variable GL_TEXTURE_WRAP_SValue
        variable GL_TEXTURE_WRAP_SSet
        set GL_TEXTURE_WRAP_SSet 1
        set GL_TEXTURE_WRAP_SValue $value
    }
    variable GL_TEXTURE_WRAP_TValue {}
    variable GL_TEXTURE_WRAP_TSet 0
    proc staticGet_GL_TEXTURE_WRAP_T {} {
        variable GL_TEXTURE_WRAP_TValue
        variable GL_TEXTURE_WRAP_TSet
        if {!$GL_TEXTURE_WRAP_TSet} {
            set GL_TEXTURE_WRAP_TSet 1
            set GL_TEXTURE_WRAP_TValue 10243
        }
        return $GL_TEXTURE_WRAP_TValue
    }
    proc staticSet_GL_TEXTURE_WRAP_T {value} {
        variable GL_TEXTURE_WRAP_TValue
        variable GL_TEXTURE_WRAP_TSet
        set GL_TEXTURE_WRAP_TSet 1
        set GL_TEXTURE_WRAP_TValue $value
    }
    variable GL_TEXTURE0Value {}
    variable GL_TEXTURE0Set 0
    proc staticGet_GL_TEXTURE0 {} {
        variable GL_TEXTURE0Value
        variable GL_TEXTURE0Set
        if {!$GL_TEXTURE0Set} {
            set GL_TEXTURE0Set 1
            set GL_TEXTURE0Value 33984
        }
        return $GL_TEXTURE0Value
    }
    proc staticSet_GL_TEXTURE0 {value} {
        variable GL_TEXTURE0Value
        variable GL_TEXTURE0Set
        set GL_TEXTURE0Set 1
        set GL_TEXTURE0Value $value
    }
    variable GL_TEXTURE1Value {}
    variable GL_TEXTURE1Set 0
    proc staticGet_GL_TEXTURE1 {} {
        variable GL_TEXTURE1Value
        variable GL_TEXTURE1Set
        if {!$GL_TEXTURE1Set} {
            set GL_TEXTURE1Set 1
            set GL_TEXTURE1Value 33985
        }
        return $GL_TEXTURE1Value
    }
    proc staticSet_GL_TEXTURE1 {value} {
        variable GL_TEXTURE1Value
        variable GL_TEXTURE1Set
        set GL_TEXTURE1Set 1
        set GL_TEXTURE1Value $value
    }
    variable GL_TEXTURE2Value {}
    variable GL_TEXTURE2Set 0
    proc staticGet_GL_TEXTURE2 {} {
        variable GL_TEXTURE2Value
        variable GL_TEXTURE2Set
        if {!$GL_TEXTURE2Set} {
            set GL_TEXTURE2Set 1
            set GL_TEXTURE2Value 33986
        }
        return $GL_TEXTURE2Value
    }
    proc staticSet_GL_TEXTURE2 {value} {
        variable GL_TEXTURE2Value
        variable GL_TEXTURE2Set
        set GL_TEXTURE2Set 1
        set GL_TEXTURE2Value $value
    }
    variable GL_TEXTURE3Value {}
    variable GL_TEXTURE3Set 0
    proc staticGet_GL_TEXTURE3 {} {
        variable GL_TEXTURE3Value
        variable GL_TEXTURE3Set
        if {!$GL_TEXTURE3Set} {
            set GL_TEXTURE3Set 1
            set GL_TEXTURE3Value 33987
        }
        return $GL_TEXTURE3Value
    }
    proc staticSet_GL_TEXTURE3 {value} {
        variable GL_TEXTURE3Value
        variable GL_TEXTURE3Set
        set GL_TEXTURE3Set 1
        set GL_TEXTURE3Value $value
    }
    variable GL_TEXTURE4Value {}
    variable GL_TEXTURE4Set 0
    proc staticGet_GL_TEXTURE4 {} {
        variable GL_TEXTURE4Value
        variable GL_TEXTURE4Set
        if {!$GL_TEXTURE4Set} {
            set GL_TEXTURE4Set 1
            set GL_TEXTURE4Value 33988
        }
        return $GL_TEXTURE4Value
    }
    proc staticSet_GL_TEXTURE4 {value} {
        variable GL_TEXTURE4Value
        variable GL_TEXTURE4Set
        set GL_TEXTURE4Set 1
        set GL_TEXTURE4Value $value
    }
    variable GL_TEXTURE5Value {}
    variable GL_TEXTURE5Set 0
    proc staticGet_GL_TEXTURE5 {} {
        variable GL_TEXTURE5Value
        variable GL_TEXTURE5Set
        if {!$GL_TEXTURE5Set} {
            set GL_TEXTURE5Set 1
            set GL_TEXTURE5Value 33989
        }
        return $GL_TEXTURE5Value
    }
    proc staticSet_GL_TEXTURE5 {value} {
        variable GL_TEXTURE5Value
        variable GL_TEXTURE5Set
        set GL_TEXTURE5Set 1
        set GL_TEXTURE5Value $value
    }
    variable GL_TEXTURE6Value {}
    variable GL_TEXTURE6Set 0
    proc staticGet_GL_TEXTURE6 {} {
        variable GL_TEXTURE6Value
        variable GL_TEXTURE6Set
        if {!$GL_TEXTURE6Set} {
            set GL_TEXTURE6Set 1
            set GL_TEXTURE6Value 33990
        }
        return $GL_TEXTURE6Value
    }
    proc staticSet_GL_TEXTURE6 {value} {
        variable GL_TEXTURE6Value
        variable GL_TEXTURE6Set
        set GL_TEXTURE6Set 1
        set GL_TEXTURE6Value $value
    }
    variable GL_TEXTURE7Value {}
    variable GL_TEXTURE7Set 0
    proc staticGet_GL_TEXTURE7 {} {
        variable GL_TEXTURE7Value
        variable GL_TEXTURE7Set
        if {!$GL_TEXTURE7Set} {
            set GL_TEXTURE7Set 1
            set GL_TEXTURE7Value 33991
        }
        return $GL_TEXTURE7Value
    }
    proc staticSet_GL_TEXTURE7 {value} {
        variable GL_TEXTURE7Value
        variable GL_TEXTURE7Set
        set GL_TEXTURE7Set 1
        set GL_TEXTURE7Value $value
    }
    variable GL_TEXTURE8Value {}
    variable GL_TEXTURE8Set 0
    proc staticGet_GL_TEXTURE8 {} {
        variable GL_TEXTURE8Value
        variable GL_TEXTURE8Set
        if {!$GL_TEXTURE8Set} {
            set GL_TEXTURE8Set 1
            set GL_TEXTURE8Value 33992
        }
        return $GL_TEXTURE8Value
    }
    proc staticSet_GL_TEXTURE8 {value} {
        variable GL_TEXTURE8Value
        variable GL_TEXTURE8Set
        set GL_TEXTURE8Set 1
        set GL_TEXTURE8Value $value
    }
    variable GL_TEXTURE9Value {}
    variable GL_TEXTURE9Set 0
    proc staticGet_GL_TEXTURE9 {} {
        variable GL_TEXTURE9Value
        variable GL_TEXTURE9Set
        if {!$GL_TEXTURE9Set} {
            set GL_TEXTURE9Set 1
            set GL_TEXTURE9Value 33993
        }
        return $GL_TEXTURE9Value
    }
    proc staticSet_GL_TEXTURE9 {value} {
        variable GL_TEXTURE9Value
        variable GL_TEXTURE9Set
        set GL_TEXTURE9Set 1
        set GL_TEXTURE9Value $value
    }
    variable GL_TEXTURE10Value {}
    variable GL_TEXTURE10Set 0
    proc staticGet_GL_TEXTURE10 {} {
        variable GL_TEXTURE10Value
        variable GL_TEXTURE10Set
        if {!$GL_TEXTURE10Set} {
            set GL_TEXTURE10Set 1
            set GL_TEXTURE10Value 33994
        }
        return $GL_TEXTURE10Value
    }
    proc staticSet_GL_TEXTURE10 {value} {
        variable GL_TEXTURE10Value
        variable GL_TEXTURE10Set
        set GL_TEXTURE10Set 1
        set GL_TEXTURE10Value $value
    }
    variable GL_TEXTURE11Value {}
    variable GL_TEXTURE11Set 0
    proc staticGet_GL_TEXTURE11 {} {
        variable GL_TEXTURE11Value
        variable GL_TEXTURE11Set
        if {!$GL_TEXTURE11Set} {
            set GL_TEXTURE11Set 1
            set GL_TEXTURE11Value 33995
        }
        return $GL_TEXTURE11Value
    }
    proc staticSet_GL_TEXTURE11 {value} {
        variable GL_TEXTURE11Value
        variable GL_TEXTURE11Set
        set GL_TEXTURE11Set 1
        set GL_TEXTURE11Value $value
    }
    variable GL_TEXTURE12Value {}
    variable GL_TEXTURE12Set 0
    proc staticGet_GL_TEXTURE12 {} {
        variable GL_TEXTURE12Value
        variable GL_TEXTURE12Set
        if {!$GL_TEXTURE12Set} {
            set GL_TEXTURE12Set 1
            set GL_TEXTURE12Value 33996
        }
        return $GL_TEXTURE12Value
    }
    proc staticSet_GL_TEXTURE12 {value} {
        variable GL_TEXTURE12Value
        variable GL_TEXTURE12Set
        set GL_TEXTURE12Set 1
        set GL_TEXTURE12Value $value
    }
    variable GL_TEXTURE13Value {}
    variable GL_TEXTURE13Set 0
    proc staticGet_GL_TEXTURE13 {} {
        variable GL_TEXTURE13Value
        variable GL_TEXTURE13Set
        if {!$GL_TEXTURE13Set} {
            set GL_TEXTURE13Set 1
            set GL_TEXTURE13Value 33997
        }
        return $GL_TEXTURE13Value
    }
    proc staticSet_GL_TEXTURE13 {value} {
        variable GL_TEXTURE13Value
        variable GL_TEXTURE13Set
        set GL_TEXTURE13Set 1
        set GL_TEXTURE13Value $value
    }
    variable GL_TEXTURE14Value {}
    variable GL_TEXTURE14Set 0
    proc staticGet_GL_TEXTURE14 {} {
        variable GL_TEXTURE14Value
        variable GL_TEXTURE14Set
        if {!$GL_TEXTURE14Set} {
            set GL_TEXTURE14Set 1
            set GL_TEXTURE14Value 33998
        }
        return $GL_TEXTURE14Value
    }
    proc staticSet_GL_TEXTURE14 {value} {
        variable GL_TEXTURE14Value
        variable GL_TEXTURE14Set
        set GL_TEXTURE14Set 1
        set GL_TEXTURE14Value $value
    }
    variable GL_TEXTURE15Value {}
    variable GL_TEXTURE15Set 0
    proc staticGet_GL_TEXTURE15 {} {
        variable GL_TEXTURE15Value
        variable GL_TEXTURE15Set
        if {!$GL_TEXTURE15Set} {
            set GL_TEXTURE15Set 1
            set GL_TEXTURE15Value 33999
        }
        return $GL_TEXTURE15Value
    }
    proc staticSet_GL_TEXTURE15 {value} {
        variable GL_TEXTURE15Value
        variable GL_TEXTURE15Set
        set GL_TEXTURE15Set 1
        set GL_TEXTURE15Value $value
    }
    variable GL_TEXTURE16Value {}
    variable GL_TEXTURE16Set 0
    proc staticGet_GL_TEXTURE16 {} {
        variable GL_TEXTURE16Value
        variable GL_TEXTURE16Set
        if {!$GL_TEXTURE16Set} {
            set GL_TEXTURE16Set 1
            set GL_TEXTURE16Value 34000
        }
        return $GL_TEXTURE16Value
    }
    proc staticSet_GL_TEXTURE16 {value} {
        variable GL_TEXTURE16Value
        variable GL_TEXTURE16Set
        set GL_TEXTURE16Set 1
        set GL_TEXTURE16Value $value
    }
    variable GL_TEXTURE17Value {}
    variable GL_TEXTURE17Set 0
    proc staticGet_GL_TEXTURE17 {} {
        variable GL_TEXTURE17Value
        variable GL_TEXTURE17Set
        if {!$GL_TEXTURE17Set} {
            set GL_TEXTURE17Set 1
            set GL_TEXTURE17Value 34001
        }
        return $GL_TEXTURE17Value
    }
    proc staticSet_GL_TEXTURE17 {value} {
        variable GL_TEXTURE17Value
        variable GL_TEXTURE17Set
        set GL_TEXTURE17Set 1
        set GL_TEXTURE17Value $value
    }
    variable GL_TEXTURE18Value {}
    variable GL_TEXTURE18Set 0
    proc staticGet_GL_TEXTURE18 {} {
        variable GL_TEXTURE18Value
        variable GL_TEXTURE18Set
        if {!$GL_TEXTURE18Set} {
            set GL_TEXTURE18Set 1
            set GL_TEXTURE18Value 34002
        }
        return $GL_TEXTURE18Value
    }
    proc staticSet_GL_TEXTURE18 {value} {
        variable GL_TEXTURE18Value
        variable GL_TEXTURE18Set
        set GL_TEXTURE18Set 1
        set GL_TEXTURE18Value $value
    }
    variable GL_TEXTURE19Value {}
    variable GL_TEXTURE19Set 0
    proc staticGet_GL_TEXTURE19 {} {
        variable GL_TEXTURE19Value
        variable GL_TEXTURE19Set
        if {!$GL_TEXTURE19Set} {
            set GL_TEXTURE19Set 1
            set GL_TEXTURE19Value 34003
        }
        return $GL_TEXTURE19Value
    }
    proc staticSet_GL_TEXTURE19 {value} {
        variable GL_TEXTURE19Value
        variable GL_TEXTURE19Set
        set GL_TEXTURE19Set 1
        set GL_TEXTURE19Value $value
    }
    variable GL_TEXTURE20Value {}
    variable GL_TEXTURE20Set 0
    proc staticGet_GL_TEXTURE20 {} {
        variable GL_TEXTURE20Value
        variable GL_TEXTURE20Set
        if {!$GL_TEXTURE20Set} {
            set GL_TEXTURE20Set 1
            set GL_TEXTURE20Value 34004
        }
        return $GL_TEXTURE20Value
    }
    proc staticSet_GL_TEXTURE20 {value} {
        variable GL_TEXTURE20Value
        variable GL_TEXTURE20Set
        set GL_TEXTURE20Set 1
        set GL_TEXTURE20Value $value
    }
    variable GL_TEXTURE21Value {}
    variable GL_TEXTURE21Set 0
    proc staticGet_GL_TEXTURE21 {} {
        variable GL_TEXTURE21Value
        variable GL_TEXTURE21Set
        if {!$GL_TEXTURE21Set} {
            set GL_TEXTURE21Set 1
            set GL_TEXTURE21Value 34005
        }
        return $GL_TEXTURE21Value
    }
    proc staticSet_GL_TEXTURE21 {value} {
        variable GL_TEXTURE21Value
        variable GL_TEXTURE21Set
        set GL_TEXTURE21Set 1
        set GL_TEXTURE21Value $value
    }
    variable GL_TEXTURE22Value {}
    variable GL_TEXTURE22Set 0
    proc staticGet_GL_TEXTURE22 {} {
        variable GL_TEXTURE22Value
        variable GL_TEXTURE22Set
        if {!$GL_TEXTURE22Set} {
            set GL_TEXTURE22Set 1
            set GL_TEXTURE22Value 34006
        }
        return $GL_TEXTURE22Value
    }
    proc staticSet_GL_TEXTURE22 {value} {
        variable GL_TEXTURE22Value
        variable GL_TEXTURE22Set
        set GL_TEXTURE22Set 1
        set GL_TEXTURE22Value $value
    }
    variable GL_TEXTURE23Value {}
    variable GL_TEXTURE23Set 0
    proc staticGet_GL_TEXTURE23 {} {
        variable GL_TEXTURE23Value
        variable GL_TEXTURE23Set
        if {!$GL_TEXTURE23Set} {
            set GL_TEXTURE23Set 1
            set GL_TEXTURE23Value 34007
        }
        return $GL_TEXTURE23Value
    }
    proc staticSet_GL_TEXTURE23 {value} {
        variable GL_TEXTURE23Value
        variable GL_TEXTURE23Set
        set GL_TEXTURE23Set 1
        set GL_TEXTURE23Value $value
    }
    variable GL_TEXTURE24Value {}
    variable GL_TEXTURE24Set 0
    proc staticGet_GL_TEXTURE24 {} {
        variable GL_TEXTURE24Value
        variable GL_TEXTURE24Set
        if {!$GL_TEXTURE24Set} {
            set GL_TEXTURE24Set 1
            set GL_TEXTURE24Value 34008
        }
        return $GL_TEXTURE24Value
    }
    proc staticSet_GL_TEXTURE24 {value} {
        variable GL_TEXTURE24Value
        variable GL_TEXTURE24Set
        set GL_TEXTURE24Set 1
        set GL_TEXTURE24Value $value
    }
    variable GL_TEXTURE25Value {}
    variable GL_TEXTURE25Set 0
    proc staticGet_GL_TEXTURE25 {} {
        variable GL_TEXTURE25Value
        variable GL_TEXTURE25Set
        if {!$GL_TEXTURE25Set} {
            set GL_TEXTURE25Set 1
            set GL_TEXTURE25Value 34009
        }
        return $GL_TEXTURE25Value
    }
    proc staticSet_GL_TEXTURE25 {value} {
        variable GL_TEXTURE25Value
        variable GL_TEXTURE25Set
        set GL_TEXTURE25Set 1
        set GL_TEXTURE25Value $value
    }
    variable GL_TEXTURE26Value {}
    variable GL_TEXTURE26Set 0
    proc staticGet_GL_TEXTURE26 {} {
        variable GL_TEXTURE26Value
        variable GL_TEXTURE26Set
        if {!$GL_TEXTURE26Set} {
            set GL_TEXTURE26Set 1
            set GL_TEXTURE26Value 34010
        }
        return $GL_TEXTURE26Value
    }
    proc staticSet_GL_TEXTURE26 {value} {
        variable GL_TEXTURE26Value
        variable GL_TEXTURE26Set
        set GL_TEXTURE26Set 1
        set GL_TEXTURE26Value $value
    }
    variable GL_TEXTURE27Value {}
    variable GL_TEXTURE27Set 0
    proc staticGet_GL_TEXTURE27 {} {
        variable GL_TEXTURE27Value
        variable GL_TEXTURE27Set
        if {!$GL_TEXTURE27Set} {
            set GL_TEXTURE27Set 1
            set GL_TEXTURE27Value 34011
        }
        return $GL_TEXTURE27Value
    }
    proc staticSet_GL_TEXTURE27 {value} {
        variable GL_TEXTURE27Value
        variable GL_TEXTURE27Set
        set GL_TEXTURE27Set 1
        set GL_TEXTURE27Value $value
    }
    variable GL_TEXTURE28Value {}
    variable GL_TEXTURE28Set 0
    proc staticGet_GL_TEXTURE28 {} {
        variable GL_TEXTURE28Value
        variable GL_TEXTURE28Set
        if {!$GL_TEXTURE28Set} {
            set GL_TEXTURE28Set 1
            set GL_TEXTURE28Value 34012
        }
        return $GL_TEXTURE28Value
    }
    proc staticSet_GL_TEXTURE28 {value} {
        variable GL_TEXTURE28Value
        variable GL_TEXTURE28Set
        set GL_TEXTURE28Set 1
        set GL_TEXTURE28Value $value
    }
    variable GL_TEXTURE29Value {}
    variable GL_TEXTURE29Set 0
    proc staticGet_GL_TEXTURE29 {} {
        variable GL_TEXTURE29Value
        variable GL_TEXTURE29Set
        if {!$GL_TEXTURE29Set} {
            set GL_TEXTURE29Set 1
            set GL_TEXTURE29Value 34013
        }
        return $GL_TEXTURE29Value
    }
    proc staticSet_GL_TEXTURE29 {value} {
        variable GL_TEXTURE29Value
        variable GL_TEXTURE29Set
        set GL_TEXTURE29Set 1
        set GL_TEXTURE29Value $value
    }
    variable GL_TEXTURE30Value {}
    variable GL_TEXTURE30Set 0
    proc staticGet_GL_TEXTURE30 {} {
        variable GL_TEXTURE30Value
        variable GL_TEXTURE30Set
        if {!$GL_TEXTURE30Set} {
            set GL_TEXTURE30Set 1
            set GL_TEXTURE30Value 34014
        }
        return $GL_TEXTURE30Value
    }
    proc staticSet_GL_TEXTURE30 {value} {
        variable GL_TEXTURE30Value
        variable GL_TEXTURE30Set
        set GL_TEXTURE30Set 1
        set GL_TEXTURE30Value $value
    }
    variable GL_TEXTURE31Value {}
    variable GL_TEXTURE31Set 0
    proc staticGet_GL_TEXTURE31 {} {
        variable GL_TEXTURE31Value
        variable GL_TEXTURE31Set
        if {!$GL_TEXTURE31Set} {
            set GL_TEXTURE31Set 1
            set GL_TEXTURE31Value 34015
        }
        return $GL_TEXTURE31Value
    }
    proc staticSet_GL_TEXTURE31 {value} {
        variable GL_TEXTURE31Value
        variable GL_TEXTURE31Set
        set GL_TEXTURE31Set 1
        set GL_TEXTURE31Value $value
    }
    variable GL_TRIANGLE_FANValue {}
    variable GL_TRIANGLE_FANSet 0
    proc staticGet_GL_TRIANGLE_FAN {} {
        variable GL_TRIANGLE_FANValue
        variable GL_TRIANGLE_FANSet
        if {!$GL_TRIANGLE_FANSet} {
            set GL_TRIANGLE_FANSet 1
            set GL_TRIANGLE_FANValue 6
        }
        return $GL_TRIANGLE_FANValue
    }
    proc staticSet_GL_TRIANGLE_FAN {value} {
        variable GL_TRIANGLE_FANValue
        variable GL_TRIANGLE_FANSet
        set GL_TRIANGLE_FANSet 1
        set GL_TRIANGLE_FANValue $value
    }
    variable GL_TRIANGLE_STRIPValue {}
    variable GL_TRIANGLE_STRIPSet 0
    proc staticGet_GL_TRIANGLE_STRIP {} {
        variable GL_TRIANGLE_STRIPValue
        variable GL_TRIANGLE_STRIPSet
        if {!$GL_TRIANGLE_STRIPSet} {
            set GL_TRIANGLE_STRIPSet 1
            set GL_TRIANGLE_STRIPValue 5
        }
        return $GL_TRIANGLE_STRIPValue
    }
    proc staticSet_GL_TRIANGLE_STRIP {value} {
        variable GL_TRIANGLE_STRIPValue
        variable GL_TRIANGLE_STRIPSet
        set GL_TRIANGLE_STRIPSet 1
        set GL_TRIANGLE_STRIPValue $value
    }
    variable GL_TRIANGLESValue {}
    variable GL_TRIANGLESSet 0
    proc staticGet_GL_TRIANGLES {} {
        variable GL_TRIANGLESValue
        variable GL_TRIANGLESSet
        if {!$GL_TRIANGLESSet} {
            set GL_TRIANGLESSet 1
            set GL_TRIANGLESValue 4
        }
        return $GL_TRIANGLESValue
    }
    proc staticSet_GL_TRIANGLES {value} {
        variable GL_TRIANGLESValue
        variable GL_TRIANGLESSet
        set GL_TRIANGLESSet 1
        set GL_TRIANGLESValue $value
    }
    variable GL_TRUEValue {}
    variable GL_TRUESet 0
    proc staticGet_GL_TRUE {} {
        variable GL_TRUEValue
        variable GL_TRUESet
        if {!$GL_TRUESet} {
            set GL_TRUESet 1
            set GL_TRUEValue 1
        }
        return $GL_TRUEValue
    }
    proc staticSet_GL_TRUE {value} {
        variable GL_TRUEValue
        variable GL_TRUESet
        set GL_TRUESet 1
        set GL_TRUEValue $value
    }
    variable GL_UNPACK_ALIGNMENTValue {}
    variable GL_UNPACK_ALIGNMENTSet 0
    proc staticGet_GL_UNPACK_ALIGNMENT {} {
        variable GL_UNPACK_ALIGNMENTValue
        variable GL_UNPACK_ALIGNMENTSet
        if {!$GL_UNPACK_ALIGNMENTSet} {
            set GL_UNPACK_ALIGNMENTSet 1
            set GL_UNPACK_ALIGNMENTValue 3317
        }
        return $GL_UNPACK_ALIGNMENTValue
    }
    proc staticSet_GL_UNPACK_ALIGNMENT {value} {
        variable GL_UNPACK_ALIGNMENTValue
        variable GL_UNPACK_ALIGNMENTSet
        set GL_UNPACK_ALIGNMENTSet 1
        set GL_UNPACK_ALIGNMENTValue $value
    }
    variable GL_UNSIGNED_BYTEValue {}
    variable GL_UNSIGNED_BYTESet 0
    proc staticGet_GL_UNSIGNED_BYTE {} {
        variable GL_UNSIGNED_BYTEValue
        variable GL_UNSIGNED_BYTESet
        if {!$GL_UNSIGNED_BYTESet} {
            set GL_UNSIGNED_BYTESet 1
            set GL_UNSIGNED_BYTEValue 5121
        }
        return $GL_UNSIGNED_BYTEValue
    }
    proc staticSet_GL_UNSIGNED_BYTE {value} {
        variable GL_UNSIGNED_BYTEValue
        variable GL_UNSIGNED_BYTESet
        set GL_UNSIGNED_BYTESet 1
        set GL_UNSIGNED_BYTEValue $value
    }
    variable GL_UNSIGNED_SHORTValue {}
    variable GL_UNSIGNED_SHORTSet 0
    proc staticGet_GL_UNSIGNED_SHORT {} {
        variable GL_UNSIGNED_SHORTValue
        variable GL_UNSIGNED_SHORTSet
        if {!$GL_UNSIGNED_SHORTSet} {
            set GL_UNSIGNED_SHORTSet 1
            set GL_UNSIGNED_SHORTValue 5123
        }
        return $GL_UNSIGNED_SHORTValue
    }
    proc staticSet_GL_UNSIGNED_SHORT {value} {
        variable GL_UNSIGNED_SHORTValue
        variable GL_UNSIGNED_SHORTSet
        set GL_UNSIGNED_SHORTSet 1
        set GL_UNSIGNED_SHORTValue $value
    }
    variable GL_UNSIGNED_SHORT_4_4_4_4Value {}
    variable GL_UNSIGNED_SHORT_4_4_4_4Set 0
    proc staticGet_GL_UNSIGNED_SHORT_4_4_4_4 {} {
        variable GL_UNSIGNED_SHORT_4_4_4_4Value
        variable GL_UNSIGNED_SHORT_4_4_4_4Set
        if {!$GL_UNSIGNED_SHORT_4_4_4_4Set} {
            set GL_UNSIGNED_SHORT_4_4_4_4Set 1
            set GL_UNSIGNED_SHORT_4_4_4_4Value 32819
        }
        return $GL_UNSIGNED_SHORT_4_4_4_4Value
    }
    proc staticSet_GL_UNSIGNED_SHORT_4_4_4_4 {value} {
        variable GL_UNSIGNED_SHORT_4_4_4_4Value
        variable GL_UNSIGNED_SHORT_4_4_4_4Set
        set GL_UNSIGNED_SHORT_4_4_4_4Set 1
        set GL_UNSIGNED_SHORT_4_4_4_4Value $value
    }
    variable GL_UNSIGNED_SHORT_5_5_5_1Value {}
    variable GL_UNSIGNED_SHORT_5_5_5_1Set 0
    proc staticGet_GL_UNSIGNED_SHORT_5_5_5_1 {} {
        variable GL_UNSIGNED_SHORT_5_5_5_1Value
        variable GL_UNSIGNED_SHORT_5_5_5_1Set
        if {!$GL_UNSIGNED_SHORT_5_5_5_1Set} {
            set GL_UNSIGNED_SHORT_5_5_5_1Set 1
            set GL_UNSIGNED_SHORT_5_5_5_1Value 32820
        }
        return $GL_UNSIGNED_SHORT_5_5_5_1Value
    }
    proc staticSet_GL_UNSIGNED_SHORT_5_5_5_1 {value} {
        variable GL_UNSIGNED_SHORT_5_5_5_1Value
        variable GL_UNSIGNED_SHORT_5_5_5_1Set
        set GL_UNSIGNED_SHORT_5_5_5_1Set 1
        set GL_UNSIGNED_SHORT_5_5_5_1Value $value
    }
    variable GL_UNSIGNED_SHORT_5_6_5Value {}
    variable GL_UNSIGNED_SHORT_5_6_5Set 0
    proc staticGet_GL_UNSIGNED_SHORT_5_6_5 {} {
        variable GL_UNSIGNED_SHORT_5_6_5Value
        variable GL_UNSIGNED_SHORT_5_6_5Set
        if {!$GL_UNSIGNED_SHORT_5_6_5Set} {
            set GL_UNSIGNED_SHORT_5_6_5Set 1
            set GL_UNSIGNED_SHORT_5_6_5Value 33635
        }
        return $GL_UNSIGNED_SHORT_5_6_5Value
    }
    proc staticSet_GL_UNSIGNED_SHORT_5_6_5 {value} {
        variable GL_UNSIGNED_SHORT_5_6_5Value
        variable GL_UNSIGNED_SHORT_5_6_5Set
        set GL_UNSIGNED_SHORT_5_6_5Set 1
        set GL_UNSIGNED_SHORT_5_6_5Value $value
    }
    variable GL_VENDORValue {}
    variable GL_VENDORSet 0
    proc staticGet_GL_VENDOR {} {
        variable GL_VENDORValue
        variable GL_VENDORSet
        if {!$GL_VENDORSet} {
            set GL_VENDORSet 1
            set GL_VENDORValue 7936
        }
        return $GL_VENDORValue
    }
    proc staticSet_GL_VENDOR {value} {
        variable GL_VENDORValue
        variable GL_VENDORSet
        set GL_VENDORSet 1
        set GL_VENDORValue $value
    }
    variable GL_VERSIONValue {}
    variable GL_VERSIONSet 0
    proc staticGet_GL_VERSION {} {
        variable GL_VERSIONValue
        variable GL_VERSIONSet
        if {!$GL_VERSIONSet} {
            set GL_VERSIONSet 1
            set GL_VERSIONValue 7938
        }
        return $GL_VERSIONValue
    }
    proc staticSet_GL_VERSION {value} {
        variable GL_VERSIONValue
        variable GL_VERSIONSet
        set GL_VERSIONSet 1
        set GL_VERSIONValue $value
    }
    variable GL_VERTEX_ARRAYValue {}
    variable GL_VERTEX_ARRAYSet 0
    proc staticGet_GL_VERTEX_ARRAY {} {
        variable GL_VERTEX_ARRAYValue
        variable GL_VERTEX_ARRAYSet
        if {!$GL_VERTEX_ARRAYSet} {
            set GL_VERTEX_ARRAYSet 1
            set GL_VERTEX_ARRAYValue 32884
        }
        return $GL_VERTEX_ARRAYValue
    }
    proc staticSet_GL_VERTEX_ARRAY {value} {
        variable GL_VERTEX_ARRAYValue
        variable GL_VERTEX_ARRAYSet
        set GL_VERTEX_ARRAYSet 1
        set GL_VERTEX_ARRAYValue $value
    }
    variable GL_XORValue {}
    variable GL_XORSet 0
    proc staticGet_GL_XOR {} {
        variable GL_XORValue
        variable GL_XORSet
        if {!$GL_XORSet} {
            set GL_XORSet 1
            set GL_XORValue 5382
        }
        return $GL_XORValue
    }
    proc staticSet_GL_XOR {value} {
        variable GL_XORValue
        variable GL_XORSet
        set GL_XORSet 1
        set GL_XORValue $value
    }
    variable GL_ZEROValue {}
    variable GL_ZEROSet 0
    proc staticGet_GL_ZERO {} {
        variable GL_ZEROValue
        variable GL_ZEROSet
        if {!$GL_ZEROSet} {
            set GL_ZEROSet 1
            set GL_ZEROValue 0
        }
        return $GL_ZEROValue
    }
    proc staticSet_GL_ZERO {value} {
        variable GL_ZEROValue
        variable GL_ZEROSet
        set GL_ZEROSet 1
        set GL_ZEROValue $value
    }
}


