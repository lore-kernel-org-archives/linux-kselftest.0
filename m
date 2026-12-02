Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199272;
	b=bSEyozO186/XMZcNtd4T2VujldahZ/Zymk/1E+DKFRkkDqQIiDZNUKjf8+YJwgZPRVxb
	 RJV+6eYpAjMxer0PywLmks77nKKL0Usq9xwPZC4w/+4XNcPbhdcdVWBz63oUrTsk/VZi0
	 U7v4GRin9lYDuySoCF1BTMwb1lyKg0eqOzbRfOTQT2XmIi0c8FqLN12+0x/VSdbmJGZIF
	 0ySnxEaMl6Ve7OqCMZ8qitbDzFNBHFaaaCLw6h2EvM+e3XEEOO8rv32wawdyFXLJbnUCE
	 cW4cFRjZnghQqtJyAOuv+/7Cl7FGAzvGjiOY92gOHM5Yz1UwZByfgoOVyYi+4S2LSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NV1fl/TokMs3nosveJ2wdFOS/rsU7qo8KmrQHOJsv+0=;
	b=ydWfE714Wi3lJ/O8Ay+/FoC3IsiJFF/+fpDZ+UPiY6k+DPl0lCuUBQBh0MzGVTtkJi+D
	 S7z52C7AbbbB3eY6s5mPm9vGH17b5phlK6cIWhV8e+CyIyAvCt6ObYhV1PIs04PIVlFKl
	 nu7sj2AxM4k5PKeyc5MaqvEmH1gk6FTurIo6rVJPBYfCnFzQry/0Z/SiB4BrjDf++Ro+L
	 NtT7YaEIaESIW3HYKSJoqkxMVtFW1FiiBGdwVjjOuyY4a8jCJkXI92S0LwBiG6O1rv75E
	 3baWlvHVe4rSuTQv/zwUPJvLtIYT20sGQfZkVwmJJVh76EIl4/s3PTNd2dC0HLEBzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rl020RSm;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F2D606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 08:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F2D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rl020RSm
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so6374359a12.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 00:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199271; x=1796804071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1fl/TokMs3nosveJ2wdFOS/rsU7qo8KmrQHOJsv+0=;
        b=Rl020RSmQZykterY9TnIm+Mg8eUmQCcMzO1y+HRHcTdPWvjNnV9J9gDb2IVreqxP0N
         FscpxDwp5XHeEW2EERoxpntls+bvYGNpWa4FPN5szAVFTJBOmJjiqixxDqm+UkuV50+f
         XYjZ2NA++xg6sBeGtKFEkwWDQ1wcUIvsjBPEX6g9c6SQ8/9Agqsm8W/uqZnHSrI23Q60
         L0wmUZNSlZyjpDnGvw8483SQAMO1xUcCQ53yUAg9BhtqBenocWsNj2ATSys1AH4trS/k
         nEx8/caRwHlwu28M2nGt7LBjDgZZCHoCFNpUrugVCX8IH860+ZBsPhcd8Heqn5wNWVui
         nsWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199271; x=1796804071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NV1fl/TokMs3nosveJ2wdFOS/rsU7qo8KmrQHOJsv+0=;
        b=NgWvqOSmxy6D6dSXO7BCoQlAK2tEN6kU3Ya+yakN+dYZXMOgISKPaMjmcOU4EEKm+8
         51Z9VbrUAJmJHB74BGiaPnEOVNxIUTgwpJTHfMKsSiJd+TpnlUphw12g42wukDqDoQpD
         QZ2RhgdyXMIbBPIeBpInlMapLH2bYqTx6pS3aKqsqptQoQ1VY8NSsy50CjwYM7pEKbtN
         +pPu6ENtvCPpVX1fJzVQR2AnSpzb61GkSFCO3BSTCrvjUQbhm0CKIMyx4m82fAMg6GSq
         biVD25aebm71klalgCGecX+HBd3AU3BU26hHizyMnq1jdaSD/Q333w6hwg6036b90sRK
         EMoQ==
X-Forwarded-Encrypted: i=1; AL+hErGN9i70S3y5B0WS3pKb0VdKwxHubpx8MonhFaq8ouOv5U+/V07Zxt7PySJeOAmxgNWM+TnE+YxpKPzIuUj+B94=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E2ThW6RyM2NZJPD+RUcqntOlb5+xOWCNBD+DYXEpaVTZ3q9LP
	pWf/99X9cUW24IAR07Es9Gd9vdXiaO9H2yL0hSB4asm5vnwoVwTIPTjg
