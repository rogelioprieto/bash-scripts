#/bin/bash
# Rogelio Prieto
# 19/october/2026

# python3 -c "from PIL import Image; img=Image.open('my_pairplot-SMFC-fulldataset-v01.png'); dpi = img.info.get('dpi'); print(f'{dpi[0]:.2f} x {dpi[1]:.2f} DPI' if dpi else 'No DPI tag')"



# Check if a parameter was actually provided
if [ -z "$1" ]; then
    echo "⚠️ Error: Please provide an image file path."
    echo "Usage: $0 <path_to_image>"
    exit 1
fi

# Check if the file exists
if [ ! -f "$1" ]; then
    echo "⚠️ Error: File '$1' does not exist."
    exit 1
fi


# Get the full absolute path of the image passed as the first parameter
FILE_PATH=$(realpath "$1")
python3 -c "from PIL import Image; img=Image.open('$FILE_PATH'); dpi=img.info.get('dpi'); print(f'📐 {dpi[0]:.2f} x {dpi[1]:.2f} DPI' if dpi else 'No DPI tag')"
