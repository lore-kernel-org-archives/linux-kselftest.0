Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671894;
	b=qEZYSEwKjgV4AVGcbxYi8SVtKLXmc7y2iABZiRQPmcepWzW3QAbDDBxhmMtPeQ9rmK4u
	 VXCOA3VjVzvOBLNiiAFs0Mpgt7eG/PoXuU5q5qjSqW3Of56qovt1bi/SlbEm7fepk4huX
	 8VqMY1J5UrRaBQ4qnfzLiWaJakaX2SUM2VoiWHaF2rMS/MdS2Ztf+J33IJsTxBqMm5iBW
	 9HR8YtSnXtJWMwUBp0U0X7fxSIK6dllIToG4j5TawcM2crP3iDf6FYALx7sXuIuSLZCI2
	 7rgeIsDFvCIpfspQwvGKD6OS9VZ9xFGpioby+TK+mGupkG+9fapxm8kPJOHf617Tssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671894;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eHv0+hDQstTMrH6/u8DU7ymcxR43PZ9uScvE6fBIAQw=;
	b=t7kKLXGhDf7bK+6OVFhla7LG+IsIgPHvPmscGBKpqDXaPYFR333tj1fNZIjjrTAUnzBd
	 9eJEmNnZouvcIS/QD+p7ukxakSim8gPayj8b+tXA2HQ4KeTsBSWDLh00Fv35mtd6OVQqM
	 Zzlwa7VxXviUqZga+lfeUsyp6OyCcOFV792kHF0r/keHEtB5ydQfi9yNaq0HZVDD9VepA
	 /bcjKTZ0+QZBKJCNVowLsd12eJ9rfh5UcKoHvZ24dCPGbwouF4Oe1jAfChajZkbv0e1G8
	 y3WjBHoacgts+v4yNPzGVcdA/6Tzp7xlxVNNWqUBa38TbtP7gwVM/z6Ee4VTKxMFEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=S3r5JP1F;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDBD606A332;
	Sat, 19 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDBD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=S3r5JP1F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797671885;
	bh=wjR2bemsCrBTaEb+5D7sKOREGkRAiqdjcAvv9ME18aY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=S3r5JP1FzjqO6GwmTJrTqqA+Vl5k2Bb8xZ5VgCsq7L7rfurqCVXY/H+1EbQTVl/b1
	 rJ3sHdQaenD79fu3i06DkBZovdla17Hs1+RGwSPg0S7OfgJ9EoWTSnk9OV0XR2Gddc
	 3QOk6/WPs5Lxx8R/6oaSB/xAIh0K6Ce/VVG2lSIo=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 10:17:39 +0100
Subject: [PATCH v2 1/5] selftests: vDSO: vdso_test_abi: Split out the alarm
 clock handling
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
Message-Id: <20261219-vdso-selftests-alarmtimer-v2-1-294747da23f0@weissschuh.net>
References: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
In-Reply-To: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, Andrey Zakharov <dedemorow@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671884; l=1845;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=wjR2bemsCrBTaEb+5D7sKOREGkRAiqdjcAvv9ME18aY=;
 b=efKM4yQx4ROalcO2nGZ+1tKpuV3f2NtXVevZ8gKKF5BZvxqYxS00C8I8YeNPr+ttdG+EOOi1e
 HaJLjpIj/N/Bh6FABfK/t7Y87bIvSr5o/qn9HrqNmJlhobWrW0urk3i
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

It is going to be reused in more places.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 39 +++++++++++++++-------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/selftests/vDSO/vdso_test_abi.c
index b98ede039151..18073f83ac27 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -78,6 +78,26 @@ static void vdso_test_gettimeofday(void)
 	}
 }
 
+static void vdso_test_fail_skip(const char *func, clockid_t clk_id, const char *clk_name, int ret)
+{
+	switch (clk_id) {
+	case CLOCK_REALTIME_ALARM:
+	case CLOCK_BOOTTIME_ALARM:
+		/*
+		 * If no RTC device available or disabled in Kconfig
+		 * the syscall fallback returns -EINVAL.
+		 */
+		if (ret == -EINVAL) {
+			ksft_test_result_skip("%s %s\n", func, clk_name);
+			return;
+		}
+
+		/* fallthrough; */
+	default:
+		ksft_test_result_fail("%s %s\n", func, clk_name);
+	}
+}
+
 static void vdso_test_clock_gettime64(clockid_t clk_id)
 {
 	/* Find clock_gettime64. */
@@ -129,24 +149,7 @@ static void vdso_test_clock_gettime(clockid_t clk_id)
 		return;
 	}
 
-	switch (clk_id) {
-	case CLOCK_REALTIME_ALARM:
-	case CLOCK_BOOTTIME_ALARM:
-		/*
-		 * If no RTC device available or disabled in Kconfig
-		 * the syscall fallback returns -EINVAL.
-		 */
-		if (ret == -EINVAL) {
-			ksft_test_result_skip("%s %s\n", name[1],
-					      vdso_clock_name[clk_id]);
-			return;
-		}
-
-		/* fallthrough; */
-	default:
-		ksft_test_result_fail("%s %s\n", name[1],
-				      vdso_clock_name[clk_id]);
-	}
+	vdso_test_fail_skip(name[1], clk_id, vdso_clock_name[clk_id], ret);
 }
 
 static void vdso_test_time(void)

-- 
2.56.1

