Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621591;
	b=EtjV25twhyAXzqNgz1fBU9SPN16bhANqkXzj0SkAvm/zRnmpgmu9yVRx9H+Ji5n0O3vq
	 1uWw7DL75DWWR+0jPSCTZldxEQRt3hEW6Tiq/pKrZCdmG/S8560OmjhHy4aGoYBB75WzQ
	 KvEAScaQ0/AnvCUehl0FPaQkyX4ADtsyzK/GAjUOzrkWJPsYmxHiNnQd4qc/B7Ucm+t+u
	 5vzNFd6/Ze/SSl8kqXX7HSVC7gq2evnBMqR9TnKu3X/2rFvdBEKKygdjsaOdki4QyGTlp
	 9k8e+8hDYUNsGEYqEmAFbWCvobJjxlUOBrdH9xNTfv7cNYAARsc5dsent7BOMC6DYNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dy89z4JJ3aSIduAZHWQGrbv4J81LxFuN3K/zmVh52c8=;
	b=gVj2h4X1iUDup9HUARJoOHIjSZn9fUo9Y8MAUm87iqWrivIMIsDe8C1jkrKK/zRYmGXS
	 W0qUAncNlOwjE+n/VTZ27UqkcOc/Zz71py1KvRC7xf3oJaYdU5rfiFGMtlXT6CPMhLpwA
	 xUl+WVTPL+yp8a5p5pOE+DLJtfzfZRJVOUwmnMuEx+doe3pq+TJt2ysVwM19poKd5NM7u
	 y+fhUPQDhfCi990LLvGXye2ovNk5q9gZhtoX6WhEjcUCqiBWZzCZfIrjbmJyN7npHUI2N
	 aMWQKxeKaBkazNyrcjAfL0LU1NWYtpjtpVzfpBF/rEPAz3G/DAZJzbjZ/QIg4yI7Feg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZLNHeA0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22FD606A68B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22FD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZLNHeA0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1855252f8f.2
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621589; x=1797226389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dy89z4JJ3aSIduAZHWQGrbv4J81LxFuN3K/zmVh52c8=;
        b=sZLNHeA0kes4IIyDXRKrN3Zhpr9oao9TUYJi1K9mjjzV0UNzQBqQvA3LDgxjGZ0p9H
         YLHsMRk74VJ2w0CNMt+sH9ggSip3hTpFZrH6/VFIMB46P436TTOQ/mbE8A90E03xvjWs
         BIshVY9cMNq5lY903dKCZkKK4XhWBT0gS9sXDMKJwf1IyUwICMGQ39giFupSfOapFDdH
         LclLBXrUMbm1/GBLIh7pxzUE74rA6uhIm1HUBkhcR5Irfv/Wlv5grfkiSHWWEJds+Q/N
         q0mqkJI3i0OUIfDtaBQxtvjQhQUItNg2tT3fareLihiXxdbByUCZVbnR0b6x4kIVNlvi
         8evg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621589; x=1797226389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dy89z4JJ3aSIduAZHWQGrbv4J81LxFuN3K/zmVh52c8=;
        b=SAM9FcHogP30Xbp0GqBdTiXJ1Pj8U35q7JCOq2FqoEeV8E6wtluPO4FViHwFYS8BUO
         zvDi1A/IpUdwolkvbzcceJ124U8hq7BiQvivikI++MVdwoAj71fK9dPDRA+nf812VvkO
         AK3ITqKn3nOr3cUQG6AyCLWnXXmH6wGLCUEL9QM2vkXyIIOeH/1vUl1ebptqTBmvGOPu
         wQgY8FcOILk1IVG8S5vk+Vc4MNdAeOvv9lTNj0yv72R45TCleLXRYapu+DA9Sx1o2H/u
         o9zAAa11ml32StW3UAo5cOb2Xr5zExh4U5Dk8KEaJReiHtIg3HHEfEy7k2eWW4YYVO46
         MfXw==
X-Forwarded-Encrypted: i=1; AL+hErFlXVAuy4WXAUzBA9HlG05XeUpHo1+lwWB/9TM4bFaWTeQr7klKncsPwEoC9yXRB98n86OkTR7GRfF4apAK0+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UtRG1fNXnh0doqRDwRLnPvHt9LzpJO5WpXCx1LykoOwzHEQp5
	rJhc/WfB0VNnwhJdgJRuSkBM2wibjPh3Hlzt6/nI92KwfgSX3VznpMUu
