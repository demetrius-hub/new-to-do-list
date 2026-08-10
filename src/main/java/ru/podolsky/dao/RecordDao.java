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
                    new Record("Take out the trash", RecordStatus.ACTIVE),
                    new Record("Buy bread", RecordStatus.ACTIVE),
                    new Record("Go to the rocking chair", RecordStatus.ACTIVE),
                    new Record("Wash clothes", RecordStatus.ACTIVE)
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

    public void updateRecordStatus(int id, RecordStatus newStatus) {
        for (Record item : records) {
            if (item.getId() == id) {
                item.setStatus(newStatus);
                break;
            }
        }
    }

    public void deleteRecord(int id) {
        records.removeIf(item -> item.getId() == id);
    }
}
