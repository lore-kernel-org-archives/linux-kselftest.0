Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762396;
	b=b7hp6LPL3ZRjLc+vObMH5wMsDEZbFW/bG5Fi0DQuKa/r5A7bbv9wvEwB+VZLJPfqnMoI
	 DrZNhj0FpxLwREMY5xfUlcWLLaiHF55jIuj0Iv3ridpJAHPZGn0fAs6yqdiyWzoMLlu76
	 A/7IIQk1SaToEyVUuBGWed/L4XBcWNPDYsqANv2aNCnaBFJKaz6ujlIm7Lm6/8MFE2PUp
	 eR+nbUn6O5Quz6TEfGEraBA8G0wYBtdHjXWrG0UUiPuv5/2jFHDH6cqMbVWKrNGaUwulP
	 fOAA01BchU1p6uBBGWxFnyNu+sS75TmdRXI1IDRcVACA88A0D1AHp9tUGTCYoI8spAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EjzcrNodEHz+dJe5c1O3TWQMCkQp7GYYg6h29zCPFVg=;
	b=xD6KE/4DQ+bU1ZmfUeIwiKqbPKxpmgPUQDCEr1huaZoK7SbJVvEDiRdtMHZpcfwAtfX3
	 4p72HCX8EcOyoardnAeI+jgghvEGimqPL8muWfScnW/WoFjdr+zSejUfG7X98t74oyptS
	 PlZOfb7zsXSoCYn+GaYMEXwkbgIvzVhjlWQ3aH8ncFir7/jJ8fVICK0nyJwh+1qTiJFup
	 2lUAbF2gobqk2ROqAPC6OHGvPjsnAfTYbaI3YK0SdRa1rJGLizYJ16AGvJmECuysIdtk3
	 dOkvhwnRxsyhm6KfDCnqWJ13wC+0MmF+daQMclANMt0h+WRlywUWY9hQt/Z/5fLWyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoudeObG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24830606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 10:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24830606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoudeObG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef905a6745so290738f8f.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 02:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797762394; x=1798367194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EjzcrNodEHz+dJe5c1O3TWQMCkQp7GYYg6h29zCPFVg=;
        b=ZoudeObGBx99eGUu+5znMFsczcA/Ee17AGcdo7LehtYivgiV4C3L2IKCZYall5ckht
         V4z9BStdiu93LNJ/uQUtFKy/0y6vQkOQBObKo/vL72aUxI6iJmFSFOF7UDATVaw0mLED
         SljnWlyB9AYnFhjvPZEL1+BijWflAPeZzSNJIkt7tsjvBe9YRiZ99+TtdQgerFdneeuG
         jrtTk7dfPAHVkDouJgMge4xcTSZT71XMn/DP9J9qkHElQpMOD/xEcV+rrI8OU7H/xWPw
         RmpZjcbwjyyZbtGv1mrKzSAAu8s8A0nfRVIUUsQY4He5nj+ASfjcE4PtHtOOYmko+FfT
         GHQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762394; x=1798367194;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EjzcrNodEHz+dJe5c1O3TWQMCkQp7GYYg6h29zCPFVg=;
        b=zfsQ4HiwXg9gIzxoEPGohZyxEnqJ1IUqlKP2AcyYgFdnB4RI2HC/XfhXCGWCSh+srq
         74eWDYfI2baAQS3wgnPWfAVwPdM5D+FIn4RpTqSwlL+jX1F/kpKTpBWjep1jVK/72Bdo
         OLM2WlsHay6OzZmFtoQlYUvECR+5+kGE+BhLejk8dY9wWX/tVW1PSY/3YwCyu7i67PpH
         fTEXHAAMCKTxlYNfO+j+YMOzi2a2LFOBH6PQGZUqToVnqygW7fZ/Pa+LXaZI/LeqWz8+
         kb7X/nCvBJYLi7ZBC1xMIjMhIJueLPCV3QXUx1M2sZJrbt1M/++sJKVQL+LU2+xz4Hav
         i0Og==
X-Forwarded-Encrypted: i=1; AL+hErH7qQBM01lbkVzwMRPhQ7Yz9IHNk0CKzK3IklobI0QDvqotTUgXenydayajHMXRPTWX7T2+8HjfquHGKWt0tYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSsxzgVizFxYcXS9lckxf+HIh131y6UtCZLwUFrdc11LVxoChE
	N8tD9GtH/VrZPaw1asu+hqDLVh0Q+rwurUS20jr0eRttpObw1vc8UVlwsFUeHxj2
