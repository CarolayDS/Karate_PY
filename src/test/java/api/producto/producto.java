package api.producto;

import com.intuit.karate.junit5.Karate;

public class producto {

    @Karate.Test
    Karate testUsers() {
        return Karate.run("producto").relativeTo(getClass());
    }

}

