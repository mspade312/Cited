//
//  CreateTemplateController.h
//  Cited
//
//  Created by Michael Spade on 7/2/16.
//  Copyright © 2016 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "PreviewCiteController.h"

@interface CreateTemplateController : UITableViewController<UITextFieldDelegate>

@property (retain) NSString *templateNameString;
@property (retain) NSString *templateTypeString;


@end
