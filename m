Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913518;
	b=nfXfgZ1zQUmgvj1xLuXxDc6O0wVvhTw6MSovz53kGZdoYTLmVmwL9gGlYxt1k83VfGnV
	 Z7WQFqGXupujsgVmK77N7pn8ILwbLdzdmGfHwWBfPneqZQZ41md8I6MwGc6VCgq3yl7DN
	 4OlPSVJzjYaoSL4bCvrDbz9txvK9Zy2tLDQRnkuyNQdZr/zIj4bZ1NHPl/iVhHcDGzGen
	 AGBWF56FfYrW1itywgXIcOmt5XEqflMaiPv5NjFLFwVuNdTBM5PeE5Nqa7cJLxFd2HIdx
	 sKV0BcWbeicRl4+cd1ubUm33L1k3BFT/vIpiqdQ2JseFA1FqJ6FGgtNr7LUeYlD2oxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0QzBd2JTOW0y99yVrtWRblIAbwbyVkn/XwQnnLp4Czc=;
	b=XwcsmurQa7m68Ef+cOgZlfNAuvUgYphcuRll9Z+XOVLqcczBM5m2Hj5XUyBa7D1EsXeh
	 pbGxNvrN1dTUBka8u7V1fNmg/hDAbdRH77BT21qtNslZ2syUQ75u6OaL34mvaAJVnffGj
	 EEwvQNo2quO3llH+XvrmgqoSBBxxmhufNVwE53ePrEPyAnPkESQdBMH+jbnfYv1Zf8ic8
	 Qs0Gcz+47rObSJrUxrRwqXfj++PklDZwjN0iNtG4M2s6cO1UwMyqLn3lDYtyv/ue66Eha
	 NOGAIlQEj7/ryjH9gOYOqRY3yLMygTQirXZPMHKwrD+STK3dAfOJbnfaGrsvWpyIvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdwr33mO;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B73606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 14:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdwr33mO
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso229164a91.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 06:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913517; x=1797518317; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0QzBd2JTOW0y99yVrtWRblIAbwbyVkn/XwQnnLp4Czc=;
        b=zdwr33mOKgVBpqS17Pg97/H6m6tBTitexVCrxauLdhnZp26WnL56SlL2NYyT8K+EK5
         4m50w//sON5TAKp3T4Qb8g0TMlQuLZKRY8mGZ00/COsiSkpDU+r3JGUsF33/nCfiE3QQ
         SRqfrDDbew/x84MsxGDuKEYcXySlz6wMQV+VLj1g+YLqKOzsD6B/rCWyqyjylTaHVNjx
         kNDVYFiwnXOu0tJklJ3d6TbATY+AOsuZiamcgGoYmlMSPGYSdcGmC7/Cc2xQwZzvBFDw
         mlSwmC4YKQVn9zDVADcbK1g9W/eriniMXXFxVbM9QtL0aJvyEF4kPt6LKtStrDWW1D8Q
         PZHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913517; x=1797518317;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0QzBd2JTOW0y99yVrtWRblIAbwbyVkn/XwQnnLp4Czc=;
        b=fAKzjRuSEJ2S/Ce1EseGBaVWMA7a7jkE2UdTCnXT4CflJ9uk/tLtkag6Aw7rmq3Ymb
         4wuG+mpV4U2Y/DTp5XcAmXOOuhKOh9+HKY3SQWlBxSgAfT5u/qk0/XtuAXWZx8N+UKlF
         KrF6NoYxjkvwBw8YAZw8orpaPFTAgKI3oeNqEHtY+6vxoxTO5YnzlaEbBI6LQ20nZcxT
         sigqSXA473jmZGS2iyBTvdtTUswfdzOZ9CM2BN6g3ErkKDh0d0Sc/TN49rlfJrLyfRAn
         47+IsEQTl4vNZ2AUQ35H0bUnmaVpFctdGzSWK8gctGa08qRw6v4bw49G1d3mVL62N+DH
         dW+A==
