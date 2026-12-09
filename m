Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836851;
	b=R0s3T6qvE5z8zl1M8Ozx3pFexPVLkjYqBVF2Yc0qpHVjHJN0EiR+/fDHIGkRWKFwQKTc
	 Lnvod56loEHFGa03gRa27hA31dkxL1HtGIvCMmQl/vQ38gBL7lfAlE+HRGbahcifEVdi4
	 pVjPdTNrQ+VLUzx1Q+iV3Zia1vor45lf7X1Wx8I/ikmK5N3j4fCL7UzZAk8ohzObuJs01
	 eri2wCVBM8K2AXGCUHsfZUXrT+8EVQCArkUt/WJSA8NJkSTq1vJZ0356gduOsd/49Zi4o
	 O4PrfWCxVAwly6gTNM84EeLZnYKwAagPHY6ZcWJT7VwnaVlguylGeWRL+XbYqCQCYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
	b=SggO+CyZZmZO1mTsiolLjstdaX/LFZU2zECnU1s6SIYeoMY92RPlb7B+cGrSHdn/+fKM
	 pxw6s4L7RQKud1Jvh1yLXT8mbN45gtvOFzplSHTSjQlTAqymCyroNmhhy2D+eGDEBebYH
	 p5bDispL91bH159s1hAtIzHaDZfdeDPPb6Av3DXRMHdsqq9EmgMjIS7+e7Skq2gF9BRcU
	 QWH30X7VokobrPXZ5bUULwgQ2yB6Z/rITO7L/Hgg6bE+U3Bp1fMCuo1Y3Wg3pKpByDxXs
	 i2BUMgF1z8E8XNRHHmrSjCQkqXgbN5UYeSehlTR11BihNdEvdMajXaFxtj5yctC41hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USnHIyK5;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893EC606A680
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 17:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893EC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USnHIyK5
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so137361c88.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 09:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836851; x=1797441651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
        b=USnHIyK5Y2BgwLQQ7gJxt8vK2Zacn5SK4CzwpKTVzP4Nl5uOQLlkMf+cONY7ZuRi1U
         R/zI2nethurSlXzvStUM8TWp6PDUGcOCir/umUc4EitcchsJ7UEtTxSrY/AZU9Q3nvlp
         n8D7e2rp5WBN6yGLXadxDqTQwPLjc1qzxjx5d5+HwDllwtKpZpTiKFuR4DXWkBbnEkdo
         FJgCykenZ7p8QdnynQvtYlBpV2Ew5BR2Q90urFQ+UQ831WVdQgWwNLsUbbM8Bvc7MpW1
         KR48BP4OkhDpWfxE635aayloHYv98DUHDwjXD0ShXsc0Zl0BCPhNtMXNnbMNmy6ZJvt8
         Nm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836851; x=1797441651;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
        b=s/f4Pnui2b15j/N2a0mBU6atBz91yCtfNuEJzfjLW5rb9qGhxypqzHu3FWTf/ZUxUb
         4KF4iz7LEm8dS4kG0Hzsqyl42MfBM7kQ3qp5AHPhdiHQCnBKDGnbIpJ+TRslX54Dgh/t
         GbpC93b9MM9IWZWNIVrb//CJaVxgMo4RfT2NT48Ycrc1hODU/wzQig3Kx1wvEpqe8tqF
         Rupznes0bWLsITD6aDuAJTjTjWnq1lW7SSzBGvcLh4zyNvRoAmIMBeQFu5Nw6hv/5Ani
         tZw7q0ErgYO/T4ECA9uTRO0WO9v8xPpoHi4LMZtN6i7L5AGl8lj3/RxUtEw921Cc9/2R
         uUoQ==
X-Forwarded-Encrypted: i=1; AL+hErGr4vYNwytKEzm/z0eHayltrfxLGi0H8/behFrmgPWKty3R1Pef0MTUM1bTSoq2AR2lFew5oiW37N6HlonBuzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A1UP780GizYqifgUTENKk+FfxAEthqbVUa9pIBl8uljvy93RT
	xoB41tQcPgI3k0+QrjBWwE/1RvwpHa4KsctkIHexHGZS0/lKZgYPZ8RL
