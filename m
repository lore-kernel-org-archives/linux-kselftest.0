Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928540;
	b=gMhBKYRXeKTru6U7ElsFMatfezqQke6fl2o4raihSovFT9NN8uyThnouZDzTzYX3SuKI
	 uHyzS9qEiRfXTOt7mOblNWzJfxWAQ46k1T2BSqG23l10F4WLeWz5BnNzV1PSte8hIMpDO
	 4CiPcgoCSVm5jcv1RShwNpfNalfbO31QUR+9dz1aM9v5mcFThneD/XX2EXcKfPiUzC1Hr
	 Ab3Thq4gCkkYWdZ1ZRUoYBoxYYqbH2US+fOB/X2chauL6oBab13Et8HtrjXXvtE1S0dl0
	 lyFPUE58AENZpDTk1TwjJ6u6FmxDYqxsuOolHgf9afkEduJHkZijD3ewJseiYbqe+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWjdcREjVX5PNisJayO4uBXVzeTyIv93TyC5wU0Oofk=;
	b=lxhGj//rb5bgwI/29+gGLQmH/A0ReWMu4z0p9XvBwHhsgImggJN/0wcGq/JBa1nONWbI
	 zElEvvXLQH0H7lSFslDCssDxMA0YJYcKEDN5RVJiTH0f/OGpZhH0z+N9yT3W2MnX+Nver
	 HAjCMTeu3JOQN9M95Pzm3d41QtmH//6SUKTPZISB+DE3jD6c7raE44fEwtGy6cOjuFcUD
	 9cAykqXMcrg/MLk4IO+Goo58YaO8P2MiQc3b58djxQl1J5ET5FBPFslwn8XGbujl7oX/A
	 ytqzbtnWGuuPMRDcxUws+slMyxnr7J5m+ruQQq0A7jDQLkeWT5YifTtQ4Rpvw8Xst/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=JrjwrBpr;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8B1606A32D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=JrjwrBpr
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38190551625so35596eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928538; x=1797533338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWjdcREjVX5PNisJayO4uBXVzeTyIv93TyC5wU0Oofk=;
        b=JrjwrBprRF7NKc52huIR+7FoPAzbdbNB5/26k1VEH9rGEU6VYGUFETVafG7SYyprSV
         0nCUQgiD4ncnAEkipXLQnerk1U1KYtd3JhJ1/R7a1NUzi5HLnBIFagM+iqsxs8lSNBEu
         0jXpiJp/T6ej+kHxy8Wmp/vaP+4YA8vXSIlj8UIvkckE4/ppm1ATHkN880tpwAZlOXXx
         4BMSa4inpcl3TFK+WVbhj2BfRx4LfbcNeHJ7D5udnnQEt8WlD/D6WSkEg2kE3I98+7Hd
         bW96eOt8a/NkEplo+t3mP+oF7flyWvOgizpwqRriWrITS24QC6nOT0Wh/St46UIKTScg
         NX9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928538; x=1797533338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWjdcREjVX5PNisJayO4uBXVzeTyIv93TyC5wU0Oofk=;
        b=k2cHFElPSti+jYN8lM4vwR/mJIf7Z15Yny2Do8aUKPUPZsc5mtkGNYBl0RYosoQjyR
         brIyDtNmB9o/o7+NwQST3CLBIDBRUV/YY2PK1O8fNzFmXWyfIeZS+XCdAxbJHtiTRVMS
         iD2CNJpurjziZnROsnXjNtqj14xc9AlT3hHH4cGzLXohvHPc8S0EGyLYW8VN5B+kr6Ox
         3LGsBlSmKBMi9C0JeiQQmYFV0Skt6fkxcPqKTVGZv5LrcSzN6QGj13uX1cTz87VPlWdZ
         iw+tHU85MEHpj/b7BFVNuMbkhyswv0/B20L9AKTKtb0gw8YjFd3S3RXdQehgwN3dg0JR
         5jVg==
X-Forwarded-Encrypted: i=1; AL+hErF7umeKlaXYQUKc1HMtpcNCHwt3mnFR9Nna7ADwWd0lWQ5BnzgkCX/mzNSPgSwUkkz1bXJ5Y1EX9ZaaKRFarGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CNfpYVoh5mO4A9/teSZPbfZNwLULuK3rTGm1XbDlJHD8eQDLY
	T6y9PAiPA15O01SJnImqsy4W2dHXEZjUOXqTNdRKRK/tp32HEFQ0+xsjutupipHs2Iyx8Jf+JxL
	6JD83L+rL/5iI89S/4XYNKpw4zempighY5t9CXrym+MayCqq0GKTM
