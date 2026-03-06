<%@ page import="java.awt.Color, java.awt.Font, java.awt.Graphics, java.awt.image.BufferedImage, java.awt.FontMetrics, javax.imageio.ImageIO, java.util.Random" %>
<%
    response.setContentType("image/jpeg");

    final int CAPTCHA_LENGTH = 6;
    final int IMAGE_WIDTH = 200;
    final int IMAGE_HEIGHT = 50;

    // Generate a random CAPTCHA code
    String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    StringBuilder captchaCode = new StringBuilder();
    Random random = new Random();
    for (int i = 0; i < CAPTCHA_LENGTH; i++) {
        captchaCode.append(chars.charAt(random.nextInt(chars.length())));
    }

    String captcha = captchaCode.toString();
    session.setAttribute("captcha", captcha); // Save CAPTCHA in session
    session.setAttribute("captchaTime", System.currentTimeMillis()); // Save generation time

    // Create CAPTCHA image
    BufferedImage captchaImage = new BufferedImage(IMAGE_WIDTH, IMAGE_HEIGHT, BufferedImage.TYPE_INT_RGB);
    Graphics g = captchaImage.getGraphics();

    // Background
    g.setColor(Color.WHITE);
    g.fillRect(0, 0, IMAGE_WIDTH, IMAGE_HEIGHT);

    // Random lines
    g.setColor(Color.LIGHT_GRAY);
    for (int i = 0; i < 8; i++) {
        g.drawLine(random.nextInt(IMAGE_WIDTH), random.nextInt(IMAGE_HEIGHT),
                   random.nextInt(IMAGE_WIDTH), random.nextInt(IMAGE_HEIGHT));
    }

    // Dynamic text positioning
    g.setFont(new Font("Arial", Font.BOLD, 28));
    FontMetrics fm = g.getFontMetrics();
    int textWidth = fm.stringWidth(captcha);
    int x = (IMAGE_WIDTH - textWidth) / 2;
    int y = ((IMAGE_HEIGHT - fm.getHeight()) / 2) + fm.getAscent();
    g.setColor(Color.BLACK);
    g.drawString(captcha, x, y);

    g.dispose();
    ImageIO.write(captchaImage, "jpeg", response.getOutputStream());

%>