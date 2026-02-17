function fn() {
    var config = {
        baseUrl: karate.properties['baseUrl'] || 'http://localhost:3100/api'
    };
    return config;
}
