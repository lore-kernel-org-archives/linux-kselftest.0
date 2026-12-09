Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833470;
	b=n+7MtU7Y/Ex9pB/XzDofKk/5OaT5NL+275qahmoBwQidOWadJB0U5vtakUEsCCmK+S0d
	 uFe7bLHASWSn+WQX4Zd+Cw8UlbSBLu9daa6s3b+TVyBQNQGWCYdNaczw4CqlIzt2UctWZ
	 g/qcPLe3AsEOoAxaRMN7MOZ5TPCpeXS7cqzj2EVPt2mGQLiXI7I5v35Zv3J1nOMCaMwqZ
	 xDTjHK425T6d3EwqdaqAGhVwNRPLyVjClMKcAUPEtDDxO1mNnqNMDDSKgzPc/GbkO+VPZ
	 bEa+O2LSyFgH0SZl9/qF46n4WRC/9OE8LCLEiheKsddWXH28IQC75X68eEWDqB+p0ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833470;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+C3w3mmRRkNZPFezQ7IQ7wKgi1ka7i9ueo7tOGeIr0=;
	b=klR/LEQF1wxEXjvw/+SxlgCMh5dIRPgQCc9RBgfibEeZJkRkqInFWaRtH4sgeIsrLPFl
	 ZK87lBj65RvbcYja6MgHuESl6tRJNbLFR3UJTOxrqJNw5bMAIfyKRFQH4ozH5SXoKEm2H
	 lfvrXaAaO7VEV8hPisiUM7gRtqMI5i7jsdYYlPPBh0DD+XdoIRwDQNeS6PW+z3gjTkM0L
	 nN14pltuEXxywAkpOFTVbkhdzYzPqoTwzm2DEIJ1qevgXTg3EocGQX61g1nOaR/zpQPgQ
	 vy/JNr0Fl+j3pGdybLaG01tWs3iEfhdhwtcE9em+wNdSaw7ekH9DaVbUgSd0dP6OndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b8ZVf5k2;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F81606A339
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 16:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F81606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b8ZVf5k2
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Pe82beoAvmxDX584fPxQ4YGUpMxh6TMzInQ4KJ/fP0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833468; v=1; x=1797438268;
 b=b8ZVf5k2HRNMeyLyfxYagFd7WGfhk4H1Da2RHKHuxjfPaz38k6yZUnfgFR5+TgfkSXJp9W8X
 FMfeX7EmQycJKY2xPcD6ZxkBQZvt4Cv/ii+aCrAz2yecXNTZGC8OHu0loPGGZcrBD8TE5pUsXpa
 W/nynkxS+y7wRDxM1qMI9eM8=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id acda08111a6d874b;
	Wed, 09 Dec 2026 16:24:28 +0000
X-Mizu-Trace-ID: acda08111a6d874b
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 1/3] taskstats: add TGID lifetime task counter, version 18
Date: Wed,  9 Dec 2026 16:24:21 +0000
Message-ID: <20261209162423.843454-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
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

Thomas asked for a counter for total tasks over the group
lifetime, so he can get tasks per process from a TGID exit dataset
alone instead of counting every thread himself. There is no such
field right now. TASKSTATS_VERSION is 17 and the TGID record has
nothing that says how many threads a group ever had, e.g, some
counter you could read on exit and be done with it.

Add __u64 ac_tgid_tasks at the end of struct taskstats and bump
TASKSTATS_VERSION to 18. It goes at the end, per the rules in the
header comment, so old user space keeps working. The tools copy
of the header is identical to the kernel one, so it gets the same
change.

This patch adds the field only. Nothing fills it in yet, that is
the next patch.

Link: https://lkml.indiana.edu/2603.3/10973.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/uapi/linux/taskstats.h       | 5 ++++-
 tools/include/uapi/linux/taskstats.h | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/taskstats.h b/include/uapi/linux/taskstats.h
index 000000000000..000000000000 100644
--- a/include/uapi/linux/taskstats.h
+++ b/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -244,6 +244,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
index 000000000000..000000000000 100644
--- a/tools/include/uapi/linux/taskstats.h
+++ b/tools/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -244,6 +244,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
-- 
2.43.0
