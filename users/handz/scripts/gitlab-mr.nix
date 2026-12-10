{
  writeShellApplication,
  git,
  ...
}:

writeShellApplication rec {
  name = "gl-mr";
  runtimeInputs = [
    git
  ];
  text = ''
    usage() {
      echo "Usage: ${name} [options]"
      echo ""
      echo "Options:"
      echo "  -b, --target BRANCH  Target branch (default: main)"
      echo "  -t, --title TEXT     MR title (default: first commit subject)"
      echo "  -d, --desc TEXT      MR description (default: empty)"
      echo "  -r, --remote NAME    Remote name (default: origin)"
      echo "  -y, --yes            Skip confirmation"
      echo "  -h, --help           Show this help"
      exit 1
    }

    target="main"
    remote="origin"
    title=""
    desc=""
    confirm=true

    while [[ $# -gt 0 ]]; do
      case "$1" in
        -b|--target)  target="$2"; shift 2 ;;
        -t|--title)   title="$2"; shift 2 ;;
        -d|--desc)    desc="$2"; shift 2 ;;
        -r|--remote)  remote="$2"; shift 2 ;;
        -y|--yes)     confirm=false; shift ;;
        -h|--help)    usage ;;
        *)            echo "Unknown option: $1"; usage ;;
      esac
    done

    source_branch=$(git rev-parse --abbrev-ref HEAD)

    if [[ -z "$title" ]]; then
      title=$(git log "$target..HEAD" --format=%s -1 2>/dev/null || echo "$source_branch")
    fi

    if [[ "$confirm" == true ]]; then
      echo "Create MR: $title"
      [[ -n "$desc" ]] && echo "$desc"
      echo "Target branch: $target"
      echo "Source branch: $source_branch"
      read -r -p "Confirm (y/n): " answer
      if [[ ! "$answer" =~ ^[Yy]$ ]]; then
        echo "Aborted."
        exit 0
      fi
    fi

    git push -u "$remote" HEAD \
      -o merge_request.create \
      -o merge_request.target="$target" \
      -o merge_request.title="$title" \
      -o merge_request.description="$desc" \
      -o merge_request.remove_source_branch
  '';
}
