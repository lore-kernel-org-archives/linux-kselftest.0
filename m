Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621600;
	b=VlOneKerGj8lHpk0+ePq0ZyZANmGOcEjl6ISJ4AEJXflo0vu4mxOwKlACfeDROqOQ9Se
	 A9aRUKbn2flvQ9d05ePtxNnXJ4O6CJYqbejOT5H6BgA4wKrhG18wSpDLq2opa4pxp7jRY
	 0O1v/fu30xoOa8ivknI37e+CNVljH8cd6rAVY59nrO2eyL5UYAinxTigdcHhdXu1Eb++L
	 F0f6jyej2GJWzBHgqwaSNf9niBognOnCTqTfBSBolKzEcl0tJ9vAqWnjS90NcPMPHzQka
	 yfkEuC1SHGvWcvCuVWZBl02m8hgpjIRgIPnaqGa3+fOdI0Mly6y4R1GibQe7SHdOcyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vabgRwjSwoHdhj4FXFtqATkFWvHdpQ9VOLXbzjYnY64=;
	b=AU2DzT/Ptn4z5/L56wUtA4QXdNhgtdzl/Da67TqU9OYagfdzWoN7VhWemMEd+8asmuJG
	 2jAUu6ZPYUnGlrjmW6jDyTw5rmIMFzj0n4JbUJGf+qm+aBupgg9iy+Je4YP8nzT8NBEg2
	 OqQO7oZT9RqkoPJP7AQVuuwFna5VHb7eme8YtjLbZnlYchR06R66iPUgTh10TJvylgdAo
	 BodPH4/cQl4jrbJdRyn8Kwe+XaGyNVcH0oPG582VtQZmgbn1i4lVqiy5kR7UN/RcysgW5
	 BPsOQ/+yK+wOSqamk48czl1Ar11gxDMkGatEKnGN+/XwnvipBbcggpqQqHUIg8mEv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTkS5Twh;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31564606A6BB
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31564606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTkS5Twh
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso27167065e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621599; x=1797226399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vabgRwjSwoHdhj4FXFtqATkFWvHdpQ9VOLXbzjYnY64=;
        b=pTkS5TwhZTOAKL9/gftYmts2KDscl5o2x7dMQHYrfrTX9WGBXy7n3DF8i7eV/Y5b+l
         /3LiWB7nSkaXgYfS6hifcAbLgTZfmqCjjnMBiknZBA7kGItJUBAIeeEO8hT7vp6pk+HC
         Rl5TjO/awJICLT58Ad12z4iRos6Ub9q/TxRu6psW4fvEsXfBYzw7UCNCPOChkcbIX6oT
         S85Pe8X6P1c81xroslogMYCMuQlkJmgwNu1cCNknhNYo15XmjE78HgI33VGxS7xCsWuh
         gFKoUK8Ty8OzQPNCektn5JeeFHQbGEK3TXWcib1oy1m8xfH8pdNna9Ch9TTQVMhCroEA
         fAow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621599; x=1797226399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vabgRwjSwoHdhj4FXFtqATkFWvHdpQ9VOLXbzjYnY64=;
        b=JhrFwgs+GzXHifxCCEE+A7Y0+lcbO9LPZFl515Qhw7cBaOSywDAk9n6iBARPNnLJmL
         nXQKlELUNs6ERfN6y2UiOZG9xkkzr0CfusXJld8H5oT/krUKwXOj2z/4bR55j/Wve/z7
         6YbH4xQksr+iu+F002te9Mlj7YbeDSpzMhDbWMjCeWdW2LbeNpcA7DyDk+IxO5qkPyku
         ZLdGlBM23ESk3HggfxD/A0I1mN1FKpG2p/4XrSB9HQ1n8A6s0Me8a03U/u2/BEnLzs7w
         KwHrqaBFfoh6LaHlr8cIPGLtcl/tkzrd7Z/nzC+Z/CdZX+dLRZ8KfhUN4IW48GuIkyKq
         hzQQ==
X-Forwarded-Encrypted: i=1; AL+hErHeO2cfYV4mcxtlWKwKCW/XqYI9oD8Bf6CaabkGiTM/TRVJ9XSsO7gLg1Kec9TU+lvpLL24AVSwCrAtAZsEK+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wFrPls3kfy9t80q3Y7egOtxEXtNbP4J4oV2DFgBJUlPswpCtw
	mO31HNaFj4TGEl3PdLaYBJcWOZL6D/h1bWJc46Zn07W/qnpE63lSd3/N
