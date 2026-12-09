Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785403;
	b=yArwohvhj6uQ9viMzFojsRLN4DBAGofYlrcjDLwqi0SztIBOrTHWpp0QbRMLn43k+HOB
	 cNa2szVrwxWvAa02aKv35V9X2LsIp2DV5ZOsnQBVp+ZWOlXvDZLfejCZR0ia5YjNe0Hth
	 UjW8k+qJ7nrl9KoGFLB69b7SQzAg/7vtyjnJxDX2mb9l6CPOLfViV6fhdkCt6zYVpeK1M
	 LEiO39S5gJ4eYC1icY7Z5jHjCgSBycXJee46miJhj4rdUPffkh/6awno/SdA4SHxjiVJ+
	 /JE9IEPxDKYlmW9uvexRpnvnFFxAJNladxOA+oIpN6O1fXKYGMKcQMMYV7rcvvzxoXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1VGm0bmXSxzXdXZADSx8lcLLBcRgIbggYACSe0YHO88=;
	b=qDNztruUMKio9kHv7p0LdvUbp4C1V5LncxTIjqXn9OFAzeCQe/wc0DloXNyN1ERIQfYR
	 lGeSUU3/sgOof1tUe7+T0XpE0FateGx20bOnO+NOimtIOTnK0uS3j98rotb65tqXqv8Ln
	 D7zAY2nDsBFB4lsLrGOdPQqsj+MZtPmY9AF6jIAKIMyObPMm5eMHWjfQF+J1/5S93iog2
	 vbw1xd933lZCymF2NZWDqROxAmGFWK7+gn9py16DsnMY/+pFyulTT3miAlp4iJxeKPMX3
	 2GVtfJcKa3j/lASfX+yQspFZGKROruv7Y8oXQ8vtMnVS2RvAjhQrdXYyKah2C51FkOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=cnqIy5pw;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC69E606A6B3
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC69E606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=cnqIy5pw
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f0464dd6b6so3093275ad.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785402; x=1797390202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1VGm0bmXSxzXdXZADSx8lcLLBcRgIbggYACSe0YHO88=;
        b=cnqIy5pwUIVkAEGzerf7xJQCUCXEZhzVdnMNUaQOTuub+9uXjzMZKf1PXyMOOQY6Vz
         TqzcUE3m8dt0e9QsUoDwat3rqlDljkHYUZldlNcVKvHD0M7fxM2KdjiBfvhkJNlZ1cy5
         eYwdSuhpT9HdKx66IDa6mspevowydnk2wsQ5rXGGIx+zMG78tKhY4P6qxNtFjGnzXj2g
         s9YAOTh7WIRfzPaT19ZfJ56+1anLr0n8QXDbhHjdxx3gUTDmkudHcIAN8oj9Gpw303jH
         mTdagiHSHiSJKfFlnAT/GuSs+O6MEX7+GgR0HDQcHMaE62mLtyP16XCZsMbBKRB9b6Gs
         RNFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785402; x=1797390202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1VGm0bmXSxzXdXZADSx8lcLLBcRgIbggYACSe0YHO88=;
        b=z1HrjrSsCDkOm52GQh//n8bVn1tSMlnZs7XCA0n3dy2aQsYX0hg0v261cDFAFLMqOE
         xOOQKxfkPRv/Ole9pEgFtZjeBRU+2vHuPtdgN7xzvkTjdsPgdBuZGK+Fg1nVeWbQCcr1
         fqqLeqiOAIwEb44F4pBzHfP47dcMvtjHXV9Tu4Kiz0nD4tUm0sVjAULI0jLb/iflST3s
         SngMRPdBI0R2k4Baquuw8hEjJuwyNVKefFH/41wRoS0my9UJFAAfbj8uR1OuoJhRKcxx
         w3Vq8V3tLWk2oWN23R2SsrhuyY066c5FixkLQ2vfEPCX3RBxlhDghzxajljux1m2YcWS
         EbfA==
