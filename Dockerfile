# 베이스 이미지: Ubuntu 20.04 사용 "어떤 운영체제에서 시작할지"
FROM ubuntu:20.04

# 환경 변수 설정 : 상호작용 방지 (설치 중 멈춤 방지)
# why? 도커 빌드는 사람이 보고 있는 게 아니라 자동으로 진행되므로, 질문이 나오면 멈춰버리기 때문이다. 이를 방지한다. 
ENV DEBIAN_FRONTEND=noninteractive

# 1. 필수 패키지 설치 (git, make, gcc, wget 등) 
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    wget \
    && rm -rf /var/lib/apt/lists/*

# 작업 디렉토리 설정
# /app 이라는 폴더 안에서 작업 시작, 없으면 알아서 만듦.
# why? 파일을 정리하기 위함.
WORKDIR /app

# 2. Darknet 소스코드 다운로드
RUN git clone https://github.com/pjreddie/darknet .

# 3. Darknet 컴파일
# make : 다운로드한 소스코드를 컴퓨터가 이해할 수 있는 실행파일로 변환한다. 이 과정이 끝나면 darknet 이라는 실행 파일 생성
RUN make

# 4. 가중치 파일(Weights) 다운로드
# 빌드 시 미리 받아두어야 실행 시간이 단축됩니다.
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 5. 실행 스크립트 복사 및 권한 부여 : 실행 스크립트를 도커 안으로 집어넣음
# COPY A B : 내 컴퓨터에 있는 파일 A를 도커 안의 B 위치로 복사한다.
# chmod +x : 스크립트 파일을 실행할 수 있도록 권한을 부여
COPY run.sh .
RUN chmod +x run.sh

# 6. 컨테이너 실행 시 run.sh를 시작점으로 설정

# 사용자가 docker run ... [이미지_URL]을 입력하면, 그 URL이 run.sh 뒤에 자동으로 붙어서 실행된다.
ENTRYPOINT ["./run.sh"]