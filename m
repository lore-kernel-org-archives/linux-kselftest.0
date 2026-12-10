Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929143;
	b=lAbQkXW7I5OP53J9vIwPPaVUrRBW7hbVKlkEX127IWsaGbebw+MZhylDi30Wzl6Ex4PP
	 P6ZqcEW5gDei2rAwHNXKmad58xNCjCdXvDwVzH578BW0VVbOrCFyctnEU4tSL4POrYTIN
	 4fcvybypCD8epZe0q6B0e13EsSDe7beuG+8D1mQkFygc+RTNJ3eCRvBrlk1yrAchSgJKP
	 L70aS/XyFMRVIH2sPAniHP6v4Ji9EXSaapoWDUN72U6ufllNgFTOUGoWzVD60XSED8yzo
	 rCf0x0+HblTbqZHElByhuCMLsXwaazRklwR/7myd/TxePlRmvjpqGOFl0hSsFO5g2ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=49GkdNmzryjSr/e2F4/vImW6QTXVqy47BRvAUPohtSU=;
	b=3vui+mZo2LBnjFfX+3mPSjBa8Gqir3PBS8wcGw+Nhqwa8OL2reHSXVgjYyNbs3MCpMJG
	 Z6xJjpoop1AhrVCILZgyomZUIvIVkePO1BS2+xPVQ2/anQqAOlFnSwiY5hH0YwxIgrcas
	 eQj0GF0YqZJLDiS6j8iG2r7u3RM/mkmkzOnce8oJp34p0sWILvlfmfkeOgKVDfOfo9y6R
	 8d4hADqgJmrpjhkUXoqny/GGOAoAtoz4I7MTWq2dhw7EXkpBQ5fAumMXq8eo7jMOYmyOk
	 eJ+iFby1hZ2kylhmLu3yE+yXydcvRw66HNgdiQ2rlgUSXzKrkgEUQvq3xfdbcM+ud1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHquYusa;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAC3606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDAC3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHquYusa
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso139125ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796929142; x=1797533942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49GkdNmzryjSr/e2F4/vImW6QTXVqy47BRvAUPohtSU=;
        b=NHquYusayLWrEELzN8JgASJWsR2B85hD9AAm2DMM3oXwzPMiVXYkcwlbDRGpLVcaGA
         O0z9RMHapNElxHM/fvCeg87CoGPViAflCwZVCWLtCd3j+YIC9IAbHaRkrFQDFQwNsJa8
         Klwt1evHhG3vE0ILy/hORQlEurVWJe3zxJvhhR/LKy2rqQ7I3XC+IUeVHDZahxisds3N
         uNU966gXcTG9a9i0mmrwPEjRF8k0kl87HUrokc2uD4XoS6SDL4j4kcfxGT16BncZXJDy
         uc5gJBGAPWurGY24yvvYn8pi727f39T4jkdxRPO+li15sRGOteIDvV0CNcd+p7PCNEMR
         +zEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929142; x=1797533942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49GkdNmzryjSr/e2F4/vImW6QTXVqy47BRvAUPohtSU=;
        b=H0UptFRdLJI8vihkZ5j1VjgRCxhaDZBR96yt1kcWYndalo3sDlv4C9uu6BOORL+8si
         f8FELIkt5JwtCRodIZOc1X4Wr9e24WDkF94+IaJT1Eyjoq1VbhdgX7HG50iP4gdpaW0O
         7ScQbjeNeYvt2FmuM8/9pLMchYUSyoy/z+FfDQr8vEd4oGgWOMUBP8FTN5xqBveBFtGT
         82EJcpE2Zu1HhdSMXWbxIN7Xm19qXQj6GjHhzEDKdMvV8sJY/pHKtSgwXKG3MELr07dA
         Y9I/yHZy2l/T3keJQCGwkPlZaxa89Uc/atbcE8rONH03GwT/66g4ideL5Dtrsow5l5m+
         xkwA==
X-Forwarded-Encrypted: i=1; AL+hErG/iw5gWTu/+CU0ilaWwJKzncuk9JPwZOM5pCXqswTNQ0y9yso7JH5tzhd1o7igE4oNsV0Fv2VXaup+JmRzcWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs69x5qy6nlo/+kIcqWkcZjjfemn/DwCm7g3Np3tr4i7BrAkAN
	FVRVLS3dv/Bt8pYC4SAEmXPIS02zViEvzyUsTn1etOvcm9BvINsA5tBe
