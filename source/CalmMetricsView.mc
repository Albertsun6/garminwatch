using Toybox.ActivityMonitor;
using Toybox.Graphics;
using Toybox.System;
using Toybox.Time;
using Toybox.Time.Gregorian;
using Toybox.WatchUi;

class CalmMetricsView extends WatchUi.WatchFace {

    hidden var _isLowPower = false;
    hidden const COLOR_SKY = 0x15213A;
    hidden const COLOR_MOON = 0xFFE8A3;
    hidden const COLOR_STAR = 0xFFF4B8;
    hidden const COLOR_CYAN = 0x65E7F0;
    hidden const COLOR_PINK = 0xFF8EC7;
    hidden const COLOR_MINT = 0x9AF0C8;
    hidden const COLOR_BEAR = 0xF4B36A;
    hidden const COLOR_BEAR_DARK = 0x8F542E;
    hidden const COLOR_CREAM = 0xFFE3B0;

    function initialize() {
        WatchFace.initialize();
    }

    function onLayout(dc) {
    }

    function onUpdate(dc) {
        if (_isLowPower) {
            drawAmbient(dc);
        } else {
            drawFull(dc);
        }
    }

    function onEnterSleep() {
        _isLowPower = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() {
        _isLowPower = false;
        WatchUi.requestUpdate();
    }

    hidden function drawFull(dc) {
        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;

        dc.setColor(COLOR_SKY, Graphics.COLOR_BLACK);
        dc.clear();

        drawSkyDecorations(dc, width, height);

        dc.setColor(COLOR_CYAN, COLOR_SKY);
        dc.drawText(centerX, (height * 18) / 100, Graphics.FONT_NUMBER_HOT, getTimeText(), Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(COLOR_STAR, COLOR_SKY);
        dc.drawText(centerX, (height * 36) / 100, Graphics.FONT_SMALL, getDateText(), Graphics.TEXT_JUSTIFY_CENTER);

        drawBearBuddy(dc, centerX, (height * 58) / 100, width);

        drawBubbleMetric(dc, (width * 22) / 100, (height * 78) / 100, COLOR_MINT, "STEP", getStepsText());
        drawBubbleMetric(dc, (width * 50) / 100, (height * 84) / 100, COLOR_PINK, "HR", "--");
        drawBubbleMetric(dc, (width * 78) / 100, (height * 78) / 100, COLOR_CYAN, "BATT", getBatteryText());
    }

    hidden function drawAmbient(dc) {
        var width = dc.getWidth();
        var height = dc.getHeight();
        var clockTime = System.getClockTime();
        var burnInOffset = (clockTime.min % 3) - 1;
        var centerX = (width / 2) + burnInOffset;

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_BLACK);
        dc.drawText(centerX, ((height * 35) / 100) + burnInOffset, Graphics.FONT_NUMBER_MEDIUM, getTimeText(), Graphics.TEXT_JUSTIFY_CENTER);

        drawAmbientFace(dc, centerX, ((height * 58) / 100) + burnInOffset);
    }

    hidden function drawSkyDecorations(dc, width, height) {
        dc.setColor(COLOR_MOON, COLOR_SKY);
        dc.fillCircle((width * 78) / 100, (height * 14) / 100, width / 18);
        dc.setColor(COLOR_SKY, COLOR_SKY);
        dc.fillCircle((width * 81) / 100, (height * 12) / 100, width / 20);

        drawStar(dc, (width * 18) / 100, (height * 13) / 100, 4);
        drawStar(dc, (width * 29) / 100, (height * 28) / 100, 3);
        drawStar(dc, (width * 88) / 100, (height * 30) / 100, 3);

        drawCloud(dc, (width * 20) / 100, (height * 43) / 100, width / 16);
        drawCloud(dc, (width * 82) / 100, (height * 45) / 100, width / 18);
    }

    hidden function drawStar(dc, x, y, size) {
        dc.setColor(COLOR_STAR, COLOR_SKY);
        dc.drawLine(x - size, y, x + size, y);
        dc.drawLine(x, y - size, x, y + size);
    }

    hidden function drawCloud(dc, x, y, size) {
        dc.setColor(0x6C7EA8, COLOR_SKY);
        dc.fillCircle(x - size, y, size);
        dc.fillCircle(x, y - (size / 2), size + 2);
        dc.fillCircle(x + size, y, size);
        dc.fillRectangle(x - size, y, size * 2, size);
    }

    hidden function drawBearBuddy(dc, centerX, centerY, width) {
        var headRadius = width / 8;
        var earRadius = width / 24;
        var muzzleRadius = width / 28;

        dc.setColor(COLOR_BEAR_DARK, COLOR_SKY);
        dc.fillCircle(centerX - headRadius, centerY - headRadius, earRadius);
        dc.fillCircle(centerX + headRadius, centerY - headRadius, earRadius);

        dc.setColor(COLOR_BEAR, COLOR_SKY);
        dc.fillCircle(centerX - headRadius, centerY - headRadius, earRadius - 3);
        dc.fillCircle(centerX + headRadius, centerY - headRadius, earRadius - 3);
        dc.fillCircle(centerX, centerY, headRadius);

        dc.setColor(COLOR_CREAM, COLOR_SKY);
        dc.fillCircle(centerX, centerY + (headRadius / 4), muzzleRadius);

        dc.setColor(Graphics.COLOR_BLACK, COLOR_BEAR);
        dc.fillCircle(centerX - (headRadius / 3), centerY - (headRadius / 5), 4);
        dc.fillCircle(centerX + (headRadius / 3), centerY - (headRadius / 5), 4);
        dc.fillCircle(centerX, centerY + (headRadius / 6), 3);
        dc.drawLine(centerX, centerY + (headRadius / 5), centerX, centerY + (headRadius / 3));

        dc.setColor(COLOR_PINK, COLOR_BEAR);
        dc.fillCircle(centerX - (headRadius / 2), centerY + (headRadius / 5), 5);
        dc.fillCircle(centerX + (headRadius / 2), centerY + (headRadius / 5), 5);
    }

    hidden function drawAmbientFace(dc, centerX, centerY) {
        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_BLACK);
        dc.drawCircle(centerX, centerY, 24);
        dc.fillCircle(centerX - 8, centerY - 4, 2);
        dc.fillCircle(centerX + 8, centerY - 4, 2);
        dc.drawLine(centerX - 5, centerY + 8, centerX + 5, centerY + 8);
    }

