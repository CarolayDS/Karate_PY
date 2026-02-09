package api.usuarios;

import com.intuit.karate.junit5.Karate;

public class usuarios {

        @Karate.Test
        Karate testUsers() {
            return Karate.run("usuarios").relativeTo(getClass());
        }

}
