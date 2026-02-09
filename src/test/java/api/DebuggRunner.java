package api;

import com.intuit.karate.junit5.Karate;

public class DebuggRunner {

    @Karate.Test
    Karate debugTest() {
        return Karate.run("classpath:api")
                .tags("@debug")
                .relativeTo(getClass());
    }
}
