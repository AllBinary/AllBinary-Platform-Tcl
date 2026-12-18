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
# package org.allbinary.game.input.mapping

#GameInputNoPersistanceLibrary
if {[info object isa class ::PersistentInputMapping]} {
    oo::define ::PersistentInputMapping superclass ::JObject
} else {
oo::class create ::PersistentInputMapping {
    superclass ::JObject
}
}

oo::define ::PersistentInputMapping {
    method initDefaults_PersistentInputMapping {} {
        my variable logUtil commonStrings enumerationUtil inputMapping inputMappingEventListenerInterface inputPersistance inputMappingEvent
        set logUtil {}
        set commonStrings {}
        set enumerationUtil {}
        set inputMapping {}
        set inputMappingEventListenerInterface {}
        set inputPersistance {}
        set inputMappingEvent {}
    }
    method initFields_PersistentInputMapping {} {
        my jset logUtil [::LogUtil::getInstance]
        my jset commonStrings [::CommonStrings::getInstance]
        my jset enumerationUtil [::EnumerationUtil::getInstance]
        my jset inputMapping [::InputToGameKeyMapping new]
        my jset inputMappingEventListenerInterface [::NullInputMappingEventListener::staticGet_NULL_INPUT_MAPPING_EVENT_LISTENER]
        
        my jset inputMappingEvent [::InputMappingEvent new [self]]
        return
    }
    
    
    constructor {name} {
        my initDefaults_PersistentInputMapping
        next
        my initFields_PersistentInputMapping
        my jset inputPersistance [::InputPersistance new $name]
    }
    

    method getTotalMapped {} {
        return [[[my getInputMapping] getHashtable] size]
    }
    

    method isDefaultNew {} {
        return false
    }
    

    method getDefault {} {
        return [::InputToGameKeyMapping::getNullInstance]
    }
    

    method setDefault {abeClientInformation} {
        [my getInputMapping] removeAll
        [my getInputMapping] addMapping [my getDefault]
        my save $abeClientInformation
    }
    

    method update {abeClientInformation} {
        [my jget inputPersistance] deleteAll $abeClientInformation
        my save $abeClientInformation
    }
    

    method save {abeClientInformation} {
        my variable inputMappingEvent
        [my jget inputPersistance] save $abeClientInformation [[my getInputMapping] getHashtable]
        $inputMappingEvent setInputToGameKeyMapping [my getInputMapping]
        if {[expr {[my getInputMappingEventListenerInterface] ne {}}]} {
            [my getInputMappingEventListenerInterface] onInputMappingEvent $inputMappingEvent
        }
    }
    

    method init {abeClientInformation} {
        my variable logUtil commonStrings enumerationUtil inputPersistance
        $logUtil putF [$commonStrings jget START] [self] [$commonStrings jget INIT]
        try {
            $inputPersistance loadAll $abeClientInformation
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::PreLogUtil::putOE [$commonStrings jget EXCEPTION] [self] [$commonStrings jget INIT] $e
            $inputPersistance deleteRecoreStore $abeClientInformation
            my setDefault $abeClientInformation
            $inputPersistance loadAll $abeClientInformation
        }
        set list [$inputPersistance getList]
        set totalMappedTo 0
        set size [$list size]
        set hashtable {}
        set enumeration {}
        set mappedToInput {}
        set gameActionInput {}
        for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
            set hashtable [[$list jget objectArray] get $index]
            set enumeration [$hashtable keys]
            while {[$enumerationUtil hasMoreElements $enumeration]} {
                set mappedToInput [$enumerationUtil nextElement $enumeration]
                set gameActionInput [$hashtable get $mappedToInput]
                jpostincr totalMappedTo 1
                [my getInputMapping] add $gameActionInput $mappedToInput
            }
        }
        set stringBuffer [::StringMaker new]
        $stringBuffer append "End - Total Loaded Keys Mapped: "
        $stringBuffer appendint [my getTotalMapped]
        $stringBuffer append " to: "
        $stringBuffer appendint $totalMappedTo
        $logUtil putF [jstr $stringBuffer] [self] [$commonStrings jget INIT]
    }
    

    method setInputMappingEventListenerInterface {inputMappingEventListenerInterface} {
        my jset inputMappingEventListenerInterface $inputMappingEventListenerInterface
    }
    

    method getInputMappingEventListenerInterface {} {
        return [my jget inputMappingEventListenerInterface]
    }
    

    method getInputMapping {} {
        return [my jget inputMapping]
    }
    

    method isDelete {input} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
    

    method isSystemInput {input} {
        ::error [jexception Exception [[my jget commonStrings] jget NOT_IMPLEMENTED]]
    }
}
jregisterclass {org.allbinary.game.input.mapping.PersistentInputMapping} ::PersistentInputMapping

namespace eval ::PersistentInputMapping {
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
    proc getNullInstance {} {
        if {[expr {[::PersistentInputMapping::staticGet_instance] eq [[::NullUtil::getInstance] jget NULL_OBJECT]}]} {
            ::PersistentInputMapping::staticSet_instance [::PersistentInputMapping new [[::GamePersistanceStrings::getInstance] jget SAVED_INPUT_CONFIGURATION_RECORD_ID]]
        }
        return [::PersistentInputMapping::staticGet_instance]
    }
}


