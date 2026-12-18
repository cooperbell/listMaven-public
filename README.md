# listMaven

![app screenshots](./resources/github_image_4.png)

An iOS grocery list app I designed, built and shipped on my own. It's been live on the [App Store](https://apps.apple.com/us/app/listmaven/id1528191547) since 2020, used by a couple thousand people. I stopped active development in 2022 when I moved to Chicago.

## Features
- Manage multiple lists at once
- Organize items by user-defined categories
- Relevant item suggestions in realtime
- Send encrypted lists to other users

## Tech
- Swift / UIKit, MVVM
- Local, on-device storage. I built cloud sync on MongoDB Realm Sync, but it never shipped (Realm Sync has since been deprecated)
- Firebase (Dynamic Links, Remote Config), Mixpanel analytics
- GitHub Actions CI

This is a cleaned-up copy of the original private repo. API keys and backend config were removed, so it won't build as-is.

## Product Decisions
Most of my product work lived in GitHub issues and Figma. Here are the ones that best show how I design features and work through problems. I copied over the issues from the original repo.

### Data-driven suggestions
Issues [#1](https://github.com/cooperbell/listMaven-public/issues/1), [#2](https://github.com/cooperbell/listMaven-public/issues/2), and [#3](https://github.com/cooperbell/listMaven-public/issues/3). Here, I work through an algorithm to improve how listMaven suggests items in real time as the user types. In #1, I design and implement a data model to capture information whenever a user adds an item. In #2, I work out an algorithm to make the suggestions "smarter". By #3, ChatGPT had come out, and I used it to help me finish working out the algorithm.

### Designing and debugging "Send via listMaven"
Issues [#4](https://github.com/cooperbell/listMaven-public/issues/4) and [#5](https://github.com/cooperbell/listMaven-public/issues/5). "Send via listMaven" let users share a list with anyone through an encrypted link that held the entire list. I designed the send flow in [Figma](https://www.figma.com/design/Vp1GzIJ2pOJBMv2BSgdhtk/send-via-listmaven-link-prompt?t=9fwsFJkQno110Hvy-0). After it shipped, users started emailing me that it was breaking. In #4, I work through how to log the failures and find the cause: large lists made the link longer than Firebase allowed. In #5, I replace the vague "can't send this list" error with one that tells the user their list is too large.

### Keep Screen Awake feature
Issue [#6](https://github.com/cooperbell/listMaven-public/issues/6). Here, I design a button that keeps the screen on while you're in a list. A teammate raises concerns about battery life and security, so I look at how other grocery apps do it and land on something safer: it lives in the list, it's obvious when it's on, and it turns off when you leave.

### Killing my own idea for something simpler
Issue [#7](https://github.com/cooperbell/listMaven-public/issues/7). I consider provisioning an S3 bucket for a feature that I realized could just be a simple query in my analytics service.

## Product/UI Design
I designed features in Figma before building them. Here are the files that best show how I went about designing listMaven:

- [Add new item view](https://www.figma.com/design/vD7fPEIOmJnzjvBHPeN2Fc/Add-new-item-view?t=9fwsFJkQno110Hvy-0): Here I mock up one of the trickiest (and most used) views in the app and work out every state it can be in, like the keyboard appearing and subviews expanding and collapsing.
- [V2 Design](https://www.figma.com/design/wEQOuBS27lvgi7xNdHN4vC/V2-Design?t=9fwsFJkQno110Hvy-0): V2 was a major overhaul that took months. I hired a designer to help with color schemes, icons, and marketing materials. This is the version currently on the App Store.