X-Forwarded-Encrypted: i=1; AL+hErGwIrWHDuQ0Haa7oqCK/qnyJJV/fLcbhhpQqdKK9CVC7RiHm60+Dx+jr+xEM23b30fXXG8l8MZ+1JEW2fYcT4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPHsfZCn3m7xhvMWwUtMzZY/UpO9rh+5udlq1n1vnYgvIRi59v
	mtb68JWHNBjLUgtYzbZmbT4MjvN/fO+HnqnLqnVEh9IZu/RmRQ0UdaHenVw2zoHanmS8faI3ioL
	5CZXsMnFb0S/Uw5E6aFQnrj7l4Eix+z8DOZmF
X-Gm-Gg: AZFdTZdJqqVG6g9wvyRMRUO66/Ft2rSVDaqXbgL3ENskWnSOaNMgBCw5ejXci+w7az4
	uxsLVin7oTuGNQQimizJgZYD+OAZrUxAFfAAGbBEnAYhoBp1wJwso53aO33YP6uDlpI3g3g9Yo0
	57uNIzNM7rzYGxbhYilK3VCyoMmkMuz7nNnpsU+olVsqzzEU9CkAmYcZnoKUuElvUbIgDpyBSVb
	GZaaI5hip1diPiHh2sZK4fv5a8zp3/l7jvMMhyT6mJy4NHOCObOQ9Rzt03A3KKNVIGlucIn7bck
	QfVt0xxsP8cx32d+tswvgHfk8ARfSlMlAnOoMK3gl6J3SC84hvtEobMnTD28lLFEHQCgOZJxqit
	q/PvJIZsXZq+1MzNEHFUKQR1DlESlpc3fmzU=
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr1824741a91.53.1796785401994;
        Tue, 08 Dec 2026 19:03:21 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87319a00bsm262011a91.3.2026.12.08.19.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:21 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 1DE7B40117;
	Tue,  8 Dec 2026 20:03:21 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 1726FDCE148; Tue,  8 Dec 2026 20:03:21 -0700 (MST)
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
Subject: [PATCH net v4 6/7] selftests: net: add TLS offload over bond tests
Date: Tue,  8 Dec 2026 20:01:16 -0700
Message-ID: <20261209030310.1207320-7-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

Run the kTLS echo test over a single-slave balance-xor bond with
layer3+4 hashing. First verify that the slave offloads TLS. Then take
the slave down midway through an echo to exercise TX software fallback.

Cover two cases: bring the slave back before the client resumes, or
resume the client with the slave down and wait for a retransmission
timeout before bringing it back.

Extend the helper: -P pauses the client halfway until the test
releases it, -T sets the I/O timeout, and -R caps the paused client's
RTO, so that the in-flight case sees a retransmission soon after
carrier returns. -R needs TCP_RTO_MAX_MS (v6.15): skip the in-flight
case without it.

The cases move LOCAL_V4 and LOCAL_V6 from NETIF to the bond, so they
need NETIF to be a port dedicated to testing: document that in the
README. Skip when NETIF visibly is not one: it has other or
non-permanent global addresses, a route using it other than the
connected routes the kernel adds, upper devices, or state that taking it
down would delete. On cleanup, put the two addresses back on NETIF and
check that the peer answers through it.

Without "tls: device: keep tls_sw_fallback() from encrypting its own
output", the fallback encrypts the same data at both the bond and the
slave. The in-flight case then makes the peer fail decryption with
EBADMSG, and the idle case returns an echo that differs from what the
client sent.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/README.rst  |  23 +
 tools/testing/selftests/drivers/net/hw/config |   1 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 105 ++-
 .../drivers/net/hw/tls_hw_offload.py          | 659 +++++++++++++++++-
 4 files changed, 774 insertions(+), 14 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/README.rst b/tools/testing/selftests/drivers/net/README.rst
