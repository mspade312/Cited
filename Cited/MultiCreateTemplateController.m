//
//  MultiCreateTemplateController.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "MultiCreateTemplateController.h"
#import "CustomBackground.h"
#import "MultiPreviewCiteController.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface MultiCreateTemplateController ()<GADBannerViewDelegate>

@property (nonatomic, retain) IBOutlet UILabel *paperTitleText;

@property (strong, nonatomic) IBOutlet UITextField *feild1;
@property (strong, nonatomic) IBOutlet UITextField *feild2;
@property (strong, nonatomic) IBOutlet UITextField *feild3;
@property (strong, nonatomic) IBOutlet UITextField *feild4;
@property (strong, nonatomic) IBOutlet UITextField *feild5;
@property (strong, nonatomic) IBOutlet UITextField *feild6;
@property (strong, nonatomic) IBOutlet UITextField *feild7;
@property (strong, nonatomic) IBOutlet UITextField *feild8;
@property (strong, nonatomic) IBOutlet UITextField *feild9;

@property (strong, nonatomic) IBOutlet UILabel *label1;
@property (strong, nonatomic) IBOutlet UILabel *label2;
@property (strong, nonatomic) IBOutlet UILabel *label3;
@property (strong, nonatomic) IBOutlet UILabel *label4;
@property (strong, nonatomic) IBOutlet UILabel *label5;
@property (strong, nonatomic) IBOutlet UILabel *label6;
@property (strong, nonatomic) IBOutlet UILabel *label7;
@property (strong, nonatomic) IBOutlet UILabel *label8;
@property (strong, nonatomic) IBOutlet UILabel *label9;

@property (weak, nonatomic) IBOutlet UIView *cellView1;
@property (weak, nonatomic) IBOutlet UIView *cellView2;
@property (weak, nonatomic) IBOutlet UIView *cellView3;
@property (weak, nonatomic) IBOutlet UIView *cellView4;
@property (weak, nonatomic) IBOutlet UIView *cellView5;
@property (weak, nonatomic) IBOutlet UIView *cellView6;
@property (weak, nonatomic) IBOutlet UIView *cellView7;
@property (weak, nonatomic) IBOutlet UIView *cellView8;
@property (weak, nonatomic) IBOutlet UIView *cellView9;

@property (retain) NSString *titleString;
@property (retain) NSAttributedString *citeString;
@property (retain) NSString *firstFeildString;
@property (strong, nonatomic) IBOutlet UINavigationItem *barTitle;
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation MultiCreateTemplateController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    self.barTitle.title = self.titleStringCreate;
    
    self.paperTitleText.text = self.templateNameString;
    
    self.feild1.delegate =self;
    self.feild2.delegate =self;
    self.feild3.delegate =self;
    self.feild4.delegate =self;
    self.feild5.delegate =self;
    self.feild6.delegate =self;
    self.feild7.delegate =self;
    self.feild8.delegate =self;
    self.feild9.delegate =self;
    
    if (@available(iOS 13.0, *)) {
        self.feild1.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild3.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild4.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild5.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild6.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild7.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild8.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.feild9.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
    
    self.cellView1.layer.cornerRadius = 5;
    self.cellView1.layer.masksToBounds = YES;
    self.cellView2.layer.cornerRadius = 5;
    self.cellView2.layer.masksToBounds = YES;
    self.cellView3.layer.cornerRadius = 5;
    self.cellView3.layer.masksToBounds = YES;
    self.cellView4.layer.cornerRadius = 5;
    self.cellView4.layer.masksToBounds = YES;
    self.cellView5.layer.cornerRadius = 5;
    self.cellView5.layer.masksToBounds = YES;
    self.cellView6.layer.cornerRadius = 5;
    self.cellView6.layer.masksToBounds = YES;
    self.cellView7.layer.cornerRadius = 5;
    self.cellView7.layer.masksToBounds = YES;
    self.cellView8.layer.cornerRadius = 5;
    self.cellView8.layer.masksToBounds = YES;
    self.cellView9.layer.cornerRadius = 5;
    self.cellView9.layer.masksToBounds = YES;
    
    self.label1.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label1.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label1 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label1 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    self.label1.textColor = [UIColor blackColor];
    
    self.label2.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label2.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label2 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label2 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label2.textColor = [UIColor blackColor];
    
    self.label3.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label3.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label3 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label3 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label3.textColor = [UIColor blackColor];
    
    self.label4.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label4.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label4 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label4 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label4.textColor = [UIColor blackColor];
    
    self.label5.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label5.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label5 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label5 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label5.textColor = [UIColor blackColor];
    
    self.label6.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label6.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label6 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label6 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label6.textColor = [UIColor blackColor];
    
    self.label7.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label7.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label7 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label7 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label7.textColor = [UIColor blackColor];
    
    self.label8.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label8.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label8 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label8 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label8.textColor = [UIColor blackColor];
    
    self.label9.shadowColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.8];
    self.label9.shadowOffset = CGSizeMake(0, 0);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        [self.label9 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }
    else
    {
        [self.label9 setFont:[UIFont fontWithName:@"AvenirNext-Bold" size:17.0]];
    }    self.label9.textColor = [UIColor blackColor];
    
    [[UITableViewCell appearance] setBackgroundColor:[UIColor clearColor]];
    self.tableView.separatorColor = [UIColor clearColor];
    
    if ([self.templateTypeString hasPrefix:@"mla"])
    {
        [self mlaFormatSetup];
    }
    else if ([self.templateTypeString hasPrefix:@"apa"])
    {
        [self apa7thFormatSetup];
    }
    else if ([self.templateTypeString hasPrefix:@"chicago"])
    {
        [self chicagoFormatSetup];
    }
    else
    {
    }
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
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

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    
}

