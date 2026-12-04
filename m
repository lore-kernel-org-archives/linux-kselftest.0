Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428620;
	b=pwkHvFAOdTH2neIDBoczWOfhVa37eTFmWjVBMYLd/VobKId1de9KCwtOF/sVoVzzClKu
	 v0PSSbOPeV9DYPezaFnLY6L2/VNTpbiKKKL7NjgRbh2/7SoyfWiwDoz9dbKfUGyKks4MP
	 rgO/SVQ3Dl9sBtW7Z/Bl/mJHoqkQIzIEB5qcECjaqHTb9QwlKNgbH/WFB4/s3hFVL/Rz/
	 MVpjP608CnBYn9H9K7E5pjZlEtEqBMUWDg2qYIEc4Yh6NMv9ImpIno4jgY8C+K8nM5EnX
	 UUCO3CRJlUP1z6ialFxI0qncGfFcMDzoPGEjNDs8SvIHeqBwe1QzBd7tBBbJExKbK/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sB1HzXN9Odhyq7wdIPzchtgLD/ZmLUrNOxmr7c0zDCU=;
	b=QS3kNSUPq9PSaZGBtk52bg/gcr1zNywj1Rg9Wy0BPgOA58FmEbxhazc+4hsGYkmS/h9/
	 QOMpUcRHMWKaZ9Ub7omv7FxYDVeR3xm0Ln/eHZGVoA0DMFTDXE1TapectkFeXfGiRDUog
	 Qa/22JSYhHZt3fjvkpsWknn3/h+uboA4v1fUtcDrvqETXZKJaNBuslSyLK86gvpIXKE2e
	 HC4L6c53j7cobfhtMA/aBmgYrehQ4v99LbskT29KkvWUsFusQNTEG0VZxPgvvDbn57WGS
	 ab7s6UnACXRFqsvTWPnTGppm+jcB3jTOcCK9h/GmUzo319tY81e36TsAo0qbSkkYPGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VzFZbFGn;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A198606A684
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A198606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VzFZbFGn
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f05b465cd1so11080115ad.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796428617; x=1797033417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sB1HzXN9Odhyq7wdIPzchtgLD/ZmLUrNOxmr7c0zDCU=;
        b=VzFZbFGnIYSyMDoYWJOnhN9bolsp01urbgRNMzO6jzgYW2hxQFEMpLOFp51MNJLQHL
         QPd3oASxInO963sPg+1P2RfFhTjVIEiFanPnHhRgv4A593SscJ93MEMccz7i51p3RW/c
         tJ0LMN7JZuUn8ffBe3d9FLROPa2hrFVA548hy1msTDpk11jcDSFx/VOIwh59owoi1NmG
         oH5k9HnL+Z5VUxcArKGGhl1VcVtDv7nMGU1jzlcCo2RgOsiPs+56tZVU0Xr8l9zrZNUg
         AA3zCf356NURshfhhTap5ra3ClAD9ZODcDSp1vpinNQY4ai8/O/VrZP8xs3WPBS+2vOu
         5sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428617; x=1797033417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sB1HzXN9Odhyq7wdIPzchtgLD/ZmLUrNOxmr7c0zDCU=;
        b=h9bmufXgZSjE1WI+OBNZYArIJi6Bw7Sak7TKQ4T3S8GWd/ckBy+4awkPn2BjJc4Y0w
         vssLpPQsD8IOhPaJb994KT58FiQaDuBIvqYwrvjNwGK8ngB7OL5ec01F9hBp1ZKm/2jr
         KPhSnJR19VDBAAOl/pshQ4krfacRVYKNrCqMnBc6/XP4xOzr+4te8x+BNN07SFe30oIK
         JS5HGJ+SD7xiEPuE0zm5Q02ONxBvxCJE4rZV9uZ9hd5Twdxpma6GADXq6WPjq25jLk4o
         wyhh8wiqFJ5Vdp5gtYOChC4pY/v17YZvtis0TXbv46A4GZDcuR36koX24nNQvtQvVBfq
         Ajqg==
X-Forwarded-Encrypted: i=1; AL+hErHdRkweA2yB9o3Pu/smFa/KtUyVM2D7vxhTWB8soqevq+GkbxZW9XMs0QT/4Kzj82GG/AjxT/6P6g8Q7eqEF7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQrP2AKxUo0zjawqKl9pECV4JH8vPbYMe1bf1BdJTG//VwBqaW
	g8+QC0QTFB9Jo93Pv3P3TmCzjpHPu8ypse7nEND4e9QQ+QqOrbF7Rof8XC+hE+X4kci82rNRQXo
	z8gpT9r9Mx/vnkHuHG5CR1nXODJwgl7MJG50G
