Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122002;
	b=rjn2tKQUOhcx/QgTVik76b7lHpiiQHIfWB3QTWOo7gjoyqWfw2fxZsL54IbuWCDdYkb/
	 J60KJXX9om9ChoZm8vw5391mwGrBHi9O5LfMb9Rz4be5+Zubz5ohlQQHZlwqM1deOXH5G
	 TsiD4gnO2Xpkpz8FiHwKC4aWNMmSC7IJFKNPj4MGGkpDSTNefiUHH9GKMrvBBOGJTwWND
	 /hPp0+Hhv9c3ufImLIXL51O7wYVXMpEduJvF3w0ZuQHZSTHehVzJ5asu/RFkC6lQ5W+DS
	 Z+vZbDY+5z8L9Vq3F/saXUPd2mXd5BfHDgSmVKM3UtXmmpy1pEA2+a42SWX1dKVUUEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dr2ucK43ZW9TACUl6QtHv0tRaM4PLXjDkZcb+yXfGbk=;
	b=Ag1RcaBULY71GiUXc/2etE5iyeHUhGTxM3fZsb5oxcADv0PL7MJnNsS2GBF5zlf/bp0J
	 Nwm3z8mv6WtwH0V2iXnAQFJB68cZCuMdRxeVRYs4KlLg7RFQ8LaoPZra2aTwKxZg/NtY6
	 YLFi0na/fl1yEkN/z88gIrfI4EhdD/oy9NEUi+n6f0vsdpdufAAbEWolfC9YpoCzRv1X9
	 yFf5Zs3Uy2/E2/DqG6QRuHzbAnR5cfalBoOYXIUYR41xu3i1/ANsGDEUOgBtIOOPmS2aH
	 iAL0ddD+FhdVzOm0ld2SwAUWTa75MHqcGULtvJ2cd48I4l1jCqnL7BE1IpUlAwZW1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqpZ+FgD;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D4F606A325
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 10:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D4F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqpZ+FgD
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3862cc30b3aso2780410eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 02:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122001; x=1796726801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dr2ucK43ZW9TACUl6QtHv0tRaM4PLXjDkZcb+yXfGbk=;
        b=sqpZ+FgDLuerLs2gP1rwF/YlhgQ5JjQlXvgp0iZEtXQwrSeRard432PKGVg/EKtUp4
         03T9PPcafGk82nrfmWEaqbNR+OU6Reujn7PfhpPblQR6lJtYnNklI57dq237ZOYtA7D3
         6a6wh1VyMSPATu742x2YlgNefTCWOrIzvJ72yi2Y62BXCpFOxTbuOhLgKqrjeTLRsiFj
         MblHML00Bc8qcdP/n5mSAJ+77eLeJmDdDsdTx424iCL67DTm3zgkMw6Zb/tGTAFm2AvE
         LTRVCYCoLaHDGAmICEzPgOcqY4wO65/1VqZbC8ZbGi3K/EMY0+is8kuCNCgcRvXTYl9W
         OZvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122001; x=1796726801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dr2ucK43ZW9TACUl6QtHv0tRaM4PLXjDkZcb+yXfGbk=;
        b=l5SPDk+rRdey8O98ql5DQ5yG//j1QN4eRo4xpqZ7EJIvt01vjbj/20OQW1/+2PYYIf
         xpLc2PXh+75FnCxjdqV4/avOuK7TzjhPKWD1hXDmQuCUjh1fngPZzSYX3DlkMl7dQeZP
         o3brJxK/GPDs5VLkfz9RkiZaMgMQi+BM7ajZIXLmYrdb/TINWuu7yOr0/Yx+eE0uD/Lb
         r1ztaP/c/Iw5cS4aFg9lVwUGMkkQkpbu5Qi0hWYDszt73iLcN7G8S+Et/BTkZign83t1
         v75S3L9ZaqaJWBSweh4dpJuWDYuc20Wd2AeLK1JMb555b8E+mp1T2q5C44VGQH7wU+Jq
         X/BQ==
