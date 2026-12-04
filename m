Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342748;
	b=mE9MnI1JjYdzt+AnC+KBzXt+hyjV7BkAkRtzrdp6RkwkP+rnr3zHoJl25Y0c0JOKudXD
	 nxPDrEhjFhqZMbsGuizDW/tL0aViG/drmUVNVEX937oTqHpxJosY0srHH8M4GyYjCghiw
	 Tln/KQZpmWtzIcQiuL01eoRpTXshSiqSrF9iGjKKMv+sLnuh7G4s2PODC64iOqyEjwesH
	 6xzW/NEOxMM3x0get5vcloWD+n4GNDBoWkATPptdfKEtoHEVMtCc1fWcTId9VPoHZWTxE
	 f+fFIM6mHCiKlGxoqBSd30tks5BLc8DukptIlBZ6r1yq1eAM5ImbhtMowOnRjS3AhbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KEXIaBMHWc6hlklcPpjKX4gEgstWoJl/At0Gw3/9xFo=;
	b=qeukq9waRewNk7NJNYLDjMCLc5IJ5WG16zawUNGOmHhJdutQMlwgdOaeIakylTF9qVLu
	 aVYAJNviGF4Ys9f8G7VRcFn2sejQJ6p0E4MuciUp1MZnxs5N/Ow6/zHzC76VuPbzDU5pE
	 lrRXNndY1UE8JW+vjCapFLNqhKBSgcRLXV1YDgGPlpXHSsGRDY5Ewn1dr6rMp11o8TXUA
	 1t5irY9YWY4/CsoxIFA81yS2ONMno4l77N+t99wUii5gIk0tHRhM8WVAStrHlEpyzuTEM
	 XNcIP1dqzjFSVLGHVtKgHFBivVfq5Ciw8XkEP0iuwIuQ84O9e37Ld1NDlrlktBjFYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la5LAWy6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E54606A33B
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 00:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E54606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la5LAWy6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so2304595e9.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 16:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342746; x=1796947546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEXIaBMHWc6hlklcPpjKX4gEgstWoJl/At0Gw3/9xFo=;
        b=la5LAWy6bXI0z49PKF6ByNO7gx5Rm/VnpITIIT+Oy6BGcYBFEOh05fgvwXc2FgR51H
         Jg9cAwQtyba1M5m7DW5tKwPdG8dr6cIIuGISv+Ew4zSahGyO8tzWpk3KaDCjf7YrTeI9
         tadqF09RgpFOQEnwnT9zs23Bld1asmmCiHhBYRF8b4awVREdRugzH3Et/QbuwsSGm+cc
         hxiZJEMUaIczuRZSdeB40BM0l6vyCvWW6ZNtsmW6LY3qumzOctjV09mJh45zKq5ouUw2
         gJE8I3zZFfYBTTB8xaWXikZekmgXFJ5coJ71wEmZV6iVjDljGLmKKxwiB5dFsAULwDRP
         sKuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342746; x=1796947546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEXIaBMHWc6hlklcPpjKX4gEgstWoJl/At0Gw3/9xFo=;
        b=hpitLQExruRhzuVMQfBgjwH3Z46tsCTI1daW1Nb2feNOhIFF/4tGevFSL7GZFFRpie
         1hDhoBekbfNX82+Ph1luRmd1lCxP7db4l+7BuTb6nhZTrkqU+V+CxySlW8T7my6imJws
         CfOkqTtVv5arLo7HCrkfDd1vp2MoLqzTUl4mJmXr12HUo7fRa6/kT+30xXFpyXH9RDUe
         ICMDOT9adYDUqg3PFWY/Cak3gVmLRRSiYcp4n4EnGPZ6vImtEtnXaSq+3ow7u1nqlWvF
         Qfngv5r4kpToEdY5oUgrzFYKuWxL+c2TxhzboKV+cEk8AJSUM5yp7DM9dXdrLgF4ogyA
         B7Kg==
X-Forwarded-Encrypted: i=1; AL+hErGJT6blcrhetAL4HeGDR4jQJEX+YdUj1TLTOH89V4xP8GEcboWF8uDqUkOpx6SLHBCVSVPx+acPsFpv40AwlAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z93l2yqgG+hlvGb1tYr1D/HYLK0RKgSKysWSUh/unDX1+Q5OeQR
	6dE//Tf+gA9saWGqlXdXPxZ4FWOQ0wTgKNwc5vBC7tywYAk+UF9s9V4P
X-Gm-Gg: AZFdTZfCB8pu8B9qJ4rpb5i01pUxfsNO+QrroHW7azvEekmokZ5HF0nlMmk1kXMiyIP
	syIF/5H90pc90LGdirhqHWjy+Hm6LAfzb21CCQ4CUwfbGO9peAJMk2qQoWf8KEC16TEwwC98p2U
	lVMyO5fYWExCsXRc1UudFhlF/B0gwTJZ4RJZRlT59wLST77SfDjO+dl9U1O6htgCYMioAbgXmNJ
	KLsZaqKti3U29xlaghpZEhivyregJ6I+LFSNI5yDYg1j04asezEvGTOrZgQLrIDGvatAlmlXeyb
	BHoLdbYAu6WY6PyOKlUNSDIO3842bG0lLcK/qBacz5cKp2l0xaWyHVJcWLe2JjTiwemDwzWeP2D
	Le6u7+VP2/ChkpA66cyCwszlwENbnqCMlOHBHyV2oE82DJQzyGvyfO2RJxWKZGex3HOIPmiUzsQ
	lxJ8SwoZuFYS/QdGoAaN5Hmi6OpRscgTWsS7zqTtIMl+mg47rzQdKQ/LqVXRqY9vOTFgqfExeXK
	H494gUhzC/g2J+MjMcEOCTs8FrHYNJ3H4tbA6614ila+4aXtnMo876erX/xUpFomM/ddlBNvz/d
	XdLEvnfQ3CHUJwB+sbrbMFOkEuU=
X-Received: by 2002:a05:600c:4f84:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bbeb8f719amr4329085e9.30.1796342746233;
        Thu, 03 Dec 2026 16:05:46 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:4a::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6ea33bsm4057015e9.4.2026.12.03.16.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:45 -0800 (PST)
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
Subject: [PATCH net-next 09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
Date: Thu,  3 Dec 2026 16:05:19 -0800
Message-ID: <20261204000521.3396802-10-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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

Changing the channels or RX rings, or taking the link down and up, can
be disruptive to the device. Verify that a policing rule keeps limiting
traffic across each of these, and that a rule added while the link is
down takes effect once it is up.

The ring test doubles the RX ring size, or halves it if doubling would
exceed the maximum. A device that refuses the change is skipped. Rejecting a
rule only while the link is down is a failure.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 146 +++++++++++++++++-
 1 file changed, 140 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 73162c31bd59..368882984411 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -10,12 +10,12 @@ import tempfile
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
@@ -495,9 +495,139 @@ def police_delete(cfg):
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
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
+        cfg.ethnl = EthtoolFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -509,7 +639,11 @@ def main() -> None:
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

