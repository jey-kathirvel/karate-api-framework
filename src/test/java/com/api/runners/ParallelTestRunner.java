package com.api.runners;

import com.intuit.karate.junit5.Karate;
import io.karatelabs.karate.Results;
import io.karatelabs.karate.Runner;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

/**
 * ParallelTestRunner - Runs all Karate feature files in parallel.
 *
 * Usage:
 *   mvn test                          # default (dev)
 *   mvn test -Dkarate.env=qa          # QA environment
 *   mvn test -Dkarate.env=prod        # Production environment
 *   mvn test -Dkarate.options="--tags @smoke"   # Run smoke tests only
 */
public class ParallelTestRunner {

    @Test
    void testParallel() {
        Results results = Runner.path("classpath:features")
                .outputCucumberJson(true)   // for Allure / Cucumber reports
                .outputJunitXml(true)       // for CI/CD (Jenkins, GitHub Actions)
                .parallel(5);              // 5 parallel threads

        generateReports();

        assertTrue(results.getFailCount() == 0,
                results.getErrorMessages());
    }

    private void generateReports() {
        // Allure report data is auto-generated via karate-junit5
        System.out.println("==================================================");
        System.out.println("  Reports available at: target/karate-reports");
        System.out.println("  Run: allure serve target/allure-results");
        System.out.println("==================================================");
    }
}
