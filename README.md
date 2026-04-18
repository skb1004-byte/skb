# Aisulusia Homepage

A modern, responsive homepage for aisulusia.com built with HTML5, CSS3, and JavaScript, ready for deployment on Cloudflare Pages.

## Project Structure

```
aisulusia-homepage/
├── src/                 # Source files
│   ├── index.html      # Main HTML file
│   ├── styles.css      # Styling
│   └── script.js       # Client-side JavaScript
├── public/             # Build output (generated)
├── .github/
│   └── workflows/
│       └── deploy.yml  # GitHub Actions deployment workflow
├── wrangler.toml       # Cloudflare Workers configuration
├── package.json        # NPM configuration
└── README.md          # This file
```

## Features

- ✨ Modern, responsive design
- 🎨 Beautiful gradient hero section
- 📱 Mobile-friendly layout
- ⚡ Fast loading with static files
- 🚀 Ready for Cloudflare Pages deployment
- 🔄 Smooth scrolling navigation
- 📧 Contact form (client-side processing)

## Local Development

### Prerequisites
- Node.js installed on your system
- npm or yarn

### Installation

```bash
npm install
```

### Development Server

Start the development server on http://localhost:8000:

```bash
npm run dev
```

### Build

Build the project for production:

```bash
npm run build
```

This will copy all files from `src/` to `public/` directory.

### Preview Production Build

Preview the production build locally:

```bash
npm run preview
```

## Deployment to Cloudflare Pages

### Option 1: Using Git (Recommended)

1. **Push to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/yourusername/aisulusia-homepage.git
   git push -u origin main
   ```

2. **Connect to Cloudflare Pages**
   - Go to [Cloudflare Pages Dashboard](https://dash.cloudflare.com)
   - Click "Create a project"
   - Select your GitHub repository
   - Set build command: `npm run build`
   - Set build output directory: `public`
   - Deploy

### Option 2: Using Cloudflare CLI (Wrangler)

1. **Install Wrangler**
   ```bash
   npm install -g @cloudflare/wrangler
   ```

2. **Authenticate**
   ```bash
   wrangler login
   ```

3. **Deploy**
   ```bash
   wrangler pages publish public
   ```

### Option 3: Direct Promotion (if already deployed)

Use the existing skill created earlier to promote a pre-built deployment:

```bash
# After building the project
npm run build

# Use cloudflare-pages-promote skill to promote deployment
```

## GitHub Secrets Setup

For automatic deployment via GitHub Actions, add these secrets to your repository:

1. `CLOUDFLARE_API_TOKEN` - Your Cloudflare API token with Pages permissions
2. `CLOUDFLARE_ACCOUNT_ID` - Your Cloudflare account ID

### Getting Your API Token

1. Go to [Cloudflare Dashboard](https://dash.cloudflare.com/profile/api-tokens)
2. Create a token with "Pages - Edit" permission
3. Add it as `CLOUDFLARE_API_TOKEN` secret in GitHub

### Getting Your Account ID

1. Go to [Cloudflare Dashboard](https://dash.cloudflare.com)
2. Your Account ID is visible in the right sidebar
3. Add it as `CLOUDFLARE_ACCOUNT_ID` secret in GitHub

## Configuration

### Updating Domain

To set your custom domain:

1. In `wrangler.toml`, update the routes section with your domain
2. In Cloudflare Pages dashboard, add your custom domain
3. Update DNS records if needed

### Customizing Content

- Edit `src/index.html` to change the content
- Modify `src/styles.css` for styling
- Update `src/script.js` for functionality

## Troubleshooting

### Deployment Fails with Error 522

Error 522 indicates a connection timeout. This typically happens when:
- The build output directory is incorrect (should be `public`)
- The index.html file is missing in the build output
- Cloudflare workers/pages configuration is incorrect

**Solution:**
1. Verify build output with `npm run build`
2. Check that `public/index.html` exists
3. Ensure correct directory is configured in Pages settings

### Build Script Not Running

If `npm run build` doesn't copy files:

```bash
# Manual build
mkdir -p public
cp src/index.html src/styles.css src/script.js public/
```

### Git Deployment Not Triggering

1. Verify GitHub repository is connected
2. Check build settings in Cloudflare Pages dashboard
3. Verify GitHub Actions are enabled in repository
4. Check GitHub Actions logs for deployment errors

## Performance Tips

- Files are automatically minified by Cloudflare
- CSS and JavaScript are loaded efficiently
- Images should be optimized before adding
- Use CloudFlare's performance analytics to monitor

## Browser Compatibility

- Chrome/Edge 90+
- Firefox 88+
- Safari 14+
- Mobile browsers (iOS Safari 14+, Chrome Mobile)

## License

ISC License - Feel free to use and modify as needed.

## Support

For issues with:
- **Website**: Check the code in src/ directory
- **Cloudflare Pages**: See [Cloudflare Pages Documentation](https://developers.cloudflare.com/pages/)
- **Deployment**: Use the cloudflare-pages-promote skill

## Next Steps

1. ✅ Build the homepage (DONE)
2. Add your custom content and branding
3. Test locally with `npm run dev`
4. Deploy to Cloudflare Pages
5. Monitor performance with Cloudflare Analytics

---

**Built for Cloudflare Pages** - Deploy in seconds, scale globally! 🚀

<!-- Test deployment triggered: 2026-04-18 -->

