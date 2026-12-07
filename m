Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621602;
	b=j/ol6KMr22TnLqBijZSFgABIrniDGZ19wdvNAvK4ROuOUlrYliEP+n4z+tDyd6IYMNo3
	 0jAb7wsXHRAMzyEweun6QnoH5ptLnZ9fB+M5rx9ym6awMUUWbH3QqDHknl3PcffwPwbMq
	 XBH6w+IjuvlNKNzohGEe4uT+bGGCmFAj5marAUCEYYIhAe9eQf0Lg3w2jqdOdgn+ed1Dn
	 G7bawBpcjjvFg0pFDXjdIy+Qi+CTS8J6X3139uPn9kXznU0ShRAXWrGPv8uFydY+1SrKx
	 LatECxehYjHSRWuQ3gzFy2jVByHHiutrQ5c3Cu5cP7pAeycHjTmeFzFgW1tdpLyFU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w8hJ/74m19emRApUaav1U8LpBEPN7U3sg2cOQ2ap0cc=;
	b=3ndVwdTCqWgo3owswQ57l9WGRa8U3DaJ5GhvRm4GgqsSNEFUwCQkRoVY6cW32TkAFCOA
	 +3FLWXD0haw/hKLlFaD4fLEy04LmdlD4wNHIEIEgDCrxiDS/dXdWQOeL+XWnUQ0zzxuhx
	 wC7yve231bY1cHup9f6oNarQW820/uGbabDWuyF4XkF6ZUulYOq5p6H1haXRPiaDMCm65
	 drijeNdg2TvXY2LUUPgs77ku4BM3jWyed4ZCT8ioVfcvcCYRMYtE4En6UoK45e7fy3/wv
	 MoQ1RXtwSVrp7bYYvlvEt03u6MRYGF3oDBjMf5yV8sDSdiSvwJ3vDOhJzxR8PFuSQQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9+F4ITc;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F1760A3810
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F1760A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9+F4ITc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so28726145e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621600; x=1797226400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8hJ/74m19emRApUaav1U8LpBEPN7U3sg2cOQ2ap0cc=;
        b=e9+F4ITceLSoawFeb9Yb+dFUPtR4xAyiJXXCKnYNxklbIeymzFjMZz3UDC3pL/7sjN
         e17kpDjK8AHCZazmIfimmGC6TtAMORtE7efnfbr9uIMz6DoPaewbkDD4dGvsyGftvCRP
         ExAOEE1tdADpG1P8WrBCkRAJKrzmM6fHQbFc3JPnAn+wxlsoPQnHyavSiIcNKBQzHFvO
         fbmeEiotx1Dj0KTtaOyB2arWS509DvkEb1OE+7GyKK2MmEadZvGw/0s6ohOpMMNNE4he
         wdrIaRs63VMCQY10l5MG72ekOzc4sbmtwJHrmR8ycYPW0JyCISFHsgIDdOxV3Yd6k2XP
         NyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621600; x=1797226400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8hJ/74m19emRApUaav1U8LpBEPN7U3sg2cOQ2ap0cc=;
        b=gxuDloQ8sMJ9NZFgnDg+r4te5xYy3HYhwjBTt+TSq68msFmYaVo2xg7idXzzHdy73l
         9W39v3nhTTMAOgAOQ/lYWtoBofQ/o55iqFIZUE7gupp8yEcqJ4EnkD4Adpf7UTifuBrg
         AyXTaff7AeDtbKpBqoCSY8/qXT8/3dFjHQTBjvNe0cldJ9QIMWcyeTTUgkMBpDurFl3+
         7Vg5crUyF5cnc1IBiee5OD0jrzufVw2y0qk15uHxkl8jMyKSKkBOOljN9dyj3y5ljZN7
         YbgGNLZQuEn2gTDIaBxf338+N+LI+eyH6x3FwMbmaECNq8tb/+SMcyKZXpXgXGsTaRPi
         PMog==
