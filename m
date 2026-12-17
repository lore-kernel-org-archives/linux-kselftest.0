Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501716;
	b=kwBkabANQBnLyzMKi9PIPetgKwVxkKXWKSMIACpATH4cpiyBPE25XJCEGO1KMpl617Be
	 uZwBIEAqIqSNOLGAkQez1xazBAWMVzbkvcMkoMD3kYwdMC0ISK56OdBx7MlVmBabhFLKU
	 MWgHOsBAjLy7aw66oVsAzoUpq8nXlp3+NVxdUHFFYKkcb/t30Z2BrBoZCQFwVbjNDNjIL
	 A8jzXpw72M6Quzb2DjQlmQcBy01+1fJ3N/3AmB5OHTIvBX4eQlPHN3mt7Ct2fCBDBUVgO
	 Z+vN0d4HZpZCpnx2EXmJ91dot7Gtlb9fAAy1yIB3/FWJtA4DTSf1OxDa86aMA1dk57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501716;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=QcreMeF+HRdZGNkXQmtOEFTWc27Wu+UpTi4ev54+NOs=;
	b=4D3GHJUwHZA9UQIkwEMYMaS08NFCxmgONvw0A/6HWV10rwQXVtVHnEXgKaoeUvJvFcLL
	 GJA992cy/mmr04E0ggp71Ffdht/iQwYFU2mnYoKK1WhKxIPqpt9yC/jB91mpIGz9v3Xuw
	 gNDQ6d/7S5MXOyA0Y8XaLpURvN7TD8aElXpSicAnotV+Hyx+0WnPMW8mVGQD4dlpDXil/
	 FOrlYC6To8SNac3sd7PCv9b0zd3ed8WN4QRN9OqYxDcw3YIh7RPTzkNF7mQibbxNzuimh
	 foVQVaVgqJmP2VhbjW8ubaOsHXbibw/DxjMHzb/H72Ba8CXVKp4ij3M0zhSFNxaAz1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=l0dqIQCq;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61210606A32C;
	Thu, 17 Dec 2026 10:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61210606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=l0dqIQCq
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jqmXY07f7z5vvT;
	Thu, 17 Dec 2026 11:01:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797501709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=QcreMeF+HRdZGNkXQmtOEFTWc27Wu+UpTi4ev54+NOs=;
	b=l0dqIQCqE2jSn00HtCQgGGsjARjbrwTkTB/v3Y1G6Y0KvXT5uMwjj4Q/BNlmcOy6jpSVg6
	QdObyIJ8u+V0sEoxnjFriNnPwBXWk8qRPHFiCtXkNwXbzkiWUbvFUGei9CO24D5EdB1N9J
	YCSrvCm6DogJkz0xtdSVJ2nH+/dJc7Bzmkr2XHyrujpCVoTOCHOhhZfzgFjSG9j9icxj3r
	9JQvtSPYkj7ogPA49Uae+ei57tZ0vTnzUANq8utb0Nl8uuO+JdyPZULKL8cOithqLJQ653
	VE8ep9Kvh4Zkcxpjv4ODtWvkRhORMlw/mLja03D/KKX4+4V5b83v14B+u7qr0Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH ipsec-next v5] selftests: net: add a test for xfrm policy removal
Date: Thu, 17 Dec 2026 11:01:31 +0100
Message-ID: <20261217100133.209580-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jqmXY07f7z5vvT

Check that a socket that cached its route while an allow policy matched
its flow stops sending in plaintext once that policy is deleted, deleted
by index, expires or is flushed.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Without "xfrm: advance the route generation when policies are removed",
posted to ipsec, all eight cases fail:
https://lore.kernel.org/netdev/20261217094054.175616-1-ralf@mandelbit.com/

Changes since v4 https://lore.kernel.org/netdev/cover.1796810617.git.ralf@mandelbit.com/
- Split from the fix and sent to ipsec-next. (Steffen)
- Rewrite the test in Python with the net selftest library, which opens
  the socket in the namespace directly. (Sabrina)
- Drop Nicolas's Reviewed-by, since the test was rewritten.

Changes since v3 https://lore.kernel.org/netdev/cover.1796200887.git.ralf@mandelbit.com/
- Add Nicolas's Reviewed-by.

Changes since v2 https://lore.kernel.org/netdev/cover.1795797791.git.ralf@mandelbit.com/
- Pass nodad for IPv6 only and give the expiring policy a longer
  lifetime. (Nicolas)
- Fail rather than skip when a policy is rejected or the first datagram
  fails, and wait for the deferred invalidation after an expiry.
  (Sashiko)

v1 had no selftest.

 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/xfrm_policy_removal.py      | 146 ++++++++++++++++++
 3 files changed, 148 insertions(+)
 create mode 100755 tools/testing/selftests/net/xfrm_policy_removal.py

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index c80dabbcc907..3ab9c5247dab 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -138,6 +138,7 @@ TEST_PROGS := \
 	vrf_route_leaking.sh \
 	vrf_strict_mode_test.sh \
 	xfrm_policy.sh \
+	xfrm_policy_removal.py \
 	xfrm_state.sh \
 # end of TEST_PROGS
 
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index dab62cdfa27b..a9db5294a365 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -19,6 +19,7 @@ CONFIG_DUMMY=y
 CONFIG_GENEVE=m
 CONFIG_GTP=m
 CONFIG_IFB=y
+CONFIG_INET6_ESP=y
 CONFIG_INET_DIAG=y
 CONFIG_INET_ESP=y
 CONFIG_INET_ESP_OFFLOAD=y
