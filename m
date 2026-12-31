Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754840;
	b=u5n8AAqdbh8C9VJva/As/DYf1cFTbK84RzQRqM0sYP+/NLlIa9wKJ9hrnsrWg472LZxv
	 o/D3lF2lFGwRBO+0pjJp6hny8OYwQawcRmZoOqD7Lsyve9oJ24NADVwidHfhHOgxgNZyT
	 1AVsekqpButFvAEK9MbMcUADj4gQ8zV9aitHySmSO21W0WXW3sJ5ixkPKC3MD4gpQBJu2
	 PgmfkejLYiOAnPLelq6zKvDCKPEkcOsRU4tp9y0HhkiPzvmpg4XdZuV4QbG/8yWp+mQxF
	 TMbaKclak80hfqaVWlJrPdBRgue2jLK7ku+hEEHEY/rfbh0ozRimkrPRGvHHvn8h7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BVujLKn6DB24veNOldUbnrj1kXeCfiu/B4DdQBhAgeY=;
	b=ZxsHE2ixJDcnWaazfKM9MX2IBDp+umg7GYN3CQa85MKqzf1bh84hkobYrLvK/hkfEiCJ
	 SjPMSriSUyFu0G/By9U0eW0W0z6kwVlIT9Q7gbqSdbi9S9inw6zkYNYZJdQFxb5kU9gmz
	 CAiwxqcLpDtwagOzyhqxg8LJ7vQaiijHc0UrpNy0QO5KpoFQer//ik4fjKbMHkTrxfrhx
	 ry7bv5h8KkgZcZSurNNAuIwTAltTo4dnKe4AvxhqrcO4lKnZzzlKon9TTvE6Rx+Tp7HkQ
	 79q6SVbgs+TDauAWm8QIuSgla6n38QRpYfgVHhpw9/mN50MKwg1ljhpLnJcfzkngxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fafH3rTg;
	arc=none smtp.remote-ip=209.85.214.231
