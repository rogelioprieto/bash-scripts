#!/usr/bin/env python3
# check image dpi
# 19/october/2026
import sys
from PIL import Image

def main():
    # Check if a filename was provided
    if len(sys.argv) < 2:
        print("Usage: python3 check_dpi.py <filename.png>")
        sys.exit(1)
        
    filename = sys.argv[1]
    
    try:
        with Image.open(filename) as img:
            dpi = img.info.get('dpi')
            if dpi:
                # Format to 2 decimal places for clean viewing
                print(f"{filename}: {dpi[0]:.2f} x {dpi[1]:.2f} DPI")
            else:
                print(f"{filename}: No embedded DPI metadata found.")
    except FileNotFoundError:
        print(f"Error: The file '{filename}' was not found.")
    except Exception as e:
        print(f"Error opening image: {e}")

if __name__ == "__main__":
    main()

