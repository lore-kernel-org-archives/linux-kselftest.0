Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621594;
	b=O/37ZQMIGV4hAv0DcoiGLWOzbBODCgMvhfPycoQVxav1tVlYjZQFbx2n35f7GNhZHI69
	 8Bl6TK0PRUFe/mAZ/imzwr7vMucH3g+3SY3TJ1b9V0/5ho+sRIlTb18OunUVIXdiWB23H
	 Wj2tqtokLaE3oBXBOxsnf+Cz4QQ60fcTeCL/oHHz8mWPKG3evEP1T/HscRylNH6bZG6/E
	 UBWVxH8l1x4qmYxrSP9NhIdcu12EsHmrrmSPPbPnbgQ22FddawS2ch2Kg7TqnHg9r0kgI
	 vLmN0O8aJ9GMWQ6PNK7sh88bo0nW4y9mBUUUL3dC0jFfZGyxkZGt+yqcnQSX0A0pCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oxWtydDzJv3yPfbdFmqoHlz30Hs4W4bVAwJzvDJr+QY=;
	b=vTXMv+avYsxS6x6xNbinvMePE2KJu5GMicGcPzlWZDJLYSHBV7Cg0gpouvmdrkE/HvJw
	 jyfDmsxfTo0dZsuy/EberlkKaseqfMYK0iN4IZvJJlw3Y0ouy5TqUJIKg+y+SToGMglfU
	 WHcCnA0lwdHq/+AJnlHgwbkRE1VJqvQTzbm4NPJ66R0m7BbErFuEhotI6D2WzWWYSmvnd
	 Y67zXiy8LXRpQs1i4n8pXEwLhA56D/cFwKpCqs87JDvzuikxSAffhh+ZfLOvNARgKPNwU
	 /zs0j1+GAjeOzwzqM5594YueMclCKOMIOyseSwzIJgb/fDXPDSN8zo42QQflm3Cx8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thag4mMw;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E83E606A6A8
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E83E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Thag4mMw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1687564f8f.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621592; x=1797226392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oxWtydDzJv3yPfbdFmqoHlz30Hs4W4bVAwJzvDJr+QY=;
        b=Thag4mMw/qAg7LZ1VxAMMYJcbrxXbN03gafdRGBnjXoUwnUYSEqMsLYufdWFi3ujDV
         jSzIuTWbi1mFbgWkCIjTQTsQnCXYPEinOomXgkE0joDhDdkkOJU4yqC5IHwFjA0ErDTH
         DDojrtrsAFvvpL1Yl/S9dSt4SKaYB7ajgC94PeIvYMaDR2VyjAk9y8Ux6t/NKt+Fl4jw
         1dkhFdxqw+waPXdUVbJ6O3MazTqcgjsS69VKNz95qtpFJdJhuNVY6CyOILHS+l0M+m1z
         lM4QR8j47IWpnzxdjTZDtJKBEI/BftILyXdp6swfLiY97Q6UZw58vLVk0cIS2qTiJoqt
         6WnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621592; x=1797226392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oxWtydDzJv3yPfbdFmqoHlz30Hs4W4bVAwJzvDJr+QY=;
        b=PmetzmK1efe4aQ4T5zdQn1XcXoddL7pLvu/7pwpFw3BkLwRpkw0tMTOmn74Hs3V782
         2+f/GgG1fPfmIOgFr3OUcmZDsA8mZCi1uK9T+5v0REYopoaiAOkSCwLUKo6wjIht34g5
         12aQbcA/clvv9noF/aIPmWLbq6+3EOtIaLhzEmE+qW2lASgL2Jq5oOdJjAV7m9ldS+G4
         IRzpuzAr2OHK9/WsoxqDYOD70nPKKVRj/qfuUH/Wmokkx7jqMIngbXIpHLxHpn/OL5aG
         aXknmtBw+oyEP06+UDCSyU9Hunlz9JtkzyVvAVY3VsSTCewYztta9Yp3aoHoXaJEn8pc
         xcfQ==