index 3fe49bce4f3a..eb1921a77d3e 100644
--- a/tools/testing/selftests/drivers/net/README.rst
+++ b/tools/testing/selftests/drivers/net/README.rst
@@ -79,6 +79,29 @@ expect the addresses to work immediately afterwards. IPv6 needs help::
 Without those the address is flushed when the link goes down, or spends
 a second unusable while waiting for DAD to finish.
 
+Dedicated NETIF
+~~~~~~~~~~~~~~~
+
+Some tests, such as the bond cases of ``hw/tls_hw_offload.py``, move
+``LOCAL_V4`` and ``LOCAL_V6`` off ``NETIF`` and put them back afterwards.
+They need ``NETIF`` to be a port dedicated to testing:
+
+- its only global addresses are ``LOCAL_V4`` and ``LOCAL_V6``, added
+  plainly (prefix length and, for IPv4, broadcast only) and permanent;
+- no route uses it other than those the kernel adds for its addresses;
+- the remote endpoint is directly connected, on the prefix of those
+  addresses;
+- its only other IPv6 address is the link-local the kernel generates in
+  its current ``addr_gen_mode``;
+- no device is stacked on it, in this or any other network namespace.
+
+Afterwards only ``LOCAL_V4`` and ``LOCAL_V6`` are put back, as they
+were, and the remote endpoint is checked to be reachable from each of
+them through ``NETIF`` again. The tests skip when they can see the port
+does not meet these requirements, but they can only look in their own
+network namespace: devices stacked on ``NETIF`` in another one go
+unnoticed.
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
index 5b3887f32b68..9e72364c11c8 100644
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
@@ -82,13 +84,37 @@ static int random_size_max;
  */
 static int verbose;
 
-/* Upper bound on a helper's lifetime, enforced by SIGALRM. The harness
- * waits for both helpers with the default 20s cmd()/bkg() timeout and
- * cannot signal the one on the remote, so each must exit on its own first.
- * A normal run takes a few seconds; the socket timeouts catch most stalls
- * sooner and with a better error.
+/* -P: pause the client halfway until the harness releases it. */
+static int pause_mid;
+
+/* -R: with -P, cap the client's RTO (set_pause_rto()). */
+static int cap_rto;
+
+/* Upper bound on a helper's lifetime, enforced by SIGALRM. On a timeout
+ * the harness can only kill the ssh client of the remote helper, not the
+ * helper itself, so each must exit on its own first. A normal run takes a
+ * few seconds; the socket timeouts catch most stalls sooner and with a
+ * better error. -T sets the I/O timeout and derives the lifetime from it,
+ * 2 * <sec> + 15, which keeps the lifetime above the I/O timeout.
  */
 #define HELPER_TIMEOUT_S	15
+#define IO_TIMEOUT_S		8
+static int io_timeout_s = IO_TIMEOUT_S;
+static int helper_timeout_s = HELPER_TIMEOUT_S;
+
+/* -R: cap the client's retransmission backoff, so that once a link
+ * that went down with data in flight during the pause carries again, a
+ * retransmission follows within this, not up to a doubled RTO later.
+ * Uncapped, the backoff grows past any I/O timeout the harness can
+ * afford. TCP_USER_TIMEOUT, set to the lifetime, leaves a stall to the
+ * I/O timeout: with the cap, the tcp_retries2 model alone would time it
+ * out sooner. TCP_RTO_MAX_MS needs v6.15: the define only lets this
+ * build against older headers, and the harness probes for it.
+ */
+#define PAUSE_RTO_MAX_MS	5000
+#ifndef TCP_RTO_MAX_MS
+#define TCP_RTO_MAX_MS		44
+#endif
 
 static const char *cipher_name(int cipher)
 {
@@ -152,12 +178,28 @@ static void configure_echo_socket(int fd, int payload)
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
@@ -298,6 +340,8 @@ static int client_connect_tls(void)
 	set_io_timeouts(csk);
 	configure_echo_socket(csk, random_size_max > 0 ?
 				    random_size_max : send_size);
+	if (cap_rto && set_pause_rto(csk) < 0)
+		goto err;
 
 	return csk;
 err:
@@ -388,6 +432,13 @@ static int do_client(void)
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
@@ -751,6 +802,12 @@ static void print_usage(const char *prog)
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
@@ -779,7 +836,6 @@ int main(int argc, char *argv[])
 	 * is not lost in the stdio buffer.
 	 */
 	setvbuf(stdout, NULL, _IOLBF, 0);
-	alarm(HELPER_TIMEOUT_S);
 
 	if (argc < 2 ||
 	    (strcmp(argv[1], "server") && strcmp(argv[1], "client"))) {
@@ -789,7 +845,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:V46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:PRV46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -797,6 +853,18 @@ int main(int argc, char *argv[])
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
@@ -865,6 +933,16 @@ int main(int argc, char *argv[])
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
@@ -879,6 +957,14 @@ int main(int argc, char *argv[])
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
@@ -886,6 +972,9 @@ int main(int argc, char *argv[])
 		}
 	}
 
