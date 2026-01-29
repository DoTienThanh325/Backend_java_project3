package com.javaweb.enums;
import java.util.*;

public enum PageLimit {
    LIMIT_2 (2),
    LIMIT_4 (4),
    LIMIT_6 (6),
    LIMIT_8 (8),
    LIMIT_10 (10);

    private final Integer value;

    PageLimit(Integer value) {
        this.value = value;
    }

    public Integer getValue() {
        return value;
    }

    // Trả về Map để JSP render <option>
    public static Map<Integer, Integer> getPageLimits() {
        Map<Integer, Integer> map = new TreeMap<>();
        for (PageLimit item : PageLimit.values()) {
            map.put(item.value, item.value);
        }
        return map;
    }
}
