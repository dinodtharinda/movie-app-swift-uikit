import Foundation
import Alamofire
import ObjectMapper

enum NetworkError: Error {
    case invalidURL
    case mappingFailed
    case emptyResponse
}

protocol NetworkManagerProtocol : Sendable {
    
    func fetchData<T: Mappable>(
        endpoint: String,
        method: HTTPMethod ,
        parameters: Parameters? ,
        headers: HTTPHeaders? ,
        responseType: T.Type
    ) async throws -> T
}

final class NetworkManager : NetworkManagerProtocol{

    static let shared = NetworkManager()

    private let session: Session
    private let baseURL: String

     init(
        baseURL: String = Constants.baseUrl,
        session: Session = .default
    ) {
        self.baseURL = baseURL
        self.session = session
    }

    func fetchData<T: Mappable>(
        endpoint: String,
        method: HTTPMethod = .get,
        parameters: Parameters? = nil,
        headers: HTTPHeaders? = nil,
        responseType: T.Type
    ) async throws -> T {
        print("calling api")
        let urlString = baseURL + endpoint

        let data = try await session.request(
            urlString,
            method: method,
            parameters: parameters,
            encoding: method == .get ? URLEncoding.default : JSONEncoding.default,
            headers: headers
        )
        .validate()
        .serializingData()
        .value
        print(data)

        guard !data.isEmpty else {
            print("Error: emptyResponse")
            throw NetworkError.emptyResponse
        }

        guard
            let jsonObject = try JSONSerialization.jsonObject(with: data) as? [String: Any],
            let mappedObject = Mapper<T>().map(JSON: jsonObject)
        else {
            print("Error: mappingFailed")
            throw NetworkError.mappingFailed
        }
        print("fetched!")
        return mappedObject
    }
}