diff --git a/tools/testing/selftests/net/xfrm_policy_removal.py b/tools/testing/selftests/net/xfrm_policy_removal.py
new file mode 100755
index 000000000000..7dd087e66973
--- /dev/null
+++ b/tools/testing/selftests/net/xfrm_policy_removal.py
@@ -0,0 +1,146 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Test that removing an xfrm policy invalidates the routes cached under it."""
+
+import re
+import socket
+
+from lib.py import (
+    CmdExitFailure,
+    KsftNamedVariant,
+    KsftSkipEx,
+    NetNS,
+    NetNSEnter,
+    ip,
+    ksft_busy_wait,
+    ksft_eq,
+    ksft_exit,
+    ksft_run,
+    ksft_variants,
+)
+
+KEY = "0x0102030405060708090a0b0c0d0e0f1011121314"
+PORT = 5002
+COUNT = 10
+
+ADDRS = {
+    4: (socket.AF_INET, "10.0.0.1", "10.0.0.2", "24"),
+    6: (socket.AF_INET6, "2001:db8::1", "2001:db8::2", "64 nodad"),
+}
+
+
+def setup(ns, family, mode):
+    """Set up a dummy device with an ESP state and the policies.
+
+    The allow policy lets UDP to PORT out in plaintext. Everything else
+    needs ESP, or for the flush, is blocked by the output default.
+    """
+    _, src, dst, plen = ADDRS[family]
+
+    ip("link add dummy0 type dummy", ns=ns)
+    # Adding link-local routes would advance the route generation
+    ip("link set dummy0 addrgenmode none", ns=ns)
+    ip("link set dummy0 up", ns=ns)
+    ip(f"addr add {src}/{plen} dev dummy0", ns=ns)
+
+    try:
+        ip(f"xfrm state add src {src} dst {dst} proto esp spi 0x1000 reqid 1 "
+           f"mode transport aead rfc4106(gcm(aes)) {KEY} 128", ns=ns)
+    except CmdExitFailure as e:
+        raise KsftSkipEx("no ESP support") from e
+
+    if mode == "flush":
+        # The flush also removes the ESP policy
+        ip("xfrm policy setdefault out block", ns=ns)
+    else:
+        ip(f"xfrm policy add src {src} dst {dst} dir out priority 100 "
+           f"tmpl src {src} dst {dst} proto esp reqid 1 mode transport", ns=ns)
+
+    limit = "limit time-hard 3" if mode == "expire" else ""
+    ip(f"xfrm policy add src {src} dst {dst} proto udp dport {PORT} "
+       f"dir out priority 10 action allow {limit}", ns=ns)
+
+
+def esp_packets(ns):
+    """Return how many packets the SA has encrypted."""
+    out = ip("-s xfrm state", ns=ns).stdout
+    return int(re.search(r", (\d+)\(packets\)$", out, re.M).group(1))
+
+
+def allow_policy_gone(ns):
+    """Return whether the allow policy is no longer listed."""
+    return f"dport {PORT}" not in ip("xfrm policy list dir out", ns=ns).stdout
+
+
+def remove_allow_policy(ns, family, mode):
+    """Remove the allow policy as mode says and wait until it is gone."""
+    _, src, dst, _ = ADDRS[family]
+
+    if mode == "delete":
+        ip(f"xfrm policy delete src {src} dst {dst} proto udp dport {PORT} "
+           "dir out", ns=ns)
+    elif mode == "index":
+        out = ip("-s xfrm policy list dir out", ns=ns).stdout
+        index = re.search(rf"dport {PORT} .*\n.* index (\d+) ", out).group(1)
+        ip(f"xfrm policy delete dir out index {index}", ns=ns)
+    elif mode == "flush":
+        ip("xfrm policy flush", ns=ns)
+
+    # An expiring policy is removed by its timer
+    ksft_busy_wait(lambda: allow_policy_gone(ns), sleep=0.1, deadline=10,
+                   comment="the allow policy was not removed")
+
+
+def try_send(sock):
+    """Send a datagram on sock and return whether the send succeeded."""
+    try:
+        sock.send(b"x")
+    except OSError:
+        return False
+    return True
+
+
+@ksft_variants([
+    KsftNamedVariant(f"ipv{family}_{mode}", family, mode)
+    for family in (4, 6)
+    for mode in ("delete", "index", "expire", "flush")
+])
+def test_removal(family, mode):
+    """Check that removing the allow policy stops plaintext on a socket."""
+    af, _, dst, _ = ADDRS[family]
+
+    with NetNS() as ns:
+        setup(ns, family, mode)
+        with NetNSEnter(ns), socket.socket(af, socket.SOCK_DGRAM) as sock:
+            # Cache the plain route in the socket
+            sock.connect((dst, PORT))
+            sock.send(b"x")
+            ksft_eq(esp_packets(ns), 0, "the allow policy did not apply")
+
+            remove_allow_policy(ns, family, mode)
+            if mode == "expire" and family == 6:
+                # On expiry, the IPv6 routes are only invalidated once a
+                # work item has run, so send until a datagram is encrypted
+                ksft_busy_wait(lambda: try_send(sock) and esp_packets(ns),
+                               deadline=5,
+                               comment="the datagrams were not encrypted")
+
+            esp = esp_packets(ns)
+            sent = sum(try_send(sock) for _ in range(COUNT))
+            if mode == "flush":
+                ksft_eq(sent, 0, "datagrams were not blocked")
+            else:
+                ksft_eq(sent, COUNT, "sends failed")
+                ksft_eq(esp_packets(ns) - esp, COUNT,
+                        "datagrams were sent in plaintext")
+
+
+def main():
+    """Run the policy removal tests."""
+    ksft_run([test_removal])
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()

base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.56.1