X-Forwarded-Encrypted: i=1; AL+hErFByg4OVIVi4YRqnVd6CXeqMk/cQa44mFauooyyx0mOg6EkOEl/1N0mEiGHXPdyIiXo9gAZ5UpseS5eK0kVuSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/buPb8b+dje8K5W/T1iK+71GmnxGq+48hID2EPX6zj6XmkAWp2
	LjdxLCH3qiqN7mo/HsBIgGu7nJRf5xDhQFZCl71yIVzSeOsX8/zCfxs=
X-Gm-Gg: AZFdTZdKv1RLxzP9QQRf8mqHwx2D5hXIKeLVp36+kStjsM7G/qXUBhTLv+YBxnFkODo
	TDPSjRCPjeVJNcVSkR2WzcSZmkjXdsO0Nv9o7TRqq5xc/mUfeTEGhmnZy4FEVw74Es/XQNIpPOp
	pTZ6HyFDkopNJYka3gGQyuXO9JxwtN5h15/3wo0oYJo7yUI8jL/RYBS/As2+8NOzzTyzu4bnW48
	Rwp7g7USRQrhtMWGq3gAC6f8U1B2ejKRSTuLC6m31bGp1JDNX5m2SchMBrnkHiaAlpNETS5B/Qs
	KUGFQHl8HjAqwNJmLFPumY8GxEBjTs0PbhjCt4sZpSa4IlvdGJWoSRIbuibKcvTi2Ux7m20PU9B
	Dfzke789RGXUC+8FT2TFPAnNd6zK0ehbZSSST/IZ4czJvewez6sWyIs6Qrq/nrwOP5KhZNCUVn5
	mz8yx6+ILT8Ivfn8tDMg6wgSgtKsBJ5MP4WPJG+mJNZ6ElaE7hKfNEaDqcR532jwKc15eRT+ViO
	yJP1fR0iR99sj5zIST0Q9oxM5Hv16PoDQNxIP1Hhhjic/iT5Ot3JbIoLGjFxw9LmHIEZyg11Frp
	9bHC7N2ZCOS8tufGWrzB
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35076670c88.40.1796122000556;
        Tue, 01 Dec 2026 02:46:40 -0800 (PST)
Received: from localhost ([2a09:bac1:3680:40::243:9e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm83410469c88.1.2026.12.01.02.46.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:46:40 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] selftests: net: add tests for the QRTR socket family
Date: Tue,  1 Dec 2026 16:14:15 +0530
Message-ID: <20261201104515.45339-1-muralikrishna2444b@gmail.com>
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
Qualcomm hardware: the local node always exists, and CONFIG_QRTR_TUN
lets a test act as a QRTR endpoint.

Add tools/testing/selftests/net/qrtr with two programs.

qrtr_sock covers the AF_QIPCRTR socket contract: the ephemeral port
range and the CAP_NET_ADMIN boundary documented above
qrtr_port_assign(), the bind() rule that an address must name the
socket's own node, rebinding (which moves the port and releases the old
one), EADDRINUSE on a taken port, auto-bind on send, and local datagram
delivery including the source address reported to the receiver.

qrtr_endpoint covers frame validation in qrtr_endpoint_post() by writing
crafted frames to /dev/qrtr-tun: length alignment, unknown protocol
versions, headers truncated below the v1 and v2 minimums, a zero or
over-long declared payload size, a size that disagrees with the frame
length, control types whose payload is too small to hold a struct
qrtr_ctrl_pkt, control types addressed to an ordinary port, and the
legacy 16-bit control port number. Each rejection test malforms the
frame in exactly one way, so a failure names the check that regressed.

A rejection on its own is weak evidence, though, because
qrtr_endpoint_post() reports every failed validation check as -EINVAL
through a single error path: a frame can be refused for a reason the
test did not intend. control_type_to_normal_port therefore binds a
socket to the destination port, so that qrtr_port_lookup() cannot be
what fails, and data_to_normal_port shows a DATA frame to that same
port being accepted.

Header fields are written with htole32()/htole16().
qrtr_endpoint_post() takes the protocol version from the first byte of
the frame and decodes the remaining fields with le32_to_cpu() and
le16_to_cpu(), so frames built in host byte order would be rejected at
the version check on a big-endian host.

