Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621590;
	b=2RqULZwJMQagPCuuwslNx41Ofe2+41fIEW6K1Cobb/sqMAWwgsBzBiGcZ1enSaXgfc2B
	 2ZKvuvGhNL1RQSqdXx1Ydll85MXCcubU2rT9jCmRfZhEl6f+P2PCMWNhmVSutpcuH/ceq
	 51TuJL8TyG3GfFDIvbjDbMtoB2hSJeco6qbivoykciQj8A8lS2Y1PWAQ1j5G2t5lNp2GX
	 9NAgq4tMQ99nSbTz8Ow3dauXYgP+K+W7L/UHeLI1nicd7096GocaFF9RMlYxtgFr9G4On
	 LlMAZYPISlPiQxtZBWmTfCd/3V1exfTYixJ4bpvpaDeNz3LyMVmansWplZNhC/eiTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
	b=XCCdkpPRsUyN2ORUOemDGgKldFlOZXJOvX80cAkm5pSak48+qQ55kRbOfKYX7zVK8wrH
	 4pVxeGiTAzlXne3MPonSTWZQmpzdwUxA+dgyYEiT331cwwRa9HlkFn+EGQCuBwldGW1A9
	 sJLhowRM89CNrS+5TatoFlEhJODFRC+WxIr8EP74MQyxxFo6IRTxawL9ArqUEHVQLlFkw
	 pdHkfMV0KoZTXamHVGHY6ga5MavxtbZC1ipO9DMQ7rO9tqrr8N4Q6KlyeJ9KkI9gzbkxV
	 86dH39rKYQnYGOelPqfglsa4nrC+JXU5sKz7baYZMACMqxlbgKgYftGRNcX4N9pG+4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKH57ZeR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B4D606A339
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 05:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B4D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKH57ZeR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso27165965e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 21:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621588; x=1797226388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=lKH57ZeR9L7wbuic5Skez5wosBfTlb59UmcmWp1r1NMU7/WqTk6ev9vVWt/yxNaQ9Q
         loGyX4WOJYzBhrZ5/BdVOgNox96VtDVWPPejdGT1OGJp1RHn58iVHQSPfiV2RGG+fmQY
         f1V5u0nNgfn/DaiaSnG2Y8QiLl5rkzhbU66PU1D2FqAmKveGwyHsepQAKIVEzJ1rWpbq
         t5WB+Uq0rVAmxEneqU9WgR3XCdx0TViJl+C9F4DmAd33oYblHHl9yqRoXDNDVNj0mlzu
         xDtUybRN/fkBAtGxVf0CuBcpk88bFxGJ/v2NdYKn8oMRWcRWwbNyiDG/s8F3vSb7r+ui
         8nUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621588; x=1797226388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=p+mKeBNbeGFL3px0ZXi+sCwT6HprC1uFclDP6SX3FJh7/IEXGzXHVQ+xvVrADWoxsB
         OvvYoKlEQNr3gC5Fthdk+r2qle0g4j9XUEDQdzAwo0ktT0sVFi/yresldp8vlJojxmMk
         hQze6fjBGtEu+7ZFGmBbZIhcoO9OJb8MzWS4WLMMWG6Q5wHfp04QjjKIjszGmAjJxe/R
         bOXz0JRTt+uj2El88BAftkG6jI84Q38BT3knrn9bKRguLaX/feM88T5j/cGEQ+CaKer8
         jGgXNeE0hDzQwZkUUXyke0IPUOQ1Cmu2SZFb7+L27sevE7jyCZVoerXBjUWXcKbyxFZo
         8aXg==
X-Forwarded-Encrypted: i=1; AL+hErG8KuFl5BtL7si+2ItfyaqhOq3QK4LE9GZZf7WV8fOOfkA685W6L9SMx43LIKWFRlx2ZWBC+KpFdtZ71A4uCpU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/raA6bHBSMd5fSBzVNwNbZIUafBvm2K8g3aMsRu7vYn3o0muYl
	UXYu9GVJIyEaF5CYm1DoVik7lEX+HGHMuujfx9zj8UZVIsaP5oqjpOtb
X-Gm-Gg: AZFdTZcpTZghoqNCQFBDnt0PacSIPIhW8DxegZvrx27mEMWYjadpCjhGFEXphcmSlXf
	wCHsAUypwUYNpLKvYtDyXsoBWpkeWJ0TmgYp1v5XnIx/DqxP+Y6DCntlCFBhJ3ByaiREXp0DViF
	/4YmBGDrMo4ALd2NG+E3wOgzDpr/EfeKlJRDJ+y6xEPVnqwnrJ+fCTCZeYr5mnbYnDJzRSqAFOn
	8Pf8d9v18l+jWwwP9g5gqDsl7sCeBFqP7dervMTyUQVwTy4bolkxeK9NxScU1vCctt5tyEAjBLl
	0r/akExylDdTfrGOesVHixqELXGviIkY9cnN+FwEAwM6ZV+gM4eT4fFiAXmzcp1xcSEwId86w4p
	EE4O8XsBCVQ7AdNhBipui3F6QJpy2pTefKHaV4N+ycdfkZ8sjFm69Sht4w1bdYyc130mSOIwR3e
	Hmasn9VQnUrgRey6Yx1SN8f5UdAtDAw27yYZFMUBIO0pHDo9AUHzTvBDE5oNmS9OxAqlrPo2Rxg
	Q8FMIDoQPlWz9BbyDbV1TaFE+vvz2lbEmLglGUo2JWCIy2uZ6bWbBpjB1S706fGnbAWui1C81kl
	pGCECMsbgZqygF6Lg3w326LdQxyDbuS0c4qDJnIMOaBwUli4
X-Received: by 2002:a05:600d:13:b0:4a1:f8cb:7d70 with SMTP id 5b1f17b1804b1-4bbeb8e297amr138421445e9.24.1796621587822;
        Sun, 06 Dec 2026 21:33:07 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:5c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285924sm279793535e9.6.2026.12.06.21.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:07 -0800 (PST)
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
Subject: [PATCH net-next v2 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Sun,  6 Dec 2026 21:32:55 -0800
Message-ID: <20261207053305.1619757-2-mohsin.bashr@gmail.com>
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

