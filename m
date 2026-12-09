Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836862;
	b=oTP3GEJ9BYn1yPRZK0HLtCPr6NLCvsIo4r9L2kYcSH7Ck4SY27sfo6rtau1By7xMBR/K
	 LpVXl+DfLVi0sHpBWWzBb1sKyzkXbsmbZHoHWwcf/25HlcDoxcO6PcijxLqHnbaiMHmwN
	 thzkgv7iWOu/QVHbEaV9/DAt8Wf7IVabgH3DcnKKx1LIeMbF1Vkh1po9EdOyxIrPSePgV
	 CpMQOx3tp4ZHXpwsn5Txo6u7c/U0W2P3ye0QUEdjJPP/HBZtbjfPWlYL+vJv8KarRCppG
	 m4TEiX8n/ciXOVym10yjBZ1XUoGQ/Usylk4puNnKydZX5cTMCkVWU7lOLOa62UrnIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
	b=w5tlwOY0x9yqSixGTyHzc56Cj553B8K8bXBt8S2CDMMh0nVSpsZm70Ow10lZ3KE1ch+T
	 oxjL3wheJSqDxJwGhclWak/21r3Xv/UbQqhG++nce8Ii7X6DYS5RJq/GmZHbBFL88TOa8
	 /zM0IPJaO03xm4H7oIygn72Bv0F/T1pFlubpIn2kbbDo0gsY2KJZhHJM6ttYwmeqJ8Q4F
	 y1B6ZLPamgMpDnP3zOr0jMv60F/kPef2EPdHM00ixIyTeByJUud0y9wBRwsaNGxMccgnG
	 7MNhC2e6oUyp6eOlX8PBQ0YCcMS4dW1UfnZ6TP3XcAR/w3lZOc/lKhyRCJau1CB6JFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTsUGx5K;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31886606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 17:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31886606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTsUGx5K
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so511520eec.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 09:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836860; x=1797441660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
        b=hTsUGx5K3Wp7+MI33fVrTKWhsxTshyLrsHgyDIqIxhXyNPvf2Z15POVhIAmKVnb8RL
         DUMUW2DfbE05Jx0OcIXCfoUW+1JxkY+5qmeLiNX9jYhHnxRy/+DXRs3jO/iJO0LluKML
         vShHvOu697LQIsYXorjA4paoqXZQq2w+viMfwFsvSGvLzBdGkvzdzWD1ZUB0T9QtY/hM
         0HZ5hQtqjPvhHxAFUHtHoWSyUbvWnvsSr+6+SOXxbLYeKjwnK5F6euVJGeE2V6VVGXb7
         H9jC33IGaEQT+X1nVYBTcQMirineSai6ymjdR+poWkJznyX7+HMytscB8u5JNUkVCOpT
         dvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836860; x=1797441660;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hk4xrbB5Z2KbXNFoNrNf4+rMuJ/y7rWGLkNWWFU7fuw=;
        b=RJlrZWMcqAFK/BHcqv9UEiSr3/eFKs1iLy4INi6NOqUVlXW244ZX9Fs2vdO61IZhLb
         eIOMuUvZgArBVTPeBukWMsl1md8iGV2Mlxt9xc6JLSe7Tu3ixbcGEZpR8kA21TWXPNiQ
         SCSG/z1fDAR46R2zB7CmH/RSeXQXWmut9iAJ5AtQ1kn7eCmI2ckGFQ0iqQRqFvXGc9fP
         KLZr3Xs9MtXwS5iH1/swD98j8hRg1n98ffwL9q0plRLA64NYPpl4GuR1GK+QVgWHnCoT
         rdxWvjL2asC64uGLS8i9kfH34bsst7GDFhsDeuwKOhjpEHKnVY3NEWhW79q6ckjtumQ7
         AK7Q==
X-Forwarded-Encrypted: i=1; AL+hErFXgykQkl9fa+DPMRYWtgoPaMkI7jeK57vkLK1N7kXaB4Py7lf1Uvy3rYJcsnvco1ZBob7emshjDR0wrWOWbho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWsT7zxlcdeN5nMnziFPyW6ftnifKLpQ6FWkoNFMtxnMGCUX03
	tUtWYOSl63QFvcYswGtIt6HhWwCq4hTbBoD+dLbtxxCjHLOrJNZ3tgrl
X-Gm-Gg: AZFdTZcya+fxcULVspkESNB7f/p5zPpTQ2TwjFnl//tvfcoLAo8tnZ5ptQMCsUaq1Pi
	79Hz7Go5Prud4DfSGtlEiJ62HWgQnKM7jMYQFlcI5/Bz6wytuPqmdcnb7DCTdel2AkwatiOxgnd
	26ZLKiel5AsXhY86rt3z+Ij8rJSsCVPvoFHWziqN1LM1wwg7KxkuJAIBsrWpOLMX2uncWypTsGI
	4UT2P+xyTeHnYJ8IK0bujZ/i2t40lfGS67Svoy0dWhfUgIVtTXWpVoXvw+9BXOhoWbXWOgeADIz
	RzgoPuZ58GG10eUtbNv/CiErbk2kAW8bse7ZOJWXphIMPKTx3AWRSZmfTxfGH1uvQu15S6qXJh1
	A78bWPek36Ftg1USZVMqEHBzqsIJDTmukfZR6z5jppmvQrbA4fH3hggn7EYHpSYlrhS1CRbWSDx
	J2QYVzXk7qRplT1XPxKfNDijkx0jLf5wohuhESFKaTxBwljUnmfA426qOpc04yr8Ek1tMW//z1G
	E9A92PiczKJg8keOFkSHBQKhlpmDAJKlO+VRaEiRn9rxV+dlU1iEwExdZ2OY8y1oE0NOGU4By4i
	c/mubJS8+VLySbe3
X-Received: by 2002:a05:7301:2092:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389bc5fd2f5mr3394492eec.26.1796836860202;
        Wed, 09 Dec 2026 09:21:00 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6b::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm10600715eec.21.2026.12.09.09.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:59 -0800 (PST)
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
Subject: [PATCH net-next v3 4/4] selftests: drv-net: remove the iperf performance test
Date: Wed,  9 Dec 2026 09:20:45 -0800
Message-ID: <20261209172046.715934-5-sdf.kernel@gmail.com>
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

The throughput of one iperf3 stream changes by about 10% between
back-to-back runs on the same hosts, e.g. from 90.7 to 99.6 Gbps over
four runs, as much as a regression would. stream.py measures one TCP
connection with kperf instead, remove iperf.py.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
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
index 53afe0e70851..000000000000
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
-    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([tcp], args=(cfg,))
-    ksft_exit()
-
-
-if __name__ == "__main__":
-    main()
-- 
2.53.1-Meta

