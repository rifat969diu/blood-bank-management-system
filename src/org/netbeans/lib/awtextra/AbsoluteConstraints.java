package org.netbeans.lib.awtextra;

import java.awt.Dimension;
import java.awt.Point;

public class AbsoluteConstraints {

    private int x;
    private int y;
    private int width;
    private int height;

    public AbsoluteConstraints(int x, int y) {
        this(x, y, -1, -1);
    }

    public AbsoluteConstraints(int x, int y, int width, int height) {
        this.x = x;
        this.y = y;
        this.width = width;
        this.height = height;
    }

    public AbsoluteConstraints(Point location, Dimension size) {
        this(location.x, location.y, size.width, size.height);
    }

    public AbsoluteConstraints(Point location, int width, int height) {
        this(location.x, location.y, width, height);
    }

    public int getX() {
        return x;
    }

    public int getY() {
        return y;
    }

    public int getWidth() {
        return width;
    }

    public int getHeight() {
        return height;
    }

    public void setX(int x) {
        this.x = x;
    }

    public void setY(int y) {
        this.y = y;
    }

    public void setWidth(int width) {
        this.width = width;
    }

    public void setHeight(int height) {
        this.height = height;
    }
}
