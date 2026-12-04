Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388167;
	b=fBxNhSe50KEHsgDpVmoRaMlvvYUcn/hSgSjyKdfGmSlAGaDVhOnqf8kyvX0wmhF4cntU
	 18cY0RVgN4FPHStxMttF5ykqNvwyRJpSLfwaWC+l+bj7pXrCwe1qIpXuY8wTpWg+EtSRD
	 2/AjTcEQt0PakvFDNFUdu3xuef3yycv7IU/kgGoOwi9pMlBk1DZ4kDI5BAuGrP31tk9UR
	 pmclhj5SZmC7sp8jv/Q7hUP5OFnXgeb76/kEsDX11JaAOh2kygniWIBgntRFXO7E2Z2y4
	 fmWuN5TAlBksF085FPSnr+SdO7otwVA28O6AQivMHf4T01EokMpQLW945lYxVNkcJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GsxF41E3DyGvSLkgYN9bwF9cdF4epFugC9ooHFz4uDc=;
	b=0nAG7lbzXpSb7+4Kn1/SSQyMsQk4sTNzH8keHeJW9flpGMd+gdOc6DHSwczpBh59nFIt
	 2TqDmMSnDRkNavREhgCy4zDFZV50zYiDSdufRSG9d+c/yOZGpWHtH5BYEvLLL13s4sEFY
	 6B4XmqNrVeWeLJeqKyBb+OQF5nobk6Gtso0128INIAI4CFt3J2JMINY3zyJpoDtRZtEBg
	 fxdepUc5xqwE3nKB6yiU3HV1mBGJX9lfWi7xL11IZk5riNtkojEOW837cL+iQ83+eMEep
	 u/XBobw6Ni53Yg0SK+Z6ieg8JUKdwkf/PshZB1Vp1Es0RhFrUqIO/SmYIV0Y4HbvnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fV/P5E+4";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A851F606A330
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 12:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A851F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fV/P5E+4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso8760185e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 04:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388165; x=1796992965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GsxF41E3DyGvSLkgYN9bwF9cdF4epFugC9ooHFz4uDc=;
        b=fV/P5E+4BG0TrXQlC63VSn+r7uM3+h1oJuUinIWJdBexh78HHKmr7y4DS8Tc+Maf7o
         e+xOJZX4qhTY6F8EOTqyoTEgQQDVufe1evVJNM8T/iMRz6ZuaOEccdCJ37RlqIWGXae3
         AhRjtfLmitRskFMTCOedR09AhSnK+Dy4qz123DdGB7fBKamdi+a12qqpHsQ+SnYalafW
         sR9xYT0tX/l/ouXMDX+eztsMPjvDojHHDCCBfUqDB+lIbLsQ4/WSQPkCzK8Me4Ma5NLN
         X2z5UYKplPdlpTJJxyie+tgHS9dLn6uHXcDuezCh1+7YiMOdiPXiu6LadSqfYr+DID76
         WwnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388165; x=1796992965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GsxF41E3DyGvSLkgYN9bwF9cdF4epFugC9ooHFz4uDc=;
        b=U2izfU+9r8Rwtq6Rll3Z/ubweLFCBM0C5NX3O5bVkJiexmaMnlVJ2jKf0989J77ldZ
         9zA7xWnSD8wTbF9Avvs/ot3p54UTvA/giTlLFjLaVMnKik87e4Y1MdYVo6LAPQ7OJ/T+
         LHC3ByP2Ef6CuQQ0ZjfNwobgi5kjaofAGsb1Kdd/4hs/AxxGx+AW5fG7EWelxXaM385M
         49Gs/0f7EJEIH5PemyyL7N4dO9JIViEaBShQP95yBME/2s7pza08w6SxN+Go947fUl2T
         VoC+V0RXUsvhYaWF0sPVZAj3t87fePhEnrwwWujmeaIHcjoO2zyF6YiBulQmABHHldp9
         PzAQ==
X-Forwarded-Encrypted: i=1; AL+hErHkpOWdOCm8yGQggN+3tjTFUW0K920Yralyz3lYU8CLqhWYiCCN478blVW//ob4ZXJGLfWSU8Vk1iDORMrZ0mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d6rdD4oaLIa1ioUVWR/jNZ2FSHpx+usAvdPttismvxPmzf5Bp
	7Qj0nrI/qBfAgstx0dTPBWUqZIk/UfBNq1OwPg1T5mSLwiwQqslkioGl
