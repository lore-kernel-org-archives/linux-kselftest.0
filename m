Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680665;
	b=wiPhQXxbucLsQAczR24WGK5uaDNBLFueJ9p5EbNtCu0MAFfSgNocmgrldjH1fGipNzeT
	 FkTJy3+DKhzM0qzUIzWL5HfOSf3+m2lcpiLcC1vJWMFHV7W6z4EnmNeXkG1aYbb/msd7m
	 uPFiZTN+KiZ1MfDqlDemHO3S9DMa/UE6v2347tUbrvjBQS1x15VL5XLPDpRUpQsF5KBlp
	 3NjOVo0D1drVWczRsMfzvYGxtnBE3UYDaHktgfGKS0w/Y4bHZipMZcQvvoV2Zu7HdzqAd
	 yCWd32k2wo6LTE8unSSJlbNvdmkCGYYMmrkQ1omOkrimvGbyRxhaFLEk3pdAbzFclDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QygSbOkb9F1nKWKVoc0JakffhvshdUqmp55/VxSqY18=;
	b=zepYV7jno7o3un8TXCCg5ZEcOjf5HQ/lSk7dacyuM7cD1fBJtX3R772qZ58qAlGsgcNq
	 hBiPQZVy+tNSFL8sll/yaiT7YFvBMyEs1uvZFV4Q8Nh58bH9LdPkh/sICFRs3GuF9zZ0B
	 hHz4+Q6/Qi/q8IpgL60YstH13h1UddnBUdijzueK/XIrkuCCYDHFqs75TtgHmbZiSU/Jw
	 qqUeciSnG83yX/IR+6YDj4c1soLVShCiONCJBEUwQqfVcXEhY/X9k4EzTf9EpBLTCooTV
	 V9mNB56fVSswaW/Ww5pMG/fc/QYw0DAg/2Im+Qh954qs7y9djEDhbCCLxVSfbo69GAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="nB/Ux3b7";
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C80B606A689
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 21:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C80B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nB/Ux3b7
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so4049294a12.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 13:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796680664; x=1797285464; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QygSbOkb9F1nKWKVoc0JakffhvshdUqmp55/VxSqY18=;
        b=nB/Ux3b7wN5Wo2YAUQF5Jq26HwTTbZAHNmTzlPet4dWrU3lAsyZKhXUQxnV8b2HJfv
         RpVoif2Ru6g+dY3dT7A0dH+rVdMc/EtQQpz4kR5EVupy4XesbQKKWafboXRoHl/SdmjF
         7qR+xh2IgYg7MkSA17sK2D+wGT5XyiRwmpbYbczwsPVGXTcNMZj7p9Zid/jVkISXrA+O
         5mN4uGYosQa1/x1C77+edrmx3v3hVB2V4kGGiD12NTc88eUkF6zJ89UtCBzliwiKDEHK
         UUeNlh9AcFU4kdlFORlwpJgx3GbJtS4MfUb+h4cZSEXbSTPYnRzryidixm8UB/LbZb1Z
         lEuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680664; x=1797285464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QygSbOkb9F1nKWKVoc0JakffhvshdUqmp55/VxSqY18=;
        b=qYAP9foOs/8LCwqRmzjgUp8oPf9OtIeJhoBPWFpF72G2slbsB0UOlc0gnOOhP+e3KW
         OhxkmSaS35H1AHnxFBZXGXZAvbvV6V+od7Pdv4xXA0qw/TDgymqKSsvg42C+3JtAzwGN
         J0Sg+4Ff5pD3BTqqDmWQyEShH5HlMUrFG591030SWurHE8P+3GKGt6fYS0GLcj62MkAG
         ZV+OV+HWRxz48x5SG61FFX7+TIB44tti0y2mU3LEOt1jVnkQrdY2yB9mEdCZGl3s0Cz7
         ZPlN9OVIkke4bb250eDqwFZP5Jz9LBAKzAC4RU6Si+50sFMApRPY5gfiK0rrdlXDpff6
         Ed/g==
X-Forwarded-Encrypted: i=1; AL+hErEu60QMYabHrWA+V9uuVq4Bo6wkxMGCflt5PcaJbksxYv6MhPk0uTIsdz+bKAo5erpr4hgSe0Z8fz2GozGKt+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dwnRn4FD2yRcGevYeKFWuAVDSaZLzQZ1JRuYhEJi9kTyOp3LF
	AW6U8GFZ/Lw5j70rxpc5umN6HPh4fu3MUVewUIE4Bve9h91if/K8GH3xrbpZH3DA4bGhHA/UisQ
	mCg==
