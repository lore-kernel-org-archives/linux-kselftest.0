Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615096;
	b=ho7xVVkNwuqsJC3ibldVozrHFjpBXLRyhyQWs2bfJk6+7QAbu2U/OOsaeaCWK08kTNWQ
	 yuV9oOGjbkpLk+fV8BR0BDtM4UbUN6ORkpKbB4xHqqjMKqM/t3AzsNJh2VWHVn+d9nRiq
	 Fdhg+yCBBar0bQy/2yjO8Ramh2e0/oCzVcYj9Z6y5Fsdg0Kuop43rXM8GnFSLVXgKbTF8
	 zZuZcVBMAqpKIWF9XUBQQAwsS2eTuReGZkWoWW5PWetFO3MTXu3k0yxYzb2jtge/o19YZ
	 77421hUqKxc8s+SQCNynrsjHkw/ZiSdOccTAJOurlP6Sh4ucIxVc2EAnfr0wPH8SclA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t6MHwzqP8zRzsNkQRV/oayTefTRHL/YX3tg0SOtkN1U=;
	b=B37Z5Gk5dT8Thdw4NT2gbxvn2WCQVfz1evWNdBKHS80qp6wtK/1fwt2ygMXuaY6S6VPW
	 nSRAFg1Q0ENpjI2pZLUtlnv7RgKPiwUCsg9njOXv0qZt+vvKGHuC0VuxeSoD/MaPeXSxz
	 evwZMeipNQOR4d0Z1bVV9RwM/7WndAnzDQ/yNq34YOxGcephejheSuJvOQlwwIogsOfxg
	 c6rs+Ijk5VGXUCFVa0CPZgUGuXbcLZX0CkAbSrA3k9YMfwp0UEqHr3CKmtVkR6OQjxs4Q
	 umqYT9OMxE+YRu4jQKauVNGuNXc5eQm7iSins20Stwm0TiZfwN85LpRNvJGLYWXVzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpqaDlcW;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06A7606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 03:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpqaDlcW
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so2314534eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 19:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615094; x=1797219894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6MHwzqP8zRzsNkQRV/oayTefTRHL/YX3tg0SOtkN1U=;
        b=rpqaDlcWm58iVtMXM95/2yGyNNHt6nabNovPmOzwrwQsrpP+H7rJrtLxk0oTIDCRyQ
         arKGHUJwI1QoWbHds73QlGyz6D9if0mcdVvUCSvQnnCwxeNFWihk9/QPUBNcqZ6FKcSw
         kuoT0qAz4vQQuwjSL/osnCc/Z1Um4p3asG5Sv9TV8VV6VIB9ECMTgTTiRcV32VmFC2dK
         fhugk+6kgFjvVl1yAq8pijK/XlscPNweVoCVPsGTOALSUILQyZzekMIbhExHVBLz9WEJ
         1sooBmmkaePFVltVummLjxFMoPcC/Na1LCL2t1DMoQE1iB7Uuy0VB1p1yHR4q2jX/ZvP
         rlpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615094; x=1797219894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6MHwzqP8zRzsNkQRV/oayTefTRHL/YX3tg0SOtkN1U=;
        b=zD6OeeoBi+lvYL7Y0HLM3nQUdCsP2MDD3nNTPzL8ulziQAB/RcGBA4Gb/ndB75iVmR
         wN4t7Bsoui13Mpj/I5JPlQMM7jrLHRrKHUvjLnPE8Z/8NlIQOSG2qIwkMwlZwlN1P7yD
         9J1j/GMswXyTFvHoV+7OErYVTAEuBW0KK+ZE+XsBUBSVziNSWEwx0kv4cfTCNr9OkvSk
         WNyUBj8EfcJENX/tKa6VTI1mAoe+/GH4Hxi955h6PRnRgdwhW54uk8m0MZSzV7xQsYMT
         mbKgpFQLOoInPP5blH32H66BPVYcADo5wXA23ND8lF3g2TiAMfz8MaT6C3OiDk1U3+ns
         JbRg==
