FROM alpine:3.24

RUN adduser -D ansible

RUN apk add --no-cache \
    bash \
    openssh-client sshpass \
    curl \
    vim \
    py3-pip

RUN python3 -m pip install \
    ansible-core \
    pyVmomi \
    vmware-vcenter \
    --break-system-packages 

RUN ansible-galaxy collection install -p /root/.ansible/collections/ansible_collections \
    vmware.vmware \
    community.vmware && \
    printf "set nocompatible\nset number\n" >> ~/.vimrc \
    su - ansible -c "ansible-galaxy collection install -p /home/ansible/.ansible/collections/ansible_collections \
    vmware.vmware \
    community.vmware" && \
    su - ansible -c "printf 'set nocompatible\nset number\n' >> ~/.vimrc"

COPY entrypoint.sh /

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

CMD ["ansible", "--version"]
