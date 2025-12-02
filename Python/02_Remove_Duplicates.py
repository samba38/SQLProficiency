# Remove duplicates while preserving first occurrence using a loop
def remove_duplicates(s: str) -> str:
    result = ""
    for ch in s:
        if ch not in result:
            result += ch
    return result

# Example usage
if __name__ == "__main__":
    tests = ["banana", "aabbcc", "hello world", ""]
    for t in tests:
        print(f"'{t}' -> '{remove_duplicates(t)}'")
