#include <curl/curl.h>
#include <stdio.h>

/*
 * 系统预定义 Find 模块示例：用 libcurl 抓取一个 URL 的内容，写入 ./curl-test.txt。
 * 对照 src/main.c —— 那个链接的是我们【自己写】FindHELLO.cmake 找到的 hello 库；
 * 这个链接的是 CMake【自带】FindCURL 模块找到的系统 libcurl。
 */

static FILE *out;

/* libcurl 每收到一块数据就回调这里：把它写进文件 */
static size_t write_cb(void *ptr, size_t size, size_t nmemb, void *stream)
{
    (void)stream;
    return fwrite(ptr, size, nmemb, out);
}

int main(void)
{
    out = fopen("curl-test.txt", "wb");
    if (!out) {
        fprintf(stderr, "无法创建 curl-test.txt\n");
        return 1;
    }

    curl_global_init(CURL_GLOBAL_DEFAULT);
    CURL *curl = curl_easy_init();
    if (curl) {
        curl_easy_setopt(curl, CURLOPT_URL, "https://example.com");
        curl_easy_setopt(curl, CURLOPT_FOLLOWLOCATION, 1L);   /* 跟随 3xx 跳转 */
        curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, write_cb);

        CURLcode res = curl_easy_perform(curl);
        if (res != CURLE_OK) {
            fprintf(stderr, "curl 请求失败: %s\n", curl_easy_strerror(res));
        } else {
            long code = 0;
            curl_easy_getinfo(curl, CURLINFO_RESPONSE_CODE, &code);
            printf("抓取完成，HTTP 状态码 = %ld，内容写入 curl-test.txt\n", code);
        }
        curl_easy_cleanup(curl);
    }

    fclose(out);
    curl_global_cleanup();
    return 0;
}