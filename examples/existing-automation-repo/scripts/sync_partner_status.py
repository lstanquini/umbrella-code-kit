def run(dry_run: bool = True) -> str:
    return "dry-run" if dry_run else "executed"


if __name__ == "__main__":
    print(run())
