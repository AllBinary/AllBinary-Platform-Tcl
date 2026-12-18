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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

if {[info object isa class ::TransformInfoObjectConfigGeneratorFactory]} {
    oo::define ::TransformInfoObjectConfigGeneratorFactory superclass ::JObject
} else {
oo::class create ::TransformInfoObjectConfigGeneratorFactory {
    superclass ::JObject
}
}

oo::define ::TransformInfoObjectConfigGeneratorFactory {
    method initDefaults_TransformInfoObjectConfigGeneratorFactory {} {
        my variable logUtil
        set logUtil {}
    }
    method initFields_TransformInfoObjectConfigGeneratorFactory {} {
        my jset logUtil [::LogUtil::getInstance]
        return
    }
    
    
    constructor {} {
        my initDefaults_TransformInfoObjectConfigGeneratorFactory
        next
        my initFields_TransformInfoObjectConfigGeneratorFactory
    }
    

    method getInstance {transformInfoInterface} {
        set type [[$transformInfoInterface getObjectConfigInterface] getOutputTypeName]
        if {[[::LogConfigTypes::staticGet_LOGGING] contains [[::LogConfigTypeFactory::getInstance] jget VIEW]]} {
            set commonStrings [::CommonStrings::getInstance]
            [my jget logUtil] putF [string cat "Generating Instance for type: " $type] [self] [$commonStrings jget GET_INSTANCE]
        }
        if {[expr {[expr {[expr {$type eq {}}] || [expr {[jcompareto $type [[::InputOutputTypeData::getInstance] jget RESPONSE]] == 0}]}] || [$transformInfoInterface isChild]}]} {
            return [::BasicGenerator new]
        } elseif {[expr {[jcompareto $type [[::InputOutputTypeData::getInstance] jget FILE]] == 0}]} {
            return [::StoreFileGenerator new $transformInfoInterface]
        } else {
            ::error [jexception Exception "No Such TransformInfoObjectConfigGenerator Type"]
        }
    }
}
jregisterclass {org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory} ::TransformInfoObjectConfigGeneratorFactory {::TransformInfoObjectConfigGeneratorFactoryInterface}

namespace eval ::TransformInfoObjectConfigGeneratorFactory {
    variable instanceValue {}
    variable instanceSet 0
    proc staticGet_instance {} {
        variable instanceValue
        variable instanceSet
        if {!$instanceSet} {
            set instanceSet 1
            set instanceValue [::TransformInfoObjectConfigGeneratorFactory new]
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
        return [::TransformInfoObjectConfigGeneratorFactory::staticGet_instance]
    }
}