X-Gm-Gg: AZFdTZdfW5CTMyCCIaXW3qm4ej3dvNuBezLL8WgxvpNgmKxK5qocZgls9dT7vRfdpfx
	Fwg2R6HsqCRv1mETKv4W3PzxXbUPpnfAwFu5Z5mqy/lOlO8Hb2T6dPQlsEOZNufjGE+b+RGNtSy
	toEyuutMtUSVtUIdznBF6IachivGpVCBdkyq67qsEsMM5ISz7t+BpWjMMBrqNKrAyJVTcDCrQBC
	WQwOfIKH6rGC5bDE2PHKySWmijpS+sSUpKj7LDgiqy6/av3g9B0Iya022otH2BPoOvk7zmQHjZI
	VhJQOl8dIDzoVHFA1dYO7Mj7TiL6pWWn1TsFdjdGhZPptgnOZUKg4iukYh/ZpcIHAfm/mGRfRCX
	V8Mai2/Y2kmu5tCECA4k=
X-Received: by 2002:a05:7300:4353:b0:389:cd1e:7dcb with SMTP id 5a478bee46e88-389cd1e7df5mr4726401eec.19.1796928537867;
        Thu, 10 Dec 2026 10:48:57 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389e356f2d9sm520eec.14.2026.12.10.10.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:57 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 288CC400B7;
	Thu, 10 Dec 2026 11:48:57 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 2567DDCE176; Thu, 10 Dec 2026 11:48:57 -0700 (MST)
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
Subject: [PATCH net v5 8/8] selftests: net: test TLS_TX racing with a blocked send()
Date: Thu, 10 Dec 2026 11:46:57 -0700
Message-ID: <20261210184843.1791918-9-rjethwani@purestorage.com>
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

Race TLS_TX setup with a blocked plaintext send() on a corked socket.
The peer must read the expected plaintext and then decrypt the TLS
data. If TCP appends the records to an unmarked skb, the connection
hangs without the fallback fixes or fails decryption with them.

A passing run can miss the race, so run it five times. Retry an
inconclusive setup rather than counting it as a pass; fail the case
as untested after three such attempts.

On two mlx5 hosts (TLS 1.2 AES-GCM-128), 22 of 30 individual runs
failed without the TCP fix; all 25 passed with the series.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 .../testing/selftests/drivers/net/hw/Makefile |   2 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 391 +++++++++++++++++-
 .../drivers/net/hw/tls_hw_offload.py          |  66 +++
 3 files changed, 444 insertions(+), 15 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/Makefile b/tools/testing/selftests/drivers/net/hw/Makefile
index 429cb545a4f0..b8701e15db36 100644
--- a/tools/testing/selftests/drivers/net/hw/Makefile
+++ b/tools/testing/selftests/drivers/net/hw/Makefile
@@ -97,6 +97,8 @@ include ../../../net/ynl.mk
 
 include ../../../net/bpf.mk
 
+$(OUTPUT)/tls_hw_offload: LDLIBS += -lpthread
+
 ifeq ($(HAS_IOURING_ZCRX),y)
 $(OUTPUT)/iou-zcrx: LDLIBS += -luring -lpthread
 endif
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
index 7c9bc477fc99..51e1004c96dd 100644
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
@@ -17,11 +17,14 @@
 #include <time.h>
 #include <sys/time.h>
 #include <signal.h>
+#include <pthread.h>
+#include <sys/ioctl.h>
 #include <sys/types.h>
 #include <sys/socket.h>
 #include <netinet/in.h>
 #include <netinet/tcp.h>
 #include <netdb.h>
+#include <linux/sockios.h>
 #include <linux/tls.h>
 
 #include "../../../net/lib/ksft.h"
@@ -86,6 +89,20 @@ static int verbose;
 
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
+#define RACE_CTL_TLS		'T'	/* TLS data follows. */
+#define RACE_CTL_ABORT		'A'
 
 /* Killing ssh does not stop the remote helper, so give it its own alarm. */
 #define HELPER_TIMEOUT_S	15
@@ -265,13 +282,8 @@ static int install_tls_key(int fd, int direction, int cipher)
 	return 0;
 }
 
-/* Open a TCP connection to server_ip:server_port, switch to the TLS
- * ULP, and install initial TX/RX keys. Works over IPv4 or
- * IPv6: getaddrinfo() resolves server_ip (honouring any -4/-6 forced
- * family and %zone scope IDs in link-local addresses). Returns the fd on
- * success, -1 on error (with the fd already closed).
- */
-static int client_connect_tls(void)
+/* getaddrinfo() also handles scope IDs in link-local IPv6 addresses. */
+static int client_connect(void)
 {
 	struct addrinfo hints = {0}, *res, *rp;
 	char port_str[16];
@@ -312,6 +324,16 @@ static int client_connect_tls(void)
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
@@ -435,13 +457,8 @@ static int do_client(void)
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
@@ -485,6 +502,16 @@ static int server_accept_tls(int *lsk_out)
 		return -1;
 	}
 
+	/* Set the receive buffer before listen() for window scale negotiation. */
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
@@ -516,6 +543,18 @@ static int server_accept_tls(int *lsk_out)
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
@@ -724,6 +763,310 @@ static int test_pending_record(int is_server)
 	return test_result;
 }
 