X-Forwarded-Encrypted: i=1; AL+hErH3n2RPV9nyyhXH0FdwjUp4i1IQV8VCpLDQg6Crl2J7Lplhgli2bthAwu6lOXmN/j0veenUEztSaqlqqP1zT8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6iVzW1E0pYVu1xKXhQEwVILkiGUPIXiPU18aQvMZk0K8cPBa9
	XpIEx3xYLmtNbDrH5mY2xYEDzhcmSsJNIgF7AmQctPZwOkytYKO6Y9I=
X-Gm-Gg: AZFdTZcPE624EJ9c6fkEmXUL0eeomuKPuBJm+pVGBdFvPUwVYxvIdrs191zyKIOTONg
	Q5Nyq48Bpk7tDcTTTXE+vSYJHglkXSeOjArmkb/C7M1FSmR+mRE3Ykod+asK/IPKgcAstNl+Juu
	OXBAXRIWsdBH1C0Uja+3CMpewpJCxfes7k3nOMyeZPdoAWW53fPVfWIXVRonooX3WfQ5f8/zBxO
	2N7QCUS2H+UzHUmCU1TVm8O1AnVD/ZAbz9i+S6cWeDiCfOj4vwlc0b5WPTs6XwUfIRqujni1+2t
	fOSj6ShpwkddXGq8LRd9BTvAzXrnVh0VSiw3UgWBZ6H3h74AYFd4J1mO28IExhHI4G2ergwv8Ls
	4FVkogtDzlcOJX4PM0XCxovJe8tAtpbS4WE1nVmt8XFZmkr0YrDL/xPcyhykVZhZj/9+1tpoOwb
	zwNnfrVJY3N5b+nDvMaL7xKQKNsfJQhE6+l1e6z5CorEuQHZv6BxX/Xn+jGY4rbwnbsxH08SBnX
	nq86fxHQr0snE4KfFhdOkKer/cnJZKnrPunbrOitgpEqsUUHf6Naym6cby1I2fLpAqKpgpgjEyU
	wEa1/h6Dapj0bhzmlI/FbaU=
X-Received: by 2002:a05:7301:a28:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38752126cb5mr9496294eec.19.1796615093262;
        Sun, 06 Dec 2026 19:44:53 -0800 (PST)