+	/* After option parsing, so -T applies */
+	alarm(helper_timeout_s);
+
 	printf("TLS Version: %s\n", version_name(tls_version));
 	printf("Cipher: %s\n", cipher_name(cipher_type));
 	printf("Address family: %s\n",
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index e720ce654761..54ba0868e90c 100755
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
@@ -19,9 +34,31 @@ from lib.py import (
     ksft_run,
     ksft_variants,
     rand_port,
+    wait_file,
     wait_port_listen,
 )
 
+BOND_IFNAME = "tlsbond0"
+
+# Budget for a bounced NIC to carry traffic again: wait_bond_ready() and
+# bounce_inflight()'s carrier wait.
+BOND_READY_DEADLINE_S = 30
+# bounce_inflight(): outage once the client has sent, and wait for that.
+INFLIGHT_OUTAGE_S = 2
+INFLIGHT_SEND_WAIT_S = 10
+# The helper's PAUSE_RTO_MAX_MS: with -R, the client retransmits at least
+# this often.
+PAUSE_RTO_MAX_S = 5
+# From include/uapi/linux/tcp.h: Python has no name for it.
+TCP_RTO_MAX_MS = 44
+# -T for -P cases. The server waits in recv() through the whole pause,
+# so this must outlast the longest one, bounce_inflight()'s: up to the
+# first retransmission timeout, the outage, carrier, then the next
+# retransmission. bounce_idle()'s, up to BOND_READY_DEADLINE_S, is
+# shorter. The rest covers the commands and wait_hw_stats_settle().
+PAUSE_IO_TIMEOUT_S = (INFLIGHT_SEND_WAIT_S + INFLIGHT_OUTAGE_S +
+                      BOND_READY_DEADLINE_S + PAUSE_RTO_MAX_S + 15)
+
 # `ethtool -S` counters on the DUT NIC, from the minimum set every TLS
 # offload driver should report (Documentation/networking/tls-offload.rst,
 # "Statistics"). Drivers expose varying subsets: mlx5 has all four, nfp
@@ -198,7 +235,7 @@ def verify_tls_counters(stats_before, stats_after, is_dut, hw_directions=()):
 
 def run_tls_test(cfg, cipher="128", tls_version="1.2",
                  buffer_size=None, random_max=None, ipver="4",
-                 record_type=None):
+                 record_type=None, pause=None, cap_rto=False):
     """Run the TLS offload test.
 
     The DUT runs the TLS client and the remote runs the echo server.
@@ -213,6 +250,13 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
     kTLS because TLS is pairwise, but verify_tls_counters() requires HW
     offload only in enabled DUT directions. The peer and the DUT's other
     direction may use SW kTLS.
+
+    pause: if set, the client stops halfway, pause(cfg, port) runs, and
+           the client resumes once it returns. pause() may return a bkg()
+           handle for work that outlives it, reaped after the echo.
+    cap_rto: with pause, cap the client's RTO (helper's -R), for a pause
+             that takes the link down with data in flight. Callers check
+             support with require_rto_cap() first.
     """
     require_tls_setup(cfg)
 
