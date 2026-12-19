Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671894;
	b=Y/aWYCIWx84DQ4BMVeCHOV+m3rL2rpwApDoPRMOZt/6f6EUuU8OuIdZTqzWnh8SQ6Ba+
	 Z2JWrmMfdb5h/sVOR8emO68as9LsL7kiLLnVV/bremnJATB+4JThAvXZbt9+UQRF3NYtK
	 HuHN4Bb0YStm/OFZoRTbgwYv2e89X4w7O/Vix5y/fSXfaV6H/7UJwrX01bd58tse1t1FF
	 9qRjv83R2QnGnKUi5ybAdItOUqsr3niRy4181ytf4GXkMpI2I76Xo8NZCqFik5D7C1N+R
	 HgnYc/Gdk6WJv+bhqTTC1R9JXdKPTNKCKU6AI5xjDZQ0PgRn/510NfSMXmq1cGiBPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671894;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ak+uczncC1EHgIZc/rPEWGLGqWWS6UqMnfQQiKLWVko=;
	b=PgLWAzpGNuBrOvFm0TQklz8p/i0QJxg/yhFsMnTzPT2p8fnnH0poVohOMyQqkWsscU8O
	 AgdiUz0uLec+qQRSo+8OV+zpWS0VBK3gPYdol5jir0prAl2rOdAtbIrToEe9dmnOIlvQ2
	 Ob7237R/L91N6kQGadtV6kL3FalK4UfsIjeZ6gcLSWZRqdlvi7yO660dSWC9Hy7Wks+11
	 WMRU9E6QgHtn51fJSDPuF+l5z/yLs7a9qpZPSk7AFrFyxpRiRtG7AUOU/gInwtPfi5UJl
	 j8wSVizvl4Xhyfv+mngrnorc9D8iH/TTbN1hnpvIfKrJnBmeh6XC/wu4HPvoVCWECDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=CaSWanXk;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFEF606A337;
	Sat, 19 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BFEF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=CaSWanXk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797671885;
	bh=ZEgOVMXwBmXcsnx4TzSO5RccGFcYQIMSejYqzyFdtTM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CaSWanXkiBELkIdo98wjMH+v7C12t/sWwRu7EZB7wN4Op9n1K5Agh7cy3Zj7MLbHF
	 cUDNQzWNyUXRXHxYHGifyQS5hNujdpZwSnDMbuagmpzRdfbP0AldtbQUxI0hj/5+na
	 Wypk5xeTaGSwLUfIXCpqfatJQk3H/wc6pQDJKd+0=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 10:17:41 +0100
Subject: [PATCH v2 3/5] selftests: vDSO: vdso_test_abi: Drop the getres
 syscall comparisons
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
Message-Id: <20261219-vdso-selftests-alarmtimer-v2-3-294747da23f0@weissschuh.net>
References: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
In-Reply-To: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, Andrey Zakharov <dedemorow@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671884; l=3255;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=ZEgOVMXwBmXcsnx4TzSO5RccGFcYQIMSejYqzyFdtTM=;
 b=6XW5MEjBShEp+6KLL4UjS5beeGqKuxsFh49ncGnn9+8ro20gH1LI3jTSITKDmhi8uTCohEVBN
 jSYL3DWbcbpBlG9QfIypdqF0xwnISeWpzGjJxF42uOwVkC1w6UCqR8d
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

It is not vdso_test_abi's task to ensure the consistency between the
syscall and vDSO paths. For this vdso_test_correctness exists.

Drop the out-of-place checks.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 42 ++++------------------------
 1 file changed, 6 insertions(+), 36 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/selftests/vDSO/vdso_test_abi.c
index 3e4eea19cd50..4c8ff499e6bb 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -177,8 +177,6 @@ static void vdso_test_time(void)
 
 static void vdso_test_clock_getres(clockid_t clk_id)
 {
-	int clock_getres_fail = 0;
-
 	/* Find clock_getres. */
 	vdso_clock_getres_t vdso_clock_getres =
 		(vdso_clock_getres_t)vdso_sym(version, name[3]);
@@ -190,29 +188,16 @@ static void vdso_test_clock_getres(clockid_t clk_id)
 		return;
 	}
 
-	struct timespec ts, sys_ts;
+	struct timespec ts;
 	long ret = VDSO_CALL(vdso_clock_getres, 2, clk_id, &ts);
 
 	if (ret == 0) {
 		ksft_print_msg("The vdso resolution is %lld %lld\n",
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
-	} else {
-		clock_getres_fail++;
-	}
-
-	ret = syscall(__NR_clock_getres, clk_id, &sys_ts);
-
-	ksft_print_msg("The syscall resolution is %lld %lld\n",
-			(long long)sys_ts.tv_sec, (long long)sys_ts.tv_nsec);
-
-	if ((sys_ts.tv_sec != ts.tv_sec) || (sys_ts.tv_nsec != ts.tv_nsec))
-		clock_getres_fail++;
-
-	if (clock_getres_fail > 0) {
-		ksft_test_result_fail("%s %s\n", name[3],
+		ksft_test_result_pass("%s %s\n", name[3],
 				      vdso_clock_name[clk_id]);
 	} else {
-		ksft_test_result_pass("%s %s\n", name[3],
+		ksft_test_result_fail("%s %s\n", name[3],
 				      vdso_clock_name[clk_id]);
 	}
 }
@@ -220,8 +205,6 @@ static void vdso_test_clock_getres(clockid_t clk_id)
 #ifdef __NR_clock_getres_time64
 static void vdso_test_clock_getres_time64(clockid_t clk_id)
 {
-	int clock_getres_fail = 0;
-
 	/* Find clock_getres. */
 	vdso_clock_getres_time64_t vdso_clock_getres_time64 =
 		(vdso_clock_getres_time64_t)vdso_sym(version, name[7]);
@@ -233,29 +216,16 @@ static void vdso_test_clock_getres_time64(clockid_t clk_id)
 		return;
 	}
 
-	struct vdso_timespec64 ts, sys_ts;
+	struct vdso_timespec64 ts;
 	long ret = VDSO_CALL(vdso_clock_getres_time64, 2, clk_id, &ts);
 
 	if (ret == 0) {
 		ksft_print_msg("The vdso resolution is %lld %lld\n",
 			       (long long)ts.tv_sec, (long long)ts.tv_nsec);
-	} else {
-		clock_getres_fail++;
-	}
-
-	ret = syscall(__NR_clock_getres_time64, clk_id, &sys_ts);
-
-	ksft_print_msg("The syscall resolution is %lld %lld\n",
-			(long long)sys_ts.tv_sec, (long long)sys_ts.tv_nsec);
-
-	if ((sys_ts.tv_sec != ts.tv_sec) || (sys_ts.tv_nsec != ts.tv_nsec))
-		clock_getres_fail++;
-
-	if (clock_getres_fail > 0) {
-		ksft_test_result_fail("%s %s\n", name[7],
+		ksft_test_result_pass("%s %s\n", name[7],
 				      vdso_clock_name[clk_id]);
 	} else {
-		ksft_test_result_pass("%s %s\n", name[7],
+		ksft_test_result_fail("%s %s\n", name[7],
 				      vdso_clock_name[clk_id]);
 	}
 }

-- 
2.56.1