X-Forwarded-Encrypted: i=1; AL+hErECr0YOnM0WeZ0xfcEXwrHr/pKUhsRZ80z3gX8w/WysE/RQ0IbBZQtgQguERzJoRWpTLYjqRyiCNo9N1Lgg81o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjusIt9XXHy5W/60ryYFZe/Z/xHtKErnQkMOj3z3ZSLgI03ChT
	TDzZsTjebpkii1+YQKj0xXXEhZJzkYSwwMi2pI7iMJYP/tpeWkXebZhi
X-Gm-Gg: AZFdTZd9loNFGaLNDT9FHQvUgDFewiHIcZgIRMcG6xSzAhImnyxwLv0eLH/L1undBiq
	pTXGQT+lsjrm/rfqrvkBa1RK+T0Qu3M08NJuK/JLioV+lOWV9YX9rRIlni4GNQ9sU9uS38jsyVt
	GM6m4Fxp4Xfs/KWEOPYYPWJ1eotbRxNa9V0TrvtShK/4L9ozbnLCaX3cu//2Ze76YQ7sd+xa7yR
	ju93t5VbrZTeib0NlCuxAcTJ0vppDhuN55C9aKv7h42769AwYvvdDBxW6Co1p0uMYy/unklT1tL
	C8b0NmunSJx4ZgEOPbBD57N3hTXyvJ0q0uWgygD8r0dRflzcGetZ0+X5R7O72QpJFUmZ3dbR3cN
	KAyZysrnyaNCp7bl2wS3zbgaUUmNHTXcaMDBWr7g/7sL73IcEZ2ll5IUkUIf4t+J890GyBD+SeN
	D6QyRILFmHLCcL6ZievbuaJlvgalzcEd0XuQ6I1MIi7F5LV6fGR8ZlqJPfVjWBG5daRYfguim+i
	jV2qyUDdLsX/yAk8RLpV7oJ/deB2zzqYEA+ya42SA0lVgCu2U/OIsdYSMCj7/mbYIG/NvSvbIa9
	VjzD5lhiapHx8mVNClhOEWShVo8=
X-Received: by 2002:adf:e004:0:20b0:4b6:2bad:776f with SMTP id ffacd0b85a97d-4d1eb030db8mr13269683f8f.33.1796621591956;
        Sun, 06 Dec 2026 21:33:11 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:48::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm22318881f8f.36.2026.12.06.21.33.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:11 -0800 (PST)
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
Subject: [PATCH net-next v2 04/11] selftests: drv-net: tc_flower_police: Test the policed rate and its scope
Date: Sun,  6 Dec 2026 21:32:58 -0800
Message-ID: <20261207053305.1619757-5-mohsin.bashr@gmail.com>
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
 .../drivers/net/hw/tc_flower_police.py        | 158 +++++++++++++++++-
 1 file changed, 154 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 1a283e8d0087..fa88014399dd 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -3,14 +3,25 @@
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
+from lib.py import rand_port
+
+
+RATE_MBIT = 100
+TOLERANCE = 0.10
+OFFERED_MBIT = 2 * RATE_MBIT
+MEASURE_SEC = 5
+UDP_PAYLOAD = 1200
+IP6_PKT_LEN = UDP_PAYLOAD + 8 + 40
 
 
 def _setup_clsact(cfg):
@@ -36,6 +47,27 @@ def _local_prefix(cfg):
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
@@ -79,6 +111,81 @@ def _ctrl_rule(cfg, i=0):
     return f"protocol ipv6 flower dst_ip {net[i + 1]}"
 
 
+def _payload_mbit(mbit):
+    # iperf3 rates only count the UDP payload
+    return round(mbit * UDP_PAYLOAD / IP6_PKT_LEN, 3)
+
+
+def _iperf3(cfg, dst_addr, bw_mbit):
+    runner = Iperf3Runner(cfg, port=rand_port(), server_ip=dst_addr)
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
+        cfg.require_cmd("iperf3", local=True, remote=True)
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
@@ -152,11 +259,54 @@ def police_no_leak(cfg):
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