- (BOOL)textFieldShouldReturn:(UITextField *)theTextField {
    
    if (theTextField == theTextField)
    {
        [theTextField resignFirstResponder];
    }
    return NO;
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"Multi Create Segue"])
    {
        if ([self.templateTypeString hasPrefix:@"mla"])
        {
            [self sendMLAString];
        }
        else if ([self.templateTypeString hasPrefix:@"apa"])
        {
            [self sendAPA7thString];
        }
        else if ([self.templateTypeString hasPrefix:@"chicago"])
        {
            [self sendChicagoString];
        }
        MultiPreviewCiteController *detailTemplateController = segue.destinationViewController;
        
        detailTemplateController.tempTitleString = self.titleString;
        detailTemplateController.tempCiteString = self.citeString;
        detailTemplateController.titleStringPreview = self.titleStringCreate;
        detailTemplateController.authorString = self.firstFeildString;
        
    }
    else
    {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

- (void)mlaFormatSetup
{
#pragma mark MLA Web Citation Setup
    
    if ([self.templateNameString hasPrefix:@"E-Book Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild4.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Web)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Magazine",@"Magazine");
        self.label4.text = NSLocalizedString(@"Creation",@"Creation");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        self.label6.text = NSLocalizedString(@"Access",@"Access");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Magazine Name",@"Magazine Name");
        self.feild4.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild5.placeholder = NSLocalizedString(@"URL (No http://)",@"URL (No http://)");
        self.feild6.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
        
    }
    else if ([self.templateNameString hasPrefix:@"Scholarly Journal Citation (Web)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Journal",@"Journal");
        self.label4.text = NSLocalizedString(@"Volume",@"Volume");
        self.label5.text = NSLocalizedString(@"Issue",@"Issue");
        self.label6.text = NSLocalizedString(@"Year",@"Year");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        self.label8.text = NSLocalizedString(@"URL",@"URL");
        self.label9.text = NSLocalizedString(@"Access",@"Access");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Journal Title",@"Journal Title");
        self.feild4.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild5.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild6.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild8.placeholder = NSLocalizedString(@"URL (No http://)",@"URL (No http://)");
        self.feild9.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = NO;
        self.label9.hidden = NO;
        self.cellView9.hidden = NO;
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation – No Author"])
    {
        self.label1.text = NSLocalizedString(@"Title",@"Title");
        self.label2.text = NSLocalizedString(@"Web Name",@"Web Name");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Creation Date",@"Creation Date");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        self.label6.text = NSLocalizedString(@"Access Date",@"Access Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Page or Article Title",@"Page or Article Title");
        self.feild2.placeholder = NSLocalizedString(@"Name of Site",@"Name of Site");
        self.feild3.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild4.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild5.placeholder = NSLocalizedString(@"URL (No http://)",@"URL (No http://)");
        self.feild6.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation – One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Web Name",@"Web Name");
        self.label4.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label5.text = NSLocalizedString(@"Creation Date",@"Creation Date");
        self.label6.text = NSLocalizedString(@"URL",@"URL");
        self.label7.text = NSLocalizedString(@"Access Date",@"Access Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Page or Article Title",@"Page or Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Name of Site",@"Name of Site");
        self.feild4.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild5.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild6.placeholder = NSLocalizedString(@"URL (No http://)",@"URL (No http://)");
        self.feild7.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Website Citation – No Author"])
    {
        self.label1.text = NSLocalizedString(@"Web Name",@"Web Name");
        self.label2.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label3.text = NSLocalizedString(@"Creation Date",@"Creation Date");
        self.label4.text = NSLocalizedString(@"URL",@"URL");
        self.label5.text = NSLocalizedString(@"Access Date",@"Access Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Name of Site",@"Name of Site");
        self.feild2.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild3.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild4.placeholder = NSLocalizedString(@"URL (No http://)",@"URL (No http://)");
        self.feild5.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Website Citation – One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Web Name",@"Web Name");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Creation Date",@"Creation Date");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        self.label6.text = NSLocalizedString(@"Access Date",@"Access Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Name of Site",@"Name of Site");
        self.feild3.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild4.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild5.placeholder = NSLocalizedString(@"URL (No http://)",@"URL (No http://)");
        self.feild6.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
        
    }
    
#pragma mark MLA Print Citation Setup
    else if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"First Author",@"First Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild4.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - No Authors"])
    {
        self.label1.text = NSLocalizedString(@"Title",@"Title");
        self.label2.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label3.text = NSLocalizedString(@"Date",@"Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild2.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild3.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = YES;
        self.label4.hidden = YES;
        self.cellView4.hidden = YES;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild4.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - Two Authors"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Author",@"Author");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label5.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"First Name Last Name",@"First Name Last Name");
        self.feild3.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild4.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild5.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Encyclopedia",@"Encyclopedia");
        self.label4.text = NSLocalizedString(@"Editor",@"Editor");
        self.label5.text = NSLocalizedString(@"Volume",@"Volume");
        self.label6.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label7.text = NSLocalizedString(@"Year",@"Year");
        self.label8.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Entry Title",@"Entry Title");
        self.feild3.placeholder = NSLocalizedString(@"Encyclopedia Title",@"Encyclopedia Title");
        self.feild4.placeholder = NSLocalizedString(@"First Last",@"First Last");
        self.feild5.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild6.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild7.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild8.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Periodical",@"Periodical");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        self.label5.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Periodical Title",@"Periodical Title");
        self.feild4.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild5.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Periodical",@"Periodical");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        self.label5.text = NSLocalizedString(@"Page",@"Page");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Periodical Title",@"Periodical Title");
        self.feild4.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild5.placeholder = NSLocalizedString(@"Page",@"Page");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Scholarly Journal Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Authors",@"Authors");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Journal",@"Journal");
        self.label4.text = NSLocalizedString(@"Volume",@"Volume");
        self.label5.text = NSLocalizedString(@"Issue",@"Issue");
        self.label6.text = NSLocalizedString(@"Year",@"Year");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Journal Title",@"Journal Title");
        self.feild4.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild5.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild6.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