X-Gm-Gg: AZFdTZcjRx1eIrvVJ38C4NL5JbzmUo5LF7B3KHdERac+y6KWFCllsKF22oHgLgumC7P
	wbAYj7OqsIfSyXLaSwvmb+r36VslFNmPVJfphYbGB0+yMMjEufOWOCurkvxQc6A3JpXjuOZnaq/
	1r1qMpRrmgO7OXXwjMdDB9kc06N+l9cYRSMw0JFXP/4fJ+pNLOf1+s8IcQCwAICQhyPH+05GA3h
	6y9X/mH+y+fqh3iYyCST1YdR98acapUwHX/IZEvSIo5xtuQ3wLP5+aH/2c5sHjf2Rw1nDFi1nyx
	P0gxM4A2NRSoUd9w7nhV5qhK/QKhcZIBEZbA4J0S0yYe7uVt6s9EyVCS1HyS7wx+por3O45vid1
	ki3QNFnn2DJFP/17Ya+KPtBR72V6VpGw6IHcw7J/N4E+DfLXa28i0L9/BzLAxw6gaoPGczTWaiN
	40z1r5GUGLGMneOSc8o+LfhFklHdzQrdm7AElJ+qBUpt+iv20Sgmcb7jKjt0jcs6DHjEGxiefxh
	r4VyVcj89PHl77OnCDSAKeaP/U9vzfRrEZmAlmgrtw7PblIi+IlxICbbklZkh3+dXwIM9vgj2uc
	excIEPsC6nQPIxtWap2VT0bS9Nc=
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr193183675e9.21.1796621589213;
        Sun, 06 Dec 2026 21:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm385876185e9.6.2026.12.06.21.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:08 -0800 (PST)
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
Subject: [PATCH net-next v2 02/11] selftests: drv-net: Add tc-flower police offload test
Date: Sun,  6 Dec 2026 21:32:56 -0800
Message-ID: <20261207053305.1619757-3-mohsin.bashr@gmail.com>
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

Add tc_flower_police.py to test tc flower police offload, starting with the
offload flags. A skip_sw rule must be reported as in_hw and a skip_hw rule
must not.

The rules match on the destination IPv6 address, so the test needs
LOCAL_PREFIX_V6. Tests skip if the device does not offload the rule and
report XFAIL if hw-tc-offload cannot be turned on.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 103 ++++++++++++++++++
 4 files changed, 108 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py

diff --git a/tools/testing/selftests/drivers/net/hw/Makefile b/tools/testing/selftests/drivers/net/hw/Makefile
index 429cb545a4f0..809d84358d95 100644
--- a/tools/testing/selftests/drivers/net/hw/Makefile
+++ b/tools/testing/selftests/drivers/net/hw/Makefile
@@ -47,6 +47,7 @@ TEST_PROGS = \
 	rss_drv.py \
 	rss_flow_label.py \
 	rss_input_xfrm.py \
+	tc_flower_police.py \
 	tls_hw_offload.py \
 	toeplitz.py \
 	tso.py \
diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
index 081155bf7847..f16d22215f09 100644
--- a/tools/testing/selftests/drivers/net/hw/config
+++ b/tools/testing/selftests/drivers/net/hw/config
@@ -13,8 +13,10 @@ CONFIG_IPV6=y
 CONFIG_IPV6_GRE=y
 CONFIG_IPV6_SIT=y
 CONFIG_IPV6_TUNNEL=y
+CONFIG_NET_ACT_POLICE=y
 CONFIG_NET_CLS_ACT=y
 CONFIG_NET_CLS_BPF=y
+CONFIG_NET_CLS_FLOWER=y
 CONFIG_NET_DEVMEM=y
 CONFIG_NET_IPGRE=y
 CONFIG_NET_IPGRE_DEMUX=y
diff --git a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
index 4077f5f1a1be..96f2f5659c23 100644
--- a/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
+++ b/tools/testing/selftests/drivers/net/hw/lib/py/__init__.py
@@ -23,7 +23,7 @@ try:
         NlError, RtnlFamily, DevlinkFamily, PSPFamily, Netlink
     from net.lib.py import CmdExitFailure
     from net.lib.py import bkg, cmd, bpftool, bpftrace, defer, ethtool, \
-        fd_read_timeout, ip, rand_port, rand_ports, wait_port_listen, \
+        fd_read_timeout, ip, rand_port, rand_ports, tc, wait_port_listen, \
         wait_file, ctl_file_write, tool
     from net.lib.py import bpf_map_set, bpf_map_dump, bpf_prog_map_ids
     from net.lib.py import KsftSkipEx, KsftFailEx, KsftXfailEx
