Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060771;
	b=yqFbajRb9zwKqwJAff2sT74dMDNjzdRAKAHnu4BfOpwB1CmCEH6yB9dam29R0JZ/vqcb
	 Z0rl/CSvDx90b2hUnZMdrfsKhGqtnhWoWhN7v7rueg88TZDHntKF2LNA7FtqoEAkvKgsN
	 hHg6dXrSEXn3lOWO58pvTFbl9jM041Nfz6xvRPyvIcWwgB+5io1z4Bld0fZTK4WyXzgrs
	 n3fHwacWxfRMnbChK2bjRO03uqkwv8nWXnytkVs2C+o/DUcCFYptk4tOhgKsHqyaSHHsW
	 VXcwNFTIQ6oFqC5msuRpXTj4TsC/kyDfesV66gvSjmJgUuK+0YdzxOl3nl4Zl1QxNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
	b=aRDCxCUooWxmQGR2SYNnrMa4CTAMxtNp6BOUVvXBnctvxJvxRqW7OGbwSDuZCuWmjkUO
	 Cu6PplEg403UYiXc6WbA2fL6PHumYNKRmyao68Zot87/Z16vRVEmCXtVrHf2/FLX3U6Jo
	 cvPo3mEZAnWSRBM8QUvMvnMHQARweJHHjkbsL3OCKOezpxWuvF0/yEZ1QNGpK9o1Aonaq
	 +9IPLzQDIZl73Nyf4SYkP1cZ/pqmpI4LKaZcZEJJPC0ODHScXgAeMRomAJ8wAhUSnliSH
	 QyluV689YmNNGlqG8JjWpJ9sOafBVNe2hzJ6tAm8Gc3kZrFYTsfAAgbDHM3zqNtoFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuHaeCxB;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9B2606A32E
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9B2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuHaeCxB
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so2817634eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060770; x=1796665570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
        b=LuHaeCxBDYcFGMulBwVK/szswYjEto/F0et9gjswj4yool9oYUDFcIV2kmZSJVZinM
         mqngbf9UxnxGvX39R1fTvmflem9DG86oTIgFNbaf6+7sTstWLVL3DNWyPbOFyun6i6eG
         Ig05SyfrYHI9WohS6F9CDGAEC4tOG9z0kNNg8gnRbf84YoBoBb1nc51VaPHyCvu0mkLi
         9c1iXhY8nnHTBp8X0OQ+Fz9HYvELtD1VxF8NTIRCVAb69WN1ENt5oQySmVLNEAgEq74C
         SB0uSsPvzwbrE/5DN7D97V3JZjhVqv7BfSABVgQV8BBCZd6cm6cb/CqUiW6XpQs80xIx
         dg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060770; x=1796665570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2insCDfeOqEO9Bp1f3Tp6ntUMD1QDCPKoWnOPAgUNCQ=;
        b=BahuVRRmqmolsrbT7WzLByLuzXe8aVsFqPejaynbgeOMMlKuRqpmF9wXCUb/qGAMP6
         UHHFeujdQ7BId3mnzqJlbGKCy+syg8ru3REnVuFdfKsNj0roj4GJS6EhXAZVFQ/Wmi04
         uUvVIfNrGaZOYjfwgHDL1RipKoF+hi6MJx5kvredsZnhDpGajacEbEDrGvIGSt3EKqvD
         l/v0z+2pcaGFLllN9882tJ9ufVQzExYDNcU1njowvck72NlDK3zQ/ceGH+fAr/p8oNsw
         kJL71cJg2LZrx6KccuOmI4zd3j4cCfl8/VzhbYrMwvYElthhEPHq58sRcuZ9bpKymc38
         p1sw==
X-Forwarded-Encrypted: i=1; AL+hErFr5GvKU6jT2RotNMI9SDRhYni3WD9f1YCHuvFILoc6LJJql7G9j9vUbXc8XjoMQzQoOnHnQV5At3Po6Ak8bqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zOIiMryD4ElBzOQ+OgRahxaoHmxbcCkAYa9AUuAF0iZaXJURf
	X3/qYTldFd4JVfEjQ96ZJd4hUgQrJ1p+INPmHV0DN83kkmJB5oIcL25V
X-Gm-Gg: AZFdTZcQd18NDkgvkZYpEpzjK02ePz6P4vnf3PJRNZkTg1A/gazQZCzS/4FLsPJAUa+
	PFTWO48mr/nYc86jKzHlNExzWeFZpGFsiCl8LL2BSjqKCFz2g5XEXzIWNIJZdj2VH9UBISmGmMv
	3V3Pt0SRJVjQWmZO2DRGII7ErLN+gFvsfM1I6bsKnCS1zKy6VkAJpocPSxM6mhsjs1k2wZjtKkZ
	pAIXcbxEpTrJ0/1Rw3lrf2APT/iIofZjhgQkZkm+yiirFabAxt83DwhN4oNk6FAHK0N6lG/SGjl
	0HInpIMZbnvtMPvyP9gwpdpuZbYS0FtMI8Y40zkO0wsTcdYz8u0iRSVkmla/M37+B989kJ5HUN7
	A6jXxL+T8/x+Dc1QRFaXYkcBmNKDEWg7y8XVoALpLfJLqn0KMSb0f0c/jFb0wnanMrFvhwG25b3
	nEimfbRzZO7mZN1DH/oB1NCodcdSzEL7XxTo2k2WGEjxlmzfIdvXR0ja0m7eg62vjvwAYEtNE42
	lrKbcWItSnz9Qlvtpu37621MIv9LCBgOmIoyB2G9l+aC1Wc5D5m6ygXOm7A91l+3INNYri464lB
	h2TZLvaUUWFiUvM4
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr42471322eec.35.1796060770428;
        Mon, 30 Nov 2026 09:46:10 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:41::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm101986580eec.28.2026.11.30.09.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:46:09 -0800 (PST)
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
Subject: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and add RR
Date: Mon, 30 Nov 2026 09:46:05 -0800
Message-ID: <20261130174609.314114-1-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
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

Recently added iperf throughput runs (918696-924166) have not been stable:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}

Compared to kperf devmem:

  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
  ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}

This is most likely due to --pin-off we are doing with kperf. So replace
iperf with kperf (add regular and zerocopy variants).

At the same time, add closed loop RR stats to estimate the amount PPS
we can take (so I can follow up with open loop RR).

v2:
- fix the ruff UP045 warnings (Willem)
- (trying to) send with matching From and Signed-off-by addresses (Willem)
- say that the first value kperf reports for each metric is kept, rather
  than the values of the first flow (Sashiko)

Stanislav Fomichev (4):
  selftests: drv-net: kperf: support request-response tests
  selftests: drv-net: add a closed-loop request-response test
  selftests: drv-net: add a kperf stream test
  selftests: drv-net: remove the iperf performance test

 .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
 .../selftests/drivers/net/perf/Makefile       |  3 +-
 .../selftests/drivers/net/perf/iperf.py       | 23 ---------
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
 5 files changed, 120 insertions(+), 26 deletions(-)
 delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

-- 
2.53.1-Meta

