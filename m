Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300536;
	b=HRjlPZKzd9i7vRFoSJ2H7t6SP1p+hR5v04fLkI7Ki5OGl+L1H7J9RjKuOmENFqecTAPY
	 CNF0N73mzHSPhDnFrLfRvXezwx8l0dsUaU6TtCnJFWC52qAk/No26cnjXT0CLv+Tsd73c
	 +/jfAaKsK0+zahEOimZjPj6BWItWlrk93qXhoesBucB/VunvlDyQ4DRDhS45K/GilYF0F
	 oZtZ02Sph7PfEbe1R3C9YlWsQuhxYrScDjunlqmBuGJ0XpTveHfDuIB595pCU8pJdnz5G
	 On9E4TdmbBNs3icNDNNU/jQtUQb5VxQNYTLPtLuthClp6yNdtrtBRYZoXGzxhcvu8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qf7obt77fcztZyWGhyffgiLWDOva4rNPdcEkTPksU5k=;
	b=0rmwNgNcoGthVPYxQXOuoAUHdl/FSOE78fI6nup0D3PxAsVrmcAfZ+Fw91bZ8wfS/I9P
	 /PgsLRD8CDHmIzmzxu0L0TOwcB9j1Mvcz8XdPgcn86JGzsH7f1I45q4ZjY3PaWKyMLhNr
	 86CiIVXsg/kICTvQEaOu0dkzwxRQJFpFYHuJ/WSHoca5txyGrQJz2VrQI+NSm4y8HBBTE
	 m9zith2DbmTuPU1Om9dhraDtEQeAsASgHW7VijDudD/SRODNgDHQ0PA/knGFS+6kzpvT7
	 SWl+5tcGRnzkxI+tepF8yWLJH6E+cqpglth6opwZs9VT7UMIB/vTTG4rw6t//HJC73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmm3Rg2H;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5120C606A334
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 12:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5120C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmm3Rg2H
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so3048412eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 04:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300532; x=1796905332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qf7obt77fcztZyWGhyffgiLWDOva4rNPdcEkTPksU5k=;
        b=cmm3Rg2HUmgiEhxnH1Xx9vPnw9hKhVJxdaVmGJJc+lhub/+K8tVp19ewxCvJ8uPNV3
         KXg5xMwvI+kWaFlseG1koww33OS+RWFdsOhLnS9M4ATxQUCVx14K86aCPcIaQ2a4Rvzt
         stIYL3c1Yilt3WueJKUKTRKG5pFGscHLI+G2qJ8YebPGwMi4BcTffqaNVHxeAFnID+sp
         Ofv0n7jO3RMm6OWeGdwEk4jj6g84sLOE/FyqVJELuSVKXrXfo2birnYP1HOfFbequK+R
         HNzatHAGAvnQz0TOu4YjGYB8eZcDOWL7vLIt7S6wrVuo/Th8JZVKWWFPXnrhHFzLpXBD
         S4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300532; x=1796905332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qf7obt77fcztZyWGhyffgiLWDOva4rNPdcEkTPksU5k=;
        b=POpui14e2vXxzMTZvcywu70hKAemIJggKpROd13+1oQvd6KNQQBizbelE59Kqwk9u3
         5DcmNJpLY0gw1m3ebbVEAglu74FO/ivQyOC6gknXqNzsI3q0x1/0RgMw4U5zPQlYdvyD
         +ty+OOY7vJ1AkUBtS2CAKr652BDJKMqBBrEjmoiTznyHZ2bCuiv6+8zMpxXcfynAqSGV
         drrIosrBwAICzA+zL+FF6whOG2+PedPq7dB0V64sZRiwxo2Je/FbooJ4aQFatFVClfbe
         oiBwfH4vMsRkNW3U/VTbvg6Zwgv27jzm2L+1hUYQopDe1PvGSH3XGOQ6ybDT2lEydykn
         Av8g==
X-Forwarded-Encrypted: i=1; AL+hErEuEbtFLuHqVDuxT9f83lkVYo81Ew+SM19YwHXbd+2yAKbpkcdaLRqr0slhLBx1UNlNn4Vli4euYogaNOtFk9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z80+J9pyHdHfSVIY2Q1Oo+Mrl5vc1R7VQMtuGhyniNsR49G0Wbw
	TVT0IHsO9FVqQpNCIu65IAKSgA7sdm9n3015gz3jqcQyhv/y3IfJjN8GIVo/9oPejg==
X-Gm-Gg: AZFdTZc8tgWvk4DWPBY4yXcTSgP3aBP5hnOguWoKFwC+sFNlXkj6RH7rXXW/9vL9EBL
	cXXcmy/e/pO1VDV/rxIfKkurYdPHTi0cnvMInwrX+alV8YsDPiVb4470WxMA8hFK9ALFyaCil/i
	kgBv2TlVBMpQs3dCAzHL/nR4WohQ04WgiP9669IRgwmcf3mTEIQPgWPS2M6papUy5FNKiuEyPyk
	RjcT6ihjGf4LvJqp62RPM55Gi2J/+RveCUEuSaDZaaGo78yMSk0pplPhhPfYpaFsu7y2c2TpU6J
	R3OtMiBbQzUuCkS+yK5rBqKFqfBek8FHHXTHG8avTxQVNIq0yNDAGPstTObBElrBUj/Fi4NKu3H
	T12hiZwZq+t9y2tlDBgB/CqwPyLWsCFocnY1tR9q4dQGt539NE0I8bFeDKXvYIPZ+86bSAQ8h+n
	+/eqpU95fxiu8MTyIvhf0wxITh8z1lhvNlDYzN6dVXUt2beG/kApDpesR7AKiGurTt7o/la1TuL
	2hKlTz7JI0IEX8HyPKi3xqoeuNOH4IZCg3j5muDbgETbvVg1Y4n+abjmeoOPJTcbzL10GZ7JI29
	hjVutFx/YIImTe42bmMZbsg=
