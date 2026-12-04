Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416224;
	b=z6OGnEwQLPjrsgy5CupvfYka2YSsihoVZ0bFNqNlgQuyTeTT7hGyP5VFVmS9eoPbUdSw
	 PFwwYJJR1zxQKspxXrXv20ho0nHwfoRhEL0fWkgiIN4MH2iFoXLj7tSslFakuS3AVMfQH
	 g7LYEChzWn86r46eEB/pPvZYfaVWztPYMtnABF2jw5sueK38WCRSwKozNeNOPo1/NKDFh
	 SZm5b6NP7PM2t4cHfnYLpiC1FMiGyLH72uC163BDttYRTDxsEoGRqon96LqXzsLOXiFh/
	 15rCFxLyBHWsBj7xw5ZNkt4OCOfkEtTWqdM/dsg+9wjEhRryVfuEeRHOBraqAeLY08g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=otd4bTQ5FpMtWZy+eMHizNTtqPlY9crhxEwL9Dq1Es8=;
	b=llC8MPWEKzJ9MZ9ORqlUOdKlZi7vQrT8ori5uoq0r27DqoPMNsqXxGYjcTadgfFvYSfx
	 MZKs/8qGVUzGFYt89jf02lrp1h+7JX/jDnW6/ghTFlug4ZbGT3lJRbLxNZ2gVzYK/siDy
	 JcUx5jZ7uWbfvVyPIoGSQQ3DtIKQc2FYILhcFbmw7YYDgkbU4KPDi1L2xoUCn5Iwr8huf
	 QoPJQRcDhtoKelZhhuhIG2oUQD1bSY+mcxCOTZEzUyyPgaIgPFs0UMc20YSKhbWEuWOrO
	 B+hcpVAd98PgREi+iIEqtP2xAWb0/TW3YDEg2o7A1LwbN+3o2OKbCgkXIBycqAp+Iaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gjBc0/4w";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AFA606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 20:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjBc0/4w
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so9718545e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 12:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416222; x=1797021022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otd4bTQ5FpMtWZy+eMHizNTtqPlY9crhxEwL9Dq1Es8=;
        b=gjBc0/4wJLfcfGPWNXXi5/kNY9dvqrnncKK8iBbWlGBj8iflze4ZdeBGq4Rd1ZROGu
         d+R8vWE0tDd9cH/R6U7jHgR6E6hf14UdrbcoZSdJAO/nwmMhTLFw7hBg5lJk86QrNDqT
         ghmqXKBnHdenJopoq+i9/e6kBUftWRcK8uJ/InmG+Onh+achGPEzhfSVgBF4uSJ4d3rn
         MGTgAb8/PAeMifboebRPNJYGtLG1vlzEcsfw8PK2H9gZwcqjRZBe3A/3e4f18vdQ/9lv
         i0E1fQL4303fpm/cJa4nWcrrUZ36oUmZBKiWwvVujeN3GzLxKh5a3FKblgU0S/WLbVRO
         lUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416222; x=1797021022;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=otd4bTQ5FpMtWZy+eMHizNTtqPlY9crhxEwL9Dq1Es8=;
        b=vLJV3pUzO4xiNho/IeBr/PW/sToX4/Emq/xlVM2y7tsnIV6BB91uyAAvUZLRiqUv0Z
         ke963t2gt3IvbyPOFRpascPdsdG69hNI2kBYMsNjaa+cfZZAISgpdE8A+AKpOTVtf/gb
         nzCPxhCIQSvrUxvOFQm7Fddm8FcN9UBm+B+/jfn3ER6VhNR7Sgm4Dppl65TYSsz24mA/
         h1PJTqj9sOSMi97DDscw/1BaHaRzOKWVfESgAd3GGPrEL2NIYb1SYvYnG8xp0urWxE9f
         ztD2Yl0xO9YPzOweAQTa6TEI2wurzedWfrMvNRyxdnScKDZfuSmsbGBXSRg1OCC07def
         7KVA==