X-Gm-Gg: AZFdTZfn3qum/gKXpTP9LnpwHO8okz+2Gtk7sJ9w1Kn2zJw/uTUurGO+KYmwyhpc7J8
	NMX1zD7hwCs7NyKGOOOEUxOawQUGLqncw1XLu7xECU36N9Nl1IdiqMmR2zoN3eA/V5Y0SyzwEB+
	aj2yunKmlwAEjAyRjvTw3sF45Ympd3lVld9JNSx0SsuwxUJe9WXn7de3iJJw5Pt+2ksQMGO/MGR
	5bwY+zUq/R7qmKLxI0mWz6LmdlDOqAx5XPxThRiJGnXqY7zeIHRayg7Rl5usSYaVj0XdVwP0SJV
	pxtFv2RaUP/B2IuqGTqIIKS+8MccQFWjpwn6rZs0zwB5kooSrEzYhr1E49gFru3LcVSIQkt8ksH
	rtEKx6lFKXGmuGw84c+3OGM9alGY125SVs7BvV5zo73MCFkYRf67JPbypKPOGc5haGGtOAAPjWO
	8Kk4Yvh8Bm1Pi2OBhpWZsRl4V9lMUuG5W92tO5pVC8OII/gM6oVij6CyeCus9cGZ8Hw70ZkBgBU
	/5/dXIUYkR2m6drJejjHIGI7Fy/gFNmJG/bbMur/mWO/5/r8dIfWGBM74DQt/jsITkKBRDgNgI0
	Mcs36cwYt+U+pMORPo7/HtKzV5hYVVq/gwsPow==
X-Received: by 2002:a17:90b:53c7:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b8ba8255e5mr11204a91.41.1796929141860;
        Thu, 10 Dec 2026 10:59:01 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm154524a91.1.2026.12.10.10.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:59:01 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com
Cc: shuah@kernel.org,
	roman.gushchin@linux.dev,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2] selftests/cgroup: wait for fresh freezer migration events
Date: Fri, 11 Dec 2026 02:58:48 +0800
Message-ID: <20261210185848.12611-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210182536.9044-1-enjoyyourlife615@gmail.com>
References: <20261210182536.9044-1-enjoyyourlife615@gmail.com>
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

Moving a task into a frozen cgroup can change populated before the
freezer reaches the requested state. cg_wait_for() only polls the
inotify fd, so an unread notification can wake all ten iterations
without any change to frozen. The migration selftest can then fail
even though the task freezes successfully.

A populated notification can also still be pending when the
migration finishes. If it wakes the following cg_freeze_wait()
before the freezer reaches the new state, that helper can report a
false failure as well.

Share a state-based wait between migration and explicit freeze or
thaw. Check the frozen state after each operation, consume inotify
notifications, and use one ten-second monotonic deadline for the
whole wait.

On arm64 Linux 7.0.14, a focused cgroup v2 probe under CPU contention
saw 12 false failures in 12 trials with the original waits and none
with the new wait. A separate probe fed the freeze wait a stale
notification followed by the expected state and notification. The
v1 freeze wait failed early and the shared wait succeeded.

Codex helped identify the issue, draft the change, and implement
and run the focused before-and-after tests.

Fixes: 5313bfe425c8 ("kselftests: cgroup: add freezer controller self-tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
Changes in v2:
- Share the freezer state wait between migration and freeze/thaw.
- Verify that a pending populated notification cannot fail the wait.
- Keep cg_wait_for() semantics for the kill and memory-event tests, which
  each wait for a single notification before continuing.

v1: https://lore.kernel.org/r/20261210182536.9044-1-enjoyyourlife615@gmail.com

 tools/testing/selftests/cgroup/test_freezer.c | 97 ++++++++++++-------
 1 file changed, 64 insertions(+), 33 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 92dd743ca..be6cf1f35 100644
--- a/tools/testing/selftests/cgroup/test_freezer.c
+++ b/tools/testing/selftests/cgroup/test_freezer.c
@@ -8,8 +8,10 @@
 #include <unistd.h>
 #include <stdio.h>
 #include <errno.h>
+#include <poll.h>
 #include <stdlib.h>
 #include <string.h>
+#include <time.h>
 #include <sys/wait.h>
 
 #include "kselftest.h"
@@ -54,63 +56,92 @@ static int cg_freeze_nowait(const char *cgroup, bool freeze)
 }
 
 /*
- * Attach a task to the given cgroup and wait for a cgroup frozen event.
- * All transient events (e.g. populated) are ignored.
+ * Wait for the expected frozen state after an operation. Consume
+ * notifications so a change to populated cannot wake every poll.
  */
