//
//  EditMultiCite.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "EditMultiCite.h"
#import "CustomBackground.h"
#import "AppDelegate.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface EditMultiCite ()<GADBannerViewDelegate>

@property (weak, nonatomic) IBOutlet UIView *cellView;
@property (weak, nonatomic) IBOutlet UIView *cellView2;
@property (weak, nonatomic) IBOutlet UITextField *titleText;
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation EditMultiCite

@synthesize notesTextView;
@synthesize cellView,cellView2,titleText;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.tableView.separatorColor = [UIColor clearColor];
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    
    self.cellView.layer.cornerRadius = 5;
    self.cellView.layer.masksToBounds = NO;
    self.cellView.layer.shadowOffset = CGSizeMake(5, 5);
    self.cellView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView.layer.shadowOpacity = 0.25;
    self.cellView.layer.shadowRadius = 5;
    
    self.cellView2.layer.cornerRadius = 5;
    self.cellView2.layer.masksToBounds = NO;
    self.cellView2.layer.shadowOffset = CGSizeMake(5, 5);
    self.cellView2.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cellView2.layer.shadowOpacity = 0.25;
    self.cellView2.layer.shadowRadius = 5;
    
    if (@available(iOS 13.0, *)) {
        self.cellView.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cellView2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    self.titleText.delegate = self;
    titleText.text = self.cite.name;
    notesTextView.attributedText = self.cite.text;
    notesTextView.allowsEditingTextAttributes = YES;
    
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;
}


-(void)viewWillAppear:(BOOL)animated
{
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.Cited.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}


-(void)viewWillDisappear:(BOOL)animated
{
    self.bannerView.hidden = YES;
}


- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}

- (BOOL)textFieldShouldReturn:(UITextField *)theTextField {
    
    if (theTextField == theTextField)
    {
        [theTextField resignFirstResponder];
    }
    return NO;
}

#pragma mark - File

- (void)emailButton
{
    Class mailClass = (NSClassFromString(@"MFMailComposeViewController"));
    if (mailClass !=nil)
    {
        if ([mailClass canSendMail])
        {
            [self displayMailSheet];
        }
        
        else {
            UIAlertController *error = [UIAlertController alertControllerWithTitle:@"Can't send mail" message:@"Emailing funtionalities are not available on your device." preferredStyle:UIAlertControllerStyleAlert];
            
            UIAlertAction *cancelAction = [UIAlertAction
                                           actionWithTitle:NSLocalizedString(@"Close", @"Cancel action")
                                           style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                           {
                                           }];
            
            [error addAction:cancelAction];
            [self presentViewController:error animated:YES completion:nil];
        }
    }
    else {
        UIAlertController *error = [UIAlertController alertControllerWithTitle:@"Can't send mail" message:@"Emailing funtionalities are not available on your device." preferredStyle:UIAlertControllerStyleAlert];
        
        UIAlertAction *cancelAction = [UIAlertAction
                                       actionWithTitle:NSLocalizedString(@"Close", @"Cancel action")
                                       style:UIAlertActionStyleDefault handler:^(UIAlertAction *action)
                                       {
                                       }];
        
        [error addAction:cancelAction];
        [self presentViewController:error animated:YES completion:nil];
    }
}

- (void)displayMailSheet
{
    
    MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
    picker.mailComposeDelegate = self;
    NSArray *toRecipients = [NSArray arrayWithObject: @""];
    [picker setToRecipients:toRecipients];
    [picker setSubject:self.titleText.text];
    
    NSAttributedString *attString = self.notesTextView.attributedText;
    NSDictionary *documentAttributes = @{NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType};
    NSData *htmlData = [attString dataFromRange:NSMakeRange(0, attString.length) documentAttributes:documentAttributes error:NULL];
    NSString *htmlString = [[NSString alloc] initWithData:htmlData encoding:NSUTF8StringEncoding];
    
    NSData *data = [self.notesTextView.attributedText dataFromRange: NSMakeRange(0, self.notesTextView.attributedText.length) documentAttributes:@{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType } error:NULL];
    
    [picker setMessageBody:htmlString isHTML:YES];
    [picker addAttachmentData:data mimeType:@"application/msword" fileName:[NSString stringWithFormat:@"%@.docx",self.titleText.text]];
    
    [self presentViewController:picker animated:YES completion:nil];
}


-(void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (IBAction)save:(id)sender
{
    
    [self.cite setText:self.notesTextView.attributedText];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    [dateFormatter setDateFormat:@"MM-dd-yyyy"];
    NSDate *date = [NSDate date];
    NSString *formattedDateString = [dateFormatter stringFromDate:date];
    self.cite.date = formattedDateString;
    [self.cite setDate:formattedDateString];
    [self.managedObjectContext save:nil];
    
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}


-(IBAction)sendButton:(id)sender
{
    [self emailButton];
}


@end
