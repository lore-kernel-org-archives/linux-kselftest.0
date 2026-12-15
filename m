Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378108;
	b=QOdvQFd3s4tk0azNVnpGci4vt/Lt0hDxRSO1iaqhDOy5UYngUKG/Eyav/ctP18fUfMXO
	 Av7F5PNopNaOkFiG8pXBx9TDfYq2hoEmXfHFuBRHZZt/X3eUV4alkulTMYWWzEzdM9b6p
	 8XN+4j3kHSzesu9ya1uKFgWrgd1phhUlxR8RLjdkwtUUyhunMOzuIa4nxmhdUMkK/AReQ
	 zVvv/dpRO2Uk6bILwrd0iL0gLsBiiQHoDsMLHtixgLNQWBVCdc2FIP0e4IL6j59k20eil
	 oboRKMwS6z203V6fqRGMq2B1kZ6cyR8Uka9zz9smhLuZbdfmCjcq2TKrUJffpMGnuNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uaIOt5QQHiUhu8DdRGrrtaYwBDDUnjqMu/3G/Y5tEhc=;
	b=D4Dn1TjBUeU++T992vqYWhhaXsSeOIAyu+8eqU28guSCLND70TZ6W8AQMU3a5pnV9naf
	 R9d2dneqg3KmSlYknIkHrlsyaZ5YWdPFlvRADRPcFki2V5D+9rof4SPK5RzWkxHIgpJ4s
	 jyze066XFSBv0sspq+MJGHYE9CmYI7P4SO39N4UmCP7bWAZ5E3HBmGk7RvGVA93V9WHZK
	 PexT6EwtUSk8GODTsvaVfpn+EX250Gn32JNef9tBNDoaUQPwjNWYxSh4runf9Kxu+ja50
	 fZ7B3AcUfhSTC8P/ho7JOH8da6Z/vppRDR/4YRXWwB0Y7K2jz0SKSGqyPd2xJsXU/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKe3oydq;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3DF606A686
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3DF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKe3oydq
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92125687442so12548046d6.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378107; x=1797982907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaIOt5QQHiUhu8DdRGrrtaYwBDDUnjqMu/3G/Y5tEhc=;
        b=YKe3oydqXJR4sjQ5dVsC5+jLS/OkIVoZEvFqvEhnppUGstOxJZHYP0EYcKnNPOqx21
         7Ke4iGOWwSWYEIj44cNqSN3cmVPeVixuPKhiT0uyM4V+wKBk9nuwwzraitF8gCB7moqd
         oQzj3Dt/x+zZZslMQ6JDqNww5+uWKHBlmyg8CqcQ6ED1iup2cGaP8VcNIJ8ffnrBXJGk
         Kd/himZt18g1Rt1rD29lnN8HxonFbvEGp1F65gubo0vmhKeWrMAcYI5kZgLQ5QoT5JeB
         LcV5uqPc4cuDREhWgcryM0dmg4YrqyswCWWRu9n7WxFvWnsA6CZ1gcYaT3uYDYowIVRX
         fcAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378107; x=1797982907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaIOt5QQHiUhu8DdRGrrtaYwBDDUnjqMu/3G/Y5tEhc=;
        b=lDduo4GzMuqRRc54/g4anOYGbwg26H2vLxNzco5qmTcmhGe5nPMnEpDkgUtp6fEhbp
         w933nVh6xwQjJHyncw+a4T1TupQ5+uFZEi/r/w6Nk16zLkF9mXr3witVShqmXjeYDWX6
         teGddhEiIXxvkZ+xBLEyd5Z0fsaQgHd6Z303l7H1Il/+8yRhue/PFIh5HwhWyRl/WeaE
         r5b3nyuLm2KCJ7CKihS/8n+QVvCP7QRAG4qQrZa9YE1C3Ev256fQqOXzHkLqxE5hEMIW
         bfQRRKGtOyWuEMnrCCQqMqjMqtp8gbsb+KkaTu9Maj6gBDupIKvpf7N1rsKiPWZytUuG
         3xXA==
X-Forwarded-Encrypted: i=1; AL+hErGEHVyoEsK5loE3hd7jJSAlGQzuo300jrO/J6oIM7JUowK6cRsXEb/cKiY1Aa6J8M0bD02F+k9d4jBELFIYbKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHawdD36G2qyrZPn1t0QNyzoYqzD3rOzQwKCkVbDVxtefLckxdu
	Ef5tAquilHVIs6uyxgG5q//zWQgSOrsmPe+DX7sW1DbK6gwwPsQA1v9B