#pragma mark MLA Other Citation Setup
    
    else if ([self.templateNameString hasPrefix:@"Film Citation"])
    {
        self.label1.text = NSLocalizedString(@"Title",@"Title");
        self.label2.text = NSLocalizedString(@"Director",@"Director");
        self.label3.text = NSLocalizedString(@"Performers",@"Performers");
        self.label4.text = NSLocalizedString(@"Distributor",@"Distributor");
        self.label5.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"Film Title",@"Film Title");
        self.feild2.placeholder = NSLocalizedString(@"First Name Last Name",@"First Name Last Name");
        self.feild3.placeholder = NSLocalizedString(@"FN LN, FN LN, ...",@"FN LN, FN LN, ...");
        self.feild4.placeholder = NSLocalizedString(@"Distributor Name",@"Distributor Name");
        self.feild5.placeholder = NSLocalizedString(@"Release Year",@"Release Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Speech Citation"])
    {
        self.label1.text = NSLocalizedString(@"Speaker’s Name",@"Speaker’s Name");
        self.label2.text = NSLocalizedString(@"Speech",@"Speech");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Organization Name",@"Organization Name");
        self.label5.text = NSLocalizedString(@"Date",@"Date");
        self.label6.text = NSLocalizedString(@"Venue",@"Venue");
        self.label7.text = NSLocalizedString(@"Location",@"Location");
        self.label8.text = NSLocalizedString(@"Type",@"Type");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Speech Title",@"Speech Title");
        self.feild3.placeholder = NSLocalizedString(@"Conference/Meeting Title",@"Conference/Meeting Title");
        self.feild4.placeholder = NSLocalizedString(@"Organization Name",@"Organization Name");
        self.feild5.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild6.placeholder = NSLocalizedString(@"Venue",@"Venue");
        self.feild7.placeholder = NSLocalizedString(@"City, ST",@"City, ST");
        self.feild8.placeholder = NSLocalizedString(@"Presentation Type",@"Presentation Type");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Personal Interview Citation"])
    {
        self.label1.text = NSLocalizedString(@"Interviewee",@"Interviewee");
        self.label2.text = NSLocalizedString(@"Type",@"Type");
        self.label3.text = NSLocalizedString(@"Date",@"Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Interviewee",@"Interviewee");
        self.feild2.placeholder = NSLocalizedString(@"Personal Interview",@"Personal Interview");
        self.feild3.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = YES;
        self.label4.hidden = YES;
        self.cellView4.hidden = YES;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Podcast Citation"])
    {
        self.label1.text = NSLocalizedString(@"Episode",@"Episode");
        self.label2.text = NSLocalizedString(@"Podcast",@"Podcast");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Date Posted",@"Date Posted");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Title of Episode",@"Title of Episode");
        self.feild2.placeholder = NSLocalizedString(@"Podcast Name",@"Podcast Name");
        self.feild3.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild4.placeholder = NSLocalizedString(@"Day Mon. Year",@"Day Mon. Year");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Work Of Art Citation"])
    {
        self.label1.text = NSLocalizedString(@"Artist",@"Artist");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Date",@"Date");
        self.label4.text = NSLocalizedString(@"Institution",@"Institution");
        self.label5.text = NSLocalizedString(@"Location",@"Location");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Title of Artwork",@"Title of Artwork");
        self.feild3.placeholder = NSLocalizedString(@"Date of Composition",@"Date of Composition");
        self.feild4.placeholder = NSLocalizedString(@"Housing Institution",@"Housing Institution");
        self.feild5.placeholder = NSLocalizedString(@"Housing Location",@"Housing Location");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
        
    }
}
- (void)apaFormatSetup
{
#pragma mark APA Web Citation Setup
    if ([self.templateNameString hasPrefix:@"Database Article Citation - Multiple Authors"])
    {
        self.label1.text = @"First Authors";NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author";NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date";NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Article";NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Journal";NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Volume";NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"Pages";NSLocalizedString(@"Author",@"Author");
        self.label8.text = @"URL";NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I.";NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I.";NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Date of Publication";NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Article title";NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Title of Journal";NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Volume Number";NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"Page Range";NSLocalizedString(@"Author",@"Author");
        self.feild8.placeholder = @"URL";NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Database Article Citation - One Author"])
    {
        self.label1.text = @"Author";NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date";NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article";NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Journal";NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Volume";NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Pages";NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"URL";NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I.";NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Date of Publication";NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title";NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Journal";NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Volume Number";NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Page Range";NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"E-Book Citation - Multiple Authors"])
    {
        self.label1.text = @"First Authors"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Book Title"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"E-Book Citation - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Book Title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - Multiple Authors"])
    {
        self.label1.text = @"First Authors"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Journal"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Article Title"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Title of Journal"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Journal"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Journal"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - Multiple Authors"])
    {
        self.label1.text = @"First Authors"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Journal"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        self.label8.text = @"DOI"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Title of Journal"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"Page Range"; NSLocalizedString(@"Author",@"Author");
        self.feild8.placeholder = @"doi: or http://dx.doi.org/"; NSLocalizedString(@"Author",@"Author");
        self.feild8.autocapitalizationType = UITextAutocapitalizationTypeNone;
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Journal"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"DOI"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Journal"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Page Range"; NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"doi: or http://dx.doi.org/"; NSLocalizedString(@"Author",@"Author");
        self.feild7.autocapitalizationType = UITextAutocapitalizationTypeNone;
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Web)"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Periodical"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year, Month Day"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Newspaper"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - No Author"])
    {
        self.label1.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Title of page"; NSLocalizedString(@"Author",@"Author");
        self.feild1.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild2.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = YES;
        self.label4.hidden = YES;
        self.cellView4.hidden = YES;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Title of page"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
#pragma mark APA Print Citation Setup
    
    if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        self.label1.text = @"First Authors"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Location"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Publisher"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Title of work"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Publisher Location"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Publisher Name"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Location"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Publisher"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Title of work"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Publisher Location"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Publisher Name"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Published"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Database"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Order #"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Title of dissertation"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Name of database"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Accession / Order #"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Unpublished"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Institution"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Location"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Title of dissertation"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Name of Institution"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Location"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - Multiple Authors"])
    {
        self.label1.text = @"First Authors"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Encyclopedia"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        self.label8.text = @"Location"; NSLocalizedString(@"Author",@"Author");
        self.label9.text = @"Publisher"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Title of work"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Encyclopedia Title"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"Page Range"; NSLocalizedString(@"Author",@"Author");
        self.feild8.placeholder = @"Publisher Location"; NSLocalizedString(@"Author",@"Author");
        self.feild9.placeholder = @"Publisher Name"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = NO;
        self.label9.hidden = NO;
        self.cellView9.hidden = NO;
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Year"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Encyclopedia"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"Location"; NSLocalizedString(@"Author",@"Author");
        self.label8.text = @"Publisher"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Title of work"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Encyclopedia Title"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Page Range"; NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"Publisher Location"; NSLocalizedString(@"Author",@"Author");
        self.feild8.placeholder = @"Publisher Name"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - Multiple Authors"])
    {
        self.label1.text = @"First Authors"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Last Author"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Journal"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label7.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I., Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = @"Title of Journal"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild7.placeholder = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - One Author"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Journal"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Volume"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Journal"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Volume Number"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Print)"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Periodical"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Issue"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year, Month Day"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Periodical"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Issue Number"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Multiple Pages)"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Periodical"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Pages"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year, Month Day"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Periodical"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Page, Page"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Single Page)"])
    {
        self.label1.text = @"Author"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Article"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Periodical"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Page"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Year, Month Day"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Article title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = @"Title of Periodical"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Page Number"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
#pragma mark APA Other Citation Setup
    
    else if ([self.templateNameString hasPrefix:@"Motion Picture Citation"])
    {
        self.label1.text = @"Producer"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Director"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Country"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Distributor"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Date of Publication"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Title of Motion Picture"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Country of Orgin"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Studio or Distributor"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Podcast Citation"])
    {
        self.label1.text = @"Name"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Episode"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Type"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Contributer Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Contributer Title"; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Posted Date Year, Month Day"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Episode Title"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"Audio or Video"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"URL"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Television Citation"])
    {
        self.label1.text = @"Producer"; NSLocalizedString(@"Author",@"Author");
        self.label2.text = @"Director"; NSLocalizedString(@"Author",@"Author");
        self.label3.text = @"Date"; NSLocalizedString(@"Author",@"Author");
        self.label4.text = @"Title"; NSLocalizedString(@"Author",@"Author");
        self.label5.text = @"Location"; NSLocalizedString(@"Author",@"Author");
        self.label6.text = @"Network"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild2.placeholder = @"Last Name, F. I."; NSLocalizedString(@"Author",@"Author");
        self.feild3.placeholder = @"Date of Broadcast"; NSLocalizedString(@"Author",@"Author");
        self.feild4.placeholder = @"Title of Broadcast"; NSLocalizedString(@"Author",@"Author");
        self.feild5.placeholder = @"City, State"; NSLocalizedString(@"Author",@"Author");
        self.feild6.placeholder = @"Network"; NSLocalizedString(@"Author",@"Author");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
}

- (void)apa7thFormatSetup
{
#pragma mark APA Web Citation Setup
    if ([self.templateNameString hasPrefix:@"E-Book Citation - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"First Authors",@"First Authors");
        self.label2.text = NSLocalizedString(@"Last Author",@"Last Author");
        self.label3.text = NSLocalizedString(@"Year",@"Year");
        self.label4.text = NSLocalizedString(@"Title",@"Title");
        self.label5.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label6.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I., Last Name, F. I.",@"Last Name, F. I., Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild3.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild6.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"E-Book Citation - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Facebook Post Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Pub. Date",@"Pub. Date");
        self.label3.text = NSLocalizedString(@"Content",@"Content");
        self.label4.text = NSLocalizedString(@"Name",@"Name");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I. or username",@"Last Name, F. I. or username");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Date",@"Year, Month Date");
        self.feild3.placeholder = NSLocalizedString(@"Content first 20 words",@"Content first 20 words");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Website Name",@"Website Name");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"First Authors",@"First Authors");
        self.label2.text = NSLocalizedString(@"Last Author",@"Last Author");
        self.label3.text = NSLocalizedString(@"Year",@"Year");
        self.label4.text = NSLocalizedString(@"Article",@"Article");
        self.label5.text = NSLocalizedString(@"Journal",@"Journal");
        self.label6.text = NSLocalizedString(@"Volume",@"Volume");
        self.label7.text = NSLocalizedString(@"Issue",@"Issue");
        self.label8.text = NSLocalizedString(@"Pages",@"Pages");
        self.label9.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I., Last Name, F. I.",@"Last Name, F. I., Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild3.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = NSLocalizedString(@"Title of Journal",@"Title of Journal");
        self.feild6.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild7.placeholder = NSLocalizedString(@"Issue",@"Issue");
        self.feild8.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild9.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = NO;
        self.label9.hidden = NO;
        self.cellView9.hidden = NO;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Journal",@"Journal");
        self.label5.text = NSLocalizedString(@"Volume",@"Volume");
        self.label6.text = NSLocalizedString(@"Issue",@"Issue");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        self.label8.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Journal",@"Title of Journal");
        self.feild5.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild6.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild8.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"First Authors",@"First Authors");
        self.label2.text = NSLocalizedString(@"Last Author",@"Last Author");
        self.label3.text = NSLocalizedString(@"Year",@"Year");
        self.label4.text = NSLocalizedString(@"Article",@"Article");
        self.label5.text = NSLocalizedString(@"Journal",@"Journal");
        self.label6.text = NSLocalizedString(@"Volume",@"Volume");
        self.label7.text = NSLocalizedString(@"Issue",@"Issue");
        self.label8.text = NSLocalizedString(@"Pages",@"Pages");
        self.label9.text = NSLocalizedString(@"DOI",@"DOI");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I., Last Name, F. I.",@"Last Name, F. I., Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild3.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = NSLocalizedString(@"Title of Journal",@"Title of Journal");
        self.feild6.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild7.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild8.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild9.placeholder = NSLocalizedString(@"doi: or http://dx.doi.org/",@"doi: or http://dx.doi.org/");
        self.feild9.autocapitalizationType = UITextAutocapitalizationTypeNone;
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = NO;
        self.label9.hidden = NO;
        self.cellView9.hidden = NO;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Journal",@"Journal");
        self.label5.text = NSLocalizedString(@"Volume",@"Volume");
        self.label6.text = NSLocalizedString(@"Issue",@"Issue");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        self.label8.text = NSLocalizedString(@"DOI",@"DOI");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Journal",@"Title of Journal");
        self.feild5.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild6.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild8.placeholder = NSLocalizedString(@"doi: or http://dx.doi.org/",@"doi: or http://dx.doi.org/");
        self.feild8.autocapitalizationType = UITextAutocapitalizationTypeNone;
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Web)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Periodical",@"Periodical");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Day",@"Year, Month Day");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Newspaper",@"Title of Newspaper");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Tweet Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Pub. Date",@"Pub. Date");
        self.label3.text = NSLocalizedString(@"Content",@"Content");
        self.label4.text = NSLocalizedString(@"Name",@"Name");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I. or username",@"Last Name, F. I. or username");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Date",@"Year, Month Date");
        self.feild3.placeholder = NSLocalizedString(@"Content first 20 words",@"Content first 20 words");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Website Name",@"Website Name");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - No Author"])
    {
        self.label1.text = NSLocalizedString(@"Title",@"Title");
        self.label2.text = NSLocalizedString(@"Pub. Date",@"Pub. Date");
        self.label3.text = NSLocalizedString(@"Name",@"Name");
        self.label4.text = NSLocalizedString(@"Retrieved",@"Retrieved");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Title of page",@"Title of page");
        self.feild1.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild2.placeholder = NSLocalizedString(@"Month Date, Year",@"Month Date, Year");
        self.feild3.placeholder = NSLocalizedString(@"Website Name",@"Website Name");
        self.feild4.placeholder = NSLocalizedString(@"Year, Month Date",@"Year, Month Date");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Pub. Date",@"Pub. Date");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Name",@"Name");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Date",@"Year, Month Date");
        self.feild3.placeholder = NSLocalizedString(@"Title of page",@"Title of page");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Website Name",@"Website Name");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
    
