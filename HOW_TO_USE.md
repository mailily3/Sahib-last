# How to Use - Activity Management Screens

## 📱 User Guide

This guide will help you understand how to use the Activity Management screens in the Flutter application. Whether you want to create new activities or join existing ones, this guide covers everything you need to know.

---

## 🆕 Adding a New Activity

### Step 1: Access the Add Activity Screen
- **From Main Menu**: Tap the "Add Activity" button or floating action button
- **From Activities List**: Tap the "+" icon in the top right corner
- **Navigation**: The screen will open with a form to fill out

### Step 2: Fill Out the Activity Form

#### Required Information (Must be filled):
1. **Activity Name** 📝
   - Enter a clear, descriptive name for your activity
   - Example: "Weekend Hiking Trip" or "Arabic Language Workshop"

2. **Maximum Participants** 👥
   - Enter the maximum number of people who can join
   - Use numbers only (e.g., 10, 25, 50)

3. **Location** 📍
   - Enter the venue or meeting point
   - Example: "Central Park" or "Community Center, Room 3"

4. **Activity Type** 🏷️
   - Choose a category that best describes your activity
   - Options include: Sport, Culture, Education, Technology, Food, Art, Music, Travel, Health, Nature, Social, Volunteer

5. **Description** 📄
   - Provide detailed information about the activity
   - Include what participants can expect, what to bring, etc.

6. **Organizer Name** 👤
   - Enter your name or the organizer's name
   - This will be visible to participants

#### Optional Information:
7. **Contact Information** 📞
   - Phone number, email, or other contact details
   - Participants can use this to reach you

8. **Requirements** ✅
   - Any prerequisites or items participants need
   - Example: "Bring comfortable shoes" or "Basic knowledge required"

### Step 3: Set Date and Time
- **Tap the Date/Time Field**: Opens date and time pickers
- **Select Date**: Choose from available dates (up to 1 year in advance)
- **Select Time**: Pick the exact time for your activity
- **Validation**: Past dates are not allowed

### Step 4: Add an Image (Optional)
- **Tap the Image Area**: Opens your device's gallery
- **Select Image**: Choose a relevant photo for your activity
- **Preview**: The image will appear in the form
- **No Image**: If you don't add an image, a default icon will be used

### Step 5: Submit the Activity
- **Review**: Double-check all your information
- **Tap "إضافة النشاط"**: The "Add Activity" button
- **Loading**: A spinner will show while the activity is being created
- **Success**: You'll be returned to the previous screen
- **Error**: If there's an issue, an error message will appear

---

## 📋 Viewing All Activities

### Step 1: Access the Activities List
- **From Main Menu**: Tap "All Activities" or "Activities"
- **Auto-loading**: The screen automatically loads all available activities
- **Loading Indicator**: A spinner shows while data is loading

### Step 2: Browse Activities

#### Activity Card Information:
Each activity card shows:
- **Activity Name**: The title of the activity
- **Activity Type**: Color-coded badge showing the category
- **Location**: Where the activity takes place
- **Date & Time**: When the activity is scheduled
- **Participant Count**: Current/Maximum participants with progress bar
- **Activity Image**: Custom image or category icon

#### Visual Indicators:
- **Green Progress Bar**: Activity has available spots
- **Red Progress Bar**: Activity is full
- **Join Button**: "+" button to join (disabled if full)
- **Block Icon**: Shows when activity is full

### Step 3: Join an Activity

#### Before Joining:
- **Check Availability**: Look at the participant count
- **Read Details**: Tap the activity card to see full information
- **Verify Time**: Make sure you can attend

#### Joining Process:
1. **Tap the "+" Button**: On any available activity
2. **Authentication**: You must be logged in to join
3. **Validation**: System checks if you can join
4. **Confirmation**: Success message appears
5. **Update**: Participant count increases immediately

#### What Happens When You Join:
- **Participant Count**: Increases by 1
- **Your Status**: You're now registered for the activity
- **Real-time Update**: Changes appear immediately
- **No Duplicates**: You can't join the same activity twice

### Step 4: View Activity Details
- **Tap Anywhere on Card**: Opens detailed view
- **Full Information**: See all activity details
- **Organizer Contact**: Get in touch with the organizer
- **Requirements**: Check what you need to bring/prepare

---

## 🎯 Activity Categories

The app supports 13 different activity types, each with its own color and icon:

