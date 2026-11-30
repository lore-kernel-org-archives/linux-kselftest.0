Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060776;
	b=3nhE2r6NYax1domgRXCZvN5JfCxPfMXlph19CzdBUw/R428QD1EDwh/3+rQZ/UAMOOJ5
	 Rnd4mpCtvmYw91dR/9sLZVefK1/lvAEI05Q6ZPjVrRbGJG0eOpZ7+eHouMGhm7TE920fV
	 7J2ul0VsGno0pL0L+IkDiqUDbV2pwBUzj2KZa515om795UIZUuTuEb1nfdYJtlRz+AYLA
	 H58wSOzGLPT4GpMktIRR4gSomqKfzQzOAYxUNM6NKwmDf2I6DJSQU8NI2zI6l9txwN8o1
	 cbysjyF4BUqEGb+aRqbOVVOYwNdPxvHMEsd350Ai/Exc8j0VI9bRWTLGzwEz+bkAoeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
	b=P46GdWULLm9f8ZtsvLnUW+d2+/nPRtEfNhkJ1cAnozl1vNIyo8kGPZPJQk7tye+8DbvE
	 SwE0tPD9nwJjfHbXD9V5vIP6TQH0p0LyGO8P7I0MkgfrGd3+FyJIfmcnpL/P9DyXoz94D
	 EaSIKNUnUXq5IeOIHLyPyJTzk+swflp68DP9TXqS2uP5KwUSWLwUfEYEiu2/JutZ4UNAo
	 jJRg2nM5kQNdwh/+etoHWud6rmQOml4jePnncBAihGGAwEBhUVS9L4ryTj8IEqUBgkmLm
	 YFa450gX0gfYdzhuMdZA6YY9wEQm57O4g+LqmIXQJOlm7zYwOnrTRfPORmeFbKriOLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPiDVBA4;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED46E606A6A0
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED46E606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPiDVBA4
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-36f936424f2so2032471eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060775; x=1796665575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
        b=hPiDVBA4r+2JGtXRcAA10dYsUH5ok1/lBTVTXYPPrsoIei2QTXSTm4hLxVsYy7kdZm
         D9MiLV7YctGqaLdCb0Csxs8K2LOj7KhLV81XgAmj5Q6+r7NHWNBXz1gR0G6R3QSbUIfm
         gaNVF3FgoXW5vEfcAyGNqxK63CSwcza8EzdHzKICiHFSzUdBEE24cx5EFWFC77eHOy1N
         1wRr8RBRFHYk4rsl1XGbB5wZjHvRwqgmtMSAKfu7RRZHx+HWONoJe5xmUwJofQN0FF5j
         omnvjao5xmU/a1yJAywDS4kw6BGSQI1utIUuoSj5omK5VPbITuLlDhBFy2nalAPm/nOf
         RqLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060775; x=1796665575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvjPxK47ACSyaSIj90kzV0SlXH+s30oqUbW753dPpA0=;
        b=RooOEPPZoCaKhmZAdeh6RseHO0BTDFYELeFO3IxjbulrUDa0+r9DwHkNQeSVyBwHeJ
         DAThJQsi5r+6osgj7+8EoAcge+Up565vX1nKR6oCVAWcDbyRxw0Nfk0/iiJ/l1hE6O2i
         B2K70MvOlaojybZOa14B03ot6hTuxYB+tsydiswhzK1TvxKXBc5Qc+rVZgzFWpXvSSZi
         W6AfC4zTUIZ7PfXXN3zERaEUFPaf9ppJTxrKaTONX9cZUSYCrVUO7LycPOCRMF/x+Oyl
         6vr7fu2gsqXvjJtjkxsB4YYacVvkFfLaR7jSCnvQGAkGCaq+yQLdRM59iWWVEp1P10yk
         IFRg==
