# Convert minutes to human readable "X hrs Y minutes"
def minutes_to_human(minutes: int) -> str:
    if minutes < 0:
        raise ValueError("minutes must be non-negative")
    hrs = minutes // 60
    mins = minutes % 60
    parts = []
    if hrs:
        parts.append(f"{hrs} hr" + ("s" if hrs != 1 else ""))
    if mins:
        parts.append(f"{mins} minute" + ("s" if mins != 1 else ""))
    return " ".join(parts) if parts else "0 minutes"

# Example usage
if __name__ == "__main__":
    examples = [130, 110, 1, 0]
    for e in examples:
        print(f"{e} -> {minutes_to_human(e)}")
