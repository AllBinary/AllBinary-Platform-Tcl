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
# package org.allbinary.logic.visual.transform.generator

if {[info object isa class ::TransformsGeneratorUtil]} {
    oo::define ::TransformsGeneratorUtil superclass ::JObject
} else {
oo::class create ::TransformsGeneratorUtil {
    superclass ::JObject
}
}

oo::define ::TransformsGeneratorUtil {
    method initDefaults_TransformsGeneratorUtil {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformsGeneratorUtil {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformsGeneratorUtil
        next
        my initFields_TransformsGeneratorUtil
    }
    
    method generateComponentsFromObjectConfig {args} {
        if {[llength $args] == 3} {
            lassign $args abeClientInformation transformInfoInterface group
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Started Group: " $group] [self] "generateComponentsFromObjectConfig(2)"
        }
        set transformInfoObjectConfigInterface [$transformInfoInterface getObjectConfigInterface]
        set result [my generateComponentsFromObjectConfig $abeClientInformation $transformInfoObjectConfigInterface $transformInfoInterface $group]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "End Group: " $group] [self] "generateComponentsFromObjectConfig(2)"
        }
        return $result
            return
        }
        if {[llength $args] == 4} {
            lassign $args abeClientInformation transformInfoObjectConfigInterface transformInfoInterface group
        my variable logUtil
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Started Group: " $group] [self] "generateComponentsFromObjectConfig()"
        }
        set transformInfoObjectConfigComponentVector [$transformInfoObjectConfigInterface getTransformsGroup $group]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set stringBuffer [::StringMaker new]
            $stringBuffer append "Processing "
            $stringBuffer appendint [$transformInfoObjectConfigComponentVector size]
            $stringBuffer append " Components Group: "
            $stringBuffer append $group
            $logUtil putF [jstr $stringBuffer] [self] "generateComponentsFromObjectConfig()"
        }
        if {[expr {[$transformInfoObjectConfigComponentVector size] < 1}]} {
            ::error [jexception Exception "No Pages Generated For Template."]
        }
        set size [$transformInfoObjectConfigComponentVector size]
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set transformInfoObjectConfigComponent [$transformInfoObjectConfigComponentVector get $index]
            [::TransformGeneratorUtil::getInstance] generate $abeClientInformation $transformInfoObjectConfigComponent $transformInfoInterface
        }
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            $logUtil putF [string cat "Done Group: " $group] [self] "generateComponentsFromObjectConfig()"
        }
        set stringBuffer [::StringMaker new]
        $stringBuffer append "<!-- Generated all template views successfully for View: "
        $stringBuffer append [$transformInfoInterface getName]
        $stringBuffer append "-->"
        return [jstr $stringBuffer]
            return
        }
        return [next {*}$args]
    }
    
}
jregisterclass {org.allbinary.logic.visual.transform.generator.TransformsGeneratorUtil} ::TransformsGeneratorUtil

namespace eval ::TransformsGeneratorUtil {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformsGeneratorUtil new]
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
        return [::TransformsGeneratorUtil::staticGet_instance]
    }
}