X-Forwarded-Encrypted: i=1; AL+hErH+QbknZTZb8MwTHkUkbaYPV9bH9tt7Q+UQC3m8c5Rsyv2WdjQiyg7+me4UoM9QZq3ExBTUphfUWQyRFun4M30=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y77FW53dmvOL7PYZvKgwd0N7j9XGKpawa5YZDiwUYo+ybJF5G
	rWF5FqrsAxXcTRYzDxIC7BwF/yIHzV7axMG/S/afchDUqaaVoho+LDbm
X-Gm-Gg: AZFdTZcxB9jjMamjTB/izuhVeJopH490rNitg7F+UNqQ1wlQ38+Dd8qxKEGAApdq6Xm
	g2Gpfe1snzqpW200vZ8Lz3XGzdY+JPC/QMkcFk7I0CAm1Scp5ON4m7iAPOA3880GAHxhj6AlUja
	Sv9EZFhgS/8OS91/DGqLq3kOJZiCXCp4fRzgUmK9/Fxi8Dvkz3paEZgVldiiJbGGCRWixqDRttK
	jB6/63yiiUj37wrpJlKIGRQTFFBVKs98aiNBSxLXJ+2m8VTEOB7CCDPQqt6Sa3OIELH7Jt6tmiG
	biZkhkIAW/ASV6fQX3AM9ICpZ4C1eoQWe7Kt9JkxQzi704mdDl7/DSmLDuopWJR82VFgDfcHrvH
	Z/ffXeNe8K/CywTEK0may1Ul3vL5qnCaz3qXr8xBRo2oH2simvyFr5GoNoCgr6zjvh6iOIFlwqz
	d/cAG02TBDBZZIqCbBc7BpbYUQF64LIYEihZLdT56pQPAQuJ/2M9eS7IGTK5V2jddRvfEI8L1vN
	OA/HI+ZhN4i7ZiQeR8D9nVd6H0x57exDcK5tPfItOybfp30PBw9wgEIM1UY2BbwU2CI0jIvfam7
	3DdH/ujmlRfl8/oXc77zk2lsYw3c1SBUUM9OTCA6hDPY49RwPNaoDcp3+3DD1+0345goP/LQcDB
	qFk7Q8HJsCRvetB+N
X-Received: by 2002:a05:600d:1c:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbeb8dda5emr47940515e9.23.1796416221919;
        Fri, 04 Dec 2026 12:30:21 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm195767905e9.2.2026.12.04.12.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:30:21 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
Subject: [PATCH v2] selftests: riscv: Handle a missing IMA_EXT_1 in which-cpus
Date: Fri,  4 Dec 2026 20:29:17 +0000
Message-ID: <20261204202918.1884856-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The which-cpus selftest started requiring IMA_EXT_1 when support for
that key was added. Older kernels that support WHICH_CPUS return -1
in the key field as specified. The assertion in the selftest then
aborts before it can run any of the seven checks.

Build the CPU filters from the extension keys that hwprobe recognizes.
Keep requiring BASE_BEHAVIOR and IMA_EXT_0. Omit an unknown optional
key wherever it appears in the list, and keep a recognized key even
when its bitmap is zero. Reuse those filters for the two positive
queries and complement the extension bitmaps for the negative query.

On two-CPU riscv64 QEMU guests, all seven checks pass on Linux 6.12.117
without IMA_EXT_1 and Linux 7.0.13 with it. Codex helped identify the
selftest regression, draft the change and commit message, and test it.

Fixes: 462a94fb8ae8 ("riscv: hwprobe: add support for RISCV_HWPROBE_KEY_IMA_EXT_1")
Reviewed-by: Clément Léger <clement.leger@linux.dev>
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
Changes since v1:
- Append recognized extension keys as they are probed, instead of
  shortening a fixed list. An unknown key can appear before a known one.
- Clarify that Fixes identifies the commit that introduced the selftest
  assertion. Both kernels returned the documented hwprobe results.