#pragma mark APA Print Citation Setup
    
    if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"First Authors",@"First Authors");
        self.label2.text = NSLocalizedString(@"Last Author",@"Last Author");
        self.label3.text = NSLocalizedString(@"Year",@"Year");
        self.label4.text = NSLocalizedString(@"Title",@"Title");
        self.label5.text = NSLocalizedString(@"Publisher",@"Publisher");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I., Last Name, F. I.",@"Last Name, F. I., Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild3.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Title of work",@"Title of work");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Publisher",@"Publisher");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of work",@"Title of work");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Published"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Publication #",@"Publication #");
        self.label5.text = NSLocalizedString(@"Institution",@"Institution");
        self.label6.text = NSLocalizedString(@"Database",@"Database");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of dissertation",@"Title of dissertation");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Publication Number",@"Publication Number");
        self.feild5.placeholder = NSLocalizedString(@"Institution Name Awarding Degree",@"Institution Name Awarding Degree");
        self.feild6.placeholder = NSLocalizedString(@"Database / Archive Name",@"Database / Archive Name");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Unpublished"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Institution",@"Institution");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of dissertation",@"Title of dissertation");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Name of Institution",@"Name of Institution");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - No Author"])
    {
        self.label1.text = NSLocalizedString(@"Institution",@"Institution");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Entry",@"Entry");
        self.label4.text = NSLocalizedString(@"Title",@"Title");
        self.label5.text = NSLocalizedString(@"Edition",@"Edition");
        self.label6.text = NSLocalizedString(@"Pages",@"Pages");
        self.label7.text = NSLocalizedString(@"Publisher",@"Publisher");
        
        self.feild1.placeholder = NSLocalizedString(@"Institution Name",@"Institution Name");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of entry",@"Title of entry");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of work",@"Title of work");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = NSLocalizedString(@"Edition Number",@"Edition Number");
        self.feild6.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild7.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Year",@"Year");
        self.label3.text = NSLocalizedString(@"Entry",@"Entry");
        self.label4.text = NSLocalizedString(@"Name",@"Name");
        self.label5.text = NSLocalizedString(@"Title",@"Title");
        self.label6.text = NSLocalizedString(@"Edition",@"Edition");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        self.label8.text = NSLocalizedString(@"Publisher",@"Publisher");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of entry",@"Title of entry");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"In F. I. Last Name",@"In F. I. Last Name");
        self.feild5.placeholder = NSLocalizedString(@"Title of work",@"Title of work");
        self.feild6.placeholder = NSLocalizedString(@"Edition Number",@"Edition Number");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild8.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"First Authors",@"First Authors");
        self.label2.text = NSLocalizedString(@"Last Author",@"Last Author");
        self.label3.text = NSLocalizedString(@"Year",@"Year");
        self.label4.text = NSLocalizedString(@"Article",@"Article");
        self.label5.text = NSLocalizedString(@"Journal",@"Journal");
        self.label6.text = NSLocalizedString(@"Volume",@"Volume");
        self.label7.text = NSLocalizedString(@"Issue",@"Issue");
        self.label8.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I., Last Name, F. I.",@"Last Name, F. I., Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild3.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild4.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild5.placeholder = NSLocalizedString(@"Title of Journal",@"Title of Journal");
        self.feild6.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild7.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild8.placeholder = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Journal",@"Journal");
        self.label5.text = NSLocalizedString(@"Volume",@"Volume");
        self.label6.text = NSLocalizedString(@"Issue",@"Issue");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Journal",@"Title of Journal");
        self.feild5.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild6.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild7.placeholder = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Periodical",@"Periodical");
        self.label5.text = NSLocalizedString(@"Issue",@"Issue");
        self.label6.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Day",@"Year, Month Day");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Periodical",@"Title of Periodical");
        self.feild5.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild6.placeholder = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Multiple Pages)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Periodical",@"Periodical");
        self.label5.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Day",@"Year, Month Day");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Periodical",@"Title of Periodical");
        self.feild5.placeholder = NSLocalizedString(@"Page, Page",@"Page, Page");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Single Page)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Article",@"Article");
        self.label4.text = NSLocalizedString(@"Periodical",@"Periodical");
        self.label5.text = NSLocalizedString(@"Page",@"Page");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Year, Month Day",@"Year, Month Day");
        self.feild3.placeholder = NSLocalizedString(@"Article title",@"Article title");
        self.feild3.autocapitalizationType = UITextAutocapitalizationTypeSentences;
        self.feild4.placeholder = NSLocalizedString(@"Title of Periodical",@"Title of Periodical");
        self.feild5.placeholder = NSLocalizedString(@"Page Number",@"Page Number");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