| Category | Arabic | English | Color | Icon |
|----------|--------|---------|-------|------|
| **Sport** | رياضة | Sport | Green | ⚽ |
| **Culture** | ثقافة | Culture | Purple | 📚 |
| **Education** | تعليم | Education | Blue | 🎓 |
| **Technology** | تقنية | Technology | Indigo | 💻 |
| **Food** | طعام | Food | Orange | 🍽️ |
| **Art** | فن | Art | Pink | 🎨 |
| **Music** | موسيقى | Music | Red | 🎵 |
| **Travel** | سفر | Travel | Teal | ✈️ |
| **Health** | صحة | Health | Lime | 💪 |
| **Nature** | طبيعة | Nature | Emerald | 🌲 |
| **Social** | اجتماعي | Social | Amber | 👥 |
| **Volunteer** | تطوع | Volunteer | Violet | 🤝 |
| **General** | عام | General | Blue | 📅 |

---

## 📱 Responsive Design

The app adapts to different screen sizes:

### Mobile (≤600px)
- **Compact Layout**: Smaller cards and text
- **Touch-Friendly**: Large touch targets
- **Single Column**: Activities stack vertically

### Tablet (601-900px)
- **Medium Layout**: Balanced spacing
- **Two Columns**: More activities visible
- **Enhanced Icons**: Larger activity icons

### Desktop (>900px)
- **Large Layout**: Maximum information visible
- **Multiple Columns**: Efficient use of space
- **Hover Effects**: Interactive elements

---

## 🔄 Real-Time Features

### Live Updates
- **New Activities**: Appear immediately when created
- **Participant Changes**: Update in real-time
- **No Refresh Needed**: Changes happen automatically

### Synchronization
- **Cross-Device**: Changes sync across all your devices
- **Offline Support**: Basic functionality when offline
- **Data Consistency**: All users see the same information

---

## ⚠️ Important Notes

### Before Creating an Activity:
- **Be Specific**: Provide clear, detailed information
- **Choose Right Category**: Helps others find your activity
- **Set Realistic Limits**: Don't overestimate capacity
- **Add Contact Info**: So participants can reach you

### Before Joining an Activity:
- **Check Your Schedule**: Make sure you can attend
- **Read Requirements**: Bring necessary items
- **Contact Organizer**: If you have questions
- **Be Respectful**: Don't join if you might not show up

### Technical Requirements:
- **Internet Connection**: Required for most features
- **User Account**: Must be logged in to join activities
- **Permissions**: Camera/gallery access for images
- **Storage**: Some space needed for images

---

## 🆘 Troubleshooting

### Common Issues:

#### Can't Add Activity:
- **Check Internet**: Ensure you have a connection
- **Fill Required Fields**: All mandatory fields must be completed
- **Valid Date**: Make sure date is in the future
- **Image Size**: Try a smaller image if upload fails

#### Can't Join Activity:
- **Login Required**: Make sure you're signed in
- **Activity Full**: Check if there are available spots
- **Already Joined**: You can't join the same activity twice
- **Network Issues**: Try refreshing the screen

#### Images Not Loading:
- **Check Permissions**: Allow camera/gallery access
- **Try Again**: Sometimes images take time to load
- **Different Image**: Try selecting a different photo
- **Clear Cache**: Restart the app if needed

### Getting Help:
- **Contact Support**: Use the app's help section
- **Check FAQ**: Common questions and answers
- **Report Issues**: Let developers know about problems
- **Community**: Ask other users for advice

---

## 🎉 Tips for Best Experience

### Creating Great Activities:
- **Be Descriptive**: Help participants know what to expect
- **Add Photos**: Visual content attracts more interest
- **Set Clear Times**: Avoid confusion about scheduling
- **Include Requirements**: Help participants prepare

### Finding Activities:
- **Browse Regularly**: New activities are added frequently
- **Check Categories**: Use filters to find specific types
- **Read Details**: Don't just look at titles
- **Contact Organizers**: Ask questions before joining

### Being a Good Participant:
- **Show Up**: Don't join if you can't attend
- **Be On Time**: Respect the organizer's schedule
- **Follow Requirements**: Bring what's needed
- **Be Respectful**: Follow activity guidelines

---

*This guide covers the basic usage of the Activity Management screens. For technical details and developer information, please refer to the `SCREEN_DOCUMENTATION.md` file.* 