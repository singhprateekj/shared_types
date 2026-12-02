namespace shared_types.db.enumerations;

/***************************************************************
****************************************************************
****************************************************************
Enumerations
****************************************************************
****************************************************************
****************************************************************/


/*
Each message within a conversation should have a message type
All these message types will have a color code assigned to it to clearly identify the message type in the conversation
*/
type messageType                                         : String enum {
    MultiShowing = 'MUSH';
    ShowingRequest = 'SHRE';
    ShowingConfirmation = 'SHCO';
    ShowingCancellation = 'SHCA';
    ShowingFeedback = 'SHFE';
    InformationOnAProperty = 'INPR';
    OtherMessage = 'OTME';
};

/*
Each Conversation will have a status.
The user can search for a listing by address / MLS ID / Realtor look up
There will be times that the user searches for a listing.
A conversation will be created but will not appear in the conversation list for reciever till the time a message is sent by the sender
*/
type conversationStatus                                  : String enum {
    DRAFT = 'D';
    ACTIVE = 'A';
};

/*
Each user is of particular type
The brokerage , realtors , boards and managing brokers are all users
*/
type userType                                            : String enum {
    REALTOR = 'RE';
    MANAGINGBROKER = 'MB';
    BROKERAGE = 'BR';
    BOARD = 'BO';
};

/*
Each chat group member is assigned a role.
They can be an Admin , Member
*/
type GroupMemberRole                                     : String enum {
    ADMIN = 'A';
    MEMBER = 'M';
};
