//
//  PreviewCiteController.m
//  Cited
//
//  Created by Michael Spade on 7/2/16.
//  Copyright © 2016 Spade Apps, LLC. All rights reserved.
//

#import "PreviewCiteController.h"
#import "CustomBackground.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface PreviewCiteController ()<GADBannerViewDelegate,GADInterstitialDelegate>
{
    BOOL adLoaded;
}
@property (weak, nonatomic) IBOutlet UIView *cellView;
@property (weak, nonatomic) IBOutlet UIView *cellView2;
@property (weak, nonatomic) IBOutlet UITextField *titleText;
@property (weak, nonatomic) IBOutlet UITextView *citeTextView;
@property(nonatomic, strong) DFPInterstitial *interstitial;
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation PreviewCiteController

@synthesize cellView,cellView2,titleText;

- (void)viewDidLoad
{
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
    
    self.titleText.delegate = self;
   
    if (@available(iOS 13.0, *)) {
        self.titleText.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.citeTextView.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    
    self.citeTextView.attributedText = self.tempCiteString;
    self.citeTextView.allowsEditingTextAttributes = YES;


    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;
    self.interstitial = [self createAndLoadInterstitial];
}

- (DFPInterstitial *)createAndLoadInterstitial {
    DFPInterstitial *interstitial = [[DFPInterstitial alloc] initWithAdUnitID:@"ca-app-pub-2206256185891076/2872183924"];
    interstitial.delegate = self;
    
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [interstitial loadRequest:[DFPRequest request]];
    return interstitial;
}

- (void)interstitialDidDismissScreen:(DFPInterstitial *)interstitial {
    self.interstitial = [self createAndLoadInterstitial];
    [self cancelButton];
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

-(IBAction)addButton:(id)sender
{
    if (self.interstitial.isReady)
    {
        if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.Cited.RemoveAds"])
        {
            [self cancelButton];
        }
        else
        {
            [self.interstitial presentFromRootViewController:self];
        }
    }
    else
    {
        [self cancelButton];
    }
}

-(void)cancelButton
{
    [self.navigationController popToViewController:[[self.navigationController viewControllers] objectAtIndex:0] animated:YES];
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
    
    NSAttributedString *attString = self.citeTextView.attributedText;
    NSDictionary *documentAttributes = @{NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType};
    NSData *htmlData = [attString dataFromRange:NSMakeRange(0, attString.length) documentAttributes:documentAttributes error:NULL];
    NSString *htmlString = [[NSString alloc] initWithData:htmlData encoding:NSUTF8StringEncoding];
    
    NSData *data = [self.citeTextView.attributedText dataFromRange: NSMakeRange(0, self.citeTextView.attributedText.length) documentAttributes:@{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType } error:NULL];
    
    [picker setMessageBody:htmlString isHTML:YES];
    [picker addAttachmentData:data mimeType:@"application/msword" fileName:[NSString stringWithFormat:@"%@.docx",self.titleText.text]];
    
    [self presentViewController:picker animated:YES completion:nil];
}


-(void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

-(IBAction)sendButton:(id)sender
{
    [self emailButton];
}

@end