X-Gm-Gg: AZFdTZe1wLxepQqySatej3aYCQbwL/pIkyD3EWp2VnflB07rp2A1drYOurmfuuMuYOZ
	dW8AFpZEZfoIwvrVw9dOnuODEkvTT6fx7/1viHdM9kGJjR9rhQGNZNrOQTxOka3SJ+RfBmufhpf
	xaJ5qan4+crHQlx1W2pKh+a1s5DUjrpgXQXksIPNaRIqqRzAfaO2DFk2zioha+FCcSxv3Z47anD
	sSBgNbOymtgBd7N5/SwMJIbbYwSmEE8AwQgczfy5BpiSVjhg5SIogD0hpesX6CkRPke/pnC/oC6
	E3OQgamJ+aLJjztzkzK80ff0wD+4tPjiaQw8oaPasQuLhB8wkEuMzpiLYYCqMgu0H0eI80zM97v
	eCWba6Db2AJw1wT9CnJnYszwR5S9WU6XBllwA88qBBZhUoUG1kZVw5I9ZgQIpJsUZKRdlgWaYBB
	zZpoDSBiizmSFzgUv1c8zCiDt1OaQ78GQO209ANcqkWxK/0XuB3//zulAzOiw6OqfRYxsGV0prr
	tUapFgbmtr0X0Wg2d1YfsYR9Y/aBuKRouAbNW9Z9+yYfC+L+ep96/1Shme3sGbPZAk6yVKROj8A
	/KHOebDWzTkn9J9y1O0NKDUNnj4bhacp1RlZL/jpdiqy6w8+
X-Received: by 2002:a05:6214:4a05:b0:921:2a52:7961 with SMTP id 6a1803df08f44-92436681c5bmr11107956d6.11.1797378106721;
        Tue, 15 Dec 2026 15:41:46 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:2b::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fc1d7sm5927016d6.21.2026.12.15.15.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:46 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 04/11] selftests: drv-net: tc_flower_police: Test the policed rate and its scope
Date: Tue, 15 Dec 2026 15:41:29 -0800
Message-ID: <20261215234136.574254-5-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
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

From: Mohsin Bashir <hmohsin@meta.com>

Police offload is only useful if matching traffic is held to the configured
rate and other traffic is left alone. Add police_rate to verify that UDP
sent at twice the police rate arrives at the police rate, and
police_isolation to verify that traffic to another address of the device is
not limited.

The rate is measured on the receiver, scaled from the UDP payload to the IP
packet size that act_police counts, and must be within 10%. link_baseline
measures the unpoliced rate, and the policing tests skip if it does not
reach the offered rate, so a slow link is not mistaken for a working
policer.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 156 +++++++++++++++++-
 1 file changed, 152 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 25839a713170..47d56e498141 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -3,14 +3,24 @@
 """Test HW offload of tc-flower rules with a police action on ingress."""
 
 import ipaddress
+import json
+import random
 import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
-from lib.py import ksft_eq
+from lib.py import ksft_eq, ksft_ge
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
-from lib.py import NetDrvEpEnv
+from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
-from lib.py import cmd, defer, ethtool, tc
+from lib.py import cmd, defer, ethtool, ip, tc
+
+
+RATE_MBIT = 100
+TOLERANCE = 0.10
+OFFERED_MBIT = 2 * RATE_MBIT
+MEASURE_SEC = 5
+UDP_PAYLOAD = 1200
+IP6_PKT_LEN = UDP_PAYLOAD + 8 + 40
 
 
 def _setup_clsact(cfg):
@@ -36,6 +46,27 @@ def _local_prefix(cfg):
     return net
 
 
+def _dev_addrs(cfg):
+    addrs = ip(f"-6 addr show dev {cfg.ifname}", json=True)[0]
+    return {a["local"] for a in addrs.get("addr_info", [])}
+
+
+def _add_secondary_addr(cfg, want=None):
+    net = _local_prefix(cfg)
+
+    taken = _dev_addrs(cfg)
+    hosts = range(1, min(net.num_addresses, 1 << 16))
+    for i in random.sample(hosts, len(hosts)):
+        addr = str(net[i])
+        if addr not in taken and (want is None or want(addr)):
+            break
+    else:
+        raise KsftSkipEx("No free address in LOCAL_PREFIX_V6")
+    ip(f"-6 addr add {addr}/128 dev {cfg.ifname} nodad")
+    defer(ip, f"-6 addr del {addr}/128 dev {cfg.ifname}")
+    return addr
+
+
 def _police(rate_mbit):
     return (f"action police rate {rate_mbit}mbit burst 1m "
             "conform-exceed drop/ok")
