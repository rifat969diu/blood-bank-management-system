package org.netbeans.lib.awtextra;

import java.awt.Component;
import java.awt.Container;
import java.awt.Dimension;
import java.awt.LayoutManager2;
import java.util.HashMap;
import java.util.Map;

public class AbsoluteLayout implements LayoutManager2 {

    private final Map<Component, AbsoluteConstraints> constraintsMap = new HashMap<>();

    @Override
    public void addLayoutComponent(Component comp, Object constraints) {
        if (constraints instanceof AbsoluteConstraints) {
            constraintsMap.put(comp, (AbsoluteConstraints) constraints);
        }
    }

    @Override
    public Dimension maximumLayoutSize(Container target) {
        return new Dimension(Integer.MAX_VALUE, Integer.MAX_VALUE);
    }

    @Override
    public float getLayoutAlignmentX(Container target) {
        return 0.5f;
    }

    @Override
    public float getLayoutAlignmentY(Container target) {
        return 0.5f;
    }

    @Override
    public void invalidateLayout(Container target) {
    }

    @Override
    public void addLayoutComponent(String name, Component comp) {
        // Not used
    }

    @Override
    public void removeLayoutComponent(Component comp) {
        constraintsMap.remove(comp);
    }

    @Override
    public Dimension preferredLayoutSize(Container parent) {
        return calculateLayoutSize(parent, Component::getPreferredSize);
    }

    @Override
    public Dimension minimumLayoutSize(Container parent) {
        return calculateLayoutSize(parent, Component::getMinimumSize);
    }

    @Override
    public void layoutContainer(Container parent) {
        for (Component comp : parent.getComponents()) {
            AbsoluteConstraints c = constraintsMap.get(comp);
            if (c == null) {
                continue;
            }
            int width = c.getWidth();
            int height = c.getHeight();
            if (width < 0 || height < 0) {
                Dimension pref = comp.getPreferredSize();
                if (width < 0) {
                    width = pref.width;
                }
                if (height < 0) {
                    height = pref.height;
                }
            }
            comp.setBounds(c.getX(), c.getY(), width, height);
        }
    }

    private Dimension calculateLayoutSize(Container parent, java.util.function.Function<Component, Dimension> sizeFunc) {
        int width = 0;
        int height = 0;
        for (Component comp : parent.getComponents()) {
            AbsoluteConstraints c = constraintsMap.get(comp);
            if (c == null) {
                continue;
            }
            Dimension size = sizeFunc.apply(comp);
            int w = c.getWidth() < 0 ? size.width : c.getWidth();
            int h = c.getHeight() < 0 ? size.height : c.getHeight();
            width = Math.max(width, c.getX() + w);
            height = Math.max(height, c.getY() + h);
        }
        return new Dimension(width, height);
    }
}

