import XCTest
@testable import LunarSwift

final class HolidayTests: XCTestCase {
    func test1() throws {
        let holiday = HolidayUtil.getHolidayByYmd(year: 2021, month: 6, day: 14)
        XCTAssertEqual(holiday!.description, "2021-06-14 端午节 2021-06-14")
    }

    func test2() throws {
        let holiday = HolidayUtil.getHolidayByYmd(year: 2016, month: 10, day: 4)
        XCTAssertEqual(holiday!.target, "2016-10-01")
    }
    
    func test3() throws {
        let holiday = HolidayUtil.getHolidayByYmd(year: 2024, month: 10, day: 4)
        XCTAssertEqual(holiday!.target, "2024-10-01")
    }

    func test4() throws {
        let holidays = HolidayUtil.getHolidaysByYear(year: 2027)
        XCTAssertEqual(holidays.count, 34)
        XCTAssertEqual(holidays.filter { $0.work }.map { $0.day }, [
            "2027-01-31", "2027-02-14", "2027-05-08", "2027-09-26", "2027-10-09"
        ])
        XCTAssertEqual(
            holidays.filter { !$0.work && $0.name == "春节" }.map { $0.day },
            ["2027-02-05", "2027-02-06", "2027-02-07", "2027-02-08", "2027-02-09",
             "2027-02-10", "2027-02-11", "2027-02-12", "2027-02-13"]
        )
    }
}
