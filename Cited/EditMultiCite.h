//
//  EditMultiCite.h
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Citation+CoreDataProperties.h"
#import "Citation+CoreDataClass.h"
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>

@interface EditMultiCite : UITableViewController <MFMailComposeViewControllerDelegate,UIActionSheetDelegate, UITextFieldDelegate,UIPrintInteractionControllerDelegate,UIWebViewDelegate>

@property (strong, nonatomic) IBOutlet UITextView *notesTextView;

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) Citation *cite;

@end