    hidden function drawBubbleMetric(dc, x, y, color, label, value) {
        dc.setColor(color, COLOR_SKY);
        dc.fillCircle(x, y, 30);

        dc.setColor(COLOR_SKY, color);
        dc.drawText(x, y - 17, Graphics.FONT_XTINY, label, Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(Graphics.COLOR_WHITE, color);
        dc.drawText(x, y - 1, Graphics.FONT_XTINY, value, Graphics.TEXT_JUSTIFY_CENTER);
    }

    hidden function getTimeText() {
        var clockTime = System.getClockTime();
        return pad2(clockTime.hour) + ":" + pad2(clockTime.min);
    }

    hidden function getDateText() {
        var now = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        return getWeekdayText(now.day_of_week) + " " + pad2(now.month) + "/" + pad2(now.day);
    }

    hidden function getStepsText() {
        var info = ActivityMonitor.getInfo();
        if (info != null && info.steps != null) {
            return info.steps.toString();
        }

        return "0";
    }

    hidden function getBatteryText() {
        var stats = System.getSystemStats();
        return stats.battery.toNumber().toString() + "%";
    }

    hidden function getWeekdayText(dayOfWeek) {
        var weekdays = [ "SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT" ];
        if (dayOfWeek >= 1 && dayOfWeek <= 7) {
            return weekdays[dayOfWeek - 1];
        }

        return "---";
    }

    hidden function pad2(value) {
        if (value < 10) {
            return "0" + value.toString();
        }

        return value.toString();
    }
}