@@ -40,7 +40,7 @@ try:
                "NlError", "RtnlFamily", "DevlinkFamily", "PSPFamily", "Netlink",
                "CmdExitFailure",
                "bkg", "cmd", "bpftool", "bpftrace", "defer", "ethtool",
-               "fd_read_timeout", "ip", "rand_port", "rand_ports",
+               "fd_read_timeout", "ip", "rand_port", "rand_ports", "tc",
                "wait_port_listen", "wait_file", "ctl_file_write", "tool",
                "bpf_map_set", "bpf_map_dump", "bpf_prog_map_ids",
                "KsftSkipEx", "KsftFailEx", "KsftXfailEx",
diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
new file mode 100755
index 000000000000..a87db0324b71
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -0,0 +1,103 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+"""Test HW offload of tc-flower rules with a police action on ingress."""
+
+import ipaddress
+from lib.py import ksft_run, ksft_exit
+from lib.py import ksft_eq
+from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
+from lib.py import NetDrvEpEnv
+from lib.py import set_ethtool_feat
+from lib.py import cmd, defer, ethtool, tc
+
+
+def _setup_clsact(cfg):
+    feats = ethtool(f"-k {cfg.ifname}", json=True)[0]
+    try:
+        set_ethtool_feat(cfg.ifname, feats, {"hw-tc-offload": True})
+    except CmdExitFailure as ex:
+        raise KsftXfailEx("Cannot turn hw-tc-offload on") from ex
+    res = cmd(f"tc qdisc add dev {cfg.ifname} clsact", fail=False)
+    if res.ret:
+        raise KsftSkipEx(f"Cannot add clsact qdisc: {res.stderr.strip()}")
+    defer(tc, f"qdisc del dev {cfg.ifname} clsact")
+
+
+def _local_prefix(cfg):
+    cfg.require_ipver("6")
+    prefix = cfg.env.get("LOCAL_PREFIX_V6")
+    if not prefix:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 required")
+    net = ipaddress.IPv6Network(prefix, strict=False)
+    if ipaddress.ip_address(cfg.addr_v["6"]) in net:
+        raise KsftSkipEx("LOCAL_V6 must not fall within LOCAL_PREFIX_V6")
+    return net
+
+
+def _police(rate_mbit):
+    return (f"action police rate {rate_mbit}mbit burst 1m "
+            "conform-exceed drop/ok")
+
+
+def _try_filter(cfg, rule, action, pref):
+    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref {pref} handle 1 "
+              f"{rule} skip_sw {action}", fail=False)
+    if res.ret == 0:
+        defer(cmd, f"tc filter del dev {cfg.ifname} ingress pref {pref}",
+              fail=False)
+    return res.ret == 0, res.stderr.strip()
+
+
+def _add_filter(cfg, rule, action, pref):
+    added, err = _try_filter(cfg, rule, action, pref)
+    if not added:
+        raise KsftSkipEx(f"Rule not offloaded: {err}")
+
+
+def _filter_info(cfg, pref):
+    data = tc(f"filter show dev {cfg.ifname} ingress pref {pref}", json=True)
+    for entry in data:
+        if "options" in entry:
+            return entry["options"]
+    return None
+
+
+def _check_in_hw(cfg, pref, expect=True):
+    info = _filter_info(cfg, pref)
+    if info is None:
+        raise KsftFailEx(f"No filter at pref {pref}")
+    ksft_eq(bool(info.get("in_hw")), expect, f"in_hw for pref {pref}: {info}")
+
+
+def _ctrl_rule(cfg, i=0):
+    # The rule sees no traffic, so its address is not added
+    net = _local_prefix(cfg)
+    if i + 1 >= net.num_addresses:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 too small for the control rules")
+    return f"protocol ipv6 flower dst_ip {net[i + 1]}"
+
+
+def offload_flags(cfg):
+    """
+    Check that a skip_sw police rule is offloaded and reported in_hw, and
+    that a skip_hw rule is not.
+    """
+    _setup_clsact(cfg)
+    _add_filter(cfg, _ctrl_rule(cfg, 0), _police(100), pref=10)
+    _check_in_hw(cfg, 10)
+    # A software-only rule only needs flower and act_police
+    tc(f"filter add dev {cfg.ifname} ingress pref 11 {_ctrl_rule(cfg, 1)} "
+       f"skip_hw {_police(100)}")
+    _check_in_hw(cfg, 11, expect=False)
+
+
+def main() -> None:
+    """Ksft boilerplate main."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([offload_flags],
+                 args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

