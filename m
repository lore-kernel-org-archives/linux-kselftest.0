Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191597;
	b=pElK3JKzOTv/+nmdcvte2FrQu+Izt2bSNsQ67Y5NVerLL7VPr3HsKGNPpo8x5GDzNp/n
	 nfUSb3wz6a/kBtqECY4YRH349CkxSXX7Fp0/a/m/16KMLx99XonUgw1sYJIWLbLE0LUuY
	 nNLrX1AOoc3os7MmMmXv231rsv6tdXkRa2Fk9IbvoH0BRdfCf9o1KdoSft50MPygVw9WH
	 uaUCTFA3aVlE4/xet7pG+VzncEfwy8ghm5ak5jhOWl6OUYvn5ph0KLaC5svKaXqACen/0
	 AZMZ2Jzykys4DGmsklUHlMNirvXbxIiSlfOuc6X6KpWRfFh7JlsjUG0YnK8Q9oJKbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZNii6OojchNs4Vwu2IFXQ0H4z3OnuR6GNmkSE1eUB+M=;
	b=zh+N4CFcrRp2Om7CfFwgo47FRPNMdNOwvALtVJTZ5l2B7U/uGt+f8Zn4NHtOus4gH7di
	 2hBZ43koJWZsGqr4N3u6cah8J8w7GZdMvx/1MlJ33004Kn6c/D88UvwtxuwZdZapviuVe
	 VvbJuiuDJyOeqtaTt2z0LQ2pFSh0UmEF8SvbhBB67iL/X3485j8eUzReuGwSTOXs6Dc8O
	 ahi9kSfM7Apmj6zZsF8XDmjV7MKcm59WKTVMxt9nu26EZ4wfmpaghVBBBzMuYXUvKGCAB
	 czDlnS3gyMn76A4zo/AGwdhGDJJrIzbmRelywxVabfsKdaN9qasJ9aWs8PvlnascI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L627XNxT;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D784F606A31F
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 09:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D784F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L627XNxT
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2010950b3a.1
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798191596; x=1798796396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZNii6OojchNs4Vwu2IFXQ0H4z3OnuR6GNmkSE1eUB+M=;
        b=L627XNxTH+OUCe1kP2A/+BOR4OZHfvVNNfcocrT9Pkm2NeVSeH5793tLH9OYioBEK8
         oYQgH8B1IGMPmhb+mAcqkeYAvR1Rs9afM+CBmGMSotqCfA/rnoQl3hD+rZ9HupBZohrX
         cl+ee2W0rGfKQAthK0TJ6s2aNzMQuIbSx8T6rDvsw5Sucmig/LhpJRrkOSp934o8cO1N
         8uIqozIUTc+ApUFOA4CHdcxbmnsrPt5x00kmxxJ5G1Krn01MLOcuXSrqnWPr5SHtwqwX
         9JynUYtSZnMXwrciXAK/ii0jUAtZS/baxeWfYYlzHCsX28B6uYWEDeqztUy/XUIIRuym
         X57w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191596; x=1798796396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNii6OojchNs4Vwu2IFXQ0H4z3OnuR6GNmkSE1eUB+M=;
        b=D8q9VWtbP/7Ww8ox9OJJurhsWA/G7wPevJObQZzvjAJxZ7l34P9Oj85ljAmmmlKcmG
         TKqj6YzPToEMdeJSnexEB2bcGS9kYqN9uPjgXQs6p4fOvMgrfaMiJPPcut8etU0hJRtw
         UQsyFnAQGHeLhGn32O0l8A8yT0y/Klrm/sbdFzalteSj5iygAxxV2YZFODYd0OcqVOEY
         vLs7Y9rr5rc97/JPhYHWbtnkiIW3Hlnps3Zb2VcUnKRiZhX7d5J1IS2gpqLkLe/3WNQe
         pIXBMfRwlDIqxb8xs0El72M2MKiQAND25NVFEH0FxqrULHoWB75NYg92wWBgaKFKhNVZ
         wS8Q==
X-Gm-Message-State: AB4q+uHVoE1wxGgeHQGywi9raCnMaUpE1xKlLltIkPn3fDsflRMEjjN+
	Jlx3Qx8K0zMGLCyJgyOdodUzz/W/N+OkAV750oxHi7TwMIpJwcnyaXCP
