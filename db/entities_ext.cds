namespace shared_types.db.entities_ext;
/***************************************************************
****************************************************************
****************************************************************
Entities
****************************************************************
****************************************************************
****************************************************************/

// using {shared_types.db.types_ext as types_ext} from './types_ext';
using {shared_types.db.enumerations_ext as enums_ext} from './enumerations_ext';
// using {sap} from '@sap/cds/common';
// using {cuid} from '@sap/cds/common';

entity Destination {
  key DestinationId          : Integer not null;
      DestinationName        : String;
      DestinationUrl         : String;
      DestinationType        : enums_ext.DestinationType;
      DestinationStatus      : enums_ext.DestinationStatus;
      MemberFirstName        : String;
      MemberLastName         : String;
      MemberKey              : String;

      // @odata.Precision: 0
      // @odata.Type     : 'Edm.DateTimeOffset'
      OriginalEntryTimestamp : Timestamp;

      // @odata.Precision: 0
      // @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp  : Timestamp;
      FullNSP                : Boolean not null;
};

entity TestEntity {
  key DestinationId   : Integer not null;
      DestinationType : enums_ext.DestinationType;
};

entity Member {
  key MemberKey                   : String not null;
      MemberSocialMedia           : Composition of many SocialMedia
                                      on MemberSocialMedia.ResourceRecordKey = MemberKey;
      MemberLanguages             : many enums_ext.MemberLanguages;
      MemberDesignation           : many enums_ext.MemberDesignation;
      Media                       : Composition of many Media
                                      on Media.ResourceRecordKey = MemberKey;
      MemberMlsId                 : String;
      OfficeKey                   : String;
      OfficeNationalAssociationId : String;
      JobTitle                    : String;
      MemberAORKey                : String;
      MemberAddress1              : String;
      MemberAddress2              : String;
      MemberFax                   : String;
      MemberFirstName             : String;
      MemberLastName              : String;
      MemberMiddleName            : String;
      MemberNamePrefix            : String;
      MemberNameSuffix            : String;
      MemberNationalAssociationId : String;
      MemberNickname              : String;
      MemberOfficePhone           : String;
      MemberOfficePhoneExt        : String;
      MemberPostalCode            : String;
      MemberPager                 : String;
      MemberTollFreePhone         : String;

      // @odata.Precision: 0
      // @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp       : Timestamp;

      // @odata.Precision: 0
      // @odata.Type     : 'Edm.DateTimeOffset'
      OriginalEntryTimestamp      : Timestamp;
      MemberCity                  : String;
      MemberAOR                   : enums_ext.AOR;
      MemberCountry               : enums_ext.Country;
      MemberStateOrProvince       : enums_ext.StateOrProvince;
      MemberStatus                : enums_ext.MemberStatus;
      MemberType                  : enums_ext.MemberType;
      MemberEmailYN               : Boolean;
};

// entity MemberPropertyHelp as
//   projection on Member {
//     key MemberKey,
//         MemberFirstName,
//         MemberLastName,
//         MemberMiddleName,
//         MemberNamePrefix,
//         MemberNameSuffix,

//   };


entity Media {
  key MediaKey              : String not null;
  key ResourceRecordKey     : String not null;
      LongDescription       : String;
      MediaURL              : String;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp : Timestamp;
      Order                 : Integer;
      PreferredPhotoYN      : Boolean;
      ResourceRecordId      : String;
      ResourceName          : enums_ext.ResourceName;
      MediaCategory         : enums_ext.MediaCategory;
};

entity SocialMedia {
  key SocialMediaUrlOrId    : String not null;
  key SocialMediaKey        : String not null;
  key ResourceRecordKey     : String not null;
      SocialMediaType       : enums_ext.SocialMediaType not null;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp : DateTime not null;
      ResourceName          : enums_ext.ResourceName not null;
};


// actions {
//   function MemberReplication(
//     bindingParameter : many $self,
//     DestinationId : Integer default null
//   ) returns many realtor_ddf.MemberIdentifier;
// };

entity MemberIdentifier {
  key MemberKey             : String not null;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp : Timestamp;
};

entity Office {
  key OfficeKey                         : String not null;
      OfficeSocialMedia                 : Association to many SocialMedia
                                            on OfficeSocialMedia.ResourceRecordKey = OfficeKey;
      Media                             : Association to many Media
                                            on Media.ResourceRecordKey = OfficeKey;
      OfficeMlsId                       : String;
      OfficeAORKey                      : String;
      OfficeNationalAssociationId       : String;
      FranchiseNationalAssociationId    : String;
      OfficeBrokerNationalAssociationId : String;
      OfficeAddress1                    : String;
      OfficeAddress2                    : String;
      OfficeCity                        : String;
      OfficeFax                         : String;
      OfficeName                        : String;
      OfficePhone                       : String;
      OfficePhoneExt                    : String;
      OfficePostalCode                  : String;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp             : Timestamp;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      OriginalEntryTimestamp            : Timestamp;
      OfficeType                        : enums_ext.OfficeType;
      OfficeStateOrProvince             : enums_ext.StateOrProvince;
      OfficeAOR                         : enums_ext.AOR;
      OfficeStatus                      : enums_ext.OfficeStatus;
      OfficeCountry                     : enums_ext.Country;
};
// actions {
//   function OfficeReplication(
//     bindingParameter : many $self,
//     DestinationId : Integer default null
//   ) returns many realtor_ddf.OfficeIdentifier;
// };

