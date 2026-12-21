Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843504;
	b=OtDmcsS94Wsk2RhgCgNqdZnzD6Ruh6g61uuc/3k5YOvLUfRGbDWDndy8/6muCfBfi6mM
	 Uur7luEyGrQ1QratVrp2Ojc73i2+FhXk+qNQS9o809TrJut5CCgT9y3sEy6V2NVFqdV2O
	 RyaRednfBXP3M/JJXZh8jMilCAyHR5Q/YsvVfKYf/rCwRi/PRiP8QSf3BmSn2nfqcMw3V
	 6AImWXfk1wuIBUPse4mQ7EppW6mVXqzP+5xZ4Cez70HJT3nohALBQxiqibvk+ztTsyfQI
	 dt4NnVI9W7wWc784szQeWf/NWtsDa5DLCUUfzmKYwMYEVczMthdhesl3PEJjeaDjWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843504;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ifVQUDeTyNfnAdSPpYGVvy8OyMP0HYDfGJl/JGY3YN8=;
	b=fLNppFWPMwHXf91aHxFRrvE7wJUOmEbPN67Zc7PtNEXKDMHGWbNXlCJ2qxTZ0dWnL0Lx
	 sc8UfJGLR2mpuY6T2yJmIjisFRwhWphSDzokkbddYgpS36wLLpSI6P7t5sjn4USDDkK9p
	 5GYGtHiKzdbE0i41+kHa4lXN3KMZI7uFD5gPJKQyt+qjryIB38D0NmSI+KPLceJZ7+1e3
	 x61a55QTymdbVdoUqflEjpXqBPPtWKynP8neZI9XefJ/KS1MY5LoDw6WiuDCe0V2lr5ID
	 U3B70mXwnCCmK99cHBS+pfPCXV2m3/f99zP3KrnCiQJS8MxgNeqa/V9MAcjh4TaKQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X1Vvuxrc;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039DC606A336;
	Mon, 21 Dec 2026 08:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039DC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X1Vvuxrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797843500; bh=ifVQUDeTyNfnAdSPpYGVvy8OyMP0HYDfGJl/JGY3YN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X1VvuxrcWqKgAHUZp4ic4BYxWdTr+hOLgtEPaxB1vV5Xbz4/g5GQpkCk/7osFmo4e
	 IcBMU4RKQiBIfOpsrnsbB3r26p1skO66/LQyjTdoqmm3L9po/1l9tVI6WCicB16zh7
	 TaCZxFwI9/ZdwCIoizZIrC24aMuQvMwLk/0TTdoQ=
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E8DB7685; Mon, 21 Dec 2026 16:58:13 +0800
X-QQ-mid: xmsmtpt1797843497tr2sagyjz
Message-ID: <tencent_3EEC101CD59C1302E39A86093FF8028DEE08@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06iKa6bdeiXS0lmbqWZwcNCfxWTS1Ha1UFiorE8K90LoEMTTFtzn7
	 kAjrhLNIhtd4YX1Xc4mimvKV9zwIoDC6XpV9bAAQ3/nPZ1wqj463HZJYdQMP5tv7gisRAXepT6D3
	 C+BhKNfbDtiD1d9+f3DQdjU1TY4X/pVuZ8Jcpd5XmLn52lQF1N04C/Gq/IYN/cc+rv6YmV2Wu7ba
	 06eWkGhxC3gVHM3A+5YoppeOxYeoGM9ajjW1Yh5YS4vz+vB3xSzeKy64g8K/vv/0lAnp9917cdSy
	 LmjFbU0Sxy91UW6UJc1RM2vdjMlw1x83Ul7T6JjFvRjilXaPFQJrsYJaJ5GOq6EiuK4AelN8FC9g
	 rDL5wTBIAfr13EyaBFexTSGSCH1wDFkIpqokM+ILROe55Ht+6q/mHlgIuY6YBrVDsmR4XbUFZ5r9
	 RKyQ9epWoi1ch1oGe91L78bW6jkmeTB0XVSYyn65eimBjoUgiw34XL7mMieDg14fvMUIkWLPia7O
	 Nl8QCh3nkpMmaMonSLv4QiXNziu0yIULMYfJP0V/Z6gtg06VZXA2oMLUWTIQ3/VfjtnB5rG8V9vy
	 RPQTYknowEKjS3qgLNUcyYfooyj+QZTI2aKZEGeWTbpYLliDTg8gJtfxGSvw80ElqSh6p18l2kWH
	 jrVRRoQ7RBD3M/TMqCWMqmE6MQTQiKRUB7c4kp/vJLbO/3BuN+Yc0PzDMvEfqHK15w4aUZteenkW
	 7kwzR0v1wr2XoooGYlVaWuEb6Cpgc4CYW6H4qKrYlS8vzGMXis+zZqbEo73jqvJd1cgyEF4p/jxq
	 d8mNWBfFKO4tIy8UJrajijRZNh0zvZzS/lwXXtLKUwPfcO24HVXciYNr/qnmvrZk4ThpMmdi9tqw
	 Iot5VWQRzrvaR//q1l2ybJoYDktClMDGigjWcQMpCl7rsn3zxeKJQnH+pkR2+aTEWQ/J5B6/sqPe
	 BA1jdApaPZkfh9R84qRUX3Zt33Stao9YZSrXjQKB7of1fg2Cy7oYjOyU/1G38sjzPRIyYHa/3Zdu
	 ezuGvJ+InavXU9rrtUKxa1yOle7rkg/dMScPwAvrX0qS1ZZ1RiyjqvIrrZ9amN0IaBSt8DhNLeSR
	 3EkQHzW48w7vPSICM7kYfK62Tm4w==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] selftests: net: add SRv6 HMAC validation test