-static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
-					bool frozen)
+static int cg_wait_for_frozen(const char *cgroup, int fd, bool frozen)
 {
-	int fd, ret = -1;
-	int attempts;
-
-	fd = cg_prepare_for_wait(cgroup);
-	if (fd < 0)
-		return fd;
-
-	ret = cg_enter(cgroup, pid);
+	struct pollfd pfd = { .fd = fd, .events = POLLIN };
+	struct timespec start, now;
+	char events[4096];
+	long remaining;
+	s64 state;
+	int ret;
+
+	ret = clock_gettime(CLOCK_MONOTONIC, &start);
 	if (ret)
-		goto out;
+		return ret;
 
-	for (attempts = 0; attempts < 10; attempts++) {
-		ret = cg_wait_for(fd);
-		if (ret)
+	for (;;) {
+		state = cg_read_key_s64(cgroup, "cgroup.events", "frozen ");
+		if (state < 0 || state == frozen) {
+			ret = state < 0 ? state : 0;
 			break;
+		}
 
-		ret = cg_check_frozen(cgroup, frozen);
+		ret = clock_gettime(CLOCK_MONOTONIC, &now);
 		if (ret)
+			break;
+		remaining = 10000 - (now.tv_sec - start.tv_sec) * 1000 -
+			    (now.tv_nsec - start.tv_nsec) / 1000000;
+		if (remaining <= 0) {
+			ret = -ETIMEDOUT;
+			break;
+		}
+
+		ret = poll(&pfd, 1, remaining);
+		if (!ret || (ret < 0 && errno == EINTR))
 			continue;
+		if (ret < 0)
+			break;
+		if (!(pfd.revents & POLLIN)) {
+			ret = -EIO;
+			break;
+		}
+		ret = read(pfd.fd, events, sizeof(events));
+		if (ret < 0 && errno == EINTR)
+			continue;
+		if (ret <= 0) {
+			ret = -EIO;
+			break;
+		}
 	}
 
-out:
+	return ret;
+}
+
+/* Attach a task to the given cgroup and wait for the expected frozen state. */
+static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid, bool frozen)
+{
+	int fd, ret;
+
+	fd = cg_prepare_for_wait(cgroup);
+	if (fd < 0)
+		return fd;
+
+	ret = cg_enter(cgroup, pid);
+	if (!ret)
+		ret = cg_wait_for_frozen(cgroup, fd, frozen);
+
 	close(fd);
 	return ret;
 }
 
-/*
- * Freeze the given cgroup and wait for the inotify signal.
- * If there are no events in 10 seconds, treat this as an error.
- * Then check that the cgroup is in the desired state.
- */
+/* Freeze or thaw the given cgroup and wait for the expected frozen state. */
 static int cg_freeze_wait(const char *cgroup, bool freeze)
 {
-	int fd, ret = -1;
+	int fd, ret;
 
 	fd = cg_prepare_for_wait(cgroup);
 	if (fd < 0)
 		return fd;
 
 	ret = cg_freeze_nowait(cgroup, freeze);
-	if (ret) {
-		debug("Error: cg_freeze_nowait() failed\n");
-		goto out;
-	}
-
-	ret = cg_wait_for(fd);
 	if (ret)
-		goto out;
+		debug("Error: cg_freeze_nowait() failed\n");
+	else
+		ret = cg_wait_for_frozen(cgroup, fd, freeze);
 
-	ret = cg_check_frozen(cgroup, freeze);
-out:
 	close(fd);
 	return ret;
 }

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

