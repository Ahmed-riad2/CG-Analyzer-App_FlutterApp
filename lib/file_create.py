import os
from pathlib import Path

def create_flutter_structure():
    # Define the base directory
    base_dir = "lib"

    # Define the folder and file structure
    # Keys are folders, values are lists of files within them
    structure = {
        "": ["main.dart"],  # Files in the root of lib/
        "models": ["calculation_entry.dart"],
        "screens": [
            "splash_screen.dart",
            "onboarding_screen.dart",
            "name_setup_screen.dart",
            "home_screen.dart",
            "about_screen.dart"
        ],
        "widgets": [
            "custom_textfield.dart",
            "history_card.dart"
        ],
        "services": [
            "cg_calculator.dart",
            "storage_service.dart"
        ],
        "utils": ["theme.dart"]
    }

    print(f"🚀 Starting directory generation in: {os.getcwd()}/{base_dir}")

    for folder, files in structure.items():
        # Create the full path for the folder
        target_path = Path(base_dir) / folder
        
        # Create the directory (exist_ok=True prevents errors if it already exists)
        target_path.mkdir(parents=True, exist_ok=True)
        
        for file in files:
            file_path = target_path / file
            # Create an empty file
            file_path.touch()
            print(f" ✅ Created: {file_path}")

    print("\n🎉 Structure created successfully!")

if __name__ == "__main__":
    create_flutter_structure()