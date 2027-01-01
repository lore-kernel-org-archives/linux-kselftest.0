Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836746;
	b=1Wt83GOHKejZKFh5V/ETS244zu9edSGPmnAoXenqB2n36fElHJmRUUyYKRYPhEYObNrO
	 yvYihuzappjNmcygB/E/NUBgfwzrb4wRczZynTfSdW9gSId4Z+gQHpQk9ZLfEqEvekIpg
	 vYGJjDQ7zVzzYxpN9j+JXMGTBxq+HQNkJ6zNNWpwfXa9dQBtfgCGcCpjOp5EmZD54qW+3
	 tGW0PMmr/NXTrKNRRHgC8sPkABeM/Pg1a21j0hUNPoxKdtT7l51xFEFcUZQfstPTucj/N
	 BbGRMK+kb34JzN51qlgXLuCS/m6r3X4Lo68hfbLfEXMdWHorqcFROOC4GdSnXxDe3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836746;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=hc+H+nv5PEYyM6ivBARAMesKEThEAJ2z6i2e5Ii/liM=;
	b=j0t2qBs66AIg1QONRTdID/EHH1uGsQab/Ah9xzj/0JPKL3bNRbsIvLt1+o7MiYCvUSvn
	 nOD2Ym98sOGHz/rwpLP7dR4HqSGEE6GsylgFq37uRNp5j31T2sdCY/VvkvIKeJ8ja6f6j
	 2PWtYVtVWKmTOyOrZ0ZwPBcuUpj5Fp+9YGPK7p8hyuw9uv1Vzy27Ahad/HMzVgnl7nmJq
	 OMahv75g1U0nms6H+wuSzuUkE7irpOlJ9VfHqCYZVq7SmUBIYApt5GCSgcGbxhW8kh7fg
	 w9A8i0WrfrH6M1ga3RUhptOZNy4laZ78oVNTYPM3WtoItzHJdvMWBrmuIMqdsta7Dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=PrMZgtOJ;
	arc=none smtp.remote-ip=104.207.68.14
