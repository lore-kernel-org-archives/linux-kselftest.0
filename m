Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836850;
	b=jG0Bw0ZR5vqXh05N+jpKkj2fVj7RbxZxIPywOa4hx9mOvTD5NoIsD8xtfkdS5z63YOTq
	 2eMzSVPeAWLdcb0XIoUDAFn/zX2cTeCVAyqozLimVShOaNT6x6eZwjasrMGb3LHRxqY2c
	 Cmk8pOvz+2UALk43stYxYvfcP1gEjM0PZEV7fRvPpsUoZ4tfChRPiK8EyiXioi5WzAH5L
	 B4Ixz4+1+O9nelBft2tsjETn6lcHB9tmagICVwufw6JN0Hbk3YAa2ljNYYt2utgBrKXGU
	 vZTofTMeCiUfSsUF9HxW/mPNCjUlEMXzqxKXmNNq9xArFILcHSmSnp6gd5w0jXSkj+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
	b=VTJ2BR3B7Nx1fkPe97lNCZwRqH5q21nVbJmR51LubCD+FZjWMwQgCjBno2P+nxfA4OmE
	 og9rYw88zK1bmFGsveT9KLN0qhVUjorWwjoQp1HzFcY0RJsWcre3VgscwntkdheaCRbwL
	 Bcq9r1nS9czBcC1ydiASPDxFLpEi2mHWRSyHmK/xvqL005JElOpmFQc+U4SewBGXSSJhp
	 AvMV20t6lJsCtqy99pzVEB30t3VxDdcudkBqLSAgD6MKQkjWykPog+z1Ia2LEvgElsznR
	 1tvLhJXGo/GX1sS0YinPaS+ClQOkWOA09nLZKoBUHCBM3AHW3Y6op6+WgbVfxnO+etQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcGX6Z6;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F424606A681
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 17:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F424606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcGX6Z6
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so163471eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 09:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836849; x=1797441649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
        b=oYcGX6Z678lkWybv0mn6/s7prWOTvpf8sxWokppIP1jxjyLmR6667l/KpCjVRU1ojI
         a60J4SKjc6rJ8KIl69F7D5rNUOZbozDS7NbA9e+LpdcUSf2JjeA5pcFy3E5jMEv0V1ZS
         7xw4v+xAChBl925JhDE9L+Hc55OmSKAbzDmrcB6gRHHj8FIUffcEErepvztWtZHE2FWk
         WtdwErF1qr7h5uPNSpx9KWczKSiqs5ej4JesyV08cTz6G9OqZJamnEONAqFfSrL4tC64
         FaIgRdO9FxpxuGpWnQC9aFKVIt1+PtVEGDX1YKWjg/Cl7pSgW1KiKDrEiWOQRa5EHdeb
         zrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836849; x=1797441649;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
        b=MaZ+MQVRC+jcb4LC/s5UqW7UQ2yLp/nsgf6sqL+jXBfxaAd1cSk4cTsuHq3FIql2bs
         WJ8Ms6g9ULxADwetSLMqYhI4fH6/H2RzOqPHC7b8Pwsx1vyZUvbifjtVXc0nMHcIOAVW
         FWp8EceWWI12KAv+XqEEckVAYVlGjIEsxAU5yrDsZHHbPzSEblG7uzOtyIbIM2RD0Uhm
         wiQllSsbUTHIrsn5C6z8jSk+Y89h0haVa6aJC/spKQNk8Yn/yRrdyQYgBCRFMB6BaxKp
         F4tO8X5Fkk7UPFz8en6bdqyn24GWSCjgI3qEAfjcM/9PYmsn22FFZrYzRN7MpO55+tHV
         n57g==
X-Forwarded-Encrypted: i=1; AL+hErFEOFss1Vvk9xog4Bfjb6j/E5Zx7/qZDqjbEYva+UIiymbhMQT2QPX1IaqWcmkWRvx9vaRm74MalcZYoniwPmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsI6MXlB53DdvtUCVFYZQ8tncHreaJ88YXMJp8bUMxtI5I9aDm
	I21RJTcMvytyrvkcWI3e5K0D4aBSfby2KHGyVnF5khYmbxYasulFCWoZ
