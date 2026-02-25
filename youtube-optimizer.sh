#!/bin/bash
# YouTube Metadata Optimizer CLI
# Generate SEO-optimized titles, descriptions, tags for YouTube videos

VERSION="1.0.0"
AUTHOR="Nachi"

show_help() {
    cat << EOF
YouTube Metadata Optimizer v$VERSION
Author: $Author

USAGE:
    $0 [OPTIONS] <video-topic>

OPTIONS:
    -t, --title-only      Generate only title
    -d, --desc-only       Generate only description
    -g, --tags-only       Generate only tags
    -f, --full            Generate full metadata (title + desc + tags)
    -l, --language LANG   Set language (default: en)
    -c, --category CAT    Set category (default: Tech)

EXAMPLES:
    $0 "How to optimize Unity terrain performance"
    $0 -f "Unity WFC terrain tutorial"
    $0 --title-only "Mobile game development tips"

EOF
}

generate_title() {
    local topic="$1"
    local lang="${LANG:-en}"

    # Hook-first title patterns
    local hooks=(
        "This is why [topic] kills performance"
        "[topic]: The truth nobody tells you"
        "I wasted days on [topic] so you don't have to"
        "[topic] explained in 60 seconds"
        "Stop making this mistake with [topic]"
    )

    # Select hook based on topic keywords
    if [[ "$topic" =~ (performance|optimize|speed|fast|slow) ]]; then
        echo "This is why $topic kills performance"
    elif [[ "$topic" =~ (tutorial|guide|how|learn) ]]; then
        echo "I wasted days on $topic so you don't have to"
    else
        echo "$topic: The truth nobody tells you"
    fi
}

generate_description() {
    local topic="$1"

    cat << EOF

In this video, I explain $topic and show you exactly how to implement it.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━

What you'll learn:
• Key concepts explained simply
• Step-by-step implementation
• Common mistakes to avoid
• Pro tips for best results

━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Get more content like this:
🔔 Subscribe for daily tips
💬 Comment with your questions
👍 Like if this helped

━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Links mentioned:
• Full documentation: [LINK]
• Source code: [LINK]
• Community: [LINK]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Questions? Drop them below!

#$(echo "$topic" | tr ' ' '_' | tr '[:upper:]' '[:lower:]')

EOF
}

generate_tags() {
    local topic="$1"

    # Extract keywords from topic
    local keywords=$(echo "$topic" | tr ' ' '\n' | grep -v '^$' | head -10)

    # Generate related tags
    cat << EOF
$(echo "$keywords" | tr '\n' ',')
tutorial,guide,how to,tech,tips,tricks,best practices,step by step,explanation,beginner,intermediate,advanced
EOF
}

# Parse arguments
TITLE_ONLY=false
DESC_ONLY=false
TAGS_ONLY=false
FULL=false
LANG="en"

while [[ $# -gt 0 ]]; do
    case $1 in
        -t|--title-only)
            TITLE_ONLY=true
            shift
            ;;
        -d|--desc-only)
            DESC_ONLY=true
            shift
            ;;
        -g|--tags-only)
            TAGS_ONLY=true
            shift
            ;;
        -f|--full)
            FULL=true
            shift
            ;;
        -l|--language)
            LANG="$2"
            shift 2
            ;;
        -c|--category)
            CATEGORY="$2"
            shift 2
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            TOPIC="$*"
            break
            ;;
    esac
done

if [ -z "$TOPIC" ]; then
    echo "Error: No topic provided"
    echo ""
    show_help
    exit 1
fi

# Generate output
if [ "$TITLE_ONLY" = true ]; then
    generate_title "$TOPIC"
elif [ "$DESC_ONLY" = true ]; then
    generate_description "$TOPIC"
elif [ "$TAGS_ONLY" = true ]; then
    generate_tags "$TOPIC"
elif [ "$FULL" = true ]; then
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "TITLE"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    generate_title "$TOPIC"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "DESCRIPTION"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    generate_description "$TOPIC"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "TAGS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    generate_tags "$TOPIC"
else
    # Default: title only
    generate_title "$TOPIC"
fi