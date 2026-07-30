package ru.podolsky.config;

import org.springframework.web.WebApplicationInitializer;
import org.springframework.web.context.ContextLoaderListener;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;
import org.springframework.web.servlet.DispatcherServlet;

import javax.servlet.ServletContext;
import javax.servlet.ServletRegistration;

public class ApplicationInitializer implements WebApplicationInitializer { // Реализуем интерфейс
    public static final String DISPATCHER = "dispatcher"; // Название для нашего диспатчер сервлета

    @Override
    public void onStartup(ServletContext servletContext) { // Метод будет запускаться каждый раз вместе с нашим приложением
        var context = new AnnotationConfigWebApplicationContext();
        context.register(WebConfig.class); // Указываем таким способом вместо параметров в Annotation... (тоже самое)
        servletContext.addListener(new ContextLoaderListener(context));

        // Реализация шаблона проектирования
        ServletRegistration.Dynamic servlet = servletContext.addServlet(DISPATCHER, new DispatcherServlet(context)); // Добавляем новый сервлет, который будет принимать запросы на веб-приложение и перераспределять эти запросы тем кто ответственнен за их обработку
        servlet.addMapping("/"); // Добавляем маппинг для сервлета. Все запросы будут обрабатываться начиная с данного пути '/' (http://podolsky.ru/comments и так далее)
        servlet.setLoadOnStartup(1); // Задаём наивысший приоритет для диспатчер сервлета.
    }

}