X-Gm-Gg: AZFdTZfQsxZ5+xrQAvxYtaDTxaK+9K/9NkauTP1tzUzHkFjazLH+IjXk49axiQV5W89
	xRKvUrUPBJGYgJ8sS3S8UOGBku0Hssrgz4rjNhxcvLUN4iPXC0X5bS50Wbqo6bZ1Tlz0UzwBb29
	HDdzyPKp1+VrS7ffmpLuPLcOLkYBdO3idBwsD/4qy70DWGRPjX4D3jfwM3afRI28AIpeNQ2snuq
	pLuE75of1OPy3EdrTjXy1CdhErABk/bMHgemyzK+v443W8ZoKW/mEBtiSCr3U4ByiAsIQvic1DQ
	sm7UTCK7cbf1sPyIcLUxkoHB5E1Tnr2D/C7Trwos9p/MSPsKGe+CqgLWr0h5UmAANwZpm5nkPnB
	jU7FsVfzzGYqoo/DmrFtGYmtCIvSPGOwM/Blw6bycQsjeS57v+S0UKW4Fd9MnbYOkCAMqHLxA5b
	NjnD0/5uHIs6hgSuGBk/I3kdxWh8eRfnzOY7G+mXB/whaAsuKZeR+Qf2yGcRc59ujYocBmNW6h3
	iamo4ECija+ylAfJUe37YaUoJJT2lD4dF9QhjynN+Bcztz1NF7iaauwLQX/kucEyrNt1GQ4l4R8
	pBjtDMpeGtI35Wr4
X-Received: by 2002:a05:693c:26c3:b0:386:240c:19dd with SMTP id 5a478bee46e88-389bc32f03emr2954493eec.9.1796836849455;
        Wed, 09 Dec 2026 09:20:49 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:67::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm9142055eec.19.2026.12.09.09.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:49 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	bjorn@kernel.org,
	sdf@fomichev.me,
	maciej.fijalkowski@intel.com,
	willemb@google.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 1/4] selftests: drv-net: kperf: support request-response tests
Date: Wed,  9 Dec 2026 09:20:42 -0800
Message-ID: <20261209172046.715934-2-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stanislav Fomichev <sdf@fomichev.me>

Let KperfResult tell the rate of the transactions of request-response
tests and, when the client is asked for them with --time-stats 2, their
latency percentiles and maximum, as seen by the source, which sends the
requests. Request-response tests should run one connection; of more,
the first value kperf reports for each metric is kept.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
v2: https://lore.kernel.org/netdev/20261130174609.314114-1-sdf.kernel@gmail.com/
v1: https://lore.kernel.org/netdev/20261123174120.505808-1-sdf@fomichev.me/
---
 .../selftests/drivers/net/lib/py/kperf.py     | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/lib/py/kperf.py b/tools/testing/selftests/drivers/net/lib/py/kperf.py
index 8ee8c5ba2ff7..3092d3c56b7f 100644
--- a/tools/testing/selftests/drivers/net/lib/py/kperf.py
+++ b/tools/testing/selftests/drivers/net/lib/py/kperf.py
@@ -2,6 +2,8 @@
 
 """Run and parse kperf network performance measurements."""
 
+from __future__ import annotations
+
 import re
 import shlex
 import subprocess
@@ -13,14 +15,29 @@ from lib.py import cmd, ksft_pr, rand_port, wait_port_listen
 
 _SECTION_RE = re.compile(r"==\s+(Source|Target)\b")
 _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
+_RPS_RE = re.compile(r"\b([0-9]+(?:\.[0-9]+)?) RPS\b")
+_LAT_RE = re.compile(
+    r"\b(p25|p50|p90|p99|p999|p9999|max):([0-9]+(?:\.[0-9]+)?)us\b")
 
 
 @dataclass
 class KperfResult:
-    """Aggregate throughput (Gbps) of both endpoints."""
+    """Aggregate throughput (Gbps) of both endpoints. Request-response tests
+    also tell the rate (per second) of the source, which sends the requests,
+    and with --time-stats 2 its latencies (usec). They should run one
+    connection: of more, the first value kperf reports for each is kept.
+    """
 
     source_throughput: float
     target_throughput: float
+    rate: float | None = None
+    p25: float | None = None
+    p50: float | None = None
+    p90: float | None = None
+    p99: float | None = None
+    p999: float | None = None
+    p9999: float | None = None
+    lat_max: float | None = None
 
 
 class KperfRunner:
@@ -133,6 +150,7 @@ _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
     def parse(output):
         """Parse human-readable kperf client output."""
         throughput = {"Source": [], "Target": []}
+        rr = {}
         section = None
 
         for line in output.splitlines():
@@ -149,9 +167,20 @@ _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
                 if (section, direction) in (("Source", "Tx"),
                                              ("Target", "Rx")):
                     throughput[section].append(float(value))
+            if section != "Source":
+                continue
+
+            # Request-response tests run one connection, keep the first
+            # value kperf reports for each metric
+            match = _RPS_RE.search(line)
+            if match:
+                rr.setdefault("rate", float(match.group(1)))
+            for name, value in _LAT_RE.findall(line):
+                key = "lat_max" if name == "max" else name
+                rr.setdefault(key, float(value))
 
         if not all(throughput.values()):
             raise ValueError("incomplete kperf result")
 
         return KperfResult(sum(throughput["Source"]),
-                           sum(throughput["Target"]))
+                           sum(throughput["Target"]), **rr)
-- 
2.53.1-Meta

