package com.api.runners;

import io.karatelabs.karate.Results;
import io.karatelabs.karate.Runner;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

/**
 * SmokeTestRunner - Runs only tests tagged with @smoke.
 * Ideal for post-deployment quick validation.
 *
 * Usage: mvn test -Dtest=SmokeTestRunner
 */
public class SmokeTestRunner {

    @Test
    void testSmoke() {
        Results results = Runner.path("classpath:features")
                .tags("@smoke")
                .outputCucumberJson(true)
                .parallel(3);

        assertTrue(results.getFailCount() == 0,
                results.getErrorMessages());
    }
}