X-Gm-Gg: AZFdTZcZ9LEr35nkoLxdVyFvbJou3ZLFfmHfh+M1fQrvj0yUCTbmTFz4jFJKdL7XsCj
	ciqDkrDTw/F01QkuBM2H3QdkHV4/V8Vtx/OffCQP/vVUNTL1C+4+3uPDjTxbkyNkYQmSka6Cqft
	FzlZW8fFkRA7Los2NfpZDeD/bq2TTBDkrc/E6Y3or/nHrUsUscST+E0HTpz4wEVmPprmqm7tH2x
	Cdt4HX77X2vTr2nOHY3JbM7QK1lC9O0fpNsYGtqkR735bPeROAC5pjGWGPrI52dODauj2ITEkUC
	Jwtex65vjGTfjyTbU78H/HzQ79oq2G7HEReH6Mqwqz1SJMnHOXextEbuhCXMyjnQ80fgVoEem+z
	OngOaEhbS5rRP3nyHU2kFTZoUk8aMhDTvGQHV4kWMLm5dJ5v8UQ+YWY6qnsqVuNCuamf/7KcyqH
	AWxwcxh3ZElv/4Reu+92n73w5Gae7nVMFbZxFPDYr09udQJXp7d6T5Vjqaaqz+Cddsv7z4VNyYx
	rAx/Be/SJQKiXLFGcmwwJjg9glTzvfnNFuXROq2X0M29BzqHYmIEob+RuIRRVKXIgKrw5K5IE7I
	N1nsmCKktFQ4/2Iq
X-Received: by 2002:a05:701b:4194:10b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b5fe8cb8e3mr2665294c88.36.1796836850537;
        Wed, 09 Dec 2026 09:20:50 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm9887348c88.7.2026.12.09.09.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:50 -0800 (PST)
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
Subject: [PATCH net-next v3 2/4] selftests: drv-net: add a closed-loop request-response test
Date: Wed,  9 Dec 2026 09:20:43 -0800
Message-ID: <20261209172046.715934-3-sdf.kernel@gmail.com>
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

Add rr.py, which measures back-to-back transactions of a kilobyte each
way, which fits in a 1500 byte MTU, over one connection with kperf, and
reports their rate and the latency percentiles and maximum which kperf
reports.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 +
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index 1a90537d2726..91feb0d62a7b 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -3,6 +3,7 @@
 TEST_PROGS := \
 	devmem.py \
 	iperf.py \
+	rr.py \
 # end of TEST_PROGS
 
 TEST_INCLUDES := \
diff --git a/tools/testing/selftests/drivers/net/perf/rr.py b/tools/testing/selftests/drivers/net/perf/rr.py
new file mode 100755
index 000000000000..e426de74ef08
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/perf/rr.py
@@ -0,0 +1,47 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Measure TCP request-response performance with kperf."""
+
+from lib.py import KperfRunner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
+
+
+# One connection, a kilobyte each way, which fits in a 1500 byte MTU, and
+# latency percentiles
+RR_ARGS = [
+    "--time", "10",
+    "--warmup", "100",
+    "--num-connections", "1",
+    "--req-size", "1024",
+    "--resp-size", "1024",
+    "--time-stats", "2",
+    "--validate", "no",
+]
+
+
+def _report(result) -> None:
+    ksft_metric("rate", result.rate, goal="higher")
+    ksft_metric("latency_p25", result.p25, goal="lower")
+    ksft_metric("latency_p50", result.p50, goal="lower")
+    ksft_metric("latency_p90", result.p90, goal="lower")
+    ksft_metric("latency_p99", result.p99, goal="lower")
+    ksft_metric("latency_p999", result.p999, goal="lower")
+    ksft_metric("latency_p9999", result.p9999, goal="lower")
+    ksft_metric("latency_max", result.lat_max, goal="lower")
+
+
+def closed_loop(cfg) -> None:
+    """Measure back-to-back transactions."""
+    with KperfRunner(cfg) as runner:
+        _report(runner.run(RR_ARGS))
+
+
+def main() -> None:
+    """Run the request-response performance tests."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([closed_loop], args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