Date: Mon, 21 Dec 2026 16:58:10 +0800
X-OQ-MSGID: <20261221085810.1105-2-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261221082818.221-1-trueringeni@gmail.com>
References: <20261221082818.221-1-trueringeni@gmail.com>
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

Add a self-contained test for the SRv6 HMAC receive path. It uses
iproute2 and the Python 3 standard library only; no scapy or other
third-party module, and no tcpdump.

The topology is tx -- rx -- dst, with rx forwarding between the two
links. The test checks that:

  - kernel encap with a valid HMAC TLV is delivered;
  - kernel encap.red with a valid HMAC TLV is delivered;
  - an SRH without HMAC is dropped when seg6_require_hmac=1;
  - a signed SRH with Segments Left > Last Entry + 1 is dropped,
    Ip6InHdrErrors is incremented, and an ICMPv6 Parameter Problem
    (Type 4, Code 0, Pointer 43) is returned instead of forwarding the
    packet to the address stored after the segment list;
  - an SRH with Last Entry > (Hdr Ext Len / 2) - 1 and no HMAC TLV
    (seg6_require_hmac=0) is dropped with the same ICMPv6 Parameter
    Problem.

The malformed SRHs are built with hmac/hashlib/struct and sent through
AF_PACKET sockets. ICMPv6 and forwarded packets are captured with
AF_PACKET sockets in the tx and dst namespaces, and Ip6InHdrErrors is
read from /proc/net/snmp6. Namespaces and interfaces carry a per-run
random suffix and are removed on exit.

On a kernel without the Last Entry/Segments Left fix, test 4 observes
the malformed packet being forwarded (fwd > 0, icmp == 0) and test 5
observes no ICMPv6 Parameter Problem, so the test fails; with the fix
all five tests pass. The test skips (ksft_skip=4) when the kernel or
iproute2 lacks SRv6 HMAC support.

Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/srv6_hmac_test.sh | 288 ++++++++++++++++++
 2 files changed, 289 insertions(+)
 create mode 100755 tools/testing/selftests/net/srv6_hmac_test.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce0443..c041400ff 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -106,6 +106,7 @@ TEST_PROGS := \
 	srv6_end_x_next_csid_l3vpn_test.sh \
 	srv6_hencap_red_l3vpn_test.sh \
 	srv6_hl2encap_red_l2vpn_test.sh \
