Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928535;
	b=VJ2/KtXQ6+moOHJzs733H5zi8i1LqiceFAEz16sbEs8jAeWazoclgVuaBkD24wIqikKo
	 iVy9ZCDxn8cVvbXebe9lEcR9icEzMs5RkQaiX9YLa9Tuy2Ho1Gl3pwuLq8E+iInWwHZ3H
	 3ULEz15zx4usiVeaJ4MmS6rPQ54epzg2KV9ygD+XIUmMSLyQnrKyKfN7WUFdnnGReIg2u
	 cPZG6z5NQpQ4Qj6ZdCTT2Hk6AlsEJos7vfmMEDE/j7qGasWmmJay+67BtT3NIzG19UKqi
	 3w0PaPJEW0cC+GaciGddUpjP1cjY6Msj+2g65eRq8cOveqA+IL0I/+UH1qBo3Hz1ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jbvsGLnvrBMWi6D2BOZdKgVEL+3a6VY89t1OhAJ5C8U=;
	b=Imi4UUSNz+scuL5yCNgN5NVFwhF3Bn/1kowBBbwDz7pmc6CzGwdLzpGZa0uURstLdwM1
	 NZlhFE+5fMpg7yJ76BDRoLCeApcP8jZhYO+x+jPYZcmnWl4U8NAWRcunpsSuPjSNMlQqy
	 0bYcrZRQCNq9x4a9EAVb3eijbdvXxuCV6OnoGQOFOWuODxHocWfyY4h2KZVAoTWIvglTQ
	 vhdym1gN1QgYh/zVjruOBdQVCN9Xt+duC4oc28JxiKbwvjefL5fpRqrvW3C99tvm7ZB+x
	 nKXfLxRIUJPWA5RAPIon7bhBgPC6udmXKbyJCrFJQSMT+qp3E9B2T7YjHLrLF2xu6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BCEmvmwg;
	arc=none smtp.remote-ip=209.85.216.101