X-Gm-Gg: AZFdTZfDWzeKFS+4Ut3Hc7GWo8dm/ABzbIHeq8BnF/3gWOmv88h/l0gq3h0FM32eFxj
	RiVhoHOA2/c/G6MiNweclLWcuNZxugen5+OKFx89OhqmRDZqYnTt5tfV+1Ri5nP3PbanvRGSsY4
	d28vmB7txFBWeM3c7aEnYkLMcaw8ADcAJee6Ipt2SiDZ7KthtaJtAgWqlQ/GfKA2FVti3B3Lgcz
	QyB+i8SYPo6Nd4SeMG2dIB+g7bg8zL7bUtpvZKvdUuWbUjBdiVLu34Yqmt+R7pl8S45DKJVohNF
	8PpDO8W3Bl9Ai8Rdsiiup/45jP36xzDiRKdTc+8dU4Dm1JpEgqU39ZMAahZJLWwIZtyyziwCZl3
	LaO8A8eyxpdcvftTtWUuPTekyjoxYgOEYeiE=
X-Received: by 2002:a17:90b:5868:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b5e067e843mr3137446a91.41.1796428617464;
        Fri, 04 Dec 2026 15:56:57 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61664813dsm281204a91.2.2026.12.04.15.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:56:57 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id DFF5C400F2;
	Fri,  4 Dec 2026 16:56:56 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id DC76EDCE140; Fri,  4 Dec 2026 16:56:56 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Rishikesh Jethwani <rjethwani@purestorage.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v3 9/9] selftests: net: verify that IP refuses to fragment TLS offload data
Date: Fri,  4 Dec 2026 16:53:56 -0700
Message-ID: <20261204235642.36653-10-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204235642.36653-1-rjethwani@purestorage.com>
References: <20261204235642.36653-1-rjethwani@purestorage.com>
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

Pause an offloaded echo and reroute it onto a path whose MTU is below
the established connection's segment size. Cover both the NIC and a
macvlan upper. Clear DF on the client socket rather than changing the
namespace default.

A stalled echo alone does not prove IP refused fragmentation. Verify
that TX offload was active, ip_do_fragment() returned -EMSGSIZE for
the marked skbs, and no fragment reached output or device egress.
Require the client to time out after resuming and the peer to receive
no bytes beyond the pre-pause echo, with no TLS decryption error.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/drivers/net/hw/config |  13 +
 .../selftests/drivers/net/hw/tls_hw_offload.c |  28 +-
 .../drivers/net/hw/tls_hw_offload.py          | 258 +++++++++++++++++-
 3 files changed, 297 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index dab194fb27ee..d36de1f3b2de 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -1,12 +1,18 @@
 CONFIG_BONDING=y
+CONFIG_BPF_EVENTS=y
+CONFIG_BPF_JIT=y
 CONFIG_BPF_SYSCALL=y
+CONFIG_DEBUG_INFO_BTF=y
+CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT=y
 CONFIG_FAIL_FUNCTION=y
 CONFIG_FAULT_INJECTION=y
 CONFIG_FAULT_INJECTION_DEBUG_FS=y
 CONFIG_FUNCTION_ERROR_INJECTION=y
+CONFIG_FUNCTION_TRACER=y
 CONFIG_HUGETLBFS=y
 CONFIG_INET6_ESP=y
 CONFIG_INET6_ESP_OFFLOAD=y
+CONFIG_INET_DIAG=y
 CONFIG_INET_ESP=y
 CONFIG_INET_ESP_OFFLOAD=y
 CONFIG_IO_URING=y
@@ -14,6 +20,8 @@ CONFIG_IPV6=y
 CONFIG_IPV6_GRE=y
 CONFIG_IPV6_SIT=y
 CONFIG_IPV6_TUNNEL=y
+CONFIG_IP_ADVANCED_ROUTER=y
+CONFIG_IP_MULTIPLE_TABLES=y
 CONFIG_MACVLAN=m
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_BPF=y
@@ -23,6 +31,11 @@ CONFIG_NET_IPGRE_DEMUX=y
 CONFIG_NET_IPIP=y
 CONFIG_NETKIT=y
 CONFIG_NET_SCH_INGRESS=y