X-Forwarded-Encrypted: i=1; AL+hErGNgtDZGGcf0+xm84jBBcuQQADTExTlOuSryzndPjUWozhBvTtFYVhv+SqvJy4OvTQJidwT4h27ZEJDV23cQTk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kTgZ6/uaqfYemgL6CIjbn3GEU0QrXSA4P9IC/qqzkBkXdaToQ
	yITv8P69B/vmHRlxqi0tIQTr1+esPRKRTRWrXx8H/O1yJiyerOptZM6X
X-Gm-Gg: AZFdTZcRBj4zdhR/aBeVQ+Nzf4fyu4MlhXhE3u1VH3/kQd9L9+Rl8Y41XxY9bc1ZJ2Y
	8Owv9Z8ILRD4GSoZDDUXKkkgYr6H/mCewfBwv7xV3iGdq55PuUVVGnS8sf0xSfrxFaAazw/qGCN
	DQ4GA3qO9swq8BrotXl3igocHg2sXjmhru6tPr3p6Z5fpF/bclT2O6vhrzU1Cx2NFxwGtlDo+LA
	eBd9LIFy8p2D6ojU1cSp1gt18b9zIbHWFImIPSChVfuVQmIW4HWj65qXSkcHXN10EbDNHuzBKTR
	2BxCR6JIFNTz5JSnoXRnm3OUl4yFrgJ82Qi3MrLo4h/miY3FA7aqDezlk89RrE9PZw4t/roF9SZ
	blVNHeRc+zoMz1Ak2kWwVDukOOyKH5npRI+o3cLkHTm9KshdJ/cZRnMDxOE4qT/eGfAvFp8a70Z
	0R5ghlp7+q7ZaUSn9LyyU1Uyie9iuybx+Pe8iqTQjZ/qy24sL/2x5FNbJ2h98O7+/eGmjv9Cv5C
	nx3iblzY+FDI18xHpCkv4YotYg+bGPNiIa1XS9sb1OQjYhebhZoiXu5nBqpS3+42EWqCh2acjS8
	sUNpPoyOKUYrdPgEh2/myrP4Ad8=
X-Received: by 2002:a05:600d:864d:10b0:4bb:aa6b:b7fc with SMTP id 5b1f17b1804b1-4bbe1a06a00mr200739285e9.15.1796621599952;
        Sun, 06 Dec 2026 21:33:19 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:2e::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm21209108f8f.15.2026.12.06.21.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:19 -0800 (PST)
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
Subject: [PATCH net-next v2 10/11] selftests: drv-net: tc_flower_police: Test policing with ntuple steering
Date: Sun,  6 Dec 2026 21:33:04 -0800
Message-ID: <20261207053305.1619757-11-mohsin.bashr@gmail.com>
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

An ntuple rule and a policer can match the same flow, and a device may
implement both with a single classifier lookup. Add police_with_ntuple to
verify that, in either install order, the flow is rate limited and lands on
the ntuple queue only. A device without ntuple filters, or one that rejects
the second rule, is skipped. A rejected policer must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 118 +++++++++++++++++-
 1 file changed, 117 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index f6e966f998d4..77da58d6989c 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -11,7 +11,7 @@ from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
 from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
-from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
+from lib.py import Iperf3Runner, NetDrvEpEnv, NetdevFamily, EthtoolFamily
 from lib.py import set_ethtool_feat
 from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
 from lib.py import rand_port, rand_ports, wait_file
@@ -564,6 +564,120 @@ def police_ring_size(cfg):
     _check_rate(got, RATE_MBIT, "after ring resize")
 
 