X-Forwarded-Encrypted: i=1; AL+hErEF2cn2CnsFcp9Q0DEIdIdvbDkBuaUEo8zc1Z5mjCJjUF67Dk4bxM/8kwylI6SN3i7ZBtjLmisZu9tstskm9KE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUfBrtwXwdcczQjXirfKe5EtSPyI7o4vMymaFXezG8CEbxHLkT
	AbUrnEmabE+xN6s0AURRMIUfKIaQOgvmtLjdB7W2n7wijDu1R09FK8T5
X-Gm-Gg: AZFdTZdtCdgbHfFB8N4u1oZWzpDHKkJ1XxWUKAmDCmCHJ6cc4fSEhbps5qvzbs6aIlA
	NEi+PJNVE9iUvEiJLr/qvzoGGlBcPK2MQJQ8SPjaHUdMEbzvTjnl7wnEFBVdnQ3QKL06S/ULDa/
	+wjkrK/RML+xwZpxlZF20uBrV0bFrgGRPBK3DuVevl3yFhXscWSrBCAQxQd+ZBtdw98EVm/cgnM
	pZ0h/2YJ/elTK3RRP3E1LwSgRqwrwhCdkO1FFgoPVTmI6BwjLAQz8lA1uwmTwLGuf7gaZaPI4Ds
	q5UJWet2W0ic1cc0UlWEEKAcVfwobvwc6zVSbVDpUyU/ASQLZxlT3MQ6M0WJl5Taddqgo2ispp5
	N3ZEZ4OKRjlsTUuBYa5FrHdmRyo5dNHD2zETJiP4BuOqrYs5mIJhTSfB0CfkImeA6xagsEQ3sn/
	izaZy2EwHWkL5tS1UyafufZJQamnrYUnxZkt6fo3NryNpgiQkgpmuJfhsq/DutRyuWkQ3AtSew7
	I8SKg7czwqmuG27+wzetqRJBmv05mEi1gMCqcleRQfM1p1BpZQMzxBAl2COtLLS2RLRYGAmH+XB
	PdalbpgXMcDTmS+rlvHLJ/olTgsUu8NwKt2V
X-Received: by 2002:a17:90b:3c05:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b87f9342f7mr8104241a91.2.1796913517271;
        Thu, 10 Dec 2026 06:38:37 -0800 (PST)
Received: from [192.168.20.112] ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a8c1017esm1169205a91.4.2026.12.10.06.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:38:36 -0800 (PST)
From: Masaharu Noguchi <nogunix@gmail.com>
Date: Thu, 10 Dec 2026 23:37:50 +0900
Subject: [PATCH] lib/tests: add KUnit tests for win_minmax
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-win-minmax-kunit-v1-1-2c3f333543b7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2ACTaFXKV0EXRsh+IoiVohe
 HfBd4BXUSSrFESqyLJr0dkQyTWE/pvsI6wDIsG3PjjvWv6r8aQ2pYN/m+nKj06kc8FLeiY0hCX
 LqMddvt7neQFiTlLrYgAAAA==
X-Change-ID: 20261210-win-minmax-kunit-54ee4162ea7a
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Neal Cardwell <ncardwell@google.com>, kunit-dev@googlegroups.com, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Masaharu Noguchi <nogunix@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913515; l=17934;
 i=nogunix@gmail.com; s=20261202; h=from:subject:message-id;
 bh=VVFkoF/nmtWvBuOakXDdJBE8+63P8cvqMOGbLdgSupo=;
 b=+0mYyQIx7gcL2iyjzqY2stvSZQdCHUUMUzVXUwX/xdeRz7wMuCrB5c43bqR8qIJ2CfnWe9ILw
 OFoGZ6ge3l+CZOdChI+qMWTOn5+tox9i5H1ScEgVTN9rkL9KB/rfuoO
X-Developer-Key: i=nogunix@gmail.com; a=ed25519;
 pk=NgtNsZ+zeVmdqlocewi1nv2/pD3VYxk5S++pnPHKDf8=

lib/win_minmax.c implements Kathleen Nichols' windowed min/max tracker
used by TCP BBR and rxrpc, but currently has no KUnit regression tests.

