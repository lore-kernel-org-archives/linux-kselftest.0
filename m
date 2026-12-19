Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717752;
	b=bDAYrtDQa6gXX/so4i3w36myIFKALD4BNWficqa7TyViGb3mtEM3Ce+8L/8xL70P/EM1
	 AkcTlz78hgALxUpEpdAsjidky4dfaJwZ3uRL0Z44qIeeiIUEMwuYmTo4loIJoRLIWWPdm
	 eMv2DHV84CR0WdhrjFBgYLBaijcDD1GIpYpQs/1EcYWeuSDoLkmbQ+lUxF92OO3PrLuhj
	 NNvg1eCDHpPFBSF0KknH4lFdhwao5X01jCaG/N35MBCUuq+Fqie9H9s6zal9QwM/NHlfM
	 lma7CR7eepP8916HnXVejM5L3aT6xvZ8IHpb/LelrgwRJFkUPeGDbwItDP669aoEKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717752;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xaMljypdht1XmDvL7ryyBIIisWp2XsziHfT93T6iFJ4=;
	b=zNJC6XgOmypxe+iykDjzrgBLFfgxvyl75+SZHbusiLaXqdlxupMS9EJrhCMlIpHOhp/e
	 XzyUDmwSIiw275cDmnCbNM7CIOcafekoT2I3RS7BJpoud7IFrQ0eHehL4W+smWb8hA1gB
	 me4cbxaChvJuyD/Ovhm9mr/7uxySlzpZr6sUcr34Yx5PkliXLPYGrkbqbKP6rqrcZzMrP
	 BcYIbNFobH1NuVewgSr/BAG4Lcq3RxUW/YQgVjcGxeHhH4owmxXGVEVa6jKX8gWHSogQO
	 vzKwOanAhjrOB/ihH7I4L945ifQna287SCzYOxW2mLaYsuEixl51Tlhyz2wPNqGkpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jrA0mnVh;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09B1606A32F;
	Sat, 19 Dec 2026 22:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jrA0mnVh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=xaMljypdht1XmDvL7ryyBIIisWp2XsziHfT93T6iFJ4=;
	b=jrA0mnVh9kPWz4aovqT1Fb70U+9h21f5jaoQeJCLZDC26fofThRWpJjGedffrf
	FNAal35SR1RnAMP47jh7Nz/H/2aKex2SpUKNUQ3KiD5+6e8yJzEre7DCZkv8pDen
	LXMZBtVBC3VYWREj60pzrKwodqOTBUUs5nMQvGKEvDi9s=
