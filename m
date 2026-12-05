Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481276;
	b=n/9qPB4kyBUwu5Qqb1xv0R/IgzLG9gYl0bRAv7MKOr+ALg7NE1D1YX0xItqBhB7oOdHR
	 ZWzbR5V3vd8GiBAtipHsN04Oh0gel9do45cEe7voz5aO19xMx5bf6gf8YHlX1gEy7+eWH
	 H0sSdPLfPGiSw+htky38mcK6Op+CKEPA9jRP8tr6g4stfX2hYHMTv13ui6VKqmGgVBc9q
	 Tv8MJceMbs0076dEY+e7GAo6693pXt6oGYlezwOI01pRLZC2BkwCjMLac22krqyZvPuLl
	 zJ2ipi4ZtcxJHQK4w/Miqb3GZVLir3uJakGdpaEypxIZgYDsNlnFfn56eU/th+jFpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481276;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eHv0+hDQstTMrH6/u8DU7ymcxR43PZ9uScvE6fBIAQw=;
	b=fwMFhKCouMmZbJZpUVCi//00CE1Lanq3S5pC2Z94SPdPZ5Xx/2ii+cEBDrXDH0dVJipe
	 HW/Sknf8uZlGeMnu21c7ot45yHM1mqLWNGYJb8A3oLtHgsVrkdDhpysH4A4WwX9isblV4
	 xra1coF+gDNKq++GE2aozLaNzMtJKRvuTqGTbUWcLTTyK2TTfD5Ya88se8GnkfV+eUXIn
	 2XgkQmOBUuZexSsE9/TGrhMs854/jzya9KrscJ50E7ijKNTDLGkriDCceHxlgLFSt6mm0
	 f4nVVe6YcjIickShwqHIAFW2GMc+T/XT3fXoYoNt7cYNh0l59QhqZd74eezMYt5ihkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Sv5oRUAm;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96A4606A333;
	Sat,  5 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Sv5oRUAm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796481273;
	bh=wjR2bemsCrBTaEb+5D7sKOREGkRAiqdjcAvv9ME18aY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Sv5oRUAmzKWGsS0NbW+Cw3zRTlAdwuBNxfbu0JbNHeTve2Rlu9JuVI2hus+0vDBCM
	 qCUFsojb65vu6/INlprea0z4HG8p6+F3t7YYcVGEsP9a4rhInKu961q9y/7tBwa0cV
	 KqQQCXl/5FQjlhz/LT6Y8q8xRfmreNn79y2YMjgw=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 05 Dec 2026 15:34:28 +0100
Subject: [PATCH 1/5] selftests: vDSO: vdso_test_abi: Split out the alarm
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
Message-Id: <20261205-vdso-selftests-alarmtimer-v1-1-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481273; l=1845;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=wjR2bemsCrBTaEb+5D7sKOREGkRAiqdjcAvv9ME18aY=;
 b=01Ldhkbf6zhBXtEYfdJE8DFIKDSqwGiji23oF3F051guIygBamLn9x9KQJ28PWwhV4dskDRj6
 pHECEDYyoOsDp+CQH5te8dNkmm6I816nynX5jIH+teOIcD/CKc0AK09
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

