import Foundation

@testable import listMaven

class ListFactory {
    static func stubList(
        uuid: String? = String(UUID().uuidString.prefix(4)), // TODO: make uuid
        name: String? = String(UUID().uuidString.prefix(6)),
        createDate: Date? = DateFactory.stubCurrentDate(),
        items: [ListItem] = [],
        listItemSortStyle: List.ItemSortStyle = .alphabetical,
        listItemOrder: [String]? = nil,
        categorySortStyle: List.CategorySortStyle? = .aToz,
        categoryOrder: [String]? = nil,
        collapsedSections: [ListViewSectionType]? = nil
    ) -> List {
        List(
            uuid: uuid,
            name: name,
            createdDate: createDate,
            items: items,
            listItemSortStyle: listItemSortStyle,
            listItemOrder: listItemOrder,
            categorySortStyle: categorySortStyle,
            categoryOrder: categoryOrder,
            collapsedSections: collapsedSections,
            hideDoneItems: false)
    }
    
    static func stubListWithItems(
        uuid: String = String(UUID().uuidString.prefix(4)),
        name: String? = String(UUID().uuidString.prefix(6)),
        createDate: Date? = Date(),
        listItemSortStyle: List.ItemSortStyle = .alphabetical,
        listItemOrder: [String]? = ["as", "df"],
        categorySortStyle: List.CategorySortStyle = .aToz,
        categoryOrder: [String]? = ["qw", "er"]
    ) -> List {
        let item1 = ListItemFactory.stubListItem(uuid: String(UUID().uuidString.prefix(4)), name: String(UUID().uuidString.prefix(6)))
        let item2 = ListItemFactory.stubListItem(uuid: String(UUID().uuidString.prefix(4)), name: String(UUID().uuidString.prefix(6)))
        let items = [item1, item2]
        return List(
            uuid: uuid,
            name: name,
            createdDate: createDate,
            items: items,
            listItemSortStyle: listItemSortStyle,
            listItemOrder: listItemOrder,
            categorySortStyle: categorySortStyle,
            categoryOrder: categoryOrder,
            hideDoneItems: false)
    }
    
    static func stubListArray() -> [List] {
        Array(
            repeating: stubList(),
            count: Int.random(in: 1..<11))
    }
    
    static var fakeEncryptedList: List {
        let listItems =
            [
                ListItem(
                    uuid: "F79B0E9D-4F44-4B63-8D57-88AA712143A8",
                    name: "Apples",
                    checked: false,
                    categoryV2: nil,
                    notes: nil,
                    quantity: nil,
                    createdDate: Date(timeIntervalSinceReferenceDate: 633232908.078845))
            ]
        return List(
            uuid: "9EB93F4A-8397-4250-B882-8ABE7AE922FC",
            name: "Test",
            createdDate: Date(timeIntervalSinceReferenceDate: 633159993.020844),
            items: listItems,
            listItemSortStyle: .dateCreated,
            listItemOrder: nil,
            categorySortStyle: .aToz,
            categoryOrder: nil,
            hideDoneItems: false)
    }

    static var fakeEncodedListStr: String {
        """
        6276786e16010000f9000000e00d7b226c6973744974656d536f72745374796c65223a22646174654372650006e564222c2263180a400544e007223a3633333135393939332e30323038343339382c2269003feb73223a5b7b22636865636b0035e63a66616c7365383bf8e0043233323930382e30373838343530322c226e616d0871e64170706c6573006cc03e757569e0182246373942304539442d344634342d344236332d384435372d383841413731323134334138227d5d3040e45465737408aa0068e4676f727938ccf2e461546f7a3859e01639454239334634412d383339372d343235302d423838322d384142453741453932324643227d060000000000000062767824
        """
    }

    static var fakeEncryptedListStr: String {
        """
        UVBKxbTJ9Hc/wfPm0B6NLF1B9B8etpkiVsQEnSipTWaY7aiRr21BKeL8TRKlUxlRoOVTdgjIvVCmecalzCzSkztcJKMp+Fd9LIuygiSmAim0u/2uVDuOUVahROtapckQW/Cye5XrhR6YhxbbZFiW6DA20RAlTHH9hdIfILq/wSCy6Dpl8Zhv3r+TK34duO9141NwLi82NlHqcCM0t5uxRVt4Sko8SmmMGl/1xhN1PnlID1xBQlCphd5rwQuKFTqI/vSv0LTyhoSvC8QTnHGT47li83fsGT9KLQmrCZ3Gkm57dXF7T5S5jyDNF2R8J9LosjYkTRzdEADUPLFxhK5at+C2VjDbNIqaVYRGZFkyANIuW5cpXgAs6+UGpJLtfDVde1wrfE7hJ7tmeuYY0NSkmWuDc1iyFJE6VenO983cH2DW9Wl2faxQQyiaeILoEcLPg7RGajJ3CnYh2z/ZPIZXkLURJB4daO2o1VRKGxwQxVWQfwbUzqT3eLUu8vwrpm94aEpn4CI13nd6oGvlYcWpJ2qMuFhSjsd7A7nPJ9pmuwtperSoWP8MPXJwrBpS+yd3N6vcoDHcEskH/nhdKs40rg9N6dDbwoUQa4I26Sf2RWpzvKm3KXj1FK99swIQ8Os2QWfLCrQPMa7/OIzEFh8E20tETX5wPJuRxKbAl4Stm+9ggm0Oi2qAEU2oPkiWKDWF5MN30c3CYSz8HN5F/VynAg==
        """
    }
    
    static var fakeDecompressedListData: Data? {
        guard let compressedData = fakeEncodedListStr.asData else {
            return nil
        }
        return try? (compressedData as NSData).decompressed(using: .lzfse) as Data
    }
}