X-Gm-Gg: AZFdTZfDM/yhOOC2J+mr2W+JS+gyq55yZowm2ZE+aKqJbpXqJEovtdQtoYN6vQ/BhtF
	y7rj1Fj6qyHbgH8Zx22JybI7SB/hGtBMo5T9Jayua2usaAi611P/ibuW0VGPZ0FTy7LEJwLsZBq
	o5NNnNwJHgGTgeW79UpvNYYc2fLtTjUSdJs2CXJQgwmyRVvrQsvX6p8uB3rYeBBgB/rmkthu7Fa
	BxoKz9nQ8o8ByMhsCyTEqRrqqF1CjbM1/f+xGo6dj6Q9TcWw0/DFTtnjtoBD2TcedhfbqqHSbPi
	9F6vrPzYlGzyvcNR1qCBmIS9sUYqaAKPLRc8IwnxwpUJD5V1OEqLKomMGB9JE9LbxB6/sapxRf6
	d/6eHqtXPIR1ubLQ4ElBhdMceKUGvCp2n6YL4i5iji7NnlescMkf62hKxzHO+qHBBX2nfKBXXGD
	9iD0z8AK1zkzOdF6cMYhx07cuNRFs3Hu+pmyCrmyhccTPGnwjwwcBqrllUDF2H/lU7YC0stC36X
	hxSgkzeEl9cHyLVnBAkozW/gilZVhL1HZ0lVORZJkuaWBxVfifIcQdAjiZfMt6pnTQfZ5Qp0c2U
	Vx1XG/f2ygXMYjUgG56PpWTGnQ5qAgH4Ve0Dpab/a+PeZMmY2AOYmFtRQiUfLluCZK1COSVTRfk
	1lntlZlKMck1EJtv1
X-Received: by 2002:a05:6000:290d:b0:4e1:e05c:c1fc with SMTP id ffacd0b85a97d-4eee2a44765mr6690954f8f.53.1797762394147;
        Sun, 20 Dec 2026 02:26:34 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm9681860f8f.31.2026.12.20.02.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:26:33 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	=?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] selftests: riscv: Handle a missing IMA_EXT_1 in which-cpus
Date: Sun, 20 Dec 2026 10:25:22 +0000
Message-ID: <20261220102608.2558701-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204202918.1884856-1-christian.sagstetter@gmail.com>
References: <20261204202918.1884856-1-christian.sagstetter@gmail.com>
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
Changes since v2:
- Rebase onto riscv/for-next at 5789f030ad97. Keep the upstream
  IMA bit check and request only IMA in the base filter, even when
  the probe reports additional base behavior bits.
- Retest both kernels. In a separate run, simulate the RVA23U64 bit
  in the probe result and verify the base filter in all three queries.

v2: https://lore.kernel.org/r/20261204202918.1884856-1-christian.sagstetter@gmail.com/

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

 .../selftests/riscv/hwprobe/which-cpus.c      | 53 +++++++++++--------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/tools/testing/selftests/riscv/hwprobe/which-cpus.c b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
index f8c797b1d..d8c7ceb7b 100644
--- a/tools/testing/selftests/riscv/hwprobe/which-cpus.c
+++ b/tools/testing/selftests/riscv/hwprobe/which-cpus.c
@@ -83,9 +83,19 @@ static void do_which_cpus(int argc, char **argv, cpu_set_t *cpus)
 
 int main(int argc, char **argv)
 {
-	struct riscv_hwprobe pairs[3];
+	static const __s64 ext_keys[] = {
+		RISCV_HWPROBE_KEY_IMA_EXT_0,
+		RISCV_HWPROBE_KEY_IMA_EXT_1,
+	};
+	struct riscv_hwprobe filters[1 + ARRAY_SIZE(ext_keys)] = {
+		{
+			.key = RISCV_HWPROBE_KEY_BASE_BEHAVIOR,
+			.value = RISCV_HWPROBE_BASE_BEHAVIOR_IMA,
+		},
+	};
+	size_t nr_filters = 1;
+	struct riscv_hwprobe pairs[2];
 	cpu_set_t cpus_aff, cpus;
-	__u64 ext0_all, ext1_all;
 	long rc;
 
 	rc = sched_getaffinity(0, sizeof(cpu_set_t), &cpus_aff);
@@ -107,15 +117,18 @@ int main(int argc, char **argv)
 	assert(rc == 0 && pairs[0].key == RISCV_HWPROBE_KEY_BASE_BEHAVIOR &&
 	       (pairs[0].value & RISCV_HWPROBE_BASE_BEHAVIOR_IMA));
 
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
@@ -137,25 +150,21 @@ int main(int argc, char **argv)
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

base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
-- 
2.53.0