Received: from mail-pl1-f231.google.com (mail-pl1-f231.google.com [209.85.214.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C12606A68B
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C12606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fafH3rTg
Received: by mail-pl1-f231.google.com with SMTP id d9443c01a7336-2f59f770a06so47769475ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754839; x=1799359639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVujLKn6DB24veNOldUbnrj1kXeCfiu/B4DdQBhAgeY=;
        b=fafH3rTgIRqtDWDB98n6YwqtHZoIll59krJY4iLfn7ROKC66BSJ8Hp2phm+P0thHJb
         AyfUgNASethLJenSVpeP3B9dsz/E8zK09fyVdRxvyJUZ5UFoe4NIaVEvEVXU8TE7LxGk
         m03Ho+2PFF/uWgHDaZnuyfYMd3GBGw1QInhl2MbbXxrgekh3Tq8O2UvSTMDvhehJ4Kv5
         irVRGQGdjpv6ed/TVrP7WMQ9nx0oMKp7vSws6SNh4qQqVnqY1Z/fvdyzOLLij1rhGrxn
         tRUFyoMB5rem0rS4Ppn7h4mAqYUkw3yQkkesWOkCSCUobd5ixmhakiuFx7Qj0r2zJsQS
         pKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754839; x=1799359639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BVujLKn6DB24veNOldUbnrj1kXeCfiu/B4DdQBhAgeY=;
        b=wx+PHRJ/pVJOe+9owYdqiy+EQUSUMrJ+9rPGZUnzJaFSCfdU2srEb0OGm9aRosyk6i
         GL0YVXLOZaVL9VxvEOfAzF0HjCDwqbFWEySBBVktI/pcG/XBVyEx4jGFtxlxQhlYtkNx
         OlI6Zv8AKPzsw7RfVDJyVSOViVhhZZYpd/FgV1KrS5loqOYicTZvkiWIDUdeXUYZwXhI
         JCpf7V7oNp+CdTtkh2XI2qi+paS5EKyzel22fCX3djIM+2xLNwMFvckf5cav8lWCU5Al
         wr/jlNjsWcxr8KIrSvcIsGtsiajGDtqFHloL+Ez3/KVEu2d08JD9OuAiiuW5jjio4ynR
         LgpQ==
X-Forwarded-Encrypted: i=1; AL+hErEJZDcRisUta3I2KiClS9EhUEIS1g1ArIGO7jcKtIqUX3M9UFnhfcUYLxavZYlfZ37KAhoy+PB+AttqDn/AfMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw0KgiqXRmAObcpFeCcwYi7V+OUbTSRsojBRQVAiDv2cSkaczs
	0kbHfYhSzCbFOcQF6ikLIIP5xf0gAWFsTToC73aH2axX3A6gZ+OFVqI9XysPq1ZvbgrTm0pwcfV
	V9yA2gvNvx9AnmY/0+EkOhiPkPHxl0oE6+B5C
X-Gm-Gg: AZFdTZczfLi6XMkPlj//lIKM1xSYTrF6Q+4VIWOHELuHxYqv27bbN5gs8GGhWNZOxzA
	OTpjtmDzXrXC6sFltRZCyvsMlGiboAses8EB6aewG6nSiU11p0bs2Pu4HW2BTtY2t6etfRrK2A6
	esjSLUs+qERDIn3M5qLYaTMrIcvfsiV/Q3zj03DVezLhokVgU0FG1xvF45bGkvHbrrbAK4skket
	MNqQLzv4SDglZtxeUsxHOLPAVp7Ps1SV81Ji0vpVym2ahrjPtxZ+ktnR1xDu/KoKKdGHZ4IIHWz
	p1Xx3KdNA4619Zt7ddHW/5LC6Dl+bRjPenyszz7KvpFMzpNi0Hw6O/R8wr4B0IaeWHTMCxEDrhv
	+WeRuiVTbsvXBmfStAQRy2dY5ABSdFvvMaI6efnna/1LBwg==
X-Received: by 2002:a17:903:1b6d:b0:2ef:d46a:aa2b with SMTP id d9443c01a7336-2f772140fcdmr215642465ad.38.1798754839172;
        Thu, 31 Dec 2026 14:07:19 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f7a4fad540sm7382305ad.8.2026.12.31.14.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:19 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 554B140576;
	Thu, 31 Dec 2026 15:07:18 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 52F1EDC08EA; Thu, 31 Dec 2026 15:07:18 -0700 (MST)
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
Subject: [PATCH net v6 06/10] selftests: net: test TLS offload across bond link flaps
Date: Thu, 31 Dec 2026 15:03:43 -0700
Message-ID: <20261231220634.2990932-7-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

Verify TLS offload on a single-slave balance-xor bond. Drop the slave
link halfway through an echo and restore it before the client resumes
or after a retransmission timeout. Skip the latter without TCP_RTO_MAX_MS.

Without the fallback fix, the idle case corrupts the echo and the peer
reports EBADMSG with data in flight.

Use a dedicated port, move its test addresses to the bond and verify
peer reachability after restoring them.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/README.rst  |   9 +
 tools/testing/selftests/drivers/net/hw/config |   1 +
 .../selftests/drivers/net/hw/tls_hw_offload.c |  85 ++-
 .../drivers/net/hw/tls_hw_offload.py          | 542 +++++++++++++++++-
 4 files changed, 628 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/README.rst b/tools/testing/selftests/drivers/net/README.rst
index f651163c16c8..9d553a12b9f7 100644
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
index f16d22215f09..2b81fb42bb88 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -1,3 +1,4 @@
+CONFIG_BONDING=y
 CONFIG_BPF_SYSCALL=y
 CONFIG_FAIL_FUNCTION=y
 CONFIG_FAULT_INJECTION=y
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
index 5b3887f32b68..262e7200b8d2 100644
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
@@ -82,13 +84,25 @@ static int random_size_max;
  */
 static int verbose;
 
+static int pause_mid;
+static int cap_rto;
+
 /* Upper bound on a helper's lifetime, enforced by SIGALRM. The harness
  * waits for both helpers with the default 20s cmd()/bkg() timeout and
  * cannot signal the one on the remote, so each must exit on its own first.
  * A normal run takes a few seconds; the socket timeouts catch most stalls
- * sooner and with a better error.
+ * sooner and with a better error. -T scales this bound with the socket
+ * timeouts for tests that pause the echo.
  */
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
@@ -152,12 +166,29 @@ static void configure_echo_socket(int fd, int payload)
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
@@ -298,6 +329,8 @@ static int client_connect_tls(void)
 	set_io_timeouts(csk);
 	configure_echo_socket(csk, random_size_max > 0 ?
 				    random_size_max : send_size);
+	if (cap_rto && set_pause_rto(csk) < 0)
+		goto err;
 
 	return csk;
 err:
@@ -388,6 +421,13 @@ static int do_client(void)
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
@@ -751,6 +791,12 @@ static void print_usage(const char *prog)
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
@@ -779,7 +825,6 @@ int main(int argc, char *argv[])
 	 * is not lost in the stdio buffer.
 	 */
 	setvbuf(stdout, NULL, _IOLBF, 0);
-	alarm(HELPER_TIMEOUT_S);
 
 	if (argc < 2 ||
 	    (strcmp(argv[1], "server") && strcmp(argv[1], "client"))) {
@@ -789,7 +834,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:V46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:PRV46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -797,6 +842,18 @@ int main(int argc, char *argv[])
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
@@ -865,6 +922,16 @@ int main(int argc, char *argv[])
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
@@ -879,6 +946,14 @@ int main(int argc, char *argv[])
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
@@ -886,6 +961,8 @@ int main(int argc, char *argv[])
 		}
 	}
 
+	alarm(helper_timeout_s);
+
 	printf("TLS Version: %s\n", version_name(tls_version));
 	printf("Cipher: %s\n", cipher_name(cipher_type));
 	printf("Address family: %s\n",
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 1197f17caa13..30f1425581a2 100755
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
+# Allow one more RTO after link recovery.
+PAUSE_IO_TIMEOUT_S = (INFLIGHT_SEND_WAIT_S + INFLIGHT_OUTAGE_S +
+                      BOND_READY_DEADLINE_S + PAUSE_RTO_MAX_S + 15)
+
 # `ethtool -S` counters on the DUT NIC, from the minimum set every TLS
 # offload driver should report (Documentation/networking/tls-offload.rst,
 # "Statistics"). Drivers expose varying subsets: mlx5 has all four, nfp
@@ -201,7 +230,7 @@ def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
 
 def run_tls_test(cfg, cipher="128", tls_version="1.2",
                  buffer_size=None, random_max=None, ipver="4",
-                 record_type=None):
+                 record_type=None, pause=None, cap_rto=False):
     """Run the TLS offload test.
 
     The DUT runs the TLS client and the remote runs the echo server.
@@ -211,6 +240,10 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
            Variants requesting '6' skip cleanly when the environment lacks IPv6
            connectivity (require_ipver()).
 
+    pause: if set, pause(cfg, port) runs halfway through the echo and may
+           return a background task to reap. Call require_rto_cap()
+           before requesting cap_rto.
+
     The DUT (local) is the kernel under test; the remote is just a traffic
     source/sink and may run any kernel without HW offload. Both sides run
     kTLS because TLS is pairwise, but verify_tls_counters() requires HW
@@ -231,8 +264,13 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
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
@@ -247,11 +285,16 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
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
@@ -259,14 +302,34 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
     #
     # Both helpers exit on their own within HELPER_TIMEOUT_S (see
     # tls_hw_offload.c), so nothing outlives the variant even on failure.
-    with bkg(server_cmd, host=cfg.remote, exit_wait=True):
+    with bkg(server_cmd, host=cfg.remote, exit_wait=True, **budget):
         wait_port_listen(port, host=cfg.remote)
-        cmd(client_cmd)
+        if pause:
+            pending = None
+            try:
+                with bkg(client_cmd, ksft_wait=30, exit_wait=True,
+                         **budget):
+                    # Snapshot counters before pause() can disable offload.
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
@@ -308,6 +371,473 @@ def test_tls_offload_record_type(cfg, record_type):
     run_tls_test(cfg, record_type=record_type)
 
 
+PENDING_KILL_WAIT_S = 5
+
+
+def kill_pending(pending):
+    """Return whether the helper's process group is gone.
+
+    Signal the group before reaping its leader to avoid PGID reuse.
+    """
+    pgid = pending.proc.pid
+    if pending.proc.returncode is None:
+        try:
+            os.killpg(pgid, signal.SIGKILL)
+        except ProcessLookupError:
+            # The helper may not have called setsid() yet.
+            pass
+        pending.proc.kill()
+        try:
+            pending.proc.wait(timeout=PENDING_KILL_WAIT_S)
+        except subprocess.TimeoutExpired:
+            return False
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
+    """Stop the link-up helper from racing port restoration."""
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
+    """Check the route separately when ping -I binds to a source address."""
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
+# Attributes restore_port() can reproduce.
+SIMPLE_ADDR_KEYS = {"family", "local", "prefixlen", "broadcast", "scope",
+                    "label", "valid_life_time", "preferred_life_time",
+                    "nodad"}
+
+
+def declared_addrs(cfg):
+    """Skip ports with global addresses we can't restore."""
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
+    """Require addrconf to restore link-local addresses on link-up."""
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
+def require_no_uppers(ifname):
+    link = ip(f"link show dev {ifname}", json=True)[0]
+    if "master" in link:
+        raise KsftSkipEx(f"{ifname} is already enslaved to "
+                         f"{link['master']}")
+    uppers = sorted(entry.name[len("upper_"):]
+                    for entry in os.scandir(f"/sys/class/net/{ifname}")
+                    if entry.name.startswith("upper_"))
+    if uppers:
+        raise KsftSkipEx(f"{ifname} has upper devices ({', '.join(uppers)})")
+
+
+def require_dedicated_port(cfg, addrs):
+    """Check that we can restore the port and verify peer reachability."""
+    cfg.require_cmd("ping")
+    ifname = cfg.ifname
+    require_no_uppers(ifname)
+    locals_ = {a["local"] for a in addrs}
+    for family in ("-4", "-6"):
+        # Filtering by device can hide multipath routes.
+        for r in ip(f"{family} route show table all", json=True):
+            devs = {r.get("dev")} | {h.get("dev")
+                                     for h in r.get("nexthops", [])}
+            # Gateway routes can also carry proto kernel.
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
+    if ip(f"nexthop show dev {cfg.remote_ifname}", json=True, host=cfg.remote):
+        raise KsftSkipEx(f"Peer interface {cfg.remote_ifname} could lose "
+                         f"nexthop objects when {ifname} goes down")
+    require_no_esp_offload(ifname)
+    require_generated_link_local(ifname)
+
+
+def addr_spec(a):
+    """Format an address for reuse on either device."""
+    spec = f"{a['local']}/{a['prefixlen']}"
+    if "broadcast" in a:
+        spec += f" broadcast {a['broadcast']}"
+    return spec
+
+
+def wait_usable(ifname, addrs, deadline=30):
+    """Wait for duplicate address detection on restored addresses."""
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
+    """Keep the deferred retry until all addresses are back."""
+    cmds = [f"ip addr replace {addr_spec(a)} dev {cfg.ifname}" +
+            (" nodad" if a.get("nodad") else "") for a in addrs]
+    try:
+        ip(f"link set dev {cfg.ifname} up")
+        for c in cmds:
+            cmd(c)
+        if retry is None:
+            return
+        now = {(a["local"], a["prefixlen"]) for a in
+               ip(f"addr show dev {cfg.ifname}", json=True)[0]["addr_info"]}
+        lost = [a for a in addrs if (a["local"], a["prefixlen"]) not in now]
+        if lost:
+            raise KsftFailEx(f"Addresses not back on {cfg.ifname}: "
+                             + ", ".join(addr_spec(a) for a in lost))
+        retry.cancel()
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
+    """Only prefix routes move with the test addresses."""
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
+    # Reuse the MAC to keep the peer's neighbour entries valid.
+    link = ip(f"link show dev {cfg.ifname}", json=True)[0]
+    mtu, mac = link["mtu"], link["address"]
+
+    ip(f"link add {BOND_IFNAME} address {mac} mtu {mtu} type bond "
+       "mode balance-xor xmit_hash_policy layer3+4 miimon 100")
+    # LIFO: release the NIC before restoring its addresses.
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
+    """Allow for the bond's miimon delay after slave link-up."""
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
+    """Check bond offload without a link flap."""
+    require_tls_setup(cfg)
+    cfg.require_ipver("4")
+    setup_bond(cfg)
+    run_tls_test(cfg)
+
+
+def bounce_idle(cfg, _port):
+    """Restore the slave before the client resumes."""
+    ip(f"link set dev {cfg.ifname} down")
+    ip(f"link set dev {cfg.ifname} up")
+    wait_bond_ready(cfg)
+
+
+# /proc/net/tcp doesn't require CONFIG_INET_DIAG.
+INFLIGHT_LINK_UP = """
+import os, signal, subprocess, sys, time
+proc_rem, base, ifname, wait_s, outage_s, carrier_s = sys.argv[1:]
+
+# A SIGTERM handler could interrupt link restoration even inside finally.
+signal.pthread_sigmask(signal.SIG_BLOCK, {signal.SIGTERM})
+
+# Let kill_pending() signal ip and its parent together.
+os.setsid()
+
+def pause(seconds):
+    return signal.sigtimedwait({signal.SIGTERM}, seconds) is not None
+
+def client_retransmits():
+    with open("/proc/net/tcp") as f:
+        return [int(c[6], 16) for c in (l.split() for l in f.readlines()[1:])
+                if c[2] == proc_rem and c[3] == "01"]
+
+found = []
+terminated = False
+try:
+    end = time.monotonic() + float(wait_s)
+    while time.monotonic() < end:
+        found = client_retransmits()
+        if len(found) == 1 and found[0] > int(base):
+            terminated = pause(float(outage_s))
+            break
+        if pause(0.1):
+            terminated = True
+            break
+finally:
+    up = subprocess.run(["ip", "link", "set", "dev", ifname, "up"])
+if terminated:
+    sys.exit("terminated")
+signal.pthread_sigmask(signal.SIG_UNBLOCK, {signal.SIGTERM})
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
+    """Format the peer address as in /proc/net/tcp."""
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
+    """Skip -R if the kernel lacks TCP_RTO_MAX_MS."""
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
+    """Keep the link down through the first retransmission timeout."""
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
+    """The bond and slave must encrypt each skb only once."""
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
     with NetDrvEpEnv(__file__) as cfg:
@@ -315,8 +845,10 @@ def main() -> None:
         cfg.bin_remote = None
         cfg.tls_skip_reason = None
 
+        # Run link flaps last to allow for slow retraining.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
-                  test_tls_offload_record_type], args=(cfg, ))
+                  test_tls_offload_record_type, test_tls_offload_bond,
+                  test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
 
-- 
2.50.1

