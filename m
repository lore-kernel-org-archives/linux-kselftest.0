Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983126;
	b=Rjn5PZMwjQENGPd0F90fT2N954Sgozjp0FRkJ+P2qytJGduXKrGh97NpwztvkDhQ76dk
	 Hj3KNWUiiYQvOimBhyltAJxlFY8AqQyaiVveRD4Zd1d+ht7daKnxaxBQf7VMyxE/+UtXR
	 cCWIVNMUbPH+F6aSRh9nAR6dNvlUJCm6JkXIh8myot/NIJsNvmmykQ0KCy0UafXbCMoM4
	 ePiVJaQbBK8IeNZH1wZERSPkVztYRUL6+cu7YEozJsBoA/hRJFoEiOOHk49butAr1zLMP
	 qDgITX8VtIeEiH4EYd9McBX42XeFzSMOkxY7iTbnMQRdXjKYpac+QFvvgnewwCNNSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NgBFhXtNfHr+1t5Q1FI6KRtM5/Whytv2qyiXd50INps=;
	b=s+lhBoewu6+uW2Rn29vrFADTjHz/ikYRvsz/1kzuwO4nVedx8pWh3t1gN1oCgH96f8dD
	 77BxN2+PfFdvVL6n7Y2U18oXaMCf4ndlonoROFYTeyB+pOT/QkNTUCZsp6HodU78EqxGa
	 3WgOLZyiLHvMT4RWHxOQiT+lYWIa7AVI6aQr03u+eZ1VHDnQxSfx3p1214w/d5C+0m+D9
	 aprImV1Emig1KWn0yb7AmIQBwDAuFTXKVrPktNLoBrZVdbDePKbrJzln3DkdZ9yz8FgWY
	 8P7aFxBTpzZfO+9GfN2tbULMcmzS1rWbSVyjopoeM23I8bFdWcsqksEWGVMfc+V/7JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovi1m8Rk;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC48606A682
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC48606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ovi1m8Rk
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so234178b3a.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983123; x=1797587923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NgBFhXtNfHr+1t5Q1FI6KRtM5/Whytv2qyiXd50INps=;
        b=ovi1m8Rk02lfuMszO6gcy+bOS2/RIA53jgBiAQICsSIAdQO0ggnv+rqXzYQLgt0ZJv
         6hz++1dJax6X/C/iAb/u7Ahti0WCphj3LYXH3U5ObSqp+JH1QjUCq227YkiSy4QFUsYy
         /DymuFzuGhBTZrLGX4hZm5dW2iXHQkiFfXKGOKbwl5SdhHDHfQ9jriJ5b5B2pePCxG/A
         e0R5+1vWE4B3JffoeWja04aLJQMmpl5l8ngL0HTOyMlwTn9Zh0KLTSFvHa5XUWLz3eJA
         /HO7uhD5UxjMPE4CSr+zBbRN/2eMGQVPmGFzhw32KI9S8aPPVNgJe3nuOLDSKJtVmghl
         BVEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983123; x=1797587923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgBFhXtNfHr+1t5Q1FI6KRtM5/Whytv2qyiXd50INps=;
        b=OW3rtCfMJFElYLPqgC0yxozMSeclm/gAD/Li9LhShQz7th76FhgNevQuMYqGbYsNSl
         lFI4GKa1EfX6JrkXWc4bbzSPbYhhFtCC/lgDTHwMmnk49Wh6RyWBj694CfyGWSsXYH0C
         V7G0R6rGKm75I0OdM2ZG+SDkaFcgYT0sIh3j7zhQplBl9s7LtMt6+PsiC84TLK+vcq10
         wP2NrEmWKmQWQq4KVPgLUxm+6/EfvJb93c7jQSh5RslAWZINq46orUWEz0/g5jIPzd2q
         6xnVXC0A5+ZL5D3I/3mP7ztJQu6BAXo59pTuV9CaYtNNINAFv5u9GLPFR3cFK22870BY
         8vlg==
X-Forwarded-Encrypted: i=1; AL+hErEVxv77wFVjlJnnyvDIKIbnIuF8bmly0Wp29/Gav0SzL2YeSRe2jl+0vCE5RLajm36Trzh3xB1GqTfGmvdj6uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbGqPjx0HBaerPbrqHDAeB+i9mvXiHzWhLvx4HDCgsVK6eAjnk
	X3wOtRSanCo18wkRPnZQizHd7p60eA+8eXpTb9+sxQtH0N9vH5TB30DM
