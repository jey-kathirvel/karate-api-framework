package com.api.config;

import java.time.Instant;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * KarateUtils - Reusable Java utility methods callable from .feature files.
 *
 * Usage in .feature:
 *   * def utils = Java.type('com.api.config.KarateUtils')
 *   * def token = utils.generateToken()
 */
public class KarateUtils {

    /** Generate a random UUID string */
    public static String generateUUID() {
        return UUID.randomUUID().toString();
    }

    /** Generate a Unix epoch timestamp (seconds) */
    public static long getTimestamp() {
        return Instant.now().getEpochSecond();
    }

    /** Encode a string to Base64 */
    public static String base64Encode(String value) {
        return Base64.getEncoder().encodeToString(value.getBytes());
    }

    /** Decode a Base64 string */
    public static String base64Decode(String encoded) {
        return new String(Base64.getDecoder().decode(encoded));
    }

    /** Build a Basic Auth header value */
    public static String basicAuth(String username, String password) {
        String credentials = username + ":" + password;
        return "Basic " + Base64.getEncoder().encodeToString(credentials.getBytes());
    }

    /** Generate a unique email address for test data */
    public static String generateEmail(String prefix) {
        return prefix + "+" + System.currentTimeMillis() + "@test.com";
    }

    /** Generate a random integer in range [min, max] */
    public static int randomInt(int min, int max) {
        return min + (int) (Math.random() * (max - min + 1));
    }

    /** Build a map (convenience for Karate call args) */
    public static Map<String, Object> buildMap(String key, Object value) {
        Map<String, Object> map = new HashMap<>();
        map.put(key, value);
        return map;
    }

    /** Pause execution (milliseconds) — use sparingly */
    public static void sleep(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

    /** Mask a sensitive string for logging (shows last 4 chars) */
    public static String maskSensitive(String value) {
        if (value == null || value.length() <= 4) return "****";
        return "****" + value.substring(value.length() - 4);
    }
}