X-Received: by 2002:a05:693c:42da:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38695e790e1mr37727337eec.28.1796300531833;
        Thu, 03 Dec 2026 04:22:11 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:1f38::29e:f6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm163236914eec.11.2026.12.03.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:11 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: mani@kernel.org,
	shuah@kernel.org
Cc: hangbin.liu@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v4] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 17:51:45 +0530
Message-ID: <20261203122145.144381-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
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

net/qrtr has no test coverage in tools/testing/selftests, although the
behaviour it exposes to userspace is well defined and testable without
Qualcomm hardware: the local node always exists, and CONFIG_QRTR_TUN lets a
test act as a QRTR endpoint.

Add tools/testing/selftests/net/qrtr with two programs.

qrtr_sock covers the AF_QIPCRTR socket contract: the ephemeral port range
and the CAP_NET_ADMIN boundary documented above qrtr_port_assign(), the
bind() rule that an address must name the socket's own node, rebinding,
EADDRINUSE on a taken port, auto-bind on send, and local datagram delivery.

qrtr_endpoint covers frame validation in qrtr_endpoint_post() by writing
crafted frames to /dev/qrtr-tun: length alignment, unknown protocol
versions, truncated headers, bad declared sizes, control types whose
payload is too small or which are addressed to an ordinary port, and the
legacy 16-bit control port. Where possible each rejected frame fails only
the check its test is named for, so removing that check makes the test
fail. This is not possible for the two header length checks, nor on 64-bit
for the size-larger-than-frame check; the test comments say why.

qrtr.sh loads the qrtr and qrtr-tun modules and runs both programs. The
tests still skip on their own if the socket family or /dev/qrtr-tun is
genuinely unavailable, so the suite is harmless on non-Qualcomm configs.
If neither program passes a test, qrtr.sh exits with the kselftest skip
code, so the run is reported as skipped rather than passed.

The tests were written with the help of an LLM coding assistant, from a
prompt asking for selftests covering the AF_QIPCRTR socket contract and
qrtr_endpoint_post() frame validation. Both C files and this changelog were
drafted that way, then reviewed, corrected and run by hand. Writing them
corrected two assumptions about the interface: that bind() treats
sq_node == 0 as "any node", and that rebinding an already bound socket
fails.

Tested-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---

v4:
 - zero_size wrote a full frame with a declared size of 0, so the frame
   length check rejected it too and the test still passed with the
   zero-size check removed; write only the header (Sashiko review of v2
   and v3)
 - unaligned_length had the same problem: a version 1 frame that passes
   the frame length check is always a multiple of four bytes, so use a
   version 2 header with three option bytes instead
 - say in the comments which checks cannot be isolated (both header
   length checks, and on 64-bit size larger than frame), and drop the
   claim that each frame is malformed in exactly one way
 - the file comment said every check in qrtr_endpoint_post() is reachable
   through qrtr-tun; len == 0 is not, qrtr-tun rejects it first
 - qrtr_sock: bind_privileged_port checked the EACCES side only when run
   as a normal user, so as root it could not notice the CAP_NET_ADMIN
   check being removed. Drop CAP_NET_ADMIN inside the test and check both
   sides in one run, at the port just below the ephemeral range;
   bind_unprivileged_port drops it too before binding
 - qrtr_sock: no test checked the node a new socket is created on;
   getsockname_unbound now checks that it is not 0
 - qrtr.sh: when every test in both programs skipped (for example run as
   a normal user in a new network namespace), kselftest still reported
   ok; exit with KSFT_SKIP then. A failure in either program still wins
 - keep Hangbin's Tested-by from v3; the test changes above came after
   his run

Link: https://lore.kernel.org/r/20261202120303.257866-1-muralikrishna2444b@gmail.com [v3]
Link: https://lore.kernel.org/r/20261201104515.45339-1-muralikrishna2444b@gmail.com [v2]
Link: https://lore.kernel.org/r/20261124150753.115914-1-muralikrishna2444b@gmail.com [v1]

To check that each test depends on the check it is aimed at, I built a
QEMU kernel (x86_64, KASAN) for each of 11 single changes to
qrtr_endpoint_post(), each removing one check or normalisation (for the
version check, unknown versions were parsed as version 1 instead). Eight
of the changes make exactly one test fail, the one aimed at that check.
The other three, removing either header length check or the
size-larger-than-frame check, make no test fail, as the comments now
explain; with either header length check removed, KASAN reports an
out-of-bounds read. With the unmodified kernel all 13 qrtr_endpoint tests
and all 12 qrtr_sock tests pass. v3's tests caught six of the eleven
changes.