@@ -228,8 +272,13 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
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
@@ -244,26 +293,54 @@ def run_tls_test(cfg, cipher="128", tls_version="1.2",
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
     #
-    # Both helpers exit on their own within HELPER_TIMEOUT_S (see
+    # Both helpers exit on their own within their SIGALRM lifetime (see
     # tls_hw_offload.c), so nothing outlives the variant even on failure.
-    with bkg(server_cmd, host=cfg.remote, exit_wait=True):
+    with bkg(server_cmd, host=cfg.remote, exit_wait=True, **budget):
         wait_port_listen(port, host=cfg.remote)
-        cmd(client_cmd)
+        if pause:
+            # bkg() returns once the client pauses; leaving resumes it.
+            # exit_wait: if the pause fails, stop the client rather
+            # than resume it into a link that may still be down.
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
+                    except Exception as e:  # pylint: disable=broad-except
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
@@ -305,6 +382,574 @@ def test_tls_offload_record_type(cfg, record_type):
     run_tls_test(cfg, record_type=record_type)
 
 
+# How long kill_pending() waits for what it killed to be gone.
+PENDING_KILL_WAIT_S = 5
+
+
+def kill_pending(pending):
+    """SIGKILL and reap the bkg() handle pause() returned, with the
+    process group it leads, and wait until all of the group is gone.
+
+    SIGKILL only while the handle is unreaped: until then its PID holds
+    the group's ID, so it cannot stand for another group. Once reaped,
+    the ID stays the group's only while some of it lives, so just wait:
+    what it ran synchronously, such as INFLIGHT_LINK_UP's ip command,
+    can outlive it if it was killed. Return whether all of it is gone.
+    """
+    pgid = pending.proc.pid
+    if pending.proc.returncode is None:
+        try:
+            os.killpg(pgid, signal.SIGKILL)
+        except ProcessLookupError:
+            # Not leading its group yet, so it has started nothing.
+            pass
+        pending.proc.kill()
+        pending.proc.wait()
+        pending.proc.stdout.close()
+        pending.proc.stderr.close()
+    # What it started is init's to reap now: wait for that.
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
+    """Reap the bkg() handle pause() returned, killing it if it hangs.
+
+    It is not a context manager, so nothing else would stop it from
+    changing the link later. Nor what it runs, such as INFLIGHT_LINK_UP's
+    ip command: it leads a process group of its own for that, which
+    Ctrl-C and the runner's SIGTERM do not reach. So on a timeout, and on
+    anything else that interrupts the wait, kill_pending() it before
+    going on.
+    """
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
+    """Wait for carrier, which can take a NIC well over wait_file()'s
+    default 5s after a flap.
+    """
+    wait_file(f"/sys/class/net/{ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=deadline)
+
+
+def wait_reachable(ifname, peer, deadline=30, src=None):
+    """Wait until the peer answers through ifname.
+
+    The peer can lag carrier after a flap; fail here rather than with an
+    opaque connect() error in the helper.
+
+    With src, ping from that address instead: ping binds either to an
+    address or to a device, not both, and a ping bound only to the device
+    can succeed from another address, such as a link-local one. So first
+    check that src is on ifname, and that the route to the peer from it
+    leaves through ifname. "ip route get ... from" only selects the
+    route by src, it does not check that src is ifname's.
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
+# INFINITY_LIFE_TIME from include/net/addrconf.h: an address that does
+# not expire.
+INFINITY_LIFE_TIME = 0xFFFFFFFF
+
+# Address attributes that a plain "ip addr add" gives, and restore_port()
+# puts back. Anything else, such as a peer, a label, a metric or a flag
+# like noprefixroute, it would lose.
+SIMPLE_ADDR_KEYS = {"family", "local", "prefixlen", "broadcast", "scope",
+                    "label", "valid_life_time", "preferred_life_time",
+                    "nodad"}
+
+
+def declared_addrs(cfg):
+    """The address records of LOCAL_V4 and LOCAL_V6 on NETIF.
+
+    Skip unless they are NETIF's only global addresses, and plain and
+    permanent, so that restore_port() can put them back as they were.
+    """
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
+    """The link-local address addrconf derives from mac (addr_gen_mode 0)."""
+    b = bytes.fromhex(mac.replace(":", ""))
+    iid = bytes([b[0] ^ 2]) + b[1:3] + b"\xff\xfe" + b[3:6]
+    return ipaddress.IPv6Address(b"\xfe\x80" + bytes(6) + iid)
+
+
+def require_generated_link_local(ifname):
+    """Skip if ifname has an IPv6 address that is neither global nor the
+    link-local addrconf generates: taking ifname down removes it, and
+    only LOCAL_V6 goes back. addrconf generates it again, the same, from
+    the current addr_gen_mode (addrconf_addr_gen()): EUI-64 in mode 0;
+    in modes 2 and 3 one marked stable-privacy, from the interface's
+    secret, which outlives the link going down. Mode 1 generates none.
+    """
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
+    """Skip unless NETIF is a dedicated test port, as the README's
+    "Dedicated NETIF" describes, as far as can be seen from here.
+
+    restore_port() puts back only LOCAL_V4 and LOCAL_V6. So skip if
+    anything else would be lost: a route using NETIF other than the
+    connected routes the kernel adds for its addresses, which re-adding
+    them brings back, such as a default route on a single-interface
+    system, even one marked proto kernel; a route through another
+    device preferring one of them as source, which deleting it removes;
+    devices stacked on NETIF, which taking it down closes; its permanent
+    and proxy neighbour entries and nexthop objects, which that flushes
+    (nh_netdev_event()); or its offloaded IPsec state.
+    """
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
+        # Unfiltered: "dev" filtering can leave out multipath routes.
+        for r in ip(f"{family} route show table all", json=True):
+            devs = {r.get("dev")} | {h.get("dev")
+                                     for h in r.get("nexthops", [])}
+            # The kernel adds no default or gatewayed route for an
+            # address, whatever proto a route claims.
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
+    """Wait until duplicate address detection is done on addrs, and fail
+    if it found a duplicate or an address is missing. The kernel does not
+    use a tentative or dadfailed address as source.
+    """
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
+def restore_port(cfg, addrs):
+    """Put LOCAL_V4 and LOCAL_V6 back on NETIF, once the bond has released
+    it, and check what the README promises: the addresses are there and
+    usable, and the peer answers each of them through NETIF. Nothing else
+    is restored.
+
+    Each goes back with nodad only if it had it. On failure, say how to
+    put the addresses back by hand.
+    """
+    cmds = [f"ip addr replace {addr_spec(a)} dev {cfg.ifname}" +
+            (" nodad" if a.get("nodad") else "") for a in addrs]
+    try:
+        ip(f"link set dev {cfg.ifname} up")
+        for c in cmds:
+            cmd(c)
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
+    """Skip unless every peer is on-link through a prefix of addrs.
+
+    Only the addresses move to the bond, bringing their prefix routes
+    with them: a peer reached through a gateway, or through any route
+    other than those, would be unreachable through the bond.
+    """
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
+
+def require_no_esp_offload(ifname):
+    """Skip if taking ifname down would delete IPsec state of others.
+
+    With esp-hw-offload on, xfrm_dev_down() flushes the XFRM states and
+    policies offloaded to the NIC, and nothing would restore them.
+    """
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
+
+
+def setup_bond(cfg):
+    """Enslave the DUT NIC to a single-slave bond for the rest of the case.
+
+    kTLS offload over a bond needs layer3+4 hashing (bond_sk_get_lower_dev());
+    balance-xor needs no LACP partner. LOCAL_V4 and LOCAL_V6 move to the
+    bond, and restore_port() puts them back on the NIC.
+    """
+    addrs = declared_addrs(cfg)
+    require_dedicated_port(cfg, addrs)
+    require_connected_peers(cfg, addrs)
+    # A directly connected peer loses carrier while the NIC is down, and
+    # nexthop objects go with it (nh_netdev_event()), on its NIC and on
+    # anything stacked on that. Its devices are not ours to inspect, so
+    # skip if it has any.
+    if ip("nexthop show", json=True, host=cfg.remote):
+        raise KsftSkipEx("The peer has nexthop objects, which it deletes "
+                         f"on losing carrier while {cfg.ifname} is down")
+    # Reuse the NIC's MAC so the peer's neighbour entries stay valid.
+    link = ip(f"link show dev {cfg.ifname}", json=True)[0]
+    mtu, mac = link["mtu"], link["address"]
+
+    # Nothing on the NIC has changed if this fails, so restore nothing.
+    ip(f"link add {BOND_IFNAME} address {mac} mtu {mtu} type bond "
+       "mode balance-xor xmit_hash_policy layer3+4 miimon 100")
+    # defer() runs LIFO: delete the bond (releasing the NIC) first.
+    defer(restore_port, cfg, addrs)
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
+    """Wait until the bond carries traffic through its slave again.
+
+    The bond's carrier lags the slave's by a miimon round: check both.
+    All of it within BOND_READY_DEADLINE_S, which PAUSE_IO_TIMEOUT_S
+    allows for.
+    """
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
+# Background link-up for bounce_inflight(). Reads icsk_retransmits from
+# /proc/net/tcp, as ss needs CONFIG_INET_DIAG for it.
+INFLIGHT_LINK_UP = """
+import os, signal, subprocess, sys, time
+proc_rem, base, ifname, wait_s, outage_s, carrier_s = sys.argv[1:]
+
+# Lead a process group, so that kill_pending() can kill the ip command
+# with us. Out of the test's, Ctrl-C and the runner's SIGTERM no longer
+# reach us, but we bring the link up and exit on our own within wait_s,
+# outage_s and carrier_s.
+os.setsid()
+
+def on_term(*_):
+    # Unwind, so that the finally clause below runs; only once.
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
+# Bring the slave back however polling ends.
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
+# The client's next retransmission, at most PAUSE_RTO_MAX_S after
+# carrier, must find it within PAUSE_IO_TIMEOUT_S.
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
+        found = [int(c[6], 16) for c in (l.split() for l in f.readlines()[1:])
+                 if c[2] == rem and c[3] == "01"]
+    if len(found) != 1:
+        raise KsftFailEx(f"Expected one client socket to port {port}, "
+                         f"found {len(found)}")
+    return found[0]
+
+
+def require_rto_cap():
+    """Skip unless the DUT, which runs the client, has TCP_RTO_MAX_MS
+    (v6.15+), which the helper's -R sets.
+    """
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
+    """Send the resumed echo into a bond that has no usable slave.
+
+    The client resumes only after this returns, so the link-up runs in the
+    background, once the client's socket has had a retransmission timeout.
+    Returns it for run_tls_test() to reap; it fails if there was none.
+    """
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
+    """Bounce the bond slave under an open offloaded socket.
+
+    NETDEV_DOWN moves the socket to the TX SW fallback, which then runs
+    at both bond master and slave and must encrypt only once; encrypting
+    twice puts plaintext on the wire and the echo mismatches.
+
+    Only the in-flight bounce backs off retransmissions during the outage,
+    so only it caps the RTO; the idle one has nothing in flight.
+    """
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
@@ -312,8 +957,10 @@ def main() -> None:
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

