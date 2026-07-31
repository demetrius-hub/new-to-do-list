package ru.podolsky.dao;

import org.springframework.stereotype.Repository;
import ru.podolsky.entity.Record;
import ru.podolsky.entity.RecordStatus;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Repository
public class RecordDao { // Относится к уровню доступа к данным. Будет работать именно с данными.
    private final List<Record> records = new ArrayList<>(
            Arrays.asList(
                    new Record("Вынести мусор", RecordStatus.ACTIVE),
                    new Record("Купить хлеба", RecordStatus.DONE),
                    new Record("Забрать товары", RecordStatus.ACTIVE)
            )
    );

    // Реализуем метод, который позволяет получить все эти записи из нашего хранилища, чтобы кто то снаружи мог с этими записями что-то делать

}
