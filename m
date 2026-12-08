Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758131;
	b=nMmIgrsNHFOov+B+BwdYjXRg3Ruual4bCLqy1Qah4o55u4RLtRsbP12bq/P9L97xEJGJ
	 Mulo+1Sks1TmhbURGef1NArbE3a0iM8WwuVLwrxfT3dxbH3NKF/JUnsZc6hqOUR3Z2y9G
	 OnHqcEZ276qYV4c9jk6b4HDh/DorF6SFFqQ3VyVg0cEkC952ixQMSU28LPXOw2feOwXy2
	 bMjwt1iwr5h4Q6JHfZedz+j0ja1YsYURJaDE7GsJqqfG5dNFU8MYAZTGF2j2zpME7cTqE
	 7rEgvifHDFtktuux6v231kKBPe/EvHjcqhOWEgzySd+uHfVOMqkaLxQfSJac45/io1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GTQlPgYfxiYHzVIY+uOUBHDslUFvJ8VNFuwW8Y/8Ou8=;
	b=e/GmvJFrUPT9UBITgzQ0ZYRBC0hf7z8iDDesJQxfBizBdRIEWM127qjXIJO52VK6LkEC
	 F6ndPobclYHBEOwvI2j9B9YoqKcxWU0LW+4fGDEoGbhGSWX8KoOYJS/Z887LJEdBP4j4T
	 zmw0auw4UcGgRKa4h8yQt3ZCeYjFQpTQ1qLSz/SMmCeAYHZF/ihKRt7q8es1GM/7AMpg8
	 DuxW/xzXWZIh06PucOh/flD0uvGffVkOy+qYUJ513654i+EtuzY/1cdrj1EfvJWrZmAxL
	 hIkJtTu8v5y3JPG0KT0mRNfY+oWc4GT+KRxbPgT2GuJvI8rF63qpQovLKlXJ8Xtgr/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kWsufrX/";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AEE606A333
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 19:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AEE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kWsufrX/
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2f59de176so165464b3a.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 11:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796758130; x=1797362930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GTQlPgYfxiYHzVIY+uOUBHDslUFvJ8VNFuwW8Y/8Ou8=;
        b=kWsufrX/q/FJjl6Yj5kekBZrh3AzubhmUw0zn6c31QsZBa63x9dC2CiiaNz9+0vPSf
         aWvheHlAjV37kyjpKXdXFZgaLTU3burL5jrjFmRInmpxzykgbqxnM6ngjM6zr1bZ1XZa
         RG+3ORhm2F68oeneNT+xSLE96zPYonf3ftDqVrWUcqto84DKT00am+B5UzF3XASHk1ur
         G3Bb0lwvIOg3//b2lLEYSuuakjbDgbhDoQ+sk0rYRbwkXyWgrU0w+b3rMPIGzpRkIdVR
         4xCL4jlKyN2hYDn43V4sBNOSplBCO9nsfHCMHuKSAj3RLT7lN92FAMuem+kIw5VKhCl1
         brSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758130; x=1797362930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTQlPgYfxiYHzVIY+uOUBHDslUFvJ8VNFuwW8Y/8Ou8=;
        b=v8RKNF0rapabgcpfxt+U6HNMUx9+YyDaeZ+dv+/QvIb7Yi1qnyFVdgz9/QgCdt8H57
         dZK1RGpuuD7oFBJyW1rZDsGm6JfWuwDS34lKXvZdTJgXW0x37aZUtng1Bgn2pb738K9d
         xNreMXO7lUz3ga5zo00Crcge7FZpsRJVP4CHMQqiOYGAImD8mJuckQ2o488HYFBlrMBN
         5EmInpWm0IRMa2GRsSz9UbVVrToJxHWVPhveL0Fc952Lx7O6PWIHZpn6CB4ND+8MG64f
         n6sSzfQfaeUINfcwXBVdU4Qzw8CdbsR69j0lZPUvFkqCfK5eN4kTLlOqCrNZCRd+HIpu
         D7/w==
X-Forwarded-Encrypted: i=1; AL+hErE0ZVzPrwc8QP9echhL6CC6aibdw3PpQahcNfapO5Gmgeix8Pm4U9Waf+PUN+mXftncbEe9u2fBltOBD0tfe0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3JfiOgPZt4x4iuJCEL4m/Kg6v4b4XW5PkJl4SQRsvVcimKVJM
	kkrQcnQ8f583vGxlqK0xr1g8DE9kNfqhSDXx2QGfAosGMEf/M1tDU/pK595KcW3xgGY=