#pragma mark APA Other Citation Setup
    
    else if ([self.templateNameString hasPrefix:@"Motion Picture Citation"])
    {
        self.label1.text = NSLocalizedString(@"Director",@"Director");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Production",@"Production");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Date of Publication",@"Date of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of Motion Picture",@"Title of Motion Picture");
        self.feild4.placeholder = NSLocalizedString(@"Production Company",@"Production Company");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Podcast Citation"])
    {
        self.label1.text = NSLocalizedString(@"Host",@"Host");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Episode",@"Episode");
        self.label4.text = NSLocalizedString(@"Name",@"Name");
        self.label5.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label6.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Host Last Name, F. I.",@"Host Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Posted Date Year, Month Day",@"Posted Date Year, Month Day");
        self.feild3.placeholder = NSLocalizedString(@"Episode Title",@"Episode Title");
        self.feild4.placeholder = NSLocalizedString(@"Podcast Name",@"Podcast Name");
        self.feild5.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild6.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Television Citation"])
    {
        self.label1.text = NSLocalizedString(@"Writer",@"Writer");
        self.label2.text = NSLocalizedString(@"Director",@"Director");
        self.label3.text = NSLocalizedString(@"Date",@"Date");
        self.label4.text = NSLocalizedString(@"Title",@"Title");
        self.label5.text = NSLocalizedString(@"Number",@"Number");
        self.label6.text = NSLocalizedString(@"Producer",@"Producer");
        self.label7.text = NSLocalizedString(@"Series",@"Series");
        self.label8.text = NSLocalizedString(@"Production",@"Production");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild2.placeholder = NSLocalizedString(@"Last Name, F. I.",@"Last Name, F. I.");
        self.feild3.placeholder = NSLocalizedString(@"Date of Episode",@"Date of Episode");
        self.feild4.placeholder = NSLocalizedString(@"Title of Episode",@"Title of Episode");
        self.feild5.placeholder = NSLocalizedString(@"Season #, Episode #",@"Season #, Episode #");
        self.feild6.placeholder = NSLocalizedString(@"Executive Producer",@"Executive Producer");
        self.feild7.placeholder = NSLocalizedString(@"Series Title",@"Series Title");
        self.feild8.placeholder = NSLocalizedString(@"Production Company",@"Production Company");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"YouTube Citation"])
    {
        self.label1.text = NSLocalizedString(@"Name",@"Name");
        self.label2.text = NSLocalizedString(@"Date",@"Date");
        self.label3.text = NSLocalizedString(@"Title",@"Title");
        self.label4.text = NSLocalizedString(@"Website",@"Website");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Person or Group",@"Person or Group");
        self.feild2.placeholder = NSLocalizedString(@"Date of Publication",@"Date of Publication");
        self.feild3.placeholder = NSLocalizedString(@"Title of Video",@"Title of Video");
        self.feild4.placeholder = NSLocalizedString(@"Website Host",@"Website Host");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
}
- (void)chicagoFormatSetup
{
#pragma mark Chicago Web Citation Setup
    
    if ([self.templateNameString hasPrefix:@"Journal Citation (Web)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Journal",@"Journal");
        self.label4.text = NSLocalizedString(@"Volume",@"Volume");
        self.label5.text = NSLocalizedString(@"Issue",@"Issue");
        self.label6.text = NSLocalizedString(@"Year",@"Year");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        self.label8.text = NSLocalizedString(@"Accessed Date",@"Accessed Date");
        self.label9.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Journal Title",@"Journal Title");
        self.feild4.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild5.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild6.placeholder = NSLocalizedString(@"Year",@"Year");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild8.placeholder = NSLocalizedString(@"March 12, 2016",@"March 12, 2016");
        self.feild9.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = NO;
        self.label9.hidden = NO;
        self.cellView9.hidden = NO;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Citation (Web)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Magazine",@"Magazine");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        self.label5.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Magaine Title",@"Magaine Title");
        self.feild4.placeholder = NSLocalizedString(@"March 12, 2016",@"March 12, 2016");
        self.feild5.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Citation (Web)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Newspaper",@"Newspaper");
        self.label4.text = NSLocalizedString(@"Location",@"Location");
        self.label5.text = NSLocalizedString(@"Date",@"Date");
        self.label6.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Newspaper Title (Omit The)",@"Newspaper Title (Omit The)");
        self.feild4.placeholder = NSLocalizedString(@"City, ST",@"City, ST");
        self.feild5.placeholder = NSLocalizedString(@"Feb. 14, 2016",@"Feb. 14, 2016");
        self.feild6.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Webpage Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        self.label5.text = NSLocalizedString(@"Access",@"Access");
        self.label6.text = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Title of Webpage",@"Title of Webpage");
        self.feild3.placeholder = NSLocalizedString(@"Publishing Org. or Website Name",@"Publishing Org. or Website Name");
        self.feild4.placeholder = NSLocalizedString(@"Publication Date",@"Publication Date");
        self.feild5.placeholder = NSLocalizedString(@"Access Date",@"Access Date");
        self.feild6.placeholder = NSLocalizedString(@"URL",@"URL");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
#pragma mark Chicago Print Citation Setup
    
    else if ([self.templateNameString hasPrefix:@"Article, Chapter, Essay Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Collection",@"Collection");
        self.label4.text = NSLocalizedString(@"Editor",@"Editor");
        self.label5.text = NSLocalizedString(@"Pages",@"Pages");
        self.label6.text = NSLocalizedString(@"Location",@"Location");
        self.label7.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label8.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Collection Title",@"Collection Title");
        self.feild4.placeholder = NSLocalizedString(@"First Name Last Name",@"First Name Last Name");
        self.feild5.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        self.feild6.placeholder = NSLocalizedString(@"Place of Publication",@"Place of Publication");
        self.feild7.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild8.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - Author & Editor"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Editor",@"Editor");
        self.label4.text = NSLocalizedString(@"Place",@"Place");
        self.label5.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label6.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.placeholder = NSLocalizedString(@"First Name Last Name",@"First Name Last Name");
        self.feild4.placeholder = NSLocalizedString(@"Place of Publication",@"Place of Publication");
        self.feild5.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild6.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        self.label1.text = NSLocalizedString(@"Authors",@"Authors");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Place",@"Place");
        self.label4.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label5.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"LN, FN and FN LN",@"LN, FN and FN LN");
        self.feild2.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.placeholder = NSLocalizedString(@"Place of Publication",@"Place of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild5.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Place",@"Place");
        self.label4.text = NSLocalizedString(@"Publisher",@"Publisher");
        self.label5.text = NSLocalizedString(@"Year",@"Year");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Book Title",@"Book Title");
        self.feild3.placeholder = NSLocalizedString(@"Place of Publication",@"Place of Publication");
        self.feild4.placeholder = NSLocalizedString(@"Publisher Name",@"Publisher Name");
        self.feild5.placeholder = NSLocalizedString(@"Year of Publication",@"Year of Publication");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Journal",@"Journal");
        self.label4.text = NSLocalizedString(@"Volume",@"Volume");
        self.label5.text = NSLocalizedString(@"Issue",@"Issue");
        self.label6.text = NSLocalizedString(@"Year",@"Year");
        self.label7.text = NSLocalizedString(@"Pages",@"Pages");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Journal Title",@"Journal Title");
        self.feild4.placeholder = NSLocalizedString(@"Volume Number",@"Volume Number");
        self.feild5.placeholder = NSLocalizedString(@"Issue Number",@"Issue Number");
        self.feild6.placeholder = NSLocalizedString(@"Year",@"Year");
        self.feild7.placeholder = NSLocalizedString(@"Page Range",@"Page Range");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article",@"Article");
        self.label3.text = NSLocalizedString(@"Magazine",@"Magazine");
        self.label4.text = NSLocalizedString(@"Date",@"Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Magaine Title",@"Magaine Title");
        self.feild4.placeholder = NSLocalizedString(@"March 12, 2016",@"March 12, 2016");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = YES;
        self.label5.hidden = YES;
        self.cellView5.hidden = YES;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Citation (Print)"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Article Title",@"Article Title");
        self.label3.text = NSLocalizedString(@"Newspaper Title",@"Newspaper Title");
        self.label4.text = NSLocalizedString(@"Location",@"Location");
        self.label5.text = NSLocalizedString(@"Date",@"Date");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Article Title",@"Article Title");
        self.feild3.placeholder = NSLocalizedString(@"Newspaper Title (Omit The)",@"Newspaper Title (Omit The)");
        self.feild4.placeholder = NSLocalizedString(@"City, ST",@"City, ST");
        self.feild5.placeholder = NSLocalizedString(@"Feb. 14, 2016",@"Feb. 14, 2016");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = YES;
        self.label6.hidden = YES;
        self.cellView6.hidden = YES;
        
        self.feild7.hidden = YES;
        self.label7.hidden = YES;
        self.cellView7.hidden = YES;
        
        self.feild8.hidden = YES;
        self.label8.hidden = YES;
        self.cellView8.hidden = YES;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
    
