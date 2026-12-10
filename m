Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927190;
	b=RXqM5jqZ1u+G763/ye7EJ46S4E36dZe8hUyg1rrj0Uqn07XBU3mqDdFKA04xN+QY9+hf
	 bIc49yYIDuts+2KKOlffSfWm1v3XI9NBu4ZAW15XmbtB0bLhDyA2kafVNARvUjn7Jle9n
	 Tyl850nhFtW6dLsdZ4ujq0iHY7JWEPDQpMA8YwL0D3FnyZXhoP+egdKThzUi/+bbh7oLr
	 6c+ZNTdo8NmJR/3T/FuLYwjDYzpILoMEqzWxdIvGRWJCBgYKlQFYaSFd+rLH+83E9/B9G
	 tPZGYC/JKJV/Qu0PZ5qf4m3R/0C5cBy7ZewiQlKvjmf3VCEpk8eCJV4EALXRiK0CuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NQ5Ojt3aSbF4vzgZdQjkHklqEjRqRUx/A0KcvEmlPC4=;
	b=EEl6c8jGAh/wRZg0ADB+Yi0PBSU3kNRBoYVB+m2OfE3AcoEz1BSn8p+AxHco3Oilrk6O
	 6pmTTQnKeX9kKB/buLzmT6UdBgJnMOLDa+3SGkHqtEsNEWgfr+4D4gpbsSSvr4QldexMQ
	 KpXJXTDzW/R/WlJBhoaB92JnoY/3nMMEr/3cxu2bomH/exPnkk6WibDAMSkDlojUofIdn
	 ueydpVCpRAHJM20TBZXK6Awk91mI1Bctx0uj/8y8EoxF94Wmzf3CqthY2kQzozBIPbXVF
	 WMCvM2LOIA7dcCmJJFGm3C5KbafZF7R8JlusbNoemuGmECCiTxmKovro34pZlYmEpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2i5U2U;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58831606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58831606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2i5U2U
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so7395ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927190; x=1797531990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NQ5Ojt3aSbF4vzgZdQjkHklqEjRqRUx/A0KcvEmlPC4=;
        b=aM2i5U2UiTVGT7R2oAtx+nRFz/Mg2O5Zv6sr+VV2TNtJad+i24OlNSTSJveqp41fV7
         NqG3c1CkdK5a+Rcvsp5JGOcjiyyA2/UcTlJcq4qv+diB6fIEQofmqvJKDBAfoKDEgIT6
         AnI37gfSJoLVXHCqF+qNk/FYq/8dbJYJu6IOE7nCEF8E5rLX0AoDBSZrjmVTYJ10TEJP
         6U3iuHYxRIYyW/z+QWPS3EV2fzlY69E42Y4pbx2/lSyfUsh9rnc1Ocd7s0lsXTyRL+aS
         hIpJYEFKgRcbNxjdjnTH9LRr++Z4autP8byuCz6fb6OYbPtvcnALs4gygbV0X8qN6W8F
         YrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927190; x=1797531990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NQ5Ojt3aSbF4vzgZdQjkHklqEjRqRUx/A0KcvEmlPC4=;
        b=ZecLvc7nsSnRJlcNvVivVgG8j0oLE+qSdjNKcFcQdzuEjUErPzmDKi0OyflSOXqQsr
         G7lGCik5MKwVAt3kssluCmw6JoDBqgwOP8C7q7C2iU1HVYzcCV/JNTnfMcnyIKGEKFvw
         xwz8mDQM9ixi0dJG0XgFRe222L63eUN6D/siZ7vA79HkJnkUzHSX5TGoqBYuBrpKyy2a
         byDzLtwNvlqYBngdqy32rK6pQuwepflScXVFDLwHzW2rVmoLYeJVQkkdzlIWUaaAkdHC
         pnSHO3dKa82XkQqoJCPP9QWjAizNI6idRpMuktSJJFtSD2sX8QwtMI6I7MhCMwcmRCtj
         H87g==
X-Forwarded-Encrypted: i=1; AL+hErEoLS98MCYE9s6Tpa4Ywq/ROHPJrZM6TTLI7ficAHAdTJJBCtTFiNzxlF1fuFX9lNwd4BMDTAIZ4T9dsVJqKvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9E73dlXmfQCfRyA7LZYmJ0Tl1v9resx9ZnLTW6pYNVrMLWOiB
	C7t16BN4IPupTA3LvmaIhaMt9PANrs/AmXwOcKeHt5EwfXA3fZkI/nxG
