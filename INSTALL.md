# YouTube Metadata Optimizer - INSTALL

## Installation Instructions

### macOS / Linux

1. **Download and extract:**
   ```bash
   unzip youtube-optimizer.zip
   cd youtube-optimizer
   ```

2. **Make executable:**
   ```bash
   chmod +x youtube-optimizer.sh
   ```

3. **Test:**
   ```bash
   ./youtube-optimizer.sh --full "test video topic"
   ```

4. **Optional: Add to system PATH:**
   ```bash
   # For macOS/Linux
   cp youtube-optimizer.sh /usr/local/bin/youtube-optimizer

   # Now you can use from anywhere:
   youtube-optimizer --full "any topic"
   ```

### Usage Examples

```bash
# Full metadata package
youtube-optimizer --full "How I optimized my game performance"

# Just a viral title
youtube-optimizer --title-only "Unity terrain tips"

# SEO description only
youtube-optimizer --desc-only "Indie game marketing"

# Tags for search
youtube-optimizer --tags-only "Mobile game development"
```

### Troubleshooting

**Permission denied:**
```bash
chmod +x youtube-optimizer.sh
```

**Command not found (after PATH):**
```bash
# Close and reopen terminal
# Or run: hash -r
```

---

Need help? Email: nachinimda@gmail.com