Add a KUnit test suite (lib/tests/win_minmax_kunit.c) covering:

 - minmax_reset() and minmax_get() including extreme u32 values
 - minmax_running_max() and minmax_running_min() 1st/2nd/3rd choice
   updates and equal-value timestamp refresh
 - sub-window promotion boundaries at dt == win/4, win/4 + 1, win/2,
   and win/2 + 1
 - window expiry single shift, double shift, and full-window reset
 - 32-bit unsigned timestamp wraparound across U32_MAX -> 0
 - edge cases (win == 0, 0 / U32_MAX transitions)
 - structural invariants and bounds on monotonic and deterministic
   pseudo-random streams

Tested under ARCH=um with:
  ./tools/testing/kunit/kunit.py run \
    --kconfig_add CONFIG_WIN_MINMAX_KUNIT_TEST=y 'win_minmax'

Sample KUnit output:

    [PASSED] test_minmax_reset_and_get
    [PASSED] test_minmax_running_max_basic
    [PASSED] test_minmax_running_min_basic
    [PASSED] test_minmax_subwin_quarter_and_half
    [PASSED] test_minmax_window_expiry_and_double_shift
    [PASSED] test_minmax_time_wraparound
    [PASSED] test_minmax_edge_cases
    [PASSED] test_minmax_invariants
    =================== [PASSED] win_minmax ====================
    Testing complete. Ran 8 tests: passed: 8

Also verified W=1 compilation of lib/tests/win_minmax_kunit.o with no
warnings.

Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>
---
Note: An LLM (Gemini) was used to help draft the initial test cases and
    commit message; all changes were reviewed, verified, and signed off by
    the submitter.
---
 lib/Kconfig.debug            |  15 ++
 lib/tests/Makefile           |   1 +
 lib/tests/win_minmax_kunit.c | 386 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 402 insertions(+)

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..b8a1380b94f4 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -3472,6 +3472,21 @@ config UUID_KUNIT_TEST
 
 	  If unsure, say N.
 
+config WIN_MINMAX_KUNIT_TEST
+	tristate "KUnit test for windowed min/max tracker" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  This option enables the KUnit test suite for the windowed min/max
+	  tracker (lib/win_minmax.c). It tests minmax_reset(), minmax_get(),
+	  minmax_running_max(), and minmax_running_min(), including sub-window
+	  promotion, window expiry, 32-bit timestamp wraparound, and invariants.
+
+	  For more information on KUnit and unit tests in general please refer
+	  to the KUnit documentation in Documentation/dev-tools/kunit/.
+
+	  If unsure, say N.
+
 config INT_POW_KUNIT_TEST
 	tristate "Integer exponentiation (int_pow) test" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/tests/Makefile b/lib/tests/Makefile
index df0537e1b91f..72961084e4a3 100644
--- a/lib/tests/Makefile
+++ b/lib/tests/Makefile
@@ -58,5 +58,6 @@ obj-$(CONFIG_USERCOPY_KUNIT_TEST) += usercopy_kunit.o
 obj-$(CONFIG_UTIL_MACROS_KUNIT) += util_macros_kunit.o
 obj-$(CONFIG_RATELIMIT_KUNIT_TEST) += test_ratelimit.o
 obj-$(CONFIG_UUID_KUNIT_TEST) += uuid_kunit.o
+obj-$(CONFIG_WIN_MINMAX_KUNIT_TEST) += win_minmax_kunit.o
 
 obj-$(CONFIG_TEST_RUNTIME_MODULE)		+= module/
