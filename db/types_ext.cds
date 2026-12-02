namespace shared_types.db.types_ext;

using {shared_types.db.enumerations_ext as enums_ext} from './enumerations_ext';


type Media {
  MediaKey              : String not null;
  ResourceRecordKey     : String not null;
  LongDescription       : String;
  MediaURL              : String;

  @odata.Precision: 0
  @odata.Type     : 'Edm.DateTimeOffset'
  ModificationTimestamp : DateTime;
  Order                 : Integer;
  PreferredPhotoYN      : Boolean;
  ResourceRecordId      : String;
  // ResourceName          : enums_ext.ResourceName;
  // MediaCategory         : enums_ext.MediaCategory;
};

type SocialMedia {
  SocialMediaUrlOrId    : String not null;
  SocialMediaKey        : String not null;
  ResourceRecordKey     : String not null;
  SocialMediaType       : enums_ext.SocialMediaType not null;

  @odata.Precision: 0
  @odata.Type     : 'Edm.DateTimeOffset'
  ModificationTimestamp : DateTime not null;
  ResourceName          : enums_ext.ResourceName not null;
};

type PropertyRoom {
  RoomKey               : String not null;
  ListingKey            : String not null;
  ListingId             : String;

  @odata.Precision: 0
  @odata.Type     : 'Edm.DateTimeOffset'
  ModificationTimestamp : DateTime not null;
  RoomDescription       : String;
  RoomDimensions        : String;
  RoomLength            : Decimal;
  RoomLevel             : enums_ext.RoomLevel;
  RoomWidth             : Decimal;
  RoomLengthWidthUnits  : enums_ext.LinearUnits;
  RoomType              : enums_ext.RoomType;
};
