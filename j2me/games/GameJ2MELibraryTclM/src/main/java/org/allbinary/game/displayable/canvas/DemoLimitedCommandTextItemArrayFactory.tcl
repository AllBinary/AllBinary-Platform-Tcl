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
# package org.allbinary.game.displayable.canvas

if {[info object isa class ::DemoLimitedCommandTextItemArrayFactory]} {
    oo::define ::DemoLimitedCommandTextItemArrayFactory superclass ::JObject
} else {
oo::class create ::DemoLimitedCommandTextItemArrayFactory {
    superclass ::JObject
}
}

oo::define ::DemoLimitedCommandTextItemArrayFactory {
    method initDefaults_DemoLimitedCommandTextItemArrayFactory {} {
        my variable commandTextItemArrayFactory
        set commandTextItemArrayFactory {}
    }
    method initFields_DemoLimitedCommandTextItemArrayFactory {} {
        my jset commandTextItemArrayFactory [::CommandTextItemArrayFactory new [::LimitCommandsVisitor new]]
        return
    }

    constructor {} {
        my initDefaults_DemoLimitedCommandTextItemArrayFactory
        next
        my initFields_DemoLimitedCommandTextItemArrayFactory
    }
    
    

    method getCommandTextItemArrayFactory {} {
        return [my jget commandTextItemArrayFactory]
    }
}
jregisterclass {org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory} ::DemoLimitedCommandTextItemArrayFactory

namespace eval ::DemoLimitedCommandTextItemArrayFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::DemoLimitedCommandTextItemArrayFactory new]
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
        return [::DemoLimitedCommandTextItemArrayFactory::staticGet_instance]
    }
}


