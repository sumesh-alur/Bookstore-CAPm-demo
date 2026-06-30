using {
    cuid,
    managed
} from '@sap/cds/common';

namespace project.db;

entity Books : cuid, managed {
    title   : String;
    author  : Association to Authors;
    Chapter : Composition of many Chapters
                  on Chapter.book = $self;
}

entity Authors : cuid, managed {
    name  : String;
    books : Association to many Books
                on books.author = $self;
}

entity Chapters : cuid, managed {
    title : String;
    book  : Association to Books;
}
