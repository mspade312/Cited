//
//  MultiCiteList.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import "MultiCiteList.h"
#import "CustomBackground.h"
#import "TemplateCell.h"
#import "AppDelegate.h"
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface MultiCiteList ()<MFMailComposeViewControllerDelegate,GADBannerViewDelegate>

@property (strong, nonatomic) IBOutlet UINavigationItem *barTitle;
@property(nonatomic, strong) IBOutlet DFPBannerView *bannerView;

@end

@implementation MultiCiteList

@synthesize fetchedResultsController = __fetchedResultsController;
@synthesize managedObjectContext = __managedObjectContext;
@synthesize selectedCite;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [super viewDidLoad];
    
    self.tableView.separatorColor = [UIColor clearColor];
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        self.tableView.rowHeight = 66.0;
    }
    else
    {
        self.tableView.rowHeight = 66.0;
    }
    self.barTitle.title = self.selectedName.name;
    self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/3163118545";
    self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    [self.bannerView loadRequest:[DFPRequest request]];
    self.bannerView.delegate = self;    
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

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self setupFetchedResultsController];
    
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.Cited.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

- (void)setupFetchedResultsController
{
    
    NSString *entityName = @"Citation";
    NSFetchRequest *request = [NSFetchRequest fetchRequestWithEntityName:entityName];
    
    NSString *predicateString1, *predicateString2;
    NSPredicate *predicate1, *predicate2;
    
    predicateString1 = @"Cite";
    predicate1 = [NSPredicate predicateWithFormat:@"type == %@", predicateString1];
    
    predicateString2 = self.selectedName.name;
    predicate2 = [NSPredicate predicateWithFormat:@"name == %@", predicateString2];
    
    NSPredicate *predicate = [NSCompoundPredicate andPredicateWithSubpredicates:@[predicate1, predicate2]];
    request.predicate = predicate;
    
    request.sortDescriptors = [NSArray arrayWithObject:[NSSortDescriptor sortDescriptorWithKey:@"author" ascending:YES selector:@selector(localizedCaseInsensitiveCompare:)]];
    
    AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
    NSManagedObjectContext* context = appDelegate.managedObjectContext;
    
    self.fetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:request
                                                                        managedObjectContext:context sectionNameKeyPath:nil cacheName:nil];
    [self performFetch];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *CellIdentifier = @"Multi Cite Cell";
    TemplateCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[TemplateCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
    }
    Citation *note = [self.fetchedResultsController objectAtIndexPath:indexPath];
    
    cell.nameLabel.text = note.name;
    cell.nameTextview.attributedText = note.text;
    cell.templateCellView.layer.cornerRadius = 2;
    cell.templateCellView.layer.masksToBounds = NO;
    cell.templateCellView.layer.shadowOffset = CGSizeMake(1, 2);
    cell.templateCellView.layer.shadowColor = [UIColor blackColor].CGColor;
    cell.templateCellView.layer.shadowOpacity = 0.2;
    cell.templateCellView.layer.shadowRadius = 5;
    if (@available(iOS 13.0, *)) {
        cell.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        
    }
    
    cell.accessoryType = UITableViewCellAccessoryNone;
    
    return cell;
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        [self.tableView beginUpdates];
        Citation *notesToDelete = [self.fetchedResultsController objectAtIndexPath:indexPath];
        
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        
        [context deleteObject:notesToDelete];
        [context save:nil];
        [self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
        [self performFetch];
        [self.tableView endUpdates];
    }
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([segue.identifier isEqualToString:@"Add Cite"])
    {
        MultiTemplates *addNotesController = segue.destinationViewController;
        addNotesController.titleString = self.selectedName.name;
        addNotesController.formatString = self.selectedName.format;
        
    }
    else if ([segue.identifier isEqualToString:@"Edit Cite"])
    {
        EditMultiCite *reviewNotesController = segue.destinationViewController;
        AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
        NSManagedObjectContext* context = appDelegate.managedObjectContext;
        reviewNotesController.managedObjectContext = context;
        
        NSIndexPath *indexPath = [self.tableView indexPathForSelectedRow];
        self.selectedCite = [self.fetchedResultsController objectAtIndexPath:indexPath];
        reviewNotesController.cite = self.selectedCite;
    }
    else {
        NSLog(@"Unidentified Segue Attempted!");
    }
}

-(IBAction)cancel:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

-(IBAction)emailButton:(id)sender
{
    [self emailButton];
}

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
    NSString *entityName = @"Citation";
    NSFetchRequest *request = [NSFetchRequest fetchRequestWithEntityName:entityName];
    
    NSString *predicateString1, *predicateString2;
    NSPredicate *predicate1, *predicate2;
    
    predicateString1 = @"Cite";
    predicate1 = [NSPredicate predicateWithFormat:@"type == %@", predicateString1];
    
    predicateString2 = self.selectedName.name;
    predicate2 = [NSPredicate predicateWithFormat:@"name == %@", predicateString2];
    
    NSPredicate *predicate = [NSCompoundPredicate andPredicateWithSubpredicates:@[predicate1, predicate2]];
    
    request.predicate = predicate;
    
    AppDelegate* appDelegate = [AppDelegate sharedAppDelegate];
    NSManagedObjectContext* context = appDelegate.managedObjectContext;
    NSArray *emailArray = [context executeFetchRequest:request error:nil];
    
    if (emailArray == nil || [emailArray count] == 0)
    {
        MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
        picker.mailComposeDelegate = self;
        [picker setMessageBody:@" " isHTML:YES];
        [self presentViewController:picker animated:YES completion:nil];
    }
    else
    {
        NSMutableAttributedString *emailString = [[NSMutableAttributedString alloc] init];
        NSAttributedString *jointElement = [[NSAttributedString alloc] initWithString:@" \r\r"];
        for (int i = 0; i < [[emailArray valueForKey:@"text"] count] -1; i ++)
        {
            [emailString appendAttributedString:[[emailArray valueForKey:@"text"] objectAtIndex:i]];
            [emailString appendAttributedString:jointElement];
        }
        [emailString appendAttributedString:[[emailArray valueForKey:@"text"] lastObject]];
        
        NSDictionary *documentAttributes = @{NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType};
        NSData *htmlData = [emailString dataFromRange:NSMakeRange(0, emailString.length) documentAttributes:documentAttributes error:NULL];
        NSString *htmlString = [[NSString alloc] initWithData:htmlData encoding:NSUTF8StringEncoding];
        
        NSData *data = [emailString dataFromRange: NSMakeRange(0, emailString.length) documentAttributes:@{ NSDocumentTypeDocumentAttribute: NSHTMLTextDocumentType } error:NULL];
        
        MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
        picker.mailComposeDelegate = self;
        [picker setMessageBody:htmlString isHTML:YES];
        [picker addAttachmentData:data mimeType:@"application/msword" fileName:[NSString stringWithFormat:@"%@.docx",@"Work Cited Rough Draft"]];
        [self presentViewController:picker animated:YES completion:nil];
        
    }
    
}

-(void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError *)error
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
