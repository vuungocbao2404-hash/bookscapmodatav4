using { bookscapmv4.db as b } from '../db/booksmodelv4';

service BooksLibSrv @(path: '/odata/v4/bookssrv') {
    @odata.draft.enabled
    entity BooksSet as projection on b.Books;
    entity GenderVH as projection on b.GenderVH;
    entity AgeGroupVH as projection on b.AgeGroupVH;
}

annotate BooksLibSrv.BooksSet with @(
    UI : {
        LineItem : [
            {Value : title, Label : 'Title'},
            {Value : author, Label : 'Author'},
            {Value : price, Label : 'Price'},
            {Value : publishedDate, Label : 'Published Date'},
            {Value : gender, Label : 'Gender'},
            {Value : ageGroup, Label : 'Age Group'},
        ],
        SelectionFields  : [
            title,author,price,publishedDate,gender,ageGroup
        ],
        HeaderInfo : {
            $type : 'UI.HeaderInfoType',
            TypeName : 'Book',
            TypeNamePlural : 'Books',
            Title : { Value : title },
            Description : { Value : author }
        },
        Facets  : [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'General information',
                Target: '@UI.FieldGroup#General'
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Publication Details',
                Target: '@UI.FieldGroup#Publication'
            },
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Pricing',
                Target: '@UI.FieldGroup#Pricing'
            }
        ],

        FieldGroup #General : {
            Data : [
                { Value : title },
                { Value : author },
                { Value : ageGroup },
                { Value : gender }
            ]
            
        },
        FieldGroup #Publication : {
            Data : [
                { Value : publishedDate }
            ]
            
        },
        FieldGroup #Pricing : {
            Data : [
                { Value : price }
            ]
            
        },
    }
);
