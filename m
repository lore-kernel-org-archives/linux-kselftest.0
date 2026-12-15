Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378102;
	b=zE0+OV8dh1lewO7/Nw/0VPbDo0Ei68RavbYB8cSFX/1At8b62WOqt8+d/LcycAfqTzj9
	 lJVQaKM4kpgpGntasTiyVsn3zvxmWtbWr9G5inQhYlx6KF7Daf8DDwQmwcnaTwxX+dUGU
	 ekUy1lEAoWZEmt+v9XQGlq/5+hHofWtun3gLtVPNdp7LMMqaAjZDC0xwm7n4hm3Scd5+e
	 Ky63bWJ+jDp6MJiZeVwuiok1EorCoSpu5OFbgwAEOmF5FNo7glNntulMfezunZ/T7ozaB
	 ejeisRJCNZLwQhA5F3ymDPIQXkMtEesWTeyFMR5c+sraDNA01GDCbwwpJETK59MNfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
	b=VNaGZUykDf9ekDvFGp1PO+EceumQbUz2mCB+RejbxPHOo7vrGvime5XiW4+OJVZIOARv
	 8TZO0zfdDIwghP60A6Kg+Tanlm6ILlC4mUgtSYDMOrp74X4JhlOZNlOEhpiG/nOrhd1ca
	 PgkMdlNbeX2hKXeVlHQQ/Yjsc/hI7ASElA1mTjKnox5lj7/2+SLqGr329iPOjBh8zWicA
	 laleS22txcBy8cvFliKeny1OnkdZ5rV1WqMHrLX198PjkzsSvcVxYpRSCiQH65jrKj/Zm
	 ZncL1COwRoTnizib2QvOZluqQOLXR2FXe8B16aoY1oeKEuv9Qn5gwobNg/ofPuCYDOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EePd3H+5;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9382E606A326
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9382E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EePd3H+5
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5602618c178so13662831cf.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 15:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378100; x=1797982900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=EePd3H+5iCF3HLJnxbnFA0xd7RjfiwBRT01HdBKaNFw7jdNEmk6Y4+7Xwm+WDTGMxF
         7xepYgPZLbenl6ce2zd8j5G2XtkZg5c3IIA+uevn6ONwO2nteHA9Kcfv/UHFVmkzonHa
         NmXIvhhg+QQfJLYEf9sJ4l5I5UJpunB9jjhtKfKsUrOWSGLbdEAf8j675X5AyAWYHdu4
         Niqw8ohaIBC9yL+nIjQ9Jpeihf+v+MMIg0VdeX54Zbhy36GKLBVkkTfcFXsoPGAqMOG9
         zA0AS0qCug3AnGTYpJ4GRpxZuGFz0vrYU0RzdBd4kDXyESjjRbhpowWd0SVl5a4/Af7x
         0dSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378100; x=1797982900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=GlObCQ2qQT5CMTY233sEKhEnbYNSKRNvpmPeSbmBIoZdqAbT0tDscJEINTXImLEM/d
         xlYhjeEE4STeq5DifufU0gpcMETNYOKiXzmSxmfZwEx9YbSYyh8chMiI2KMFtF3/qf85
         K2/yjKqeh67pa+Z2yqsfxaMnC8Kco4XIDfe+GpteQvUllZ+W5agb6SeM1/2ma+yFNCDj
         UBVNZ8iSsAIsVpByLGseAwqDnxG6NOaVpA0pdFQWG9wcciAKOwIHhAv5aDArKykVkUYx
         RmFri2bO4ybzjwT2LyNCC6nI78MX/k4tBcGft+9cPFwFPoVpbTE3V+Y4b65ZCs+fm1hm
         CKDQ==
X-Forwarded-Encrypted: i=1; AL+hErG3g5w+4HyJbdGPtsWYaHK2yp6EYC/XKMr1yRO2cd6wFT9mN1akyTecgA6MIrNfULIAp3qROO3beDaKCaDvs14=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLNuG3SRFIhYUqwaRfTpzY/Rl1c24tXgZvCxD14J/MhWY0gjKP
	VIrcGZgL8kwcTxOm9ScPjIf58aK0W9uCznIjBWZEn9pVR3zrNPwxSzni
X-Gm-Gg: AZFdTZeHFWUkpZRLCik7BnYUR/tzDGo7CuPtQ+iNEfMGdkeV18sbyMNv7xBPxfGs7jU
	lyx0oSCQSAJw7Cir22bTPNtzFhXHerch3/aJ2BRF9UfiLOG76A7Fy9xjr/LNIaGdNgaGwEUt7rg
	f6BLvoSeAZZhE5InIEDEdYbRqNp7zhQb1FQKx2Q5YcPTyEuUfANvKcB/L01I08k7lTVT4unFD8M
	s+WAzHpi+7Augn+dZz2tpXRUmC4qMjM92cm0vF4aI1lEyXG9GKN+/0fc16iQWEyVoJhqAaZUY4f
	AO8H8n+CtkwEZ5qrbTwXo73hYtN1s1rN+umRnvHeiN2rZFzzP3oJT5W6uGm5EbnSNG4Y7lQGINU
	HlYa7ll1qZC4V7+2LVHMJHFpxqyJQ2Qbqa4gPMzwCdOhJ0PqBl9iktV25gcbHLkqc1GRM4EN0n7
	gugfPG5pQTcmLukZ7z26j7dR/Q8B2YUXnXEG4PAa1N+BvR/nIOkzeXLU7W1EzEks94tto+MTpyA
	HY6k48oRr0mXs3Bx+1LdAR4a2qnsqR5y7SgVyMTT24BiSHOPj/yxlyNNCjO03aIwEKIO2IJRqt5
	A85mGNxnZPR3XVEnUq3fPwxF+tI=