Received: from out-93wp-a14.jellyfish.systems (out-93wp-a14.jellyfish.systems [104.207.68.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CB4606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 20:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34CB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=PrMZgtOJ
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1GFy537Tz8sWP;
	Fri, 01 Jan 2027 20:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798836728;
	bh=hc+H+nv5PEYyM6ivBARAMesKEThEAJ2z6i2e5Ii/liM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PrMZgtOJUVeQZLV2re/pFbLZfcKfWOWU8CzpeQzLWDbfgRR+sD1/4C4egFJS/AmOM
	 FaC4mxIYzaTBnhWuUQ9wjcS4Xq1uoiGQVtiNF3mbjsm71PLKmK/ApZQpK4cFnORoNt
	 vWB/pqvh2urV6duBl1tWfsYdFHwVmysaAnRiw90h6j28lJ/f87ZKB+UFstj+Or7khv
	 xmk5bLBGyajM2dusx7s3LzY/rEZPhjISqEWIGy1FLwjqvOvJmrs5f8Qa57/hQhLxcx
	 XLDle0ToR+qUDuUzElk7D8E9E2DvLOg6ax60I1oONRow7UmQ7Bf+/89LQbIdHUqQmP
	 wLZUt/1dFLWhg==
From: Tianyi Chen <hi@tychen.cc>
To: Shuah Khan <shuah@kernel.org>
Cc: Tianyi Chen <hi@tychen.cc>,
	linux-kselftest@vger.kernel.org,
	Petteri Aimonen <jpa@git.mail.kapsi.fi>
Subject: [PATCH v1 1/2] selftests/fpu: Reopen the debugfs file for each FPU setting
Date: Sat,  2 Jan 2027 05:51:48 +0900
Message-ID: <20270101205149.427665-2-hi@tychen.cc>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101205149.427665-1-hi@tychen.cc>
References: <20270101205149.427665-1-hi@tychen.cc>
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
X-Envelope-From: hi@tychen.cc

The three reads in test_fpu return '1', a newline and EOF. Only the
first calls test_fpu_get(), so neither change to the FPU state gets
tested.

Open the file for each setting and check for '1'. Use KSFT_FAIL for
all failures. The old exit codes 2 and 4 made kselftest report a
read error as XFAIL or SKIP.

Fixes: 4185b3b92792 ("selftests/fpu: Add an FPU selftest")
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
 tools/testing/selftests/fpu/test_fpu.c | 58 +++++++++++++-------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/tools/testing/selftests/fpu/test_fpu.c b/tools/testing/selftests/fpu/test_fpu.c
index 200238522..074d67778 100644
--- a/tools/testing/selftests/fpu/test_fpu.c
+++ b/tools/testing/selftests/fpu/test_fpu.c
@@ -7,39 +7,44 @@
 
 #define _GNU_SOURCE
 #include <stdio.h>
+#include <err.h>
 #include <errno.h>
-#include <string.h>
 #include <fenv.h>
 #include <unistd.h>
 #include <fcntl.h>
 
-const char *test_fpu_path = "/sys/kernel/debug/selftest_helpers/test_fpu";
+#include "../kselftest.h"
 
-int main(void)
+/* Reading again on the same fd just consumes the rest of "1\n". */
+static void run_test(const char *mode, bool first)
 {
-	char dummy[1];
-	int fd = open(test_fpu_path, O_RDONLY);
+	const char *path = "/sys/kernel/debug/selftest_helpers/test_fpu";
+	int fd = open(path, O_RDONLY);
+	ssize_t n;
+	char val;
 
 	if (fd < 0) {
-		printf("[SKIP]\tcan't access %s: %s\n",
-		       test_fpu_path, strerror(errno));
-		return 0;
+		if (first && (errno == ENOENT || errno == EACCES || errno == EPERM))
+			err(KSFT_SKIP, "[SKIP] %s", path);
+		err(KSFT_FAIL, "[FAIL] %s", path);
 	}
 
-	if (read(fd, dummy, 1) < 0) {
-		printf("[FAIL]\taccess with default rounding mode failed\n");
-		return 1;
-	}
+	n = read(fd, &val, 1);
+	if (n < 0)
+		err(KSFT_FAIL, "[FAIL] read with %s", mode);
+	close(fd);
+	if (n != 1 || val != '1')
+		errx(KSFT_FAIL, "[FAIL] expected '1' with %s", mode);
+}
+
+int main(void)
+{
+	run_test("default rounding mode", true);
 
 	fesetround(FE_DOWNWARD);
-	if (read(fd, dummy, 1) < 0) {
-		printf("[FAIL]\taccess with downward rounding mode failed\n");
-		return 2;
-	}
-	if (fegetround() != FE_DOWNWARD) {
-		printf("[FAIL]\tusermode rounding mode clobbered\n");
-		return 3;
-	}
+	run_test("downward rounding mode", false);
+	if (fegetround() != FE_DOWNWARD)
+		errx(KSFT_FAIL, "[FAIL] usermode rounding mode clobbered");
 
 	/* Note: the tests up to this point are quite safe and will only return
 	 * an error. But the exception mask setting can cause misbehaving kernel
@@ -47,15 +52,10 @@ int main(void)
 	 */
 	feclearexcept(FE_ALL_EXCEPT);
 	feenableexcept(FE_ALL_EXCEPT);
-	if (read(fd, dummy, 1) < 0) {
-		printf("[FAIL]\taccess with fpu exceptions unmasked failed\n");
-		return 4;
-	}
-	if (fegetexcept() != FE_ALL_EXCEPT) {
-		printf("[FAIL]\tusermode fpu exception mask clobbered\n");
-		return 5;
-	}
+	run_test("FPU exceptions unmasked", false);
+	if (fegetexcept() != FE_ALL_EXCEPT)
+		errx(KSFT_FAIL, "[FAIL] usermode fpu exception mask clobbered");
 
 	printf("[OK]\ttest_fpu\n");
-	return 0;
+	return KSFT_PASS;
 }
-- 
2.98.0

