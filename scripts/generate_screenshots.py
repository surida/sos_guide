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
        
        # Text color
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
        bbox = draw.textbbox((0, 0), screen["subtitle"], font=subtitle_font)
        w = bbox[2] - bbox[0]
        # Adjust text color a bit depending on background
        sub_text_color = text_color if text_color == (23, 23, 23) else (255, 255, 255, 220)
        draw.text(((WIDTH - w) / 2, y_text), screen["subtitle"], font=subtitle_font, fill=sub_text_color)
        
        # Draw Phone Mockup Placeholder
        placeholder_color = (19, 19, 19)
        # Phone body
        draw.rounded_rectangle([200, 850, 1084, 2778], radius=60, fill=placeholder_color, outline=(255,255,255,50), width=4)
        
        # Inner screen
        draw.rounded_rectangle([220, 870, 1064, 2778], radius=50, fill=(245, 247, 250), outline=None)

        # Dynamic Island/Notch placeholder
        draw.rounded_rectangle([450, 885, 834, 925], radius=20, fill=(0,0,0), outline=None)
        
        # Text indicating mockup content depending on screen
        mockup_text_font = ImageFont.truetype("/System/Library/Fonts/AppleSDGothicNeo.ttc", 60, index=1)
        mockup_text = screen["filename"].replace(".png", "")
        m_bbox = draw.textbbox((0, 0), mockup_text, font=mockup_text_font)
        m_w = m_bbox[2] - m_bbox[0]
        draw.text(((WIDTH - m_w) / 2, 1200), f"[{mockup_text}]\nApp Screenshot\nGoes Here", font=mockup_text_font, fill=(150, 150, 150), align="center")

        
        # Save image
        output_path = os.path.join(OUTPUT_DIR, screen["filename"])
        img.save(output_path)
        print(f"Generated {output_path}")

if __name__ == "__main__":
    generate_screenshots()