X-Received: from pgx31.prod.google.com ([2002:a63:175f:0:b0:cd6:1195:61cb])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:a108:b0:3eb:39fd:bacc
 with SMTP id adf61e73a8af0-4156262168emr12347060637.50.1796680663677; Mon, 07
 Dec 2026 13:57:43 -0800 (PST)
Date: Mon,  7 Dec 2026 21:57:39 +0000
In-Reply-To: <20261207215739.3458898-1-tavip@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207215739.3458898-1-tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207215739.3458898-4-tavip@google.com>
Subject: [PATCH net v2 3/3] selftests: net: add TCP_ZEROCOPY_RECEIVE leftover
 and hint tests
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Simon Horman <horms@kernel.org>, Arjun Roy <arjunroy@google.com>, 
	Soheil Hassas Yeganeh <soheil@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Octavian Purdila <tavip@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a kselftest covering TCP_ZEROCOPY_RECEIVE leftover copybuf handling
and recv_skip_hint computation for both IPv4 and IPv6 multi-frag skbs:

- full_mapping_with_copybuf: filling the requested VMA length mid-skb
  must not copy into copybuf or misalign subsequent zerocopy calls.
- unaligned_vma_len_with_copybuf: unaligned zc.length values map
  floor(len / PAGE_SIZE) pages without triggering spurious leftover
  copies, including when exactly one page remains in the skb.
- mid_frag_skip_hint_no_copybuf: when copied_seq is mid-frag,
  recv_skip_hint covers only the remainder of the partial frag rather
  than the entire skb.
- mid_frag_skip_hint_with_copybuf: with a large copybuf, mid-frag
  leftover copy stops at the next page boundary so remaining frags map
  via zerocopy.
- tail_straggler_copybuf: legitimate sub-page tail straggler copying
  continues to work.

Signed-off-by: Octavian Purdila <tavip@google.com>
---
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/tcp_zerocopy_receive.c      | 428 ++++++++++++++++++
 3 files changed, 430 insertions(+)
 create mode 100644 tools/testing/selftests/net/tcp_zerocopy_receive.c

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index 27761239d0699..1684241c97087 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -51,6 +51,7 @@ tcp_fastopen_backup_key
 tcp_inq
 tcp_mmap
 tcp_port_share
+tcp_zerocopy_receive
 tfo
 timestamping
 tls
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce04438149..a78816c3bc303 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -206,6 +206,7 @@ TEST_GEN_PROGS := \
 	so_reserve_mem \
 	tap \
 	tcp_port_share \
+	tcp_zerocopy_receive \
 	tls \
 	udp_splice_checksum \
 # end of TEST_GEN_PROGS