// entity OfficePropertyHelp as
//   projection on Office {
//     key OfficeKey,
//         OfficeName
//   }

entity OfficeIdentifier {
  key OfficeKey             : String not null;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp : Timestamp;
};

entity OpenHouse {
  key OpenHouseKey           : String not null;
      OpenHouseStartTime     : Time;
      OpenHouseEndTime       : Time;
      ListingKey             : String;
      ListingId              : String;
      OpenHouseDate          : Date;
      OpenHouseRemarks       : String;
      OpenHouseType          : enums_ext.OpenHouseType;
      OpenHouseStatus        : enums_ext.OpenHouseStatus;
      LivestreamOpenHouseURL : String;
};

entity Property {
  key ListingKey                     : String not null;
      Media                          : Composition of many Media
                                         on Media.ResourceRecordKey = ListingKey;
      ListOfficeKey                  : String not null;
      AvailabilityDate               : Date;
      PropertySubType                : enums_ext.PropertySubType;
      DocumentsAvailable             : many enums_ext.DocumentsAvailable;
      LeaseAmount                    : Decimal;
      LeaseAmountFrequency           : enums_ext.FeeFrequency;
      BusinessType                   : many enums_ext.BusinessType;
      LeasePerUnit                   : enums_ext.LotSizeUnits;
      PricePerUnit                   : enums_ext.LotSizeUnits;
      WaterBodyName                  : String;
      View                           : many enums_ext.View;
      NumberOfBuildings              : Integer;
      NumberOfUnitsTotal             : Integer;
      LotFeatures                    : many enums_ext.LotFeatures;
      LotSizeArea                    : Decimal;
      LotSizeDimensions              : String;
      LotSizeUnits                   : enums_ext.LotSizeUnits;
      PoolFeatures                   : many enums_ext.PoolFeatures;
      RoadSurfaceType                : many enums_ext.RoadSurfaceType;
      CurrentUse                     : many enums_ext.CurrentUse;
      PossibleUse                    : many enums_ext.PossibleUse;
      AnchorsCoTenants               : String;
      WaterfrontFeatures             : many enums_ext.WaterfrontFeatures;
      CommunityFeatures              : many enums_ext.CommunityFeatures;
      FrontageLengthNumeric          : Decimal;
      FrontageLengthNumericUnits     : enums_ext.LinearUnits;
      Fencing                        : many enums_ext.Fencing;
      Appliances                     : many enums_ext.Appliances;
      OtherEquipment                 : many enums_ext.OtherEquipment;
      SecurityFeatures               : many enums_ext.SecurityFeatures;
      TotalActualRent                : Decimal;
      ExistingLeaseType              : many enums_ext.ExistingLeaseType;
      AssociationFee                 : Decimal;
      AssociationFeeFrequency        : enums_ext.FeeFrequency;
      AssociationName                : String;

      AssociationFeeIncludes         : many enums_ext.AssociationFeeIncludes;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      OriginalEntryTimestamp         : Timestamp;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp          : Timestamp;
      ListingId                      : String;
      InternetEntireListingDisplayYN : Boolean;

      StandardStatus                 : enums_ext.StandardStatus;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      StatusChangeTimestamp          : Timestamp;
      PublicRemarks                  : String;
      ListPrice                      : Decimal;
      Inclusions                     : String;
      CoListOfficeKey                : String;
      CoListOfficeKey2               : String;
      CoListOfficeKey3               : String;
      CoListAgentKey                 : String;
      CoListAgentKey2                : String;
      CoListAgentKey3                : String;
      ListAgentKey                   : String;
      InternetAddressDisplayYN       : Boolean;
      ListingURL                     : String;
      OriginatingSystemName          : String;
      PhotosCount                    : Integer;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      PhotosChangeTimestamp          : Timestamp;
      CommonInterest                 : enums_ext.CommonInterest;
      ListAOR                        : enums_ext.AOR;
      ListAORKey                     : String;
      UnparsedAddress                : String;
      PostalCode                     : String;
      SubdivisionName                : String;
      StateOrProvince                : enums_ext.StateOrProvince;
      StreetDirPrefix                : enums_ext.StreetDir;
      StreetDirSuffix                : enums_ext.StreetDir;
      StreetName                     : String;
      StreetNumber                   : String;
      StreetSuffix                   : enums_ext.StreetSuffix;
      UnitNumber                     : String;
      Country                        : enums_ext.Country;
      City                           : String;
      Directions                     : String;
      Latitude                       : Decimal;
      Longitude                      : Decimal;
      CityRegion                     : String;
      MapCoordinateVerifiedYN        : Boolean;
      GeocodeManualYN                : Boolean;
      ParkingTotal                   : Integer;
      YearBuilt                      : Integer;
      BathroomsPartial               : Integer;
      BathroomsTotalInteger          : Integer;
      BedroomsTotal                  : Integer;
      BuildingAreaTotal              : Decimal;
      BuildingAreaUnits              : enums_ext.AreaUnits;
      BuildingFeatures               : many enums_ext.BuildingFeatures;
      AboveGradeFinishedArea         : Decimal;
      AboveGradeFinishedAreaUnits    : enums_ext.AreaUnits;
      AboveGradeFinishedAreaSource   : enums_ext.SquareFootageSource;
      AboveGradeFinishedAreaMinimum  : Decimal;
      AboveGradeFinishedAreaMaximum  : Decimal;
      BelowGradeFinishedArea         : Decimal;
      BelowGradeFinishedAreaUnits    : enums_ext.AreaUnits;
      BelowGradeFinishedAreaSource   : enums_ext.SquareFootageSource;
      BelowGradeFinishedAreaMinimum  : Decimal;
      BelowGradeFinishedAreaMaximum  : Decimal;
      LivingArea                     : Decimal;
      LivingAreaUnits                : enums_ext.AreaUnits;
      LivingAreaSource               : enums_ext.SquareFootageSource;
      LivingAreaMinimum              : Decimal;
      LivingAreaMaximum              : Decimal;
      FireplacesTotal                : Integer;
      FireplaceYN                    : Boolean;
      FireplaceFeatures              : many enums_ext.FireplaceFeatures;
      ArchitecturalStyle             : many enums_ext.ArchitecturalStyle;
      Heating                        : many enums_ext.Heating;
      FoundationDetails              : many enums_ext.FoundationDetails;
      Basement                       : many enums_ext.Basement;
      ExteriorFeatures               : many enums_ext.ExteriorFeatures;
      Flooring                       : many enums_ext.Flooring;
      ParkingFeatures                : many enums_ext.ParkingFeatures;
      Cooling                        : many enums_ext.Cooling;
      PropertyCondition              : many enums_ext.PropertyCondition;
      Roof                           : many enums_ext.Roof;
      ConstructionMaterials          : many enums_ext.ConstructionMaterials;
      Rooms                          : Composition of many PropertyRoom
                                         on Rooms.ListingKey = ListingKey;
      Stories                        : Decimal;
      PropertyAttachedYN             : Boolean;
      AccessibilityFeatures          : many enums_ext.AccessibilityFeatures;
      BedroomsAboveGrade             : Integer;
      BedroomsBelowGrade             : Integer;
      Zoning                         : String;
      ZoningDescription              : String;
      TaxAnnualAmount                : Decimal;
      TaxBlock                       : String;
      TaxLot                         : String;
      TaxYear                        : Integer;
      StructureType                  : many enums_ext.StructureType;
      ParcelNumber                   : String;
      Utilities                      : many enums_ext.Utilities;
      IrrigationSource               : many enums_ext.IrrigationSource;
      WaterSource                    : many enums_ext.WaterSource;
      Sewer                          : many enums_ext.Sewer;
      Electric                       : many enums_ext.Electric;
      // ListAgentDetails               : Association to one Member
      //                                    on ListAgentDetails.MemberKey = ListAgentKey;
      // CoListAgentDetails             : Association to one Member
      //                                    on CoListAgentDetails.MemberKey = CoListAgentKey;
      // CoListAgentDetails2            : Association to one Member
      //                                    on CoListAgentDetails2.MemberKey = CoListAgentKey2;
      // CoListAgentDetails3            : Association to one Member
      //                                    on CoListAgentDetails3.MemberKey = CoListAgentKey3;
      // ListOfficeDetails              : Association to one OfficePropertyHelp
      //                                    on ListOfficeDetails.OfficeKey = ListOfficeKey;
      // CoListOfficeDetails            : Association to one OfficePropertyHelp
      //                                    on CoListOfficeDetails.OfficeKey = CoListOfficeKey;
      // CoListOfficeDetails2           : Association to one OfficePropertyHelp
      //                                    on CoListOfficeDetails2.OfficeKey = CoListOfficeKey2;
      // CoListOfficeDetails3           : Association to one OfficePropertyHelp
      //                                    on CoListOfficeDetails3.OfficeKey = CoListOfficeKey3;


};
// actions {
//   function PropertyReplication(
//     bindingParameter : many $self,
//     DestinationId : Integer default null
//   ) returns many realtor_ddf.PropertyIdentifier;
// };

entity PropertyRoom {
  key RoomKey               : String not null;
  key ListingKey            : String not null;
  key ListingId             : String;

      // @odata.Precision: 0
      // @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp : Timestamp not null;
      RoomDescription       : String;
      RoomDimensions        : String;
      RoomLength            : Decimal;
      RoomLevel             : enums_ext.RoomLevel;
      RoomWidth             : Decimal;
      RoomLengthWidthUnits  : enums_ext.LinearUnits;
      RoomType              : enums_ext.RoomType;
};

entity PropertyIdentifier {
  key ListingKey            : String not null;

      @odata.Precision: 0
      @odata.Type     : 'Edm.DateTimeOffset'
      ModificationTimestamp : Timestamp;
};
//
