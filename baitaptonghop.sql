DROP TABLE IF EXISTS BORROW_BOOKS;
DROP TABLE IF EXISTS BOOK;

-- Thao tác 1: Khởi tạo bảng với ràng buộc chặt chẽ
CREATE TABLE BOOK (
    BookID CHAR(5) PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    Quantity INT CHECK (Quantity >= 0),
    RentalPrice DECIMAL(10, 2) DEFAULT 5000.00
);

-- Thao tác 2: Hiệu chỉnh cấu trúc bảng (Cơi nới)
ALTER TABLE BOOK 
ADD EntryDate DATE;

-- Thao tác 3: Thiết lập mối quan hệ (Khóa ngoại)
CREATE TABLE BORROW_BOOKS (
    BorrowID INT AUTO_INCREMENT PRIMARY KEY,
    BookID CHAR(5),
    BorrowDate DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT FK_BookBorrow FOREIGN KEY (BookID) REFERENCES BOOK(BookID)
);