+	srv6_hmac_test.sh \
 	srv6_iptunnel_cache.sh \
 	stress_reuseport_listen.sh \
 	tcp_ecmp_failover.sh \
diff --git a/tools/testing/selftests/net/srv6_hmac_test.sh b/tools/testing/selftests/net/srv6_hmac_test.sh
new file mode 100755
index 000000000..9edf65091
--- /dev/null
+++ b/tools/testing/selftests/net/srv6_hmac_test.sh
@@ -0,0 +1,288 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# SRv6 HMAC receive-path test.
+#
+# Test 1: kernel encap + HMAC is delivered.
+# Test 2: kernel encap.red + HMAC is delivered.
+# Test 3: an SRH without HMAC is dropped when seg6_require_hmac=1.
+# Test 4: a signed SRH with Segments Left > Last Entry + 1 is dropped,
+#         Ip6InHdrErrors increases and an ICMPv6 Parameter Problem with
+#         Code 0 and Pointer 43 (Segments Left) is returned.
+# Test 5: an SRH with Last Entry > (Hdr Ext Len / 2) - 1 and no HMAC TLV is
+#         dropped by the first condition of the same check (require_hmac=0),
+#         with the same ICMPv6 Parameter Problem.
+#
+# Only iproute2 and the Python 3 standard library are used.
+
+set -u
+
+KSFT_SKIP=4
+SUFFIX="$$-$RANDOM"
+ns_tx="srv6hmac-tx-$SUFFIX"
+ns_rx="srv6hmac-rx-$SUFFIX"
+ns_dst="srv6hmac-dst-$SUFFIX"
+veth_tx="a$SUFFIX"
+veth_rx0="b$SUFFIX"
+veth_rx1="c$SUFFIX"
+veth_dst="d$SUFFIX"
+SID="2001:db8:aa::1"
+INNER="2001:db8:2::2"
+SECRET="srv6-hmac-selftest"
+TMPDIR=$(mktemp -d)
+TXMAC=""
+RXMAC0=""
+RXMAC1=""
+DSTMAC=""
+
+cleanup()
+{
+	ip netns del "$ns_tx" 2>/dev/null
+	ip netns del "$ns_rx" 2>/dev/null
+	ip netns del "$ns_dst" 2>/dev/null
+	rm -rf "$TMPDIR"
+}
+trap cleanup EXIT
+
+skip()
+{
+	echo "1..0 # SKIP $*"
+	exit $KSFT_SKIP
+}
+
+command -v ip >/dev/null 2>&1 || skip "ip command not found"
+command -v python3 >/dev/null 2>&1 || skip "python3 not found"
+
+ip netns del "$ns_tx" 2>/dev/null
+ip netns del "$ns_rx" 2>/dev/null
+ip netns del "$ns_dst" 2>/dev/null
+ip netns add "$ns_tx" 2>/dev/null || skip "cannot create netns"
+ip netns add "$ns_rx" 2>/dev/null || skip "cannot create netns"
+ip netns add "$ns_dst" 2>/dev/null || skip "cannot create netns"
+
+if ! printf '%s\n' "$SECRET" | ip netns exec "$ns_rx" ip sr hmac set 1 sha256 >/dev/null 2>&1; then
+	skip "SRv6 HMAC support not available"
+fi
+
+ip link add "$veth_tx" type veth peer name "$veth_rx0"
+ip link add "$veth_rx1" type veth peer name "$veth_dst"
+ip link set "$veth_tx" netns "$ns_tx"
+ip link set "$veth_rx0" netns "$ns_rx"
+ip link set "$veth_rx1" netns "$ns_rx"
+ip link set "$veth_dst" netns "$ns_dst"
+for n in "$ns_tx" "$ns_rx" "$ns_dst"; do
+	ip -n "$n" link set lo up
+done
+ip -n "$ns_tx" link set "$veth_tx" up
+ip -n "$ns_rx" link set "$veth_rx0" up
+ip -n "$ns_rx" link set "$veth_rx1" up
+ip -n "$ns_dst" link set "$veth_dst" up
+
+TXMAC=$(ip -n "$ns_tx" link show "$veth_tx" | awk '/link\/ether/ {print $2}')
+RXMAC0=$(ip -n "$ns_rx" link show "$veth_rx0" | awk '/link\/ether/ {print $2}')
+RXMAC1=$(ip -n "$ns_rx" link show "$veth_rx1" | awk '/link\/ether/ {print $2}')
+DSTMAC=$(ip -n "$ns_dst" link show "$veth_dst" | awk '/link\/ether/ {print $2}')
+
+ip -n "$ns_tx" addr add 2001:db8:1::1/64 nodad dev "$veth_tx"
+ip -n "$ns_rx" addr add 2001:db8:1::2/64 nodad dev "$veth_rx0"
+ip -n "$ns_rx" addr add "$SID"/128 nodad dev "$veth_rx0"
+ip -n "$ns_rx" addr add 2001:db8:2::1/64 nodad dev "$veth_rx1"
+ip -n "$ns_dst" addr add "$INNER"/64 nodad dev "$veth_dst"
+
+ip -n "$ns_tx" neigh add 2001:db8:1::2 lladdr "$RXMAC0" dev "$veth_tx" nud permanent
+ip -n "$ns_tx" neigh add "$SID" lladdr "$RXMAC0" dev "$veth_tx" nud permanent
+ip -n "$ns_rx" neigh add 2001:db8:1::1 lladdr "$TXMAC" dev "$veth_rx0" nud permanent
+ip -n "$ns_rx" neigh add "$INNER" lladdr "$DSTMAC" dev "$veth_rx1" nud permanent
+ip -n "$ns_dst" neigh add 2001:db8:2::1 lladdr "$RXMAC1" dev "$veth_dst" nud permanent
+
+ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf.all.forwarding=1
+ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf.all.seg6_enabled=1
+ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf."$veth_rx0".seg6_enabled=1
+ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf."$veth_rx0".seg6_require_hmac=1
+ip netns exec "$ns_tx" sysctl -qw net.ipv6.conf.all.seg6_enabled=1
+ip netns exec "$ns_tx" sysctl -qw net.ipv6.conf."$veth_tx".seg6_enabled=1
+printf '%s\n' "$SECRET" | ip netns exec "$ns_tx" ip sr hmac set 1 sha256 >/dev/null 2>&1
+
+ip -n "$ns_dst" -6 route add 2001:db8:1::/64 via 2001:db8:2::1 dev "$veth_dst" 2>/dev/null
+ip -n "$ns_tx" -6 route add "$SID"/128 dev "$veth_tx"
+
+pass=0
+fail=0
+ok()  { echo "ok $1 - $2"; pass=$((pass + 1)); }
+nok() { echo "not ok $1 - $2"; fail=$((fail + 1)); }
+
+flush_routes()
+{
+	ip -n "$ns_tx" -6 route flush dev "$veth_tx" 2>/dev/null
+	ip -n "$ns_tx" -6 route add 2001:db8:1::/64 dev "$veth_tx" 2>/dev/null
+	ip -n "$ns_tx" -6 route add "$SID"/128 dev "$veth_tx" 2>/dev/null
+}
+
+run_icmp_listener()   # iface outfile seconds
+{
+	ip netns exec "$ns_tx" python3 - "$1" "$2" "$3" <<'PY' &
+import socket, struct, sys, time
+iface, out, dur = sys.argv[1], sys.argv[2], float(sys.argv[3])
+s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(0x86dd))
+s.bind((iface, 0))
+s.settimeout(0.3)
+end = time.time() + dur
+n = 0
+while time.time() < end:
+    try:
+        f = s.recv(65535)
+    except socket.timeout:
+        continue
+    if len(f) < 14 + 40 + 8:
+        continue
+    if f[12:14] != b'\x86\xdd' or f[14+6] != 58:
+        continue
+    icmp = f[14+40:]
+    if icmp[0] == 4 and icmp[1] == 0 and struct.unpack('!I', icmp[4:8])[0] == 43:
+        n += 1
+open(out, 'w').write(str(n))
+PY
+}
+
+run_fwd_listener()    # iface outfile seconds target
+{
+	ip netns exec "$ns_dst" python3 - "$1" "$2" "$3" "$4" <<'PY' &
+import socket, struct, sys, time
+iface, out, dur = sys.argv[1], sys.argv[2], float(sys.argv[3])
+target = socket.inet_pton(socket.AF_INET6, sys.argv[4])
+s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(0x86dd))
+s.bind((iface, 0))
+s.settimeout(0.3)
+end = time.time() + dur
+n = 0
+while time.time() < end:
+    try:
+        f = s.recv(65535)
+    except socket.timeout:
+        continue
+    if len(f) < 14 + 40:
+        continue
+    if f[12:14] != b'\x86\xdd':
+        continue
+    if f[14+24:14+40] == target:
+        n += 1
+open(out, 'w').write(str(n))
+PY
+}
+
+hdrerrors()
+{
+	ip netns exec "$ns_rx" cat /proc/net/snmp6 2>/dev/null |
+		awk '$1 == "Ip6InHdrErrors" {print $2; exit}'
+}
+
+# 1. encap + HMAC
+flush_routes
+ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap \
+	segs "$SID" hmac 1 src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
+ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 1 "$INNER" >/dev/null 2>&1
+if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
+	ok 1 "encap with HMAC is delivered"
+else
+	nok 1 "encap with HMAC is delivered"
+fi
+
+# 2. encap.red + HMAC
+flush_routes
+ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap.red \
+	segs "$SID" hmac 1 src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
+ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 1 "$INNER" >/dev/null 2>&1
+if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
+	ok 2 "encap.red with HMAC is delivered"
+else
+	nok 2 "encap.red with HMAC is delivered"
+fi
+
+# 3. SRH without HMAC is dropped when seg6_require_hmac=1
+flush_routes
+ip -n "$ns_tx" -6 route add "$INNER"/128 encap seg6 mode encap \
+	segs "$SID" src 2001:db8:1::1 dev "$veth_tx" 2>/dev/null
+if ip netns exec "$ns_tx" ping -6 -I 2001:db8:1::1 -c 1 -W 2 "$INNER" >/dev/null 2>&1; then
+	nok 3 "SRH without HMAC is dropped when seg6_require_hmac=1"
+else
+	ok 3 "SRH without HMAC is dropped when seg6_require_hmac=1"
+fi
+
+# helper: send raw SRH, listen for ICMP and forwarded packet
+run_raw_case()
+{
+	local name=$1 sid=$2 hdrlen=$3 sl=$4 last=$5 flags=$6 body=$7 require=$8
+	local icmpf="$TMPDIR/icmp-$name" fwdf="$TMPDIR/fwd-$name"
+	local before after
+	for i in all "$veth_rx0"; do
+		ip netns exec "$ns_rx" sysctl -qw net.ipv6.conf.$i.seg6_require_hmac="$require"
+	done
+	before=$(hdrerrors)
+	run_icmp_listener "$veth_tx" "$icmpf" 4
+	run_fwd_listener "$veth_dst" "$fwdf" 4 "$INNER"
+	sleep 1
+	ip netns exec "$ns_tx" python3 - "$veth_tx" "$sid" "$hdrlen" "$sl" \
+		"$last" "$flags" "$body" "$TXMAC" "$RXMAC0" <<'PY'
+import socket, struct, sys
+iface, sid, hdrlen, sl, last, flags, body, txmac, rxmac = sys.argv[1:10]
+hdrlen = int(hdrlen); sl = int(sl); last = int(last); flags = int(flags)
+def a6(s): return socket.inet_pton(socket.AF_INET6, s)
+srh = struct.pack('!BBBBBBH', 59, hdrlen, 4, sl, last, flags, 0)
+srh += bytes.fromhex(body)
+outer = struct.pack('!IHBB', 6 << 28, len(srh), 43, 64) + a6('2001:db8:1::1') + a6(sid) + srh
+f = struct.pack('!6s6sH', bytes.fromhex(rxmac.replace(':', '')),
+                bytes.fromhex(txmac.replace(':', '')), 0x86dd) + outer
+s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW); s.bind((iface, 0))
+for _ in range(3): s.send(f)
+PY
+	sleep 4
+	after=$(hdrerrors)
+	[ -f "$icmpf" ] || echo 0 > "$icmpf"
+	[ -f "$fwdf" ] || echo 0 > "$fwdf"
+	echo "RAW $name icmp=$(cat "$icmpf") fwd=$(cat "$fwdf") hdrerrors=$((after - before))"
+	RAW_NAME=$name
+	RAW_ICMP=$(cat "$icmpf")
+	RAW_FWD=$(cat "$fwdf")
+	RAW_ERR=$((after - before))
+}
+
+# 4. signed SRH with SL > Last Entry + 1 (valid HMAC, require_hmac=1)
+# body: SID(16) + target(16) + TLV(40), hdrlen=9
+BODY_SL=$(python3 - <<'PY'
+import hashlib, hmac, struct, socket
+def a6(s): return socket.inet_pton(socket.AF_INET6, s)
+sid = a6('2001:db8:aa::1'); target = a6('2001:db8:2::2')
+text = a6('2001:db8:1::1') + bytes([0, 8]) + struct.pack('!I', 1) + sid
+mac = hmac.new(b'srv6-hmac-selftest', text, hashlib.sha256).digest()
+body = struct.pack('!BBBBBBH', 59, 9, 4, 2, 0, 8, 0) + sid + target
+body += struct.pack('!BBHI', 5, 38, 0, 1) + mac
+# strip the 8-byte SRH header: the helper adds it
+print(body[8:].hex())
+PY
+)
+run_raw_case sl2 "2001:db8:aa::1" 9 2 0 8 "$BODY_SL" 1
+if [ "$RAW_ICMP" -gt 0 ] && [ "$RAW_FWD" -eq 0 ] && [ "$RAW_ERR" -gt 0 ]; then
+	ok 4 "SL > Last Entry + 1 is dropped with ICMPv6 Parameter Problem"
+else
+	nok 4 "SL check failed (icmp=$RAW_ICMP fwd=$RAW_FWD err=$RAW_ERR)"
+fi
+
+# 5. Last Entry > (Hdr Ext Len / 2) - 1, SL=2, no HMAC TLV, require_hmac=0
+# hdrlen=6 (56 bytes): segment[0] + 32 bytes; Last Entry=3 is invalid.
+BODY_LE=$(python3 - <<'PY'
+import struct, socket
+def a6(s): return socket.inet_pton(socket.AF_INET6, s)
+sid = a6('2001:db8:aa::1')
+body = struct.pack('!BBBBBBH', 59, 6, 4, 2, 3, 0, 0) + sid + b'\x00' * 32
+print(body[8:].hex())
+PY
+)
+run_raw_case le "2001:db8:aa::1" 6 2 3 0 "$BODY_LE" 0
+if [ "$RAW_ICMP" -gt 0 ] && [ "$RAW_ERR" -gt 0 ]; then
+	ok 5 "Last Entry > (Hdr Ext Len / 2) - 1 is dropped with ICMPv6 Parameter Problem"
+else
+	nok 5 "Last Entry check failed (icmp=$RAW_ICMP err=$RAW_ERR)"
+fi
+
+echo "1..5"
+[ "$fail" -eq 0 ]

