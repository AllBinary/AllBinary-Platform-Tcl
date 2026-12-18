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

if {[info object isa class ::OpenGLConfiguration]} {
    oo::define ::OpenGLConfiguration superclass ::JObject
} else {
oo::class create ::OpenGLConfiguration {
    superclass ::JObject
}
}

oo::define ::OpenGLConfiguration {
    method initDefaults_OpenGLConfiguration {} {
        my variable logUtil commonStrings opengl type imageColor color versionSelector
        set logUtil {}
        set commonStrings {}
        set opengl false
        set type {}
        set imageColor {}
        set color {}
        set versionSelector {}
    }
    method initFields_OpenGLConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset opengl false
        my jset type [[::OpenGLFeatureFactory::getInstance] jget OPENGL_AS_GAME_THREAD]
        my jset imageColor [[::OpenGLFeatureFactory::getInstance] jget IMAGE_COLOR_DEPTH_4444]
        my jset color [[::OpenGLFeatureFactory::getInstance] jget IMAGE_COLOR_DEPTH_4444]
        my jset versionSelector [[::OpenGLFeatureFactory::getInstance] jget OPENGL_AUTO_SELECT]
        return
    }
    
    
    constructor {} {
        my initDefaults_OpenGLConfiguration
        next
        my initFields_OpenGLConfiguration
    }
    

    method write {} {
    }
    

    method init {} {
        my variable logUtil commonStrings
        set features [::Features::getInstance]
        if {[[::ChangedGameFeatureListener::getInstance] isChangedFeature [[::MainFeatureFactory::getInstance] jget STATIC]]} {
            if {[my isOpenGL]} {
                if {[expr {![$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]}]} {
                    $logUtil putF "Turning on OpenGL" [self] [$commonStrings jget INIT]
                    $features addDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]
                    $logUtil putF [string cat "Using OpenGL Type Feature: " [jstr [my getType]]] [self] [$commonStrings jget INIT]
                    $features addDefault [my getType]
                    $logUtil putF [string cat "Using OpenGL ImageColor Feature: " [jstr [my getImageColor]]] [self] [$commonStrings jget INIT]
                    $features addDefault [my getImageColor]
                    $logUtil putF [string cat "Using OpenGL Color Feature: " [jstr [my getColor]]] [self] [$commonStrings jget INIT]
                    $features addDefault [my getColor]
                    $logUtil putF [string cat "Using OpenGL Version Selector Feature: " [jstr [my getVersionSelector]]] [self] [$commonStrings jget INIT]
                    $features addDefault [my getVersionSelector]
                }
            } else {
                $logUtil putF "OpenGL is Off" [self] [$commonStrings jget INIT]
            }
        } else {
            if {[expr {[my isOpenGL] && [expr {![$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]}]}]} {
                ::PreLogUtil::put "OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)" [self] [$commonStrings jget INIT]
            }
        }
        ::PreLogUtil::put [jstr [self]] [self] [$commonStrings jget INIT]
    }
    

    method update {gameFeature colorLocked} {
        set features [::Features::getInstance]
        set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        set modified false
        if {[expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL]}]} {
            if {[$features isFeature $gameFeature]} {
                if {[expr {![my isOpenGL]}]} {
                    my setOpenGL true
                    set modified true
                }
            } else {
                if {[my isOpenGL]} {
                    my setOpenGL false
                    set modified true
                }
            }
        }
        if {[expr {[expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS]}] || [expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_AS_GAME_THREAD]}]}]} {
            if {[$features isFeature $gameFeature]} {
                if {[expr {$gameFeature ne [my getType]}]} {
                    my setType $gameFeature
                    set modified true
                }
            }
        }
        if {[expr {[expr {[expr {$gameFeature eq [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444]}] || [expr {$gameFeature eq [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_565]}]}] || [expr {$gameFeature eq [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_8888]}]}]} {
            if {[$features isFeature $gameFeature]} {
                if {[expr {[my getImageColor] ne $gameFeature}]} {
                    my setImageColor $gameFeature
                    if {$colorLocked} {
                        if {[expr {$gameFeature eq [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444]}]} {
                            my setColor [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_4444]
                        } elseif {[expr {$gameFeature eq [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_565]}]} {
                            my setColor [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_565]
                        } elseif {[expr {$gameFeature eq [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_8888]}]} {
                            my setColor [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_8888]
                        }
                    }
                    set modified true
                }
            }
        }
        if {[expr {[expr {[expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_4444]}] || [expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_565]}]}] || [expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_8888]}]}]} {
            if {[$features isFeature $gameFeature]} {
                if {[expr {[my getColor] ne $gameFeature}]} {
                    my setColor $gameFeature
                    set modified true
                }
            }
        }
        if {[expr {[expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_AUTO_SELECT]}] || [expr {$gameFeature eq [$openGLFeatureFactory jget OPENGL_MINIMUM]}]}]} {
            if {[$features isFeature $gameFeature]} {
                my setVersionSelector $gameFeature
            }
            set modified true
        }
    }
    

    method setOpenGL {opengl} {
        my jset opengl $opengl
    }
    

    method isOpenGL {} {
        return [my jget opengl]
    }
    

    method setImageColor {imageColor} {
        my jset imageColor $imageColor
    }
    

    method getImageColor {} {
        return [my jget imageColor]
    }
    

    method setColor {color} {
        my jset color $color
    }
    

    method getColor {} {
        return [my jget color]
    }
    

    method setVersionSelector {versionSelector} {
        my jset versionSelector $versionSelector
    }
    

    method getVersionSelector {} {
        return [my jget versionSelector]
    }
    

    method setType {type} {
        my jset type $type
    }
    

    method getType {} {
        return [my jget type]
    }
    

    method toString {} {
        set stringBuffer [::StringMaker new]
        set stringUtil [::StringUtil::getInstance]
        $stringBuffer append " isOpenGL: "
        $stringBuffer appendboolean [my isOpenGL]
        $stringBuffer append " VersionSelector: "
        $stringBuffer append [$stringUtil toString1 [my getVersionSelector]]
        $stringBuffer append " Type: "
        $stringBuffer append [$stringUtil toString1 [my getType]]
        $stringBuffer append " Image Color: "
        $stringBuffer append [$stringUtil toString1 [my getImageColor]]
        $stringBuffer append " Color: "
        $stringBuffer append [$stringUtil toString1 [my getColor]]
        return [jstr $stringBuffer]
    }
}
jregisterclass {org.allbinary.graphics.opengles.OpenGLConfiguration} ::OpenGLConfiguration

namespace eval ::OpenGLConfiguration {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [[::NullUtil::getInstance] jget NULL_OBJECT]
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
        if {[expr {[::OpenGLConfiguration::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::OpenGLConfiguration::staticSet_instance [::OpenGLConfiguration new]
        }
        return [::OpenGLConfiguration::staticGet_instance]
    }
}