Received: from localhost ([2a09:bac5:3fb5:1a46::29e:b0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm40363472eec.25.2026.12.06.19.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:44:52 -0800 (PST)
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
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net-next v5] selftests: net: add tests for the QRTR socket family
Date: Mon,  7 Dec 2026 09:14:10 +0530
Message-ID: <20261207034410.311191-1-muralikrishna2444b@gmail.com>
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
Qualcomm hardware: the local node always exists in the initial network
namespace, and CONFIG_QRTR_TUN lets a test act as a QRTR endpoint.

Add tools/testing/selftests/net/qrtr with two programs.

qrtr_sock covers the AF_QIPCRTR socket contract: the ephemeral port range
and the CAP_NET_ADMIN boundary in qrtr_port_assign(), the bind() rule that
an address must name the socket's own node, rebinding, EADDRINUSE on a
taken port, auto-bind on send, and local datagram delivery.

qrtr_endpoint covers frame validation in qrtr_endpoint_post() by writing
crafted frames to /dev/qrtr-tun: length alignment, unknown protocol
versions, truncated headers, bad declared sizes, control payloads that are
too small, which message types may be addressed to an ordinary port, and
the legacy 16-bit control port. Where possible each rejected frame fails
only the check its test is named for, so removing that check makes the
test fail. This is not possible for the two header length checks, nor on
64-bit for the size-larger-than-frame check; the test comments say why.
The test endpoint claims node id 0xfff0, well clear of the small ids
Qualcomm firmware gives its remote processors, so that running the suite
on a Qualcomm board does not impersonate one of them.

qrtr.sh loads the qrtr and qrtr-tun modules and runs both programs. The
tests still skip on their own if the socket family or /dev/qrtr-tun is
genuinely unavailable, so the suite is harmless on non-Qualcomm configs.
If no test passes and none fails, qrtr.sh exits with the kselftest skip
code, so the run is reported as skipped rather than passed.

The tests were written with the help of an LLM coding assistant, starting
from a prompt asking for selftests covering the AF_QIPCRTR socket contract
and qrtr_endpoint_post() frame validation, and revised with it over later
sessions in response to review. Both C files, qrtr.sh and this changelog
were drafted that way, then reviewed, corrected and run by hand. Writing
them corrected two assumptions about the interface: that bind() treats
sq_node == 0 as "any node", and that rebinding an already bound socket
fails.

Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---

v5:
 - qrtr_endpoint: the test endpoint claims node id 0xfff0 instead of 5.
   An accepted frame makes qrtr_node_assign() give the qrtr-tun endpoint
   that id even when a real remote processor already has it, so on a
   Qualcomm board the test could impersonate one (netdev AI review of v3)
 - the AF_QIPCRTR skip messages and the qrtr_sock file comment now say
   that sockets can only be created in the initial network namespace,
   since commit 3b536db8fb32 (netdev AI review of v3)
 - data_to_normal_port and control_type_to_normal_port bind their socket
   to a port the kernel picks instead of 0x4321, skip only when no QRTR
   socket can be created (outside the initial network namespace) and
   fail on any other error, instead of skipping (netdev AI reviews of v2
   and v4, Sashiko review of v4)
 - qrtr_sock no longer needs fixed ports to be free, which another QRTR
   user or a second run at the same time could hold: bind_port_in_use
   and rebind_same_port bind port 0, bind_unprivileged_port and
   rebind_moves_port try ports from the top of the ephemeral range and
   move on when one is taken (rebind_moves_port retries with a fresh
   socket if the port it released is taken first), and with
   CAP_NET_ADMIN, binding port 0x100 may fail only with EADDRINUSE
   (Sashiko review of v4)
 - bind_unprivileged_port also binds the first port of the ephemeral
   range with CAP_NET_ADMIN dropped. Another socket may already hold that
   port, but the bind must not fail with EACCES (netdev AI review of v3).
   The commit message no longer calls that boundary documented: the
   comment above qrtr_port_assign() says ">" (netdev AI review of v4)
 - bind_privileged_port only counts CAP_NET_ADMIN from capget() in the
   initial user namespace, since qrtr_port_assign() uses capable(), and
   drops the capability before the EACCES check in every case. Run as
   root under "unshare -U -r" it failed on a correct kernel (netdev AI
   review of v3)
 - size_exceeds_frame sends a bare header declaring a size of 0xfffffffd.
   With a 32-bit size_t, ALIGN() wraps and only the size check rejects
   it, so on 32-bit the test now depends on that check alone (netdev AI
   reviews of v2 and v3)
 - new test resume_tx_to_normal_port: RESUME_TX with a payload of exactly
   one struct qrtr_ctrl_pkt, sent to an ordinary port, is accepted
 - the other points in the AI reviews of v2, v3 and v4 were addressed in
   v3 and v4, or are covered above; qrtr.sh has loaded qrtr-tun since v3
 - drop Hangbin's Tested-by from v3: the tests have changed substantially
   since his run (netdev AI review of v4)
 - the commit message now says the assistant also drafted qrtr.sh and
   the later revisions

Link: https://lore.kernel.org/r/20261203122145.144381-1-muralikrishna2444b@gmail.com [v4]
Link: https://lore.kernel.org/r/20261202120303.257866-1-muralikrishna2444b@gmail.com [v3]
Link: https://lore.kernel.org/r/20261201104515.45339-1-muralikrishna2444b@gmail.com [v2]
Link: https://lore.kernel.org/r/20261124150753.115914-1-muralikrishna2444b@gmail.com [v1]

To check that each test depends on the check it is aimed at, I built a
QEMU kernel (x86_64, KASAN) for each of 13 single changes to
qrtr_endpoint_post(), each changing one check or normalisation. Ten of
them make exactly one test fail, the one aimed at that check; v4's tests
missed the two new ones (RESUME_TX no longer allowed to an ordinary
port, and "<" changed to "<=" in the control payload size check). The
other three, removing either header length check or the
size-larger-than-frame check, make no test fail, as the comments
explain; with either header length check removed, KASAN reports an
out-of-bounds read. The 32-bit case of size_exceeds_frame was worked out
from the code and checked with a 32-bit build of the same expression,
not run on a 32-bit kernel.

The same was done for qrtr_sock, with 17 single changes to the socket
code in af_qrtr.c, run as root, as a normal user and as root in a child
user namespace. 16 of them make the test or tests aimed at them fail in
all three runs. Two are new in v5: "<" changed to "<=" in the
CAP_NET_ADMIN check of qrtr_port_assign(), which v4's tests missed, and
a rebind that releases the new port instead of the old one. The clearing
of the padding in the address recvmsg() returns is not caught: no test
reads those two bytes, and the test kernel zeroes stack memory, so the
leak could not show there anyway.

With the unmodified kernel qrtr_endpoint passes all 14 tests as root,
and qrtr_sock all 12 in each of the three runs. qrtr_sock was also run
on a kernel built without CONFIG_USER_NS, where /proc/self/ns/user does
not exist: it passes there as root and as a normal user, and still fails
bind_privileged_port when the CAP_NET_ADMIN check is removed. Both
programs also pass with ports 0x4321, 0x100 and 0x4000 held by another
socket, and two copies of qrtr_sock running at the same time passed 50
rounds out of 50; with the fixed ports used until now, all 10 rounds
tried failed.

On a board where the kernel registers QMI servers, closing /dev/qrtr-tun
after an accepted frame makes the name server send them a BYE for node
0xfff0, as it does whenever a remote node goes away. ipa_server_bye() in
drivers/net/ipa/ipa_qmi.c ignores the node and resets IPA's modem state
on any BYE. That looks like a bug in ipa_qmi.c rather than in this test;
I have not checked it on hardware.

 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 tools/testing/selftests/net/qrtr/.gitignore   |   3 +
 tools/testing/selftests/net/qrtr/Makefile     |  13 +
 tools/testing/selftests/net/qrtr/config       |   2 +
 tools/testing/selftests/net/qrtr/qrtr.sh      |  43 ++
 .../selftests/net/qrtr/qrtr_endpoint.c        | 424 +++++++++++++++++
 tools/testing/selftests/net/qrtr/qrtr_sock.c  | 425 ++++++++++++++++++
 8 files changed, 912 insertions(+)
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
index 000000000000..332910bb402f
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
@@ -0,0 +1,424 @@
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
+/*
+ * The node id the test endpoint claims. Accepted frames make the kernel assign
+ * it to the qrtr-tun endpoint, even if another node already has it, so it must
+ * not be the id of a real remote processor on a Qualcomm board. Those ids come
+ * from firmware and are small; use one near the top of the 16-bit node fields
+ * of a version 2 header instead.
+ */
+#define TEST_SRC_NODE		0xfff0
+
+/*
+ * An ordinary (non-control) port, inside the unprivileged ephemeral range,
+ * for a frame that needs no socket bound to its destination.
+ */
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
+ * Bind a fresh socket on the local node to a port the kernel picks, so no
+ * other QRTR user can already hold it, and return the fd with the port in
+ * *portp. bind() insists the address name the socket's own node, so that is
+ * read back from the socket rather than assumed. Returns -1 only if no QRTR
+ * socket can be created here, as outside the initial network namespace,
+ * where /dev/qrtr-tun can still be opened; any other failure fails the test.
+ */
+static int qrtr_bind_local(struct __test_metadata *_metadata, uint32_t *portp)
+{
+	struct sockaddr_qrtr sq = {};
+	socklen_t len = sizeof(sq);
+	int fd;
+
+	fd = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	if (fd < 0 && errno == EAFNOSUPPORT)
+		return -1;
+	ASSERT_LE(0, fd);
+	ASSERT_EQ(0, getsockname(fd, (struct sockaddr *)&sq, &len));
+
+	sq.sq_port = 0;
+	ASSERT_EQ(0, bind(fd, (struct sockaddr *)&sq, sizeof(sq)));
+
+	len = sizeof(sq);
+	ASSERT_EQ(0, getsockname(fd, (struct sockaddr *)&sq, &len));
+	*portp = sq.sq_port;
+	return fd;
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
+ * frame is a bare header declaring a size just under 4 GiB. With a 32-bit
+ * size_t, ALIGN(size, 4) wraps to 0, so the frame passes the frame length
+ * check and only this check rejects it. On 64-bit the frame length check
+ * rejects it as well, and no frame can tell the two checks apart.
+ */
+TEST_F(tun, size_exceeds_frame)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.size = htole32(0xfffffffd);
+
+	EXPECT_EQ(-1, write(self->fd, &f.hdr, sizeof(f.hdr)));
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
+ * to a bound ordinary port does reach qrtr_port_lookup() and succeeds, so the
+ * EINVAL that test expects can only come from the control-type check.
+ */
+TEST_F(tun, data_to_normal_port)
+{
+	struct v1_frame f;
+	uint32_t port;
+	int peer;
+
+	peer = qrtr_bind_local(_metadata, &port);
+	if (peer < 0)
+		SKIP(return,
+		     "AF_QIPCRTR sockets only exist in the initial network namespace");
+
+	v1_init(&f, QRTR_TYPE_DATA);
+	f.hdr.dst_port_id = htole32(port);
+
+	EXPECT_EQ((ssize_t)sizeof(f), write(self->fd, &f, sizeof(f)));
+
+	close(peer);
+}
+
+/*
+ * RESUME_TX may be addressed to an ordinary port too. It is handed to the
+ * flow control code rather than to a socket, so nothing needs to be bound.
+ * Its payload is exactly one struct qrtr_ctrl_pkt, the smallest the control
+ * payload check accepts.
+ */
+TEST_F(tun, resume_tx_to_normal_port)
+{
+	struct v1_frame f;
+
+	v1_init(&f, QRTR_TYPE_RESUME_TX);
+	f.hdr.dst_port_id = htole32(TEST_NORMAL_PORT);
+
+	EXPECT_EQ((ssize_t)sizeof(f), write(self->fd, &f, sizeof(f)));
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
+	uint32_t port;
+	int peer;
+
+	peer = qrtr_bind_local(_metadata, &port);
+	if (peer < 0)
+		SKIP(return,
+		     "AF_QIPCRTR sockets only exist in the initial network namespace");
+
+	v1_init(&f, QRTR_TYPE_HELLO);
+	f.hdr.dst_port_id = htole32(port);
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
index 000000000000..307b76d21f4a
--- /dev/null
+++ b/tools/testing/selftests/net/qrtr/qrtr_sock.c
@@ -0,0 +1,425 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for the AF_QIPCRTR socket address family.
+ *
+ * These exercise the port assignment rules of qrtr_port_assign() in
+ * net/qrtr/af_qrtr.c, the bind() address rules in qrtr_bind(), and local
+ * datagram delivery between two sockets on the local node. No QRTR endpoint
+ * and no Qualcomm hardware is required: the local node always exists. QRTR
+ * sockets can only be created in the initial network namespace, though, so
+ * in any other namespace every test here is skipped.
+ */
+
+#include <errno.h>
+#include <string.h>
+#include <unistd.h>
+
+#include <linux/capability.h>
+#include <linux/nsfs.h>
+#include <linux/qrtr.h>
+#include <sys/socket.h>
+#include <sys/stat.h>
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
+		SKIP(return,
+		     "AF_QIPCRTR not supported (CONFIG_QRTR=n, or not in init_net?)");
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
+/*
+ * capget() reports capabilities in the caller's user namespace, but
+ * qrtr_port_assign() uses capable(), which checks the initial one. So only
+ * count CAP_NET_ADMIN when running in the initial user namespace. Without
+ * CONFIG_USER_NS there is no /proc/self/ns/user, and no other namespace.
+ */
+static bool in_init_user_ns(void)
+{
+	struct stat st;
+
+	if (!stat("/proc/self/ns/user", &st))
+		return st.st_ino == USER_NS_INIT_INO;
+	return errno == ENOENT && !stat("/proc/self", &st);
+}
+
+static bool has_net_admin(void)
+{
+	struct __user_cap_data_struct data[_LINUX_CAPABILITY_U32S_3] = {};
+
+	return in_init_user_ns() && !net_admin_caps(data) &&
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
+/*
+ * Bind fd to a port of our own choosing that nobody holds, trying ports from
+ * 'from' downwards and moving on when one is in use. Called with the top of
+ * the ephemeral range, this stays clear of the ports the kernel hands out
+ * for port 0, which it takes from the bottom. Returns the port.
+ */
+static __u32 bind_free_port(struct __test_metadata *_metadata, int fd,
+			    __u32 node, __u32 from)
+{
+	__u32 port;
+
+	for (port = from; port > from - 256; port--) {
+		if (!qrtr_bind_port(fd, node, port))
+			return port;
+		ASSERT_EQ(EADDRINUSE, errno);
+	}
+	ASSERT_TRUE(false) TH_LOG("no free port below %#x", from);
+	return 0;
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
+ * bind must succeed even with CAP_NET_ADMIN dropped. The first port of the
+ * range is checked too, since qrtr_port_assign() makes it unprivileged
+ * although the comment above it says ">": another socket on the system may
+ * already hold it, but the bind must not be refused for lack of privilege.
+ */
+TEST_F(qrtr, bind_unprivileged_port)
+{
+	__u32 port;
+	int other;
+
+	ASSERT_EQ(0, drop_net_admin());
+	port = bind_free_port(_metadata, self->fd, self->node,
+			      QRTR_MAX_EPH_SOCKET);
+	EXPECT_EQ(port, qrtr_port(_metadata, self->fd));
+
+	other = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, other);
+	if (qrtr_bind_port(other, self->node, QRTR_MIN_EPH_SOCKET))
+		EXPECT_EQ(EADDRINUSE, errno);
+	close(other);
+}
+
+/*
+ * A port below the ephemeral range requires CAP_NET_ADMIN. With the
+ * capability the bind is not refused for lack of privilege (the port may be
+ * in use); after dropping it, a bind just below the range must fail with
+ * EACCES. Run as root in the initial user namespace, both sides are checked;
+ * anywhere else, only the second.
+ */
+TEST_F(qrtr, bind_privileged_port)
+{
+	int other;
+
+	if (has_net_admin() && qrtr_bind_port(self->fd, self->node, 0x100))
+		EXPECT_EQ(EADDRINUSE, errno);
+	ASSERT_EQ(0, drop_net_admin());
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
+	__u32 port;
+	int other;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, 0));
+	port = qrtr_port(_metadata, self->fd);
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
+ * old one, which another socket may then take. Something else, such as a
+ * second run of these tests, can take the released port first, so that case
+ * is retried with a fresh socket and a new pair of ports; a port that is
+ * never released still fails every time.
+ */
+TEST_F(qrtr, rebind_moves_port)
+{
+	__u32 port_a, port_b;
+	int fd, other, tries;
+
+	other = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+	ASSERT_LE(0, other);
+
+	for (tries = 0; tries < 3; tries++) {
+		fd = socket(AF_QIPCRTR, SOCK_DGRAM, 0);
+		ASSERT_LE(0, fd);
+
+		port_a = bind_free_port(_metadata, fd, self->node,
+					QRTR_MAX_EPH_SOCKET);
+		ASSERT_EQ(port_a, qrtr_port(_metadata, fd));
+
+		port_b = bind_free_port(_metadata, fd, self->node, port_a - 1);
+		EXPECT_EQ(port_b, qrtr_port(_metadata, fd));
+
+		/* The first port must have been released. */
+		if (!qrtr_bind_port(other, self->node, port_a)) {
+			close(fd);
+			break;
+		}
+		ASSERT_EQ(EADDRINUSE, errno);
+		close(fd);
+	}
+	EXPECT_LT(tries, 3);
+
+	close(other);
+}
+
+/* Binding the port a socket already holds is a no-op, not an error. */
+TEST_F(qrtr, rebind_same_port)
+{
+	__u32 port;
+
+	ASSERT_EQ(0, qrtr_bind_port(self->fd, self->node, 0));
+	port = qrtr_port(_metadata, self->fd);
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