diff --git a/lib/tests/win_minmax_kunit.c b/lib/tests/win_minmax_kunit.c
new file mode 100644
index 000000000000..15d6dad5b739
--- /dev/null
+++ b/lib/tests/win_minmax_kunit.c
@@ -0,0 +1,386 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for windowed min/max tracker (lib/win_minmax.c).
+ */
+#include <kunit/test.h>
+#include <linux/array_size.h>
+#include <linux/limits.h>
+#include <linux/module.h>
+#include <linux/types.h>
+#include <linux/win_minmax.h>
+
+static void assert_max_invariants(struct kunit *test, const struct minmax *m,
+				  u32 win, u32 now)
+{
+	KUNIT_EXPECT_GE(test, m->s[0].v, m->s[1].v);
+	KUNIT_EXPECT_GE(test, m->s[1].v, m->s[2].v);
+	KUNIT_EXPECT_LE(test, (u32)(now - m->s[0].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(now - m->s[1].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(now - m->s[2].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(m->s[1].t - m->s[0].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(m->s[2].t - m->s[1].t), win);
+}
+
+static void assert_min_invariants(struct kunit *test, const struct minmax *m,
+				  u32 win, u32 now)
+{
+	KUNIT_EXPECT_LE(test, m->s[0].v, m->s[1].v);
+	KUNIT_EXPECT_LE(test, m->s[1].v, m->s[2].v);
+	KUNIT_EXPECT_LE(test, (u32)(now - m->s[0].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(now - m->s[1].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(now - m->s[2].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(m->s[1].t - m->s[0].t), win);
+	KUNIT_EXPECT_LE(test, (u32)(m->s[2].t - m->s[1].t), win);
+}
+
+static void test_minmax_reset_and_get(struct kunit *test)
+{
+	struct minmax m;
+	int i;
+
+	KUNIT_EXPECT_EQ(test, minmax_reset(&m, 10, 42), 42U);
+	KUNIT_EXPECT_EQ(test, minmax_get(&m), 42U);
+	for (i = 0; i < 3; i++) {
+		KUNIT_EXPECT_EQ(test, m.s[i].t, 10U);
+		KUNIT_EXPECT_EQ(test, m.s[i].v, 42U);
+	}
+
+	KUNIT_EXPECT_EQ(test, minmax_reset(&m, 0, 0), 0U);
+	KUNIT_EXPECT_EQ(test, minmax_get(&m), 0U);
+
+	KUNIT_EXPECT_EQ(test, minmax_reset(&m, U32_MAX, U32_MAX), U32_MAX);
+	KUNIT_EXPECT_EQ(test, minmax_get(&m), U32_MAX);
+	for (i = 0; i < 3; i++) {
+		KUNIT_EXPECT_EQ(test, m.s[i].t, U32_MAX);
+		KUNIT_EXPECT_EQ(test, m.s[i].v, U32_MAX);
+	}
+}
+
+static void test_minmax_running_max_basic(struct kunit *test)
+{
+	const u32 win = 100;
+	struct minmax m;
+
+	minmax_reset(&m, 0, 50);
+
+	/* New strictly larger max resets all three samples. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 5, 100), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 5U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 5U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 5U);
+
+	/* Equal max also resets and refreshes the timestamp. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 10, 100), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 10U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 10U);
+
+	/* Smaller value within win/4 does not displace s[0]. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 20, 60), 100U);
+	KUNIT_EXPECT_EQ(test, minmax_get(&m), 100U);
+
+	/* Populate 2nd choice after win/4, then replace 2nd and 3rd choices. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 40, 40), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 40U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 40U);
+
+	/* Value >= s[1].v updates both s[1] and s[2]. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 50, 70), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 70U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 50U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 70U);
+
+	/* Populate 3rd choice after win/2, then update 3rd choice only. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 65, 30), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 30U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 65U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 70, 50), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[0].v, 100U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 70U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 50U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 70U);
+}
+
+static void test_minmax_running_min_basic(struct kunit *test)
+{
+	const u32 win = 100;
+	struct minmax m;
+
+	minmax_reset(&m, 0, 50);
+
+	/* New strictly smaller min resets all three samples. */
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 5, 10), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 5U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 5U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 5U);
+
+	/* Equal min also resets and refreshes the timestamp. */
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 10, 10), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 10U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 10U);
+
+	/* Larger value within win/4 does not displace s[0]. */
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 20, 40), 10U);
+	KUNIT_EXPECT_EQ(test, minmax_get(&m), 10U);
+
+	/* Populate 2nd choice after win/4, then replace 2nd and 3rd choices. */
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 40, 80), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 80U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 80U);
+
+	/* Value <= s[1].v updates both s[1] and s[2]. */
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 50, 30), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 30U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 50U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 30U);
+
+	/* Populate 3rd choice after win/2, then update 3rd choice only. */
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 65, 90), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 90U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 65U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 70, 60), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[0].v, 10U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 30U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 60U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 70U);
+}
+
+static void test_minmax_subwin_quarter_and_half(struct kunit *test)
+{
+	const u32 win = 100;
+	struct minmax m;
+
+	/* Running max: dt == win/4 does not trigger, dt == win/4 + 1 does. */
+	minmax_reset(&m, 0, 100);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 25, 80), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 0U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 100U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 26, 70), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 26U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 70U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 26U);
+
+	/* dt == win/2 does not trigger 3rd choice, dt == win/2 + 1 does. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 50, 60), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 26U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 70U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 51, 50), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 51U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 50U);
+
+	/* Symmetric check for running min. */
+	minmax_reset(&m, 0, 10);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 25, 20), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 0U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 10U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 26, 30), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[1].t, 26U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 30U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 26U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 50, 40), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 26U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 30U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 51, 50), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 51U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 50U);
+}
+
+static void test_minmax_window_expiry_and_double_shift(struct kunit *test)
+{
+	const u32 win = 100;
+	struct minmax m;
+
+	/* Single shift on running max: dt == win stays, dt == win + 1 shifts. */
+	minmax_reset(&m, 0, 100);
+	minmax_running_max(&m, win, 30, 80);
+	minmax_running_max(&m, win, 60, 60);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 100, 40), 100U);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 101, 40), 80U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 30U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 60U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 40U);
+
+	/* Double shift on running max: both s[0] and s[1] outside window. */
+	minmax_reset(&m, 0, 100);
+	minmax_running_max(&m, win, 30, 80);
+	minmax_running_max(&m, win, 80, 60);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 140, 20), 60U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 80U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 20U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 20U);
+
+	/* Full expiry when val.t - s[2].t > win resets to the new sample. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 240, 15), 20U);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, 341, 5), 5U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 341U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 341U);
+
+	/* Single shift, double shift, and full expiry on running min. */
+	minmax_reset(&m, 0, 10);
+	minmax_running_min(&m, win, 30, 20);
+	minmax_running_min(&m, win, 60, 40);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 100, 50), 10U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 101, 50), 20U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 30U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 40U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 50U);
+
+	minmax_reset(&m, 0, 10);
+	minmax_running_min(&m, win, 30, 20);
+	minmax_running_min(&m, win, 80, 40);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 140, 90), 40U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 80U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 90U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 90U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 240, 95), 90U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, 341, 200), 200U);
+	KUNIT_EXPECT_EQ(test, m.s[0].t, 341U);
+	KUNIT_EXPECT_EQ(test, m.s[2].t, 341U);
+}
+
+static void test_minmax_time_wraparound(struct kunit *test)
+{
+	const u32 win = 100;
+	const u32 t0 = U32_MAX - 10;
+	struct minmax m;
+
+	/* Running max across U32_MAX -> 0 wraparound. */
+	minmax_reset(&m, t0, 100);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, t0 + 26, 80), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 80U);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, t0 + 51, 60), 100U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 60U);
+
+	/* dt == win is still in window; dt == win + 1 shifts to 2nd choice. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, t0 + 100, 40), 100U);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, t0 + 101, 40), 80U);
+
+	/* Full expiry across wraparound. */
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, win, t0 + 250, 12), 12U);
+
+	/* Running min across U32_MAX -> 0 wraparound. */
+	minmax_reset(&m, t0, 10);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, t0 + 26, 20), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[1].v, 20U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, t0 + 51, 40), 10U);
+	KUNIT_EXPECT_EQ(test, m.s[2].v, 40U);
+
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, t0 + 100, 50), 10U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, t0 + 101, 50), 20U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, win, t0 + 250, 99), 99U);
+}
+
+static void test_minmax_edge_cases(struct kunit *test)
+{
+	struct minmax m;
+
+	/* win == 0: same timestamp keeps extrema, any advance expires. */
+	minmax_reset(&m, 50, 100);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, 0, 50, 40), 100U);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, 0, 50, 150), 150U);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, 0, 51, 10), 10U);
+
+	minmax_reset(&m, 50, 100);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, 0, 50, 140), 100U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, 0, 50, 20), 20U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, 0, 51, 90), 90U);
+
+	/* Extreme u32 values (0 and U32_MAX). */
+	minmax_reset(&m, 0, 0);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, 10, 1, U32_MAX), U32_MAX);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, 10, 11, 0), U32_MAX);
+	KUNIT_EXPECT_EQ(test, minmax_running_max(&m, 10, 12, 0), 0U);
+
+	minmax_reset(&m, 0, U32_MAX);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, 10, 1, 0), 0U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, 10, 11, U32_MAX), 0U);
+	KUNIT_EXPECT_EQ(test, minmax_running_min(&m, 10, 12, U32_MAX), U32_MAX);
+}
+
+static void test_minmax_invariants(struct kunit *test)
+{
+	const u32 win = 32;
+	struct minmax max_m, min_m;
+	u32 history[128];
+	u32 state = 0x12345678U;
+	u32 t;
+
+	/* Monotonic increasing max and monotonic decreasing min are exact. */
+	minmax_reset(&max_m, 0, 0);
+	minmax_reset(&min_m, 0, 1000);
+	for (t = 1; t < 100; t++) {
+		KUNIT_EXPECT_EQ(test, minmax_running_max(&max_m, win, t, t * 3),
+				t * 3);
+		assert_max_invariants(test, &max_m, win, t);
+
+		KUNIT_EXPECT_EQ(test,
+				minmax_running_min(&min_m, win, t, 1000 - t * 3),
+				1000 - t * 3);
+		assert_min_invariants(test, &min_m, win, t);
+	}
+
+	/* Deterministic pseudo-random stream: verify invariants and bounds. */
+	history[0] = 500;
+	minmax_reset(&max_m, 0, history[0]);
+	minmax_reset(&min_m, 0, history[0]);
+
+	for (t = 1; t < ARRAY_SIZE(history); t++) {
+		u32 true_max = 0, true_min = U32_MAX;
+		u32 start = t > win ? t - win : 0;
+		u32 got_max, got_min, j;
+
+		state = state * 1664525U + 1013904223U;
+		history[t] = state % 1000U;
+
+		got_max = minmax_running_max(&max_m, win, t, history[t]);
+		got_min = minmax_running_min(&min_m, win, t, history[t]);
+
+		assert_max_invariants(test, &max_m, win, t);
+		assert_min_invariants(test, &min_m, win, t);
+
+		for (j = start; j <= t; j++) {
+			if (history[j] > true_max)
+				true_max = history[j];
+			if (history[j] < true_min)
+				true_min = history[j];
+		}
+
+		KUNIT_EXPECT_GE(test, got_max, history[t]);
+		KUNIT_EXPECT_LE(test, got_max, true_max);
+		KUNIT_EXPECT_LE(test, got_min, history[t]);
+		KUNIT_EXPECT_GE(test, got_min, true_min);
+	}
+}
+
+static struct kunit_case win_minmax_test_cases[] = {
+	KUNIT_CASE(test_minmax_reset_and_get),
+	KUNIT_CASE(test_minmax_running_max_basic),
+	KUNIT_CASE(test_minmax_running_min_basic),
+	KUNIT_CASE(test_minmax_subwin_quarter_and_half),
+	KUNIT_CASE(test_minmax_window_expiry_and_double_shift),
+	KUNIT_CASE(test_minmax_time_wraparound),
+	KUNIT_CASE(test_minmax_edge_cases),
+	KUNIT_CASE(test_minmax_invariants),
+	{}
+};
+
+static struct kunit_suite win_minmax_test_suite = {
+	.name = "win_minmax",
+	.test_cases = win_minmax_test_cases,
+};
+
+kunit_test_suite(win_minmax_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for windowed min/max tracker");
+MODULE_LICENSE("GPL");

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261210-win-minmax-kunit-54ee4162ea7a

Best regards,
-- 
Masaharu Noguchi <nogunix@gmail.com>

