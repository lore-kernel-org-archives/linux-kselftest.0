Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754845;
	b=sOyydjK+hzn6mibzUsUzCf2C6RQKjopI1tFiWJLPfEIeHEOvYBx+qkY6kLBR3Cmlc8iU
	 flLrwg5FQ8pwhI2uNj0V+VdGaTQSle3AcfY7wv0rP0NdFfts9pxPz5puY8KS7mBtl7us+
	 doo05oKyPMS4AtIj0AWJQskWmEZgowtUNx9NGC51/1hjjce0+zSwyu8Wn38BTFlnOOv+G
	 X7uphY+Q7vxIAFvP61AlUq72YyHq/7vwUN6ZD33ksgM375OXJ63VX+bT9DYmyh0fLR5Di
	 bR/Q3goukzgFT9sMnCB8NJZAi0Id2ol72OILVxUDUF3F8ck411CB483MAqUPdFa499w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+CT0W2y35tpeft+oIESISpZI/eLjfWmVnTrA3977mMI=;
	b=Q07SXXYslNSYT9v3RtjDljZpxa6KpbRAiSEDeQikHc+t4ji8sqWAaHN4tt3tLUVEza8Z
	 cxvHO4u7VxOo2QSKNMT53nZUtMQhD2k1uL9EXt3TVX7hif07YbUFYaXnv2Vtx9FTo8PUG
	 zcm9c60qXwFRJXAUPhJRNUXGDp30VbH6VA2jvNYVKU7+vbnK2VQ0yQ3uUDeRUubk8NGtb
	 EyuvgVdJG+LB/ivH2t8H30RDoalP6j3aw0sTILlzwn/+yHNcLkxG6VjgILIGiAwHUY+9f
	 ubqwPWYD9ErQY33ODkQjpVAE/vzcCsGTayvegBKP9n5maCxaBahm1wbKXbBZTnNfyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PYs066Hf;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2727A606A689
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2727A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PYs066Hf
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso3600571a91.2
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754843; x=1799359643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+CT0W2y35tpeft+oIESISpZI/eLjfWmVnTrA3977mMI=;
        b=PYs066Hf+XvU5NBimWklSo2RfuRCiuta6H1CoeI0ncRRUCkb8/yYwH56m788772yto
         NEvQbBku428gdKijpLca3yDfVAlR4WY4cJRGFvhMKfgptIAsWzLOZdiiLb9x/anosOlA
         ikUu32a2ebCeoXgc2KOA9LhYzNpqucuS4qqcWazsaqVKpZyu/3Z0yeMv+DjnN7NNofQt
         yS3iyLoz7YqaS4TUbItZaLupNrwdXJeVH1aBtj13tglYsIArqatH+j5dffjwg/rKTbht
         Mapw3OK/FG5iULX8AzcUP+PQ8K7eGoj/iTDz4mjgJ7fC7YoHDuik7pG4l+OVsbOAWcxN
         JpZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754843; x=1799359643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+CT0W2y35tpeft+oIESISpZI/eLjfWmVnTrA3977mMI=;
        b=05Zs3wxu0/V534QCsppXc67e7l7Kn9y3ya+o8aPEXAjCAV9oWFAbhvGoKNIijWLdFr
         lJXFcqT4qsSxsQeUaA/4BBuglCCEqk6IuQ0tkJkGRTC5RQyIHIDlfKaDyr5jjzgWGVSF
         bPWXBhxYZSxwZxwNisz5Q1nptVW9KFQB5bOyBLAzrlM65aO9e7Idop/QYW0uNyMUrgwz
         GmcUPWgSJxfDTH3dKndZsNYBRNFFrTIFbI674lgj6yybqpaYK6s4cx0il3g1YxsyyxyV
         Z1BumFSKvPHJZrrUWHNnOpHym8Vl1M0Jx5tJ8z6TnF+va+DK2XeJdNIIudBK/5U0krZ8
         kwtw==
