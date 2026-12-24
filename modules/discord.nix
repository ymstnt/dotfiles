{ nixcord, ... }:

{
  imports = [ nixcord.nixosModules.nixcord ];

  programs.nixcord = {
    enable = true;
    user = "ymstnt";

    discord = {
      electron = {
        enable = true;
        krisp.enable = true;
        openASAR.enable = true;
        clientMod = "equicord";
      };
      phoenix = {
        enable = true;
        clientMod = "sunbird";
        patch.enable = true;
      };
    };

    config = {
      plugins = {
        accountPanelServerProfile.enable = true;
        addAttachments.enable = true;
        alwaysTrust.enable = true;
        betterBackreading.enable = true;
        betterCommands.enable = true;
        betterGifAltText.enable = true;
        betterPlusReacts.enable = true;
        betterRoleContext.enable = true;
        betterSettings.enable = true;
        betterUploadButton.enable = true;
        betterYouTubeEmbeds.enable = true;
        biggerStreamPreview.enable = true;
        blurNsfw.enable = true;
        clearUrls.enable = true;
        concatenatedComponentExtractor.enable = true;
        concatenatedModules.enable = true;
        consoleJanitor.enable = true;
        consoleShortcuts.enable = true;
        copyEmojiMarkdown.enable = true;
        crashHandler.enable = true;
        directFileDownload.enable = true;
        equicordHelper.enable = true;
        equicordToolbox.enable = true;
        equiTweaks = {
          enable = true;
          noMirroredCamera = true;
          removeActivitySection = true;
          showYourOwnActivityButtons = true;
          refreshSlashCommands = true;
          restoreFileDownloadButton = true;
          noModalAnimation = true;
          noBulletPoints = true;
          disableAdoptTagPrompt = true;
          hideVoiceIndicatorForMutedChannels = true;
          noOnboarding = true;
          removeChannelSuggestions = true;
        };
        experiments.enable = true;
        expressionManager.enable = true;
        fakeNitro = {
          enable = true;
          enableEmojiBypass = false;
        };
        fakeProfileThemes.enable = true;
        findReply.enable = true;
        fixDiscordCss.enable = true;
        fixFileExtensions.enable = true;
        fixSpotifyEmbeds.enable = true;
        flattenCopyServerInfo.enable = true;
        folderNotificationSettings.enable = true;
        forceOwnerCrown.enable = true;
        globalBadges.enable = true;
        hideChatButtons.enable = true;
        hideMessages.enable = true;
        hideServers.enable = true;
        imageZoom = {
          enable = true;
          size = 206.04693140794225;
          zoom = 3.4000000000000004;
        };
        keepCurrentChannel.enable = true;
        memberCount.enable = true;
        micLoopbackTester.enable = true;
        musicControls = {
          showSpotifyControls = true;
        };
        noF1.enable = true;
        noMiddleClickPaste.enable = true;
        noNitroUpsell.enable = true;
        notificationVolume = {
          enable = true;
          notificationVolume = 50.0;
        };
        noTrack.enable = true;
        noTypingAnimation.enable = true;
        questify = {
          enable = true;
          questButtonDisplay = "unclaimed";
          questButtonBadgeCount = 1;
          newQuestAlertSound = "bit_message1";
          ignoredQuestIds = {
            questIDs = [
              "1565599842900643881"
              "1575022747086626938"
            ];
          };
          newQuestAlertVolume = 5;
          allowChangingDangerousSettings = true;
          questCompletedAlertVolume = 5;
          lastQuestPageSort = "suggested";
          acknowledgedNotices = {
            quest-ban-warning-2026-08-07 = true;
            quest-ban-warning-2026-08-26 = true;
          };
          preventNotificationCombinations = [
            "4:STREAM_ON_DESKTOP"
            "4:PLAY_ON_PLAYSTATION"
            "4:PLAY_ON_XBOX"
            "2:WATCH_VIDEO"
            "2:WATCH_VIDEO_ON_MOBILE"
            "2:ACHIEVEMENT_IN_ACTIVITY"
            "2:ACHIEVEMENT_IN_GAME"
            "2:PLAY_ACTIVITY"
            "2:PLAY_ON_DESKTOP"
            "2:PLAY_ON_DESKTOP_V2"
            "2:STREAM_ON_DESKTOP"
            "2:PLAY_ON_PLAYSTATION"
            "2:PLAY_ON_XBOX"
            "3:STREAM_ON_DESKTOP"
            "3:PLAY_ON_PLAYSTATION"
            "3:PLAY_ON_XBOX"
            "1:WATCH_VIDEO"
            "1:WATCH_VIDEO_ON_MOBILE"
            "1:ACHIEVEMENT_IN_ACTIVITY"
            "1:ACHIEVEMENT_IN_GAME"
            "1:PLAY_ACTIVITY"
            "1:PLAY_ON_DESKTOP"
            "1:PLAY_ON_DESKTOP_V2"
            "1:STREAM_ON_DESKTOP"
            "1:PLAY_ON_PLAYSTATION"
            "1:PLAY_ON_XBOX"
            "5:STREAM_ON_DESKTOP"
            "5:PLAY_ON_PLAYSTATION"
            "5:PLAY_ON_XBOX"
          ];
          autoCompleteQuestCombinations = [
            "4:WATCH_VIDEO"
            "4:PLAY_ON_DESKTOP"
            "3:WATCH_VIDEO"
            "3:PLAY_ON_DESKTOP"
            "5:WATCH_VIDEO"
            "5:PLAY_ON_DESKTOP"
          ];
        };
        relationshipNotifier.enable = true;
        remixRevived.enable = true;
        replaceGoogleSearch = {
          enable = true;
          replacementEngine = "Kagi";
        };
        searchFix.enable = true;
        settings.enable = true;
        showMessageEmbeds.enable = true;
        showSongName.enable = true;
        silentMessageToggle = {
          enable = true;
          silent = false;
        };
        silentTyping.enable = true;
        spotifyCrack.enable = true;
        startupTimings.enable = true;
        supportHelper.enable = true;
        textReplace = {
          enable = true;
          stringRules = [
            {
              name = "FixHardverapró";
              find = "https://hardverapro.hu";
              replace = "https://fixhardverapro.hu";
              onlyIfIncludes = "";
              scope = "allMessages";
              id = "827a93ff-a3f5-465a-aa12-226c1be0aba9";
            }
          ];
          regexRules = [ ];
        };
        typingIndicator = {
          enable = true;
          indicatorMode = 1;
        };
        userPfp.enable = true;
        usrbg.enable = true;
        validUser.enable = true;
        vcNarrator = {
          voice = "English (America) espeak-ng";
        };
        viewIcons.enable = true;
        voiceChatDoubleClick.enable = true;
        whoReacted.enable = true;
        sunbird = {
          desktop-themes.enable = false;
          disable-call-idle = {
            dmCall = false;
          };
          fakenitro.enable = false;
          fix-embeds = {
            received = false;
          };
          global-badges = {
            badgeVault = true;
          };
          hide-composer-buttons = {
            voice = true;
          };
          new-guild-settings = {
            hideMutedChannels = true;
            messages = "1";
          };
          questify = {
            hide = "claimed";
          };
          text-replace = {
            rules = "https://hardverapro.hu=>https://fixhardverapro.hu";
          };
        };
      };
    };
    extraConfig.plugins = {
      Anammox = {
        enable = true;
        dms = false;
        billing = true;
        gift = true;
        emojiList = true;
        serverBoost = true;
        quests = false;
      };
      BetterNotesBox = {
        enable = true;
        hide = false;
        noSpellCheck = true;
      };
      Downloadify = {
        enable = true;
        displayStatus = true;
        statusDuration = 2.5;
        voiceMessages = true;
        allowUnicode = true;
        overwriteFiles = false;
        defaultDirectory = "/home/ymstnt/Downloads";
      };
      equiTweaks = {
        disableCreateDMButton = false;
        disableDMContextMenu = false;
        noDefaultHangStatus = false;
      };
      FakeProfileThemesAndEffects = {
        enable = true;
        prioritizeNitro = false;
        hideBuilder = false;
      };
      FavoriteGifSearch = {
        enable = true;
        searchOption = "hostandpath";
      };
      FixYoutubeEmbeds = {
        enable = true;
        youtubeDescription = false;
      };
      globalBadges = {
        showPrefix = true;
        showSuffix = false;
        showModStyle = "none";
      };
      imageZoom = {
        showMetadata = true;
      };
      Jumpscare = {
        imageSource = "https://github.com/Equicord/Equibored/blob/main/icons/jumpscare/troll.gif?raw=true";
        audioSource = "https://github.com/Equicord/Equibored/raw/main/sounds/jumpscare/trollolol.mp3?raw=true";
        chance = 1000;
      };
      questify = {
        disableRelocationNotices = true;
      };
      silentTyping = {
        blockAllTypingIndicators = false;
        blockAllIsTyping = false;
      };
      userPfp = {
        dbSource = "https://userpfp.github.io/UserPFP/source/data.json";
      };
    };
  };
}
