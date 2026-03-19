//
//  MultiPreviewCiteController.h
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

@interface MultiPreviewCiteController : UITableViewController <MFMailComposeViewControllerDelegate, UITextFieldDelegate>

@property (retain) NSString *titleStringPreview;
@property (retain) NSAttributedString *tempCiteString;
@property (retain) NSString *tempTitleString;
@property (retain) NSString *authorString;

@end

