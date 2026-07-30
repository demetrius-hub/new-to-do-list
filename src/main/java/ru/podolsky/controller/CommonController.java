package ru.podolsky.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller // Данный котроллер может принимать запросы внутри его класса
public class CommonController {

    @RequestMapping("/home") // Контроллер может обрабатывать запросы, которые идут по указанному адресу
    public String getMainPage() {
        return "main-page";
    }
}