+def _set_rss_indir(cfg, ehdr, indir):
+    try:
+        cfg.ethnl.rss_set(ehdr | {"indir": indir})
+    except NlError as ex:
+        raise KsftSkipEx("Cannot change the RSS indirection table") from ex
+    defer(cfg.ethnl.rss_set, ehdr | {"indir": None})
+
+
+def _require_ntuple(cfg):
+    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
+    if not feat["active"]:
+        if feat["fixed"]:
+            raise KsftSkipEx("Device does not support ntuple-filters")
+        defer(ethtool, f"-K {cfg.ifname} ntuple-filters off")
+        cmd(f"ethtool -K {cfg.ifname} ntuple-filters on", fail=False)
+        feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
+        if not feat["active"]:
+            raise KsftSkipEx("Cannot turn ntuple-filters on")
+
+
+def _rx_queue_pkts(cfg):
+    cfg.wait_hw_stats_settle()
+    try:
+        stats = cfg.netdevnl.qstats_get({"ifindex": cfg.ifindex,
+                                         "scope": ["queue"]}, dump=True)
+    except NlError as ex:
+        raise KsftSkipEx("Device does not report queue stats") from ex
+    pkts = {s["queue-id"]: s["rx-packets"] for s in stats
+            if s["queue-type"] == "rx" and "rx-packets" in s}
+    if not pkts:
+        raise KsftSkipEx("Device does not report RX packets per queue")
+    return pkts
+
+
+def _expected_pkts(mbit):
+    # The client sends for -t plus the -O second
+    return mbit * 1e6 * (MEASURE_SEC + 1) / 8 / IP6_PKT_LEN
+
+
+def _add_ntuple(cfg, flow):
+    res = cmd(f"ethtool -N {cfg.ifname} {flow}", fail=False)
+    if res.ret:
+        ksft_pr(res.stderr.strip())
+        raise KsftSkipEx("ntuple rule rejected")
+    defer(ethtool, f"-N {cfg.ifname} delete {int(res.stdout.split()[-1])}")
+
+
+@ksft_variants([
+    KsftNamedVariant("ntuple_first", True),
+    KsftNamedVariant("police_first", False),
+])
+def police_with_ntuple(cfg, ntuple_first):
+    """
+    Check that an ntuple rule and a police rule for the same flow both take
+    effect, whichever is installed first: the flow is policed and lands on
+    the ntuple queue only.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt < 2:
+        if channels.get("combined-max", 0) < 2:
+            raise KsftSkipEx("Need at least 2 combined channels")
+        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+        try:
+            cfg.ethnl.channels_set(ehdr | {"combined-count": 2})
+        except NlError as ex:
+            raise KsftSkipEx("Cannot set 2 combined channels") from ex
+        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+                  lambda x: x.strip() == "1", deadline=30)
+        cnt = 2
+    queue = cnt - 1
+    _set_rss_indir(cfg, ehdr, [0])
+
+    _check_baseline_rate(cfg)
+    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
+    if ntuple_first:
+        _add_ntuple(cfg, flow)
+        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        if not added:
+            _skip_rejected(cfg, err, 10, "Policer next to the ntuple rule")
+    else:
+        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        try:
+            _add_ntuple(cfg, flow)
+        except KsftSkipEx:
+            # Rejecting the ntuple rule must not break the policer
+            got = _iperf3(cfg, dst, OFFERED_MBIT)
+            if _check_rate(got, RATE_MBIT, "policer after ntuple rejection"):
+                raise
+            return
+
+    before = _rx_queue_pkts(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    after = _rx_queue_pkts(cfg)
+    _check_rate(got, RATE_MBIT, "ntuple steered flow")
+
+    delta = {q: after[q] - before.get(q, 0) for q in after}
+    ksft_ge(delta.get(queue, 0), _expected_pkts(got) * 0.9,
+            f"Policed flow not on ntuple queue {queue}: {delta}")
+    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
+    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -623,6 +737,7 @@ def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
         cfg.ethnl = EthtoolFamily()
+        cfg.netdevnl = NetdevFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -637,6 +752,7 @@ def main() -> None:
                   police_delete,
                   police_channels,
                   police_ring_size,
+                  police_with_ntuple,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