X-Forwarded-Encrypted: i=1; AL+hErHt4CoVCMT337neHQ+ByeAb4mGa9GhNmBIIE1j9pqWnALHOlfKlHM6+fYkcAlCMCb+o+hoKo30cYK7Lyrg8oZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v7+O+oO3OCSCNw3i5LEqlpvXuTGVrthnMwh5xDyeUeI1X+d92
	w5D2NQtmdSg/JufQnAp8NVrsLLf9j7jWkpVJ1kRDmMUfcmU34/n3BDuC
X-Gm-Gg: AZFdTZdgFz4XecfZ7zrgqugWXh4ri5mLCGg4tV8aaCFtc0M9vyASdi/UrQsjjNZJoR5
	RtRpMTDifAdGLaH93q+AcpkIW3aLlaC/Ajm/TXv5V0o6kyS7bxOY6qWHiG5fTn00uiL41/I1QgR
	rjulrAsy9pmE1RU8v4umweyvTu5A1tpXpyw6LKMDYJ4o6UNnUbLi3sDGjzTzqkLNpshGRLJwdM0
	DuKOT1raby7Bs/QGtNiFFtQMyoVQLnr9qCiOnCqH+8h36cHKVJ0U+QDlagXKIfEE3aj+SqfkEqR
	TP9w67h2GpLpcBtK9BLHwtssODl9wnCfsNRsHdKK+MRpbtv/kfDDqGG35cZvWNLXfi7B0YqDqud
	gnFz4EtXjJpz1HNOBq77nxOAWIHYDfKEfOpqG6WroknC7+r0jQEvBALWia+H2Tgf8y5YOIrHkBM
	5jIUgSdaToJKm6r1kq+LXX94OXTqrwIfhHuvCAI1hdklrLCXi+0ukeDdN02XWnLeJqfnH/XnQY0
	sUMi/fe9olasEk0EJ+tdd/xy0lyl0nNwLuuYj10SGyFFyzexOhRN8tZm4vrIPmiEag/1qjpXAY5
	XC4Q/Gs3WrFAAV2f
X-Received: by 2002:a05:7022:f516:b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5568ded03mr29008089c88.25.1796060774770;
        Mon, 30 Nov 2026 09:46:14 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm79631620c88.8.2026.11.30.09.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:46:14 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	sdf@fomichev.me,
	bjorn@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v2 4/4] selftests: drv-net: remove the iperf performance test
Date: Mon, 30 Nov 2026 09:46:09 -0800
Message-ID: <20261130174609.314114-5-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130174609.314114-1-sdf.kernel@gmail.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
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

From: Stanislav Fomichev <sdf@fomichev.me>

The throughput of one iperf3 stream changes by about 10% between
back-to-back runs on the same hosts, e.g. from 90.7 to 99.6 Gbps over
four runs, as much as a regression would. stream.py measures one TCP
connection with kperf instead, remove iperf.py.

Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 -
 .../selftests/drivers/net/perf/iperf.py       | 23 -------------------
 2 files changed, 24 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index b3f9dcac700b..898236833c42 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -2,7 +2,6 @@
 
 TEST_PROGS := \
 	devmem.py \
-	iperf.py \
 	rr.py \
 	stream.py \
 # end of TEST_PROGS
diff --git a/tools/testing/selftests/drivers/net/perf/iperf.py b/tools/testing/selftests/drivers/net/perf/iperf.py
deleted file mode 100755
index 5b6f0bce2a03..000000000000
--- a/tools/testing/selftests/drivers/net/perf/iperf.py
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env python3
-# SPDX-License-Identifier: GPL-2.0
-
-"""Measure TCP throughput with iperf3."""
-
-from lib.py import Iperf3Runner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
-
-
-def tcp(cfg):
-    """Measure TCP throughput."""
-    result = Iperf3Runner(cfg).measure()
-    ksft_metric("throughput", result.throughput, goal="higher")
-
-
-def main():
-    """Run the iperf performance test."""
-    with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
-        ksft_run([tcp], args=(cfg,))
-    ksft_exit()
-
-
-if __name__ == "__main__":
-    main()
-- 
2.53.1-Meta

