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
# package org.allbinary.game.configuration.persistance
apply {{names} {foreach name $names {if {![info object isa class $name]} {error "superclass $name is not defined yet"}}}} {::BasicPersitance}

if {[info object isa class ::KeyValuePersistance]} {
    oo::define ::KeyValuePersistance superclass ::BasicPersitance
} else {
oo::class create ::KeyValuePersistance {
    superclass ::BasicPersitance
}
}

oo::define ::KeyValuePersistance {
    method initDefaults_KeyValuePersistance {} {
        my variable tsUtil
        set tsUtil {}
    }
    method initFields_KeyValuePersistance {} {
        my jset tsUtil [::TsUtil::getInstance]
        return
    }
    
    constructor {recordId} {
        my initDefaults_KeyValuePersistance
        next $recordId
        my initFields_KeyValuePersistance
    }
    
    method loadAll {args} {
        if {[llength $args] == 1} {
            lassign $args abeClientInformation
        my loadAllSize $abeClientInformation 1
            return
        }
        return [next {*}$args]
    }
    

    method loadAllSize {abeClientInformation size} {
        set recordStore [::NullRecordStore::staticGet_NULL_RECORD_STORE]
        try {
            set recordStore [::RecordStore::openRecordStore [my getRecordId $abeClientInformation] true]
            set recordEnum [$recordStore enumerateRecords [::NullRecordFilter::staticGet_NULL_RECORD_FILTER] [::NullRecordComparator::staticGet_NULL_RECORD_COMPARATOR] true]
            set hashtable {}
            set name {}
            set value {}
            set smallIntegerSingletonFactory [::SmallIntegerSingletonFactory::getInstance]
            set stringBuffer [::StringMaker new]
            set recordAsBytes {}
            set byteArrayInputStream {}
            set inputStream {}
            while {[$recordEnum hasNextElement]} {
                set id [$recordEnum nextRecordId]
                $stringBuffer delete 0 [$stringBuffer length]
                [my jget logUtil] putF [jstr [[$stringBuffer append [[my jget persistanceStrings] jget LOADING_ID]] appendint $id]] [self] [[my jget persistanceStrings] jget LOAD_ALL]
                set recordAsBytes [[my jget tsUtil] getRecord $recordStore $id]
                if {[expr {$recordAsBytes ne {}}]} {
                    set byteArrayInputStream [::ByteArrayInputStream new $recordAsBytes]
                    set inputStream [::DataInputStream new $byteArrayInputStream]
                    set hashtable [::ABHashtable new]
                    for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                        set name [$inputStream readUTF]
                        $inputStream readUTF
                        set value [$inputStream readUTF]
                        $hashtable put $name $value
                    }
                    [my jget valueList] add $hashtable
                    [my jget idList] add [$smallIntegerSingletonFactory getAt $id]
                }
            }
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        } finally {
            if {[expr {$recordStore ne {}}]} {
                ::PreLogUtil::put [[my jget persistanceStrings] jget CLOSING_RECORDSTORE] [self] [[my jget persistanceStrings] jget LOAD_ALL]
                $recordStore closeRecordStore
            }
        }
    }
    
    method save {args} {
        if {[llength $args] == 2} {
            lassign $args abeClientInformation hashtable
        set recordStore [::NullRecordStore::staticGet_NULL_RECORD_STORE]
        try {
            [my jget logUtil] putF [jstr [[[::StringMaker new] append [[my jget persistanceStrings] jget SAVING]] append [[::StringUtil::getInstance] toString1 $hashtable]]] [self] [[my jget commonStrings] jget SAVE]
            set recordStore [::RecordStore::openRecordStore [my getRecordId $abeClientInformation] true]
            set byteArrayOutputStream [::ByteArrayOutputStream new]
            set outputStream [::DataOutputStream new $byteArrayOutputStream]
            set value {}
            set commonSeps [::CommonSeps::getInstance]
            set objectArray [[::HashtableUtil::getInstance] getKeysAsArray $hashtable]
            set anyType {}
            set size [$objectArray length]
            for {set index 0} {[expr {$index < $size}]} {jpostincr index 1} {
                $outputStream writeUTF [$objectArray get $index]
                $outputStream writeUTF [$commonSeps jget EQUALS]
                set anyType [$objectArray get $index]
                set value [$hashtable get $anyType]
                $outputStream writeUTF $value
            }
            set tsUtil [::TsUtil::getInstance]
            set savedGameBytes [$tsUtil getByteArray [jstr $byteArrayOutputStream]]
            $recordStore addRecord $savedGameBytes 0 [$savedGameBytes length]
        } on error {e jcatchOptions} {
            set e [jcaughtThrowable $e $jcatchOptions]
            ::error $e
        } finally {
            if {[expr {$recordStore ne {}}]} {
                ::PreLogUtil::put [[my jget persistanceStrings] jget CLOSING_RECORDSTORE] [self] [[my jget commonStrings] jget SAVE]
                $recordStore closeRecordStore
            }
        }
            return
        }
        return [next {*}$args]
    }
    

    method get {index} {
        set hashtable [[[my jget valueList] jget objectArray] get $index]
        return $hashtable
    }
}
jregisterclass {org.allbinary.game.configuration.persistance.KeyValuePersistance} ::KeyValuePersistance

namespace eval ::KeyValuePersistance {
}