diff --git a/tools/testing/selftests/net/tcp_zerocopy_receive.c b/tools/testing/selftests/net/tcp_zerocopy_receive.c
new file mode 100644
index 0000000000000..92b4f5eac1293
--- /dev/null
+++ b/tools/testing/selftests/net/tcp_zerocopy_receive.c
@@ -0,0 +1,428 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for TCP_ZEROCOPY_RECEIVE leftover copy and recv_skip_hint handling.
+ */
+#define _GNU_SOURCE
+
+#include <arpa/inet.h>
+#include <errno.h>
+#include <linux/tcp.h>
+#include <netinet/in.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+#ifndef SO_ZEROCOPY
+#define SO_ZEROCOPY 60
+#endif
+
+#ifndef MSG_ZEROCOPY
+#define MSG_ZEROCOPY 0x4000000
+#endif
+
+#ifndef TCP_ZEROCOPY_RECEIVE
+#define TCP_ZEROCOPY_RECEIVE 35
+#endif
+
+#ifndef TCP_RECEIVE_ZEROCOPY_FLAG_TLB_CLEAN_HINT
+#define TCP_RECEIVE_ZEROCOPY_FLAG_TLB_CLEAN_HINT 0x1
+#endif
+
+#define NUM_PAGES 8
+#define PARTIAL_OFFSET 100
+
+static bool tcp_timestamps_enabled(void)
+{
+	char buf[16] = {};
+	FILE *f;
+
+	f = fopen("/proc/sys/net/ipv4/tcp_timestamps", "r");
+	if (!f)
+		return true;
+	if (!fgets(buf, sizeof(buf), f)) {
+		fclose(f);
+		return true;
+	}
+	fclose(f);
+	return atoi(buf) != 0;
+}
+
+static void drain_errqueue(int fd)
+{
+	char cbuf[256];
+	struct msghdr msg = {
+		.msg_control = cbuf,
+		.msg_controllen = sizeof(cbuf),
+	};
+
+	while (recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT) >= 0)
+		msg.msg_controllen = sizeof(cbuf);
+}
+
+static void fill_pattern(uint8_t *buf, size_t len)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		buf[i] = (uint8_t)((i * 31 + (i >> 12) * 17 + 1) & 0xff);
+}
+
+FIXTURE(tcp_zerocopy_receive)
+{
+	int cfd;
+	int sfd;
+	size_t page_size;
+	size_t total_len;
+	uint8_t *send_buf;
+	uint8_t *zc_buf;
+	uint8_t *copy_buf;
+};
+
+FIXTURE_VARIANT(tcp_zerocopy_receive)
+{
+	int family;
+};
+
+FIXTURE_VARIANT_ADD(tcp_zerocopy_receive, ipv4)
+{
+	.family = AF_INET,
+};
+
+FIXTURE_VARIANT_ADD(tcp_zerocopy_receive, ipv6)
+{
+	.family = AF_INET6,
+};
+
+FIXTURE_SETUP(tcp_zerocopy_receive)
+{
+	struct sockaddr_storage ss = {};
+	struct tcp_info info = {};
+	socklen_t slen, info_len;
+	int lfd, mss, buf_sz;
+	int one = 1;
+	int ret;
+
+	self->cfd = -1;
+	self->sfd = -1;
+	self->send_buf = MAP_FAILED;
+	self->zc_buf = MAP_FAILED;
+	self->copy_buf = NULL;
+
+	self->page_size = sysconf(_SC_PAGESIZE);
+	self->total_len = NUM_PAGES * self->page_size;
+
+	lfd = socket(variant->family, SOCK_STREAM, 0);
+	if (lfd < 0 && errno == EAFNOSUPPORT)
+		SKIP(return, "address family %d not supported",
+		     variant->family);
+	ASSERT_GE(lfd, 0);
+
+	ASSERT_EQ(setsockopt(lfd, SOL_SOCKET, SO_REUSEADDR,
+			     &one, sizeof(one)), 0);
+
+	mss = self->page_size + (tcp_timestamps_enabled() ? 12 : 0);
+	ret = setsockopt(lfd, IPPROTO_TCP, TCP_MAXSEG, &mss, sizeof(mss));
+	if (ret < 0 && errno == EINVAL) {
+		close(lfd);
+		SKIP(return, "TCP_MAXSEG %d not supported for page_size %zu",
+		     mss, self->page_size);
+	}
+	ASSERT_EQ(ret, 0);
+
+	buf_sz = 4 * 1024 * 1024;
+	ASSERT_EQ(setsockopt(lfd, SOL_SOCKET, SO_RCVBUF,
+			     &buf_sz, sizeof(buf_sz)), 0);
+
+	if (variant->family == AF_INET) {
+		struct sockaddr_in *sin = (struct sockaddr_in *)&ss;
+
+		sin->sin_family = AF_INET;
+		sin->sin_addr.s_addr = htonl(INADDR_LOOPBACK);
+		slen = sizeof(*sin);
+	} else {
+		struct sockaddr_in6 *sin6 = (struct sockaddr_in6 *)&ss;
+
+		sin6->sin6_family = AF_INET6;
+		sin6->sin6_addr = in6addr_loopback;
+		slen = sizeof(*sin6);
+	}
+
+	ret = bind(lfd, (struct sockaddr *)&ss, slen);
+	if (ret < 0 && errno == EADDRNOTAVAIL) {
+		close(lfd);
+		SKIP(return, "loopback address unavailable for family %d",
+		     variant->family);
+	}
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(getsockname(lfd, (struct sockaddr *)&ss, &slen), 0);
+	ASSERT_EQ(listen(lfd, 1), 0);
+
+	self->cfd = socket(variant->family, SOCK_STREAM, 0);
+	ASSERT_GE(self->cfd, 0);
+
+	ASSERT_EQ(setsockopt(self->cfd, SOL_SOCKET, SO_ZEROCOPY,
+			     &one, sizeof(one)), 0);
+	ASSERT_EQ(setsockopt(self->cfd, IPPROTO_TCP, TCP_NODELAY,
+			     &one, sizeof(one)), 0);
+	ASSERT_EQ(setsockopt(self->cfd, IPPROTO_TCP, TCP_MAXSEG,
+			     &mss, sizeof(mss)), 0);
+	ASSERT_EQ(setsockopt(self->cfd, SOL_SOCKET, SO_SNDBUF,
+			     &buf_sz, sizeof(buf_sz)), 0);
+
+	ASSERT_EQ(connect(self->cfd, (struct sockaddr *)&ss, slen), 0);
+
+	self->sfd = accept(lfd, NULL, NULL);
+	close(lfd);
+	ASSERT_GE(self->sfd, 0);
+
+	info_len = sizeof(info);
+	ASSERT_EQ(getsockopt(self->cfd, IPPROTO_TCP, TCP_INFO,
+			     &info, &info_len), 0);
+	if (info.tcpi_snd_mss != self->page_size)
+		SKIP(return, "tcpi_snd_mss %u != page_size %zu",
+		     info.tcpi_snd_mss, self->page_size);
+
+	self->send_buf = mmap(NULL, self->total_len,
+			      PROT_READ | PROT_WRITE,
+			      MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(self->send_buf, MAP_FAILED);
+	fill_pattern(self->send_buf, self->total_len);
+
+	self->zc_buf = mmap(NULL, self->total_len, PROT_READ, MAP_SHARED,
+			    self->sfd, 0);
+	ASSERT_NE(self->zc_buf, MAP_FAILED);
+
+	self->copy_buf = malloc(self->total_len);
+	ASSERT_NE(self->copy_buf, NULL);
+}
+
+FIXTURE_TEARDOWN(tcp_zerocopy_receive)
+{
+	if (self->cfd >= 0) {
+		drain_errqueue(self->cfd);
+		close(self->cfd);
+	}
+	if (self->zc_buf != MAP_FAILED)
+		munmap(self->zc_buf, self->total_len);
+	if (self->send_buf != MAP_FAILED)
+		munmap(self->send_buf, self->total_len);
+	free(self->copy_buf);
+	if (self->sfd >= 0)
+		close(self->sfd);
+}
+
+/*
+ * MSG_ZEROCOPY over loopback triggers skb_copy_ubufs() on receive, producing
+ * order-0, offset-0 PAGE_SIZE frags that satisfy TCP_ZEROCOPY_RECEIVE mapping
+ * requirements (same setup as tcp_mmap.c).
+ */
+static void send_and_wait(struct __test_metadata *_metadata,
+			  FIXTURE_DATA(tcp_zerocopy_receive) *self,
+			  size_t len)
+{
+	size_t sent = 0;
+	int inq = 0;
+	int tries;
+
+	while (sent < len) {
+		ssize_t n = send(self->cfd, self->send_buf + sent,
+				 len - sent, MSG_ZEROCOPY);
+
+		ASSERT_GT(n, 0);
+		sent += n;
+	}
+
+	for (tries = 0; tries < 200; tries++) {
+		ASSERT_EQ(ioctl(self->sfd, FIONREAD, &inq), 0);
+		if ((size_t)inq >= len)
+			break;
+		usleep(10000);
+	}
+	ASSERT_EQ((size_t)inq, len);
+}
+
+static int do_zc_recv(int fd, void *addr, uint32_t len, void *copybuf,
+		      int32_t copybuf_len, struct tcp_zerocopy_receive *zc)
+{
+	socklen_t zc_len = sizeof(*zc);
+
+	memset(zc, 0, sizeof(*zc));
+	zc->address = (uint64_t)(uintptr_t)addr;
+	zc->length = len;
+	zc->copybuf_address = (uint64_t)(uintptr_t)copybuf;
+	zc->copybuf_len = copybuf_len;
+	zc->flags = TCP_RECEIVE_ZEROCOPY_FLAG_TLB_CLEAN_HINT;
+
+	return getsockopt(fd, IPPROTO_TCP, TCP_ZEROCOPY_RECEIVE, zc, &zc_len);
+}
+
+/*
+ * Filling the requested VMA mapping mid-skb must not trigger a leftover copy
+ * into copybuf, which would misalign copied_seq for subsequent zerocopy calls.
+ */
+TEST_F(tcp_zerocopy_receive, full_mapping_with_copybuf)
+{
+	size_t half = self->total_len / 2;
+	struct tcp_zerocopy_receive zc;
+
+	send_and_wait(_metadata, self, self->total_len);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, half,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, half);
+	EXPECT_EQ(zc.copybuf_len, 0);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf, half), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, half,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, half);
+	EXPECT_EQ(zc.copybuf_len, 0);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf + half, half), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+}
+
+/*
+ * Passing an unaligned zc.length maps floor(len / PAGE_SIZE) pages and must
+ * likewise avoid an unaligned copybuf read mid-skb.
+ */
+TEST_F(tcp_zerocopy_receive, unaligned_vma_len_with_copybuf)
+{
+	size_t req_len = 4 * self->page_size - 1;
+	size_t aligned = 3 * self->page_size;
+	size_t total = 7 * self->page_size;
+	struct tcp_zerocopy_receive zc;
+
+	send_and_wait(_metadata, self, total);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, req_len,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, aligned);
+	EXPECT_EQ(zc.copybuf_len, 0);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf, aligned), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, req_len,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, aligned);
+	EXPECT_EQ(zc.copybuf_len, 0);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf + aligned, aligned), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, req_len,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, self->page_size);
+	EXPECT_EQ(zc.copybuf_len, 0);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf + 2 * aligned,
+			 self->page_size), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+}
+
+/*
+ * When copied_seq lands mid-frag inside a multi-frag skb, recv_skip_hint
+ * should cover only the remainder of the partial frag, not the entire skb.
+ */
+TEST_F(tcp_zerocopy_receive, mid_frag_skip_hint_no_copybuf)
+{
+	size_t expected_hint = self->page_size - PARTIAL_OFFSET;
+	size_t rem = self->total_len - self->page_size;
+	struct tcp_zerocopy_receive zc;
+	ssize_t n;
+
+	send_and_wait(_metadata, self, self->total_len);
+
+	n = read(self->sfd, self->copy_buf, PARTIAL_OFFSET);
+	ASSERT_EQ(n, PARTIAL_OFFSET);
+	EXPECT_EQ(memcmp(self->copy_buf, self->send_buf, PARTIAL_OFFSET), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, self->total_len,
+			     NULL, 0, &zc), 0);
+	EXPECT_EQ(zc.length, 0);
+	ASSERT_EQ(zc.recv_skip_hint, expected_hint);
+
+	n = read(self->sfd, self->copy_buf, zc.recv_skip_hint);
+	ASSERT_EQ(n, (ssize_t)expected_hint);
+	EXPECT_EQ(memcmp(self->copy_buf, self->send_buf + PARTIAL_OFFSET,
+			 expected_hint), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, self->total_len,
+			     NULL, 0, &zc), 0);
+	ASSERT_EQ(zc.length, rem);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf + self->page_size,
+			 rem), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+}
+
+/*
+ * With copybuf provided (even larger than a page), mid-frag leftover copy
+ * should stop at the page boundary so the next call maps the remaining pages.
+ */
+TEST_F(tcp_zerocopy_receive, mid_frag_skip_hint_with_copybuf)
+{
+	size_t expected_copy = self->page_size - PARTIAL_OFFSET;
+	size_t rem = self->total_len - self->page_size;
+	struct tcp_zerocopy_receive zc;
+	ssize_t n;
+
+	send_and_wait(_metadata, self, self->total_len);
+
+	n = read(self->sfd, self->copy_buf, PARTIAL_OFFSET);
+	ASSERT_EQ(n, PARTIAL_OFFSET);
+	EXPECT_EQ(memcmp(self->copy_buf, self->send_buf, PARTIAL_OFFSET), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, self->total_len,
+			     self->copy_buf, 2 * self->page_size, &zc), 0);
+	EXPECT_EQ(zc.length, 0);
+	ASSERT_EQ(zc.copybuf_len, (int32_t)expected_copy);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->copy_buf, self->send_buf + PARTIAL_OFFSET,
+			 expected_copy), 0);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, self->total_len,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, rem);
+	EXPECT_EQ(zc.copybuf_len, 0);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf + self->page_size,
+			 rem), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+}
+
+/*
+ * Legitimate sub-page tail straggler copying must continue to work when the
+ * mapping did not fill zc.length.
+ */
+TEST_F(tcp_zerocopy_receive, tail_straggler_copybuf)
+{
+	size_t total = 4 * self->page_size + PARTIAL_OFFSET;
+	size_t aligned = 4 * self->page_size;
+	struct tcp_zerocopy_receive zc;
+
+	send_and_wait(_metadata, self, total);
+
+	ASSERT_EQ(do_zc_recv(self->sfd, self->zc_buf, self->total_len,
+			     self->copy_buf, self->page_size - 1, &zc), 0);
+	ASSERT_EQ(zc.length, aligned);
+	ASSERT_EQ(zc.copybuf_len, PARTIAL_OFFSET);
+	EXPECT_EQ(zc.recv_skip_hint, 0);
+	EXPECT_EQ(memcmp(self->zc_buf, self->send_buf, aligned), 0);
+	EXPECT_EQ(memcmp(self->copy_buf, self->send_buf + aligned,
+			 PARTIAL_OFFSET), 0);
+	ASSERT_EQ(madvise(self->zc_buf, zc.length, MADV_DONTNEED), 0);
+}
+
+TEST_HARNESS_MAIN
-- 
2.56.1.987.g2ec0ab4260-goog