Received: from Zhou (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3sDSy_iZr3ZjWMw--.1030S2;
	Sun, 20 Dec 2026 06:01:32 +0800 (CST)
From: Jingyi Zhou <19557001756@163.com>
To: tglx@kernel.org,
	mingo@redhat.com,
	shuah@kernel.org
Cc: peterz@infradead.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/futex: Check contended FUTEX_TRYLOCK_PI
Date: Sun, 20 Dec 2026 06:01:19 +0800
Message-ID: <20261219220119.1439-1-19557001756@163.com>
X-Mailer: git-send-email 2.55.0.windows.5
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
X-CM-TRANSID:PigvCgD3sDSy_iZr3ZjWMw--.1030S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAw1UWF48Ww13CFWDGr18uFg_yoWrXr47pF
	yDGa9ayF4rJr4xKw17Ca1xZFWrtr4kJF4UGr4fCa48ZwnrJ3W7Xrs7tFyUtF4jqrWfXrs0
	v3yfWF9xuFsxZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6xRgUUUUU=
X-CM-SenderInfo: zprzkkyxqqilivw6il2tof0z/xtbC9RxTlWsm-rw6KgAA3w

The PI locking tests exercise FUTEX_LOCK_PI, but they do not cover
the nonblocking path in futex_lock_pi(). A contended FUTEX_TRYLOCK_PI
must return EWOULDBLOCK without taking ownership from a live owner.

Acquire a private PI futex and join a second thread attempting the
trylock before unlocking. This makes progress independent of any
assumed scheduling delay. Allow FUTEX_WAITERS to be set, check that
the owner is unchanged, then unlock and acquire the same futex again
to check that it can be reused.

OpenAI Codex helped select the test case, wrote the test and this
changelog, and designed and ran the validation.

Signed-off-by: Jingyi Zhou <19557001756@163.com>
---
Tested on x86-64 with GCC 11.4 and Clang 14. The existing two cases
passed before and after the change. The new case passed 100 times
per compiler with one allowed CPU and 100 times with all 32 allowed
on Linux 6.18.58.1 (WSL2).

On the mainline base below, booted with lockdep and DEBUG_RT_MUTEXES
under KVM, ran both versions as uid 65534 ten times per combination
of 1 or 2 vCPUs and preempt=lazy or full. All cases passed.

Replacing the contender's trylock with a blocking lock in a local
test copy triggered the harness timeout, shortened to two seconds
for that control only.

The prompt asked for a standalone upstream locking test, a check for
overlapping work and reproducible validation. OpenAI Codex compared
existing PI tests, generated the C code and commit message, and prepared
the test scripts and this mail.

 .../futex/functional/futex_wait_wouldblock.c  | 50 ++++++++++++++++++-
 1 file changed, 48 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/futex/functional/futex_wait_wouldblock.c b/tools/testing/selftests/futex/functional/futex_wait_wouldblock.c
index ab039dda3..93a09ca3c 100644
--- a/tools/testing/selftests/futex/functional/futex_wait_wouldblock.c
+++ b/tools/testing/selftests/futex/functional/futex_wait_wouldblock.c
@@ -4,8 +4,7 @@
  *   Copyright © International Business Machines  Corp., 2009
  *
  * DESCRIPTION
- *      Test if FUTEX_WAIT op returns -EWOULDBLOCK if the futex value differs
- *      from the expected one.
+ *      Test EWOULDBLOCK for mismatched futex waits and contended PI trylocks.
  *
  * AUTHOR
  *      Gowrishankar <gowrishankar.m@in.ibm.com>
@@ -17,6 +16,7 @@
 
 #include <errno.h>
 #include <getopt.h>
+#include <pthread.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
@@ -80,4 +80,50 @@ TEST(futex_waitv_wouldblock)
 	}
 }
 
+struct trylock_args {
+	futex_t word;
+	int ret;
+};
+
+static int trylock_pi(futex_t *word)
+{
+	int ret;
+
+	ret = futex(word, FUTEX_TRYLOCK_PI, 0, NULL, NULL, 0, FUTEX_PRIVATE_FLAG);
+	return ret == -1 ? -errno : ret;
+}
+
+static void *contender(void *arg)
+{
+	struct trylock_args *args = arg;
+
+	args->ret = trylock_pi(&args->word);
+	return NULL;
+}
+
+TEST(futex_trylock_pi_wouldblock)
+{
+	struct trylock_args args = { .word = FUTEX_INITIALIZER };
+	unsigned int tid = syscall(SYS_gettid);
+	pthread_t thread;
+
+	ASSERT_EQ(trylock_pi(&args.word), 0);
+	ASSERT_EQ(args.word, tid);
+
+	/* The contender must return before the owner releases the lock. */
+	ASSERT_EQ(pthread_create(&thread, NULL, contender, &args), 0);
+	ASSERT_EQ(pthread_join(thread, NULL), 0);
+	EXPECT_EQ(args.ret, -EWOULDBLOCK);
+
+	/* A failed trylock may set FUTEX_WAITERS but must preserve the owner. */
+	EXPECT_EQ(args.word & ~FUTEX_WAITERS, tid);
+	ASSERT_EQ(futex_unlock_pi(&args.word, FUTEX_PRIVATE_FLAG), 0);
+	ASSERT_EQ(args.word, 0U);
+
+	ASSERT_EQ(trylock_pi(&args.word), 0);
+	EXPECT_EQ(args.word, tid);
+	ASSERT_EQ(futex_unlock_pi(&args.word, FUTEX_PRIVATE_FLAG), 0);
+	EXPECT_EQ(args.word, 0U);
+}
+
 TEST_HARNESS_MAIN

base-commit: e457975f8ddb92f7d22a13d6539e5eb6400216d9