Received: from mail-pj1-f101.google.com (mail-pj1-f101.google.com [209.85.216.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42B4606A699
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42B4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BCEmvmwg
Received: by mail-pj1-f101.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so85946a91.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928534; x=1797533334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbvsGLnvrBMWi6D2BOZdKgVEL+3a6VY89t1OhAJ5C8U=;
        b=BCEmvmwgzzd9iJ15JyiDPc812kSgjTdL8FcKUjVdTY8fzfdtR+4EGQlGt37qJ+ObJ9
         oR4j1zs1ZSrY/xcJsjT8WavyZRXz6X656LsMzlfrxaoiIrvpDYMJGhhMUCzrVDCw9WmH
         82lh/bq4afAWbVGa3xJIH1myjJXTooL4DxqKp01IWaHFQLnYZFDJvi/8LUxxovmkwAGb
         NeUG4sbWeDiwzAM578cCvdVxItuvJFTLw55thBcmCpclhEPwggqFDqgODJhEzdDirS7T
         R6fKBZCSOu9+JcmTpWEPp3TFDSozCmTspA3FZ/3C4AbALwCiKKcFeROmSxdCBqRh7//R
         sAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928534; x=1797533334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jbvsGLnvrBMWi6D2BOZdKgVEL+3a6VY89t1OhAJ5C8U=;
        b=YLeT2oUz4K0N5hlKU/qSHaxC3y4DLnE22WYSFl+XKVl0DWJUqGbQmRUggZeD6UnY5k
         NX4LUS6PKnQEtGIdmGVr1Ye2wAvnCQBmNtrXscnuIq041/QUGMpN/FtF7pxhZpCcJ1o3
         avRO4BxIBbDv2NtrwRUfpmb+wpoomJVYF95edfI7F7uIdgtsWB09Dl2y0hGY8mDL6OMW
         mGBZxIvJlDzXVUlOVAjvAd8WdBf68llP/NYrOeiyMQKHJOu8Kyd5wYMHevQGjOefhiUD
         x1mHcrQD1hAEUmKF4+fCij5NfbMrmID2+BSUnxh6o39LrEIkDC9gwPamWc86myDYOIPn
         zz+A==
X-Forwarded-Encrypted: i=1; AL+hErEUztJvJe/36yKgnUgdsZNWF5LVncASUYxgI3uVN+BSReVTO0qQx0WLS5v108RELbQTmtZPwofqaP3DFan9Wyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfs9TrO/MU4ABMsGDF2QokCvIjXjVxGzUmBK6DjSrwenKkcbuC
	oEYanSLGF1MqrLxkc70J+oD/2wJ0dv2A6v0/KL7VkEZ7cf33Yp/ybp+ZR0Pl29RwgIa3PD2E96y
	KLwqlC6SeVZUSf0/ACsgyOPgWYzE8+Ud5KwFsY+wvki0Ctm7TFMHJ
X-Gm-Gg: AZFdTZdlnOGe59076weO4VpivsddDDswe9/PImpGoH21vOJlSO/1nhAFDVaH/xN3QvY
	pdw6chCVh21NdLVhOHlH0YWxemrKxPaBsLoP7PSHdg04am1Cc7CrsJ9hmbIQ9c6N5tBTkMSRHGv
	yahs/TU8oJv6yjOq7oTABV9pV5hUcqs7EoDB6+IDtqMfIupNAoOb3fPomnpigPFfXiBlFdfS+15
	3UV0xDFHeaZ+u3vM7q3OxnqiMWEIXZalChTtPqzBIokdjJfDKwKwJ2a/cKYIBGQXfkqDKhyN4lU
	QdEWz4s5XhqaRnelJCcPzBN5Og83LZ9uDQ4VZZhyebpBzZzT2gkGnxdvceg56CbSifPaiSz/h7E
	giWKpDTjQAg2Z11mdoLU=
X-Received: by 2002:a17:90b:384c:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b89cf97732mr1970231a91.20.1796928534033;
        Thu, 10 Dec 2026 10:48:54 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b99f6934sm49661a91.7.2026.12.10.10.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:54 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 5AF44400B7;
	Thu, 10 Dec 2026 11:48:53 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 580BBDCE176; Thu, 10 Dec 2026 11:48:53 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v5 6/8] selftests: net: add TLS offload over bond tests
Date: Thu, 10 Dec 2026 11:46:55 -0700
Message-ID: <20261210184843.1791918-7-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Verify TLS TX offload on the slave, then drop its link midway through
a kTLS echo on a single-slave balance-xor bond. Restore the link
before the client resumes (idle), or after a retransmission timeout
(in flight). Skip the latter without TCP_RTO_MAX_MS.

The test moves the IPv4 and IPv6 addresses onto the bond. Require a
dedicated test port, restore its addresses on cleanup and check peer
reachability. Without the software fallback fix, the idle echo is
corrupted and the in-flight peer reports EBADMSG.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/README.rst  |   9 +
 tools/testing/selftests/drivers/net/hw/config |   1 +
 .../selftests/drivers/net/hw/tls_hw_offload.c |  89 ++-
 .../drivers/net/hw/tls_hw_offload.py          | 542 +++++++++++++++++-
 4 files changed, 624 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/README.rst b/tools/testing/selftests/drivers/net/README.rst
index 3fe49bce4f3a..a5d5589d8678 100644
--- a/tools/testing/selftests/drivers/net/README.rst
+++ b/tools/testing/selftests/drivers/net/README.rst
@@ -79,6 +79,15 @@ expect the addresses to work immediately afterwards. IPv6 needs help::
 Without those the address is flushed when the link goes down, or spends
 a second unusable while waiting for DAD to finish.
 
+Dedicated NETIF
+~~~~~~~~~~~~~~~
+
+The TLS bond tests require a dedicated ``NETIF`` with an on-link peer.
+They move the configured ``LOCAL_V4`` and ``LOCAL_V6`` addresses to a
+temporary bond and restore only those addresses. Do not stack other
+devices on ``NETIF``, even in another network namespace: the tests can
+only check their own.
+
 LOCAL_PREFIX_V6
 ~~~~~~~~~~~~~~~
 
diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index 081155bf7847..ee658188670a 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -1,3 +1,4 @@
+CONFIG_BONDING=y
 CONFIG_BPF_SYSCALL=y
 CONFIG_FAIL_FUNCTION=y
 CONFIG_FAULT_INJECTION=y
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
index 5b3887f32b68..7c9bc477fc99 100644
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
@@ -24,6 +24,8 @@
 #include <netdb.h>
 #include <linux/tls.h>
 
+#include "../../../net/lib/ksft.h"
+
 #ifndef SOL_TLS
 #define SOL_TLS 282
 #endif
@@ -82,13 +84,19 @@ static int random_size_max;
  */
 static int verbose;
 
-/* Upper bound on a helper's lifetime, enforced by SIGALRM. The harness
- * waits for both helpers with the default 20s cmd()/bkg() timeout and
- * cannot signal the one on the remote, so each must exit on its own first.
- * A normal run takes a few seconds; the socket timeouts catch most stalls
- * sooner and with a better error.
- */
+static int pause_mid;
+static int cap_rto;
+
+/* Killing ssh does not stop the remote helper, so give it its own alarm. */
 #define HELPER_TIMEOUT_S	15
+#define IO_TIMEOUT_S		8
+static int io_timeout_s = IO_TIMEOUT_S;
+static int helper_timeout_s = HELPER_TIMEOUT_S;
+
+#define PAUSE_RTO_MAX_MS	5000
+#ifndef TCP_RTO_MAX_MS
+#define TCP_RTO_MAX_MS		44
+#endif
 
 static const char *cipher_name(int cipher)
 {
@@ -152,12 +160,29 @@ static void configure_echo_socket(int fd, int payload)
  */
 static void set_io_timeouts(int fd)
 {
-	struct timeval tv = { .tv_sec = 8, .tv_usec = 0 };
+	struct timeval tv = { .tv_sec = io_timeout_s, .tv_usec = 0 };
 
 	setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
 	setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv));
 }
 
