namespace shared_types.db.types;


/***************************************************************
****************************************************************
****************************************************************
Types
****************************************************************
****************************************************************
****************************************************************/

type listingID        : String(20);

type firstName        : String(50);

type lastName         : String(50);

type emailAddress     : String(320) @Semantics.eMail.address;

type phoneNumber      : String(25) @Semantics.telephone.type: [ #CELL];

type conversationName : String(150);

type description      : LargeString;

type ID               : UUID;