X-Received: by 2002:a05:622a:8595:b0:560:22c8:a175 with SMTP id d75a77b69052e-5603da88c84mr17508551cf.9.1797378100496;
        Tue, 15 Dec 2026 15:41:40 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1f::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm6455431cf.1.2026.12.15.15.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:40 -0800 (PST)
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
Subject: [PATCH net-next v3 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Tue, 15 Dec 2026 15:41:26 -0800
Message-ID: <20261215234136.574254-2-mohsin.bashr@gmail.com>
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

Iperf3Runner only runs TCP and reports results on the client. Tests that
rate limit traffic on the receive side need to send UDP at a given rate and
read the per-interval results on the server. Add a json option to
start_server() and udp_mbit, length and omit options to start_client().

The defaults keep the current command lines, so existing users are not
affected. start_server() now also stops the server if it does not start
listening in time.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../selftests/drivers/net/lib/py/load.py      | 49 ++++++++++++++-----
 1 file changed, 36 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/lib/py/load.py b/tools/testing/selftests/drivers/net/lib/py/load.py
index f337b576c4b4..97d91f55e11f 100644
--- a/tools/testing/selftests/drivers/net/lib/py/load.py
+++ b/tools/testing/selftests/drivers/net/lib/py/load.py
@@ -2,7 +2,7 @@
 
 import re
 import time
-import json
+import json as _json
 from dataclasses import dataclass
 
 from lib.py import ksft_pr, cmd, ip, rand_port, wait_port_listen
@@ -26,39 +26,62 @@ class Iperf3Runner:
         self.server_ip = server_ip
         self.client_ip = client_ip
 
-    def _build_server(self):
+    def _build_server(self, json):
         cmdline = f"iperf3 -s -1 -p {self.port}"
         if self.server_ip:
             cmdline += f" -B {self.server_ip}"
+        if json:
+            cmdline += " -J"
         return cmdline
 
-    def _build_client(self, streams, duration, reverse):
+    def _build_client(self, streams, duration, reverse, udp_mbit, length,
+                      omit):
         host = self.env.addr if self.server_ip is None else self.server_ip
         cmdline = f"iperf3 -c {host} -p {self.port} -P {streams} -t {duration} -J"
         if self.client_ip:
             cmdline += f" -B {self.client_ip}"
         if reverse:
             cmdline += " --reverse"
+        if udp_mbit is not None:
+            cmdline += f" -u -b {udp_mbit}M"
+        if length is not None:
+            cmdline += f" -l {length}"
+        if omit:
+            cmdline += f" -O {omit}"
         return cmdline
 
-    def start_server(self):
+    def start_server(self, json=None):
         """
-        Starts an iperf3 server with optional bind IP.
+        Starts an iperf3 server with optional bind IP. With @json the
+        server prints its results as JSON when the client is done,
+        including the bytes it received in each interval, or sent if the
+        client runs with @reverse.
         """
-        cmdline = self._build_server()
+        cmdline = self._build_server(json)
         proc = cmd(cmdline, background=True)
-        wait_port_listen(self.port)
+        try:
+            wait_port_listen(self.port)
+        except Exception:
+            # Do not leave a server behind that waits for a client
+            proc.process(terminate=True, fail=False)
+            raise
         time.sleep(0.1)
         return proc
 
-    def start_client(self, background=False, streams=1, duration=10, reverse=False):
+    def start_client(self, background=False, streams=1, duration=10, reverse=False,
+                     udp_mbit=None, length=None, omit=0):
         """
-        Starts the iperf3 client with the configured options.
+        Starts the iperf3 client with the configured options. TCP is used
+        unless @udp_mbit gives the UDP rate to send at, in Mbit/s. The
+        rate applies to each of the @streams. @length is the read/write
+        buffer size (the UDP payload size) and @omit the number of seconds
+        to run before measuring.
         """
-        cmdline = self._build_client(streams, duration, reverse)
+        cmdline = self._build_client(streams, duration, reverse, udp_mbit,
+                                     length, omit)
         kwargs = {"background": background, "host": self.env.remote}
         if not background:
-            kwargs["timeout"] = duration + 5
+            kwargs["timeout"] = duration + omit + 5
         return cmd(cmdline, **kwargs)
 
     def measure(self, reverse=False):
@@ -73,8 +96,8 @@ class Iperf3Runner:
         if result.ret != 0:
             raise RuntimeError("iperf3 failed to run successfully")
         try:
-            out = json.loads(result.stdout)
-        except json.JSONDecodeError as exc:
+            out = _json.loads(result.stdout)
+        except _json.JSONDecodeError as exc:
             raise ValueError("Failed to parse iperf3 JSON output") from exc
 
         intervals = out.get("intervals", [])
-- 
2.53.1-Meta

