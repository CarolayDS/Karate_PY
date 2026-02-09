package api.auth;

import com.intuit.karate.junit5.Karate;

public class auth {

    @Karate.Test
    Karate testUsers() {
        return Karate.run("auth").relativeTo(getClass());
    }
}
