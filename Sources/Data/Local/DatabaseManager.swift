import Foundation
import SQLite3

// MARK: - SQLite Database Manager

class DatabaseManager {
    static let shared = DatabaseManager()
    
    private var db: OpaquePointer?
    private let dbFileName = "FocusApp.db"
    
    private init() {
        createDatabase()
    }
    
    private func createDatabase() {
        let fileManager = FileManager.default
        let documentDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        let dbPath = documentDirectory.appendingPathComponent(dbFileName).path
        
        if sqlite3_open(dbPath, &db) == SQLITE_OK {
            createTables()
        }
    }
    
    private func createTables() {
        // 创建任务表
        let createTasksSQL = """
        CREATE TABLE IF NOT EXISTS regular_tasks (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            description TEXT,
            priority INTEGER NOT NULL,
            pomodoroMinutes INTEGER NOT NULL,
            createdAt REAL NOT NULL,
            lastUsedAt REAL,
            totalCompletedSessions INTEGER NOT NULL,
            archived BOOLEAN NOT NULL,
            groupId TEXT,
            repeatDays TEXT
        );
        """
        
        let createScheduleSQL = """
        CREATE TABLE IF NOT EXISTS schedule_events (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            description TEXT,
            priority INTEGER NOT NULL,
            scheduledTime REAL NOT NULL,
            pomodoroMinutes INTEGER NOT NULL,
            completed BOOLEAN NOT NULL,
            createdAt REAL NOT NULL,
            updatedAt REAL NOT NULL,
            groupId TEXT
        );
        """
        
        let createHabitsSQL = """
        CREATE TABLE IF NOT EXISTS long_term_habits (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            icon TEXT,
            description TEXT,
            startDate REAL NOT NULL,
            endDate REAL,
            streakCurrent INTEGER NOT NULL,
            streakLongest INTEGER NOT NULL,
            streakLastCompleted REAL,
            archived BOOLEAN NOT NULL,
            compositions TEXT NOT NULL,
            dailyTargetSessions INTEGER NOT NULL
        );
        """
        
        let createSessionsSQL = """
        CREATE TABLE IF NOT EXISTS pomodoro_sessions (
            id TEXT PRIMARY KEY,
            taskId TEXT,
            taskType TEXT,
            taskTitle TEXT,
            habitId TEXT,
            startedAt REAL NOT NULL,
            endedAt REAL,
            durationSeconds INTEGER NOT NULL,
            completed BOOLEAN NOT NULL,
            interrupted BOOLEAN NOT NULL
        );
        """
        
        let createNotificationsSQL = """
        CREATE TABLE IF NOT EXISTS notifications (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            source TEXT NOT NULL,
            priority TEXT NOT NULL,
            timestamp REAL NOT NULL,
            actionUrl TEXT
        );
        """
        
        var statement: OpaquePointer?
        
        for sql in [createTasksSQL, createScheduleSQL, createHabitsSQL, createSessionsSQL, createNotificationsSQL] {
            if sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK {
                if sqlite3_step(statement) == SQLITE_DONE {
                    sqlite3_finalize(statement)
                }
            }
        }
    }
    
    // MARK: - Query Methods
    
    func executeQuery(_ query: String) throws -> [[String: Any]] {
        var statement: OpaquePointer?
        var results: [[String: Any]] = []
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            while sqlite3_step(statement) == SQLITE_ROW {
                var row: [String: Any] = [:]
                
                let columnCount = sqlite3_column_count(statement)
                for i in 0..<columnCount {
                    if let columnName = sqlite3_column_name(statement, i) {
                        let name = String(cString: columnName)
                        
                        switch sqlite3_column_type(statement, i) {
                        case SQLITE_INTEGER:
                            row[name] = sqlite3_column_int(statement, i)
                        case SQLITE_FLOAT:
                            row[name] = sqlite3_column_double(statement, i)
                        case SQLITE_TEXT:
                            if let text = sqlite3_column_text(statement, i) {
                                row[name] = String(cString: text)
                            }
                        case SQLITE_BLOB:
                            if let blob = sqlite3_column_blob(statement, i) {
                                let length = sqlite3_column_bytes(statement, i)
                                row[name] = Data(bytes: blob, count: Int(length))
                            }
                        case SQLITE_NULL:
                            row[name] = NSNull()
                        default:
                            break
                        }
                    }
                }
                
                results.append(row)
            }
            sqlite3_finalize(statement)
        }
        
        return results
    }
    
    func executeUpdate(_ query: String) throws {
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            if sqlite3_step(statement) == SQLITE_DONE {
                sqlite3_finalize(statement)
            } else {
                throw DatabaseError.executionFailed
            }
        } else {
            throw DatabaseError.preparationFailed
        }
    }
    
    deinit {
        if db != nil {
            sqlite3_close(db)
        }
    }
}

enum DatabaseError: Error {
    case preparationFailed
    case executionFailed
    case queryFailed
}
