ARG version=1.22
FROM golang:${version}

# Trust the mock server's api.sendgrid.com certificate (see mock-server/).
COPY mock-server/nginx/cert.crt /usr/local/share/ca-certificates/cert.crt
RUN update-ca-certificates

WORKDIR /app
COPY . .

# This repo has no go.mod, and the GOPATH-mode `go get` that `make install` runs was
# removed in Go 1.22. Test in module mode with a throwaway go.mod (not committed).
ENV GOTOOLCHAIN=local
RUN go mod init github.com/sendgrid/sendgrid-go && go get -t ./...
