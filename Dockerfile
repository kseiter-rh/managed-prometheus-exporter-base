FROM registry.access.redhat.com/ubi8/ubi-minimal:8.6-902.1661794353

ARG ocpythonlibver=0.13.1

RUN microdnf install -y python39 tar gzip && microdnf clean all

RUN pip3 install "setuptools>=40.3.0" urllib3 chardet requests

RUN \
  cd /tmp && \
  curl -s -LO https://github.com/openshift/openshift-restclient-python/archive/v${ocpythonlibver}.tar.gz && \
  tar xvzf v${ocpythonlibver}.tar.gz && \
  cd openshift-restclient-python-${ocpythonlibver} && \
  python3 setup.py install

RUN  pip3 install prometheus_client paramiko pyyaml boto3 slackclient && mkdir /openshift-python

# [Project Darkstar] Pin vulnerable transitive dependencies:
# CVE-2026-59886, CVE-2026-59885: pyasn1 DoS via crafted ASN.1 values — fixed in 0.6.4
# CVE-2026-34993: aiohttp arbitrary code execution via CookieJar.load() — fixed in 3.14.0
RUN pip3 install "pyasn1>=0.6.4" "aiohttp>=3.14.0"

CMD [ "/bin/sh" ]
