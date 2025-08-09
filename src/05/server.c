#include <stdio.h>
#include <fcgiapp.h>


int main(){
FCGX_Init();
int socket = FCGX_OpenSocket("127.0.0.1:8080", 100);
FCGX_Request request;
FCGX_InitRequest(&request, socket, 0);
while (FCGX_Accept_r(&request) >= 0) {
FCGX_FPrintF(request.out, "Content-Type: text/html\n\n");
FCGX_FPrintF(request.out, "hello world");
FCGX_Finish_r(&request);
}
return 0;
}