X-Gm-Gg: AZFdTZf9iCnp1prB5ZvCHpAioDLbQKqNVGU5dhcl4ChYc9i4dvuisGzrG1lSLUTX5O/
	syfX0wrRSo/z4KMWYgUclwh/yY/WrDOLGZ9xuU/iGIXaGYHYQe3Wl0+5z3SIKj70ch0+0xsZRju
	x9RJITrMWFzJOlwpVzrXWwEJQdLysgosCROzMEBstnQXksvg6HrcYtVv1C29zUFj65am/1Fl9rd
	4APoSxe/uWMBSmzcK3L22LIVnY3CCSDS1HM+qbM+PcRZmu7ASJskVKKVa4tMJRytINmD/7E/t/+
	lId0obLXH1tX5FUEK2D5/sJKi4g3R9DhLT5CzvAwa2v+4CvPFx0dkNe8IDWPoj6aI6VxrffwTj5
	2iMTCmCVB5h9UWUxep5yVxOsV4BaKtwhYoaYbiTH3szCV9QAU8mZ00fJPoxGRHPlzvNZ6zPm+VO
	WRuD6DMGKDFj1oZp8PgcUdLxUXbKiy9ZAOc/uFEfq4rSeUTmitPVh45ZVjnC4f2b0i2K+fgjj6Y
	G1QpXBGEKtQ0gAdtGb/9nCylE4eShCs4ci9AR6dgmWSz7ZVg6LIFY+AoCUvIUGMsC49gMt+3SXK
	IVSZHjR++ScXn4GhRkWnNFi0e/s=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id 5b1f17b1804b1-4bbfb139c57mr54067415e9.7.1796621598609;
        Sun, 06 Dec 2026 21:33:18 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:5c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm118838455e9.3.2026.12.06.21.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:18 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
Date: Sun,  6 Dec 2026 21:33:03 -0800
Message-ID: <20261207053305.1619757-10-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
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

Changing the channels or RX rings, or taking the link down and up, can be
disruptive to the device. Verify that a policing rule keeps limiting
traffic across each of these, and that a rule added while the link is down
takes effect once it is up.

The ring test doubles the RX ring size, or halves it if doubling would
exceed the maximum. A device that refuses the change is skipped. Rejecting
a rule only while the link is down is a failure.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 146 +++++++++++++++++-
 1 file changed, 140 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index ee58885579f6..f6e966f998d4 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -9,12 +9,12 @@ import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
-from lib.py import ksft_variants, KsftNamedVariant
-from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
-from lib.py import Iperf3Runner, NetDrvEpEnv
+from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
+from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
+from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
 from lib.py import set_ethtool_feat
-from lib.py import cmd, defer, ethtool, ip, tc
-from lib.py import rand_port, rand_ports
+from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
+from lib.py import rand_port, rand_ports, wait_file
 
 
 RATE_MBIT = 100
@@ -490,9 +490,139 @@ def police_delete(cfg):
     _check_unpoliced(got, RATE_MBIT, "after delete")
 
 
+def police_channels(cfg):
+    """
+    Check that a police rule keeps working after the channel count changes.
+    """
+    _setup_clsact(cfg)
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if not cnt:
+        raise KsftSkipEx("Device does not use combined channels")
+    if cnt > 1:
+        new = cnt - 1
+    elif channels.get("combined-max", 0) > 1:
+        new = 2
+    else:
+        raise KsftSkipEx("Cannot change channel count")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": new})
+    except NlError as ex:
+        raise KsftSkipEx(f"Cannot change the channel count to {new}: "
+                         f"{ex}") from ex
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    ksft_eq(cfg.ethnl.channels_get(ehdr)["combined-count"], new,
+            "Combined channel count")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after channel change")
+
+
+def police_ring_size(cfg):
+    """
+    Check that a police rule keeps working after the RX ring size changes.
+    """
+    _setup_clsact(cfg)
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        rings = cfg.ethnl.rings_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("ring-get not supported by device") from ex
+    if "rx" not in rings or "rx-max" not in rings:
+        raise KsftSkipEx("Device does not report its RX ring size")
+    cur = rings["rx"]
+    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
+    if not new:
+        raise KsftSkipEx("Cannot change the RX ring size")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.rings_set, ehdr | {"rx": cur})
+    try:
+        cfg.ethnl.rings_set(ehdr | {"rx": new})
+    except NlError as ex:
+        raise KsftSkipEx(f"Cannot change the RX ring size to {new}: "
+                         f"{ex}") from ex
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    ksft_eq(cfg.ethnl.rings_get(ehdr)["rx"], new, "RX ring size")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after ring resize")
+
+
+def _link_down(cfg):
+    ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
+    ip(f"link set dev {cfg.ifname} down")
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(ip, f"link set dev {cfg.ifname} up")
+
+
+def _link_up(cfg):
+    ip(f"link set dev {cfg.ifname} up")
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    if cmd(f"ping -c 1 -w 10 {cfg.remote_addr_v['6']}", fail=False).ret:
+        raise KsftFailEx("Cannot reach the remote after the link flap")
+
+
+@ksft_disruptive
+def police_link_flap(cfg):
+    """
+    Check that a police rule survives the link going down and up.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    _link_down(cfg)
+    _link_up(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after link flap")
+
+
+@ksft_disruptive
+def police_add_while_down(cfg):
+    """
+    Check that a police rule added while the link is down takes effect once
+    the link is up.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _link_down(cfg)
+    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _link_up(cfg)
+    if not added:
+        if _filter_info(cfg, 10) is not None:
+            raise KsftFailEx("Rule rejected while the link was down left "
+                             "behind")
+        if not _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)[0]:
+            raise KsftSkipEx(f"Rule not offloaded: {err}")
+        raise KsftFailEx(f"Rule rejected while the link was down: {err}")
+    _check_in_hw(cfg, 10)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "added while down")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        cfg.ethnl = EthtoolFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -504,7 +634,11 @@ def main() -> None:
                   police_independent,
                   police_shared_action,
                   police_priority,
-                  police_delete],
+                  police_delete,
+                  police_channels,
+                  police_ring_size,
+                  police_link_flap,
+                  police_add_while_down],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