X-Gm-Gg: AZFdTZe9D6iUNeFYmMrnPxM/7IBWxDrZZv2cNOJYA+BVKXIg8M5d1vq1sK2k89J7QaS
	kmVe7zgYRU6YKV76ZpeWygmx7Sy5Re18gXBT3yuCDxzKaCllNMScE81ho8DXsZWd17PZL4HF9P8
	0O4MBH39sRcD0rnl5tfV9LjBU8mdXI7lsSuAr0tNW/y8clnPTixrb3rZ1xO15wjwyP9/KheG+rC
	zMTtxWjNRZiYCIYZ8l/r7uj0Px3LBe5ndtKFaKv0yezQ669xq/MTfSBA2uQPJS0HRPY8G+WxEfN
	rv4y06Fg+KdGE9MCRduqRAzwlzB6LOSEEJLuZwSXMKjBESqUDsiXGEyQphmAwhyZ9QkigmEnKRQ
	7HNOwoDp4lsS4jCwUgiPHNGNf1Fu7Df1ppl3HlwpE/xzFXFO//iqKFB8b4LWt8How5qXmvmpRLv
	eGGBSFamTqL/jJzekxsO0Sb9DmtBAqnH1fVKFLEwgkXjQkesWHM+YemLkTV+CgisrXBBK7SHH9C
	Tjw7q0tzSoii6sNro0OTbpMCv6shrWXl8+wyTFjQ/kY9jRZj/6J2yGmV22MP2cJ1t1ghnjNKd7Y
	8PGKdX8bA8YMiZbVydU67Yz4it8JbBuzsFL4bM5eGuCheNnjLmFFYBHM7+d2OfW1DbykTTXIsAU
	T3bfc0EDnupQ9BJl9d+t0qCqW9rZUBYfCvLRmKnp7xtROSSbta7yo02Lqa5s+ZA==
X-Received: by 2002:a17:90b:3910:b0:3a4:967c:6947 with SMTP id 98e67ed59e1d1-3b8ba7f30a0mr1464910a91.21.1796983122895;
        Fri, 11 Dec 2026 01:58:42 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm2858669a91.0.2026.12.11.01.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:58:42 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com,
	broonie@kernel.org
Cc: perex@perex.cz,
	shuah@kernel.org,
	ivan.orlov0322@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH] selftests: ALSA: Count utimer ticks without an async handler
Date: Fri, 11 Dec 2026 18:58:36 +0900
Message-ID: <20261211095836.3214937-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The utimer test fails with alsa-lib 1.2.13 to 1.2.16.1:

  global-timer: async.c:167: snd_async_del_handler: Assertion `0' failed.

The global-timer helper counts the ticks in an async handler. Since
alsa-lib 1.2.13, snd_async_del_handler() reaches a switch that has no
case for a timer handler, and it hits assert(0). The helper calls it
through snd_timer_close(), so it aborts before it prints the tick count,
and the test sees 0 ticks. The alsa-lib fix came from a report of this
test failing on Ubuntu 26.04, which has 1.2.15.3. It is in alsa-lib git
but not in any release yet.

Read the ticks with poll() and snd_timer_read() instead. The helper then
does not depend on the alsa-lib async code, and it no longer spins on
the CPU while it waits.

Link: https://github.com/alsa-project/alsa-lib/pull/525
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
Seen on arm64 Debian trixie kselftest runs since the selftest config
enabled CONFIG_SND_UTIMER.

Tested in QEMU on x86_64 (sound/for-next, CONFIG_SND_UTIMER=y) with
alsa-lib 1.2.11, 1.2.14 and 1.2.16.1. Before this patch, 1.2.11 passes
and the other two fail as above. With it, all three pass, and 20 runs
in a row pass on 1.2.14. A kernel that drops every other trigger still
fails the test (5 of 10 ticks).

Prepared with Claude Code (Claude Opus 5.5).

 tools/testing/selftests/alsa/global-timer.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/alsa/global-timer.c b/tools/testing/selftests/alsa/global-timer.c
index c15ec0ba851ac..6bd453ba905e7 100644
--- a/tools/testing/selftests/alsa/global-timer.c
+++ b/tools/testing/selftests/alsa/global-timer.c
@@ -9,20 +9,18 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <alsa/asoundlib.h>
+#include <poll.h>
 #include <time.h>
 
 static int ticked;
-static void async_callback(snd_async_handler_t *ahandler)
-{
-	ticked++;
-}
 
 static char timer_name[64];
 static void bind_to_timer(int device, int subdevice, int timeout)
 {
 	snd_timer_t *handle;
 	snd_timer_params_t *params;
-	snd_async_handler_t *ahandler;
+	snd_timer_read_t tr;
+	struct pollfd pfd;
 
 	time_t end;
 
@@ -44,8 +42,8 @@ static void bind_to_timer(int device, int subdevice, int timeout)
 		exit(EXIT_FAILURE);
 	}
 
-	if (snd_async_add_timer_handler(&ahandler, handle, async_callback, NULL) < 0) {
-		perror("Can't create a handler");
+	if (snd_timer_poll_descriptors(handle, &pfd, 1) != 1) {
+		perror("Can't get the poll descriptor");
 		exit(EXIT_FAILURE);
 	}
 	end = time(NULL) + timeout;
@@ -55,10 +53,10 @@ static void bind_to_timer(int device, int subdevice, int timeout)
 	}
 	printf("Timer has started\n");
 	while (time(NULL) <= end) {
-		/*
-		 * Waiting for the timeout to elapse. Can't use sleep here, as it gets
-		 * constantly interrupted by the signal from the timer (SIGIO)
-		 */
+		if (poll(&pfd, 1, 100) <= 0)
+			continue;
+		while (snd_timer_read(handle, &tr, sizeof(tr)) == sizeof(tr))
+			ticked += tr.ticks;
 	}
 	snd_timer_stop(handle);
 	snd_timer_close(handle);
-- 
2.43.0

