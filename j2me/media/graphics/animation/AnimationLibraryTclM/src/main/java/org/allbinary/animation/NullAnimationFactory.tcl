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
# package org.allbinary.animation
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::Animation}

if {[info object isa class ::NullAnimationFactory]} {
    oo::define ::NullAnimationFactory superclass ::JObject
} else {
oo::class create ::NullAnimationFactory {
    superclass ::JObject
}
}

oo::define ::NullAnimationFactory {
    method initDefaults_NullAnimationFactory {} {
        my jset NULL_ANIMATION {}
        my jset EMPTY_ARRAY {}
    }
    method initFields_NullAnimationFactory {} {
        my jset NULL_ANIMATION [::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 new]
        my jset EMPTY_ARRAY [jarray 0 {} {ClassOrInterfaceType}]
        return
    }
    
    constructor {} {
        my initDefaults_NullAnimationFactory
        next
        my initFields_NullAnimationFactory
    }
    
    

    method getInstance {instanceId} {
        return [my jget NULL_ANIMATION]
    }
    

    method getInstanceAnimation {animationInterface} {
        return [my jget NULL_ANIMATION]
    }
    

    method setInitialScale {scaleProperties} {
    }
}
jregisterclass {org.allbinary.animation.NullAnimationFactory} ::NullAnimationFactory {::AnimationInterfaceFactoryInterface ::ProceduralAnimationInterfaceFactoryInterface}

namespace eval ::NullAnimationFactory {
    variable NULL_NOT_FOR_USE_ANIMATION_FACTORYValue {}
    variable NULL_NOT_FOR_USE_ANIMATION_FACTORYSet 0
    proc staticGet_NULL_NOT_FOR_USE_ANIMATION_FACTORY {} {
        variable NULL_NOT_FOR_USE_ANIMATION_FACTORYValue
        variable NULL_NOT_FOR_USE_ANIMATION_FACTORYSet
        if {!$NULL_NOT_FOR_USE_ANIMATION_FACTORYSet} {
            set NULL_NOT_FOR_USE_ANIMATION_FACTORYSet 1
            set NULL_NOT_FOR_USE_ANIMATION_FACTORYValue [::NullAnimationFactory new]
        }
        return $NULL_NOT_FOR_USE_ANIMATION_FACTORYValue
    }
    proc staticSet_NULL_NOT_FOR_USE_ANIMATION_FACTORY {value} {
        variable NULL_NOT_FOR_USE_ANIMATION_FACTORYValue
        variable NULL_NOT_FOR_USE_ANIMATION_FACTORYSet
        set NULL_NOT_FOR_USE_ANIMATION_FACTORYSet 1
        set NULL_NOT_FOR_USE_ANIMATION_FACTORYValue $value
    }
    variable NULL_ANIMATION_FACTORYValue {}
    variable NULL_ANIMATION_FACTORYSet 0
    proc staticGet_NULL_ANIMATION_FACTORY {} {
        variable NULL_ANIMATION_FACTORYValue
        variable NULL_ANIMATION_FACTORYSet
        if {!$NULL_ANIMATION_FACTORYSet} {
            set NULL_ANIMATION_FACTORYSet 1
            set NULL_ANIMATION_FACTORYValue [::NullAnimationFactory new]
        }
        return $NULL_ANIMATION_FACTORYValue
    }
    proc staticSet_NULL_ANIMATION_FACTORY {value} {
        variable NULL_ANIMATION_FACTORYValue
        variable NULL_ANIMATION_FACTORYSet
        set NULL_ANIMATION_FACTORYSet 1
        set NULL_ANIMATION_FACTORYValue $value
    }
    proc getFactoryInstance {} {
        return [::NullAnimationFactory::staticGet_NULL_ANIMATION_FACTORY]
    }
}

if {[info object isa class ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1]} {
    oo::define ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 superclass ::Animation
} else {
oo::class create ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 {
    superclass ::Animation
}
}

oo::define ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 {
    method initDefaults_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 {} {
    }
    method initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 {} {
        return
    }
        
    constructor {} {
        my initDefaults_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1
            next
            my initFields_NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1
        }
        

        method paintXY {graphics x y} {
        }
}
jregisterclass {org.allbinary.animation.NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1} ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1

namespace eval ::NullAnimationFactory_NullAnimationFactory_Anon_NULL_ANIMATION_1 {
}