X-Forwarded-Encrypted: i=1; AL+hErHza/Pvb2k7b+LXQGUuQdnuUymOfZ31ufPlzb4HbwqhXzkMGjxclnu8+LlzdjDRft+4MW+uajQZj458szlwGwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFioLsWBJfq1dNyD/uhfe9PjmoevXLBe8k1RHM7eoNkt7o2Vsl7
	dANEkIweZbYunyMHMFR9OChQJrQ9GzpWGvn3jJcljmx5Eh5fKNtQgo0Cy6fONgR+SwcovBX+yDS
	JiKSJHYqIVnYFbd1iNJPjk0SwGiL2wPTQIwBUTTezUZps0UdIugQb
X-Gm-Gg: AZFdTZcBwoq/2Y3IwUZiFHfiBeJFi+zHIUAJS8tkaMnwMRDchtIbZY7F1rFh5jFegSN
	xrhnDC0AMJYba+bGBT3K8E7OgmfEHh6/3GygCLePg5OquzBxVnplvmQDJ1fRO9AtNFfoJyMsBJi
	orkFBR66jl2OqGlQ7MON4DppDwzXI+XYSC404DaXPuCo2U4KLQUS/f6SEqbSuDo62f37NyFfVXH
	UZS0/Nmj88gP0he+Harbsnyv0XftT3wgkDwXzwAnZXsc5GCuG1PRSHW2u0JyQ9M9/BPEp+oqtua
	OaRfw26RlJUA54u/QtlDOGg4t3hMOKfFdH0qXH3en0kaF8YuOwMh/Y2jRVQtMiAAHkSbkiQa06r
	/fCTHNOiD3TvjrKp6mUbF0y9rVf+/fA==
X-Received: by 2002:a17:90b:3c83:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3bbbb7d8e60mr22150528a91.57.1798754843379;
        Thu, 31 Dec 2026 14:07:23 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc3320fd79sm7930966a91.3.2026.12.31.14.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:23 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 6F8C240115;
	Thu, 31 Dec 2026 15:07:22 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 6CF6DDC08EA; Thu, 31 Dec 2026 15:07:22 -0700 (MST)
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
Subject: [PATCH net v6 08/10] selftests: net: test TLS_TX racing with a blocked send()
Date: Thu, 31 Dec 2026 15:03:45 -0700
Message-ID: <20261231220634.2990932-9-rjethwani@purestorage.com>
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

Install TLS_TX while a plaintext send() is blocked on a corked socket.
Without the TCP fix, TLS data can join an unmarked skb, stalling the
connection or failing decryption.

Report the byte count over a control socket so the peer knows where
to start TLS_RX. Until then, drain only leading plaintext to let the
writer progress. For a full write, require unsent plaintext so TCP
still has a chance to coalesce the data.

Verify both TLS records. Send the second after the peer receives the
first so the next push can service any pending TX resync.

Run five times and require hardware TX and a short write in the same
run. Allow three attempts per run for setup failures only.

On two mlx5 hosts (TLS 1.2 AES-GCM-128), the test failed in 5 of 5
executions without the TCP fix and passed all 25 runs with the series.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/hw/Makefile |   2 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 527 +++++++++++++++++-
 .../drivers/net/hw/tls_hw_offload.py          |  78 +++
 3 files changed, 592 insertions(+), 15 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/Makefile b/tools/testing/selftests/drivers/net/hw/Makefile
index 809d84358d95..9062d0f6a273 100644
--- a/tools/testing/selftests/drivers/net/hw/Makefile
+++ b/tools/testing/selftests/drivers/net/hw/Makefile
@@ -98,6 +98,8 @@ include ../../../net/ynl.mk
 
 include ../../../net/bpf.mk
 
+$(OUTPUT)/tls_hw_offload: LDLIBS += -lpthread
+
 ifeq ($(HAS_IOURING_ZCRX),y)
 $(OUTPUT)/iou-zcrx: LDLIBS += -luring -lpthread
 endif
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
index 262e7200b8d2..a8802750c096 100644
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
@@ -17,11 +17,16 @@
 #include <time.h>
 #include <sys/time.h>
 #include <signal.h>
+#include <pthread.h>
+#include <poll.h>
+#include <arpa/inet.h>
+#include <sys/ioctl.h>
 #include <sys/types.h>
 #include <sys/socket.h>
 #include <netinet/in.h>
 #include <netinet/tcp.h>
 #include <netdb.h>