X-Gm-Gg: AZFdTZe1vDNUwlFpkbIWA/FTciUBYzIQ0VpQ89bKM9rdbcdD51Eylo88LOJekiLrQfz
	cUTDb8FRr9GV2LQqdzkzzHNMf9dGf2M5qOTygYnjxZsLZ1YoaLkONwT5YIjOVy9jWFXkV0F0/VS
	/AjbJ2Hh7zk7SsquvzpMrYrCVGdXC8Tsq8TGtTJZGrOaEECSh6bVJYaT04F/0tzVdzahFsnZkdq
	nhyuoY7hOQhma8Qm/L7zNNNYdwtx3kEN51FtkanbT+oXqQByGdc8m3iWgq+ltqltBrFa41ocf5p
	tuRlGj3u22/5Dhl4GMmb2y9qy1f6GjCw013O6LsWrLzZXQyFKldjBc4s6DayWgip0G0/LU3DM1L
	eACvdkL19kL/OfVtmIr89S1vk4wd6+Nf62w7nRCHKliwzqLzL+82Wg6YOMvA7zx/9IbKU6J9tma
	NUjEwi39cltJy5aDpnF/dvweOh7vd8Ou37IAlN7AQJlOc4PFTrpW60Eo6ALf3XtJXtoQbxjXGq3
	ZaIkgAnYmXGWzdylcvI5HrQ2o/FeXnhxaT1Bxj5X8LvlVOt30OhTBlMX//m5pxWe5wxSyZub5db
	q4HbIVDmFmQX6qSkj5OcmCoyj4OYyKSGVZOZj6U0F14=
X-Received: by 2002:a05:6a21:4eaf:b0:3eb:a7ca:4d71 with SMTP id adf61e73a8af0-41f334c2897mr68080637.43.1796927189552;
        Thu, 10 Dec 2026 10:26:29 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm4054232a12.29.2026.12.10.10.26.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:26:29 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com
Cc: shuah@kernel.org,
	roman.gushchin@linux.dev,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/cgroup: wait for fresh freezer migration events
Date: Fri, 11 Dec 2026 02:25:36 +0800
Message-ID: <20261210182536.9044-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Moving a task into a frozen cgroup can change populated before
the freezer reaches the requested state. cg_wait_for() only polls
the inotify fd, so the first unread notification can wake all ten
iterations without any change to frozen. This can make the
migration selftest fail even though the task freezes successfully.

Check the frozen state after migration and consume notifications
before waiting again. Use a single ten-second deadline so unrelated
notifications and interrupted polls do not extend the wait.

On arm64 Linux 7.0.14, a focused cgroup v2 test under CPU contention
saw 12 false failures in 12 trials with the old wait and none with
the revised wait. The revised wait also returns -ETIMEDOUT when
the expected state is never reached.

Codex helped identify the issue, draft the change, and implement
and run the focused before-and-after test.

Fixes: 5313bfe425c8 ("kselftests: cgroup: add freezer controller self-tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/testing/selftests/cgroup/test_freezer.c | 58 +++++++++++++++----
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 92dd743ca..7598c554c 100644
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
@@ -54,35 +56,67 @@ static int cg_freeze_nowait(const char *cgroup, bool freeze)
 }
 
 /*
- * Attach a task to the given cgroup and wait for a cgroup frozen event.
- * All transient events (e.g. populated) are ignored.
+ * Attach a task to the given cgroup and wait for the expected frozen state.
+ * Consume notifications so a change to populated cannot wake every poll.
  */
 static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
 					bool frozen)
 {
-	int fd, ret = -1;
-	int attempts;
+	struct pollfd pfd = { .events = POLLIN };
+	struct timespec start, now;
+	char events[4096];
+	long remaining;
+	s64 state;
+	int ret;
 
-	fd = cg_prepare_for_wait(cgroup);
-	if (fd < 0)
-		return fd;
+	pfd.fd = cg_prepare_for_wait(cgroup);
+	if (pfd.fd < 0)
+		return pfd.fd;
 
 	ret = cg_enter(cgroup, pid);
+	if (ret)
+		goto out;
+	ret = clock_gettime(CLOCK_MONOTONIC, &start);
 	if (ret)
 		goto out;
 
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
 
 out:
-	close(fd);
+	close(pfd.fd);
 	return ret;
 }
 

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

