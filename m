Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342728;
	b=awG/y7q59iZE1pHjRvgHQiYg0Mb/u9C0qZ9OBwVWDN67V58spuLWBrjpoJlhc597AHMZ
	 gyjHV5Cy0stU3rskw8EKA5VKr7KLZMdAGgEb5FrjoB7svHBCVnpdEdHbZ92TY576VG3NC
	 J/JKd7xm1TQHmi6sYGr86lPX4y9fNOI2upaz/9BL7sMCj50keSCKHsBnR4M0CRQkG7UVf
	 dxkUKxaBOFxBirkOj8F7K6KWuqWGfhGQ3Av5PV312ZY/0Cd/x3EU/br/Ua1dzMwzGTOp+
	 8CLisKMBTVCoYmtiUv07rcedBv1i/vUoAqsh98FMcTq8pA6gz0Bm84NWpqlOMHBlwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
	b=xUfplOMUtSYiDppVFXd2uX5HDGFUuQB9Cp4W+Ldk4SGMa0JTfcQy+J1/oQbwkCFTQpSB
	 j7fDTmOqRQSbLshMbP8jjAnPjmnGrtx2aZWjIB6CBLb1xkzrySVLJrjqN1oZg1ARk302d
	 vHYTepHclDdRuSAODJF9PS9f1keqZLKqKdXbTDiozWuokvL3cNZEi/+yIe1qWAx5350cE
	 69zcGmEkCqRjBh/Z1tw53CKoDDXM2hMXvE8HXWngz33T0hxjwKjx/McPbMaBz5IpdNtc/
	 ewhFcZGNq8d9+Tr4tGovCmKpf33A8JQHPdA8Q4B9bBT28fABlaT79epx2CzgoHXKD5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMPBQ6bH;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6EE606A334
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 00:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMPBQ6bH
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so361195e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 16:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342727; x=1796947527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
        b=cMPBQ6bHvNH9qMRkvJfobqBaa3p57YNA1AzVJ0me4ATF3VWkHWZfW6Uku/JcKFeNFG
         6OijNkPcvF0TU319oObmBle5JXH1fcQdYSbXHvrAU95r83M8TthdQQa3etu6dRRj3KqB
         aNGXhjnADrdfsCNDUR8eNVRfOQroZ1OEVqolAw3kSKp+PIdCFQAXAYbqrfgzx7DKbQZE
         2rhf14jkbCA1v0+4ijtYXXbYojumw0fpaYzpE35W13OSUGKCYDcBZuvimqRZmYEiB7t6
         T5Sk3HVm5WZMr7CoWDNUr4Z87Gh/EdId3wozN9AHfLULrUZt1j+sKUVMThmkGe6Q6g2V
         cIcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342727; x=1796947527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
        b=nhIccAtZxOyeoyLU1A/8i0I7FF/+a2F0rc/SfiydolVUX8OBX8cxCSlrXjw2VI9HQo
         all9NGlUTmDS9V6tNbmrhRjamWoXyRgKP5SXWBYOE81xVQOVbSJQ/IPndiJ9KHoaYCZj
         BMvmcs+RLq4iePf1k8yU68cumRPmcKCU8g7YXU+MCgaN0ot3TirKTgsOQvc5TwFKmSjd
         JaT0TM0wY3zUUSjAKFi/bEaz7U4C4ITne4LPEtmhAF5NyFiDC8+zZCheb4uCceJ1Qa1L
         agIfIfAlKv7zMXMMtz4KliESlVQ1X20M8n/FOW/GE5+P6ro9EBNqdZcMpKyrmCu5w6x8
         nb+A==
X-Forwarded-Encrypted: i=1; AL+hErEY/XGYpT78MXJXHFjy0YjTUemQ/M1jGob8lZOLBhkYMSY3aisxPbKH33phgzgO6aIXj3WtrB9X2uWjbcijmLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/J8kGBTctkxcLFC+Bi1KI+243fozEQ3o1nKJGYdficRg75eGC9
	xqWZIruo9PHBlhGgPUSZ2SGaZb3zSOjNzO+RIXPslz5hfq6yD1O9DOaxM0m/IugC
X-Gm-Gg: AZFdTZfMcwcIG6R7sToH5NAquh5dFz+P1CYHT8Ur0y6TXmLyX5kmujIXOlJydC5yzNm
	dVpf5pvxaCyJZVoGwdjXyS9Dr4Yt3cJYV26y9rXkdXgGfKKEl6WJZFWM+I+/iiqtc2ZMrk1fJhj
	IW5SFeEYNN1aZxggNfyv4xaDv3xuDYHxhRQjCP5GgHq+BwpUwbY8Del5VwZJLssY9DgN9R0D8Fq
	BQcP6hDAvsJVs3xLRmJBM3QknMPMSXVst8j3Ruwvk/qFoM4VwFRLRsR+YqXUk8LskXnv2reFHSc
	DHsmWMd6fyEd/UUY0rTMpmH+JNVfOQqx2j1mjpO0ZTdmepzFY/RL24nQmzdtnQWvUhsIk2uMnzp
	Qm5Aqn4cDxwC4DYMIscPqXyhXDpkHAizvuv1lXkcF4dvQ4j8T+ysx7RmTmM5X3LmD8Pnq8i9mp1
	9eHNtUNp7N9pJLMO75oDwYNGlmnJwUma2alkkwv0Qr69iughy8dFpWf75zFBE9iCrsQrB+i+iJc
	hVbErpSQc5Z5CQLmcSFgVPTnJuu1fgNrOI0eFJ9PjrbUGWz+zejno/oIRpqLe58tTDm8tbbS8r7
	pE+jz3oI8ko4v3I7sC82RoshcQ==
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr4320185e9.25.1796342726680;
        Thu, 03 Dec 2026 16:05:26 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:7::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm1821987f8f.55.2026.12.03.16.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:25 -0800 (PST)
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
Subject: [PATCH net-next 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Thu,  3 Dec 2026 16:05:11 -0800
Message-ID: <20261204000521.3396802-2-mohsin.bashr@gmail.com>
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

Iperf3Runner only runs TCP and reports results on the client. Tests that
rate limit traffic on the receive side need to send UDP at a given rate
and read the per-interval results on the server. Add a json option to
start_server() and udp_mbit, length and omit options to start_client().

The defaults keep the current command lines, so existing users are not
affected. start_server() now also stops the server if it does not start
listening in time.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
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