+#include <linux/sockios.h>
 #include <linux/tls.h>
 
 #include "../../../net/lib/ksft.h"
@@ -86,6 +91,21 @@ static int verbose;
 
 static int pause_mid;
 static int cap_rto;
+static int send_race;
+
+#define RACE_PLAIN_LEN		(1 << 20)
+#define RACE_TLS_LEN		16384
+#define RACE_BUF_SIZE		65536
+#define RACE_PLAIN_BYTE		0x5a
+#define RACE_TLS_BYTE		0xa5
+#define RACE_EXIT_PRECOND	2
+
+/* Only ACCEPTED travels on the data connection. */
+#define RACE_CTL_ACCEPTED	'R'
+#define RACE_CTL_GO		'G'	/* Server may read plaintext. */
+#define RACE_CTL_TLS		'T'	/* Plaintext length, then TLS data. */
+#define RACE_CTL_MORE		'M'	/* Client may send the second record. */
+#define RACE_CTL_ABORT		'A'
 
 /* Upper bound on a helper's lifetime, enforced by SIGALRM. The harness
  * waits for both helpers with the default 20s cmd()/bkg() timeout and
@@ -271,13 +291,7 @@ static int install_tls_key(int fd, int direction, int cipher)
 	return 0;
 }
 
-/* Open a TCP connection to server_ip:server_port, switch to the TLS
- * ULP, and install initial TX/RX keys. Works over IPv4 or
- * IPv6: getaddrinfo() resolves server_ip (honouring any -4/-6 forced
- * family and %zone scope IDs in link-local addresses). Returns the fd on
- * success, -1 on error (with the fd already closed).
- */
-static int client_connect_tls(void)
+static int client_connect(void)
 {
 	struct addrinfo hints = {0}, *res, *rp;
 	char port_str[16];
@@ -318,6 +332,16 @@ static int client_connect_tls(void)
 		return -1;
 	}
 	printf("Connected!\n");
+	return csk;
+}
+
+static int client_connect_tls(void)
+{
+	int csk;
+
+	csk = client_connect();
+	if (csk < 0)
+		return -1;
 
 	if (setup_tls_ulp(csk) < 0)
 		goto err;
@@ -441,13 +465,8 @@ static int do_client(void)
 	return test_result;
 }
 
-/* Bind/listen on server_port, accept one client, switch to the TLS ULP
- * and install initial keys.
- * Returns the connected fd on success and writes the listener fd to
- * *lsk_out so the caller can close it. Returns -1 on error, with all
- * intermediate fds already closed and *lsk_out left at -1.
- */
-static int server_accept_tls(int *lsk_out)
+/* On success the caller owns both the connected fd and *lsk_out. */
+static int server_accept(int *lsk_out)
 {
 	struct addrinfo hints = {0}, *res, *rp;
 	int lsk = -1, csk, one = 1;
@@ -491,6 +510,16 @@ static int server_accept_tls(int *lsk_out)
 		return -1;
 	}
 
+	/* The receive buffer affects window scale negotiation. */
+	if (send_race) {
+		int want = RACE_BUF_SIZE;
+
+		if (setsockopt(lsk, SOL_SOCKET, SO_RCVBUFFORCE, &want,
+			       sizeof(want)) < 0)
+			setsockopt(lsk, SOL_SOCKET, SO_RCVBUF, &want,
+				   sizeof(want));
+	}
+
 	if (listen(lsk, 1) < 0) {
 		printf("SETUP ERROR: listen failed: %s\n", strerror(errno));
 		close(lsk);
@@ -522,6 +551,18 @@ static int server_accept_tls(int *lsk_out)
 		return -1;
 	}
 	printf("Client connected!\n");
+	*lsk_out = lsk;
+	return csk;
+}
+
+static int server_accept_tls(int *lsk_out)
+{
+	int lsk, csk;
+
+	*lsk_out = -1;
+	csk = server_accept(&lsk);
+	if (csk < 0)
+		return -1;
 
 	if (setup_tls_ulp(csk) < 0)
 		goto err;
@@ -730,6 +771,444 @@ static int test_pending_record(int is_server)
 	return test_result;
 }
 