X-Gm-Gg: AZFdTZcvi8DJRbZ0MGqvxhZMwEe71QR30MMK3T5uABsyYhv12Io0G8c6Fdz6H+FG1aF
	uQmx0vN1WV1qMY0hRL5VtOJLdL9LQjudGuGId+sMBOS8UW9bE1nsYevLO6d9VHjBC/I7dRKheHs
	ra4vY9tz/nwizOM1k3M7oShBwxfh+OGKmN/HX8YdeIjWC71K+GpgFz3L0nwFl+hmozgEjwbQav0
	Uu2rOixKVvPP//7KpHTzEyHnUeVZmCz8JldK3k+da0nyyyFMJbKMHqfpvrveTOgimXjzZzL/Mxy
	kM8c1O+99BfvCdBJw396NmkNzulp1h5Gi6c9clMnOB+qvc1hSrkJ7xDmGk43xNmXo23BXvcwUsu
	zRlftun3+ejOgCI0y/HDB64Hx4QR+WAms0HcnFBwG0SUV18f6vDFU1sPq7uiy6em/cVMjLMk0z9
	LJpJVAGMAYXNShutzCuENUC3yyoxt19p474wO1z3sreZ6F090DujsMNjeirWDjfp1nyqcebuJM0
	VubO+tM8FUUrg9v5wBGeQCtgQ8ps0VRgC5I4wS4ZBfCm8Bah43V+HRVzPURcrM1kTZTJUanDngj
	3wWr1EEyezA95AgoZ35IlxlCdeiZclQyXp/cXkapSPjgpuKCn+IjemMo5EOkpodkg9Isb9jkByh
	P5GXUcnqfamx0hhVuvZcBufNa+2QE3RoqiaoR1jjUdpuVnBMU19mEC+GoYv1rykoMIt1wlLtMAJ
	Mdzj0UCR1dT8gEjYQYnFG3T9UfGuhOJ9ZW5BkS
X-Received: by 2002:a17:90b:4983:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b41caeb091mr37318164a91.43.1796199269640;
        Wed, 02 Dec 2026 00:14:29 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:14:29 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 2/2] selftests/seccomp: test filter reporting in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:43 +0000
Message-ID: <20261202081343.9325-3-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202081343.9325-1-gaberashawn@gmail.com>
References: <20261202081343.9325-1-gaberashawn@gmail.com>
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

/proc/PID/status reports the seccomp mode ("Seccomp:") and, since
commit c818c03b661c ("seccomp: Report number of loaded filters in
/proc/$pid/status"), the number of attached filters
("Seccomp_filters:"). Neither field is covered by the seccomp
selftests.

Add tests that check:

 - the mode reported in status matches PR_GET_SECCOMP, and the filter
   count goes up by one for each filter attached;
 - a forked child inherits the parent's filter count, and filters the
   child attaches afterwards do not affect the parent;
 - a filter attached without SECCOMP_FILTER_FLAG_TSYNC only changes
   the calling thread's count, while one attached with TSYNC brings a
   sibling thread's count in line with the caller's.

The counts are checked relative to a baseline, since the test runner
may already be running under seccomp (for example, inside a container
with a default seccomp profile). The tests are skipped if the kernel
does not report Seccomp_filters.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
---
 tools/testing/selftests/seccomp/seccomp_bpf.c | 178 ++++++++++++++++++
 1 file changed, 178 insertions(+)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 66bb53bad93b..a238a2701130 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -576,6 +576,184 @@ TEST(mode_filter_get_seccomp)
 }
 
 