X-Gm-Gg: AZFdTZf61yMSTskNuZw9Pui+AoSFHJvW6AvaKdTzbyrk039ieGwABjosxVkIRch9yi7
	sdMtul4Ux84idfkH5+a67Dv/fpoot7aCpWuCYiMnc8RYTYuEL0nLeFLSlY0zTDXERonV8NQR3cg
	8lJHxzJSwPwZppG2Q4TlS3RP6F3Y+m/O9X83vQns1uZLaHEddgAdW/0DA+diDqGrp/Bqk6dmhZ8
	iCDeWVXFbCVEOfNPrPvMWeJf3VALro3XNv/qK6GTVROYzGoaxFYpUZ3ln4WAjjVaFtZQ+OPrir2
	I525iHLxEqiZgbuW/4Fu00GXD47NXY9TeK/S5A2o5+mkcp9JejLzYoaPDO6XsVDhsUu51SEtJyt
	3p+TBNXbwZPz/pM2oiobAiKIkeP+TwUxtN/QU0WjUZOaKuX1eidFc/EUuQ1RWYhuLgtHv1705i8
	EKeKAQ9nl6LfG8BStDNhB+GtalZGSkVHx+2y97pgsNo5bDI4pMZqIOKJAyHrc90TbwfjlepNe5L
	dJAFcrWovSwCh9C7XsABDpChx0cZVEUaGxvzXiRBfnXnEL70xDrmtjg+Ezht5VNAQB4GTP/w0Hz
	EgT/SkKndzk8w/O5XCtZlDifkjBg4/wk4681Rj0qxSy69mVZfwgR4ZUwUsOAOne6H1AzHvgEGn+
	Rs3LN7y7JnWauVgY+bFmzJGbdaaTvRVjfdQuVfszvZQRlIUFSWSt5nwPg4N+MtKI+oaR2B1+JmH
	AK/u09kckxA+o9vNwmyK7lrReCGA+KYdrSLldU5HlBBXs=
X-Received: by 2002:a17:90b:4d05:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3bbbb4892f7mr5440611a91.20.1798191596107;
        Fri, 25 Dec 2026 01:39:56 -0800 (PST)
Received: from DESKTOP-4GB49L2 ([124.70.231.58])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm29682041a91.10.2026.12.25.01.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:39:55 -0800 (PST)
From: Qipeng Ding <goodmandqp@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org
Subject: [PATCH net] selftests: net: udpgro_bench: use IPv6 arguments for TCP
Date: Fri, 25 Dec 2026 17:39:24 +0800
Message-ID: <20261225093925.1144-1-goodmandqp@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

udpgro_bench.sh runs TCP, UDP GSO and UDP GSO with GRO benchmarks for
each address family. The IPv6 block passes ipv4_args to run_tcp(),
repeating the IPv4 TCP run and omitting the IPv6 TCP baseline.

Pass ipv6_args to run_tcp() in the IPv6 block.

Run the original and fixed zero-argument scripts with a stubbed
namespace driver recording the arguments. Only the fourth of the six
calls changes, from the IPv4 to the IPv6 TCP command. The other five
calls are unchanged. This checks dispatch, not benchmark performance;
the actual network benchmark was not run.

The issue was identified during data-driven white-box reconciliation
of structured protocol data with open-source code using AI. ChatGPT
assisted with source review, the fix, the changelog and the isolated
dispatch test.

Fixes: e87f53b4fab7 ("selftests: add some benchmark for UDP GRO")
Signed-off-by: Qipeng Ding <goodmandqp@gmail.com>
---
 tools/testing/selftests/net/udpgro_bench.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/udpgro_bench.sh b/tools/testing/selftests/net/udpgro_bench.sh
index 54fa482..2efc1cd 100755
--- a/tools/testing/selftests/net/udpgro_bench.sh
+++ b/tools/testing/selftests/net/udpgro_bench.sh
@@ -79,7 +79,7 @@ run_all() {
 	run_udp "${ipv4_args}"
 
 	echo "ipv6"
-	run_tcp "${ipv4_args}"
+	run_tcp "${ipv6_args}"
 	run_udp "${ipv6_args}"
 }
 
-- 
2.55.0.windows.3