Both programs skip cleanly when CONFIG_QRTR is not available, and
qrtr_endpoint also skips when /dev/qrtr-tun cannot be opened, so the
suite is harmless on non-Qualcomm configurations.

The tests were written with the help of an LLM coding assistant, from a
prompt asking for selftests covering the AF_QIPCRTR socket contract and
qrtr_endpoint_post() frame validation. Both C files and this changelog
were drafted that way, then reviewed, corrected and run by hand.
Writing them corrected two assumptions about the interface: that bind()
treats sq_node == 0 as "any node", and that rebinding an already bound
socket fails.

Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
Changes in v2:
- Build the on-wire header fields with htole32()/htole16() rather than
  in host byte order. qrtr_endpoint_post() takes the version from the
  first byte of the frame and decodes the rest with le32_to_cpu() and
  le16_to_cpu(), so on a big-endian host the v1 frames would have been
  rejected at the version check: the three accepting tests would have
  failed, and the rejecting ones would have passed without ever
  reaching the check they name.
- Bind a socket to the destination port in control_type_to_normal_port.
  qrtr_endpoint_post() reports every failed validation check as -EINVAL
  through a single error path, so with nothing bound the -EINVAL came
  from qrtr_port_lookup() and the test passed whether or not the
  control-type check existed. Added data_to_normal_port, which sends a
  DATA frame to that same bound port and expects it to be accepted, as
  the counterpart.
- Drop the Assisted-by trailer v1 carried, and describe the assistance
  in the changelog instead. No kernel document defines that trailer: it
  is not in coding-assistants.rst, not in generated-content.rst and not
  in submitting-patches.rst. The v1 notes claimed coding-assistants.rst
  asks for it and that checkpatch's two complaints about it were false
  positives. That was wrong; checkpatch was right.
  generated-content.rst asks for transparency about tool-generated
  content in cover letters and changelogs, so it is prose in the commit
  message now.
- Repost as PATCH rather than RFC. v1 drew no replies in a week, which
  maintainer-netdev.rst gives as the point to repost if the code is
  ready.