X-Gm-Gg: AZFdTZc+JRUvVXw3oWt1MQVq1NoTsdQ8O9L2ro3FX03814xV2TRtn2ltOUL+pEYOwP8
	WUinQxjF2eZSDkwpTdtz5uaiupE8k0d4hwYwr7cp+bVa94iKdZCougZie8Biw7Jb4xMeHCT/bJq
	wOJZhpYTkYj8iusqT0AcPFozMp8KTJY7hc7s/vjgipCi2Z9L3Weln+rbPEBX2HIVqdMO7dKjVBX
	nnZUoCuHdvwygNHYRIQaOs5vTjUwf3QnrrvT5qlGnXEFsYqvHJ0MpfNdZP0Kqde/CCU3AlCKUS2
	08m/vvpa6J/THPqa5qoCrUGeIVCyFYaPJjqctBxvpuH0KyGcsgkQMAwBxU7x4c9B5JLyGwUo7wt
	IqwDsKnSnpcvZxQKY50KdlWvytQcAlOx81LkWftf4ZVVDG9M7n+1xTMTT/928vpFev6kyDagykm
	aPjcSVkoWwo02/X9pzmbYuh/s9PdKkcmkqqZjBe6T5552XQmu2Pr5QquRiTjHG/WOOZmkP3XtDI
	qbM3znbxQ2wRoLW6LSB2gdbqnCbVR18myw6GR4ZUtzrlFSlunQYofP6rgjETMMrSE5QKXvQWIyh
	b2U4Hrbi7P2ro469OvK+HmwLXLtqd+WM3n6SDEMuA2YaHj87iapu9f6TSiNVwob6Iz8JOio=
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr35832535e9.2.1796388164912;
        Fri, 04 Dec 2026 04:42:44 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm164590775e9.9.2026.12.04.04.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:42:44 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Andrew Jones <andrew.jones@oss.qualcomm.com>
Subject: [PATCH] selftests: riscv: Handle a missing IMA_EXT_1 in which-cpus
Date: Fri,  4 Dec 2026 12:41:30 +0000
Message-ID: <20261204124130.1830295-1-christian.sagstetter@gmail.com>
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
Content-Transfer-Encoding: 8bit

Kernels that support RISCV_HWPROBE_WHICH_CPUS can predate IMA_EXT_1.
They return -1 in the key field when asked for the extension bitmap.
The which-cpus selftest asserts that the key is recognized and aborts
before running any of its seven checks.

Omit the last key from the three CPU filter queries when the probe
reports it as unknown. Keep using IMA_EXT_1 when recognized, including
when its bitmap is zero.

On a two-CPU riscv64 QEMU guest running Linux 6.12.117, the original
test aborts and the updated test passes all seven checks. On Linux
7.0.13 both versions pass all seven checks with IMA_EXT_1 available.

Codex identified the compatibility issue, drafted the change and commit
message, and ran the before-and-after tests.

Fixes: 462a94fb8ae8 ("riscv: hwprobe: add support for RISCV_HWPROBE_KEY_IMA_EXT_1")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 .../selftests/riscv/hwprobe/which-cpus.c       | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/riscv/hwprobe/which-cpus.c b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
index 587feb198..4a8222a33 100644
--- a/tools/testing/selftests/riscv/hwprobe/which-cpus.c
+++ b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
@@ -84,6 +84,7 @@ static void do_which_cpus(int argc, char **argv, cpu_set_t *cpus)
 int main(int argc, char **argv)
 {
 	struct riscv_hwprobe pairs[3];
+	size_t nr_filter_pairs = ARRAY_SIZE(pairs);
 	cpu_set_t cpus_aff, cpus;
 	__u64 ext0_all, ext1_all;
 	long rc;
@@ -114,7 +115,13 @@ int main(int argc, char **argv)
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, };
 	rc = riscv_hwprobe(pairs, 1, 0, NULL, 0);
-	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
+	assert(rc == 0);
+	if (pairs[0].key == -1) {
+		ksft_print_msg("IMA_EXT_1 unavailable, omitting it from CPU filters\n");
+		nr_filter_pairs--;
+	} else {
+		assert(pairs[0].key == RISCV_HWPROBE_KEY_IMA_EXT_1);
+	}
 	ext1_all = pairs[0].value;
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
@@ -141,21 +148,24 @@ int main(int argc, char **argv)
 	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
 	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
 	CPU_ZERO(&cpus);
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == sysconf(_SC_NPROCESSORS_ONLN), "set all cpus\n");
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
 	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ext0_all, };
 	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ext1_all, };
 	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_EQUAL(&cpus, &cpus_aff), "set all affinity cpus\n");
 
 	pairs[0] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR, .value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA, };
 	pairs[1] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_0, .value = ~ext0_all, };
 	pairs[2] = (struct riscv_hwprobe){ .key = RISCV_HWPROBE_KEY_IMA_EXT_1, .value = ~ext1_all, };
 	memcpy(&cpus, &cpus_aff, sizeof(cpu_set_t));
-	rc = riscv_hwprobe(pairs, 3, sizeof(cpu_set_t), (unsigned long *)&cpus, RISCV_HWPROBE_WHICH_CPUS);
+	rc = riscv_hwprobe(pairs, nr_filter_pairs, sizeof(cpus), (unsigned long *)&cpus,
+			   RISCV_HWPROBE_WHICH_CPUS);
 	ksft_test_result(rc == 0 && CPU_COUNT(&cpus) == 0, "clear all cpus\n");
 
 	ksft_finished();

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