X-Gm-Gg: AZFdTZfYT/cn4Wz6KHaQoCPCDNcNv/n92hm2mlcB5xKDpxNNcbifoZ9vDRbmmcC5SKL
	wiqoP0RP2ocdpWw4yUqGqzs0t3biGAxxZKDlxHk+xVnuwSZqyCQxJiZUKlvtRWN6DDwpitxfpbU
	BuD1iKyGDmY0/cdxQFEAIz8RHX3TO86yA1XQekLA0icB8gqASMZqUbaroy9NOOnqxNjQfpTYziu
	Ip/tBu/Ve/fXIYibx/7YkPalp1T/Q66pATnxwsiLrXstRL7poP1+bZkLvbspaPgr3MWV3t7I86H
	SqbhxG+AcYNJjAA66wich0/EttssCX4Ti16JYjqWPz1txQLFRM8JBT73ecYcBZ9qHd2GWMu2nrk
	aY4l7bOJ8N9Lf8WgLjuzGA4mxD+SYvKOLJD1gmsyROqDNyR4PPw6CM+r1zbCEDWnvtnrgonRak1
	EzfZ0k5EL2EJLaeBOHSYXDz9OryloCuFq0Y9W7XARXqucEAudqlYdaluzhW0HHrot910jQ4Xfcr
	sLr1XYGwrBAJXHYY+r6YEHOXkXT/flwqSNmauIKv4VG6ETtWIeRI1lHKGdzyIpsTY24J08ADoiB
	4OmXfE8TcGDkUV9Cs+OhuWu5H17HsMlxE31Sqj0ILw==
X-Received: by 2002:a17:90b:3a48:b0:3b3:c930:35c7 with SMTP id 98e67ed59e1d1-3b86f38ca9emr592185a91.27.1796758130235;
        Tue, 08 Dec 2026 11:28:50 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:7::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8717883bdsm155567a91.1.2026.12.08.11.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:28:48 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Joe Damato <joe@dama.to>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 2/2] selftests: drv-net: netpoll_basic: check traffic still flows after netpoll
Date: Tue,  8 Dec 2026 11:28:38 -0800
Message-ID: <20261208192840.2808568-3-joe@dama.to>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208192840.2808568-1-joe@dama.to>
References: <20261208192840.2808568-1-joe@dama.to>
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
 .../selftests/drivers/net/netpoll_basic.py    | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/netpoll_basic.py b/tools/testing/selftests/drivers/net/netpoll_basic.py
index 331cdf46edca..cebd5fba10d3 100755
--- a/tools/testing/selftests/drivers/net/netpoll_basic.py
+++ b/tools/testing/selftests/drivers/net/netpoll_basic.py
@@ -17,6 +17,7 @@
 """
 
 import errno
+import glob
 import logging
 import os
 import random
@@ -31,6 +32,7 @@ from lib.py import (
     defer,
     ethtool,
     GenerateTraffic,
+    ip,
     ksft_exit,
     ksft_pr,
     ksft_run,
@@ -62,6 +64,10 @@ MAPS: dict[str, int] = {}
 BPF_THREAD: Optional[threading.Thread] = None
 # Time bpftrace will be running in parallel.
 BPFTRACE_TIMEOUT: int = 10
+# Longer than the 5 s TX watchdog timeout most drivers use
+TX_WATCHDOG_WAIT: int = 6
+# Minimum packets received in 1 s once netpoll is idle
+MIN_RX_PKTS: int = 1000
 
 
 def ethtool_get_ringsize(interface_name: str) -> tuple[int, int]:
@@ -330,6 +336,36 @@ def do_netpoll_flush(cfg: NetDrvEpEnv, ifname: str, target_name: str) -> None:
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
+def check_traffic_flows(ifname: str, tx_timeouts: int) -> None:
+    """
+    netpoll polls NAPI with a budget of 0. A driver that leaves its IRQ
+    masked after such a poll stops receiving once netpoll is idle, and its
+    TX queue times out.
+    """
+    time.sleep(TX_WATCHDOG_WAIT)
+    start = rx_packet_count(ifname)
+    time.sleep(1)
+    rx_pkts = rx_packet_count(ifname) - start
+    if rx_pkts < MIN_RX_PKTS:
+        raise KsftFailEx(f"Received {rx_pkts} packets in 1 s after netpoll")
+    if tx_timeout_count(ifname) != tx_timeouts:
+        raise KsftFailEx("TX timeout after netpoll")
+
+
 def configure_network(ifname: str) -> None:
     """Configure ring size and queue numbers"""
 
@@ -364,7 +400,10 @@ def test_netpoll(cfg: NetDrvEpEnv) -> None:
 
     try:
         traffic = GenerateTraffic(cfg)
+        tx_timeouts = tx_timeout_count(ifname)
         do_netpoll_flush_monitored(cfg, ifname, target_name)
+        netcons_delete_target(target_name)
+        check_traffic_flows(ifname, tx_timeouts)
     finally:
         if traffic:
             traffic.stop()
-- 
2.53.1-Meta