+struct race_sender {
+	int fd;
+	const char *buf;
+	int ret;
+	int entered;
+	int done;
+};
+
+static void *race_send(void *arg)
+{
+	struct race_sender *s = arg;
+
+	__atomic_store_n(&s->entered, 1, __ATOMIC_RELEASE);
+	s->ret = send_all(s->fd, s->buf, RACE_PLAIN_LEN);
+	__atomic_store_n(&s->done, 1, __ATOMIC_RELEASE);
+	return NULL;
+}
+
+/* With the peer not reading, a stable nonempty queue indicates a blocked send. */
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
+	/* Wait for the data socket to be accepted: accept order can differ. */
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
+	if (s.ret < 0)
+		goto out;
+
+	if (ioctl(s.fd, SIOCOUTQNSD, &unsent) < 0) {
+		printf("SETUP ERROR: SIOCOUTQNSD failed: %s\n",
+		       strerror(errno));
+		goto out;
+	}
+	if (!unsent) {
+		precond = "no unsent plaintext for TLS to join";
+		goto precond;
+	}
+	printf("Plaintext sent, %d bytes unsent; sending TLS data\n",
+	       unsent);
+
+	if (race_ctl_send(ctl, RACE_CTL_TLS) < 0 ||
+	    send_all(s.fd, tls, RACE_TLS_LEN) < 0 ||
+	    race_set_cork(s.fd, 0) < 0)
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
+			printf("FAIL: %s recv failed after %d bytes: %s\n",
+			       what, total, n ? strerror(errno) : "EOF");
+			return -1;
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
+	/* SO_RCVTIMEO on the listener bounds accept(). */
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
+	if (race_recv_expect(csk, RACE_PLAIN_BYTE, RACE_PLAIN_LEN,
+			     "plaintext") < 0)
+		goto out;
+	test_result = race_ctl_expect(ctl, RACE_CTL_TLS, 0);
+	if (test_result)
+		goto out;
+	test_result = -1;
+	printf("Plaintext received; installing TLS_RX\n");
+
+	if (setup_tls_ulp(csk) < 0 ||
+	    install_tls_key(csk, TLS_RX, cipher_type) < 0)
+		goto out;
+
+	if (race_recv_expect(csk, RACE_TLS_BYTE, RACE_TLS_LEN, "TLS") < 0)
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
@@ -791,6 +1134,9 @@ static void print_usage(const char *prog)
 	printf("  -T <sec>      Send/recv timeout, 1..120 (default: %d)\n"
 	       "                Lifetime bound: %ds, or 2 * <sec> + 15 with -T\n",
 	       IO_TIMEOUT_S, HELPER_TIMEOUT_S);
+	printf("  -L            Install TLS_TX while a send() is blocked;\n"
+	       "                exit %d if that could not be set up\n",
+	       RACE_EXIT_PRECOND);
 	printf("  -V            Verbose: log every iteration\n");
 	printf("  -h            Show this help message\n");
 	printf("\nExample:\n");
@@ -828,7 +1174,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:PRV46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:LPRV46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -836,6 +1182,9 @@ int main(int argc, char *argv[])
 		case 'V':
 			verbose = 1;
 			break;
+		case 'L':
+			send_race = 1;
+			break;
 		case 'P':
 			pause_mid = 1;
 			break;
@@ -926,6 +1275,12 @@ int main(int argc, char *argv[])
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
@@ -972,6 +1327,12 @@ int main(int argc, char *argv[])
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
index 75e269effe79..8423b30f2636 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -369,6 +369,71 @@ def test_tls_offload_record_type(cfg, record_type):
     run_tls_test(cfg, record_type=record_type)
 
 
+# This server exit status means no TLS data was checked.
+RACE_EXIT_PRECOND = 2
+RACE_ATTEMPTS = 3
+# Even a valid setup can miss the race.
+RACE_RUNS = 5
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
+    """Retry setup failures, not TLS failures."""
+    for attempt in range(1, RACE_ATTEMPTS + 1):
+        client, server = run_send_race(cfg)
+        if client.ret == 0 and server.ret == 0:
+            return
+        if server.ret == RACE_EXIT_PRECOND:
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
+    """A racing plaintext send must not leave TLS records on an unmarked skb."""
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("send() race requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+
+    stats_before_local = read_tls_stats()
+    stats_before_remote = read_tls_stats(host=cfg.remote)
+    nic_before = read_nic_stats(cfg)
+
+    for run in range(1, RACE_RUNS + 1):
+        run_send_race_checked(cfg, run)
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
 
 
@@ -911,6 +976,7 @@ def main() -> None:
         # Flap the NIC last, so a slow retrain cannot fail later cases.
         ksft_run([test_tls_offload, test_tls_offload_sizes,
                   test_tls_offload_record_type,
+                  test_tls_offload_tx_send_race,
                   test_tls_offload_upper_reroute, test_tls_offload_bond,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
-- 
2.50.1

