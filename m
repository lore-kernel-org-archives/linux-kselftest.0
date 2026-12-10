Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862952;
	b=Us9CwTmF18G4drrX+yHGc4AxKwHXx02vujw3n2NpfyeleOGy9doM7c6xU8PKPS4oVfRv
	 5FGd0NYmyP/ip/Sne0cZ5XkgUwFBvMibpf58uIZVZztKzIBdIxqmqzljmI/vGkVtwhQ2/
	 pU6iKkf+i9yPCzf1MH/3f/ImTjpOTa/2kG55cyZc+L8w0FsXJ1jzU5YZT/7CUBOtChKfs
	 +ZrAyiWs8j5ketM1KnOFKNdAnPhfaEWULF8tE6xDC2jQ3fv1TnJcFu8zVU45EAjtuJWSG
	 FfOr/1v45N625ENkmwkiv9q03S7qNLuEQLkQcUEwyu7e3quTdxjlKA+/wTSwk/Qu6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7h8Nxln7PaEFp5ulyFB4dIUw2sHkVTSmt9ARyvUcis=;
	b=2BI5RrIbrNHg4+IzMI7oXrc5iszpRf8ikyTIleZP3z/aWic5/Hlh6h6fnIyO3LWtMWOE
	 PjWkJzA6Uq6lvMaaCfMEB4PjV2WT2xyqspgov7JsrvpRL4rwesyWxwhyLmLCnc+sIBm06
	 7lkTPtm1IO6T4PEFbXfybR0bDrIpp0xZU6wnvqx4ZUxqem2sT1ERi5bpnTqEtToRku2Nb
	 8wBI19c+mo+7Oz4ZrilSqttOKnwz3RNvWw3NjZ6/ErE1Sfrja6aN31DSe7BUsWf0phKNW
	 9jEI8FrtTv2YG4kDuFaB6pLCDmIXuPVCc200/Zxxdt66eYv4ei84rLhzgITSlXnGwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LgKk8nPd;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15610606A330
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15610606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LgKk8nPd
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0481b35c9so11339365ad.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 16:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796862951; x=1797467751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7h8Nxln7PaEFp5ulyFB4dIUw2sHkVTSmt9ARyvUcis=;
        b=LgKk8nPdESMgQAzikAmWp8/vR0cqlq87jCLmPW8Q1IKQeZ+6oHCFUQTD3Qb2u2R+GF
         OV+z+Enl1PaYnHoeiH3Aj3uU24OqPja2Px6Q1+LGjkXBPuvBc3tctXazi0sma5R/65zg
         fnshGCNlSb1/QR7qQjyJj3R6dhk/6jK1VYvuUCfHCeunFGUcWybIuCrbm+p+40wNosj5
         LfWv+dUSM6n0uYJ23MwuuSP3+PSh600mZ8+mGNq7ayh2IDA+HopAFCeBWQQxX9ZQyy+s
         QO5iGYVuSFX1Y/aFDANmabm96/MKapvGKg42SiWZENY8dQM/k3lHZtttgGNqNkkZFQBY
         v9fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862951; x=1797467751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7h8Nxln7PaEFp5ulyFB4dIUw2sHkVTSmt9ARyvUcis=;
        b=UaUUIQ1D+9xGpdAZWX+CJo6HmiLqPmb0asXoorqC/Le08Cmw6YZ474blRJ5hNCuBL7
         H8U/xh+48KW3nCAtcR/cXkiQ34nPM0agOYL+xNip7L3Ix+SO8qRJ82Hn9mgSc5qOX9+q
         PLmRsEeFcU+FXfbMUvx8LVBb7lYq6BbQt030PtyFM7uKG+Y5rPdkpvGWbLB2pormSP+b
         hYK1Q1CvpIF7S/y4I4q4v/eUWVDpwWmPAML8iuGU1xvLuNAee2F62SFpKRgcgolrOyLo
         Dpf5OIiFukE/zSi47lYTKbZnkLPVRtW9rhuyxu+FsJE/n8QNnX3MKt67M+u6FvLRjgQ4
         UF/w==
X-Forwarded-Encrypted: i=1; AL+hErEPvHoomVNVmo4VOdHMps/UJiMGIdaSyJXgCz+2zOrHgBEIC8TA6Xhjt9ebZceUdoDV1BN7nXYMlNnsM2lu5tg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoPnhhMMqQywKFWBFWMaCN0hD+CzE7wAuGc2ByoD3uOgAHnpBa
	Fs7tHG1f2h8KQccvQBCue8vuOaM9r9RGpFgTDeNOAJXpF7pJlbMU3VQTGBVyYihpTww=
X-Gm-Gg: AZFdTZcomneZkeu3JIQM8vFln5cmxTtCxpRHoyOZo0FxDlQ37YwFHuCopmKwHCx2nr6
	P88xQFpSLbgygSsuwjsMbaonlMCkBmRcElcVXD42xaxdMcgTCkJOulDG3slAtK+BaZiigVMKJpY
	brNI/QWQNY6R+fnNgLmnNFCg7EUllPv53OumXJQuCsIV1n77toz3zRxtGDKyBqaFbvQtJ+LUQOw
	SQWRG9goKOtuy4bv5624VsPawx1VLTWTdtDXMxwFatIyFk6V4HvxRmx9jkL2aPnJXDYbLha3Y4r
	wZnVBGH93Wmlah9errCK6hz2qxkTS3sldiUQ99JvVF8u1sB2dNJwga8lxR5oaLPv6QYoBSH2o3C
	O44r+xf/dV0ao1QxbIayIxjrAolLpKJQxPrpGVkEHNf4T+haVWr39guPFGj/jXGst10+qHYewEq
	FN0Pcycp7DiVfiRNrAtWPPHTQzkcrXUlOUKlClmtauaBxPonWY2/7oZF8/D9mCx859Keu4D+w46
	6yIGRF83R9fxIe0U3k08S2DT++OP2s4N+zRftrQ1C4+zqMGEHQ87zPNcVbwVzR69sJzju61LmiV
	KKsraLtZMVZXKcZh1DGN5w6kQUzueCdmDRNMqR3YyrQ6