- Tested the ordering case by inserting an unknown key before IMA_EXT_0.
  Traced all three filter queries on 6.12.117 and 7.0.13. The supported
  keys after the missing key remained in each query.

v1: https://lore.kernel.org/r/20261204124130.1830295-1-christian.sagstetter@gmail.com/
Review: https://lore.kernel.org/r/d504117f-c34e-4963-9e5f-6a191ab73dbd@linux.dev/

 .../selftests/riscv/hwprobe/which-cpus.c      | 57 ++++++++++---------
 1 file changed, 31 insertions(+), 26 deletions(-)

diff --git a/tools/testing/selftests/riscv/hwprobe/which-cpus.c b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
index 587feb198..66d6e2512 100644
--- a/tools/testing/selftests/riscv/hwprobe/which-cpus.c
+++ b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
@@ -83,9 +83,16 @@ static void do_which_cpus(int argc, char **argv, cpu_set_t *cpus)
 
 int main(int argc, char **argv)
 {
-	struct riscv_hwprobe pairs[3];
+	static const __s64 ext_keys[] = {
+		RISCV_HWPROBE_KEY_IMA_EXT_0,
+		RISCV_HWPROBE_KEY_IMA_EXT_1,
+	};
+	struct riscv_hwprobe filters[1 + ARRAY_SIZE(ext_keys)] = {
+		{ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR },
+	};
+	size_t nr_filters = 1;
+	struct riscv_hwprobe pairs[2];
 	cpu_set_t cpus_aff, cpus;
-	__u64 ext0_all, ext1_all;
 	long rc;
 
 	rc = sched_getaffinity(0, sizeof(cpu_set_t), &cpus_aff);
@@ -102,20 +109,22 @@ int main(int argc, char **argv)
 	ksft_print_header();
 	ksft_set_plan(7);
 
-	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, };
-	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
-	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_BASE_BEHAVIOR &&
-	       pairs[0].value == RISCV_HWPROBE_BASE_BEHAVIOR_IMA);
+	rc = riscv_hwprobe(filters, 1, 0, NULL, 0);
+	assert(rc == 0 && filters[0].key == RISCV_HWPROBE_KEY_BASE_BEHAVIOR &&
+	       filters[0].value == RISCV_HWPROBE_BASE_BEHAVIOR_IMA);
 
-	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, };
-	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
-	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_0);
-	ext0_all = pairs[0].value;
+	for (size_t i = 0; i < ARRAY_SIZE(ext_keys); i++) {
+		struct riscv_hwprobe pair = { .key = ext_keys[i] };
 
-	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, };
-	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
-	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
-	ext1_all = pairs[0].value;
+		rc = riscv_hwprobe(&pair, 1, 0, NULL, 0);
+		assert(rc == 0);
+		if (pair.key == -1 && ext_keys[i] != RISCV_HWPROBE_KEY_IMA_EXT_0) {
+			ksft_print_msg("Omitting unsupported extension key %lld\n", ext_keys[i]);
+			continue;
+		}
+		assert(pair.key == ext_keys[i]);
+		filters[nr_filters++] = pair;
+	}
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
 	CPU_ZERO(&cpus);
@@ -137,25 +146,21 @@ int main(int argc, char **argv)
 	rc = riscv_hwprobe(pairs, 2, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0, "duplicate keys\n");
 
-	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
-	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
-	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
 	CPU_ZERO(&cpus);
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(filters, nr_filters, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == sysconf(_SC_NPROCESSORS_ONLN), "set all cpus\n");
 
-	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
-	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
-	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
 	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(filters, nr_filters, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_EQUAL(&cpus, &cpus_aff), "set all affinity cpus\n");
 
-	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
-	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ~ext0_all, };
-	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ~ext1_all, };
+	for (size_t i = 1; i < nr_filters; i++)
+		filters[i].value = ~filters[i].value;
 	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(filters, nr_filters, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == 0, "clear all cpus\n");
 
 	ksft_finished();

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

