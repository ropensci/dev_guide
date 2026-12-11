# 9  Editorial management

Guidance for managing the editorial team and the [dev guide](#bookrelease).

## 9.1 Recruiting new editors

Recruiting new editors and maintaining a sufficient and well-balanced editorial board is a responsibility of the [Software Review Lead](https://ropensci.org/about/#team), with support and advice from the editorial board.

- New editors are generally recruited whenever there aren’t enough editors to handle current submissions, although guest editors may also be invited for specific submissions.

- Current editorial load can be seen on the [“*Editors*” page of our dashboard](https://dashboard.ropensci.org/editors.html).

### 9.1.1 Searching for a new editor

Places for the Software Review Lead to start looking for new editors include:

- The [*Community Leaderboard* page of our editorial dashboard](https://dashboard.ropensci.org/community.html), to help identify people who have contributed a lot yet not helped as editors.

- The list of [*Reviewers and former editors*](https://ropensci.org/software-review/#reviewers).

- Alternatively, ask the current editorial board for suggestions and nominations.

Decisions on new editors should generally be made by the entire team, by following this general procedure:

- Start a private Slack channel for discussion and add all editors.

  - A new, private channels is important to separate discussions from the general editors channel that future editors will join.

  - Ping in general editors channel to ensure all get notified of new private channel.

  - Use that channel to ask for general nominations, or for opinions on potential candidates.

- You can copy and adapt the following message to start the channel:

  \`\`\`md You’ve all been invited to this channel to discuss a new member of our editorial board. This channel is private and will be deleted as soon as we have sufficient agreement. The discussion is intended to be constructive and non-adversarial. Please do not take any screenshot, and try to refrain from overtly negative opinions. Then either:

  - Name and briefly describe any particular candidate(s); or
  - State that you’re looking for nominations, along with any particular wishes (such as specific expertise) \`\`\`

- Focus on new members who will sustain the [diversity](https://ropensci.org/blog/2025/02/05/no-science-without-deia/) and global representativeness of the editorial team.

- Wait for a majority of editors to chime in before inviting someone. Leave around one week to respond.

- Delete the private Slack channel once new editor has accepted invitation.

### 9.1.2 Inviting a new editor

- Editorial committee members generally start by being [guest editors](softwarereview_editor.llms.md#guesteditor) for an initial, trial submission.

- Send an email.

&nbsp;

    We would like to invite you to join the rOpenSci editorial board as a full member. [SPECIFIC REASONS FOR INVITATION (MENTION CONTRIBUTIONS TO ROPENSCI)]. 
    We think you would make a wonderful addition to the team.

    [IF GUEST EDITOR:You are familiar with the editor's role as you've been a guest editor].  We aim for editors to handle four packages per year ([IF GUEST EDITOR including the one you just finished!]).  
    We ask that editors make an informal commitment of serving for two years, and re-evaluate their participation after that.  
    On a short-term basis, any editor can decline to handle a package or say, "I'm pretty busy, I can't handle a new package for a few weeks."

    In addition to handling packages, editors weigh in on group editorial decisions, such as whether a package is in-scope, and determining updates to our policies. 
    We generally do this through Slack, which we expect editors to be able to check regularly. 
    We have editorial board calls annually.  
    We also rotate Editor-in-Chief responsibilities (first-pass scope decisions and assigning editors) amongst the board about quarterly. 
    You'll have the opportunity to enter this rotation once you have been on the board for some time, usually at least six months. 
    Some of us also take on bigger projects to improve the peer-review process, though this is entirely optional. 

    We hope that you'll join the board!  
    It's an exciting time for peer-review at rOpenSci.

    Please give this some thought, ask us any questions you have, and let us know whether you can join us.

    Best,
    [EDITOR], on behalf of the rOpenSci Editorial Board

- On completion of guest editorship, they are generally asked whether they would like to become full members.

## 9.2 Onboarding a new editor

- Add to [“team.json” file of website](https://github.com/ropensci/roweb3/blob/main/data/team/team.json) with `"editor": true`, and also `"stats": true` for stats editors. That will automatically add new editors to the editorial team shown on the [rOpenSci website](https://ropensci.org/software-review/).

- Inform rOpenSci community manager so that an introductory blog post can be put together.

- If they haven’t already done so as guest editors, request that the new editor turn on [two-factor authentication (2FA) for GitHub](https://docs.github.com/en/authentication/securing-your-account-with-two-factor-authentication-2fa).

- Invite them to the rOpenSci GitHub organization as member, as a member of the [`editors` team](https://github.com/orgs/ropensci/teams/editors), and also [`stats-editors`](https://github.com/orgs/ropensci/teams/stats-editors) team for stats editors. This will give them appropriate permissions, and ensure that they appear in [the editors dashboard](https://dashboard.ropensci.org/editors).

- Invite them to the AirTable database of software review (linked in the description of the editors-only channel on Slack). Ensure invitation is “Read only”.

- Update the “editor” field in the Airtable “reviewers-prod” table (this is used to identify and list current editors within this *Dev Guide*).

- Invite them to the private “editors-only” channel in rOpenSci’s Slack workspace (and to the Slack workspace in general if they’re not yet there).

- Once they’re in the “editors-only” channel, post a welcome message pinging all editors.

## 9.3 Pausing an editor

Editors sometimes need breaks too. To pause an editor:

- Remove them from the [GitHub “editors” team](https://github.com/orgs/ropensci/teams/editors), along with the [“stats-editors” team](https://github.com/orgs/ropensci/teams/stats-editors) if appropriate.

- Set their Airtable “vacation” status, including an approximate date when they might return.

- To “unpause” them, simply revert these changes.

## 9.4 Offboarding an editor

- Thank them for their work!

- Inform rOpenSci community manager or other staff members, to ensure our newsletter will announce their departure, and thank them.

- Remove them from the “editors-only” channel.

- Remove them from <https://github.com/orgs/ropensci/teams/editors/members> and sub-team.

- Update [“team.json” on website](https://github.com/ropensci/roweb3/blob/main/data/team/team.json) by replacing “roles” with “past_roles”, and adding new field, `alumnus: "true"`.

- Remove their access to the Airtable workspace.

  - From the “interface” view, pull down main menu at top-left and enter “View Data”
  - Click “Share” button on top right, and then “People with access”
  - Click checkbox on left on editor to be removed, and “Remove 1 collaborator”.

- Change their “editor” label in the Airtable “reviewers-prod” data to “Emeritus”

- The (past-)editors lists in both the [dev_guide chapter introducing software review](https://github.com/ropensci/dev_guide/blob/main/softwarereview_intro.Rmd) and the [software-review README](https://github.com/ropensci/software-review/blob/main/README.Rmd) are automatically populated from the AirTable data. Updates are run daily, so check a day after AirTable updates to ensure both have been updated.

## 9.5 Putting the system on pause

If you want to put the system on a break for instance over the holidays, before leaving:

- Add a vacation message to the `about` field of issue templates. [Example PR](https://github.com/ropensci/software-review/pull/679/files).
- Add a vacation message to the bot’s standard welcome response. [Example PR](https://github.com/ropensci-org/buffy/pull/108).

Upon resuming activities:

- Remove the vacation message from issue templates. [Example PR](https://github.com/ropensci/software-review/pull/680).
- Remove the vacation message from the bot’s standard welcome response. [Example commit](https://github.com/ropensci-org/buffy/commit/500cfa07ca9dbaa138ca63eb255996e6f7331088).

## 9.6 Managing a dev guide release

If you are in charge of managing a release of the very book you are reading, use [the book release guidance](bookreleaseissue.llms.md) as an issue template to be posted [in the dev guide issue tracker](https://github.com/ropensci/dev_guide/issues), and do not hesitate to ask questions to other editors.

### 9.6.1 Dev guide governance

For very small amendments to the dev guide, no PR review is needed. For larger amendments, request review from at least a few editors (if none participated in the discussion related to the amendment, request a review from all of them on GitHub, and in the absence of any reaction merge after a week).

Two weeks before a dev guide release, once the PR from dev to master **and the release blog post** are ready for review, all editors should be pinged by GitHub (“review request” on the PR from dev to master) and Slack, but the release doesn’t need all of them to explicitly approve the release.

### 9.6.2 Blog post about a release

The blog post about a release will be reviewed [by editors](#devguidegov), and one of `@ropensci/blog-editors`.

#### 9.6.2.1 Content

Refer to the [general rOpenSci blogging guidance](https://blogguide.ropensci.org/), and the more specific guidance below.

[First example of such a post](https://ropensci.org/blog/2019/05/16/dev-guide-update/); [second example](https://ropensci.org/blog/2019/10/08/dev-guide-update-fall19/).

The blog post should mention all important items from the [changelog](booknews.llms.md) organized in (sub)sections: e.g. a section about big change A, another one about big change B, and one about smaller changes lumped together. Mention the most important changes first.

For each change made by an external contributor, thank them explicitly using the information from the changelog. E.g. `[Matt Fidler](https://github.com/mattfidler/) amended our section on Console messages [ropensci/dev_guide#178](https://github.com/ropensci/dev_guide/pull/178).`.

At the end of the post, mention upcoming changes by linking to open issues in the issue tracker, and invite readers to contribute to the dev guide by opening issues and participating in open discussions. Conclusion template:

``` markdown
In this post we summarized the changes incorporated into our book ["rOpenSci Packages: Development, Maintenance, and Peer Review"](https://devguide.ropensci.org/) over the last X months.
We are grateful for all contributions that made this release possible.
We are already working on updates for our next version, such as ISSUE1, ISSUE2.
Check out the [the issue tracker](https://github.com/ropensci/dev_guide/issues/) if you'd like to contribute.
```

#### 9.6.2.2 Authorship

The editor writing the post is the first author, other editors are listed in alphabetical order.
