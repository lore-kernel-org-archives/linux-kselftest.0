Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481277;
	b=4NGZKkkiPXpZGeMFq4zETxLDJqNig/e8SU5ljI9kL5/vqiEQHM4gWgNcuKKO8sXvi28y
	 gcVexgFkYXcxz8q4mZ5hEdVci+pvQSboccTykKgTY9Qyc4RCRPpfQIRN9QEz5TFNc4DqD
	 o+p4mz6WyAlN2zaQPejMPYc9jYX9W0rxt4ecTDw1oFAFq2pqHYgQbqVVraYvTmdS2snBZ
	 3dV97bKugTIYqF9H3gxcRh5cKTYK68AKsP/l00xkgodbP9z+mS4h+SXhPWlfNvzfN+wnW
	 EcT5CYLT6MO2rdrKi96P6pxq9c4BMHLuYSxcs8xqsCQ8LM+0uTUGOlqp3pPHHweXoIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481277;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=41wbPNqjbHI2Q7OXnwj71yTVzBZ7XJjC56Yc6im6FL4=;
	b=vzoqFckVSguUMN3S63YhmPcQt87TbkuGi4GcTKjLZMyTobg3ZxDrM/uc93EgxHSCcsX4
	 CiM3YAOXuOASvJRrhKdyYcv4bSAo9Kn5/smPcJTts3IsfhOe1RykNF4YwqZ5xicXYQ+yp
	 WCBdy6LZb6fvXsyoGMxjAwcozCt5qNb19vYuLZCag53NVkfNJdXCe74IUrjdB1Vyw68cK
	 J2cBls8kWHyOnlvyPcm55QeXIPjiBi86h20vD7rBhDJoSrexvi29fZguvxm2Uu7ugrfCg
	 LwZj8ZdaT8Gr8XYbcnRqQ34ycz9bj3BhlvaWENqAAIy5lcOYCBKLgpDsifqFfSMACBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=XX096YG1;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEC7606A322;
	Sat,  5 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEC7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=XX096YG1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796481273;
	bh=HMZsqIGe23N1N9avAUvRdy7ISJTMKqx/I3VMoARmu5o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XX096YG1X1dOevnXMLWKY17oKeGun06W+h9cnf4riAGXbhUcwPcFQFAEMkASuqSl5
	 yxSbISOvOClZ3Px2VnkDiKWUsac+IBmZR7XWZR1GikhmYe0vo4LvOHHvYEYy5UEWo+
	 +JaWNIqt/T1NYV+pAaZjGkqkjaBYaL6pMVAOWIdE=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 05 Dec 2026 15:34:30 +0100
Subject: [PATCH 3/5] selftests: vDSO: vdso_test_abi: Drop the getres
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
Message-Id: <20261205-vdso-selftests-alarmtimer-v1-3-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481273; l=3424;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=HMZsqIGe23N1N9avAUvRdy7ISJTMKqx/I3VMoARmu5o=;
 b=PNLDComYb+sEHAs6laOKYNiAuofz2HaSJLVWdh+oND6rdf5y5OnWfFAypfHI8vPnPQgnw6B1G
 Ore3ZAGn9emARnNVzV8qv962WfYO9FW/JgxBWA/gb0VuLLtG4WqigIK
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

It is not vdso_test_abi's task to ensure the consistency between the
syscall and vDSO paths. For this vdso_test_correctness exists.

Drop the out-of-place checks.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/vDSO/vdso_test_abi.c | 43 ++++------------------------
 1 file changed, 6 insertions(+), 37 deletions(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_abi.c b/tools/testing/selftests/vDSO/vdso_test_abi.c
index 3e4eea19cd50..7c0f79f64733 100644
--- a/tools/testing/selftests/vDSO/vdso_test_abi.c
+++ b/tools/testing/selftests/vDSO/vdso_test_abi.c
@@ -16,7 +16,6 @@
 #include <sys/time.h>
 #define _GNU_SOURCE
 #include <unistd.h>
-#include <sys/syscall.h>
 
 #include "kselftest.h"
 #include "vdso_config.h"
@@ -177,8 +176,6 @@ static void vdso_test_time(void)
 
 static void vdso_test_clock_getres(clockid_t clk_id)
 {
-	int clock_getres_fail = 0;
-
 	/* Find clock_getres. */
 	vdso_clock_getres_t vdso_clock_getres =
 		(vdso_clock_getres_t)vdso_sym(version, name[3]);
@@ -190,29 +187,16 @@ static void vdso_test_clock_getres(clockid_t clk_id)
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
@@ -220,8 +204,6 @@ static void vdso_test_clock_getres(clockid_t clk_id)
 #ifdef __NR_clock_getres_time64
 static void vdso_test_clock_getres_time64(clockid_t clk_id)
 {
-	int clock_getres_fail = 0;
-
 	/* Find clock_getres. */
 	vdso_clock_getres_time64_t vdso_clock_getres_time64 =
 		(vdso_clock_getres_time64_t)vdso_sym(version, name[7]);
@@ -233,29 +215,16 @@ static void vdso_test_clock_getres_time64(clockid_t clk_id)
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