@@ -79,6 +110,80 @@ def _ctrl_rule(cfg, i=0):
     return f"protocol ipv6 flower dst_ip {net[i + 1]}"
 
 
+def _payload_mbit(mbit):
+    # iperf3 rates only count the UDP payload
+    return round(mbit * UDP_PAYLOAD / IP6_PKT_LEN, 3)
+
+
+def _iperf3(cfg, dst_addr, bw_mbit):
+    runner = Iperf3Runner(cfg, server_ip=dst_addr)
+    server = runner.start_server(json=True)
+    done = False
+    try:
+        runner.start_client(duration=MEASURE_SEC, omit=1,
+                            udp_mbit=_payload_mbit(bw_mbit),
+                            length=UDP_PAYLOAD)
+        done = True
+    except CmdExitFailure as ex:
+        out = f"{ex.cmd.stderr} {ex.cmd.stdout}"
+        raise KsftFailEx(f"iperf3 failed: {out}") from ex
+    finally:
+        server.process(terminate=not done, fail=False, timeout=5)
+    return _rx_mbit(server.stdout)
+
+
+def _rx_ivals(out):
+    try:
+        res = json.loads(out)
+        if "error" in res:
+            raise KsftFailEx(f"iperf3 server: {res['error']}")
+        return [(i["sum"]["seconds"],
+                 i["sum"]["bytes"] * IP6_PKT_LEN / UDP_PAYLOAD)
+                for i in res["intervals"]
+                if not i["sum"].get("omitted")]
+    except (ValueError, KeyError) as ex:
+        raise KsftFailEx(f"iperf3 server output: {out}") from ex
+
+
+def _rx_mbit(out):
+    ivals = _rx_ivals(out)
+    secs = sum(secs for secs, _ in ivals)
+    rx_bytes = sum(rx_bytes for _, rx_bytes in ivals)
+    return rx_bytes * 8 / secs / 1e6 if secs else 0
+
+
+def _check_rate(got, expect, what):
+    low, high = expect * (1 - TOLERANCE), expect * (1 + TOLERANCE)
+    ksft_ge(high, got, f"{what} above the expected {expect:.0f} Mbit/s")
+    ksft_ge(got, low, f"{what} below the expected {expect:.0f} Mbit/s")
+    return low <= got <= high
+
+
+def _check_unpoliced(got, rate_mbit, what):
+    ksft_ge(got, rate_mbit * (1 + TOLERANCE), f"{what} looks policed")
+
+
+def _get_baseline(cfg):
+    if cfg.baseline is None:
+        cfg.require_ipver("6")
+        cfg.baseline = _iperf3(cfg, cfg.addr_v["6"], OFFERED_MBIT)
+        ksft_pr(f"Unpoliced UDP rate {cfg.baseline:.0f} Mbit/s")
+    return cfg.baseline
+
+
+def _check_baseline_rate(cfg):
+    want = OFFERED_MBIT * (1 - TOLERANCE)
+    baseline = _get_baseline(cfg)
+    if baseline < want:
+        raise KsftSkipEx(f"Baseline rate {baseline:.0f} Mbit/s too low, "
+                         f"need {want:.0f} Mbit/s")
+
+
+def _dst_ip_rule(cfg):
+    dst = _add_secondary_addr(cfg)
+    return f"protocol ipv6 flower dst_ip {dst}", dst
+
+
 def offload_flags(cfg):
     """
     Check that a skip_sw police rule is offloaded and reported in_hw, and
@@ -155,11 +260,54 @@ def police_no_leak(cfg):
     ksft_eq(refill, full, "Rules taken after the flush")
 
 
+def link_baseline(cfg):
+    """
+    Measure the unpoliced UDP rate, so that the policing tests can skip if
+    the link is too slow to tell policed traffic from unpoliced.
+    """
+    if not _get_baseline(cfg):
+        raise KsftFailEx("No UDP traffic received")
+
+
+def police_rate(cfg):
+    """
+    Check that UDP sent at twice the police rate to the destination IP of
+    a rule is limited to that rate.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _check_in_hw(cfg, 10)
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "matching flow")
+
+
+def police_isolation(cfg):
+    """
+    Check that traffic to another address of the device is not policed.
+    """
+    _setup_clsact(cfg)
+    rule, _ = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+
+    got = _iperf3(cfg, cfg.addr_v["6"], OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "other address")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        cfg.baseline = None
         ksft_run([offload_flags,
-                  police_no_leak],
+                  police_no_leak,
+                  link_baseline,
+                  police_rate,
+                  police_isolation],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