+static int set_pause_rto(int fd)
+{
+	/* With a capped RTO, tcp_retries2 could expire before the I/O timeout. */
+	unsigned int user_timeout = helper_timeout_s * 1000;
+	int rto_max = PAUSE_RTO_MAX_MS;
+
+	if (setsockopt(fd, IPPROTO_TCP, TCP_RTO_MAX_MS, &rto_max,
+		       sizeof(rto_max)) < 0 ||
+	    setsockopt(fd, IPPROTO_TCP, TCP_USER_TIMEOUT, &user_timeout,
+		       sizeof(user_timeout)) < 0) {
+		printf("SETUP ERROR: capping the RTO failed: %s\n",
+		       strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
 /* Send the whole buffer, looping over short counts. A blocking SOCK_STREAM
  * send() may return fewer bytes than requested (e.g. when SO_SNDTIMEO fires
  * after partial progress) without setting errno, so a short count is not an
@@ -298,6 +323,8 @@ static int client_connect_tls(void)
 	set_io_timeouts(csk);
 	configure_echo_socket(csk, random_size_max > 0 ?
 				    random_size_max : send_size);
+	if (cap_rto && set_pause_rto(csk) < 0)
+		goto err;
 
 	return csk;
 err:
@@ -388,6 +415,13 @@ static int do_client(void)
 			printf("Sent %zd bytes (iteration %d)\n", n, i);
 		if (client_recv_echo(csk, buf, echo_buf, n) < 0)
 			goto out;
+
+		if (pause_mid && i == num_iterations / 2) {
+			printf("Pausing after iteration %d\n", i);
+			ksft_ready();
+			ksft_wait();
+			printf("Resumed\n");
+		}
 	}
 
 	test_result = 0;
@@ -751,6 +785,12 @@ static void print_usage(const char *prog)
 	printf("  -c <cipher>   Cipher: 128 or 256 (default: 128)\n");
 	printf("  -n <N>        Send/echo iterations (default: 100)\n");
 	printf("  -t <type>     Record type test: 21=alert, 22=handshake\n");
+	printf("  -P            Pause halfway (client): ksft_ready(), ksft_wait()\n");
+	printf("  -R            With -P, cap the RTO at %d ms (client, v6.15+)\n",
+	       PAUSE_RTO_MAX_MS);
+	printf("  -T <sec>      Send/recv timeout, 1..120 (default: %d)\n"
+	       "                Lifetime bound: %ds, or 2 * <sec> + 15 with -T\n",
+	       IO_TIMEOUT_S, HELPER_TIMEOUT_S);
 	printf("  -V            Verbose: log every iteration\n");
 	printf("  -h            Show this help message\n");
 	printf("\nExample:\n");
@@ -779,7 +819,6 @@ int main(int argc, char *argv[])
 	 * is not lost in the stdio buffer.
 	 */
 	setvbuf(stdout, NULL, _IOLBF, 0);
-	alarm(HELPER_TIMEOUT_S);
 
 	if (argc < 2 ||
 	    (strcmp(argv[1], "server") && strcmp(argv[1], "client"))) {
@@ -789,7 +828,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:V46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:PRV46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -797,6 +836,18 @@ int main(int argc, char *argv[])
 		case 'V':
 			verbose = 1;
 			break;
+		case 'P':
+			pause_mid = 1;
+			break;
+		case 'R':
+			cap_rto = 1;
+			break;
+		case 'T':
+			if (parse_int_arg(optarg, 1, 120, "timeout",
+					  &io_timeout_s) < 0)
+				return 1;
+			helper_timeout_s = 2 * io_timeout_s + 15;
+			break;
 		case '4':
 			if (force_family == AF_INET6) {
 				printf("ERROR: -4 and -6 are exclusive\n");
@@ -865,6 +916,16 @@ int main(int argc, char *argv[])
 		return 1;
 	}
 
+	if (pause_mid && (test_record_type || num_iterations < 2)) {
+		printf("ERROR: -P needs echo mode and -n >= 2\n");
+		return 1;
+	}
+
+	if (cap_rto && !pause_mid) {
+		printf("ERROR: -R needs -P\n");
+		return 1;
+	}
+
 	if (test_record_type && random_size_max) {
 		printf("ERROR: -t cannot be combined with -r\n");
 		return 1;
@@ -879,6 +940,14 @@ int main(int argc, char *argv[])
 			printf("warning: -r is ignored in server mode\n");
 			random_size_max = 0;
 		}
+		if (pause_mid) {
+			printf("warning: -P is ignored in server mode\n");
+			pause_mid = 0;
+		}
+		if (cap_rto) {
+			printf("warning: -R is ignored in server mode\n");
+			cap_rto = 0;
+		}
 	} else {
 		if (!server_ip) {
 			printf("ERROR: Client requires -s <ip> option\n");
@@ -886,6 +955,8 @@ int main(int argc, char *argv[])
 		}
 	}
 
+	alarm(helper_timeout_s);
+
 	printf("TLS Version: %s\n", version_name(tls_version));
 	printf("Cipher: %s\n", cipher_name(cipher_type));
 	printf("Address family: %s\n",
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index e720ce654761..9f3f299937a5 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -3,15 +3,30 @@
 
 """Test kTLS hardware offload using a C helper binary."""
 
+import ipaddress
+import json
+import os
+import re
+import signal
+import socket
+import struct
+import subprocess
+import sys
+import time
 from collections import defaultdict
 
 from lib.py import (
     CmdExitFailure,
+    KsftFailEx,
     KsftNamedVariant,
     KsftSkipEx,
     NetDrvEpEnv,
     bkg,
     cmd,
+    defer,
+    ethtool,
+    ip,
+    ksft_disruptive,
     ksft_eq,
     ksft_exit,
     ksft_ge,
@@ -19,9 +34,23 @@ from lib.py import (
     ksft_run,
     ksft_variants,
     rand_port,
+    wait_file,
     wait_port_listen,
 )
 
+BOND_IFNAME = "tlsbond0"
+
+BOND_READY_DEADLINE_S = 30
+INFLIGHT_OUTAGE_S = 2
+INFLIGHT_SEND_WAIT_S = 10
+# Match PAUSE_RTO_MAX_MS in the C helper.
+PAUSE_RTO_MAX_S = 5
+# From <linux/tcp.h>.
+TCP_RTO_MAX_MS = 44
+# The server's recv() must outlast the link outage and the next retransmission.
+PAUSE_IO_TIMEOUT_S = (INFLIGHT_SEND_WAIT_S + INFLIGHT_OUTAGE_S +
+                      BOND_READY_DEADLINE_S + PAUSE_RTO_MAX_S + 15)
+
 # `ethtool -S` counters on the DUT NIC, from the minimum set every TLS
 # offload driver should report (Documentation/networking/tls-offload.rst,
 # "Statistics"). Drivers expose varying subsets: mlx5 has all four, nfp
@@ -198,7 +227,7 @@ def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
 
 def run_tls_test(cfg, cipher="128", tls_version="1.2",
                  buffer_size=None, random_max=None, ipver="4",
-                 record_type=None):
+                 record_type=None, pause=None, cap_rto=False):
     """Run the TLS offload test.
 
     The DUT runs the TLS client and the remote runs the echo server.
@@ -213,6 +242,9 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
     kTLS because TLS is pairwise, but verify_tls_counters() requires HW
     offload only in enabled DUT directions. The peer and the DUT's other
     direction may use SW kTLS.
+
+    pause(cfg, port) runs halfway through the echo and may return a bkg()
+    handle to reap afterward. With cap_rto, call require_rto_cap() first.
     """
     require_tls_setup(cfg)
 
@@ -228,8 +260,13 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
     port = rand_port()
     send_size = random_max or buffer_size
 
+    io_opt = f"-T {PAUSE_IO_TIMEOUT_S}"
+    budget = {"timeout": 2 * PAUSE_IO_TIMEOUT_S + 30} if pause else {}
+
     server_parts = [f"{cfg.bin_remote} server -p {port} -c {cipher}",
                     f"-v {tls_version}", f"-{ipver}"]
+    if pause:
+        server_parts.append(io_opt)
     if send_size:
         server_parts.append(f"-b {send_size}")
     if record_type:
@@ -244,26 +281,48 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
         client_parts.append(f"-b {buffer_size}")
     if record_type:
         client_parts.append(f"-t {record_type}")
+    if pause:
+        client_parts += ["-P", io_opt]
+    if cap_rto:
+        client_parts.append("-R")
     client_cmd = " ".join(client_parts)
 
     stats_before_local = read_tls_stats()
     stats_before_remote = read_tls_stats(host=cfg.remote)
     nic_before = read_nic_stats(cfg)
+    nic_paused = None
 
     # The remote server runs under bkg(), whose stdout pipe is only drained
     # once it exits, so the helper keeps its per-connection output small
     # (see the note on verbose in tls_hw_offload.c); do not pass -V.
-    #
-    # Both helpers exit on their own within HELPER_TIMEOUT_S (see
-    # tls_hw_offload.c), so nothing outlives the variant even on failure.
-    with bkg(server_cmd, host=cfg.remote, exit_wait=True):
+    with bkg(server_cmd, host=cfg.remote, exit_wait=True, **budget):
         wait_port_listen(port, host=cfg.remote)
-        cmd(client_cmd)
+        if pause:
+            pending = None
+            try:
+                with bkg(client_cmd, ksft_wait=30, exit_wait=True,
+                         **budget):
+                    # pause() may take the socket off the NIC.
+                    cfg.wait_hw_stats_settle()
+                    nic_paused = read_nic_stats(cfg)
+                    pending = pause(cfg, port)
+            except BaseException:
+                if pending:
+                    try:
+                        reap_pending(pending, terminate=True)
+                    except (KsftFailEx, CmdExitFailure, OSError) as e:
+                        ksft_pr("NOTE: reaping the paused work failed: "
+                                f"{e}")
+                raise
+            if pending:
+                reap_pending(pending, terminate=False)
+        else:
+            cmd(client_cmd)
 
     cfg.wait_hw_stats_settle()
     stats_after_local = read_tls_stats()
     stats_after_remote = read_tls_stats(host=cfg.remote)
-    nic_after = read_nic_stats(cfg)
+    nic_after = nic_paused if pause else read_nic_stats(cfg)
 
     verify_tls_counters(stats_before_local, stats_after_local, is_dut=True,
                         hw_directions=hw_directions)
@@ -305,6 +364,471 @@ def test_tls_offload_record_type(cfg, record_type):
     run_tls_test(cfg, record_type=record_type)
 
 
+PENDING_KILL_WAIT_S = 5
+
+
+def kill_pending(pending):
+    """Return whether the helper's entire process group is gone.
+
+    Signal the group only before reaping its leader: afterward the group
+    ID can be reused. Children may outlive the leader, so wait for them.
+    """
+    pgid = pending.proc.pid
+    if pending.proc.returncode is None:
+        try:
+            os.killpg(pgid, signal.SIGKILL)
+        except ProcessLookupError:
+            # The helper may not have called setsid() yet.
+            pass
+        pending.proc.kill()
+        pending.proc.wait()
+        pending.proc.stdout.close()
+        pending.proc.stderr.close()
+    end = time.monotonic() + PENDING_KILL_WAIT_S
+    while True:
+        try:
+            os.killpg(pgid, 0)
+        except ProcessLookupError:
+            return True
+        if time.monotonic() > end:
+            return False
+        time.sleep(0.1)
+
+
+def reap_pending(pending, terminate):
+    """Reap the link-up helper and its children before restoring the port."""
+    timeout = (INFLIGHT_SEND_WAIT_S + INFLIGHT_OUTAGE_S +
+               BOND_READY_DEADLINE_S + 10)
+    try:
+        pending.process(terminate=terminate, fail=not terminate,
+                        timeout=timeout)
+    except subprocess.TimeoutExpired as e:
+        gone = kill_pending(pending)
+        raise KsftFailEx(f"Paused work still running after {timeout}s, "
+                         f"killed with what it started"
+                         + ("" if gone else
+                            f", which is still running "
+                            f"{PENDING_KILL_WAIT_S}s after SIGKILL")
+                         + f": {pending.comm}") from e
+    except BaseException:
+        if not kill_pending(pending):
+            ksft_pr(f"NOTE: what the paused work started is still "
+                    f"running {PENDING_KILL_WAIT_S}s after SIGKILL: "
+                    f"{pending.comm}")
+        raise
+
+
+def wait_carrier(ifname, deadline=30):
+    """Link retraining can exceed wait_file()'s default timeout."""
+    wait_file(f"/sys/class/net/{ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=deadline)
+
+
+def wait_reachable(ifname, peer, deadline=30, src=None):
+    """Wait for a reply through ifname, from src if specified.
+
+    ping -I binds to an address or a device. When binding to src, check
+    both address ownership and the outgoing device separately.
+    """
+    family = "-6" if ":" in peer else "-4"
+    via = ifname
+    if src:
+        owned = {a["local"] for a in
+                 ip(f"addr show dev {ifname}", json=True)[0]["addr_info"]}
+        if src not in owned:
+            raise KsftFailEx(f"{src} is not on {ifname}")
+        route = ip(f"route get {peer} from {src}", json=True)[0]
+        if route.get("dev") != ifname:
+            raise KsftFailEx(f"{peer} is not routed through {ifname} "
+                             f"from {src}: {json.dumps(route)}")
+        via = f"{ifname} from {src}"
+    end = time.monotonic() + deadline
+    while cmd(f"ping {family} -c1 -W1 -I {src or ifname} {peer}",
+              fail=False).ret != 0:
+        if time.monotonic() > end:
+            raise KsftFailEx(f"{peer} unreachable through {via}")
+        time.sleep(0.5)
+
+
+INFINITY_LIFE_TIME = 0xFFFFFFFF
+
+# Reject address attributes that restore_port() cannot reproduce.
+SIMPLE_ADDR_KEYS = {"family", "local", "prefixlen", "broadcast", "scope",
+                    "label", "valid_life_time", "preferred_life_time",
+                    "nodad"}
+
+
+def declared_addrs(cfg):
+    """Return the restorable test addresses or skip the port."""
+    declared = {ipaddress.ip_address(a)
+                for a in cfg.addr_v.values() if a}
+    addrs = []
+    for a in ip(f"addr show dev {cfg.ifname}", json=True)[0]["addr_info"]:
+        if a.get("scope") != "global":
+            continue
+        addr = ipaddress.ip_address(a["local"])
+        if addr not in declared:
+            raise KsftSkipEx(f"{cfg.ifname} has global address {addr}, "
+                             f"which is neither LOCAL_V4 nor LOCAL_V6")
+        extra = sorted(a.keys() - SIMPLE_ADDR_KEYS)
+        if (extra or a.get("label", cfg.ifname) != cfg.ifname or
+                a["valid_life_time"] != INFINITY_LIFE_TIME or
+                a["preferred_life_time"] != INFINITY_LIFE_TIME):
+            raise KsftSkipEx(f"{addr} on {cfg.ifname} is not a plain "
+                             f"permanent address: {json.dumps(a)}")
+        addrs.append(a)
+    missing = declared - {ipaddress.ip_address(a["local"]) for a in addrs}
+    if missing:
+        raise KsftSkipEx(f"{', '.join(sorted(map(str, missing)))} not on "
+                         f"{cfg.ifname} as a global address")
+    return addrs
+
+
+def eui64_link_local(mac):
+    """Derive the link-local address for addr_gen_mode 0."""
+    b = bytes.fromhex(mac.replace(":", ""))
+    iid = bytes([b[0] ^ 2]) + b[1:3] + b"\xff\xfe" + b[3:6]
+    return ipaddress.IPv6Address(b"\xfe\x80" + bytes(6) + iid)
+
+
+def require_generated_link_local(ifname):
+    """Allow only non-global addresses that addrconf recreates on link-up."""
+    try:
+        with open(f"/proc/sys/net/ipv6/conf/{ifname}/addr_gen_mode",
+                  encoding="ascii") as f:
+            mode = f.read().strip()
+    except FileNotFoundError:
+        return
+    link = ip(f"addr show dev {ifname}", json=True)[0]
+    auto = eui64_link_local(link["address"]) if mode == "0" else None
+    for a in link["addr_info"]:
+        if a["family"] != "inet6" or a.get("scope") == "global":
+            continue
+        addr = ipaddress.IPv6Address(a["local"])
+        stable = bool(a.get("stable-privacy"))
+        if a.get("scope") == "link" and (
+                (mode in ("2", "3") and stable) or
+                (mode == "0" and not stable and addr == auto)):
+            continue
+        raise KsftSkipEx(f"IPv6 address {addr} on {ifname} is not the "
+                         f"link-local addrconf generates in "
+                         f"addr_gen_mode {mode}, and would not be put "
+                         f"back")
+
+
+def require_dedicated_port(cfg, addrs):
+    """Skip ports with state that restoring the test addresses won't recover."""
+    ifname = cfg.ifname
+    link = ip(f"link show dev {ifname}", json=True)[0]
+    if "master" in link:
+        raise KsftSkipEx(f"{ifname} is already enslaved to "
+                         f"{link['master']}")
+    uppers = sorted(e.name[len("upper_"):]
+                    for e in os.scandir(f"/sys/class/net/{ifname}")
+                    if e.name.startswith("upper_"))
+    if uppers:
+        raise KsftSkipEx(f"{ifname} has upper devices "
+                         f"({', '.join(uppers)}), which taking it down "
+                         f"would close")
+    locals_ = {a["local"] for a in addrs}
+    for family in ("-4", "-6"):
+        # Filtering by device can hide multipath routes.
+        for r in ip(f"{family} route show table all", json=True):
+            devs = {r.get("dev")} | {h.get("dev")
+                                     for h in r.get("nexthops", [])}
+            # Even a default or gateway route can be tagged proto kernel.
+            connected = (r.get("protocol") == "kernel" and
+                         r.get("dst") != "default" and
+                         not r.keys() & {"gateway", "via", "nexthops",
+                                         "nhid"})
+            if ifname in devs and not connected:
+                raise KsftSkipEx(f"Route {r['dst']} uses {ifname} and is "
+                                 f"not a connected route the kernel adds: "
+                                 f"the test does not restore routes")
+            if r.get("prefsrc") in locals_ and ifname not in devs:
+                raise KsftSkipEx(f"Route {r['dst']} via "
+                                 f"{r.get('dev', 'multipath')} prefers "
+                                 f"{r['prefsrc']} as source, which moving "
+                                 f"{ifname}'s addresses would remove")
+    if ip(f"neigh show dev {ifname} nud permanent", json=True) or \
+       ip(f"neigh show proxy dev {ifname}", json=True):
+        raise KsftSkipEx(f"{ifname} has permanent or proxy neighbour "
+                         f"entries, which taking it down would delete")
+    if ip(f"nexthop show dev {ifname}", json=True):
+        raise KsftSkipEx(f"{ifname} has nexthop objects, which taking "
+                         f"it down would delete")
+    require_no_esp_offload(ifname)
+    require_generated_link_local(ifname)
+
+
+def addr_spec(a):
+    """The "ip addr" arguments for address record a, without the device."""
+    spec = f"{a['local']}/{a['prefixlen']}"
+    if "broadcast" in a:
+        spec += f" broadcast {a['broadcast']}"
+    return spec
+
+
+def wait_usable(ifname, addrs, deadline=30):
+    """Wait until the restored addresses pass duplicate address detection."""
+    want = {a["local"] for a in addrs}
+    end = time.monotonic() + deadline
+    while True:
+        busy = []
+        info = ip(f"addr show dev {ifname}", json=True)[0]["addr_info"]
+        missing = want - {a["local"] for a in info}
+        if missing:
+            raise KsftFailEx(f"{', '.join(sorted(missing))} not on "
+                             f"{ifname}")
+        for a in info:
+            if a["local"] not in want:
+                continue
+            if a.get("dadfailed"):
+                raise KsftFailEx(f"{a['local']} on {ifname} failed "
+                                 f"duplicate address detection")
+            if a.get("tentative"):
+                busy.append(a["local"])
+        if not busy:
+            return
+        if time.monotonic() > end:
+            raise KsftFailEx(f"{', '.join(busy)} on {ifname} still "
+                             f"tentative after {deadline}s")
+        time.sleep(0.2)
+
+
+def restore_port(cfg, addrs, retry):
+    """Keep an address-only retry queued until all addresses are back."""
+    cmds = [f"ip addr replace {addr_spec(a)} dev {cfg.ifname}" +
+            (" nodad" if a.get("nodad") else "") for a in addrs]
+    try:
+        ip(f"link set dev {cfg.ifname} up")
+        for c in cmds:
+            cmd(c)
+        if retry is None:
+            return
+        retry.cancel()
+        now = {(a["local"], a["prefixlen"]) for a in
+               ip(f"addr show dev {cfg.ifname}", json=True)[0]["addr_info"]}
+        lost = [a for a in addrs if (a["local"], a["prefixlen"]) not in now]
+        if lost:
+            raise KsftFailEx(f"Addresses not back on {cfg.ifname}: "
+                             + ", ".join(addr_spec(a) for a in lost))
+        wait_carrier(cfg.ifname)
+        wait_usable(cfg.ifname, addrs)
+        for a in addrs:
+            peer = cfg.remote_addr_v["6" if a["family"] == "inet6" else "4"]
+            if peer:
+                wait_reachable(cfg.ifname, peer, src=a["local"])
+    except BaseException:
+        ksft_pr(f"NOTE: {cfg.ifname} may lack its test addresses; to put "
+                f"them back: " + "; ".join(cmds))
+        raise
+
+
+def require_connected_peers(cfg, addrs):
+    """Only the test addresses and their prefix routes move to the bond."""
+    nets = [ipaddress.ip_network(f"{a['local']}/{a['prefixlen']}",
+                                 strict=False) for a in addrs]
+    for peer in filter(None, cfg.remote_addr_v.values()):
+        family = "-6" if ":" in peer else "-4"
+        route = ip(f"{family} route get {peer}", json=True)[0]
+        if (route.get("dev") != cfg.ifname or "gateway" in route or
+                not any(ipaddress.ip_address(peer) in net for net in nets)):
+            raise KsftSkipEx(f"{peer} is not on-link through a prefix of "
+                             f"{cfg.ifname}'s global addresses, so it would "
+                             f"be unreachable through {BOND_IFNAME}")
+
+
+def require_no_esp_offload(ifname):
+    """xfrm_dev_down() flushes offloaded IPsec states and policies."""
+    feat = ethtool(f"-k {ifname}", json=True)[0]
+    if not feat.get("esp-hw-offload", {}).get("active"):
+        return
+    # ip xfrm has no JSON output.
+    offloaded = re.compile(r"crypto offload parameters: dev "
+                           rf"{re.escape(ifname)}(\s|$)", re.MULTILINE)
+    for kind in ("state", "policy"):
+        try:
+            out = ip(f"xfrm {kind}").stdout
+        except CmdExitFailure as e:
+            raise KsftSkipEx(f"Cannot list XFRM {kind} entries, which "
+                             f"taking {ifname} down could delete: {e}") from e
+        if offloaded.search(out):
+            raise KsftSkipEx(f"{ifname} has offloaded XFRM {kind} entries, "
+                             f"which taking it down would delete")
+
+
+def setup_bond(cfg):
+    """kTLS needs layer3+4 hashing; balance-xor needs no LACP partner."""
+    addrs = declared_addrs(cfg)
+    require_dedicated_port(cfg, addrs)
+    require_connected_peers(cfg, addrs)
+    # Carrier loss can flush nexthops on the peer's NIC and its uppers.
+    if ip("nexthop show", json=True, host=cfg.remote):
+        raise KsftSkipEx("The peer has nexthop objects, which it deletes "
+                         f"on losing carrier while {cfg.ifname} is down")
+    # Reuse the NIC's MAC so the peer's neighbour entries stay valid.
+    link = ip(f"link show dev {cfg.ifname}", json=True)[0]
+    mtu, mac = link["mtu"], link["address"]
+
+    ip(f"link add {BOND_IFNAME} address {mac} mtu {mtu} type bond "
+       "mode balance-xor xmit_hash_policy layer3+4 miimon 100")
+    # Release the NIC before restoring its addresses (defer runs in reverse).
+    retry = defer(restore_port, cfg, addrs, None)
+    defer(restore_port, cfg, addrs, retry)
+    defer(ip, f"link del {BOND_IFNAME}")
+
+    for a in addrs:
+        ip(f"addr del {a['local']}/{a['prefixlen']} dev {cfg.ifname}")
+    ip(f"link set dev {cfg.ifname} down")
+    ip(f"link set dev {cfg.ifname} master {BOND_IFNAME}")
+    ip(f"link set dev {BOND_IFNAME} up")
+    for a in addrs:
+        nodad = " nodad" if a["family"] == "inet6" else ""
+        ip(f"addr replace {addr_spec(a)} dev {BOND_IFNAME}{nodad}")
+    wait_bond_ready(cfg)
+
+
+def wait_bond_ready(cfg):
+    """The bond's carrier can lag the slave's by one miimon interval."""
+    end = time.monotonic() + BOND_READY_DEADLINE_S
+
+    def left():
+        return max(end - time.monotonic(), 0)
+
+    wait_carrier(cfg.ifname, deadline=left())
+    wait_carrier(BOND_IFNAME, deadline=left())
+
+    for peer in filter(None, cfg.remote_addr_v.values()):
+        wait_reachable(BOND_IFNAME, peer, deadline=left())
+
+
+@ksft_disruptive
+def test_tls_offload_bond(cfg):
+    """kTLS offload to the slave NIC through a bond, with no bounce."""
+    require_tls_setup(cfg)
+    cfg.require_ipver("4")
+    setup_bond(cfg)
+    run_tls_test(cfg)
+
+
+def bounce_idle(cfg, _port):
+    """Bounce the slave while the socket is idle, then resume the echo."""
+    ip(f"link set dev {cfg.ifname} down")
+    ip(f"link set dev {cfg.ifname} up")
+    wait_bond_ready(cfg)
+
+
+# Read icsk_retransmits from /proc/net/tcp to avoid requiring CONFIG_INET_DIAG.
+INFLIGHT_LINK_UP = """
+import os, signal, subprocess, sys, time
+proc_rem, base, ifname, wait_s, outage_s, carrier_s = sys.argv[1:]
+
+# Let kill_pending() signal the helper and its ip subprocess together.
+os.setsid()
+
+def on_term(*_):
+    # Let finally restore the link without a second SIGTERM interrupting it.
+    signal.signal(signal.SIGTERM, signal.SIG_IGN)
+    sys.exit("terminated")
+
+signal.signal(signal.SIGTERM, on_term)
+
+def client_retransmits():
+    with open("/proc/net/tcp") as f:
+        return [int(c[6], 16) for c in (l.split() for l in f.readlines()[1:])
+                if c[2] == proc_rem and c[3] == "01"]
+
+found = []
+try:
+    end = time.monotonic() + float(wait_s)
+    while time.monotonic() < end:
+        found = client_retransmits()
+        if len(found) == 1 and found[0] > int(base):
+            time.sleep(float(outage_s))
+            break
+        time.sleep(0.1)
+finally:
+    signal.signal(signal.SIGTERM, signal.SIG_IGN)
+    up = subprocess.run(["ip", "link", "set", "dev", ifname, "up"])
+signal.signal(signal.SIGTERM, signal.SIG_DFL)
+if up.returncode:
+    sys.exit(up.returncode)
+if len(found) != 1 or found[0] <= int(base):
+    sys.exit(f"no client retransmission timeout during the outage "
+             f"(client sockets' retransmits: {found}, was {base})")
+end = time.monotonic() + float(carrier_s)
+while True:
+    with open(f"/sys/class/net/{ifname}/carrier") as f:
+        try:
+            if f.read().strip() == "1":
+                break
+        except OSError:
+            pass
+    if time.monotonic() > end:
+        sys.exit(f"{ifname} without carrier {carrier_s}s after link up")
+    time.sleep(0.1)
+"""
+
+
+def client_proc_rem(cfg, port):
+    """The test client's remote address as /proc/net/tcp prints it."""
+    addr = struct.unpack("=I", socket.inet_aton(cfg.remote_addr_v["4"]))[0]
+    return f"{addr:08X}:{port:04X}"
+
+
+def client_retransmits(cfg, port):
+    """The test client's icsk_retransmits."""
+    rem = client_proc_rem(cfg, port)
+    with open("/proc/net/tcp", encoding="ascii") as f:
+        found = [int(c[6], 16)
+                 for c in (line.split() for line in f.readlines()[1:])
+                 if c[2] == rem and c[3] == "01"]
+    if len(found) != 1:
+        raise KsftFailEx(f"Expected one client socket to port {port}, "
+                         f"found {len(found)}")
+    return found[0]
+
+
+def require_rto_cap():
+    """Probe TCP_RTO_MAX_MS on the client before using the helper's -R."""
+    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
+        try:
+            s.setsockopt(socket.IPPROTO_TCP, TCP_RTO_MAX_MS,
+                         PAUSE_RTO_MAX_S * 1000)
+        except OSError as e:
+            raise KsftSkipEx(f"Capping the RTO (TCP_RTO_MAX_MS) is not "
+                             f"supported: {e}") from e
+
+
+def bounce_inflight(cfg, port):
+    """Restore the link in the background after a retransmission timeout."""
+    base = client_retransmits(cfg, port)
+    ip(f"link set dev {cfg.ifname} down")
+    return bkg([sys.executable, "-c", INFLIGHT_LINK_UP,
+                client_proc_rem(cfg, port), str(base), cfg.ifname,
+                str(INFLIGHT_SEND_WAIT_S), str(INFLIGHT_OUTAGE_S),
+                str(BOND_READY_DEADLINE_S)],
+               exit_wait=True)
+
+
+@ksft_variants([
+    KsftNamedVariant("idle", bounce_idle, False),
+    KsftNamedVariant("inflight", bounce_inflight, True),
+])
+@ksft_disruptive
+def test_tls_offload_bond_bounce(cfg, bounce, cap_rto):
+    """After link loss, fallback must encrypt only once across bond and slave."""
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("Bond bounce requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+    if cap_rto:
+        require_rto_cap()
+    setup_bond(cfg)
+    run_tls_test(cfg, pause=bounce, cap_rto=cap_rto)
+
+
 def main() -> None:
     """Set up the DUT/peer environment and run the offload test suites."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -312,8 +836,10 @@ def main() -> None:
         cfg.bin_remote = None
         cfg.tls_skip_reason = None
 
+        # Flap the NIC last, so a slow retrain cannot fail later cases.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
-                  test_tls_offload_record_type], args=(cfg, ))
+                  test_tls_offload_record_type, test_tls_offload_bond,
+                  test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
 
-- 
2.50.1

