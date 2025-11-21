FROM ubuntu:20.04

RUN apt-get update && apt-get install -y \
    git wget build-essential libopencv-dev curl

WORKDIR /usr/src

RUN git clone https://github.com/pjreddie/darknet.git
WORKDIR /usr/src/darknet

RUN sed -i 's/GPU=1/GPU=0/' Makefile && \
    sed -i 's/CUDNN=1/CUDNN=0/' Makefile && \
    sed -i 's/OPENCV=0/OPENCV=1/' Makefile

RUN make

RUN wget https://pjreddie.com/media/files/yolov3.weights
COPY run_yolo.sh /usr/src/darknet/run_yolo.sh
RUN chmod +x /usr/src/darknet/run_yolo.sh

ENTRYPOINT ["/usr/src/darknet/run_yolo.sh"]