The same was done for qrtr_sock, with 15 single changes to the socket
code in af_qrtr.c, run both as root and as a normal user. With these tests
14 of the changes make the test or tests aimed at them fail in both runs.
Run as root, v3's tests missed three: the CAP_NET_ADMIN check, the node a
socket is created on, and the clearing of the padding in the address
recvmsg() returns. The padding change is still not caught: the test kernel
zeroes stack memory, so the leak it guards against cannot happen there.

Run as root through qrtr.sh on a stock x86_64 kernel (7.0.0-44-generic):

  # Totals: pass:12 fail:0 xfail:0 xpass:0 skip:0 error:0
  # Totals: pass:13 fail:0 xfail:0 xpass:0 skip:0 error:0

 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/net/qrtr/.gitignore   |   3 +
 tools/testing/selftests/net/qrtr/Makefile     |  13 +
 tools/testing/selftests/net/qrtr/config       |   2 +
 tools/testing/selftests/net/qrtr/qrtr.sh      |  43 ++
 .../selftests/net/qrtr/qrtr_endpoint.c        | 394 ++++++++++++++++++
 tools/testing/selftests/net/qrtr/qrtr_sock.c  | 356 ++++++++++++++++
 8 files changed, 813 insertions(+)
 create mode 100644 tools/testing/selftests/net/qrtr/.gitignore
 create mode 100644 tools/testing/selftests/net/qrtr/Makefile
 create mode 100644 tools/testing/selftests/net/qrtr/config
 create mode 100755 tools/testing/selftests/net/qrtr/qrtr.sh
 create mode 100644 tools/testing/selftests/net/qrtr/qrtr_endpoint.c
 create mode 100644 tools/testing/selftests/net/qrtr/qrtr_sock.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 97308edec53d..cce309b30308 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23174,6 +23174,7 @@ S:	Maintained
 F:	include/trace/events/qrtr.h
 F:	include/uapi/linux/qrtr.h
 F:	net/qrtr/
+F:	tools/testing/selftests/net/qrtr/
 
 QUALCOMM IPCC MAILBOX DRIVER
 M:	Manivannan Sadhasivam <mani@kernel.org>
diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index c55d7792b27c..3d0916b60f45 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -97,6 +97,7 @@ TARGETS += net/openvswitch
 TARGETS += net/ovpn
 TARGETS += net/packetdrill
 TARGETS += net/ppp
+TARGETS += net/qrtr
 TARGETS += net/rds
 TARGETS += net/tcp_ao
 TARGETS += nfsd
