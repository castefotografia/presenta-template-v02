$emojis = @(
    # --- Colección Anterior (36 emojis) ---
    @{ Name="Rocket"; Folder="Rocket"; File="rocket_3d.png" },
    @{ Name="Light_Bulb"; Folder="Light bulb"; File="light_bulb_3d.png" },
    @{ Name="Bullseye"; Folder="Bullseye"; File="bullseye_3d.png" },
    @{ Name="Magnet"; Folder="Magnet"; File="magnet_3d.png" },
    @{ Name="Puzzle_Piece"; Folder="Puzzle piece"; File="puzzle_piece_3d.png" },
    @{ Name="Key"; Folder="Key"; File="key_3d.png" },
    @{ Name="Robot"; Folder="Robot"; File="robot_3d.png" },
    @{ Name="Brain"; Folder="Brain"; File="brain_3d.png" },
    @{ Name="Gear"; Folder="Gear"; File="gear_3d.png" },
    @{ Name="Laptop"; Folder="Laptop"; File="laptop_3d.png" },
    @{ Name="Test_Tube"; Folder="Test tube"; File="test_tube_3d.png" },
    @{ Name="Chart_Increasing"; Folder="Chart increasing"; File="chart_increasing_3d.png" },
    @{ Name="Money_Bag"; Folder="Money bag"; File="money_bag_3d.png" },
    @{ Name="Fire"; Folder="Fire"; File="fire_3d.png" },
    @{ Name="Megaphone"; Folder="Megaphone"; File="megaphone_3d.png" },
    @{ Name="Clapper_Board"; Folder="Clapper board"; File="clapper_board_3d.png" },
    @{ Name="Stop_Sign"; Folder="Stop sign"; File="stop_sign_3d.png" },
    @{ Name="Exploding_Head"; Folder="Exploding head"; File="exploding_head_3d.png" },
    @{ Name="Thinking_Face"; Folder="Thinking face"; File="thinking_face_3d.png" },
    @{ Name="Star-Struck"; Folder="Star-struck"; File="star-struck_3d.png" },
    @{ Name="Eyes"; Folder="Eyes"; File="eyes_3d.png" },
    @{ Name="Computer_Mouse"; Folder="Computer mouse"; File="computer_mouse_3d.png" },
    @{ Name="Hourglass"; Folder="Hourglass done"; File="hourglass_done_3d.png" },
    @{ Name="Newspaper"; Folder="Newspaper"; File="newspaper_3d.png" },
    @{ Name="Shopping_Cart"; Folder="Shopping cart"; File="shopping_cart_3d.png" },
    @{ Name="Trophy"; Folder="Trophy"; File="trophy_3d.png" },
    @{ Name="Hot_Dog"; Folder="Hot dog"; File="hot_dog_3d.png" },
    @{ Name="Gem_Stone"; Folder="Gem stone"; File="gem_stone_3d.png" },
    @{ Name="Chart_Decreasing"; Folder="Chart decreasing"; File="chart_decreasing_3d.png" },
    @{ Name="Warning"; Folder="Warning"; File="warning_3d.png" },
    @{ Name="Video_Camera"; Folder="Video camera"; File="video_camera_3d.png" },
    @{ Name="Microphone"; Folder="Microphone"; File="microphone_3d.png" },
    @{ Name="High_Voltage"; Folder="High voltage"; File="high_voltage_3d.png" },
    @{ Name="Magnifying_Glass"; Folder="Magnifying glass tilted left"; File="magnifying_glass_tilted_left_3d.png" },
    @{ Name="Hammer"; Folder="Hammer"; File="hammer_3d.png" },
    @{ Name="Sparkles"; Folder="Sparkles"; File="sparkles_3d.png" },

    # --- Trading, Finanzas y Utilidades (Nuevos) ---
    @{ Name="Check_Mark"; Folder="Check mark button"; File="check_mark_button_3d.png" },
    @{ Name="Cross_Mark"; Folder="Cross mark"; File="cross_mark_3d.png" },
    @{ Name="Coin"; Folder="Coin"; File="coin_3d.png" },
    @{ Name="Banknote"; Folder="Banknote with dollar sign"; File="banknote_with_dollar_sign_3d.png" },
    @{ Name="Bar_Chart"; Folder="Bar chart"; File="bar_chart_3d.png" },
    @{ Name="Handshake"; Folder="Handshake"; File="handshake_3d.png" },
    @{ Name="Balance_Scale"; Folder="Balance scale"; File="balance_scale_3d.png" },
    @{ Name="Shield"; Folder="Shield"; File="shield_3d.png" },
    @{ Name="Locked"; Folder="Locked"; File="locked_3d.png" },
    @{ Name="Unlocked"; Folder="Unlocked"; File="unlocked_3d.png" },
    @{ Name="Crystal_Ball"; Folder="Crystal ball"; File="crystal_ball_3d.png" },
    @{ Name="Briefcase"; Folder="Briefcase"; File="briefcase_3d.png" },
    @{ Name="Credit_Card"; Folder="Credit card"; File="credit_card_3d.png" },
    @{ Name="Receipt"; Folder="Receipt"; File="receipt_3d.png" },
    @{ Name="Package"; Folder="Package"; File="package_3d.png" },
    @{ Name="Hand_with_Index_Finger_Pointing_Up"; Folder="Hand with index finger pointing up"; File="hand_with_index_finger_pointing_up_3d.png" },
    @{ Name="Bookmark"; Folder="Bookmark"; File="bookmark_3d.png" },
    @{ Name="Question_Mark"; Folder="Question mark"; File="question_mark_3d.png" },
    @{ Name="Link"; Folder="Link"; File="link_3d.png" },
    @{ Name="Wrench"; Folder="Wrench"; File="wrench_3d.png" }
)

$base_url = "https://raw.githubusercontent.com/microsoft/fluentui-emoji/main/assets"
$output_dir = "public\img\emojis"

if (!(Test-Path $output_dir)) {
    New-Item -ItemType Directory -Path $output_dir
}

Write-Host "Ampliando colección: Microsoft Fluent Emojis 3D..." -ForegroundColor Cyan

foreach ($emoji in $emojis) {
    $url = "$base_url/$($emoji.Folder)/3D/$($emoji.File)"
    $dest = "$output_dir\$($emoji.Name).png"
    
    if (!(Test-Path $dest)) {
        Write-Host "Descargando $($emoji.Name)..." -NoNewline
        try {
            Invoke-WebRequest -Uri $url -OutFile $dest -ErrorAction Stop
            Write-Host " [OK]" -ForegroundColor Green
        } catch {
            Write-Host " [ERROR]" -ForegroundColor Red
            Write-Host "  No se pudo descargar de: $url" -ForegroundColor Gray
        }
    } else {
        # Silent skip for existing ones to avoid clutter
    }
}

Write-Host "`n¡Ampliación completada!" -ForegroundColor Cyan
Write-Host "Total emojis en carpeta: $( (Get-ChildItem $output_dir).Count )" -ForegroundColor Yellow
