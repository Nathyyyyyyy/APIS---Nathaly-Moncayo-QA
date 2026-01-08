package examples.petstore;

import com.intuit.karate.junit5.Karate;

class PetStoreTest {

    @Karate.Test
    Karate testPetStoreAPI() {
        return Karate.run("petstore").relativeTo(getClass());
    }

}