#pragma mark Chicago Other Citation Setup
    
    else if ([self.templateNameString hasPrefix:@"Film / TV Citation"])
    {
        self.label1.text = NSLocalizedString(@"Author",@"Author");
        self.label2.text = NSLocalizedString(@"Title",@"Title");
        self.label3.text = NSLocalizedString(@"Director",@"Director");
        self.label4.text = NSLocalizedString(@"Original",@"Original");
        self.label5.text = NSLocalizedString(@"City",@"City");
        self.label6.text = NSLocalizedString(@"Distributor",@"Distributor");
        self.label7.text = NSLocalizedString(@"Video",@"Video");
        self.label8.text = NSLocalizedString(@"Medium",@"Medium");
        
        self.feild1.placeholder = NSLocalizedString(@"Last Name, First Name",@"Last Name, First Name");
        self.feild2.placeholder = NSLocalizedString(@"Title of Work",@"Title of Work");
        self.feild3.placeholder = NSLocalizedString(@"First Name Last Name",@"First Name Last Name");
        self.feild4.placeholder = NSLocalizedString(@"Original Release Year",@"Original Release Year");
        self.feild5.placeholder = NSLocalizedString(@"City, ST",@"City, ST");
        self.feild6.placeholder = NSLocalizedString(@"Studio/Distributor",@"Studio/Distributor");
        self.feild7.placeholder = NSLocalizedString(@"Video release year",@"Video release year");
        self.feild8.placeholder = NSLocalizedString(@"Medium",@"Medium");
        
        self.feild1.hidden = NO;
        self.label1.hidden = NO;
        self.cellView1.hidden = NO;
        
        self.feild2.hidden = NO;
        self.label2.hidden = NO;
        self.cellView2.hidden = NO;
        
        self.feild3.hidden = NO;
        self.label3.hidden = NO;
        self.cellView3.hidden = NO;
        
        self.feild4.hidden = NO;
        self.label4.hidden = NO;
        self.cellView4.hidden = NO;
        
        self.feild5.hidden = NO;
        self.label5.hidden = NO;
        self.cellView5.hidden = NO;
        
        self.feild6.hidden = NO;
        self.label6.hidden = NO;
        self.cellView6.hidden = NO;
        
        self.feild7.hidden = NO;
        self.label7.hidden = NO;
        self.cellView7.hidden = NO;
        
        self.feild8.hidden = NO;
        self.label8.hidden = NO;
        self.cellView8.hidden = NO;
        
        self.feild9.hidden = YES;
        self.label9.hidden = YES;
        self.cellView9.hidden = YES;
    }
}

