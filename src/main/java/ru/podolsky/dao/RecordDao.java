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
                    new Record("Вынести мусор", RecordStatus.DONE),
                    new Record("Купить хлеба", RecordStatus.DONE),
                    new Record("Сходить в качалку", RecordStatus.ACTIVE),
                    new Record("Постирать одежду", RecordStatus.ACTIVE)
            )
    );

    // Реализуем метод, который позволяет получить все эти записи из нашего хранилища, чтобы кто то снаружи мог с этими записями что-то делать
    public List<Record> findAllRecords() {
        /*
        Конструктор класса ArrayList создаст новую коллекцию в которую положит точно такие же элементы, как и в коллекции records
        Таким способом можно защитить изначальные данные от внешнего воздействия пользователя
        */
        return new ArrayList<>(records);
    }

    public void saveRecord(Record record) {
        records.add(record);
    }
}