X-Received: by 2002:a17:902:f543:b0:2ed:218:6043 with SMTP id d9443c01a7336-2f42c56b0afmr39831695ad.59.1796862951310;
        Wed, 09 Dec 2026 16:35:51 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:71::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5872sm26550495ad.25.2026.12.09.16.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:35:50 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mohsin Bashir <hmohsin@meta.com>,
	linux-kselftest@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v2 2/2] selftests: drv-net: netpoll_basic: check traffic still flows after netpoll
Date: Wed,  9 Dec 2026 16:35:37 -0800
Message-ID: <20261210003539.3106602-3-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210003539.3106602-1-joe@dama.to>
References: <20261210003539.3106602-1-joe@dama.to>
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

netpoll polls NAPI with a budget of 0, and a driver can leave its IRQ
masked after such a poll (see commit 73f21c653f93 ("bnxt_en: Fix TX
timeout during netpoll.")). Nothing polls the NAPI once netpoll is idle,
so the device stops receiving and its TX queue times out.

After the netconsole messages are sent, delete the netconsole target,
wait longer than the usual TX watchdog timeout, then check that the
device still receives traffic and that no TX queue timed out.

Signed-off-by: Joe Damato <joe@dama.to>
---
 .../selftests/drivers/net/netpoll_basic.py    | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
index 331cdf46edca..f6bdb5453646 100755
--- a/tools/testing/selftests/drivers/net/netpoll_basic.py
+++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
@@ -12,11 +12,14 @@
  sending netpoll messages (via netconsole) to trigger the poll.
 
  In parallel, bpftrace is used to detect if netpoll_poll_dev() was called. If
- so, the test passes, otherwise it will be skipped. This test is very dependent on
- the driver and environment, given we are trying to trigger a tricky scenario.
+ it was not, the test reports XFAIL. If it was, the test checks that the
+ device still receives traffic and that no TX queue timed out once netpoll is
+ idle. This test is very dependent on the driver and environment, given we are
+ trying to trigger a tricky scenario.
 """
 
 import errno
+import glob
 import logging
 import os
 import random
@@ -31,6 +34,7 @@ from lib.py import (
     defer,
     ethtool,
     GenerateTraffic,
+    ip,
     ksft_exit,
     ksft_pr,
     ksft_run,
@@ -62,6 +66,10 @@ MAPS: dict[str, int] = {}
 BPF_THREAD: Optional[threading.Thread] = None
 # Time bpftrace will be running in parallel.
 BPFTRACE_TIMEOUT: int = 10
+# Longer than the 5 s TX watchdog timeout most drivers use
+TX_WATCHDOG_WAIT: int = 6
+# Minimum packets received once netpoll is idle
+MIN_RX_PKTS: int = 1000
 
 
 def ethtool_get_ringsize(interface_name: str) -> tuple[int, int]:
@@ -330,6 +338,37 @@ def do_netpoll_flush(cfg: NetDrvEpEnv, ifname: str, target_name: str) -> None:
         time.sleep(0.4)
 
 
+def tx_timeout_count(ifname: str) -> int:
+    """Sum the TX timeout counters of all TX queues"""
+    count = 0
+    for path in glob.glob(f"/sys/class/net/{ifname}/queues/tx-*/tx_timeout"):
+        with open(path, "r", encoding="utf-8") as file:
+            count += int(file.read())
+    return count
+
+
+def rx_packet_count(ifname: str) -> int:
+    """Read the RX packet counter of the interface"""
+    return ip(f"-s link show dev {ifname}", json=True)[0]["stats64"]["rx"]["packets"]
+
+
+def check_traffic_flows(cfg: NetDrvEpEnv, ifname: str, tx_timeouts: int) -> None:
+    """
+    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
+    masked after such a poll stops receiving once netpoll is idle, and its
+    TX queue times out.
+    """
+    time.sleep(TX_WATCHDOG_WAIT)
+    start = rx_packet_count(ifname)
+    time.sleep(1)
+    cfg.wait_hw_stats_settle()
+    rx_pkts = rx_packet_count(ifname) - start
+    if rx_pkts < MIN_RX_PKTS:
+        raise KsftFailEx(f"Received {rx_pkts} packets after netpoll")
+    if tx_timeout_count(ifname) != tx_timeouts:
+        raise KsftFailEx("TX timeout after netpoll")
+
+
 def configure_network(ifname: str) -> None:
     """Configure ring size and queue numbers"""
 
@@ -364,7 +403,10 @@ def test_netpoll(cfg: NetDrvEpEnv) -> None:
 
     try:
         traffic = GenerateTraffic(cfg)
+        tx_timeouts = tx_timeout_count(ifname)
         do_netpoll_flush_monitored(cfg, ifname, target_name)
+        netcons_delete_target(target_name)
+        check_traffic_flows(cfg, ifname, tx_timeouts)
     finally:
         if traffic:
             traffic.stop()
-- 
2.53.1-Meta

