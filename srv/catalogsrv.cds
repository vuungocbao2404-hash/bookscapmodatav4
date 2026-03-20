using { bookscapmv4.db as b } from '../db/booksmodelv4';

service BooksLibSrv @(path: '/odata/v4/bookssrv') {
    entity BooksSet as projection on b.Books;
}