diff --git a/tools/testing/selftests/net/qrtr/.gitignore b/tools/testing/selftests/net/qrtr/.gitignore
new file mode 100644
index 000000000000..cc2ea8a2b665
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/.gitignore
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+qrtr_endpoint
+qrtr_sock
diff --git a/tools/testing/selftests/net/qrtr/Makefile b/tools/testing/selftests/net/qrtr/Makefile
new file mode 100644
index 000000000000..f9814a5c3b4d
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/Makefile
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+top_srcdir := ../../../../..
+
+CFLAGS += $(KHDR_INCLUDES) -Wall -Wextra -Wno-unused-parameter
+
+TEST_PROGS := qrtr.sh
+
+TEST_GEN_PROGS_EXTENDED := \
+	qrtr_endpoint \
+	qrtr_sock \
+# end of TEST_GEN_PROGS_EXTENDED
+
+include ../../lib.mk
diff --git a/tools/testing/selftests/net/qrtr/config b/tools/testing/selftests/net/qrtr/config
new file mode 100644
index 000000000000..0bdb8a4c5211
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/config
@@ -0,0 +1,2 @@
+CONFIG_QRTR=m
+CONFIG_QRTR_TUN=m
diff --git a/tools/testing/selftests/net/qrtr/qrtr.sh b/tools/testing/selftests/net/qrtr/qrtr.sh
new file mode 100755
index 000000000000..a5f162640966
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr.sh
@@ -0,0 +1,43 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+#
+# Run the QRTR selftests.
+#
+# CONFIG_QRTR and CONFIG_QRTR_TUN are modules in this directory's config, so
+# load them before running: a test that skips because a module was not loaded
+# reports the same "not run" as a test with nothing to check, which hides a
+# regression instead of showing it. Both modprobes are quiet and their failure
+# is ignored, so a built-in or absent QRTR still reaches the tests, which skip
+# on their own if the socket family or /dev/qrtr-tun really is unavailable.
+#
+# kselftest_harness exits KSFT_PASS even when every test skipped, so the exit
+# status cannot tell a skip from a pass. Read each program's Totals line
+# instead: if neither program passed a single test, exit KSFT_SKIP. A failure
+# in either program always wins.
+
+ksft_skip=4
+
+cd "$(dirname "$0")" || exit 1
+
+modprobe -q qrtr 2>/dev/null
+modprobe -q qrtr-tun 2>/dev/null
+
+tmp=$(mktemp -d) || exit 1
+trap 'rm -rf "$tmp"' EXIT
+
+ret=0
+ran=0
+
+for t in qrtr_sock qrtr_endpoint; do
+	echo "# $t"
+	{ ./"$t" 2>&1; echo $? >"$tmp/rc"; } | tee "$tmp/out"
+	[ "$(cat "$tmp/rc")" = 0 ] || ret=1
+	grep -q '^# Totals: pass:0 ' "$tmp/out" || ran=1
+done
+
+if [ $ret -eq 0 ] && [ $ran -eq 0 ]; then
+	echo "# no QRTR test ran"
+	exit $ksft_skip
+fi
+
+exit $ret
diff --git a/tools/testing/selftests/net/qrtr/qrtr_endpoint.c b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
new file mode 100644
index 000000000000..e24650c1d0a3
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
@@ -0,0 +1,394 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for QRTR frame validation in qrtr_endpoint_post().
+ *
+ * /dev/qrtr-tun (CONFIG_QRTR_TUN) lets userspace act as a QRTR endpoint:
+ * a write() is copied and handed to qrtr_endpoint_post(), so its length and
+ * header checks (apart from len == 0, which qrtr-tun rejects itself) are
+ * reachable from here with no Qualcomm hardware. A rejected frame makes
+ * write() fail with EINVAL; an accepted one returns the full length.
+ *
+ * Where possible, each rejected frame below fails only the check its test is
+ * named for, so removing that check makes the test fail. That is not possible
+ * for the version 1 and version 2 header length checks, nor on 64-bit for the
+ * size-larger-than-frame check: other length checks reject the same frames,
+ * so removing one of them does not change what write() returns. Those tests
+ * still check that such frames are refused.
+ *
+ * On-wire header fields are little endian, and qrtr_endpoint_post() reads the
+ * version from the first byte of the frame and decodes the rest with
+ * le32_to_cpu()/le16_to_cpu(), so every multi-byte field is built with
+ * htole32()/htole16() rather than in host order.
+ */
+
+#include <endian.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <string.h>
+#include <unistd.h>
+
+#include <linux/qrtr.h>
+#include <sys/socket.h>
+
+#include "../../kselftest_harness.h"
+
+/* From net/qrtr/af_qrtr.c */
+#define QRTR_PROTO_VER_1	1
+#define QRTR_PROTO_VER_2	3
+#define QRTR_PORT_CTRL_LEGACY	0xffff
+
+/* A node id for the test endpoint, distinct from the local node (1). */
+#define TEST_SRC_NODE		5
+
+/* An ordinary (non-control) port, inside the unprivileged ephemeral range. */
+#define TEST_NORMAL_PORT	0x4321
+
+struct qrtr_hdr_v1 {
+	__le32 version;
+	__le32 type;
+	__le32 src_node_id;
+	__le32 src_port_id;
+	__le32 confirm_rx;
+	__le32 size;
+	__le32 dst_node_id;
+	__le32 dst_port_id;
+} __attribute__((packed));
+
+struct qrtr_hdr_v2 {
+	uint8_t version;
+	uint8_t type;
+	uint8_t flags;
+	uint8_t optlen;
+	__le32 size;
+	__le16 src_node_id;
+	__le16 src_port_id;
+	__le16 dst_node_id;
+	__le16 dst_port_id;
+};
+
+/* One header plus one control packet: the smallest realistic valid frame. */
+struct v1_frame {
+	struct qrtr_hdr_v1 hdr;
+	struct qrtr_ctrl_pkt pkt;
+} __attribute__((packed));
+
+static void v1_init(struct v1_frame *f, uint32_t type)
+{
+	memset(f, 0, sizeof(*f));
+	f->hdr.version = htole32(QRTR_PROTO_VER_1);
+	f->hdr.type = htole32(type);
+	f->hdr.src_node_id = htole32(TEST_SRC_NODE);
+	f->hdr.src_port_id = htole32(QRTR_PORT_CTRL);
+	f->hdr.size = htole32(sizeof(f->pkt));
+	f->hdr.dst_node_id = htole32(0);
+	f->hdr.dst_port_id = htole32(QRTR_PORT_CTRL);
+	f->pkt.cmd = htole32(type);
+}
+
+/*
+ * Bind a fresh socket to a given port on the local node. Returns the fd, or
+ * -1 with errno set. bind() insists the address name the socket's own node,
+ * so that is read back from the socket rather than assumed.
+ */
+static int qrtr_bind_local(int *fdp, uint32_t port)
+{
+	struct sockaddr_qrtr sq = {};
+	socklen_t len = sizeof(sq);
+	int fd;
+
+	fd = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	if (fd < 0)
+		return -1;
+
+	if (getsockname(fd, (struct sockaddr *)&sq, &len)) {
+		close(fd);
+		return -1;
+	}
+
+	sq.sq_family = AF_QIPCRTR;
+	sq.sq_port = port;
+
+	if (bind(fd, (struct sockaddr *)&sq, sizeof(sq))) {
+		close(fd);
+		return -1;
+	}
+
+	*fdp = fd;
+	return 0;
+}
+
+FIXTURE(tun)
+{
+	int fd;
+};
+
+FIXTURE_SETUP(tun)
+{
+	self->fd = open("/dev/qrtr-tun", O_RDWR | O_NONBLOCK);
+	if (self->fd < 0) {
+		if (errno == ENOENT)
+			SKIP(return,
+			     "no /dev/qrtr-tun: modprobe qrtr-tun, or CONFIG_QRTR_TUN=n");
+		if (errno == EACCES || errno == EPERM)
+			SKIP(return, "/dev/qrtr-tun needs root");
+		ASSERT_LE(0, self->fd);
+	}
+}
+
+FIXTURE_TEARDOWN(tun)
+{
+	if (self->fd >= 0)
+		close(self->fd);
+}
+
+/* Baseline: a well formed HELLO to the control port is accepted. */
+TEST_F(tun, valid_hello)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+
+	EXPECT_EQ((ssize_t)sizeof(f), write(self->fd, &f, sizeof(f)));
+}
+
+/*
+ * A length that is not a multiple of four is rejected before anything else.
+ * A version 1 frame cannot isolate that check, because its header is 32 bytes
+ * and the length must equal the padded payload plus the header. A version 2
+ * header with three option bytes can: the frame below is 16 + 3 + 20 bytes,
+ * consistent with its declared size and addressed to the control port, so the
+ * alignment check is the only thing that rejects it.
+ */
+TEST_F(tun, unaligned_length)
+{
+	uint8_t buf[sizeof(struct qrtr_hdr_v2) + 3 +
+		    sizeof(struct qrtr_ctrl_pkt)] = {};
+	struct qrtr_ctrl_pkt pkt = {};
+	struct qrtr_hdr_v2 hdr = {};
+
+	hdr.version = QRTR_PROTO_VER_2;
+	hdr.type = QRTR_TYPE_HELLO;
+	hdr.optlen = 3;
+	hdr.size = htole32(sizeof(pkt));
+	hdr.src_node_id = htole16(TEST_SRC_NODE);
+	hdr.src_port_id = htole16((uint16_t)QRTR_PORT_CTRL);
+	hdr.dst_port_id = htole16((uint16_t)QRTR_PORT_CTRL);
+	pkt.cmd = htole32(QRTR_TYPE_HELLO);
+
+	memcpy(buf, &hdr, sizeof(hdr));
+	memcpy(buf + sizeof(hdr) + 3, &pkt, sizeof(pkt));
+
+	EXPECT_EQ(-1, write(self->fd, buf, sizeof(buf)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/*
+ * Only protocol versions 1 and 3 exist. Apart from the version byte both
+ * frames are valid version 1 HELLOs, so an unknown version parsed as
+ * version 1 would be accepted.
+ */
+TEST_F(tun, bad_version)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.version = htole32(2);
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.version = htole32(0xff);
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/*
+ * A frame shorter than the version 1 header cannot carry one. The size checks
+ * reject these too, so without this check write() still fails, but the
+ * header is read past the end of the frame (KASAN reports it).
+ */
+TEST_F(tun, truncated_v1_header)
+{
+	struct v1_frame f;
+	size_t len;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+
+	for (len = 4; len < sizeof(struct qrtr_hdr_v1); len += 4) {
+		EXPECT_EQ(-1, write(self->fd, &f, len));
+		EXPECT_EQ(EINVAL, errno);
+	}
+}
+
+/*
+ * A frame shorter than the version 2 header cannot carry one. As above, the
+ * size checks also reject these; this check is what stops the header being
+ * read past the end of the frame.
+ */
+TEST_F(tun, truncated_v2_header)
+{
+	struct qrtr_hdr_v2 hdr = {};
+	size_t len;
+
+	hdr.version = QRTR_PROTO_VER_2;
+	hdr.type = QRTR_TYPE_HELLO;
+
+	for (len = 4; len < sizeof(hdr); len += 4) {
+		EXPECT_EQ(-1, write(self->fd, &hdr, len));
+		EXPECT_EQ(EINVAL, errno);
+	}
+}
+
+/*
+ * A declared payload size of zero is rejected. Only the header is written, so
+ * the frame length equals the header length plus the (empty) padded payload
+ * and the zero-size check is the only thing that rejects it.
+ */
+TEST_F(tun, zero_size)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.size = htole32(0);
+
+	EXPECT_EQ(-1, write(self->fd, &f.hdr, sizeof(f.hdr)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/*
+ * A declared size larger than the frame is rejected: it would over-read. The
+ * frame length check rejects this frame as well, so this test cannot tell the
+ * two checks apart; on 64-bit no frame can.
+ */
+TEST_F(tun, size_exceeds_frame)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.size = htole32(sizeof(f) + 64);
+
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/* The frame length must be exactly the header plus the padded payload. */
+TEST_F(tun, size_does_not_match_length)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	/* Fits in the frame, but leaves four unaccounted trailing bytes. */
+	f.hdr.size = htole32(sizeof(f.pkt) - 4);
+
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/*
+ * NEW_SERVER and RESUME_TX are parsed as a struct qrtr_ctrl_pkt, so a
+ * payload too small to hold one must be rejected rather than read past.
+ */
+TEST_F(tun, control_payload_too_small)
+{
+	struct {
+		struct qrtr_hdr_v1 hdr;
+		uint32_t body;
+	} __attribute__((packed)) f;
+
+	memset(&f, 0, sizeof(f));
+	f.hdr.version = htole32(QRTR_PROTO_VER_1);
+	f.hdr.src_node_id = htole32(TEST_SRC_NODE);
+	f.hdr.src_port_id = htole32(QRTR_PORT_CTRL);
+	f.hdr.size = htole32(sizeof(f.body));
+	f.hdr.dst_port_id = htole32(QRTR_PORT_CTRL);
+
+	f.hdr.type = htole32(QRTR_TYPE_NEW_SERVER);
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+
+	f.hdr.type = htole32(QRTR_TYPE_RESUME_TX);
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/*
+ * DATA addressed to an ordinary port is accepted and delivered. This is the
+ * positive half of control_type_to_normal_port below: it shows that a frame
+ * to TEST_NORMAL_PORT does reach qrtr_port_lookup() and succeeds, so the
+ * EINVAL that test expects can only come from the control-type check.
+ */
+TEST_F(tun, data_to_normal_port)
+{
+	struct v1_frame f;
+	int peer;
+
+	if (qrtr_bind_local(&peer, TEST_NORMAL_PORT))
+		SKIP(return, "cannot bind AF_QIPCRTR port (CONFIG_QRTR=n?)");
+
+	v1_init(&f, QRTR_TYPE_DATA);
+	f.hdr.dst_port_id = htole32(TEST_NORMAL_PORT);
+
+	EXPECT_EQ((ssize_t)sizeof(f), write(self->fd, &f, sizeof(f)));
+
+	close(peer);
+}
+
+/*
+ * Only DATA and RESUME_TX may be addressed to an ordinary port. A control
+ * message aimed at a normal port is rejected.
+ *
+ * A socket must be bound to the destination port for this to mean anything:
+ * with nothing bound, qrtr_port_lookup() fails and qrtr_endpoint_post()
+ * returns -EINVAL from there instead, so the test would still pass if the
+ * control-type check were removed.
+ */
+TEST_F(tun, control_type_to_normal_port)
+{
+	struct v1_frame f;
+	int peer;
+
+	if (qrtr_bind_local(&peer, TEST_NORMAL_PORT))
+		SKIP(return, "cannot bind AF_QIPCRTR port (CONFIG_QRTR=n?)");
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.dst_port_id = htole32(TEST_NORMAL_PORT);
+
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+
+	close(peer);
+}
+
+/* The legacy 16-bit control port number is still understood. */
+TEST_F(tun, legacy_control_port)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.dst_port_id = htole32(QRTR_PORT_CTRL_LEGACY);
+
+	EXPECT_EQ((ssize_t)sizeof(f), write(self->fd, &f, sizeof(f)));
+}
+
+/* A version 2 header is accepted on its own terms. */
+TEST_F(tun, valid_v2_hello)
+{
+	struct {
+		struct qrtr_hdr_v2 hdr;
+		struct qrtr_ctrl_pkt pkt;
+	} f;
+
+	memset(&f, 0, sizeof(f));
+	f.hdr.version = QRTR_PROTO_VER_2;
+	f.hdr.type = QRTR_TYPE_HELLO;
+	f.hdr.size = htole32(sizeof(f.pkt));
+	f.hdr.src_node_id = htole16(TEST_SRC_NODE);
+	f.hdr.src_port_id = htole16((uint16_t)QRTR_PORT_CTRL);
+	f.hdr.dst_port_id = htole16((uint16_t)QRTR_PORT_CTRL);
+	f.pkt.cmd = htole32(QRTR_TYPE_HELLO);
+
+	EXPECT_EQ((ssize_t)sizeof(f), write(self->fd, &f, sizeof(f)));
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/net/qrtr/qrtr_sock.c b/tools/testing/selftests/net/qrtr/qrtr_sock.c
new file mode 100644
index 000000000000..96ff91f21d76
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr_sock.c
@@ -0,0 +1,356 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for the AF_QIPCRTR socket address family.
+ *
+ * These exercise the port assignment contract documented above
+ * qrtr_port_assign() in net/qrtr/af_qrtr.c, the bind() address rules in
+ * qrtr_bind(), and local datagram delivery between two sockets on the local
+ * node. No QRTR endpoint and no Qualcomm hardware is required: the local
+ * node always exists.
+ */
+
+#include <errno.h>
+#include <string.h>
+#include <unistd.h>
+
+#include <linux/capability.h>
+#include <linux/qrtr.h>
+#include <sys/socket.h>
+#include <sys/syscall.h>
+
+#include "../../kselftest_harness.h"
+
+/* From net/qrtr/af_qrtr.c. Ports below the ephemeral range are privileged. */
+#define QRTR_MIN_EPH_SOCKET	0x4000u
+#define QRTR_MAX_EPH_SOCKET	0x7fffu
+
+FIXTURE(qrtr)
+{
+	int fd;
+	__u32 node;	/* this socket's own node id */
+};
+
+FIXTURE_SETUP(qrtr)
+{
+	struct sockaddr_qrtr sq = {};
+	socklen_t len = sizeof(sq);
+
+	self->fd = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	if (self->fd < 0 &&
+	    (errno == EAFNOSUPPORT || errno == EPROTONOSUPPORT))
+		SKIP(return, "AF_QIPCRTR not supported (CONFIG_QRTR=n?)");
+	ASSERT_LE(0, self->fd);
+
+	/*
+	 * A fresh socket already knows which node it lives on; bind() insists
+	 * on being given that same value, so every test needs it.
+	 */
+	ASSERT_EQ(0, getsockname(self->fd, (struct sockaddr *)&sq, &len));
+	self->node = sq.sq_node;
+}
+
+FIXTURE_TEARDOWN(qrtr)
+{
+	if (self->fd >= 0)
+		close(self->fd);
+}
+
+static int qrtr_bind_port(int fd, __u32 node, __u32 port)
+{
+	struct sockaddr_qrtr sq = {
+		.sq_family = AF_QIPCRTR,
+		.sq_node = node,
+		.sq_port = port,
+	};
+
+	return bind(fd, (struct sockaddr *)&sq, sizeof(sq));
+}
+
+/*
+ * The port checks below depend on CAP_NET_ADMIN, and selftests usually run as
+ * root. Reading and dropping the effective capability lets one run check both
+ * sides of the check. The harness forks per test, so a drop stays in that test.
+ */
+static int net_admin_caps(struct __user_cap_data_struct *data)
+{
+	struct __user_cap_header_struct hdr = {
+		.version = _LINUX_CAPABILITY_VERSION_3,
+	};
+
+	return syscall(SYS_capget, &hdr, data);
+}
+
+static bool has_net_admin(void)
+{
+	struct __user_cap_data_struct data[_LINUX_CAPABILITY_U32S_3] = {};
+
+	return !net_admin_caps(data) &&
+	       (data[0].effective & (1u << CAP_NET_ADMIN));
+}
+
+static int drop_net_admin(void)
+{
+	struct __user_cap_data_struct data[_LINUX_CAPABILITY_U32S_3] = {};
+	struct __user_cap_header_struct hdr = {
+		.version = _LINUX_CAPABILITY_VERSION_3,
+	};
+
+	if (net_admin_caps(data))
+		return -1;
+	data[0].effective &= ~(1u << CAP_NET_ADMIN);
+	return syscall(SYS_capset, &hdr, data);
+}
+
+static __u32 qrtr_port(struct __test_metadata *_metadata, int fd)
+{
+	struct sockaddr_qrtr sq = {};
+	socklen_t len = sizeof(sq);
+
+	ASSERT_EQ(0, getsockname(fd, (struct sockaddr *)&sq, &len));
+	return sq.sq_port;
+}
+
+/* A socket is unbound until it is bound: getsockname() reports port 0. */
+TEST_F(qrtr, getsockname_unbound)
+{
+	struct sockaddr_qrtr sq = {};
+	socklen_t len = sizeof(sq);
+
+	ASSERT_EQ(0, getsockname(self->fd, (struct sockaddr *)&sq, &len));
+	EXPECT_EQ(sizeof(sq), (size_t)len);
+	EXPECT_EQ(AF_QIPCRTR, sq.sq_family);
+	EXPECT_EQ(0u, sq.sq_port);
+	/*
+	 * A socket is created on the local node, which is never 0. Without
+	 * this check a socket left on node 0 would pass every other test,
+	 * since they all take the node from getsockname().
+	 */
+	EXPECT_NE(0u, sq.sq_node);
+}
+
+/*
+ * bind() requires the address to name the socket's own node. Unlike most
+ * families, zero does not mean "any node".
+ */
+TEST_F(qrtr, bind_foreign_node_rejected)
+{
+	EXPECT_EQ(-1, qrtr_bind_port(self->fd, self->node + 1, 0));
+	EXPECT_EQ(EINVAL, errno);
+
+	if (self->node != 0) {
+		EXPECT_EQ(-1, qrtr_bind_port(self->fd, 0, 0));
+		EXPECT_EQ(EINVAL, errno);
+	}
+}
+
+/* A too-short or wrong-family address is rejected. */
+TEST_F(qrtr, bind_bad_addr)
+{
+	struct sockaddr_qrtr sq = {
+		.sq_family = AF_QIPCRTR,
+		.sq_node = self->node,
+		.sq_port = 0,
+	};
+
+	EXPECT_EQ(-1, bind(self->fd, (struct sockaddr *)&sq, sizeof(sq) - 1));
+	EXPECT_EQ(EINVAL, errno);
+
+	sq.sq_family = AF_INET;
+	EXPECT_EQ(-1, bind(self->fd, (struct sockaddr *)&sq, sizeof(sq)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/*
+ * Binding port 0 assigns an ephemeral port inside the documented range. Only
+ * the lower bound is observable here: the first free port is taken, so the
+ * upper bound would need the whole range in use.
+ */
+TEST_F(qrtr, bind_ephemeral_in_range)
+{
+	__u32 port;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, 0));
+
+	port = qrtr_port(_metadata, self->fd);
+	EXPECT_LE(QRTR_MIN_EPH_SOCKET, port);
+	EXPECT_GE(QRTR_MAX_EPH_SOCKET, port);
+}
+
+/*
+ * A port at or above the ephemeral range may be claimed by any user, so the
+ * bind must succeed even with CAP_NET_ADMIN dropped.
+ */
+TEST_F(qrtr, bind_unprivileged_port)
+{
+	const __u32 want = QRTR_MIN_EPH_SOCKET + 0x1000;
+
+	ASSERT_EQ(0, drop_net_admin());
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, want));
+	EXPECT_EQ(want, qrtr_port(_metadata, self->fd));
+}
+
+/*
+ * A port below the ephemeral range requires CAP_NET_ADMIN. With the
+ * capability the bind succeeds; after dropping it, a bind just below the
+ * range must fail with EACCES. Run as root, both sides are checked.
+ */
+TEST_F(qrtr, bind_privileged_port)
+{
+	int other;
+
+	if (has_net_admin()) {
+		EXPECT_EQ(0, qrtr_bind_port(self->fd, self->node, 0x100));
+		ASSERT_EQ(0, drop_net_admin());
+	}
+
+	other = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, other);
+
+	EXPECT_EQ(-1, qrtr_bind_port(other, self->node,
+				     QRTR_MIN_EPH_SOCKET - 1));
+	EXPECT_EQ(EACCES, errno);
+
+	close(other);
+}
+
+/* Two sockets cannot hold the same port. */
+TEST_F(qrtr, bind_port_in_use)
+{
+	const __u32 port = QRTR_MIN_EPH_SOCKET + 0x2000;
+	int other;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, port));
+
+	other = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, other);
+
+	EXPECT_EQ(-1, qrtr_bind_port(other, self->node, port));
+	EXPECT_EQ(EADDRINUSE, errno);
+
+	close(other);
+}
+
+/*
+ * Rebinding is permitted: the socket moves to the new port and releases the
+ * old one, which another socket may then take.
+ */
+TEST_F(qrtr, rebind_moves_port)
+{
+	const __u32 port_a = QRTR_MIN_EPH_SOCKET + 0x2100;
+	const __u32 port_b = QRTR_MIN_EPH_SOCKET + 0x2200;
+	int other;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, port_a));
+	ASSERT_EQ(port_a, qrtr_port(_metadata, self->fd));
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, port_b));
+	EXPECT_EQ(port_b, qrtr_port(_metadata, self->fd));
+
+	/* The first port must have been released. */
+	other = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, other);
+	EXPECT_EQ(0, qrtr_bind_port(other, self->node, port_a));
+	close(other);
+}
+
+/* Binding the port a socket already holds is a no-op, not an error. */
+TEST_F(qrtr, rebind_same_port)
+{
+	const __u32 port = QRTR_MIN_EPH_SOCKET + 0x2300;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, port));
+	EXPECT_EQ(0, qrtr_bind_port(self->fd, self->node, port));
+	EXPECT_EQ(port, qrtr_port(_metadata, self->fd));
+}
+
+/* A datagram sent to a port on the local node is delivered to that socket. */
+TEST_F(qrtr, local_datagram)
+{
+	struct sockaddr_qrtr peer_addr = {};
+	static const char msg[] = "qrtr";
+	struct sockaddr_qrtr from = {};
+	char buf[sizeof(msg)] = {};
+	socklen_t fromlen;
+	__u32 self_port;
+	int peer;
+
+	peer_addr.sq_family = AF_QIPCRTR;
+	peer_addr.sq_node = self->node;
+	fromlen = sizeof(from);
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, 0));
+	self_port = qrtr_port(_metadata, self->fd);
+
+	peer = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, peer);
+	ASSERT_EQ(0, qrtr_bind_port(peer, self->node, 0));
+	peer_addr.sq_port = qrtr_port(_metadata, peer);
+
+	ASSERT_EQ((ssize_t)sizeof(msg),
+		  sendto(self->fd, msg, sizeof(msg), 0,
+			 (struct sockaddr *)&peer_addr, sizeof(peer_addr)));
+
+	ASSERT_EQ((ssize_t)sizeof(msg),
+		  recvfrom(peer, buf, sizeof(buf), 0,
+			   (struct sockaddr *)&from, &fromlen));
+
+	EXPECT_EQ(0, memcmp(msg, buf, sizeof(msg)));
+	EXPECT_EQ(sizeof(from), (size_t)fromlen);
+	EXPECT_EQ(AF_QIPCRTR, from.sq_family);
+	EXPECT_EQ(self->node, from.sq_node);
+	EXPECT_EQ(self_port, from.sq_port);
+
+	close(peer);
+}
+
+/* An unbound sender is auto-bound by sendto(), inside the ephemeral range. */
+TEST_F(qrtr, autobind_on_send)
+{
+	struct sockaddr_qrtr peer_addr = {};
+	static const char msg[] = "auto";
+	__u32 port;
+	int peer;
+
+	peer_addr.sq_family = AF_QIPCRTR;
+	peer_addr.sq_node = self->node;
+
+	peer = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, peer);
+	ASSERT_EQ(0, qrtr_bind_port(peer, self->node, 0));
+	peer_addr.sq_port = qrtr_port(_metadata, peer);
+
+	/* self->fd was never bound. */
+	ASSERT_EQ(0u, qrtr_port(_metadata, self->fd));
+
+	ASSERT_EQ((ssize_t)sizeof(msg),
+		  sendto(self->fd, msg, sizeof(msg), 0,
+			 (struct sockaddr *)&peer_addr, sizeof(peer_addr)));
+
+	port = qrtr_port(_metadata, self->fd);
+	EXPECT_LE(QRTR_MIN_EPH_SOCKET, port);
+	EXPECT_GE(QRTR_MAX_EPH_SOCKET, port);
+
+	close(peer);
+}
+
+/* sendto() with a wrong-size or wrong-family address is rejected. */
+TEST_F(qrtr, sendto_bad_addr)
+{
+	static const char msg[] = "x";
+	struct sockaddr_qrtr sq = {
+		.sq_family = AF_QIPCRTR,
+		.sq_node = self->node,
+		.sq_port = QRTR_MIN_EPH_SOCKET,
+	};
+
+	EXPECT_EQ(-1, sendto(self->fd, msg, sizeof(msg), 0,
+			     (struct sockaddr *)&sq, sizeof(sq) - 1));
+	EXPECT_EQ(EINVAL, errno);
+
+	sq.sq_family = AF_INET;
+	EXPECT_EQ(-1, sendto(self->fd, msg, sizeof(msg), 0,
+			     (struct sockaddr *)&sq, sizeof(sq)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+TEST_HARNESS_MAIN

base-commit: a4c450594f5d1dc0fc4daacfb95d40554d99dead
-- 
2.43.0

