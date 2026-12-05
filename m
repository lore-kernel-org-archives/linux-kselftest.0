Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481276;
	b=K7UUWZHThBqyzgzSXDRudXe2GAa9P8b1yvqmCrsoncU5pYu4wF5maC6uBcgc6aA1M1Oj
	 eAyDPrHMGg30t1m8trZWLhWXFXC05iaZZRgJCNaeLZ7/qc8RSFlVnmw5c4XQuh0sRir0L
	 /s4znYtx8QmIC0qn+RzMWIwFMlyYPF5Q5Jb/A4uzsfACqVItnlnpkPv/xvYsUpd19vgk1
	 UldkKVWPTcEwB0B+CAJSlEnbITOCP/UvuMv79SQ6UiYziHYBEcJ4GvUg1Oi0FnnGtb/ih
	 ySC9SIaXWIiiRAHXL+L8GSC1MNS7Efpqfw4kisuq6x5GtBaeYMRiO7wpxLui+GyV/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481276;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6+y7NO3wXkWe1SL+LofbVcWYjTQLR4r4+k8PiffBHQk=;
	b=ov9WDVY0/ZL8xPmkJE40PI66u5esybLQW22RhyyBLlzJ5T2Mg7unAQ9RKA0td3xYuZZ5
	 gpjYOQv2gQni3RCJ89LYc+kNWCBPBKnPbbeQ41Rrv7s3an74xwnd33Hd+hIDW0iIc/hDV
	 IvcjmTn5NFfxj/tjBeSNiSmrbjeENFVbhvGQJSkaBMrcqUXaN8xGYQVJu/VScqj2RYYgo
	 23SoDkylvktIKnrTvx9AhkRG91FquvPaVakuVZtE4CNJ7YV5gz6Gi6JOeVMKl2gQ/rQdf
	 yY784QTI9uVobkGqLxJruAkifz80YPPhrjrytFnbvpYxxmLXwLT0yZkEBJkApRrHkkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=MDL9B6YH;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF86606A32F;
	Sat,  5 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=MDL9B6YH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796481273;
	bh=g888vSvmLpskITQLU/P45Om8Q2b9rJIu3AE1WlO2MLQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MDL9B6YHMvPwbkAovrAQMh6BRUi65lq1lN2JpVgE7q57q2LFTC9evc5EquNmIfCrK
	 1AaMLYKgh4DiaZSw/nLiE42Zk+R42NQ2+tA/pmtjcYA2L/5Kt485vkVU2Jo8dNV26k
	 /BEPYGpsqB4+SyIR00MQiVsfRlbNtO2JG2xWh/IA=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 05 Dec 2026 15:34:29 +0100
Subject: [PATCH 2/5] selftests: vDSO: vdso_test_abi: Handle unavailable
 alarmclocks in clock_gettime64()
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-vdso-selftests-alarmtimer-v1-2-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481273; l=1097;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=g888vSvmLpskITQLU/P45Om8Q2b9rJIu3AE1WlO2MLQ=;
 b=68Z3ZmEBI+nCObxnRwTrwvm8DppDayAvC2xOUNaDQNzZRkDZSSs1twh5+AaKgVrYSGfOMLY65
 rUR2eGjyP6HBhdlySfYsnyC3zSt3NByq25h/NtMPnNh3wwdm9RHG8yz
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

An unavailable alarmclock will return EINVAL. Use the test result helper
to skip the test in this case.

Fixes: befb4225588c ("selftests: vDSO: vdso_test_abi: Also test ALARM clocks")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/selftests/vDSO/vdso_test_abi.c
index 18073f83ac27..3e4eea19cd50 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -119,10 +119,10 @@ static void vdso_test_clock_gettime64(clockid_t clk_id)
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
 		ksft_test_result_pass("%s %s\n", name[5],
 				      vdso_clock_name[clk_id]);
-	} else {
-		ksft_test_result_fail("%s %s\n", name[5],
-				      vdso_clock_name[clk_id]);
+		return;
 	}
+
+	vdso_test_fail_skip(name[5], clk_id, vdso_clock_name[clk_id], ret);
 }
 
 static void vdso_test_clock_gettime(clockid_t clk_id)

-- 
2.56.1