+CONFIG_NETFILTER=y
+CONFIG_NETFILTER_EGRESS=y
+CONFIG_NF_TABLES=m
+CONFIG_NF_TABLES_IPV4=y
+CONFIG_NF_TABLES_NETDEV=y
 CONFIG_SYNC_FILE=y
 CONFIG_TLS=y
 CONFIG_TLS_DEVICE=y
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
index 9c1c546d36cf..73cb7a8a7b0f 100644
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
@@ -87,6 +87,9 @@ static int verbose;
 /* -P: pause the client halfway until the harness releases it. */
 static int pause_mid;
 
+/* -D: let IP fragment the client's packets (IP_PMTUDISC_DONT). */
+static int pmtudisc_dont;
+
 /* Upper bound on a helper's lifetime, enforced by SIGALRM. On a timeout
  * the harness can only kill the ssh client of the remote helper, not the
  * helper itself, so each must exit on its own first. A normal run takes a
@@ -254,6 +257,19 @@ static int install_tls_key(int fd, int direction, int cipher)
  * family and %zone scope IDs in link-local addresses). Returns the fd on
  * success, -1 on error (with the fd already closed).
  */
+static int set_pmtudisc_dont(int fd, int family)
+{
+	int val;
+
+	if (family == AF_INET6) {
+		val = IPV6_PMTUDISC_DONT;
+		return setsockopt(fd, IPPROTO_IPV6, IPV6_MTU_DISCOVER, &val,
+				  sizeof(val));
+	}
+	val = IP_PMTUDISC_DONT;
+	return setsockopt(fd, IPPROTO_IP, IP_MTU_DISCOVER, &val, sizeof(val));
+}
+
 static int client_connect_tls(void)
 {
 	struct addrinfo hints = {0}, *res, *rp;
@@ -281,6 +297,12 @@ static int client_connect_tls(void)
 			err = errno;
 			continue;
 		}
+		if (pmtudisc_dont && set_pmtudisc_dont(csk, rp->ai_family) < 0) {
+			err = errno;
+			close(csk);
+			csk = -1;
+			continue;
+		}
 		if (connect(csk, rp->ai_addr, rp->ai_addrlen) == 0)
 			break;
 		err = errno;
@@ -767,6 +789,7 @@ static void print_usage(const char *prog)
 	printf("  -n <N>        Send/echo iterations (default: 100)\n");
 	printf("  -t <type>     Record type test: 21=alert, 22=handshake\n");
 	printf("  -P            Pause halfway (client): ksft_ready(), ksft_wait()\n");
+	printf("  -D            Clear DF, letting IP fragment (client)\n");
 	printf("  -T <sec>      Send/recv timeout (default: %d); lifetime bound\n"
 	       "                becomes 2 * <sec> + 15 (default: %d)\n",
 	       IO_TIMEOUT_S, HELPER_TIMEOUT_S);
@@ -807,7 +830,7 @@ int main(int argc, char *argv[])
 	is_server = !strcmp(argv[1], "server");
 
 	optind = 2; /* skip subcommand */
