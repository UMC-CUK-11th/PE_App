package com.umc11th.movie;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.ConfigDataApplicationContextInitializer;
import org.springframework.boot.test.context.runner.ApplicationContextRunner;

import static org.assertj.core.api.Assertions.assertThat;

class ProductionProfileTest {

    @Test
    void usesExternalSettingsWithoutUpdatingTheSchema() {
        new ApplicationContextRunner()
                .withPropertyValues(
                        "spring.profiles.active=prod",
                        "DB_URL=jdbc:mysql://db.example.test:3306/movie",
                        "DB_USERNAME=movielog_app",
                        "DB_PASSWORD=test-value",
                        "CORS_ALLOWED_ORIGIN=https://frontend.example.test",
                        "DDL_AUTO=update")
                .withInitializer(new ConfigDataApplicationContextInitializer())
                .run(context -> {
                    assertThat(context).hasNotFailed();
                    var settings = context.getEnvironment();
                    assertThat(settings.getRequiredProperty("spring.datasource.url"))
                            .isEqualTo("jdbc:mysql://db.example.test:3306/movie");
                    assertThat(settings.getRequiredProperty("spring.datasource.username"))
                            .isEqualTo("movielog_app");
                    assertThat(settings.getRequiredProperty("spring.datasource.password"))
                            .isEqualTo("test-value");
                    assertThat(settings.getRequiredProperty("app.cors.allowed-origin"))
                            .isEqualTo("https://frontend.example.test");
                    assertThat(settings.getRequiredProperty("spring.jpa.hibernate.ddl-auto"))
                            .isEqualTo("validate");
                    assertThat(settings.getRequiredProperty("spring.sql.init.mode"))
                            .isEqualTo("never");
                });
    }
}