The first two were raised by the Sashiko review of v1 (https://sashiko.dev),
which maintainer-netdev.rst asks authors to check. Both were correct.

Testing:
- Built with the selftests Makefile; no warnings.
- Run as root under a QEMU kernel with CONFIG_QRTR=y and
  CONFIG_QRTR_TUN=y: qrtr_sock 12/12, qrtr_endpoint 13/13. qrtr_sock
  also passes 12/12 as an ordinary user.
- To check that the change to control_type_to_normal_port buys
  anything, I deleted the control-type check from
  qrtr_endpoint_post() and reran: exactly one test fails
  (control_type_to_normal_port, 12/13). With the v1 version of that
  test, the same deletion still reported a pass.
- Both programs skip cleanly when CONFIG_QRTR is unavailable, and
  qrtr_endpoint also when /dev/qrtr-tun cannot be opened.

Not tested:
- No big-endian machine here, so the htole32()/htole16() change is by
  inspection against the le32_to_cpu()/le16_to_cpu() calls in
  qrtr_endpoint_post(), not verified on big-endian hardware.
- No Qualcomm hardware, so only the tun endpoint and the local node are
  covered; the SMD and MHI transports are untested.

checkpatch --strict reports 0 errors, 0 checks and 3 warnings, all
"Prefer __packed over __attribute__((packed))". __packed is defined in
tools/include/linux/compiler.h; this test's Makefile uses only
KHDR_INCLUDES, so the macro is not defined here and the bare token is
parsed as a variable name instead. Pulling in a tools/include
dependency for that seemed worse than the warnings, so I left them.

I would still like to know whether the split between the
socket-contract tests and the frame-validation tests is the right
shape, and which behaviours are worth covering next.

 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/net/qrtr/.gitignore   |   3 +
 tools/testing/selftests/net/qrtr/Makefile     |  11 +
 tools/testing/selftests/net/qrtr/config       |   2 +
 .../selftests/net/qrtr/qrtr_endpoint.c        | 350 ++++++++++++++++++
 tools/testing/selftests/net/qrtr/qrtr_sock.c  | 298 +++++++++++++++
 7 files changed, 666 insertions(+)
 create mode 100644 tools/testing/selftests/net/qrtr/.gitignore
 create mode 100644 tools/testing/selftests/net/qrtr/Makefile
 create mode 100644 tools/testing/selftests/net/qrtr/config
 create mode 100644 tools/testing/selftests/net/qrtr/qrtr_endpoint.c
 create mode 100644 tools/testing/selftests/net/qrtr/qrtr_sock.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 97308edec..cce309b30 100644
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
index c55d7792b..3d0916b60 100644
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
index 000000000..cc2ea8a2b
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/.gitignore
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+qrtr_endpoint
+qrtr_sock
diff --git a/tools/testing/selftests/net/qrtr/Makefile b/tools/testing/selftests/net/qrtr/Makefile
new file mode 100644
index 000000000..0e22f4047
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/Makefile
@@ -0,0 +1,11 @@
+# SPDX-License-Identifier: GPL-2.0
+top_srcdir := ../../../../..
+
+CFLAGS += $(KHDR_INCLUDES) -Wall -Wextra -Wno-unused-parameter
+
+TEST_GEN_PROGS := \
+	qrtr_endpoint \
+	qrtr_sock \
+# end of TEST_GEN_PROGS
+
+include ../../lib.mk
diff --git a/tools/testing/selftests/net/qrtr/config b/tools/testing/selftests/net/qrtr/config
new file mode 100644
index 000000000..0bdb8a4c5
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/config
@@ -0,0 +1,2 @@
+CONFIG_QRTR=m
+CONFIG_QRTR_TUN=m
diff --git a/tools/testing/selftests/net/qrtr/qrtr_endpoint.c b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
new file mode 100644
index 000000000..c38bc69cb
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
@@ -0,0 +1,350 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for QRTR frame validation in qrtr_endpoint_post().
+ *
+ * /dev/qrtr-tun (CONFIG_QRTR_TUN) lets userspace act as a QRTR endpoint:
+ * a write() is handed straight to qrtr_endpoint_post(), so every length and
+ * header check in that function is reachable from here with no Qualcomm
+ * hardware. A rejected frame makes write() fail with EINVAL; an accepted one
+ * returns the full length.
+ *
+ * The frames below are deliberately malformed in one way each, so a failure
+ * names the specific check that regressed.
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
+/* A length that is not a multiple of four is rejected before anything else. */
+TEST_F(tun, unaligned_length)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f) - 1));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/* Only protocol versions 1 and 3 exist. */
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
+/* A frame shorter than the version 1 header cannot carry one. */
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
+/* A frame shorter than the version 2 header cannot carry one. */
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
+/* A declared payload size of zero is rejected. */
+TEST_F(tun, zero_size)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.size = htole32(0);
+
+	EXPECT_EQ(-1, write(self->fd, &f, sizeof(f)));
+	EXPECT_EQ(EINVAL, errno);
+}
+
+/* A declared size larger than the frame is rejected: it would over-read. */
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
index 000000000..592e4e429
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr_sock.c
@@ -0,0 +1,298 @@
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
+#include <linux/qrtr.h>
+#include <sys/socket.h>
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
+/* Binding port 0 assigns an ephemeral port inside the documented range. */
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
+/* A port at or above the ephemeral range may be claimed by any user. */
+TEST_F(qrtr, bind_unprivileged_port)
+{
+	const __u32 want = QRTR_MIN_EPH_SOCKET + 0x1000;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, want));
+	EXPECT_EQ(want, qrtr_port(_metadata, self->fd));
+}
+
+/*
+ * A port below the ephemeral range requires CAP_NET_ADMIN. As a normal user
+ * this must fail with EACCES; as root it must succeed. Both directions are
+ * checked so the test says something either way.
+ */
+TEST_F(qrtr, bind_privileged_port)
+{
+	int ret = qrtr_bind_port(self->fd, self->node, 0x100);
+
+	if (geteuid() == 0) {
+		EXPECT_EQ(0, ret);
+	} else {
+		EXPECT_EQ(-1, ret);
+		EXPECT_EQ(EACCES, errno);
+	}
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

