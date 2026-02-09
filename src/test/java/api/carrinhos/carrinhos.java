package api.carrinhos;

import com.intuit.karate.junit5.Karate;

public class carrinhos {

    @Karate.Test
    Karate testUsers() {
        return Karate.run("carrinhos").relativeTo(getClass());
    }
}
