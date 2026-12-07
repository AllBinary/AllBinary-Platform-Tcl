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
        my jset logUtil {}
        my jset FILE {}
        my jset commonStrings {}
        my jset tsUtil {}
        my jset opengl false
        my jset type {}
        my jset imageColor {}
        my jset color {}
        my jset versionSelector {}
    }
    method initFields_OpenGLConfiguration {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset FILE "OpenGLConfiguration.dat"
        my jset commonStrings [::CommonStrings::getInstance]
        my jset tsUtil [::TsUtil::getInstance]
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
        try {
            if {[[::FileFactory::getInstance] isFile [my jget FILE]]} {
                my read
            } else {
                my write
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            [my jget logUtil] put [[my jget commonStrings] jget EXCEPTION] [self] [[my jget commonStrings] jget CONSTRUCTOR] $e
        }
    }
    

    method read {} {
        set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
        set fileInputStreamFactory [::FileStreamFactory::getInstance]
        set fileInputStream [$fileInputStreamFactory getFileInputStreamInstance [[::StringUtil::getInstance] jget EMPTY_STRING] [my jget FILE]]
        set dataInputStream [::DataInputStream new $fileInputStream]
        set openGLValue [$dataInputStream readInt]
        if {[expr {$openGLValue == 0}]} {
            my setOpenGL false
        } elseif {[expr {$openGLValue == 1}]} {
            my setOpenGL true
        } else {
            ::error [jexception Exception "Invalid OpenGL Setting"]
        }
        set version [$dataInputStream readUTF]
        if {[expr {[[my jget tsUtil] compareTo $version [[$openGLFeatureFactory jget OPENGL_AUTO_SELECT] getName]] == 0}]} {
            my setVersionSelector [$openGLFeatureFactory jget OPENGL_AUTO_SELECT]
        } elseif {[expr {[[my jget tsUtil] compareTo $version [[$openGLFeatureFactory jget OPENGL_MINIMUM] getName]] == 0}]} {
            my setVersionSelector [$openGLFeatureFactory jget OPENGL_MINIMUM]
        } else {
            ::error [jexception Exception [string cat "OpenGLConfiguration: Error reading version selector: " $version]]
        }
        set type [$dataInputStream readUTF]
        if {[expr {[[my jget tsUtil] compareTo $type [[$openGLFeatureFactory jget OPENGL_AS_GAME_THREAD] getName]] == 0}]} {
            my setType [$openGLFeatureFactory jget OPENGL_AS_GAME_THREAD]
        } elseif {[expr {[[my jget tsUtil] compareTo $type [[$openGLFeatureFactory jget OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS] getName]] == 0}]} {
            my setType [$openGLFeatureFactory jget OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS]
        } else {
            ::error [jexception Exception "OpenGLConfiguration: Error reading image color"]
        }
        set imageColor [$dataInputStream readUTF]
        if {[expr {[[my jget tsUtil] compareTo $imageColor [[$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444] getName]] == 0}]} {
            my setImageColor [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444]
        } elseif {[expr {[[my jget tsUtil] compareTo $imageColor [[$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444] getName]] == 0}]} {
            my setImageColor [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444]
        } elseif {[expr {[[my jget tsUtil] compareTo $imageColor [[$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444] getName]] == 0}]} {
            my setImageColor [$openGLFeatureFactory jget IMAGE_COLOR_DEPTH_4444]
        } else {
            ::error [jexception Exception [string cat "OpenGLConfiguration: Error reading image color: " $imageColor]]
        }
        set color [$dataInputStream readUTF]
        if {[expr {[[my jget tsUtil] compareTo $color [[$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_4444] getName]] == 0}]} {
            my setColor [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_4444]
        } elseif {[expr {[[my jget tsUtil] compareTo $color [[$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_565] getName]] == 0}]} {
            my setColor [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_565]
        } elseif {[expr {[[my jget tsUtil] compareTo $color [[$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_8888] getName]] == 0}]} {
            my setColor [$openGLFeatureFactory jget OPENGL_COLOR_DEPTH_8888]
        } else {
            ::error [jexception Exception [string cat "OpenGLConfiguration: Error reading color: " $color]]
        }
        ::PreLogUtil::put [string cat "Read Configuration: " [my toString]] [self] "read"
    }
    

    method write {} {
        set closeable [::NullCloseable::staticGet_NULL_CLOSEABLE]
        try {
            ::PreLogUtil::put [string cat "Write Configuration: " [my toString]] [self] "write"
            set fileInputStreamFactory [::FileStreamFactory::getInstance]
            set fileOutputStream [$fileInputStreamFactory getFileOutputStreamInstance [[::StringUtil::getInstance] jget EMPTY_STRING] [my jget FILE]]
            set dataOutputStream [::AbDataOutputStream new $fileOutputStream]
            set closeable $dataOutputStream
            if {[my isOpenGL]} {
                $dataOutputStream writeInt 1
            } else {
                $dataOutputStream writeInt 0
            }
            $dataOutputStream writeUTF [[my getVersionSelector] getName]
            $dataOutputStream writeUTF [[my getType] getName]
            $dataOutputStream writeUTF [[my getImageColor] getName]
            $dataOutputStream writeUTF [[my getColor] getName]
            $dataOutputStream flush
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        } finally {
            [::StreamUtil::getInstance] close $closeable
        }
    }
    

    method init {} {
        set features [::Features::getInstance]
        if {[[::ChangedGameFeatureListener::getInstance] isChangedFeature [[::MainFeatureFactory::getInstance] jget STATIC]]} {
            set openGLFeatureFactory [::OpenGLFeatureFactory::getInstance]
            if {[my isOpenGL]} {
                if {[expr {[expr {[$features isFeature [$openGLFeatureFactory jget OPENGL_2D]] || [$features isFeature [$openGLFeatureFactory jget OPENGL_3D]]}] || [$features isFeature [$openGLFeatureFactory jget OPENGL_2D_AND_3D]]}]} {
                    if {[expr {![$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]}]} {
                        [my jget logUtil] putF "Turning on OpenGL as Default" [self] [[my jget commonStrings] jget INIT]
                        $features addDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]
                        [my jget logUtil] putF [string cat "Using OpenGL Type Feature: " [jstr [my getType]]] [self] [[my jget commonStrings] jget INIT]
                        $features addDefault [my getType]
                        [my jget logUtil] putF [string cat "Using OpenGL ImageColor Feature: " [jstr [my getImageColor]]] [self] [[my jget commonStrings] jget INIT]
                        $features addDefault [my getImageColor]
                        [my jget logUtil] putF [string cat "Using OpenGL Color Feature: " [jstr [my getColor]]] [self] [[my jget commonStrings] jget INIT]
                        $features addDefault [my getColor]
                        [my jget logUtil] putF [string cat "Using OpenGL Version Selector Feature: " [jstr [my getVersionSelector]]] [self] [[my jget commonStrings] jget INIT]
                        $features addDefault [my getVersionSelector]
                    }
                } else {
                    [my jget logUtil] putF "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" [self] [[my jget commonStrings] jget INIT]
                }
            } else {
                [my jget logUtil] putF "OpenGL is Off" [self] [[my jget commonStrings] jget INIT]
            }
        } else {
            if {[expr {[my isOpenGL] && [expr {![$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]}]}]} {
                ::PreLogUtil::put "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" [self] [[my jget commonStrings] jget INIT]
            }
        }
        ::PreLogUtil::put [my toString] [self] [[my jget commonStrings] jget INIT]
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
        if {$modified} {
            my write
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
        return [$stringBuffer toString]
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