+struct race_sender {
+	int fd;
+	const char *buf;
+	ssize_t ret;
+	int err;
+	int entered;
+	int done;
+};
+
+/* Retrying a short write would send the remaining plaintext through kTLS. */
+static void *race_send(void *arg)
+{
+	struct race_sender *s = arg;
+
+	__atomic_store_n(&s->entered, 1, __ATOMIC_RELEASE);
+	s->ret = send(s->fd, s->buf, RACE_PLAIN_LEN, 0);
+	s->err = errno;
+	__atomic_store_n(&s->done, 1, __ATOMIC_RELEASE);
+	return NULL;
+}
+
+/* A stalled, nonempty queue suggests send() is blocked. */
+static int race_wait_blocked(int fd, struct race_sender *s)
+{
+	int prev = -1, stable = 0;
+	int i, queued;
+
+	for (i = 0; i < 50 && stable < 5; i++) {
+		usleep(100000);
+		if (__atomic_load_n(&s->done, __ATOMIC_ACQUIRE))
+			break;
+		if (!__atomic_load_n(&s->entered, __ATOMIC_ACQUIRE))
+			continue;
+		if (ioctl(fd, SIOCOUTQ, &queued) < 0) {
+			printf("SETUP ERROR: SIOCOUTQ failed: %s\n",
+			       strerror(errno));
+			return -1;
+		}
+		if (queued > 0 && queued == prev) {
+			stable++;
+		} else {
+			prev = queued;
+			stable = 0;
+		}
+	}
+	if (__atomic_load_n(&s->done, __ATOMIC_ACQUIRE) && s->ret < 0) {
+		printf("FAIL: plaintext send failed: %s\n", strerror(s->err));
+		return -1;
+	}
+	if (stable < 5 || __atomic_load_n(&s->done, __ATOMIC_ACQUIRE))
+		return 1;
+	return 0;
+}
+
+static int race_set_cork(int fd, int on)
+{
+	if (setsockopt(fd, IPPROTO_TCP, TCP_CORK, &on, sizeof(on)) < 0) {
+		printf("SETUP ERROR: TCP_CORK failed: %s\n", strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+static int race_ctl_send(int ctl, char c)
+{
+	if (send(ctl, &c, 1, 0) != 1) {
+		printf("FAIL: control send failed: %s\n", strerror(errno));
+		return -1;
+	}
+	return 0;
+}
+
+static int race_ctl_send_len(int ctl, ssize_t len)
+{
+	char msg[5] = { RACE_CTL_TLS };
+	uint32_t be = htonl(len);
+
+	memcpy(msg + 1, &be, sizeof(be));
+	if (send_all(ctl, msg, sizeof(msg)) < 0) {
+		printf("FAIL: control send failed\n");
+		return -1;
+	}
+	return 0;
+}
+
+static int race_ctl_recv(int ctl, const char **why)
+{
+	unsigned char c;
+	ssize_t n;
+
+	n = recv(ctl, &c, 1, 0);
+	if (n != 1) {
+		*why = n ? strerror(errno) : "EOF";
+		return -1;
+	}
+	return c;
+}
+
+static int race_client(void)
+{
+	struct race_sender s = { .fd = -1 };
+	char *plain = NULL, *tls = NULL;
+	int want = RACE_BUF_SIZE;
+	int test_result = -1;
+	const char *precond;
+	pthread_t sender;
+	int started = 0;
+	int ctl = -1;
+	int unsent;
+	int ret;
+	char c;
+
+	plain = malloc(RACE_PLAIN_LEN);
+	tls = malloc(RACE_TLS_LEN);
+	if (!plain || !tls) {
+		printf("SETUP ERROR: failed to allocate buffers\n");
+		goto out;
+	}
+	memset(plain, RACE_PLAIN_BYTE, RACE_PLAIN_LEN);
+	memset(tls, RACE_TLS_BYTE, RACE_TLS_LEN);
+	s.buf = plain;
+
+	s.fd = client_connect();
+	if (s.fd < 0)
+		goto out;
+	set_io_timeouts(s.fd);
+	/* Don't let the server accept the control connection first. */
+	ret = recv(s.fd, &c, 1, 0);
+	if (ret != 1 || c != RACE_CTL_ACCEPTED) {
+		printf("SETUP ERROR: no accept notice from the server: %s\n",
+		       ret < 0 ? strerror(errno) :
+		       ret ? "unexpected byte" : "EOF");
+		goto out;
+	}
+	ctl = client_connect();
+	if (ctl < 0)
+		goto out;
+	set_io_timeouts(ctl);
+
+	if (setup_tls_ulp(s.fd) < 0 || race_set_cork(s.fd, 1) < 0)
+		goto out;
+	if (setsockopt(s.fd, SOL_SOCKET, SO_SNDBUFFORCE, &want,
+		       sizeof(want)) < 0)
+		setsockopt(s.fd, SOL_SOCKET, SO_SNDBUF, &want, sizeof(want));
+
+	if (pthread_create(&sender, NULL, race_send, &s)) {
+		printf("SETUP ERROR: pthread_create failed\n");
+		goto out;
+	}
+	started = 1;
+
+	ret = race_wait_blocked(s.fd, &s);
+	if (ret < 0)
+		goto out;
+	if (ret) {
+		precond = "plaintext send() did not block";
+		goto precond;
+	}
+
+	if (install_tls_key(s.fd, TLS_TX, cipher_type) < 0 ||
+	    race_ctl_send(ctl, RACE_CTL_GO) < 0)
+		goto out;
+
+	pthread_join(sender, NULL);
+	started = 0;
+	if (s.ret < 0) {
+		printf("FAIL: plaintext send failed: %s\n", strerror(s.err));
+		goto out;
+	}
+	if (!s.ret) {
+		printf("FAIL: plaintext send() made no progress\n");
+		goto out;
+	}
+	if (s.ret < RACE_PLAIN_LEN) {
+		printf("Plaintext send() stopped after %zd of %d bytes; sending TLS data\n",
+		       s.ret, RACE_PLAIN_LEN);
+	} else {
+		/* Coalescing requires unsent plaintext. */
+		if (ioctl(s.fd, SIOCOUTQNSD, &unsent) < 0) {
+			printf("SETUP ERROR: SIOCOUTQNSD failed: %s\n",
+			       strerror(errno));
+			goto out;
+		}
+		if (!unsent) {
+			precond = "no unsent plaintext for TLS to join";
+			goto precond;
+		}
+		printf("Plaintext sent, %d bytes unsent; sending TLS data\n",
+		       unsent);
+	}
+
+	if (race_ctl_send_len(ctl, s.ret) < 0 ||
+	    send_all(s.fd, tls, RACE_TLS_LEN) < 0 ||
+	    race_set_cork(s.fd, 0) < 0)
+		goto out;
+
+	/* If the first record triggers an async TX resync, the next push
+	 * services it. Wait for the peer before sending the second record.
+	 */
+	ret = race_ctl_recv(ctl, &precond);
+	if (ret != RACE_CTL_MORE) {
+		printf("FAIL: no request for the second record: %s\n",
+		       ret < 0 ? precond : "unexpected byte");
+		goto out;
+	}
+	if (send_all(s.fd, tls, RACE_TLS_LEN) < 0)
+		goto out;
+
+	if (recv(s.fd, &c, 1, 0) != 0) {
+		printf("FAIL: expected EOF from the server: %s\n",
+		       strerror(errno));
+		goto out;
+	}
+	test_result = 0;
+	goto out;
+
+precond:
+	printf("PRECONDITION: %s\n", precond);
+	race_ctl_send(ctl, RACE_CTL_ABORT);
+	test_result = RACE_EXIT_PRECOND;
+out:
+	if (started) {
+		shutdown(s.fd, SHUT_RDWR);
+		pthread_join(sender, NULL);
+	}
+	if (ctl >= 0)
+		close(ctl);
+	if (s.fd >= 0)
+		close(s.fd);
+	free(plain);
+	free(tls);
+	return test_result;
+}
+
+/* Return -1 on a data mismatch, 1 if the stream ended or stalled early. */
+static int race_recv_expect(int fd, unsigned char byte, int len,
+			    const char *what)
+{
+	char buf[4096];
+	int total = 0;
+	ssize_t n;
+	int i;
+
+	while (total < len) {
+		n = recv(fd, buf, len - total < (int)sizeof(buf) ?
+			 len - total : (int)sizeof(buf), 0);
+		if (n <= 0) {
+			printf("%s recv stopped after %d bytes: %s\n",
+			       what, total, n ? strerror(errno) : "EOF");
+			return 1;
+		}
+		for (i = 0; i < n; i++) {
+			if ((unsigned char)buf[i] != byte) {
+				printf("FAIL: %s mismatch at byte %d\n",
+				       what, total + i);
+				return -1;
+			}
+		}
+		total += n;
+	}
+	return 0;
+}
+
+static int race_ctl_recv_len(int ctl, long long *len)
+{
+	const char *why;
+	uint32_t be;
+	ssize_t n;
+	int c;
+
+	c = race_ctl_recv(ctl, &why);
+	if (c == RACE_CTL_ABORT) {
+		printf("PRECONDITION: client could not set up the race\n");
+		return RACE_EXIT_PRECOND;
+	}
+	if (c != RACE_CTL_TLS) {
+		printf("FAIL: %s waiting for the plaintext length\n",
+		       c < 0 ? why : "unexpected control byte");
+		return -1;
+	}
+	n = recv(ctl, &be, sizeof(be), MSG_WAITALL);
+	if (n != sizeof(be)) {
+		printf("FAIL: short plaintext length: %s\n",
+		       n < 0 ? strerror(errno) : "EOF");
+		return -1;
+	}
+	*len = ntohl(be);
+	return 0;
+}
+
+/* Drain plaintext so send() can return its length. Until the length arrives,
+ * stop at the first non-fill byte to leave the TLS header for kTLS.
+ */
+static int race_recv_plain(int csk, int ctl)
+{
+	struct pollfd pfd[2] = {
+		{ .fd = csk, .events = POLLIN },
+		{ .fd = ctl, .events = POLLIN },
+	};
+	long long got = 0, want = -1;
+	unsigned char buf[4096];
+	int tls_seen = 0;
+	ssize_t n;
+	int i, ret;
+
+	while (want < 0) {
+		ret = poll(pfd, 2, io_timeout_s * 1000);
+		if (ret < 0) {
+			printf("FAIL: poll failed: %s\n", strerror(errno));
+			return -1;
+		}
+		if (!ret) {
+			printf("FAIL: plaintext stalled after %lld bytes\n",
+			       got);
+			return -1;
+		}
+		if (pfd[1].revents) {
+			ret = race_ctl_recv_len(ctl, &want);
+			if (ret)
+				return ret;
+			break;
+		}
+		if (!pfd[0].revents)
+			continue;
+		n = recv(csk, buf, sizeof(buf), MSG_PEEK);
+		if (n <= 0) {
+			printf("FAIL: plaintext recv stopped after %lld bytes: %s\n",
+			       got, n ? strerror(errno) : "EOF");
+			return -1;
+		}
+		for (i = 0; i < n && buf[i] == RACE_PLAIN_BYTE; i++)
+			;
+		if (i && recv(csk, buf, i, 0) != i) {
+			printf("FAIL: plaintext recv failed: %s\n",
+			       strerror(errno));
+			return -1;
+		}
+		got += i;
+		if (i < n) {
+			tls_seen = 1;
+			pfd[0].fd = -1;
+		}
+	}
+
+	if (want > RACE_PLAIN_LEN || want < got ||
+	    (tls_seen && want != got)) {
+		printf("FAIL: read %lld plaintext bytes, client sent %lld\n",
+		       got, want);
+		return -1;
+	}
+	printf("Client sent %lld plaintext bytes\n", want);
+	ret = race_recv_expect(csk, RACE_PLAIN_BYTE, want - got, "plaintext");
+	return ret ? -1 : 0;
+}
+
+/* With stall_ok, a missing go-ahead means setup failed, not TLS. */
+static int race_ctl_expect(int ctl, int want, int stall_ok)
+{
+	const char *why;
+	int c;
+
+	c = race_ctl_recv(ctl, &why);
+	if (c == want)
+		return 0;
+	if (c == RACE_CTL_ABORT) {
+		printf("PRECONDITION: client could not set up the race\n");
+		return RACE_EXIT_PRECOND;
+	}
+	if (c >= 0) {
+		printf("FAIL: unexpected control byte %#x\n", c);
+		return -1;
+	}
+	if (stall_ok) {
+		printf("PRECONDITION: no go-ahead from the client: %s\n", why);
+		return RACE_EXIT_PRECOND;
+	}
+	printf("FAIL: control recv failed: %s\n", why);
+	return -1;
+}
+
+static int race_server(void)
+{
+	int lsk = -1, csk, ctl;
+	int test_result;
+
+	csk = server_accept(&lsk);
+	if (csk < 0)
+		return -1;
+	set_io_timeouts(csk);
+	if (send(csk, &(char){ RACE_CTL_ACCEPTED }, 1, 0) != 1) {
+		printf("SETUP ERROR: accept notice failed: %s\n",
+		       strerror(errno));
+		close(csk);
+		close(lsk);
+		return -1;
+	}
+	set_io_timeouts(lsk);
+	ctl = accept(lsk, NULL, NULL);
+	if (ctl < 0) {
+		int stalled = errno == EAGAIN || errno == EWOULDBLOCK;
+
+		printf("%s: control accept failed: %s\n",
+		       stalled ? "PRECONDITION" : "SETUP ERROR",
+		       strerror(errno));
+		close(csk);
+		close(lsk);
+		return stalled ? RACE_EXIT_PRECOND : -1;
+	}
+	set_io_timeouts(ctl);
+
+	test_result = race_ctl_expect(ctl, RACE_CTL_GO, 1);
+	if (test_result)
+		goto out;
+	test_result = -1;
+
+	test_result = race_recv_plain(csk, ctl);
+	if (test_result)
+		goto out;
+	test_result = -1;
+	printf("Plaintext received; installing TLS_RX\n");
+
+	if (setup_tls_ulp(csk) < 0 ||
+	    install_tls_key(csk, TLS_RX, cipher_type) < 0)
+		goto out;
+
+	if (race_recv_expect(csk, RACE_TLS_BYTE, RACE_TLS_LEN, "TLS") ||
+	    race_ctl_send(ctl, RACE_CTL_MORE) < 0 ||
+	    race_recv_expect(csk, RACE_TLS_BYTE, RACE_TLS_LEN, "second TLS"))
+		goto out;
+	printf("TLS data received\n");
+	test_result = 0;
+out:
+	close(ctl);
+	close(csk);
+	close(lsk);
+	return test_result;
+}
+
 static int parse_int_arg(const char *arg, int min, int max,
 			 const char *name, int *out)
 {
@@ -797,6 +1276,9 @@ static void print_usage(const char *prog)
 	printf("  -T <sec>      Send/recv timeout, 1..120 (default: %d)\n"
 	       "                Lifetime bound: %ds, or 2 * <sec> + 15 with -T\n",
 	       IO_TIMEOUT_S, HELPER_TIMEOUT_S);
+	printf("  -L            Install TLS_TX while a send() is blocked;\n"
+	       "                exit %d if that could not be set up\n",
+	       RACE_EXIT_PRECOND);
 	printf("  -V            Verbose: log every iteration\n");
 	printf("  -h            Show this help message\n");
 	printf("\nExample:\n");
@@ -834,7 +1316,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:PRV46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:LPRV46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -842,6 +1324,9 @@ int main(int argc, char *argv[])
 		case 'V':
 			verbose = 1;
 			break;
+		case 'L':
+			send_race = 1;
+			break;
 		case 'P':
 			pause_mid = 1;
 			break;
@@ -932,6 +1417,12 @@ int main(int argc, char *argv[])
 		return 1;
 	}
 
+	if (send_race && (test_record_type || random_size_max ||
+			  pause_mid || send_size_set)) {
+		printf("ERROR: -L cannot be combined with -t, -r, -P or -b\n");
+		return 1;
+	}
+
 	if (test_record_type && random_size_max) {
 		printf("ERROR: -t cannot be combined with -r\n");
 		return 1;
@@ -978,6 +1469,12 @@ int main(int argc, char *argv[])
 	if (test_record_type)
 		return test_pending_record(is_server) ? 1 : 0;
 
+	if (send_race) {
+		int ret = is_server ? race_server() : race_client();
+
+		return ret < 0 ? 1 : ret;
+	}
+
 	if (is_server)
 		return do_server() ? 1 : 0;
 
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index 8cc389841c59..22ab9a51807c 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -376,6 +376,83 @@ def test_tls_offload_record_type(cfg, record_type):
     run_tls_test(cfg, record_type=record_type)
 
 
+RACE_EXIT_PRECOND = 2
+RACE_ATTEMPTS = 3
+RACE_RUNS = 5
+RACE_SHORT_WRITE = "Plaintext send() stopped after"
+
+
+def run_send_race(cfg):
+    """Collect both helpers even if one fails."""
+    port = rand_port()
+    with bkg(f"{cfg.bin_remote} server -L -p {port} -4", host=cfg.remote,
+             exit_wait=True, fail=False) as server:
+        wait_port_listen(port, host=cfg.remote)
+        client = cmd(f"{cfg.bin_local} client -L "
+                     f"-s {cfg.remote_addr_v['4']} -p {port} -4",
+                     fail=False)
+    return client, server
+
+
+def run_send_race_checked(cfg, run):
+    """Retry only setup failures.
+
+    Return whether the passing attempt had a short write with hardware TX.
+    """
+    for attempt in range(1, RACE_ATTEMPTS + 1):
+        before = read_tls_stats()
+        client, server = run_send_race(cfg)
+        if client.ret == 0 and server.ret == 0:
+            hw = stat_diff(before, read_tls_stats(), 'TlsTxDevice') >= 1
+            short = RACE_SHORT_WRITE in client.stdout
+            ksft_pr(f"run {run}: HW TX {'yes' if hw else 'no'}, plaintext "
+                    f"send() {'stopped short' if short else 'completed'}")
+            return hw and short
+        # Before GO the server can't distinguish a client crash from a retry.
+        if (client.ret == RACE_EXIT_PRECOND and
+                server.ret == RACE_EXIT_PRECOND):
+            ksft_pr(f"run {run} attempt {attempt}: race not set up, "
+                    f"retrying")
+            ksft_pr(client)
+            continue
+        raise KsftFailEx(f"run {run} failed\n{client}\n{server}")
+    raise KsftFailEx(f"run {run}: send() race not set up in "
+                     f"{RACE_ATTEMPTS} attempts, TLS not tested\n{client}\n"
+                     f"{server}")
+
+
+def test_tls_offload_tx_send_race(cfg):
+    """A plaintext send racing TLS_TX must not corrupt the TLS records."""
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("send() race requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+
+    stats_before_local = read_tls_stats()
+    stats_before_remote = read_tls_stats(host=cfg.remote)
+    nic_before = read_nic_stats(cfg)
+
+    gated = 0
+    for run in range(1, RACE_RUNS + 1):
+        gated += run_send_race_checked(cfg, run)
+    ksft_ge(gated, 1, comment="no run on HW TX offload had its plaintext "
+                              "send() stopped short")
+
+    cfg.wait_hw_stats_settle()
+    stats_after_local = read_tls_stats()
+    stats_after_remote = read_tls_stats(host=cfg.remote)
+    nic_after = read_nic_stats(cfg)
+
+    check_path(stats_before_local, stats_after_local, 'Tx', 'DUT',
+               require_hw=True)
+    check_hw_crypto(cfg, nic_before, nic_after, ('Tx',))
+    check_path(stats_before_remote, stats_after_remote, 'Rx', 'Peer',
+               require_hw=False)
+    ksft_eq(stat_diff(stats_before_remote, stats_after_remote,
+                      'TlsDecryptError'), 0,
+            comment="Peer: TlsDecryptError expected 0")
+
+
 PENDING_KILL_WAIT_S = 5
 
 
@@ -920,6 +997,7 @@ def main() -> None:
         # Run link flaps last to allow for slow retraining.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
                   test_tls_offload_record_type,
+                  test_tls_offload_tx_send_race,
                   test_tls_offload_upper_reroute, test_tls_offload_bond,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
-- 
2.50.1

