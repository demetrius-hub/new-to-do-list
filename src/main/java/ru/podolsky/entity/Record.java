package ru.podolsky.entity;

public class Record {
    private final String title; // Название записи (Например: "Вынести мусор")
    private RecordStatus status; // Статус записи. Выолнено или не выполнено

    public Record(String title) {
        this.title = title;
        this.status = RecordStatus.ACTIVE;
    }

    public Record(String title, RecordStatus status) { // Конструктор, с помощью которого мы будем создавать объекты типа Record
        this.title = title;
        this.status = status;
    }

    public String getTitle() {
        return title;
    }

    public RecordStatus getStatus() {
        return status;
    }

    public void setStatus(RecordStatus status) {
        this.status = status;
    }
}
