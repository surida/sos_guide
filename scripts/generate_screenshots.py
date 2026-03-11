import os
try:
    from PIL import Image, ImageDraw, ImageFont
except ImportError:
    print("Error: Pillow is not installed. Please install it using 'pip install Pillow'")
    exit(1)

# iPhone 13 Pro Max / 14 Plus / 12 Pro Max Dimensions (required by App Store Connect)
WIDTH = 1284
HEIGHT = 2778
OUTPUT_DIR = "assets/screenshots"
os.makedirs(OUTPUT_DIR, exist_ok=True)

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
        "text_color": (23, 23, 23),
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
    # Load fonts
    try:
        title_font = ImageFont.truetype("/System/Library/Fonts/AppleSDGothicNeo.ttc", 110, index=2) # Bold
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/AppleSDGothicNeo.ttc", 55, index=0) # Regular
    except IOError:
        print("Warning: AppleSDGothicNeo not found, using default font. Text rendering might look weird.")
        title_font = ImageFont.load_default(110)
        subtitle_font = ImageFont.load_default(55)

    for screen in SCREENS:
        # Create image with background color
        bg_color = screen.get("bg_color", (0, 0, 0))
        img = Image.new('RGB', (WIDTH, HEIGHT), color=bg_color)
        draw = ImageDraw.Draw(img)
        
        # Save text layer color
        text_color = screen.get("text_color", (255, 255, 255))
        
        # Draw Title
        title_lines = screen["title"].split('\n')
        y_text = 250
        for line in title_lines:
            bbox = draw.textbbox((0, 0), line, font=title_font)
            w = bbox[2] - bbox[0]
            draw.text(((WIDTH - w) / 2, y_text), line, font=title_font, fill=text_color)
            y_text += 130 # Line height
            
        # Draw Subtitle
        y_text += 60 # Gap between title and subtitle
        subtitle_text = screen["subtitle"]
        bbox = draw.textbbox((0, 0), subtitle_text, font=subtitle_font)
        w = bbox[2] - bbox[0]
        # Adjust text color a bit depending on background
        sub_text_color = text_color if text_color == (23, 23, 23) else (255, 255, 255, 220)
        draw.text(((WIDTH - w) / 2, y_text), subtitle_text, font=subtitle_font, fill=sub_text_color)
        
        # Prepare Phone Mockup Variables
        phone_x_start = 175
        phone_y_start = 850
        phone_width = 934 # Proportional to iPhone 16 Pro Max aspect ratio (basically the 1284x2778)
        phone_height = 2021 # (934 / 1290) * 2796
        
        # Phone body (Bezel)
        bezel_color = (30, 30, 30)
        draw.rounded_rectangle(
            [phone_x_start, phone_y_start, phone_x_start + phone_width, phone_y_start + phone_height], 
            radius=90, 
            fill=bezel_color, 
            outline=(255,255,255,100), 
            width=6
        )
        
        # Inner screen area defined
        screen_x_start = phone_x_start + 26
        screen_y_start = phone_y_start + 26
        screen_inner_width = phone_width - 52
        screen_inner_height = phone_height - 52
        
        # Try to load raw screenshot
        raw_path = f"assets/screenshots/raw/{screen['filename']}"
        if os.path.exists(raw_path):
            try:
                raw_img = Image.open(raw_path)
                # Resize to fit inner screen
                raw_img_resized = raw_img.resize((screen_inner_width, screen_inner_height), Image.Resampling.LANCZOS)
                
                # Create mask for rounded corners of the screen
                mask = Image.new('L', (screen_inner_width, screen_inner_height), 0)
                mask_draw = ImageDraw.Draw(mask)
                mask_draw.rounded_rectangle([0, 0, screen_inner_width, screen_inner_height], radius=70, fill=255)
                
                # Paste the resized screenshot using the rounded mask
                img.paste(raw_img_resized, (screen_x_start, screen_y_start), mask)
            except Exception as e:
                print(f"Error processing {raw_path}: {e}")
                # Fallback to white rectangle
                draw.rounded_rectangle([screen_x_start, screen_y_start, screen_x_start + screen_inner_width, screen_y_start + screen_inner_height], radius=70, fill=(245, 247, 250), outline=None)
        else:
            # Fallback inner screen
            draw.rounded_rectangle([screen_x_start, screen_y_start, screen_x_start + screen_inner_width, screen_y_start + screen_inner_height], radius=70, fill=(245, 247, 250), outline=None)
            
            # Text indicating mockup content depending on screen
            mockup_text_font = ImageFont.truetype("/System/Library/Fonts/AppleSDGothicNeo.ttc", 60, index=1)
            mockup_text = screen["filename"].replace(".png", "")
            m_bbox = draw.textbbox((0, 0), mockup_text, font=mockup_text_font)
            m_w = m_bbox[2] - m_bbox[0]
            draw.text(((WIDTH - m_w) / 2, 1200), f"[{mockup_text}]\nApp Screenshot\nGoes Here", font=mockup_text_font, fill=(150, 150, 150), align="center")

        # Dynamic Island placeholder overlay
        island_width = 300
        island_height = 85
        island_x = phone_x_start + (phone_width - island_width) / 2
        island_y = screen_y_start + 25
        draw.rounded_rectangle([island_x, island_y, island_x + island_width, island_y + island_height], radius=40, fill=(0,0,0), outline=None)
        
        # Save image
        output_path = os.path.join(OUTPUT_DIR, screen["filename"])
        img.save(output_path)
        print(f"Generated {output_path}")

if __name__ == "__main__":
    generate_screenshots()