- (void)sendMLAString
{
#pragma mark MLA Web String
    
    if ([self.templateNameString hasPrefix:@"E-Book Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@,</i> e-book, %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>%@, %@. Accessed %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
    }
    
    else if ([self.templateNameString hasPrefix:@"Scholarly Journal Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>vol. %@, no. %@, %@, pp. %@, %@. Accessed %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text, self.feild9.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation – No Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"\"%@.\" <i>%@.</i> %@, %@, %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text,self.feild5.text,self.feild6.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation – One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@.</i> %@, %@, %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text,self.feild5.text,self.feild6.text,self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Website Citation – No Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"<i>%@.</i> %@, %@, %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text,self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Website Citation – One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@. </i>%@, %@, %@. Accessed %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
#pragma mark MLA Print String
    
    else if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, et al. <i>%@. </i>%@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - No Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"<i>%@. </i>%@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@. </i>%@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text,self.feild4.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - Two Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, and %@. <i>%@. </i>%@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@,</i> edited by %@, vol. %@, %@, %@, pp. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>%@, pp. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>%@, p. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Scholarly Journal Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>vol. %@, no. %@, %@, pp. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark MLA Other String
    
    else if ([self.templateNameString hasPrefix:@"Film Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"<i>%@</i>. Directed by %@, performances by %@, %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Speech Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" %@, %@, %@, %@, %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Personal Interview Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text];
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Podcast Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"\"%@.\" <i>%@,</i> %@, %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
    }
    else if ([self.templateNameString hasPrefix:@"Work Of Art Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@. </i>%@. %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else
    {
    }
}
- (void)sendAPAString
{
#pragma mark APA Web String
    if ([self.templateNameString hasPrefix:@"Database Article Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@,</i> %@. Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Database Article Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@, </i>%@. Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"E-Book Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). <i>%@.</i> Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"E-Book Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@.</i> Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@.</i> Retrieved from %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@.</i> Retrieved from %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@,</i> %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@,</i> %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@. </i>Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - No Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. (%@). Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. Retrieved from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark APA Print String
    
    else if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). <i>%@.</i> %@: %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@.</i> %@: %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Published"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@ </i>(Doctoral dissertation). Retrieved from %@. (Accession No. %@)",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Unpublished"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@ </i>(Unpublished doctoral dissertation). %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. In <i>%@.</i> (Vol. %@, pp. %@). %@: %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text, self.feild9.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. In <i>%@.</i> (Vol. %@, pp. %@). %@: %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@,</i> %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@,</i> %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@,</i> %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Single Page)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, </i>p. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Multiple Pages)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, </i>pp. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark APA Other String
    
    else if ([self.templateNameString hasPrefix:@"Motion Picture Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (Producer), & %@ (Director). (%@). <i>%@</i> [Motion picture]. %@: %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Podcast Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@</i> [%@]. Retrieved from %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Television Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (Producer), & %@ (Director). (%@). <i>%@</i> [Television broadcast]. %@: %@.", self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
}
- (void)sendAPA7thString
{
#pragma mark APA Web String
    if ([self.templateNameString hasPrefix:@"E-Book Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). <i>%@.</i> %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"E-Book Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@.</i> %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@.</i>(%@), %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text, self.feild9.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (No DOI) - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@.</i>(%@), %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@.</i>(%@), %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text, self.feild9.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (With DOI) - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@.</i>(%@), %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@. </i> %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - No Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"<i>%@. </i>(%@). %@. Retrieved %@, from %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Webpage Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@.</i> %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Tweet Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. (%@). <i>%@</i>[Tweet]. %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Facebook Post Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. (%@). <i>%@</i>[Facebook Post]. %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark APA Print String
    
    else if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). <i>%@.</i> %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@.</i> %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Published"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@ </i>(%@) [Doctoral dissertation, %@]. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Dissertation Citation - Unpublished"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). <i>%@ </i>[Unpublished doctoral dissertation]. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - No Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. (%@). %@. In <i>%@</i> (%@, pp. %@). %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Encyclopedia Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. In <i>%@(ed.),</i> (%@, pp. %@). %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@, & %@ (%@). %@. <i>%@, %@</i>(%@), %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print) - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@</i>(%@), %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Article Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, %@,</i> %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Single Page)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, </i>%@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Newspaper Article Citation (Multiple Pages)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (%@). %@. <i>%@, </i>%@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark APA Other String
    
    else if ([self.templateNameString hasPrefix:@"Motion Picture Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (Director). (%@). <i>%@</i> [Film]. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Podcast Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (Host). (%@). %@ [Audio podcast episode]. In <i>%@.</i> %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Television Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@ (Writer), & %@ (Director). (%@). %@ (%@, %@) [Tv series episode]. in %@ (Executive Producer), <i>%@.</i> %@.", self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text, self.feild9.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"YouTube Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. (%@). <i>%@</i> [Video]. %@. %@",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
}
- (void)sendChicagoString
{
#pragma mark Chicago Web String
    
    if ([self.templateNameString hasPrefix:@"Journal Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@ </i>%@, no. %@ (%@): %@. %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text, self.feild9.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Magazine Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>%@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Newspaper Citation (Web)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@ </i>(%@), %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
    else if ([self.templateNameString hasPrefix:@"Webpage Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@. </i>%@. %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark Chicago Print String
    
    else if ([self.templateNameString hasPrefix:@"Article, Chapter, Essay Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" In <i>%@, </i>Edited by %@, %@. %@: %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - Author & Editor"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@, </i>Edited by %@. %@: %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - Multiple Authors"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@. </i>%@: %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Book Citation - One Author"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@. </i>%@: %@, %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Journal Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@ </i>%@, no. %@ (%@): %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Magazine Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@, </i>%@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else if ([self.templateNameString hasPrefix:@"Newspaper Citation (Print)"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. \"%@.\" <i>%@ </i>(%@), %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    
#pragma mark Chicago Other String
    
    else if ([self.templateNameString hasPrefix:@"Film / TV Citation"])
    {
        NSString *htmlString = [NSString stringWithFormat:@"%@. <i>%@. </i>Directed by %@. %@. %@: %@, %@. %@.",
                                self.feild1.text, self.feild2.text, self.feild3.text, self.feild4.text, self.feild5.text, self.feild6.text, self.feild7.text, self.feild8.text];
        
        htmlString = [htmlString stringByAppendingString:@"<style>body{font-family:'Times New Roman'; font-size:'12pt';}</style>"];
        
        NSAttributedString *attributedString = [[NSAttributedString alloc]
                                                initWithData: [htmlString dataUsingEncoding:NSUnicodeStringEncoding]
                                                options: @{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType }
                                                documentAttributes: nil
                                                error: nil
                                                ];
        NSString *titleText = self.paperTitleText.text;
        
        self.citeString = attributedString;
        self.titleString = titleText;
        self.firstFeildString = self.feild1.text;
        
    }
    else
    {
    }
}
-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

@end
