package ru.podolsky.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import ru.podolsky.dao.RecordDao;
import ru.podolsky.entity.Record;
import ru.podolsky.entity.RecordStatus;

import java.util.List;

@Service
public class RecordService {
    private final RecordDao recordDao;

    @Autowired
    public RecordService(RecordDao recordDao) {
        this.recordDao = recordDao;
    }

    public List<Record> findAllRecords() {
        return recordDao.findAllRecords();
    }

    public void saveRecord(String title) {
        recordDao.saveRecord(new Record(title));
    }
}
