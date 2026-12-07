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
# package org.allbinary.image

if {[info object isa class ::ChoiceGroupImageUtil]} {
    oo::define ::ChoiceGroupImageUtil superclass ::JObject
} else {
oo::class create ::ChoiceGroupImageUtil {
    superclass ::JObject
}
}

oo::define ::ChoiceGroupImageUtil {
    method initDefaults_ChoiceGroupImageUtil {} {
    }
    method initFields_ChoiceGroupImageUtil {} {
        return
    }

    constructor {} {
        my initDefaults_ChoiceGroupImageUtil
        next
        my initFields_ChoiceGroupImageUtil
    }
    
    

    method init {} {
        set features [::Features::getInstance]
        set choiceGroupFactory [::ChoiceGroupImageFactory::getInstance]
        set imageArray [$choiceGroupFactory getImageArray]
        if {[$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]} {
            set preResourceImageUtil [::PreResourceImageUtil::getInstance]
            set size [$imageArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $imageArray set $index [$preResourceImageUtil encapsulate [$imageArray get $index]]
            }
            $choiceGroupFactory init $imageArray
        }
    }
    
    method update {args} {
        if {[llength $args] == 1 && [joverload $args {GL}]} {
            lassign $args gl
        set features [::Features::getInstance]
        set choiceGroupFactory [::ChoiceGroupImageFactory::getInstance]
        set imageArray [$choiceGroupFactory getImageArray]
        if {[$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]} {
            set preResourceImageUtil [::PreResourceImageUtil::getInstance]
            set size [$imageArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $preResourceImageUtil updateGL $gl [$imageArray get $index]
            }
        }
        $choiceGroupFactory init $imageArray
            return
        }
        if {[llength $args] == 1 && [joverload $args {Graphics}]} {
            lassign $args graphics
        set features [::Features::getInstance]
        set choiceGroupFactory [::ChoiceGroupImageFactory::getInstance]
        set imageArray [$choiceGroupFactory getImageArray]
        if {[$features isDefault [[::OpenGLFeatureFactory::getInstance] jget OPENGL]]} {
            set preResourceImageUtil [::PreResourceImageUtil::getInstance]
            set size [$imageArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $preResourceImageUtil update $graphics [$imageArray get $index]
            }
        }
        $choiceGroupFactory init $imageArray
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.image.ChoiceGroupImageUtil} ::ChoiceGroupImageUtil

namespace eval ::ChoiceGroupImageUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::ChoiceGroupImageUtil new]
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
        return [::ChoiceGroupImageUtil::staticGet_instance]
    }
}


