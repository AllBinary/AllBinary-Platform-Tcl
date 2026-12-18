# Generated Code Do Not Modify
# package org.allbinary.game.input

if {[info object isa class ::PlatformKeyFactory]} {
    oo::define ::PlatformKeyFactory superclass ::JObject
} else {
oo::class create ::PlatformKeyFactory {
    superclass ::JObject
}
}

oo::define ::PlatformKeyFactory {
    method initDefaults_PlatformKeyFactory {} {
        my variable androidKeyFactory
        set androidKeyFactory {}
    }
    method initFields_PlatformKeyFactory {} {
        my jset androidKeyFactory [::ActivityFractureControllerUtilFactory::getInstance]
        return
    }

    constructor {} {
        my initDefaults_PlatformKeyFactory
        next
        my initFields_PlatformKeyFactory
    }
    
    

    method getString {keyCode} {
        return [::AndroidGameKey::getString $keyCode]
    }
    

    method isSubmission {input} {
        return [[my jget androidKeyFactory] isSubmission $input]
    }
    

    method isDelete {input} {
        return [[my jget androidKeyFactory] isDelete $input]
    }
    

    method isBackSpace {input} {
        return [[my jget androidKeyFactory] isBackSpace $input]
    }
    

    method isLeft {input} {
        return [[my jget androidKeyFactory] isLeft $input]
    }
    

    method isRight {input} {
        return [[my jget androidKeyFactory] isRight $input]
    }
    

    method isUp {input} {
        return [[my jget androidKeyFactory] isUp $input]
    }
    

    method isDown {input} {
        return [[my jget androidKeyFactory] isDown $input]
    }
    

    method isEnter {input} {
        return [[my jget androidKeyFactory] isEnter $input]
    }
}
jregisterclass {org.allbinary.game.input.PlatformKeyFactory} ::PlatformKeyFactory

namespace eval ::PlatformKeyFactory {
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
        if {[expr {[::PlatformKeyFactory::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::PlatformKeyFactory::staticSet_instance [::PlatformKeyFactory new]
        }
        return [::PlatformKeyFactory::staticGet_instance]
    }
}


