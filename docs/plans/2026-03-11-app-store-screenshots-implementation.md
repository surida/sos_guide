# App Store Screenshots Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Create a Python script to automatically generate 5 high-quality App Store screenshots (1290x2796) based on the design document.

**Architecture:** A standalone Python script using the `Pillow` (PIL) library to create standardized images with solid colored/gradient backgrounds, text (Core Copy & Sub Copy), and image mockups.

**Tech Stack:** Python 3, Pillow

---

### Task 1: Setup and Basic Script Structure

**Files:**
- Create: `scripts/generate_screenshots.py`
- Create: `assets/screenshots/` (output directory)

**Step 1: Write the failing test / script skeleton**

Create `scripts/generate_screenshots.py` that verifies Pillow is available and sets up the output directory.

```python
import os
try:
    from PIL import Image, ImageDraw, ImageFont
except ImportError:
    print("Error: Pillow is not installed. Please install it using 'pip install Pillow'")
    exit(1)

OUTPUT_DIR = "assets/screenshots"
os.makedirs(OUTPUT_DIR, exist_ok=True)
print("Setup complete")
```

**Step 2: Run test to verify it passes**

Run: `python3 scripts/generate_screenshots.py`
Expected: PASS with "Setup complete"

**Step 3: Commit**

```bash
git add scripts/generate_screenshots.py
git commit -m "chore: setup screenshot generation script skeleton"
```

---

### Task 2: Implement Screenshot Generation Logic

**Files:**
- Modify: `scripts/generate_screenshots.py`

**Step 1: Write minimal implementation**

Implement the logic to generate the 5 screenshots defined in the design document (`docs/plans/2026-03-11-app-store-screenshots-design.md`). Use a default system font for the text and simple colored rectangles as placeholders for the mockups if actual mockups are not yet available.

```python
import os
from PIL import Image, ImageDraw, ImageFont

# Screen dimensions
WIDTH = 1290
HEIGHT = 2796
OUTPUT_DIR = "assets/screenshots"

SCREENS = [
    {
        "filename": "1_main.png",
        "bg_color": (0, 82, 204), # Trust Blue
        "title": "1초가 급한 순간\n당황하지 마세요",
        "subtitle": "상황에 맞는 응급처치를 바로 시작하세요"
    },
    {
        "filename": "2_guide.png",
        "bg_color": (245, 247, 250), # Calm Grey
        "text_color": (0, 0, 0),
        "title": "누구나 따라하기 쉬운\n터치 한 번 가이드",
        "subtitle": "큰 글씨와 그림으로 단계별 대처법을 안내합니다"
    },
    {
        "filename": "3_offline.png",
        "bg_color": (48, 209, 88), # Safety Green
        "title": "인터넷이 끊겨도\n100% 완벽 작동",
        "subtitle": "산속, 지하실 등 데이터가 안 터지는 곳에서도 안심하세요"
    },
    {
        "filename": "4_trust.png",
        "bg_color": (0, 82, 204), # Trust Blue
        "title": "공식 기관 검증!\n정확한 처치법",
        "subtitle": "대한심폐소생술협회, 대한적십자사 가이드라인 수록"
    },
    {
        "filename": "5_sos.png",
        "bg_color": (255, 59, 48), # Alert Red
        "title": "터치 한 번으로\n119 바로 연결",
        "subtitle": "비상 연락처를 내 마음대로 설정할 수도 있어요"
    }
]

def generate_screenshots():
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    
    # Try to load a Korean font, fallback to default if not found
    try:
        title_font = ImageFont.truetype("/System/Library/Fonts/AppleSDGothicNeo.ttc", 100)
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/AppleSDGothicNeo.ttc", 50)
    except IOError:
        print("Warning: AppleSDGothicNeo not found, using default font.")
        title_font = ImageFont.load_default(100)
        subtitle_font = ImageFont.load_default(50)

    for screen in SCREENS:
        # Create image with background color
        bg_color = screen.get("bg_color", (0, 0, 0))
        img = Image.new('RGB', (WIDTH, HEIGHT), color=bg_color)
        draw = ImageDraw.Draw(img)
        
        # Text color
        text_color = screen.get("text_color", (255, 255, 255))
        
        # Draw Title
        title_lines = screen["title"].split('\n')
        y_text = 200
        for line in title_lines:
            # draw.textbbox is available in newer Pillow versions
            bbox = draw.textbbox((0, 0), line, font=title_font)
            w = bbox[2] - bbox[0]
            draw.text(((WIDTH - w) / 2, y_text), line, font=title_font, fill=text_color)
            y_text += 120
            
        # Draw Subtitle
        y_text += 40
        bbox = draw.textbbox((0, 0), screen["subtitle"], font=subtitle_font)
        w = bbox[2] - bbox[0]
        draw.text(((WIDTH - w) / 2, y_text), screen["subtitle"], font=subtitle_font, fill=text_color)
        
        # Draw Phone Mockup Placeholder
        placeholder_color = (255, 255, 255, 50) if bg_color != (255, 255, 255) else (0, 0, 0, 50)
        draw.rounded_rectangle([200, 800, 1090, 2600], radius=50, fill=placeholder_color, outline=(0,0,0), width=10)
        
        # Save image
        output_path = os.path.join(OUTPUT_DIR, screen["filename"])
        img.save(output_path)
        print(f"Generated {output_path}")

if __name__ == "__main__":
    generate_screenshots()
```

**Step 2: Run test to verify it passes**

Run: `python3 scripts/generate_screenshots.py`
Expected: PASS with 5 generated images in `assets/screenshots/`

**Step 3: Commit**

```bash
git add scripts/generate_screenshots.py
git commit -m "feat: implement logic to generate 5 App Store screenshots"
```
