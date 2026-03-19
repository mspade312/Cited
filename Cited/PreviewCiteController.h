//
//  PreviewCiteController.h
//  Cited
//
//  Created by Michael Spade on 7/2/16.
//  Copyright © 2016 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>


@interface PreviewCiteController : UITableViewController <MFMailComposeViewControllerDelegate, UITextFieldDelegate>

@property (retain) NSAttributedString *tempCiteString;
@property (retain) NSString *tempTitleString;

@end