-	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:PV46h")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:b:r:c:v:n:t:T:DPV46h")) != -1) {
 		switch (opt) {
 		case 's':
 			server_ip = optarg;
@@ -818,6 +841,9 @@ int main(int argc, char *argv[])
 		case 'P':
 			pause_mid = 1;
 			break;
+		case 'D':
+			pmtudisc_dont = 1;
+			break;
 		case 'T':
 			io_timeout_s = atoi(optarg);
 			if (io_timeout_s < 1 || io_timeout_s > 120) {
diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
index e1382cee8dd1..a937ec979a7b 100755
--- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
+++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
@@ -3,9 +3,13 @@
 
 """Test kTLS hardware offload using a C helper binary."""
 
+import errno
 import ipaddress
 import json
 import os
+import re
+import select
+import signal
 import socket
 import struct
 import sys
@@ -27,6 +31,8 @@ from lib.py import (
     ksft_eq,
     ksft_exit,
     ksft_ge,
+    ksft_in,
+    ksft_not_in,
     ksft_pr,
     ksft_run,
     ksft_variants,
@@ -38,9 +44,24 @@ from lib.py import (
 BOND_IFNAME = "tlsbond0"
 MACVLAN_IFNAME = "tlsmv0"
 
-# Second half of the helper's default echo (-n 100, -b 16384).
+# Each half of the helper's default echo (-n 100, -b 16384): -P pauses
+# after the first, and the second is the resumed echo.
+PAUSED_ECHO_BYTES = 50 * 16384
 RESUMED_ECHO_BYTES = 50 * 16384
 
+# Fragmentation cases (see frag_reroute()).
+FRAG_NFT_TABLE = "tlsfrag"
+FRAG_NFT_EGRESS_TABLE = "tlsfrag_egress"
+FRAG_MARK = 0x544c
+FRAG_RT_TABLE = 0x544c
+# Rerouted path's MTU, lowered to the connection's MSS (frag_reroute()).
+FRAG_MTU = 1000
+# The server's recv timeout outlasts the client's lifetime, so the
+# client stalls on its own timeout rather than seeing EOF.
+FRAG_CLIENT_LIFETIME_S = 15
+FRAG_SERVER_IO_TIMEOUT_S = 2 * FRAG_CLIENT_LIFETIME_S
+FRAG_SERVER_LIFETIME_S = 2 * FRAG_SERVER_IO_TIMEOUT_S + 15
+
 # -T for -P cases, long enough for a bounced NIC to retrain.
 PAUSE_IO_TIMEOUT_S = 45
 # bounce_inflight(): outage once the client has sent, and wait for that.
@@ -873,6 +894,240 @@ def test_tls_offload_upper_reroute(cfg):
                     f"({sent} bytes)")
 
 
+def client_mss(peer, port):
+    """The MSS the test client's established socket sizes segments by.
+
+    -O prints one line per socket. Not finding exactly one is a test
+    failure; ss not reporting the MSS of the one found is a skip.
+    """
+    out = cmd(f"ss -tinHO state established dst {peer} "
+              f"dport = :{port}").stdout
+    socks = [line for line in out.splitlines() if line.strip()]
+    if len(socks) != 1:
+        raise KsftFailEx(f"Expected one client socket to port {port}, "
+                         f"found {len(socks)}: {out.strip()!r}")
+    # Not advmss: or rcvmss:.
+    found = re.search(r"\bmss:(\d+)", socks[0])
+    if not found:
+        raise KsftSkipEx(f"ss reports no mss: for the client socket: "
+                         f"{socks[0].strip()!r}")
+    return int(found.group(1))
+
+
+def frag_reroute(cfg, port, dev):
+    """Reroute the connection onto a small-MTU route without TCP noticing.
+
+    TCP keeps sizing segments for the socket's route, but the route chain
+    re-runs the lookup (ip_route_me_harder()) after marking the skb, so
+    each segment leaves through the policy route and exceeds its MTU. A
+    full segment is the MSS plus at least 40 bytes of headers, so an MTU
+    of at most the MSS is below it whatever the path the connection
+    started on.
+    """
+    peer = cfg.remote_addr_v["4"]
+    mtu = min(FRAG_MTU, client_mss(peer, port))
+    if mtu < 68:
+        raise KsftSkipEx(f"MSS {mtu} leaves no IPv4 MTU below the segments")
+    ip(f"route add {peer}/32 dev {dev} mtu {mtu} table {FRAG_RT_TABLE}")
+    defer(ip, f"route del {peer}/32 dev {dev} table {FRAG_RT_TABLE}")
+    # "create" fails if the table exists, so never delete one we do not own.
+    cmd(f"nft create table ip {FRAG_NFT_TABLE}")
+    defer(cmd, f"nft delete table ip {FRAG_NFT_TABLE}")
+    cmd(f"nft add chain ip {FRAG_NFT_TABLE} out "
+        "{ type route hook output priority mangle ; }")
+    cmd(f"nft add rule ip {FRAG_NFT_TABLE} out ip daddr {peer} "
+        f"tcp dport {port} meta mark set {FRAG_MARK}")
+
+
+def frag_count_egress(dev):
+    """Count the rerouted flow's IPv4 fragments that reach dev.
+
+    Egress runs before validate_xmit_skb(), so this also counts fragments
+    that tls_sw_fallback() or the driver would drop.
+    """
+    table = f"netdev {FRAG_NFT_EGRESS_TABLE}"
+    cmd(f"nft create table {table}")
+    defer(cmd, f"nft delete table {table}")
+    cmd(f"nft add counter {table} frags")
+    cmd(f"nft add chain {table} out "
+        f"{{ type filter hook egress device {dev} priority 0 ; }}")
+    cmd(f"nft add rule {table} out meta mark {FRAG_MARK} "
+        "ip frag-off & 0x3fff != 0 counter name frags")
+
+
+def read_nft_counter(family, table, name):
+    """Packet count of a named nftables counter."""
+    out = json.loads(cmd(f"nft --json list counter {family} {table} "
+                         f"{name}").stdout)
+    return next(obj["counter"]["packets"] for obj in out["nftables"]
+                if "counter" in obj)
+
+
+# @ret: ip_do_fragment() return values for rerouted segments. @frags:
+# their fragments handed to ip_finish_output2(). Without the fix, a
+# fragment can fail in output() and never reach the egress counter, so
+# count both. The skb is not dereferenced on return, where it may be
+# freed. frag_off is read bytewise to avoid a byte swap.
+FRAG_BPFTRACE = f"""
+fentry:ip_do_fragment
+/args.skb->mark == {FRAG_MARK}/
+{{
+    @in[(uint64)args.skb] = 1;
+}}
+fexit:ip_do_fragment
+/@in[(uint64)args.skb]/
+{{
+    @ret[retval] = count();
+    delete(@in[(uint64)args.skb]);
+}}
+fentry:ip_finish_output2
+/args.skb->mark == {FRAG_MARK}/
+{{
+    $frag_off = args.skb->head + args.skb->network_header + 6;
+    if ((*(uint8 *)$frag_off & 0x3f) || *(uint8 *)($frag_off + 1)) {{
+        @frags = count();
+    }}
+}}
+"""
+
+
+def wait_bpftrace_attached(trace, timeout=30):
+    """Wait until bpftrace reports its probes attached, on either pipe."""
+    fds = [trace.proc.stdout.fileno(), trace.proc.stderr.fileno()]
+    deadline = time.monotonic() + timeout
+    seen = b""
+    while b"attached_probes" not in seen and b"Attaching " not in seen:
+        left = deadline - time.monotonic()
+        rlist = select.select(fds, [], [], left)[0] if left > 0 else []
+        if not rlist:
+            raise KsftFailEx(f"bpftrace did not attach: {seen!r}")
+        for fd in rlist:
+            data = os.read(fd, 4096)
+            if not data:
+                raise KsftFailEx(f"bpftrace exited: {seen!r}")
+            seen += data
+
+
+def bpftrace_maps(stdout):
+    """Maps from bpftrace's JSON output, by name without the "@"."""
+    maps = {}
+    for line in stdout.splitlines():
+        try:
+            obj = json.loads(line)
+        except ValueError:
+            continue
+        if obj.get("type") == "map":
+            for name, value in obj["data"].items():
+                maps[name.lstrip("@")] = value
+    return maps
+
+
+def frag_route_dev(cfg, upper):
+    """Return the device for the small-MTU route, setting it up if needed."""
+    if not upper:
+        return cfg.ifname
+    setup_macvlan(cfg)
+    return MACVLAN_IFNAME
+
+
+@ksft_variants([
+    KsftNamedVariant("same_dev", False),
+    KsftNamedVariant("upper", True),
+])
+@ksft_disruptive
+def test_tls_offload_frag(cfg, upper):
+    """IP must not fragment kTLS offload plaintext.
+
+    Every rerouted segment must be refused by ip_do_fragment(), and the
+    connection must stall rather than deliver or corrupt data: the server
+    must have received nothing beyond the bytes echoed before the pause.
+    Segments under the MTU, such as a record's tail, can still leave, but
+    out of order behind a refused one. MTU probing is off, as it would
+    shrink the MSS and end the stall.
+    """
+    require_tls_setup(cfg)
+    if 'Tx' not in cfg.tls_hw_directions:
+        raise KsftSkipEx("Fragmentation test requires DUT TLS TX offload")
+    cfg.require_ipver("4")
+    cfg.require_cmd("nft")
+    cfg.require_cmd("bpftrace")
+    cfg.require_cmd("ss")
+    if not os.path.exists("/sys/kernel/btf/vmlinux"):
+        raise KsftSkipEx("Fragmentation test requires CONFIG_DEBUG_INFO_BTF")
+
+    peer = cfg.remote_addr_v["4"]
+    dev = frag_route_dev(cfg, upper)
+    sysctl_set("net.ipv4.tcp_mtu_probing", 0)
+    # frag_reroute() fills the table; until then, lookups fall through it.
+    ip(f"rule add fwmark {FRAG_MARK} lookup {FRAG_RT_TABLE}")
+    defer(ip, f"rule del fwmark {FRAG_MARK} lookup {FRAG_RT_TABLE}")
+    frag_count_egress(dev)
+
+    port = rand_port()
+    server_cmd = (f"{cfg.bin_remote} server -p {port} -c 128 -v 1.2 -4 "
+                  f"-T {FRAG_SERVER_IO_TIMEOUT_S}")
+    client_cmd = (f"{cfg.bin_local} client -s {peer} -p {port} -c 128 "
+                  "-v 1.2 -4 -P -D")
+
+    tls_before = read_tls_stats()
+    peer_before = read_tls_stats(host=cfg.remote)
+    # Both helpers stall and time out, so check their outcome below.
+    with bkg(["bpftrace", "-f", "json", "-e", FRAG_BPFTRACE],
+             fail=False) as trace:
+        wait_bpftrace_attached(trace)
+        with bkg(server_cmd, host=cfg.remote, exit_wait=True, fail=False,
+                 timeout=FRAG_SERVER_LIFETIME_S + 15) as server:
+            wait_port_listen(port, host=cfg.remote)
+            with bkg(client_cmd, ksft_wait=30, fail=False,
+                     timeout=FRAG_CLIENT_LIFETIME_S + 15) as client:
+                frag_reroute(cfg, port, dev)
+    tls_after = read_tls_stats()
+    peer_after = read_tls_stats(host=cfg.remote)
+
+    dev_tx = stat_diff(tls_before, tls_after, 'TlsTxDevice')
+    ksft_ge(dev_tx, 1,
+            comment=f"HW TX offload not engaged (TlsTxDevice={dev_tx})")
+
+    maps = bpftrace_maps(trace.stdout)
+    rets = maps.get("ret", {})
+    refused = rets.get(str(-errno.EMSGSIZE), 0)
+    ksft_ge(refused, 1,
+            comment=f"no rerouted segment was refused by ip_do_fragment() "
+                    f"(returns: {rets})")
+    ksft_eq(sum(rets.values()), refused,
+            comment=f"ip_do_fragment() returned other than -EMSGSIZE for "
+                    f"rerouted segments (returns: {rets})")
+    built = maps.get("frags", 0)
+    ksft_eq(built, 0,
+            comment=f"ip_do_fragment() passed {built} fragments of rerouted "
+                    f"segments to ip_finish_output2()")
+
+    ksft_in("Resumed", client.stdout,
+            comment="client never resumed after the reroute")
+    ksft_not_in("mismatch", client.stdout,
+                comment="client got a corrupted echo")
+    stalled = (client.ret == -signal.SIGALRM or
+               "Resource temporarily unavailable" in client.stdout)
+    ksft_eq(stalled, True,
+            comment=f"client did not stall (exit {client.ret}): "
+                    f"{client.stdout.strip()}")
+    decrypt_err = stat_diff(peer_before, peer_after, 'TlsDecryptError')
+    ksft_eq(decrypt_err, 0,
+            comment=f"peer failed to decrypt (TlsDecryptError={decrypt_err})")
+    # The server reports its total once its recv times out.
+    received = re.search(r"Total received: (\d+) bytes", server.stdout)
+    ksft_eq(received is not None, True,
+            comment=f"server did not report its total: "
+                    f"{server.stdout.strip()}")
+    ksft_eq(int(received.group(1)) if received else None, PAUSED_ECHO_BYTES,
+            comment="server received data sent after the reroute")
+
+    frags = read_nft_counter("netdev", FRAG_NFT_EGRESS_TABLE, "frags")
+    ksft_eq(frags, 0,
+            comment=f"offload plaintext was fragmented "
+                    f"({frags} fragments reached {dev})")
+
+
 def main() -> None:
     """Set up the DUT/peer environment and run the offload test suites."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -884,6 +1139,7 @@ def main() -> None:
         ksft_run([test_tls_offload, test_tls_offload_sizes,
                   test_tls_offload_record_type, test_tls_offload_bond,
                   test_tls_offload_upper_reroute,
+                  test_tls_offload_frag,
                   test_tls_offload_bond_bounce], args=(cfg, ))
     ksft_exit()
 
-- 
2.50.1

