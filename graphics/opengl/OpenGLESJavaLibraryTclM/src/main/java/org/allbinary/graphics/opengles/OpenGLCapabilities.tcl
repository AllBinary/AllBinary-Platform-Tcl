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
# package org.allbinary.graphics.opengles

if {[info object isa class ::OpenGLCapabilities]} {
    oo::define ::OpenGLCapabilities superclass ::JObject
} else {
oo::class create ::OpenGLCapabilities {
    superclass ::JObject
}
}

oo::define ::OpenGLCapabilities {
    method initDefaults_OpenGLCapabilities {} {
        my variable logUtil CUSTOM_GL_SURFACE_VIEW stringUtil initialized glVersionString glShaderVersionString shaderVersion glRenderer glVendor glExtensions possiblyAccelerated acceleratedString maxTextureSize VERSION_1_0 VERSION_1_1 VERSION_2_0 VERSION_3_0 VERSION_3_1 VERSION_3_2 VERSION_HIGHER_THAN_EXISTS VERSION_UNK GL_EXT_GPU_SHADER_100 GL_EXT_GPU_SHADER4 glVersion glInstanceVersion glExtensionDrawTexture glThreedDrawTexture glExtensionGPUShader4 glExtensionGPUShader100 vertexBufferObjectSupport
        set logUtil {}
        set CUSTOM_GL_SURFACE_VIEW false
        set stringUtil {}
        set initialized false
        set glVersionString {}
        set glShaderVersionString {}
        set shaderVersion 0
        set glRenderer {}
        set glVendor {}
        set glExtensions {}
        set possiblyAccelerated false
        set acceleratedString {}
        set maxTextureSize 0
        set VERSION_1_0 {}
        set VERSION_1_1 {}
        set VERSION_2_0 {}
        set VERSION_3_0 {}
        set VERSION_3_1 {}
        set VERSION_3_2 {}
        set VERSION_HIGHER_THAN_EXISTS {}
        set VERSION_UNK {}
        set GL_EXT_GPU_SHADER_100 {}
        set GL_EXT_GPU_SHADER4 {}
        set glVersion {}
        set glInstanceVersion {}
        set glExtensionDrawTexture false
        set glThreedDrawTexture false
        set glExtensionGPUShader4 false
        set glExtensionGPUShader100 false
        set vertexBufferObjectSupport false
    }
    method initFields_OpenGLCapabilities {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset CUSTOM_GL_SURFACE_VIEW true
        my jset stringUtil [::StringUtil::getInstance]
        my jset initialized false
        my jset glVersionString [[my jget stringUtil] jget EMPTY_STRING]
        my jset glShaderVersionString [[my jget stringUtil] jget EMPTY_STRING]
        my jset shaderVersion 0
        my jset glRenderer [[my jget stringUtil] jget EMPTY_STRING]
        my jset glVendor [[my jget stringUtil] jget EMPTY_STRING]
        my jset glExtensions [[my jget stringUtil] jget EMPTY_STRING]
        
        my jset acceleratedString [[my jget stringUtil] jget EMPTY_STRING]
        my jset maxTextureSize 64
        my jset VERSION_1_0 "1.0"
        my jset VERSION_1_1 "1.1"
        my jset VERSION_2_0 "2.0"
        my jset VERSION_3_0 "3.0"
        my jset VERSION_3_1 "3.1"
        my jset VERSION_3_2 "3.2"
        my jset VERSION_HIGHER_THAN_EXISTS "999.999"
        my jset VERSION_UNK "Unk"
        my jset GL_EXT_GPU_SHADER_100 "GL_ARB_shading_language_100"
        my jset GL_EXT_GPU_SHADER4 "GL_EXT_gpu_shader4"
        my jset glVersion [my jget glVersionString]
        my jset glInstanceVersion [my jget VERSION_UNK]
        
        
        
        
        
        return
    }
    
    
    constructor {} {
        my initDefaults_OpenGLCapabilities
        next
        my initFields_OpenGLCapabilities
    }
    

    method isInitialized {} {
        return [my jget initialized]
    }
    

    method requireInitialization {} {
    }
    

    method initCapabilities {gl} {
        my variable logUtil glVersionString glShaderVersionString glRenderer glVendor glExtensions possiblyAccelerated acceleratedString VERSION_1_0 VERSION_1_1 VERSION_UNK glVersion glInstanceVersion glExtensionGPUShader4 glExtensionGPUShader100
        set METHOD_NAME "initGLCapabilities"
        try {
            set features [::Features::getInstance]
            set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
            set openGLImageSpecificFactory [::OpenGLImageSpecificFactory::getInstance]
            set stringBuffer [::StringMaker new]
            my jset glVersionString [$gl glGetString [::GL10::staticGet_GL_VERSION]]
            set GL_SHADING_LANGUAGE_VERSION 0x8b8c
            my jset glShaderVersionString [$gl glGetString $GL_SHADING_LANGUAGE_VERSION]
            if {[expr {$glShaderVersionString eq {}}]} {
                my jset glShaderVersionString [[my jget stringUtil] jget EMPTY_STRING]
            }
            try {
                if {[expr {[expr {$glShaderVersionString ne {}}] && [expr {[jstringfind $glShaderVersionString [jchar [scan "." %c]] first] >= 0}]}]} {
                    set startIndex [jstringfind $glShaderVersionString [jchar [scan " " %c]] last]
                    if {[expr {$startIndex >= 0}]} {
                        my jset glShaderVersionString [jsubstring $glShaderVersionString [jint [expr {$startIndex + 1}]]]
                    }
                    my jset shaderVersion [string trim [jreplace $glShaderVersionString [[::CommonSeps::getInstance] jget PERIOD] [[::StringUtil::getInstance] jget EMPTY_STRING]]]
                }
            } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
                set commonStrings [::CommonStrings::getInstance]
                $logUtil put [$commonStrings jget EXCEPTION] [self] $METHOD_NAME $e
            }
            my jset glRenderer [$gl glGetString [::GL10::staticGet_GL_RENDERER]]
            my jset glVendor [$gl glGetString [::GL10::staticGet_GL_VENDOR]]
            my jset glExtensions [$gl glGetString [::GL10::staticGet_GL_EXTENSIONS]]
            if {[expr {[jstringfind $glExtensions [my jget GL_EXT_GPU_SHADER_100] first] >= 0}]} {
                my jset glExtensionGPUShader100 true
            } else {
                my jset glExtensionGPUShader100 false
            }
            if {[expr {[jstringfind $glExtensions [my jget GL_EXT_GPU_SHADER4] first] >= 0}]} {
                my jset glExtensionGPUShader4 true
            } else {
                my jset glExtensionGPUShader4 false
            }
            if {[expr {$glRenderer eq {}}]} {
                my jset glRenderer [[my jget stringUtil] jget EMPTY_STRING]
            }
            if {[expr {[jstringfind [string tolower $glRenderer] "pixelflinger" first] >= 0}]} {
                my jset acceleratedString [string cat "Probably Not for " $glRenderer]
                my jset possiblyAccelerated false
            } else {
                my jset acceleratedString [string cat "Probably for " $glRenderer]
                my jset possiblyAccelerated true
            }
            my jset glExtensionDrawTexture false
            if {[expr {$glVersionString eq {}}]} {
                my jset glVersionString [[my jget stringUtil] jget EMPTY_STRING]
                my jset glVersion $VERSION_UNK
            } elseif {[expr {[jstringfind $glVersionString " 1.0" first] >= 0}]} {
                my jset glVersion $VERSION_1_0
            } elseif {[expr {[jstringfind $glVersionString " 1.1" first] >= 0}]} {
                my jset glVersion $VERSION_1_1
            } else {
                my jset glVersion $VERSION_UNK
            }
            if {[jinstanceof $gl ::GL11]} {
                my jset glInstanceVersion $VERSION_1_1
            } elseif {[jinstanceof $gl ::GL10]} {
                my jset glInstanceVersion $VERSION_1_0
            }
            if {[expr {$glVendor eq {}}]} {
                my jset glVendor [[my jget stringUtil] jget EMPTY_STRING]
            }
            if {[expr {$glExtensions eq {}}]} {
                my jset glExtensions [[my jget stringUtil] jget EMPTY_STRING]
            }
            if {$possiblyAccelerated} {
                ::PreLogUtil::put [jstr [[[[[::StringMaker new] append "VBO:?"] appendboolean [expr {$glInstanceVersion eq $VERSION_1_1}]] append "||"] appendboolean [my isExtension [$openGLFeatureFactory jget OPENGL_VERTEX_BUFFER_OBJECT]]]] [self] $METHOD_NAME
                if {[expr {[expr {$glInstanceVersion eq $VERSION_1_1}] || [my isExtension [$openGLFeatureFactory jget OPENGL_VERTEX_BUFFER_OBJECT]]}]} {
                    if {[::AndroidUtil::isAndroid]} {
                        ::PreLogUtil::put "VBO implementation was detected, but disabled by default for Android" [self] $METHOD_NAME
                    } else {
                        ::PreLogUtil::put "VBO implementation was detected, but disabled for now" [self] $METHOD_NAME
                    }
                }
            }
            set stringUtil [::StringUtil::getInstance]
            if {[$features isDefault [$openGLFeatureFactory jget OPENGL_AUTO_SELECT]]} {
                if {[my jget vertexBufferObjectSupport]} {
                    $openGLImageSpecificFactory setImageFactory [::OpenGLESGL11VBOImageFactory new]
                } else {
                    $stringBuffer append "OpenGL is on but "
                    $stringBuffer append [$stringUtil toString1 [$openGLFeatureFactory jget OPENGL_DRAW_TEXTURE]]
                    $stringBuffer append " was not available"
                    ::PreLogUtil::put [jstr $stringBuffer] [self] $METHOD_NAME
                    $openGLImageSpecificFactory setImageFactory [::OpenGLESGL10ImageFactory new]
                }
            } else {
                $stringBuffer append [$stringUtil toString1 [$openGLFeatureFactory jget OPENGL_AUTO_SELECT]]
                $stringBuffer append " is not on"
                ::PreLogUtil::put [jstr $stringBuffer] [self] $METHOD_NAME
                $openGLImageSpecificFactory setImageFactory [::OpenGLESGL10ImageFactory new]
            }
            set maxTextureSizeArray [jarray 1 0 {INT}]
            $gl glGetIntegerv [::GL10::staticGet_GL_MAX_TEXTURE_SIZE] $maxTextureSizeArray 0
            my jset maxTextureSize [$maxTextureSizeArray get 0]
            my jset initialized true
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            $logUtil put [$commonStrings jget EXCEPTION] [self] $METHOD_NAME $e
        }
    }
    

    method isExtension {gameFeature} {
        set index [jstringfind [my jget glExtensions] [$gameFeature getName] first]
        if {[expr {$index >= 0}]} {
            return true
        } else {
            return false
        }
    }
    

    method isGlExtensionDrawTexture {} {
        my requireInitialization
        return [my jget glExtensionDrawTexture]
    }
    

    method isGlExtensionGPUShader100 {} {
        return [my jget glExtensionGPUShader100]
    }
    

    method isGlExtensionGPUShader4 {} {
        my requireInitialization
        return [my jget glExtensionGPUShader4]
    }
    

    method getGlVersion {} {
        my requireInitialization
        return [my jget glVersion]
    }
    

    method getGlVersionString {} {
        my requireInitialization
        return [my jget glVersionString]
    }
    

    method getGlShaderVersion {} {
        my requireInitialization
        return [my jget glShaderVersionString]
    }
    

    method isGlThreedDrawTexture {} {
        my requireInitialization
        return [my jget glThreedDrawTexture]
    }
    

    method getGlRenderer {} {
        my requireInitialization
        return [my jget glRenderer]
    }
    

    method isVertexBufferObjectSupport {} {
        my requireInitialization
        return [my jget vertexBufferObjectSupport]
    }
    

    method isTextureSizeValid {widthAndHeight} {
        my requireInitialization
        if {[expr {[my jget maxTextureSize] >= $widthAndHeight}]} {
            return true
        }
        return false
    }
    

    method toString {} {
        set commonSeps [::CommonSeps::getInstance]
        set stringBuffer [::StringMaker new]
        $stringBuffer append "GL_VERSION: "
        $stringBuffer append [my jget glVersionString]
        $stringBuffer append " GL_SHADING_LANGUAGE_VERSION: "
        $stringBuffer append [my jget glShaderVersionString]
        $stringBuffer append " GL_RENDERER: "
        $stringBuffer append [my jget glRenderer]
        $stringBuffer append " GL_VENDOR: "
        $stringBuffer append [my jget glVendor]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append " Is Accelerated: "
        $stringBuffer append [my jget acceleratedString]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append " VBO Support: "
        $stringBuffer appendboolean [my isVertexBufferObjectSupport]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append " Max Texture Size: "
        $stringBuffer appendint [my jget maxTextureSize]
        $stringBuffer append [$commonSeps jget NEW_LINE]
        $stringBuffer append " GL_EXTENSIONS: "
        try {
            set tokenizer [::Tokenizer new [$commonSeps jget SPACE]]
            set list [$tokenizer getTokensFromString [my jget glExtensions] [::BasicArrayListD new]]
            set size [$list size]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $stringBuffer append [$commonSeps jget NEW_LINE]
                $stringBuffer append [[my jget stringUtil] toString1 [[$list jget objectArray] get $index]]
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            set commonStrings [::CommonStrings::getInstance]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] [$commonStrings jget TOSTRING] $e
        }
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLCapabilities} ::OpenGLCapabilities

namespace eval ::OpenGLCapabilities {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::OpenGLCapabilities new]
        }
        return $instanceValue
    }
    proc staticSet_instance {value} {
        variable instanceValue
        variable instanceSet
        set instanceSet 1
        set instanceValue $value
    }
    proc getInstance {} {
        return [::OpenGLCapabilities::staticGet_instance]
    }
}


