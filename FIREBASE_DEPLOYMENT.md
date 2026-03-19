# Firebase Deployment Guide

## 🎯 Your apps are ready to deploy!

I've set up everything you need. Follow these simple steps:

---

## Step 1: Login to Firebase

```bash
firebase login
```

This will open your browser. Sign in with your Google account.

---

## Step 2: Create a Firebase Project

### Option A: Create via Firebase Console (Recommended for first time)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Enter project name (e.g., `command-line-mastery`)
4. Follow the setup wizard
5. Once created, note your project ID

### Option B: Create via CLI

```bash
firebase projects:create
```

Follow the prompts to create a new project.

---

## Step 3: Initialize Firebase in this directory

```bash
firebase init hosting
```

When prompted:
- **Select existing project** or create a new one
- **Public directory:** Press Enter (already set to `public`)
- **Single-page app:** Choose **No**
- **Overwrite index.html:** Choose **No** (we already have one)
- **Set up automatic builds:** Choose **No** (not needed for now)

---

## Step 4: Deploy to Firebase!

```bash
firebase deploy
```

This will upload your apps to Firebase Hosting.

You'll get a URL like:
```
https://command-line-mastery.web.app
```

---

## 🚀 Quick Deploy (After Initial Setup)

Once you've done the above steps once, future deployments are simple:

```bash
firebase deploy
```

That's it! Your changes go live immediately.

---

## 📁 Project Structure

```
claude-playground/
├── public/                          # Your hosted files
│   ├── index.html                   # Landing page
│   ├── terminal-shortcuts-game.html # Terminal trainer
│   └── vim-mastery.html            # Vim trainer
├── firebase.json                    # Firebase config
└── .gitignore                      # Git ignore rules
```

---

## 🔧 Useful Firebase Commands

### View your deployed site locally
```bash
firebase serve
```
Visit: http://localhost:5000

### Check current project
```bash
firebase projects:list
```

### Switch projects
```bash
firebase use <project-id>
```

### View deployment history
```bash
firebase hosting:channel:list
```

### Open Firebase console
```bash
firebase open hosting
```

---

## 🌐 Custom Domain (Optional)

After deploying, you can add a custom domain:

1. Go to Firebase Console → Hosting
2. Click "Add custom domain"
3. Follow the DNS setup instructions
4. Your apps will be available at your custom domain!

---

## 📊 What Gets Deployed

Your Firebase hosting will serve:

**Landing Page** (`/`)
- Beautiful homepage with links to both apps

**Terminal Shortcuts** (`/terminal-shortcuts-game.html`)
- Interactive terminal shortcuts trainer
- Sandbox, Quiz, and Challenge modes

**Vim Mastery** (`/vim-mastery.html`)
- Full Vim editor simulator
- Modal editing practice

---

## 🔄 Updating Your Apps

Whenever you make changes:

1. Edit the files in `/public/`
2. Run `firebase deploy`
3. Changes go live in seconds!

---

## 💡 Pro Tips

### Preview before deploying
```bash
firebase serve
```

### Deploy to a preview channel first
```bash
firebase hosting:channel:deploy preview
```

### View logs
```bash
firebase hosting:channel:list
```

### Rollback to previous version
Go to Firebase Console → Hosting → Release history

---

## ❓ Troubleshooting

### "Firebase command not found"
```bash
npm install -g firebase-tools
```

### "Not authorized"
```bash
firebase logout
firebase login
```

### "No project active"
```bash
firebase use --add
```

---

## 🎉 You're All Set!

Run these commands now:

```bash
# 1. Login
firebase login

# 2. Initialize (one time)
firebase init hosting

# 3. Deploy!
firebase deploy
```

Your apps will be live at:
**https://YOUR-PROJECT-ID.web.app**

Share this URL with anyone to let them practice terminal shortcuts and Vim! 🚀

---

## Next Steps

After deployment:
- ✅ Visit your live URL
- ✅ Test both apps
- ✅ Share with friends/colleagues
- ✅ Add to your portfolio
- ✅ Tweet about it!

---

**Need help?** Firebase docs: https://firebase.google.com/docs/hosting