+/*
+ * Return the value of a numeric field from /proc/self/task/<tid>/status,
+ * or -1 if the field is not present (e.g. CONFIG_SECCOMP_FILTER=n).
+ */
+static long read_status_field(pid_t tid, const char *field)
+{
+	char path[64], line[256];
+	size_t len = strlen(field);
+	long value = -1;
+	FILE *f;
+
+	snprintf(path, sizeof(path), "/proc/self/task/%d/status", tid);
+	f = fopen(path, "r");
+	if (!f)
+		return -1;
+
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, field, len) && line[len] == ':') {
+			value = strtol(line + len + 1, NULL, 10);
+			break;
+		}
+	}
+	fclose(f);
+
+	return value;
+}
+
+static pid_t sys_gettid(void)
+{
+	return syscall(__NR_gettid);
+}
+
+TEST(status_filter_count)
+{
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_RET|BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = (unsigned short)ARRAY_SIZE(filter),
+		.filter = filter,
+	};
+	long base, ret;
+	int i;
+
+	/* The test runner may itself be confined, so count from a baseline. */
+	base = read_status_field(sys_gettid(), "Seccomp_filters");
+	if (base < 0)
+		SKIP(return, "Kernel does not report Seccomp_filters");
+
+	EXPECT_EQ(prctl(PR_GET_SECCOMP, 0, 0, 0, 0),
+		  read_status_field(sys_gettid(), "Seccomp"));
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+
+	for (i = 1; i <= 3; i++) {
+		ret = prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0);
+		ASSERT_EQ(0, ret);
+
+		EXPECT_EQ(SECCOMP_MODE_FILTER,
+			  read_status_field(sys_gettid(), "Seccomp"));
+		EXPECT_EQ(base + i,
+			  read_status_field(sys_gettid(), "Seccomp_filters"));
+	}
+}
+
+TEST(status_filter_count_fork)
+{
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_RET|BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = (unsigned short)ARRAY_SIZE(filter),
+		.filter = filter,
+	};
+	long base, ret;
+	int status;
+	pid_t pid;
+
+	base = read_status_field(sys_gettid(), "Seccomp_filters");
+	if (base < 0)
+		SKIP(return, "Kernel does not report Seccomp_filters");
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+	ret = prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0);
+	ASSERT_EQ(0, ret);
+	ret = prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0);
+	ASSERT_EQ(0, ret);
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+
+	if (pid == 0) {
+		/* The child inherits the parent's filters... */
+		if (read_status_field(sys_gettid(), "Seccomp_filters") != base + 2)
+			_exit(1);
+		/* ...and filters it adds are its own. */
+		if (prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog, 0, 0))
+			_exit(2);
+		if (read_status_field(sys_gettid(), "Seccomp_filters") != base + 3)
+			_exit(3);
+		_exit(0);
+	}
+
+	ASSERT_EQ(pid, waitpid(pid, &status, 0));
+	ASSERT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(0, WEXITSTATUS(status));
+
+	EXPECT_EQ(base + 2, read_status_field(sys_gettid(), "Seccomp_filters"));
+}
+
+struct status_sibling {
+	pid_t tid;
+	sem_t started;
+	int pipefd[2];
+};
+
+static void *status_sibling_wait(void *data)
+{
+	struct status_sibling *sib = data;
+	char c;
+
+	sib->tid = sys_gettid();
+	sem_post(&sib->started);
+	/* Block until the main thread closes the write end. */
+	while (read(sib->pipefd[0], &c, 1) > 0)
+		;
+	return NULL;
+}
+
+TEST(status_filter_count_tsync)
+{
+	struct sock_filter filter[] = {
+		BPF_STMT(BPF_RET|BPF_K, SECCOMP_RET_ALLOW),
+	};
+	struct sock_fprog prog = {
+		.len = (unsigned short)ARRAY_SIZE(filter),
+		.filter = filter,
+	};
+	struct status_sibling sib = { };
+	pthread_t thread;
+	long base, ret;
+
+	base = read_status_field(sys_gettid(), "Seccomp_filters");
+	if (base < 0)
+		SKIP(return, "Kernel does not report Seccomp_filters");
+
+	ASSERT_EQ(0, sem_init(&sib.started, 0, 0));
+	ASSERT_EQ(0, pipe(sib.pipefd));
+	ASSERT_EQ(0, pthread_create(&thread, NULL, status_sibling_wait, &sib));
+	ASSERT_EQ(0, sem_wait(&sib.started));
+
+	ret = prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0);
+	ASSERT_EQ(0, ret);
+
+	/* Without TSYNC, only the calling thread's count changes. */
+	ret = seccomp(SECCOMP_SET_MODE_FILTER, 0, &prog);
+	ASSERT_NE(ENOSYS, errno) {
+		TH_LOG("Kernel does not support seccomp syscall!");
+	}
+	ASSERT_EQ(0, ret);
+	EXPECT_EQ(base + 1, read_status_field(sys_gettid(), "Seccomp_filters"));
+	EXPECT_EQ(base, read_status_field(sib.tid, "Seccomp_filters"));
+
+	/* With TSYNC, the sibling picks up the caller's whole filter chain. */
+	ret = seccomp(SECCOMP_SET_MODE_FILTER, SECCOMP_FILTER_FLAG_TSYNC, &prog);
+	ASSERT_EQ(0, ret);
+	EXPECT_EQ(base + 2, read_status_field(sys_gettid(), "Seccomp_filters"));
+	EXPECT_EQ(base + 2, read_status_field(sib.tid, "Seccomp_filters"));
+	EXPECT_EQ(SECCOMP_MODE_FILTER, read_status_field(sib.tid, "Seccomp"));
+
+	close(sib.pipefd[1]);
+	EXPECT_EQ(0, pthread_join(thread, NULL));
+	close(sib.pipefd[0]);
+	sem_destroy(&sib.started);
+}
+
 TEST(ALLOW_all)
 {
 	struct sock_filter filter[] = {
-- 
2.47.3

