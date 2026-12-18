import SafariServices

class MavenSFSafariViewController: SFSafariViewController {
    // MARK: - Init

    init(
        url: URL,
        config: Configuration = Configuration()
    ) {
        self.url = url
        self.config = config

        super.init(url: url, configuration: config)
    }

    // MARK: - Public properties

    var url: URL

    var config: Configuration
}
